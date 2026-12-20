require "../../spec_helper"
require "../../../src/aws-sdk/restjsonprotocol"
require "../../../src/aws-sdk/restxmlprotocol"

describe AWS::Core::HttpPayload do
  # Blob `@httpPayload` responses are copied (`.dup`): `String#to_slice` is
  # read-only, and JSON blobs (`Base64.decode`) are writable too.

  describe "blob @httpPayload responses return writable Bytes" do
    it "produces a Bytes the caller can mutate" do
      response = ::HTTP::Client::Response.new(200, body: "blob-bytes-here")
      parsed = AWS::RestJsonProtocol::HttpPayloadTraitsInputOutput.from_response(response)

      bytes = parsed.blob
      bytes.should_not be_nil
      bytes.not_nil!.read_only?.should be_false
      bytes.not_nil![0] = 0x78u8
      bytes.not_nil!.size.should eq("blob-bytes-here".bytesize)
    end
  end

  # Smithy `HttpPayloadTraitsWithNoBlobBody` (restJson1 and restXml): an empty
  # body leaves a Blob `@httpPayload` nil, not empty Bytes.

  describe "empty @httpPayload blob bodies decode to nil" do
    it "restJson1: empty body → nil blob member" do
      response = ::HTTP::Client::Response.new(200, body: "")
      parsed = AWS::RestJsonProtocol::HttpPayloadTraitsInputOutput.from_response(response)
      parsed.blob.should be_nil
    end

    it "restXml: empty body → nil blob member" do
      response = ::HTTP::Client::Response.new(200, body: "")
      parsed = AWS::RestXmlProtocol::HttpPayloadTraitsInputOutput.from_response(response)
      parsed.blob.should be_nil
    end
  end
end
