require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/lambda_recursion_detection"
require "../auth/spec_helpers"

# Inside Lambda (`AWS_LAMBDA_FUNCTION_NAME` set), `_X_AMZN_TRACE_ID` is copied
# into `X-Amzn-Trace-Id` so Lambda can detect recursive invocation chains, as in
# Go's and Ruby's `RecursionDetection`.

private def context_for(headers : ::HTTP::Headers = ::HTTP::Headers.new) : AWS::Middleware::Context
  MiddlewareSpecHelpers.context(method: "POST", headers: headers)
end

private NEXT_CALL = ->(_ctx : AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

private def with_lambda_env(fn_name : String?, trace_id : String?, &)
  AuthSpecHelpers.with_env({
    "AWS_LAMBDA_FUNCTION_NAME" => fn_name,
    "_X_AMZN_TRACE_ID"         => trace_id,
  } of String => String?) do
    yield
  end
end

describe AWS::LambdaRecursionDetectionMiddleware do
  it "stamps X-Amzn-Trace-Id from _X_AMZN_TRACE_ID when inside Lambda" do
    with_lambda_env("my-fn", "Root=1-abc-def;Sampled=1") do
      context = context_for
      AWS::LambdaRecursionDetectionMiddleware.new.call(context, NEXT_CALL)
      context.request.headers["X-Amzn-Trace-Id"]?.should eq("Root=1-abc-def;Sampled=1")
    end
  end

  it "does NOT stamp when AWS_LAMBDA_FUNCTION_NAME is unset (not in Lambda)" do
    # A parent process outside Lambda may still have `_X_AMZN_TRACE_ID` set.
    with_lambda_env(nil, "Root=1-abc-def") do
      context = context_for
      AWS::LambdaRecursionDetectionMiddleware.new.call(context, NEXT_CALL)
      context.request.headers["X-Amzn-Trace-Id"]?.should be_nil
    end
  end

  it "does NOT stamp when _X_AMZN_TRACE_ID is unset" do
    with_lambda_env("my-fn", nil) do
      context = context_for
      AWS::LambdaRecursionDetectionMiddleware.new.call(context, NEXT_CALL)
      context.request.headers["X-Amzn-Trace-Id"]?.should be_nil
    end
  end

  it "does NOT stamp when _X_AMZN_TRACE_ID is empty" do
    with_lambda_env("my-fn", "") do
      context = context_for
      AWS::LambdaRecursionDetectionMiddleware.new.call(context, NEXT_CALL)
      context.request.headers["X-Amzn-Trace-Id"]?.should be_nil
    end
  end

  it "preserves a caller-supplied X-Amzn-Trace-Id header" do
    # Modeled trace-id members and caller instrumentation win over the env value.
    with_lambda_env("my-fn", "Root=1-runtime") do
      headers = ::HTTP::Headers.new
      headers["X-Amzn-Trace-Id"] = "Root=1-caller-supplied"
      context = context_for(headers)
      AWS::LambdaRecursionDetectionMiddleware.new.call(context, NEXT_CALL)
      context.request.headers["X-Amzn-Trace-Id"].should eq("Root=1-caller-supplied")
    end
  end

  it "drops a trace id carrying non-visible-ASCII bytes" do
    # Control bytes are invalid in a header field (RFC 7230); the value is
    # dropped rather than encoded, as Go's `containsNonVisibleASCII` check does.
    with_lambda_env("my-fn", "Root=1-\x01injected") do
      context = context_for
      AWS::LambdaRecursionDetectionMiddleware.new.call(context, NEXT_CALL)
      context.request.headers["X-Amzn-Trace-Id"]?.should be_nil
    end
  end
end
