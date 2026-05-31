require "../spec_helper"
require "../../src/aws-sdk/testing"
require "../../src/aws-sdk/s3"

# Streaming-output ops are block-form; their stubs return the response and
# the generated override yields it to the caller's block.

describe "AWS::S3 streaming-output stubs" do
  before_each { AWS::S3::Client.reset_stubs }

  it "stubs GetObject and lets the caller block read the body" do
    AWS::S3::Client.stub_get_object do |input|
      input.bucket.should eq "my-bucket"
      input.key.should eq "objects/data.bin"
      AWS::S3::GetObjectResponse.new(
        body: IO::Memory.new("hello world"),
        content_length: 11_i64,
        content_type: "text/plain",
      )
    end

    client = AWS::S3::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
    ))

    captured = ""
    client.get_object(AWS::S3::GetObjectRequest.new(
      bucket: "my-bucket",
      key: "objects/data.bin",
    )) do |resp|
      captured = resp.body.not_nil!.gets_to_end
    end

    captured.should eq "hello world"
  end

  it "tracks the inputs in <op>_calls" do
    AWS::S3::Client.stub_get_object do |_input|
      AWS::S3::GetObjectResponse.new(body: IO::Memory.new(""), content_length: 0_i64)
    end

    client = AWS::S3::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
    ))

    3.times do |i|
      client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "k#{i}")) { |_r| }
    end

    AWS::S3::Client.get_object_calls.size.should eq 3
    AWS::S3::Client.get_object_calls.map(&.key).should eq ["k0", "k1", "k2"]
  end

  it "propagates exceptions raised by the caller's block" do
    AWS::S3::Client.stub_get_object do |_input|
      AWS::S3::GetObjectResponse.new(body: IO::Memory.new("data"), content_length: 4_i64)
    end

    client = AWS::S3::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
    ))

    expect_raises(Exception, /caller's error/) do
      client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "k")) do |_resp|
        raise "caller's error"
      end
    end
  end

  it "propagates exceptions raised by the stub block" do
    AWS::S3::Client.stub_get_object do |_input|
      raise AWS::S3::NoSuchKey.new(
        AWS::S3::NoSuchKeyPayload.new,
        http_status_code: 404,
      )
    end

    client = AWS::S3::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
    ))

    expect_raises(AWS::S3::NoSuchKey) do
      client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "missing")) { |_r| }
    end
  end
end
