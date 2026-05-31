require "../spec_helper"
require "../../src/aws-sdk/sagemakerruntimehttp2"

# SageMakerRuntimeHTTP2's only operation is bidirectional (HTTP/2) and is
# filtered out. The empty manifest must still compile
# (`[] of NamedTuple(...)`, not a bare `{}`).

describe "all-ops-filtered service" do
  it "AWS::SageMakerRuntimeHTTP2::Client constructs cleanly" do
    config = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    )
    client = AWS::SageMakerRuntimeHTTP2::Client.new(config)
    client.should be_a(AWS::SageMakerRuntimeHTTP2::Client)
  end

  it "OPERATIONS is empty (zero operations remain after filtering)" do
    AWS::SageMakerRuntimeHTTP2::Client::OPERATIONS.size.should eq(0)
  end

  it "does NOT define a method for the filtered op" do
    has_method = {{ AWS::SageMakerRuntimeHTTP2::Client.methods.any? { |m| m.name.stringify == "invoke_endpoint_with_bidirectional_stream" } }}
    has_method.should be_false
  end
end
