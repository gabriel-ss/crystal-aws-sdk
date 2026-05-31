require "../../spec_helper"
require "../../support/stub_http"
require "file_utils"
require "./spec_helpers"
require "../../../src/aws-sdk/core/auth"

# `WebIdentityCredentials`: the EKS / IRSA / GitHub Actions OIDC path. The
# OIDC token is the authentication; no SigV4.

private SUCCESS_BODY = <<-XML
  <AssumeRoleWithWebIdentityResponse xmlns="https://sts.amazonaws.com/doc/2011-06-15/">
    <AssumeRoleWithWebIdentityResult>
      <Credentials>
        <AccessKeyId>ASIA_WI</AccessKeyId>
        <SecretAccessKey>secret-wi</SecretAccessKey>
        <SessionToken>session-wi</SessionToken>
        <Expiration>2030-06-01T00:00:00Z</Expiration>
      </Credentials>
      <AssumedRoleUser>
        <AssumedRoleId>AROAEXAMPLEID:web-id-session</AssumedRoleId>
        <Arn>arn:aws:sts::111122223333:assumed-role/WebIdentityRole/web-id-session</Arn>
      </AssumedRoleUser>
    </AssumeRoleWithWebIdentityResult>
  </AssumeRoleWithWebIdentityResponse>
  XML

private ERROR_BODY = <<-XML
  <ErrorResponse xmlns="https://sts.amazonaws.com/doc/2011-06-15/">
    <Error>
      <Type>Sender</Type>
      <Code>InvalidIdentityToken</Code>
      <Message>The web identity token is invalid</Message>
    </Error>
    <RequestId>req-id-wi-error</RequestId>
  </ErrorResponse>
  XML

private def with_token_file(contents : String, &)
  path = ::File.tempname("web-identity-token", "")
  ::File.write(path, contents)
  yield path
ensure
  path.try { |p| ::FileUtils.rm_rf(p) }
end

describe AWS::Auth::WebIdentityCredentials do
  describe ".resolve" do
    it "returns nil when NEITHER env var is set (no intent expressed)" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_WEB_IDENTITY_TOKEN_FILE" => nil,
        "AWS_ROLE_ARN"                => nil,
      } of String => String?) do
        AWS::Auth::WebIdentityCredentials.resolve.should be_nil
      end
    end

    # As in Go's `webIdentityProvider`: a token file alone is clear intent, so a
    # missing role ARN raises; a role ARN alone is common in tooling that uses
    # other credentials, so it falls through.

    it "raises when AWS_WEB_IDENTITY_TOKEN_FILE is set but AWS_ROLE_ARN is absent" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_WEB_IDENTITY_TOKEN_FILE" => "/tmp/whatever",
        "AWS_ROLE_ARN"                => nil,
      } of String => String?) do
        expect_raises(AWS::Auth::WebIdentityMissingRoleArnError, /AWS_ROLE_ARN is absent/) do
          AWS::Auth::WebIdentityCredentials.resolve
        end
      end
    end

    it "returns nil when AWS_ROLE_ARN is set but AWS_WEB_IDENTITY_TOKEN_FILE is absent (Terraform-in-CI shape)" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_WEB_IDENTITY_TOKEN_FILE" => nil,
        "AWS_ROLE_ARN"                => "arn:aws:iam::123:role/X",
      } of String => String?) do
        AWS::Auth::WebIdentityCredentials.resolve.should be_nil
      end
    end

    # An exported-empty token file var is treated as unset (`.presence`).
    it "returns nil when AWS_WEB_IDENTITY_TOKEN_FILE is exported empty AND AWS_ROLE_ARN is absent" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_WEB_IDENTITY_TOKEN_FILE" => "",
        "AWS_ROLE_ARN"                => nil,
      } of String => String?) do
        AWS::Auth::WebIdentityCredentials.resolve.should be_nil
      end
    end

    it "treats an exported-empty AWS_ROLE_ARN as absent, so a token file alone still raises" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_WEB_IDENTITY_TOKEN_FILE" => "/tmp/whatever",
        "AWS_ROLE_ARN"                => "",
      } of String => String?) do
        expect_raises(AWS::Auth::WebIdentityMissingRoleArnError) do
          AWS::Auth::WebIdentityCredentials.resolve
        end
      end
    end

    it "keeps AWS_ENDPOINT_URL_STS off the STS call when the profile sets ignore_configured_endpoint_urls" do
      profile = <<-INI
        [default]
        region = us-east-1
        ignore_configured_endpoint_urls = true
        INI
      with_token_file("token") do |path|
        AuthSpecHelpers.with_isolated_aws(config: profile) do
          AuthSpecHelpers.with_env({
            "AWS_WEB_IDENTITY_TOKEN_FILE" => path,
            "AWS_ROLE_ARN"                => "arn:aws:iam::111122223333:role/WebIdentityRole",
            "AWS_ENDPOINT_URL_STS"        => "http://sts-mock.example",
          } of String => String?) do
            hosts = [] of String?
            StubHTTP.wrap do
              StubHTTP.stub(:post, /.*/).to_return do |request|
                hosts << request.headers["Host"]?
                HTTP::Client::Response.new(200, body: SUCCESS_BODY)
              end
              AWS::Auth::WebIdentityCredentials.resolve.not_nil!.credentials.access_key_id.should eq("ASIA_WI")
            end
            hosts.should eq(["sts.us-east-1.amazonaws.com"])
          end
        end
      end
    end

    it "picks up use_fips_endpoint / use_dualstack_endpoint from the active profile (FedRAMP IRSA)" do
      # FedRAMP EKS sets `use_fips_endpoint = true` in shared config;
      # AssumeRoleWithWebIdentity must use FIPS STS like the data plane.
      cfg = <<-INI
        [default]
        region = us-gov-east-1
        use_fips_endpoint = true
        use_dualstack_endpoint = true
        INI
      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        AuthSpecHelpers.with_env({
          "AWS_WEB_IDENTITY_TOKEN_FILE" => "/tmp/token",
          "AWS_ROLE_ARN"                => "arn:aws-us-gov:iam::123:role/X",
        } of String => String?) do
          provider = AWS::Auth::WebIdentityCredentials.resolve.not_nil!
          provider.@use_fips.should be_true
          provider.@use_dualstack.should be_true
        end
      end
    end
  end

  describe "#refresh (success)" do
    it "reads the token file and exchanges it at STS" do
      with_token_file("oidc-jwt-token") do |token_path|
        provider = AWS::Auth::WebIdentityCredentials.new(
          token_file: token_path,
          role_arn: "arn:aws:iam::123:role/WebIdentityRole",
          region: "us-east-1",
        )

        StubHTTP.wrap do
          StubHTTP.stub(:post, /sts\.us-east-1\.amazonaws\.com/).to_return(status: 200, body: SUCCESS_BODY)
          creds = provider.credentials
          creds.access_key_id.should eq("ASIA_WI")
          creds.session_token.should eq("session-wi")
        end
      end
    end

    # `Credentials#account_id` comes from `AssumedRoleUser/Arn` for
    # account-routed endpoints, as in Go.
    it "extracts account_id from AssumedRoleUser.Arn" do
      with_token_file("oidc-jwt-token") do |token_path|
        provider = AWS::Auth::WebIdentityCredentials.new(
          token_file: token_path,
          role_arn: "arn:aws:iam::111122223333:role/WebIdentityRole",
          region: "us-east-1",
        )

        StubHTTP.wrap do
          StubHTTP.stub(:post, /sts\.us-east-1\.amazonaws\.com/).to_return(status: 200, body: SUCCESS_BODY)
          provider.credentials.account_id.should eq("111122223333")
        end
      end
    end

    it "POSTs the right Action/Version/RoleArn/WebIdentityToken form body" do
      # Asserts the request form, since mocked responses wouldn't catch a wrong
      # Action or missing token. The token file ends in a newline (as most
      # mounts do), which must be stripped.
      with_token_file("oidc-jwt-token-payload\n") do |token_path|
        provider = AWS::Auth::WebIdentityCredentials.new(
          token_file: token_path,
          role_arn: "arn:aws:iam::123:role/Pinned",
          role_session_name: "pinned-wi-session",
          region: "us-east-1",
        )

        seen_body : String? = nil
        seen_content_type : String? = nil
        StubHTTP.wrap do
          StubHTTP.stub(:post, /sts\.us-east-1\.amazonaws\.com/).to_return do |request|
            seen_body = request.body.try(&.gets_to_end)
            seen_content_type = request.headers["Content-Type"]?
            ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
          end
          provider.credentials
        end

        seen_content_type.should eq("application/x-www-form-urlencoded")
        params = ::URI::Params.parse(seen_body.not_nil!)
        params["Action"].should eq("AssumeRoleWithWebIdentity")
        params["Version"].should eq("2011-06-15")
        params["RoleArn"].should eq("arn:aws:iam::123:role/Pinned")
        params["RoleSessionName"].should eq("pinned-wi-session")
        params["WebIdentityToken"].should eq("oidc-jwt-token-payload")
      end
    end
  end

  describe "#refresh (token rotation across InvalidIdentityToken retries)" do
    # The token file is read inside the InvalidIdentityToken retry loop, so a
    # token kubelet rotates between attempts is picked up. Generic 5xx retries
    # are STS::Client's RetryMiddleware, which reuses the same input.
    it "re-reads the token file on each InvalidIdentityToken retry attempt" do
      AWS::Auth::WebIdentityCredentials.identity_token_retry_delay = 0.seconds
      begin
        with_token_file("first-token") do |token_path|
          provider = AWS::Auth::WebIdentityCredentials.new(
            token_file: token_path,
            role_arn: "arn:aws:iam::123:role/Rotating",
            region: "us-east-1",
          )

          seen_tokens = [] of String
          attempt = 0
          StubHTTP.wrap do
            StubHTTP.stub(:post, /sts\.us-east-1\.amazonaws\.com/).to_return do |req|
              attempt += 1
              body = req.body.try(&.gets_to_end) || ""
              params = ::URI::Params.parse(body)
              seen_tokens << params["WebIdentityToken"]
              if attempt == 1
                # Rotate the token file before the retry, as kubelet would.
                ::File.write(token_path, "rotated-token")
                ::HTTP::Client::Response.new(400, body: ERROR_BODY)
              else
                ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
              end
            end
            provider.credentials
          end

          seen_tokens.size.should eq(2)
          seen_tokens[0].should eq("first-token")
          seen_tokens[1].should eq("rotated-token")
        end
      ensure
        AWS::Auth::WebIdentityCredentials.identity_token_retry_delay = 1.second
      end
    end
  end

  describe "#refresh (error envelope)" do
    it "wraps a typed STS error as STSAuthenticationError once the retry budget is spent" do
      AWS::Auth::WebIdentityCredentials.identity_token_retry_delay = 0.seconds
      begin
        with_token_file("expired-token") do |token_path|
          provider = AWS::Auth::WebIdentityCredentials.new(
            token_file: token_path,
            role_arn: "arn:aws:iam::123:role/WebIdentityRole",
            region: "us-east-1",
          )

          attempts = 0
          StubHTTP.wrap do
            StubHTTP.stub(:post, /sts\.us-east-1\.amazonaws\.com/).to_return do |_request|
              attempts += 1
              ::HTTP::Client::Response.new(400, body: ERROR_BODY)
            end
            err = expect_raises(AWS::Auth::STSAuthenticationError) { provider.credentials }
            err.aws_error_code.should eq("InvalidIdentityToken")
            err.http_status_code.should eq(400)
            err.message.not_nil!.should contain("invalid")
            err.cause.should be_a(AWS::STS::InvalidIdentityTokenException)
          end
          attempts.should eq(3)
        end
      ensure
        AWS::Auth::WebIdentityCredentials.identity_token_retry_delay = 1.second
      end
    end
  end

  # The STS host uses the partition's `dns_suffix`, as AssumeRole does.
  describe "STS host partition routing" do
    it "routes cn-* regions to the .com.cn DNS suffix" do
      with_token_file("token-for-china") do |token_path|
        provider = AWS::Auth::WebIdentityCredentials.new(
          token_file: token_path,
          role_arn: "arn:aws-cn:iam::123:role/IRSA",
          region: "cn-north-1",
        )
        StubHTTP.wrap do
          StubHTTP.stub(:post, /sts\.cn-north-1\.amazonaws\.com\.cn/).to_return(status: 200, body: SUCCESS_BODY)
          creds = provider.credentials
          creds.access_key_id.should eq("ASIA_WI")
        end
      end
    end
  end

  # With no region given, the role ARN's partition picks the default
  # region, so aws-cn / aws-us-gov fleets don't fall back to `us-east-1`.
  describe "partition-aware region fallback" do
    it "uses cn-north-1 when role_arn is aws-cn and no region supplied" do
      provider = AWS::Auth::WebIdentityCredentials.new(
        token_file: "/tmp/dummy",
        role_arn: "arn:aws-cn:iam::123:role/IRSA",
      )
      provider.@region.should eq("cn-north-1")
    end

    it "falls back to us-east-1 for standard aws partition" do
      provider = AWS::Auth::WebIdentityCredentials.new(
        token_file: "/tmp/dummy",
        role_arn: "arn:aws:iam::123:role/IRSA",
      )
      provider.@region.should eq("us-east-1")
    end

    it "explicit region kwarg wins over ARN partition inference" do
      provider = AWS::Auth::WebIdentityCredentials.new(
        token_file: "/tmp/dummy",
        role_arn: "arn:aws-cn:iam::123:role/IRSA",
        region: "eu-west-1",
      )
      provider.@region.should eq("eu-west-1")
    end
  end

  describe "#async_refresh?" do
    it "opts into background refresh" do
      # STS round-trip plus a propagation retry loop.
      provider = AWS::Auth::WebIdentityCredentials.new(
        token_file: "/tmp/does-not-need-to-exist",
        role_arn: "arn:aws:iam::123:role/Irsa",
        region: "us-east-1",
      )
      provider.async_refresh?.should be_true
    end
  end
end
