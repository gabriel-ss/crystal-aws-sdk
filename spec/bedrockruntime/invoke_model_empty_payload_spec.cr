require "../spec_helper"
require "../../src/aws-sdk/bedrockruntime"
require "../../src/aws-sdk/codeguruprofiler"

# A present zero-length body on a required `@httpPayload` blob/string is
# the empty value, not absence (Smithy HTTP bindings: "Blob and string
# payloads are the raw message body"). Bedrock Runtime
# `InvokeModelResponse#body` and CodeGuruProfiler `GetProfileResponse` are
# required blob payloads.

describe "required blob @httpPayload empty-body semantics" do
  describe "BedrockRuntime InvokeModelResponse" do
    it "decodes a zero-length 200 response body as empty bytes (not nil)" do
      response = ::HTTP::Client::Response.new(
        200,
        body: "",
        headers: ::HTTP::Headers{"Content-Type" => "application/json"},
      )
      decoded = AWS::BedrockRuntime::InvokeModelResponse.from_response(response)
      decoded.body.should_not be_nil
      decoded.body.not_nil!.size.should eq(0)
    end

    it "decodes a non-empty body as those exact bytes" do
      payload = %({"output":"hi"})
      response = ::HTTP::Client::Response.new(
        200,
        body: payload,
        headers: ::HTTP::Headers{"Content-Type" => "application/json"},
      )
      decoded = AWS::BedrockRuntime::InvokeModelResponse.from_response(response)
      decoded.body.should_not be_nil
      ::String.new(decoded.body.not_nil!).should eq(payload)
    end
  end

  describe "CodeGuruProfiler GetProfileResponse" do
    it "decodes a zero-length 200 response body as empty bytes" do
      response = ::HTTP::Client::Response.new(
        200,
        body: "",
        headers: ::HTTP::Headers{"Content-Type" => "application/json"},
      )
      decoded = AWS::CodeGuruProfiler::GetProfileResponse.from_response(response)
      decoded.profile.should_not be_nil
      decoded.profile.not_nil!.size.should eq(0)
    end
  end
end
