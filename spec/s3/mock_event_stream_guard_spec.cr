require "../spec_helper"
require "../../src/aws-sdk/testing"
require "../../src/aws-sdk/s3"

# Event-stream operations on a mock client raise
# `UnstubbedOperationError` when unstubbed calls are disallowed, rather
# than making a real network call.

describe AWS::S3::Client do
  it "raises UnstubbedOperationError when select_object_content is called and allow_unstubbed_calls is false" do
    request = AWS::S3::SelectObjectContentRequest.new(
      bucket: "my-bucket",
      key: "my-key",
      expression: "SELECT * FROM S3Object",
      expression_type: "SQL",
      input_serialization: AWS::S3::InputSerialization.new,
      output_serialization: AWS::S3::OutputSerialization.new,
    )

    client = AWS::S3::Client.new(AWS::Testing.config)
    client.allow_unstubbed_calls = false
    expect_raises(AWS::Testing::UnstubbedOperationError, /select_object_content/) do
      client.select_object_content(request) { |_| }
    end
  end
end
