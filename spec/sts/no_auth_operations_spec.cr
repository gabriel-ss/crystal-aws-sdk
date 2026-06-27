require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/sts"

# The STS model gives `AssumeRoleWithSAML` and `AssumeRoleWithWebIdentity`
# `"smithy.api#auth": []`: the caller authenticates with the assertion or
# token, so these must work without IAM credentials. Codegen emits
# `unsigned: true` and `SigningMiddleware` then skips credential resolution
# and the SigV4 headers (Host is still set).

# Raises if signing tries to resolve credentials.
private class RaisingCredentialsProvider
  include AWS::Auth::CredentialProvider

  def credentials : ::AWS::Auth::Credentials
    raise "credential resolution attempted (signing middleware did NOT short-circuit)"
  end
end

private def sts_client_with_no_creds : AWS::STS::Client
  AWS::STS::Client.new(AWS::Config.new(
    region: "us-east-1",
    credentials_provider: RaisingCredentialsProvider.new,
  ))
end

private ASSUME_ROLE_WEB_IDENTITY_RESPONSE = <<-XML
  <?xml version="1.0" encoding="UTF-8"?>
  <AssumeRoleWithWebIdentityResponse xmlns="https://sts.amazonaws.com/doc/2011-06-15/">
    <AssumeRoleWithWebIdentityResult>
      <Credentials>
        <AccessKeyId>ASIAXEXAMPLE</AccessKeyId>
        <SecretAccessKey>secret-from-web-identity</SecretAccessKey>
        <SessionToken>session-from-web-identity</SessionToken>
        <Expiration>2099-01-01T00:00:00Z</Expiration>
      </Credentials>
    </AssumeRoleWithWebIdentityResult>
    <ResponseMetadata><RequestId>req-1</RequestId></ResponseMetadata>
  </AssumeRoleWithWebIdentityResponse>
  XML

private ASSUME_ROLE_SAML_RESPONSE = <<-XML
  <?xml version="1.0" encoding="UTF-8"?>
  <AssumeRoleWithSAMLResponse xmlns="https://sts.amazonaws.com/doc/2011-06-15/">
    <AssumeRoleWithSAMLResult>
      <Credentials>
        <AccessKeyId>ASIAXSAMLEXAMPLE</AccessKeyId>
        <SecretAccessKey>secret-from-saml</SecretAccessKey>
        <SessionToken>session-from-saml</SessionToken>
        <Expiration>2099-01-01T00:00:00Z</Expiration>
      </Credentials>
    </AssumeRoleWithSAMLResult>
    <ResponseMetadata><RequestId>req-2</RequestId></ResponseMetadata>
  </AssumeRoleWithSAMLResponse>
  XML

describe "STS no-auth operations" do
  it "AssumeRoleWithWebIdentity succeeds without resolving credentials" do
    client = sts_client_with_no_creds
    captured_auth_header = "<unset>"
    captured_amz_date = "<unset>"
    captured_amz_content_sha256 = "<unset>"

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        # "<unset>" means the stub never ran; "<absent>" means no header.
        captured_auth_header = request.headers["Authorization"]? || "<absent>"
        captured_amz_date = request.headers["X-Amz-Date"]? || "<absent>"
        captured_amz_content_sha256 = request.headers["X-Amz-Content-Sha256"]? || "<absent>"
        ::HTTP::Client::Response.new(200, body: ASSUME_ROLE_WEB_IDENTITY_RESPONSE, headers: ::HTTP::Headers{"Content-Type" => "text/xml"})
      end

      response = client.assume_role_with_web_identity(
        role_arn: "arn:aws:iam::123456789012:role/FederatedWebIdentity",
        role_session_name: "spec-session",
        web_identity_token: "fake-oidc-token-from-cognito-or-similar",
      )
      response.credentials.not_nil!.access_key_id.should eq("ASIAXEXAMPLE")
    end

    captured_auth_header.should eq("<absent>")
    captured_amz_date.should eq("<absent>")
    captured_amz_content_sha256.should eq("<absent>")
  end

  it "AssumeRoleWithSAML succeeds without resolving credentials" do
    client = sts_client_with_no_creds
    captured_auth_header = "<unset>"

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured_auth_header = request.headers["Authorization"]? || "<absent>"
        ::HTTP::Client::Response.new(200, body: ASSUME_ROLE_SAML_RESPONSE, headers: ::HTTP::Headers{"Content-Type" => "text/xml"})
      end

      response = client.assume_role_with_saml(
        role_arn: "arn:aws:iam::123456789012:role/TestSaml",
        principal_arn: "arn:aws:iam::123456789012:saml-provider/SAML-test",
        saml_assertion: "PHNhbWxwOlJlc3BvbnNlPjwvc2FtbHA6UmVzcG9uc2U+",
      )
      response.credentials.not_nil!.access_key_id.should eq("ASIAXSAMLEXAMPLE")
    end

    captured_auth_header.should eq("<absent>")
  end

  it "AssumeRole (a normal SigV4-required op) STILL signs and resolves credentials" do
    # Unsigned is per operation: AssumeRole still resolves credentials.
    client = sts_client_with_no_creds
    expect_raises(Exception, /credential resolution attempted/) do
      client.assume_role(
        role_arn: "arn:aws:iam::123456789012:role/AnyRole",
        role_session_name: "spec-session",
      )
    end
  end

  it "an unsigned request gets its Host header from the signing middleware" do
    # At the middleware, since `HTTP::Client` adds a missing Host.
    config = AWS::Config.new(region: "us-east-1", credentials_provider: RaisingCredentialsProvider.new)
    context = AWS::Middleware::Context.new(
      request: ::HTTP::Request.new("POST", "/"),
      endpoint: URI.parse("https://sts.us-east-1.amazonaws.com"),
      service: "sts",
      region: "us-east-1",
      operation: "AssumeRoleWithWebIdentity",
      config: config,
      traits: AWS::Middleware::OperationTraits.new(unsigned: true),
    )
    signer = AWS::Core::SigV4Signer.new("sts", "us-east-1", config.credentials_provider)
    AWS::SigningMiddleware.new(signer).call(context, ->(_context : AWS::Middleware::Context) {
      ::HTTP::Client::Response.new(200, body: "")
    })

    context.request.headers["Host"]?.should eq("sts.us-east-1.amazonaws.com")
    context.request.headers.has_key?("Authorization").should be_false
  end
end
