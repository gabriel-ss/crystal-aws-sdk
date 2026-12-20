require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/codecatalyst"
require "../../src/aws-sdk/identitystore"
require "../../src/aws-sdk/ivsrealtime"
require "../../src/aws-sdk/jsonprotocol"
require "../../src/aws-sdk/mediastoredata"
require "../../src/aws-sdk/queryprotocol"
require "../../src/aws-sdk/restjsonprotocol"
require "../../src/aws-sdk/restxmlprotocol"

# Modeled error wrappers, shared by all protocol writers: a constructor
# taking every ServiceError kwarg, `raw_body` on modeled and catch-all errors,
# and `__var_`-prefixed locals in the payload `from_xml`.

private class ReaderNamedErrorPayload
  include ::JSON::Serializable
  include ::AWS::Core::ShapeDSL::Lazy
  include ::AWS::Core::ShapeDSL::XmlDecoding

  member reader : ::String, "Reader", xml_read: {name: "Reader", kind: :read_text}

  define_shape_methods
end

describe "modeled-error wrapper surface" do
  it "restJson modeled error carries raw_body and parses the payload" do
    body = %({"Message": "invalid greeting"})
    response = HTTP::Client::Response.new(400, headers: HTTP::Headers{"x-amzn-requestid" => "req-1"})
    err = AWS::RestJsonProtocol::InvalidGreeting.from_response(response, body)
    err.raw_body.should eq(body)
    err.message.should eq("invalid greeting")
    err.payload.message.should eq("invalid greeting")
    err.aws_request_id.should eq("req-1")
    err.http_status_code.should eq(400)
  end

  it "restXml modeled error carries raw_body and parses the payload" do
    body = <<-XML
      <ErrorResponse>
        <Error>
          <Code>ComplexError</Code>
          <Message>boom</Message>
          <TopLevel>Top level</TopLevel>
        </Error>
        <RequestId>rid-1</RequestId>
      </ErrorResponse>
      XML
    response = HTTP::Client::Response.new(403)
    err = AWS::RestXmlProtocol::ComplexError.from_response(response, body)
    err.raw_body.should eq(body)
    err.payload.top_level.should eq("Top level")
    err.http_status_code.should eq(403)
  end

  it "awsQuery modeled error takes the payload positionally and the envelope via kwargs" do
    body = <<-XML
      <ErrorResponse>
        <Error>
          <Type>Sender</Type>
          <Code>ComplexError</Code>
          <Message>envelope message</Message>
          <TopLevel>Top level</TopLevel>
        </Error>
        <RequestId>rid-2</RequestId>
      </ErrorResponse>
      XML
    env = AWS::QueryClient::ErrorEnvelope.new(
      code: "ComplexError", type: "Sender", message: "envelope message", request_id: "rid-2",
    )
    err = AWS::QueryProtocol::ComplexError.from_response(body, env, 400)
    err.raw_body.should eq(body)
    err.payload.top_level.should eq("Top level")
    err.message.should eq("envelope message")
    err.aws_error_type.should eq("Sender")
    err.aws_request_id.should eq("rid-2")
  end

  it "constructs without a payload — every wrapper defaults to the empty payload" do
    err = AWS::RestJsonProtocol::InvalidGreeting.new(message: "boom", http_status_code: 500)
    err.message.should eq("boom")
    err.payload.message.should be_nil
    err.http_status_code.should eq(500)
  end

  it "the modeled message member wins over the message kwarg" do
    payload = AWS::RestJsonProtocol::InvalidGreetingPayload.new(message: "modeled")
    err = AWS::RestJsonProtocol::InvalidGreeting.new(payload, message: "envelope")
    err.message.should eq("modeled")
  end

  it "decodes an error payload member named after the XML reader" do
    # `from_xml` keeps each member's value in a `__var_`-prefixed local,
    # so a member named `Reader` doesn't shadow its `reader` parameter.
    payload = AWS::Core::XML.parse_root("<Error><Reader>r</Reader></Error>") { |reader| ReaderNamedErrorPayload.from_xml(reader) }
    payload.reader.should eq("r")
  end
end

# Modeled JSON errors fall back to the generic aliases (`message` /
# `Message` / `errorMessage`) when the modeled key is absent: services
# often send the message under a different key than the model declares.
# MediaStoreData `ObjectNotFoundException` models `"Message"`.

describe "modeled JSON errors backfill message from generic aliases" do
  it "reads the modeled key when present" do
    body = %({"Message":"modeled message wins"})
    response = ::HTTP::Client::Response.new(404, body: body)
    err = AWS::MediaStoreData::ObjectNotFoundException.from_response(response, body)
    err.message.should eq("modeled message wins")
  end

  it "falls back to lowercase `message` when modeled `Message` is absent" do
    body = %({"message":"lowercase backfill"})
    response = ::HTTP::Client::Response.new(404, body: body)
    err = AWS::MediaStoreData::ObjectNotFoundException.from_response(response, body)
    err.message.should eq("lowercase backfill")
  end

  it "falls back to `errorMessage` when neither `Message` nor `message` is present" do
    body = %({"errorMessage":"errorMessage backfill"})
    response = ::HTTP::Client::Response.new(404, body: body)
    err = AWS::MediaStoreData::ObjectNotFoundException.from_response(response, body)
    err.message.should eq("errorMessage backfill")
  end

  it "leaves message nil when none of the aliases are present" do
    body = %({"unrelated":"field"})
    response = ::HTTP::Client::Response.new(404, body: body)
    err = AWS::MediaStoreData::ObjectNotFoundException.from_response(response, body)
    err.message.should be_nil
  end

  it "tolerates a malformed body" do
    body = "not-json-at-all"
    response = ::HTTP::Client::Response.new(404, body: body)
    err = AWS::MediaStoreData::ObjectNotFoundException.from_response(response, body)
    err.message.should be_nil
  end

  it "tolerates an empty body" do
    response = ::HTTP::Client::Response.new(404, body: "")
    err = AWS::MediaStoreData::ObjectNotFoundException.from_response(response, "")
    err.message.should be_nil
  end
end

# IVSRealTime `AccessDeniedException` models the message as
# `exceptionMessage`; the aliases apply whatever the member is named, as in
# smithy-rs.
describe "modeled JSON errors with non-`message`-named message member" do
  it "surfaces exceptionMessage on IVSRealTime::AccessDeniedException" do
    body = %({"exceptionMessage":"user is not permitted"})
    response = ::HTTP::Client::Response.new(403, body: body)
    err = AWS::IVSRealTime::AccessDeniedException.from_response(response, body)
    err.message.should eq("user is not permitted")
  end

  it "backfills exceptionMessage from generic aliases when the modeled key is absent" do
    body = %({"message":"actually served under `message`"})
    response = ::HTTP::Client::Response.new(403, body: body)
    err = AWS::IVSRealTime::AccessDeniedException.from_response(response, body)
    err.message.should eq("actually served under `message`")
  end
end

# The catch-all `ServiceError.from_response` walks the same aliases.
describe "catch-all JSON ServiceError.from_response walks errorMessage" do
  it "reads errorMessage from the envelope" do
    body = %({"errorMessage":"internal failure detail"})
    response = ::HTTP::Client::Response.new(500, body: body)
    err = AWS::IVSRealTime::ServiceError.from_response(response, body)
    err.message.should eq("internal failure detail")
  end

  it "still reads Message (upper)" do
    body = %({"Message":"legacy modeled shape"})
    response = ::HTTP::Client::Response.new(500, body: body)
    err = AWS::IVSRealTime::ServiceError.from_response(response, body)
    err.message.should eq("legacy modeled shape")
  end

  it "falls back to the HTTP-status stub when no alias is present" do
    body = %({"__type":"OpaqueError","other":"field"})
    response = ::HTTP::Client::Response.new(500, body: body)
    err = AWS::IVSRealTime::ServiceError.from_response(response, body)
    err.message.not_nil!.should contain("HTTP 500")
  end
end

# A modeled error reads its request id from `x-amzn-requestid`, falling
# back to `x-amz-request-id`, which some JSON services send instead —
# the same chain the catch-all `ServiceError.from_response` uses.
private def response_with_request_id_header(name : String) : HTTP::Client::Response
  HTTP::Client::Response.new(400, body: %({"message":"boom"}), headers: HTTP::Headers{name => "rid-1"})
end

describe "JSON / restJson modeled-error `aws_request_id` fallback" do
  it "an awsJson modeled error reads either header" do
    {"x-amzn-requestid", "x-amz-request-id"}.each do |header|
      error = AWS::JsonProtocol::ComplexError.from_response(response_with_request_id_header(header), %({"message":"boom"}))
      error.aws_request_id.should eq("rid-1")
    end
  end

  it "a restJson1 modeled error reads either header" do
    {"x-amzn-requestid", "x-amz-request-id"}.each do |header|
      error = AWS::RestJsonProtocol::ComplexError.from_response(response_with_request_id_header(header), %({"message":"boom"}))
      error.aws_request_id.should eq("rid-1")
    end
  end
end

# Generated restXml error parsing matches the root element by local name
# (`AWS::Core::XML.local_name`), since the reader's `name` keeps a namespace
# prefix (`x:ErrorResponse`).

describe "restXml modeled error parsing handles namespace-prefixed envelopes" do
  it "parses <x:ErrorResponse><x:Error>...</x:Error></x:ErrorResponse> payload fields" do
    # The Smithy fixture uses an unprefixed form; this one is prefixed.
    body = <<-XML
      <?xml version="1.0" encoding="UTF-8"?>
      <x:ErrorResponse xmlns:x="urn:example">
        <x:Error>
          <Type>Sender</Type>
          <Code>ComplexError</Code>
          <Message>Hi</Message>
          <TopLevel>Top level</TopLevel>
          <Nested><Foo>bar</Foo></Nested>
        </x:Error>
      </x:ErrorResponse>
      XML

    response = HTTP::Client::Response.new(400, body: body)
    error = AWS::RestXmlProtocol::ComplexError.from_response(response, body)

    error.payload.top_level.should eq("Top level")
    error.payload.nested.try(&.foo).should eq("bar")
  end
end

# Smithy service-level `errors` apply to every operation. CodeCatalyst and
# IdentityStore declare theirs only there, and they must still dispatch typed.

private def config : AWS::Config
  AWS::Config.new(
    region: "us-west-2",
    credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "SECRETEXAMPLE"),
    bearer_token_provider: AWS::Auth::StaticBearerToken.new("token"),
    max_attempts: 1,
  )
end

describe "service-level errors" do
  it "are dispatched by a restJson1 client" do
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(
        status: 403, body: %({"message":"denied"}),
        headers: HTTP::Headers{"Content-Type" => "application/json", "x-amzn-ErrorType" => "AccessDeniedException"})
      error = expect_raises(AWS::CodeCatalyst::AccessDeniedException) do
        AWS::CodeCatalyst::Client.new(config).get_space(name: "space")
      end
      error.message.should eq("denied")
    end
  end

  it "are dispatched by an awsJson1_1 client" do
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(
        status: 400, body: %({"__type":"ThrottlingException","message":"slow down"}),
        headers: HTTP::Headers{"Content-Type" => "application/x-amz-json-1.1"})
      expect_raises(AWS::IdentityStore::ThrottlingException) do
        AWS::IdentityStore::Client.new(config).describe_user(identity_store_id: "d-1234567890", user_id: "user")
      end
    end
  end
end
