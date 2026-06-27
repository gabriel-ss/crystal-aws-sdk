require "digest/crc32"
require "../../spec_helper"
require "../../support/middleware_context"
require "../../support/stub_http"
require "../../../src/aws-sdk/dynamodb"
require "../../../src/aws-sdk/core/middleware/dynamodb_response_crc32"

# DynamoDB's legacy `X-Amz-Crc32` header: decimal CRC32 of the JSON response
# body. DynamoDB has no `@httpChecksum` trait, so this is its only check.

private def context_for(response_streaming : Bool = false) : AWS::Middleware::Context
  MiddlewareSpecHelpers.context(method: "POST", traits: AWS::Middleware::OperationTraits.new(response_streaming: response_streaming))
end

private def response_with_body(body : String, crc32 : String? = "auto", status : Int32 = 200) : ::HTTP::Client::Response
  headers = ::HTTP::Headers.new
  if crc32 == "auto"
    headers["X-Amz-Crc32"] = ::Digest::CRC32.checksum(body).to_s
  elsif crc32
    headers["X-Amz-Crc32"] = crc32
  end
  ::HTTP::Client::Response.new(status, body: body, headers: headers)
end

describe AWS::DynamoDbResponseCrc32Middleware do
  it "passes a matching-CRC response through unchanged" do
    body = %({"TableNames":[]})
    next_call = ->(_ctx : AWS::Middleware::Context) { response_with_body(body) }
    result = AWS::DynamoDbResponseCrc32Middleware.new.call(context_for, next_call)
    result.status_code.should eq(200)
    result.body.should eq(body)
  end

  it "raises ChecksumMismatchError when computed CRC does not match X-Amz-Crc32" do
    body = %({"TableNames":[]})
    tampered_body = %({"TableNames":["evil"]})
    # The header carries the CRC of the original body.
    next_call = ->(_ctx : AWS::Middleware::Context) do
      headers = ::HTTP::Headers.new
      headers["X-Amz-Crc32"] = ::Digest::CRC32.checksum(body).to_s
      ::HTTP::Client::Response.new(200, body: tampered_body, headers: headers)
    end
    expect_raises(AWS::ChecksumMismatchError, /CRC32/) do
      AWS::DynamoDbResponseCrc32Middleware.new.call(context_for, next_call)
    end
  end

  it "does not validate non-success responses" do
    # The real error must surface, not a checksum mismatch.
    next_call = ->(_ctx : AWS::Middleware::Context) { response_with_body("{}", crc32: "1", status: 400) }
    result = AWS::DynamoDbResponseCrc32Middleware.new.call(context_for, next_call)
    result.status_code.should eq(400)
  end

  it "does not validate streaming-output responses" do
    # The body belongs to the caller.
    next_call = ->(_ctx : AWS::Middleware::Context) { response_with_body("streamed-bytes", crc32: "1") }
    result = AWS::DynamoDbResponseCrc32Middleware.new.call(context_for(response_streaming: true), next_call)
    result.status_code.should eq(200)
  end

  it "passes through unchanged when the header is absent" do
    body = %({"TableNames":[]})
    next_call = ->(_ctx : AWS::Middleware::Context) { response_with_body(body, crc32: nil) }
    result = AWS::DynamoDbResponseCrc32Middleware.new.call(context_for, next_call)
    result.status_code.should eq(200)
  end

  it "treats an unparseable X-Amz-Crc32 header as a transient mismatch" do
    body = %({"TableNames":[]})
    next_call = ->(_ctx : AWS::Middleware::Context) { response_with_body(body, crc32: "not-a-number") }
    expect_raises(AWS::ChecksumMismatchError, /unparseable/) do
      AWS::DynamoDbResponseCrc32Middleware.new.call(context_for, next_call)
    end
  end

  it "is wired into the DynamoDB client" do
    client = AWS::DynamoDB::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
      max_attempts: 1,
    ))
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: %({"TableNames":[]}), headers: ::HTTP::Headers{"X-Amz-Crc32" => "1"})
      expect_raises(AWS::ChecksumMismatchError, /CRC32/) do
        client.list_tables(AWS::DynamoDB::ListTablesRequest.new)
      end
    end
  end
end
