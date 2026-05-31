require "../spec_helper"
require "../../src/aws-sdk/core/middleware/retry"
require "../../src/aws-sdk/core/retryable_file_body"

describe AWS::Core::RetryableFileBody do
  it "RetryableFileBody: rebuild_for_retry gives an independent fd per attempt" do
    path = ::File.tempfile("retryable", &.write("payload".to_slice))
    begin
      first = ::AWS::Core::RetryableFileBody.new(path.path)
      first.read_string(3).should eq("pay")
      second = first.rebuild_for_retry
      second.gets_to_end.should eq("payload")
      first.gets_to_end.should eq("load")
      first.close
      second.close
    ensure
      path.delete
    end
  end
end

describe "AWS::RetryMiddleware with an IO::Memory body" do
  # Each retry attempt gets an independent body (as Rust's
  # `SdkBody::try_clone` does), so an abandoned attempt's in-flight read
  # can't move the position the next attempt reads from.
  it "gives a retry its own IO::Memory body, which a late read by the previous attempt can't move" do
    ctx = AWS::Middleware::Context.new(
      request: ::HTTP::Request.new("PUT", "/", body: ::IO::Memory.new("payload")),
      endpoint: URI.parse("https://s.example.com"),
      service: "s", region: "r", operation: "o",
      config: AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
      ),
    )
    abandoned : ::IO? = nil
    retried = ""
    AWS::RetryMiddleware.new(max_retries: 1, base_backoff: 1.microsecond).call(ctx, ->(attempt : AWS::Middleware::Context) {
      body = attempt.request.body.not_nil!
      if previous = abandoned
        previous.gets_to_end
        retried = body.gets_to_end
        ::HTTP::Client::Response.new(200, body: "")
      else
        abandoned = body
        ::HTTP::Client::Response.new(503, body: "")
      end
    })
    retried.should eq("payload")
  end
end
