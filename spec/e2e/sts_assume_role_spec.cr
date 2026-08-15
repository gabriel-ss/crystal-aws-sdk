require "../spec_helper"
require "./harness"
require "../../src/aws-sdk/s3"

# STS AssumeRole through a real socket, then an S3 GetObject signed with
# the returned credentials. Checks that `sts_endpoint_url` routes the
# AssumeRole call and that the assumed credentials reach the data-plane
# signer.
private ASSUME_ROLE_XML = <<-XML
  <AssumeRoleResponse xmlns="https://sts.amazonaws.com/doc/2011-06-15/">
    <AssumeRoleResult>
      <Credentials>
        <AccessKeyId>ASIAASSUMED</AccessKeyId>
        <SecretAccessKey>assumed-secret-key</SecretAccessKey>
        <SessionToken>assumed-session-token</SessionToken>
        <Expiration>2099-01-01T00:00:00Z</Expiration>
      </Credentials>
      <AssumedRoleUser>
        <Arn>arn:aws:sts::123456789012:assumed-role/RoleE2E/e2e-session</Arn>
        <AssumedRoleId>AROAABC:e2e-session</AssumedRoleId>
      </AssumedRoleUser>
    </AssumeRoleResult>
  </AssumeRoleResponse>
  XML

private def role_provider(fx : E2E::LocalHttpFixture)
  source = AWS::CredentialsResolver.static("AKIDSOURCE", "source-secret")
  AWS::Auth::AssumeRoleCredentials.new(
    region: "us-east-1",
    source_credential_provider: source,
    role_arn: "arn:aws:iam::123456789012:role/RoleE2E",
    role_session_name: "e2e-session",
    sts_endpoint_url: "http://127.0.0.1:#{fx.port}",
  )
end

private def role_client(fx : E2E::LocalHttpFixture, provider : AWS::Auth::AssumeRoleCredentials)
  config = AWS::Config.new(
    region: "us-east-1",
    credentials_provider: provider,
    endpoint_url: "http://127.0.0.1:#{fx.port}",
    force_path_style: true,
  )
  AWS::S3::Client.new(config)
end

describe "STS AssumeRole e2e" do
  fx = E2E::LocalHttpFixture.new
  after_all { fx.close }
  before_each { fx.reset }

  it "AssumeRole call routes to sts_endpoint_url and returns parsed temporary credentials" do
    fx.stub("POST", %r{^/$}) do |ctx|
      ctx.response.headers["Content-Type"] = "text/xml"
      ctx.response.print ASSUME_ROLE_XML
    end

    provider = role_provider(fx)

    creds = provider.credentials
    creds.access_key_id.should eq("ASIAASSUMED")
    creds.secret_access_key.should eq("assumed-secret-key")
    creds.session_token.should eq("assumed-session-token")

    fx.requests.size.should eq(1)
    fx.requests[0].method.should eq("POST")
    fx.requests[0].body.should contain("Action=AssumeRole")
    fx.requests[0].body.should contain("RoleArn=arn%3Aaws%3Aiam%3A%3A123456789012%3Arole%2FRoleE2E")
    # Signed with the source credentials.
    fx.requests[0].headers["Authorization"].not_nil!.should contain("Credential=AKIDSOURCE/")
  end

  it "assumed credentials sign the subsequent S3 data-plane call end-to-end" do
    assume_role_hits = 0
    fx.stub("POST", %r{^/$}) do |ctx|
      assume_role_hits += 1
      ctx.response.headers["Content-Type"] = "text/xml"
      ctx.response.print ASSUME_ROLE_XML
    end
    fx.stub_ok("GET", %r{^/bkt/key$}, "data-plane-body")

    provider = role_provider(fx)
    client = role_client(fx, provider)

    result = client.get_object(AWS::S3::GetObjectRequest.new(bucket: "bkt", key: "key"))
    result.body.not_nil!.gets_to_end.should eq("data-plane-body")

    assume_role_hits.should eq(1)
    fx.requests.size.should eq(2)
    fx.requests[0].method.should eq("POST")
    fx.requests[1].method.should eq("GET")
    auth = fx.requests[1].headers["Authorization"].not_nil!
    auth.should contain("Credential=ASIAASSUMED/")
    # The session token goes in X-Amz-Security-Token (S3 Express uses its own header).
    fx.requests[1].headers["X-Amz-Security-Token"]?.should eq("assumed-session-token")
  end

  it "re-signs a retry with refreshed credentials and keeps the S3 invocation ID" do
    provider = role_provider(fx)
    client = role_client(fx, provider)
    refreshed = ASSUME_ROLE_XML.sub("ASIAASSUMED", "ASIAREFRESHED").sub("assumed-session-token", "new-token")
    tokens = [ASSUME_ROLE_XML, refreshed]
    fx.stub("POST", %r{^/$}) do |ctx|
      ctx.response.headers["Content-Type"] = "text/xml"
      ctx.response.print tokens.shift
    end
    fx.stub("GET", %r{^/bkt/key$}) do |ctx|
      if ctx.request.headers["X-Amz-Security-Token"]? == "assumed-session-token"
        provider.invalidate!
        ctx.response.status_code = 503
        ctx.response.print "<Error><Code>SlowDown</Code></Error>"
      else
        ctx.response.print "ok"
      end
    end

    result = client.get_object(AWS::S3::GetObjectRequest.new(bucket: "bkt", key: "key"))
    result.body.not_nil!.gets_to_end.should eq("ok")

    fx.requests.map(&.method).should eq(%w[POST GET POST GET])
    first = fx.requests[1].headers
    second = fx.requests[3].headers
    first["Authorization"].should contain("Credential=ASIAASSUMED/")
    second["Authorization"].should contain("Credential=ASIAREFRESHED/")
    second["X-Amz-Security-Token"].should eq("new-token")
    second["amz-sdk-invocation-id"].should eq(first["amz-sdk-invocation-id"])
  end
end
