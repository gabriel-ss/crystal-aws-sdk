require "../spec_helper"
require "../support/stub_http"
# `aws-sdk/testing` reopens each service `Client` with class-level stubs:
# every `Client.new` in the process is intercepted once a stub is
# registered, and unstubbed operations fall through to the wire method.
require "../../src/aws-sdk/testing"
require "../../src/aws-sdk/sts"

# Constructs its own client, so only class-level stubs can reach it.
private class TokenRefresher
  def initialize
    @sts = AWS::STS::Client.new(AWS::Testing.config)
  end

  def refresh(role_arn : String, session_name : String) : String
    request = AWS::STS::AssumeRoleRequest.new(
      role_arn: role_arn,
      role_session_name: session_name,
    )
    @sts.assume_role(request).credentials!.access_key_id!
  end
end

describe AWS::STS::Client do
  # Class-level stub state is process-wide.
  before_each { AWS::STS::Client.reset_stubs }

  it "falls through to the codegened wire impl when no stub is registered" do
    # `StubHTTP` confirms the call reached the wire rather than no-oping or
    # raising `UnstubbedOperationError`.
    captured_path : ::String? = nil
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured_path = request.resource
        ::HTTP::Client::Response.new(200, body: "<AssumeRoleResponse><AssumeRoleResult><Credentials><AccessKeyId>K</AccessKeyId><SecretAccessKey>S</SecretAccessKey><SessionToken>T</SessionToken><Expiration>2026-01-01T00:00:00Z</Expiration></Credentials></AssumeRoleResult></AssumeRoleResponse>")
      end

      client = AWS::STS::Client.new(AWS::Testing.config)
      response = client.assume_role(AWS::STS::AssumeRoleRequest.new(role_arn: "x", role_session_name: "y"))
      response.credentials.not_nil!.access_key_id.should eq("K")
    end
    captured_path.should_not be_nil
  end

  it "intercepts AWS::STS::Client.new constructed deep inside library code" do
    AWS::STS::Client.stub_assume_role do |_input|
      AWS::STS::AssumeRoleResponse.new(
        credentials: AWS::STS::Credentials.new(
          access_key_id: "ASIAKEY",
          secret_access_key: "secret",
          session_token: "token",
          expiration: Time.utc(2026, 1, 1),
        ),
      )
    end

    refresher = TokenRefresher.new
    refresher.refresh("arn:aws:iam::123:role/X", "session-1").should eq("ASIAKEY")
    refresher.refresh("arn:aws:iam::123:role/Y", "session-2").should eq("ASIAKEY")

    AWS::STS::Client.assume_role_calls.size.should eq(2)
    AWS::STS::Client.assume_role_calls.map(&.role_arn).should eq(["arn:aws:iam::123:role/X", "arn:aws:iam::123:role/Y"])
    AWS::STS::Client.assume_role_calls.map(&.role_session_name).should eq(["session-1", "session-2"])
  end

  it "stub block can raise a codegened exception to exercise error paths" do
    AWS::STS::Client.stub_assume_role do |_|
      raise AWS::STS::ExpiredTokenException.new("token expired")
    end

    client = AWS::STS::Client.new(AWS::Testing.config)
    expect_raises(AWS::STS::ExpiredTokenException, "token expired") do
      client.assume_role(AWS::STS::AssumeRoleRequest.new(role_arn: "x", role_session_name: "y"))
    end
    AWS::STS::Client.assume_role_calls.size.should eq(1)
  end
end

# `allow_unstubbed_calls` resolves instance > class > global. spec_helper
# sets the global to `true` for wire-path specs; these flip individual
# levels to `false`.
describe "allow_unstubbed_calls resolution" do
  # Reset the class override afterwards too: a leftover `false` would block
  # the wire path in every sibling spec that relies on the global `true`.
  before_each do
    AWS::STS::Client.allow_unstubbed_calls = nil
    AWS::STS::Client.reset_stubs
  end
  after_each do
    AWS::STS::Client.allow_unstubbed_calls = nil
  end

  it "raises when the per-class override flips to false" do
    AWS::STS::Client.allow_unstubbed_calls = false
    client = AWS::STS::Client.new(AWS::Testing.config)
    expect_raises(AWS::Testing::UnstubbedOperationError, /assume_role/) do
      client.assume_role(AWS::STS::AssumeRoleRequest.new(role_arn: "x", role_session_name: "y"))
    end
  end

  it "raises when the per-instance override flips to false even with class=true" do
    AWS::STS::Client.allow_unstubbed_calls = true
    client = AWS::STS::Client.new(AWS::Testing.config)
    client.allow_unstubbed_calls = false
    expect_raises(AWS::Testing::UnstubbedOperationError, /assume_role/) do
      client.assume_role(AWS::STS::AssumeRoleRequest.new(role_arn: "x", role_session_name: "y"))
    end
  end

  it "instance=true overrides class=false back to fallthrough" do
    # Most specific wins.
    AWS::STS::Client.allow_unstubbed_calls = false
    captured_path : ::String? = nil
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured_path = request.resource
        ::HTTP::Client::Response.new(200, body: "<AssumeRoleResponse><AssumeRoleResult><Credentials><AccessKeyId>K</AccessKeyId><SecretAccessKey>S</SecretAccessKey><SessionToken>T</SessionToken><Expiration>2026-01-01T00:00:00Z</Expiration></Credentials></AssumeRoleResult></AssumeRoleResponse>")
      end

      client = AWS::STS::Client.new(AWS::Testing.config)
      client.allow_unstubbed_calls = true
      client.assume_role(AWS::STS::AssumeRoleRequest.new(role_arn: "x", role_session_name: "y"))
    end
    captured_path.should_not be_nil
  end

  it "stubs always fire regardless of allow_unstubbed_calls" do
    # The switch only gates unstubbed calls.
    AWS::STS::Client.allow_unstubbed_calls = false
    AWS::STS::Client.stub_assume_role do |_input|
      AWS::STS::AssumeRoleResponse.new(
        credentials: AWS::STS::Credentials.new(
          access_key_id: "AK", secret_access_key: "SK",
          session_token: "T", expiration: Time.utc(2026, 1, 1),
        ),
      )
    end

    client = AWS::STS::Client.new(AWS::Testing.config)
    response = client.assume_role(AWS::STS::AssumeRoleRequest.new(role_arn: "x", role_session_name: "y"))
    response.credentials.not_nil!.access_key_id.should eq("AK")
  end

  it "AWS::Testing.reset_all_stubs drains every registered Client" do
    # `reset_all_stubs` walks the registry each mocked Client joins on its
    # first stub call.
    AWS::STS::Client.stub_assume_role do |_input|
      AWS::STS::AssumeRoleResponse.new(
        credentials: AWS::STS::Credentials.new(
          access_key_id: "registered", secret_access_key: "S",
          session_token: "T", expiration: Time.utc(2026, 1, 1),
        ),
      )
    end
    client = AWS::STS::Client.new(AWS::Testing.config)
    client.allow_unstubbed_calls = false
    client.assume_role(role_arn: "x", role_session_name: "y")
    AWS::STS::Client.assume_role_calls.size.should eq(1)

    AWS::Testing.reset_all_stubs
    AWS::STS::Client.assume_role_calls.should be_empty
    expect_raises(AWS::Testing::UnstubbedOperationError, /assume_role/) do
      client.assume_role(role_arn: "x", role_session_name: "y")
    end
  end
end
