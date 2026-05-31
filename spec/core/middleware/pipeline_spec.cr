require "../../spec_helper"
require "../../../src/aws-sdk/core/middleware/pipeline"

private class TaggingMiddleware < AWS::Middleware::Base
  def initialize(@tag : String, @log : Array(String))
  end

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    @log << "before:#{@tag}"
    response = next_call.call(context)
    @log << "after:#{@tag}"
    response
  end
end

private class CallNextTwice < AWS::Middleware::Base
  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    next_call.call(context)
    next_call.call(context)
  end
end

private def dummy_response
  HTTP::Client::Response.new(HTTP::Status::OK, body: "")
end

private def dummy_context
  AWS::Middleware::Context.new(
    request: HTTP::Request.new("GET", "/"),
    endpoint: URI.parse("https://example.amazonaws.com"),
    service: "test",
    region: "us-east-1",
    operation: "Test",
    config: AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
    ),
  )
end

describe AWS::Middleware::Pipeline do
  it "wraps the terminal in declaration order, outer first" do
    log = [] of String
    pipeline = AWS::Middleware::Pipeline.new([
      TaggingMiddleware.new("outer", log),
      TaggingMiddleware.new("inner", log),
    ] of AWS::Middleware::Base)

    pipeline.call(dummy_context) do |_|
      log << "terminal"
      dummy_response
    end

    log.should eq(["before:outer", "before:inner", "terminal", "after:inner", "after:outer"])
  end

  it "invokes the terminal directly with no middlewares" do
    invoked = 0
    AWS::Middleware::Pipeline.new.call(dummy_context) do |_|
      invoked += 1
      dummy_response
    end

    invoked.should eq(1)
  end

  it "lets a middleware invoke next_call multiple times" do
    invoked = 0
    pipeline = AWS::Middleware::Pipeline.new([CallNextTwice.new] of AWS::Middleware::Base)

    pipeline.call(dummy_context) do |_|
      invoked += 1
      dummy_response
    end

    invoked.should eq(2)
  end
end

# `RetryMiddleware` runs each retry on a per-attempt clone: per-attempt
# state is independent, while the `OperationScope` is shared so
# operation-level cancellation reaches every attempt.
describe AWS::Middleware::Context do
  describe "#clone_for_new_attempt" do
    it "clone_for_new_attempt isolates per-attempt mutations from the original" do
      original = AWS::Middleware::Context.new(
        request: ::HTTP::Request.new("GET", "/", body: "orig"),
        endpoint: URI.parse("https://original.example.com"),
        service: "svc",
        region: "us-east-1",
        operation: "OpX",
        config: AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        ),
      )
      original.attempt = 3
      original.request.headers["X-Attempt-1"] = "yes"
      original.__attempt_cancel!

      clone = original.clone_for_new_attempt

      clone.attempt.should eq(3) # copied from original
      clone.attempt = 4
      original.attempt.should eq(3) # not affected by clone mutation

      clone.request.same?(original.request).should be_false
      clone.request.headers.same?(original.request.headers).should be_false
      clone.request.headers["X-Attempt-2"] = "yes"
      original.request.headers["X-Attempt-2"]?.should be_nil

      clone.endpoint.same?(original.endpoint).should be_false
      clone.endpoint.host = "clone.example.com"
      original.endpoint.host.should eq("original.example.com")

      original.attempt_cancelled?.should be_true
      clone.attempt_cancelled?.should be_false
    end

    # `HTTP::Request#dup` shares the memoized `@uri`, so the clone rebuilds the
    # request; middleware such as the S3 vhost rewrite mutates `request.path`.
    it "clone_for_new_attempt isolates request.path" do
      original = AWS::Middleware::Context.new(
        request: ::HTTP::Request.new("GET", "/original/path"),
        endpoint: URI.parse("https://s.example.com"),
        service: "s", region: "r", operation: "o",
        config: AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        ),
      )
      original.request.path # force @uri parse
      clone = original.clone_for_new_attempt
      # Mutate the original's path — MUST NOT leak into the clone.
      original.request.path = "/mutated-by-abandoned-fiber"
      clone.request.path.should eq("/original/path")
    end

    it "clone_for_new_attempt carries the OperationScope by reference (shared cancel scope)" do
      original = AWS::Middleware::Context.new(
        request: ::HTTP::Request.new("GET", "/"),
        endpoint: URI.parse("https://s.example.com"),
        service: "s", region: "r", operation: "o",
        config: AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        ),
      )
      handle = AWS::CancellationHandle.new
      original.scope.push_cancel_handle(handle)

      clone = original.clone_for_new_attempt
      # The outer TimeoutMiddleware broadcasts cancel through the original's
      # scope, so it must see handles the current attempt registered.
      clone.scope.same?(original.scope).should be_true

      new_handle = AWS::CancellationHandle.new
      clone.scope.push_cancel_handle(new_handle)
      original.scope.cancel_handles.should contain(new_handle)

      original.scope.cancel!
      clone.cancelled?.should be_true
    end

    # `clone_for_new_attempt` copies headers from the snapshot `RetryMiddleware`
    # captured before the first attempt, never from the live hash an abandoned
    # attempt's signer may still be writing (dup'ing a hash mid-write can crash).
    it "clone_for_new_attempt copies the captured headers, not the live ones" do
      ctx = AWS::Middleware::Context.new(
        request: ::HTTP::Request.new("GET", "/", ::HTTP::Headers{"X-Baseline" => "original"}),
        endpoint: URI.parse("https://s.example.com"),
        service: "s", region: "r", operation: "o",
        config: AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        ),
      )
      ctx.capture_request_snapshot!
      ctx.request.headers["Authorization"] = "from the abandoned attempt"

      ctx.clone_for_new_attempt.request.headers.should eq(::HTTP::Headers{"X-Baseline" => "original"})
    end
  end
end
