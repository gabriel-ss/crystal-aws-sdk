require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/sdk_invocation_headers"

private def fixture_context : AWS::Middleware::Context
  MiddlewareSpecHelpers.context(method: "POST")
end

private NOOP = ->(_c : AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

describe AWS::SdkInvocationHeadersMiddleware do
  it "stamps amz-sdk-invocation-id as a UUID on the first attempt" do
    ctx = fixture_context
    AWS::SdkInvocationHeadersMiddleware.new(max_retries: 2).call(ctx, NOOP)
    id = ctx.request.headers["amz-sdk-invocation-id"]
    id.should match(/^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/)
  end

  it "stamps amz-sdk-request with attempt=1 for the first attempt (context.attempt == 0)" do
    ctx = fixture_context
    AWS::SdkInvocationHeadersMiddleware.new(max_retries: 2).call(ctx, NOOP)
    ctx.request.headers["amz-sdk-request"].should eq("attempt=1; max=3")
  end

  it "respects a caller-supplied amz-sdk-invocation-id" do
    ctx = fixture_context
    ctx.request.headers["amz-sdk-invocation-id"] = "caller-trace-id"
    AWS::SdkInvocationHeadersMiddleware.new(max_retries: 2).call(ctx, NOOP)
    ctx.request.headers["amz-sdk-invocation-id"].should eq("caller-trace-id")
  end

  # Retries go through `clone_for_new_attempt`, which rebuilds headers from the
  # snapshot; the id must survive so AWS can dedupe retried non-idempotent calls.
  it "carries the invocation-id across real clone_for_new_attempt (retry) — same UUID" do
    ctx = fixture_context
    ctx.capture_request_snapshot! # matches RetryMiddleware's pre-attempt-1 capture
    mw = AWS::SdkInvocationHeadersMiddleware.new(max_retries: 2)
    mw.call(ctx, NOOP)
    invocation_id = ctx.request.headers["amz-sdk-invocation-id"]

    clone = ctx.clone_for_new_attempt
    clone.attempt += 1
    mw.call(clone, NOOP)
    clone.request.headers["amz-sdk-invocation-id"].should eq(invocation_id)
    clone.request.headers["amz-sdk-request"].should eq("attempt=2; max=3")

    clone2 = clone.clone_for_new_attempt
    clone2.attempt += 1
    mw.call(clone2, NOOP)
    clone2.request.headers["amz-sdk-invocation-id"].should eq(invocation_id)
    clone2.request.headers["amz-sdk-request"].should eq("attempt=3; max=3")
  end
end
