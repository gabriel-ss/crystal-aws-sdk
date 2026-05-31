require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/s3"

# Generated `wait_until_bucket_exists` polls `head_bucket`: success returns
# the response, a `NotFound` error retries. A HEAD response has no body, so
# the error comes from the 404 alone.

private SLEPT      = [] of Time::Span
private SLEEP_SHIM = ->(d : Time::Span) {
  SLEPT << d
  nil
}

private def s3_client : AWS::S3::Client
  AWS::S3::Client.new(AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
    force_path_style: true,
  ))
end

describe "AWS::S3::Client#wait_until_bucket_exists" do
  before_each { SLEPT.clear; AWS::Waiters.sleep_fn = SLEEP_SHIM }
  after_each { AWS::Waiters.sleep_fn = ->(d : Time::Span) { ::sleep d } }

  it "returns immediately when the bucket exists on the first poll" do
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: "")
      result = s3_client.wait_until_bucket_exists(AWS::S3::HeadBucketRequest.new(bucket: "my-bucket"), max_wait: 5.minutes)
      result.should be_a(AWS::S3::HeadBucketResponse)
    end
    SLEPT.should be_empty
  end

  it "retries on NotFound and succeeds once the bucket appears" do
    call_count = 0
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |_request|
        call_count += 1
        if call_count < 3
          ::HTTP::Client::Response.new(404, body: "", headers: ::HTTP::Headers.new)
        else
          ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers.new)
        end
      end

      result = s3_client.wait_until_bucket_exists(
        AWS::S3::HeadBucketRequest.new(bucket: "my-bucket"),
        max_attempts: 10,
        max_wait: 5.minutes,
      )
      result.should be_a(AWS::S3::HeadBucketResponse)
    end
    call_count.should eq(3)
    # Two backoffs, each between 5s and its cap (5s, then 10s).
    SLEPT.size.should eq(2)
    SLEPT[0].should be <= 5.seconds
    SLEPT[1].should be <= 10.seconds
  end

  it "gives up after max_attempts when the bucket never appears" do
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 404, body: "")

      expect_raises(AWS::Waiters::WaiterFailed, /exhausted/) do
        s3_client.wait_until_bucket_exists(
          AWS::S3::HeadBucketRequest.new(bucket: "missing-bucket"),
          max_attempts: 3,
          max_wait: 5.minutes,
        )
      end
    end
  end
end

# `BucketNotExists` succeeds when `HeadBucket` raises `NotFound`, so there is
# no output to return: the method returns `Nil` and must not touch the
# (absent) response.
describe "AWS::S3::Client#wait_until_bucket_not_exists" do
  before_each { SLEPT.clear; AWS::Waiters.sleep_fn = SLEEP_SHIM }
  after_each { AWS::Waiters.sleep_fn = ->(d : Time::Span) { ::sleep d } }

  it "returns nil — not NilAssertionError — when the bucket is already gone" do
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 404, body: "")
      result = s3_client.wait_until_bucket_not_exists(AWS::S3::HeadBucketRequest.new(bucket: "my-bucket"), max_wait: 5.minutes)
      result.should be_nil
    end
    SLEPT.should be_empty
  end

  it "retries while the bucket still exists and succeeds once it's gone" do
    call_count = 0
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |_request|
        call_count += 1
        if call_count < 3
          ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers.new)
        else
          ::HTTP::Client::Response.new(404, body: "", headers: ::HTTP::Headers.new)
        end
      end

      result = s3_client.wait_until_bucket_not_exists(
        AWS::S3::HeadBucketRequest.new(bucket: "my-bucket"),
        max_attempts: 10,
        max_wait: 5.minutes,
      )
      result.should be_nil
    end
    call_count.should eq(3)
  end
end

describe "S3 waiter signature" do
  # `max_wait` has no default: no single budget suits all AWS waiters, so the
  # caller sets it explicitly.
  it "S3 wait_until_object_exists requires max_wait as a keyword argument" do
    params = {{
               AWS::S3::Client.methods
                 .find { |m| m.name.stringify == "wait_until_object_exists" }
                 .args
                 .map { |a| {name: a.name.stringify, has_default: a.default_value.is_a?(Nop) ? false : true} }
             }}
    max_wait = params.find { |p| p[:name] == "max_wait" }
    max_wait.should_not be_nil
    max_wait.not_nil![:has_default].should be_false
  end
end
