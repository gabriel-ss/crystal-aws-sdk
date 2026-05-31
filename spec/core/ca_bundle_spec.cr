require "../spec_helper"
require "http/server"
require "../support/stub_http"
require "./auth/spec_helpers"
require "../../src/aws-sdk/core/auth/s3_express_identity_cache"

# `ca_bundle` against a real TLS handshake. spec/fixtures/tls holds two
# self-signed test CAs and a 127.0.0.1/localhost server certificate issued by
# `trusted_ca.pem`.

private FIXTURES      = Path[__DIR__, "..", "fixtures", "tls"].expand.to_s
private TRUSTED_CA    = Path[FIXTURES, "trusted_ca.pem"].to_s
private UNTRUSTED_CA  = Path[FIXTURES, "untrusted_ca.pem"].to_s
private SERVER_CERT   = Path[FIXTURES, "server.pem"].to_s
private SERVER_KEY    = Path[FIXTURES, "server_key.pem"].to_s
private STS_NAMESPACE = "https://sts.amazonaws.com/doc/2011-06-15/"

# Serves STS's AssumeRole and GetCallerIdentity over TLS, recording
# the `Action` of each request it answers.
private class TLSServer
  getter actions = [] of String
  getter uri : URI

  def initialize
    context = OpenSSL::SSL::Context::Server.new
    context.certificate_chain = SERVER_CERT
    context.private_key = SERVER_KEY
    @server = HTTP::Server.new do |ctx|
      body = ctx.request.body.try(&.gets_to_end) || ""
      action = URI::Params.parse(body)["Action"]? || "GET"
      @actions << action
      ctx.response.content_type = "text/xml"
      ctx.response.print response_for(action)
    end
    address = @server.bind_tls("127.0.0.1", 0, context)
    @uri = URI.parse("https://127.0.0.1:#{address.port}")
    spawn { @server.listen }
  end

  def close : Nil
    @server.close
  end

  private def response_for(action : String) : String
    case action
    when "AssumeRole"
      <<-XML
        <AssumeRoleResponse xmlns="#{STS_NAMESPACE}"><AssumeRoleResult>
        <Credentials><AccessKeyId>ASIAROLE</AccessKeyId><SecretAccessKey>role-secret</SecretAccessKey>
        <SessionToken>role-token</SessionToken><Expiration>2099-01-01T00:00:00Z</Expiration></Credentials>
        <AssumedRoleUser><Arn>arn:aws:sts::123456789012:assumed-role/role/session</Arn><AssumedRoleId>AROAEXAMPLE:session</AssumedRoleId></AssumedRoleUser>
        </AssumeRoleResult><ResponseMetadata><RequestId>req-1</RequestId></ResponseMetadata></AssumeRoleResponse>
        XML
    when "GetCallerIdentity"
      <<-XML
        <GetCallerIdentityResponse xmlns="#{STS_NAMESPACE}"><GetCallerIdentityResult>
        <Arn>arn:aws:sts::123456789012:assumed-role/role/session</Arn><UserId>AROAEXAMPLE:session</UserId><Account>123456789012</Account>
        </GetCallerIdentityResult><ResponseMetadata><RequestId>req-2</RequestId></ResponseMetadata></GetCallerIdentityResponse>
        XML
    else
      "ok"
    end
  end
end

private def with_tls_server(&)
  server = TLSServer.new
  begin
    yield server
  ensure
    server.close
  end
end

private def get_through_pools(uri : URI, http : AWS::Config::HTTP) : Int32
  pools = AWS::Core::HostPools.new(uri, http)
  begin
    pools.checkout(nil) { |client, _| client.get("/").status_code }
  ensure
    pools.close
  end
end

describe "ca_bundle" do
  describe "AWS::Core::TLS.client_context" do
    it "names the path when the bundle can't be read" do
      expect_raises(AWS::Error, %r{"/nonexistent/ca.pem" \(ca_bundle / AWS_CA_BUNDLE\)}) do
        AWS::Core::TLS.client_context("/nonexistent/ca.pem")
      end
    end

    it "rejects a file with no certificate in it" do
      path = File.tempname("ca-bundle-spec", ".pem")
      File.write(path, "not a certificate\n")
      begin
        expect_raises(AWS::Error, /must be a readable PEM file/) do
          AWS::Core::TLS.client_context(path)
        end
      ensure
        File.delete(path)
      end
    end
  end

  describe "on the data-plane connection pool" do
    it "trusts a server whose CA is in the bundle" do
      with_tls_server do |server|
        get_through_pools(server.uri, AWS::Config::HTTP.new(ca_bundle: TRUSTED_CA)).should eq(200)
      end
    end

    it "replaces the system trust store instead of adding to it" do
      with_tls_server do |server|
        # `SSL_CERT_FILE` makes the default store trust the server, so only
        # the bundle replacing that store can make the handshake fail.
        AuthSpecHelpers.with_env({"SSL_CERT_FILE" => TRUSTED_CA} of String => String?) do
          get_through_pools(server.uri, AWS::Config::HTTP.new).should eq(200)
          expect_raises(OpenSSL::SSL::Error, /certificate verify failed/) do
            get_through_pools(server.uri, AWS::Config::HTTP.new(ca_bundle: UNTRUSTED_CA))
          end
        end
      end
    end

    it "gives way to a TLS context the caller supplies" do
      with_tls_server do |server|
        context = OpenSSL::SSL::Context::Client.new
        context.ca_certificates = TRUSTED_CA
        http = AWS::Config::HTTP.new(tls: context, ca_bundle: UNTRUSTED_CA)
        get_through_pools(server.uri, http).should eq(200)
      end
    end

    it "is ignored on an http:// endpoint" do
      server = HTTP::Server.new(&.response.print("ok"))
      address = server.bind_tcp("127.0.0.1", 0)
      spawn { server.listen }
      begin
        uri = URI.parse("http://127.0.0.1:#{address.port}")
        get_through_pools(uri, AWS::Config::HTTP.new(ca_bundle: "/nonexistent/ca.pem")).should eq(200)
      ensure
        server.close
      end
    end
  end

  describe "on credential fetches" do
    it "verifies the credential endpoint against the bundle" do
      with_tls_server do |server|
        status = AWS::Auth.with_aws_http_client(server.uri, ca_bundle: TRUSTED_CA) { |client| client.get("/").status_code }
        status.should eq(200)
        expect_raises(OpenSSL::SSL::Error, /certificate verify failed/) do
          AWS::Auth.with_aws_http_client(server.uri, ca_bundle: UNTRUSTED_CA) { |client| client.get("/") }
        end
      end
    end

    it "applies the client's HTTP settings to S3 Express CreateSession" do
      with_tls_server do |server|
        signer = AWS::Core::SigV4Signer.new("s3express", "us-west-2", AWS::CredentialsResolver.static("AKID", "secret"))
        # The server's reply is not a session, so a trusted handshake ends in
        # the parse error rather than a TLS one.
        expect_raises(AWS::Auth::S3ExpressCreateSessionError) do
          AWS::Auth::S3ExpressIdentityCache.new.credentials_for("bucket", server.uri, signer, AWS::Config::HTTP.new(ca_bundle: TRUSTED_CA))
        end
        server.actions.should eq(["GET"])
      end
    end
  end

  describe "resolution" do
    profile = <<-INI
      [default]
      region = us-east-1
      aws_access_key_id = AKIDEXAMPLE
      aws_secret_access_key = secret
      ca_bundle = /from/profile.pem
      INI

    it "takes AWS_CA_BUNDLE over the profile's ca_bundle" do
      AuthSpecHelpers.with_aws_files(config: profile) do
        AuthSpecHelpers.with_env({"AWS_PROFILE" => nil, "AWS_CA_BUNDLE" => "/from/env.pem"} of String => String?) do
          AWS::Config.default.effective_http.ca_bundle.should eq("/from/env.pem")
          AWS::Config.for_profile("default").effective_http.ca_bundle.should eq("/from/env.pem")
        end
      end
    end

    it "falls back to the profile's ca_bundle" do
      AuthSpecHelpers.with_aws_files(config: profile) do
        AuthSpecHelpers.with_env({"AWS_PROFILE" => nil, "AWS_CA_BUNDLE" => nil} of String => String?) do
          AWS::Config.default.effective_http.ca_bundle.should eq("/from/profile.pem")
          AWS::Config.for_profile("default").effective_http.ca_bundle.should eq("/from/profile.pem")
        end
      end
    end

    it "takes an explicit http.ca_bundle over both" do
      AuthSpecHelpers.with_aws_files(config: profile) do
        AuthSpecHelpers.with_env({"AWS_PROFILE" => nil, "AWS_CA_BUNDLE" => "/from/env.pem"} of String => String?) do
          config = AWS::Config.default.with(http: AWS::Config::HTTP.new(ca_bundle: "/from/code.pem"))
          config.effective_http.ca_bundle.should eq("/from/code.pem")
        end
      end
    end

    it "keeps the profile's ca_bundle when the caller replaces http" do
      AuthSpecHelpers.with_aws_files(config: profile) do
        AuthSpecHelpers.with_env({"AWS_PROFILE" => nil, "AWS_CA_BUNDLE" => nil} of String => String?) do
          config = AWS::Config.default.with(http: AWS::Config::HTTP.new(read_timeout: 5.seconds))
          config.effective_http.ca_bundle.should eq("/from/profile.pem")
          config.effective_http.read_timeout.should eq(5.seconds)
        end
      end
    end

    it "applies AWS_CA_BUNDLE to an explicitly composed Config" do
      AuthSpecHelpers.with_env({"AWS_CA_BUNDLE" => "/from/env.pem"} of String => String?) do
        config = AWS::Config.new(region: "us-east-1", credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"))
        config.effective_http.ca_bundle.should eq("/from/env.pem")
      end
    end

    it "uses the profile's bundle for both the role's STS call and the data plane" do
      with_tls_server do |server|
        config_file = <<-INI
          [profile base]
          aws_access_key_id = AKIDEXAMPLE
          aws_secret_access_key = secret

          [profile app]
          region = us-east-1
          role_arn = arn:aws:iam::123456789012:role/role
          source_profile = base
          ca_bundle = #{TRUSTED_CA}
          INI
        AuthSpecHelpers.with_aws_files(config: config_file) do
          AuthSpecHelpers.with_env({
            "AWS_PROFILE" => "app",
            "AWS_CA_BUNDLE" => nil,
            "AWS_ENDPOINT_URL" => server.uri.to_s,
            "AWS_ACCESS_KEY_ID" => nil, "AWS_SECRET_ACCESS_KEY" => nil,
            "AWS_REGION" => nil, "AWS_DEFAULT_REGION" => nil,
          } of String => String?) do
            client = AWS::STS::Client.new(AWS::Config.default)
            client.get_caller_identity(AWS::STS::GetCallerIdentityRequest.new).account.should eq("123456789012")
            server.actions.should eq(["AssumeRole", "GetCallerIdentity"])
          end
        end
      end
    end
  end
end
