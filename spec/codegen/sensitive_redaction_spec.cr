require "../spec_helper"
require "log/spec"
require "../support/stub_http"
require "./support"
require "../../src/aws-sdk/codeartifact"
require "../../src/aws-sdk/mwaa"
require "../../src/aws-sdk/qconnect"
require "../../src/aws-sdk/sts"

# Shapes reaching a Smithy `@sensitive` member get a redacted `inspect`
# so `pp` / logging never prints the plaintext (as smithy-rs `Debug` and
# smithy-go `String()` do).
describe "@sensitive shape redaction" do
  it "redacts modeled-sensitive members on STS Credentials" do
    # Only `SecretAccessKey` is `@sensitive` in the STS model; the SDK
    # follows the model here (the hand-written `AWS::Auth::Credentials` is
    # stricter).
    creds = AWS::STS::Credentials.new(
      access_key_id: "AKIA_visible",
      secret_access_key: "shhhhhh-do-not-leak",
      session_token: "session-tok",
      expiration: Time.utc(2030, 1, 1),
    )
    output = creds.inspect
    output.should contain("AKIA_visible")
    output.should_not contain("shhhhhh-do-not-leak")
    output.should contain("secret_access_key=[REDACTED]")
    output.should contain("session_token=")
    output.should contain("session-tok".inspect)
  end

  it "redacts container-level members when the target shape carries transitive @sensitive" do
    # The member's target transitively contains a sensitive member, so the
    # whole member is redacted on the parent's inspect.
    response = AWS::STS::AssumeRoleResponse.new(
      credentials: AWS::STS::Credentials.new(
        access_key_id: "AKIA_x",
        secret_access_key: "leak-me",
      ),
    )
    output = response.inspect
    output.should_not contain("leak-me")
    output.should contain("credentials=[REDACTED]")
  end

  # `@sensitive` on the structure itself (CodeArtifact
  # `GetAuthorizationTokenResult`) redacts every member.
  it "redacts every member on a whole-struct @sensitive shape" do
    response = AWS::CodeArtifact::GetAuthorizationTokenResponse.new(
      authorization_token: "TOP-SECRET-BEARER-TOKEN",
      expiration: Time.utc(2030, 1, 1),
    )
    output = response.inspect
    output.should_not contain("TOP-SECRET-BEARER-TOKEN")
    output.should contain("authorization_token=[REDACTED]")
    output.should contain("expiration=[REDACTED]")
  end

  it "keeps the response of an operation whose output structure is @sensitive out of the debug log" do
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: %({"authorizationToken":"TOP-SECRET-BEARER-TOKEN"}))
      client = AWS::CodeArtifact::Client.new(AWS::Testing.config)
      ::Log.capture("aws", level: ::Log::Severity::Debug) do |entries|
        client.get_authorization_token(domain: "d")
        entries.check(:debug, /Operation "GetAuthorizationToken" responded with status 200 \(body redacted/)
      end
    end
  end

  # Smithy 1.0 `@enum` strings are synthesized into `Enum` shapes; the
  # synthesis must keep the whole trait bag, including `@sensitive`.
  it "redacts a struct member whose enum target is a legacy-@enum + @sensitive string" do
    # Each member targets a legacy `@enum` + `@sensitive` string.
    cfg = AWS::QConnect::GuardrailContentFilterConfig.new(
      type_: "SEXUAL",
      input_strength: "HIGH",
      output_strength: "MEDIUM",
    )
    output = cfg.inspect
    output.should_not contain("SEXUAL")
    output.should_not contain("HIGH")
    output.should_not contain("MEDIUM")
    output.should contain("type_=[REDACTED]")
    output.should contain("input_strength=[REDACTED]")
    output.should contain("output_strength=[REDACTED]")
  end

  # Error payload structs get the same redaction: MWAA's payload embeds the
  # @sensitive Airflow response document.
  it "redacts sensitive members on error payload structs (MWAA RestApiClientException)" do
    payload = AWS::MWAA::RestApiClientExceptionPayload.new(
      rest_api_status_code: 500,
      rest_api_response: AWS::Document.from_json(%({"secret":"do-not-leak"})),
    )
    output = payload.inspect
    output.should contain("rest_api_status_code=500")
    output.should_not contain("do-not-leak")
    output.should contain("rest_api_response=[REDACTED]")
  end

  it "leaves shapes without any sensitive members alone (no inspect override emitted)" do
    # No inspect override is emitted for shapes with nothing sensitive
    # reachable. `AssumedRoleUser` holds plain strings.
    user = AWS::STS::AssumedRoleUser.new(assumed_role_id: "role-id", arn: "arn:aws:iam::x:role/y")
    output = user.inspect
    output.should contain("role-id")
    output.should contain("arn:aws:iam::x:role/y")
    output.should_not contain("[REDACTED]")
  end
end

# A query-protocol error payload has no message member (the envelope carries
# it), so its redacting `inspect` lists only the payload members. No
# published model has a query error with a message and a sensitive member.
private def model(protocol : String) : String
  <<-JSON
    {
      "com.example#Example": {
        "type": "service",
        "version": "2024-01-01",
        "operations": [{"target": "com.example#Login"}],
        "traits": {
          "aws.api#service": {"sdkId": "Example", "endpointPrefix": "example"},
          "aws.auth#sigv4": {"name": "example"},
          "aws.protocols##{protocol}": {}
        }
      },
      "com.example#Login": {
        "type": "operation",
        "input": {"target": "smithy.api#Unit"},
        "output": {"target": "smithy.api#Unit"},
        "errors": [{"target": "com.example#BadSecret"}]
      },
      "com.example#Secret": {"type": "string", "traits": {"smithy.api#sensitive": {}}},
      "com.example#BadSecret": {
        "type": "structure",
        "members": {
          "Message": {"target": "smithy.api#String"},
          "Secret": {"target": "com.example#Secret"}
        },
        "traits": {"smithy.api#error": "client"}
      }
    }
    JSON
end

private def rendered_error(protocol : String) : String
  CodegenSpecSupport.render_structure(model(protocol), "com.example#BadSecret")
end

describe "a query error payload's redacting inspect" do
  {"awsQuery", "ec2Query"}.each do |protocol|
    it "lists the payload's members but not the message (#{protocol})" do
      source = rendered_error(protocol)
      source.should contain(%(io << " secret="))
      source.should contain(%(io << "[REDACTED]"))
      source.should_not contain("@message.inspect")
      source.should_not contain("message=")
    end
  end

  it "keeps the message in a JSON error payload, which carries it" do
    source = rendered_error("awsJson1_0")
    source.should contain(%(io << " message="))
    source.should contain("@message.inspect")
  end
end
