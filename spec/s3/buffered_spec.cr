require "../spec_helper"
require "../../src/aws-sdk/testing"
require "../../src/aws-sdk/s3"

# Buffered convenience forms.

describe "AWS::S3::PutObjectRequest#body= overloads" do
  it "accepts a String body and wraps it in IO::Memory" do
    req = AWS::S3::PutObjectRequest.new(bucket: "b", key: "k")
    req.body = "hello, world"
    body = req.body
    body.should be_a(::IO::Memory)
    body.not_nil!.gets_to_end.should eq("hello, world")
  end

  it "accepts a Bytes body and wraps it in IO::Memory" do
    req = AWS::S3::PutObjectRequest.new(bucket: "b", key: "k")
    req.body = "raw bytes".to_slice
    body = req.body
    body.should be_a(::IO::Memory)
    body.not_nil!.gets_to_end.should eq("raw bytes")
  end

  it "still accepts the codegen-typed IO form" do
    req = AWS::S3::PutObjectRequest.new(
      bucket: "b",
      key: "k",
      body: ::IO::Memory.new("from io"),
    )
    req.body.not_nil!.gets_to_end.should eq("from io")
  end
end

describe "AWS::S3::Client#get_object_buffered" do
  before_each { AWS::S3::Client.reset_stubs }
  after_each { AWS::S3::Client.reset_stubs }

  it "consumes the streaming body and returns a struct with a buffered IO::Memory" do
    AWS::S3::Client.stub_get_object do |_input|
      AWS::S3::GetObjectResponse.new(body: ::IO::Memory.new("small payload"))
    end

    client = AWS::S3::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("k", "s"),
    ))
    response = client.get_object_buffered(AWS::S3::GetObjectRequest.new(bucket: "b", key: "k"))
    response.body.not_nil!.gets_to_end.should eq("small payload")
  end

  it "leaves a nil body alone" do
    AWS::S3::Client.stub_get_object do |_input|
      AWS::S3::GetObjectResponse.new
    end

    client = AWS::S3::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("k", "s"),
    ))
    response = client.get_object_buffered(AWS::S3::GetObjectRequest.new(bucket: "b", key: "k"))
    response.body.should be_nil
  end

  it "raises OversizeBufferedResponse when the body exceeds max_bytes" do
    # The error reports both the cap and the bytes read.
    AWS::S3::Client.stub_get_object do |_input|
      AWS::S3::GetObjectResponse.new(body: ::IO::Memory.new("x" * 1_000))
    end

    client = AWS::S3::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("k", "s"),
    ))
    ex = expect_raises(AWS::S3::OversizeBufferedResponse) do
      client.get_object_buffered(AWS::S3::GetObjectRequest.new(bucket: "b", key: "k"), max_bytes: 100_u64)
    end
    ex.max_bytes.should eq(100_u64)
    ex.bytes_seen.should be > 100_u64
  end

  it "accepts a body under the max_bytes cap" do
    AWS::S3::Client.stub_get_object do |_input|
      AWS::S3::GetObjectResponse.new(body: ::IO::Memory.new("small"))
    end

    client = AWS::S3::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("k", "s"),
    ))
    response = client.get_object_buffered(AWS::S3::GetObjectRequest.new(bucket: "b", key: "k"), max_bytes: 1024_u64)
    response.body.not_nil!.gets_to_end.should eq("small")
  end
end
