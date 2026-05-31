require "../../spec_helper"
require "../../../src/aws-sdk/core/codecs/error_code_extractor"

describe AWS::Core::ErrorCodeExtractor do
  describe ".from_json_body" do
    it "extracts a plain __type" do
      AWS::Core::ErrorCodeExtractor.from_json_body(%({"__type":"ThrottlingException"}))
        .should eq("ThrottlingException")
    end

    it "extracts code as the fallback when __type is absent" do
      AWS::Core::ErrorCodeExtractor.from_json_body(%({"code":"ResourceNotFound"}))
        .should eq("ResourceNotFound")
    end

    it "normalizes the Smithy-shape URN suffix" do
      AWS::Core::ErrorCodeExtractor.from_json_body(%({"__type":"com.amazonaws.dynamodb#ResourceNotFoundException"}))
        .should eq("ResourceNotFoundException")
    end

    it "normalizes the `:url` suffix form" do
      AWS::Core::ErrorCodeExtractor.from_json_body(%({"__type":"ThrottlingException:http://internal.amazon.com/."}))
        .should eq("ThrottlingException")
    end

    it "returns nil on malformed JSON" do
      AWS::Core::ErrorCodeExtractor.from_json_body("not-json").should be_nil
    end

    it "falls through to `code` when __type is null" do
      # A null `__type` falls through to `code`.
      AWS::Core::ErrorCodeExtractor.from_json_body(%({"__type":null,"code":"FallbackCode"}))
        .should eq("FallbackCode")
    end

    it "tolerates a null `code` when __type is present" do
      AWS::Core::ErrorCodeExtractor.from_json_body(%({"code":null,"__type":"PrimaryType"}))
        .should eq("PrimaryType")
    end

    it "returns nil when both __type and code are null" do
      AWS::Core::ErrorCodeExtractor.from_json_body(%({"__type":null,"code":null}))
        .should be_nil
    end

    # As in Go's `GetErrorInfo`, `code` beats `__type` in any order: some
    # services put the shape ID in `__type` and the exception name in `code`.
    it "prefers code over __type, regardless of wire order" do
      AWS::Core::ErrorCodeExtractor.from_json_body(%({"code":"FromCode","__type":"FromType"}))
        .should eq("FromCode")
      AWS::Core::ErrorCodeExtractor.from_json_body(%({"__type":"FromType","code":"FromCode"}))
        .should eq("FromCode")
    end
  end

  # awsQueryCompatible and legacy paths may capitalize `Type` / `Code`.
  describe ".from_json_body case-insensitive keys" do
    [
      %({"__Type": "ThrottlingException"}),
      %({"__TYPE": "ThrottlingException"}),
      %({"Code": "ThrottlingException"}),
      %({"CODE": "ThrottlingException"}),
    ].each do |body|
      it "extracts via #{body}" do
        AWS::Core::ErrorCodeExtractor.from_json_body(body).should eq("ThrottlingException")
      end
    end

    it "does NOT match a bare `Type` key" do
      # Bare `Type` is outside the restJson1 spec; JS, Go, and botocore also match
      # only `__type` and `code`.
      AWS::Core::ErrorCodeExtractor.from_json_body(%({"Type":"Sender"})).should be_nil
    end
  end

  describe ".normalize" do
    it "keeps what follows the FIRST `#` (restJson1 spec)" do
      # restJson1: "take only the contents AFTER the first `#` character".
      AWS::Core::ErrorCodeExtractor.normalize("ns1#ns2#Inner").should eq("ns2#Inner")
    end

    it "returns the input unchanged when no `#` or `:` is present" do
      AWS::Core::ErrorCodeExtractor.normalize("FooError").should eq("FooError")
    end
  end

  describe ".from_response priority" do
    # awsQueryCompatible services (e.g. SQS on awsJson1.0) expose the legacy
    # `<Code>` in `x-amzn-query-error`, which the spec says MUST win. Dispatch
    # and retry both use this ordering.

    it "prefers x-amzn-query-error over X-Amzn-Errortype" do
      resp = HTTP::Client::Response.new(
        HTTP::Status::BAD_REQUEST,
        body: "",
        headers: HTTP::Headers{
          "x-amzn-query-error" => "AccessDenied;Sender",
          "X-Amzn-Errortype"   => "AccessDeniedException",
        },
      )
      AWS::Core::ErrorCodeExtractor.from_response(resp, "").should eq("AccessDenied")
    end

    it "falls through to X-Amzn-Errortype when x-amzn-query-error is absent" do
      resp = HTTP::Client::Response.new(
        HTTP::Status::BAD_REQUEST,
        body: "",
        headers: HTTP::Headers{"X-Amzn-Errortype" => "AccessDeniedException"},
      )
      AWS::Core::ErrorCodeExtractor.from_response(resp, "").should eq("AccessDeniedException")
    end

    it "falls through to the JSON body when neither header is set" do
      resp = HTTP::Client::Response.new(HTTP::Status::BAD_REQUEST, body: %({"__type": "ThrottlingException"}))
      AWS::Core::ErrorCodeExtractor.from_response(resp, resp.body).should eq("ThrottlingException")
    end

    it "treats an empty x-amzn-query-error as absent and falls through" do
      # A blank code before `;` is treated as absent; the spec's MUST covers only
      # non-empty values.
      resp = HTTP::Client::Response.new(
        HTTP::Status::BAD_REQUEST,
        body: "",
        headers: HTTP::Headers{
          "x-amzn-query-error" => " ;Sender",
          "X-Amzn-Errortype"   => "AccessDeniedException",
        },
      )
      AWS::Core::ErrorCodeExtractor.from_response(resp, "").should eq("AccessDeniedException")
    end

    it "treats an empty X-Amzn-Errortype as absent and falls through to the body code" do
      # e.g. a proxy that strips the value but keeps the header.
      resp = HTTP::Client::Response.new(
        HTTP::Status::BAD_REQUEST,
        body: %({"__type": "ThrottlingException"}),
        headers: HTTP::Headers{"X-Amzn-Errortype" => ""},
      )
      AWS::Core::ErrorCodeExtractor.from_response(resp, resp.body).should eq("ThrottlingException")
    end
  end
end
