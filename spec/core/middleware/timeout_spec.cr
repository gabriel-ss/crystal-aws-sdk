require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/timeout"
require "../../../src/aws-sdk/core/middleware/retry"

private def make_context(
  *,
  api_call_timeout : Time::Span? = nil,
  api_call_attempt_timeout : Time::Span? = nil,
)
  MiddlewareSpecHelpers.context(config: MiddlewareSpecHelpers.config(api_call_timeout: api_call_timeout, api_call_attempt_timeout: api_call_attempt_timeout))
end

private alias SilentRetry = MiddlewareSpecHelpers::SilentRetry
private alias TestBucket = AWS::RetryTokenBucket

describe AWS::AttemptTimeoutMiddleware do
  it "passes through when Config.api_call_attempt_timeout is nil" do
    mw = AWS::AttemptTimeoutMiddleware.new
    called = false
    response = mw.call(make_context, ->(_ctx : AWS::Middleware::Context) {
      called = true
      HTTP::Client::Response.new(HTTP::Status::OK, body: "")
    })
    called.should be_true
    response.status_code.should eq(200)
  end

  it "raises OperationTimeoutError(:attempt) when the work exceeds the deadline" do
    mw = AWS::AttemptTimeoutMiddleware.new
    ctx = make_context(api_call_attempt_timeout: 10.milliseconds)
    ex = expect_raises(AWS::OperationTimeoutError) do
      mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
        sleep 200.milliseconds
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })
    end
    ex.level.attempt?.should be_true
    ex.deadline.should eq(10.milliseconds)
    ex.elapsed.should be >= 10.milliseconds
  end

  it "returns the response when work completes within the deadline" do
    mw = AWS::AttemptTimeoutMiddleware.new
    ctx = make_context(api_call_attempt_timeout: 1.second)
    response = mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
      HTTP::Client::Response.new(HTTP::Status::OK, body: "fast")
    })
    response.body.should eq("fast")
  end

  it "returns a response that arrives together with the fired timer" do
    # Reporting a timeout for a call that succeeded invites a duplicate write.
    # The busy fiber holds the scheduler past the deadline, so the work fiber's
    # sleep and the deadline expire in the same pass, the sleep first.
    mw = AWS::AttemptTimeoutMiddleware.new
    ctx = make_context(api_call_attempt_timeout: 40.milliseconds)
    response = mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
      spawn do
        started = Time.instant
        while Time.instant - started < 50.milliseconds
        end
      end
      sleep 1.millisecond
      HTTP::Client::Response.new(HTTP::Status::OK, body: "raced")
    })
    response.body.should eq("raced")
  end

  it "propagates exceptions from the inner call unchanged" do
    mw = AWS::AttemptTimeoutMiddleware.new
    ctx = make_context(api_call_attempt_timeout: 1.second)
    expect_raises(IO::Error, "downstream") do
      mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
        raise IO::Error.new("downstream")
      })
    end
  end

  it "pushes its cancel handle onto the context stack while running and pops on return" do
    mw = AWS::AttemptTimeoutMiddleware.new
    ctx = make_context(api_call_attempt_timeout: 1.second)
    seen_depth = -1
    mw.call(ctx, ->(c : AWS::Middleware::Context) {
      seen_depth = c.scope.cancel_handles.size
      HTTP::Client::Response.new(HTTP::Status::OK, body: "")
    })
    seen_depth.should eq(1)
    ctx.scope.cancel_handles.size.should eq(0)
  end

  it "pops the cancel handle even when the inner call raises" do
    mw = AWS::AttemptTimeoutMiddleware.new
    ctx = make_context(api_call_attempt_timeout: 1.second)
    expect_raises(IO::Error) do
      mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
        raise IO::Error.new("oops")
      })
    end
    ctx.scope.cancel_handles.size.should eq(0)
  end

  # A timed-out attempt's work fiber outlives the middleware and its cancel
  # handle; the flag stops it from sending a duplicate request alongside the retry.
  it "AttemptTimeoutMiddleware sets attempt_cancelled? on timeout" do
    ctx = make_context(api_call_attempt_timeout: 5.milliseconds)
    mw = AWS::AttemptTimeoutMiddleware.new
    expect_raises(AWS::OperationTimeoutError) do
      mw.call(ctx, ->(_c : AWS::Middleware::Context) {
        sleep 100.milliseconds
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })
    end
    ctx.attempt_cancelled?.should be_true
  end

  it "cancels ONLY its own handle on timeout — leaves a wrapping operation handle untouched" do
    # The outer operation handle is still on the stack; cancelling it would trip
    # `RetryMiddleware`'s post-backoff cancel guard and abort the operation
    # instead of retrying the attempt.
    mw = AWS::AttemptTimeoutMiddleware.new
    ctx = make_context(api_call_attempt_timeout: 10.milliseconds)
    outer_handle = AWS::CancellationHandle.new
    ctx.scope.push_cancel_handle(outer_handle)
    captured_inner : AWS::CancellationHandle? = nil
    expect_raises(AWS::OperationTimeoutError) do
      mw.call(ctx, ->(c : AWS::Middleware::Context) {
        captured_inner = c.scope.cancel_handles.last
        sleep 200.milliseconds
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })
    end
    captured_inner.not_nil!.cancelled?.should be_true
    outer_handle.cancelled?.should be_false
  end
end

describe AWS::OperationTimeoutMiddleware do
  it "passes through when Config.api_call_timeout is nil" do
    mw = AWS::OperationTimeoutMiddleware.new
    called = false
    mw.call(make_context, ->(_ctx : AWS::Middleware::Context) {
      called = true
      HTTP::Client::Response.new(HTTP::Status::OK, body: "")
    })
    called.should be_true
  end

  it "raises OperationTimeoutError(:operation) when the work exceeds the deadline" do
    mw = AWS::OperationTimeoutMiddleware.new
    ctx = make_context(api_call_timeout: 10.milliseconds)
    ex = expect_raises(AWS::OperationTimeoutError) do
      mw.call(ctx, ->(_ctx : AWS::Middleware::Context) {
        sleep 200.milliseconds
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })
    end
    ex.level.operation?.should be_true
  end

  it "broadcasts cancel across every handle in the stack on timeout" do
    # An operation timeout must also cancel the inner attempt's connection, or
    # the request keeps running server-side after the caller saw the timeout.
    mw = AWS::OperationTimeoutMiddleware.new
    ctx = make_context(api_call_timeout: 10.milliseconds)
    inner_handle = AWS::CancellationHandle.new
    captured = false
    expect_raises(AWS::OperationTimeoutError) do
      mw.call(ctx, ->(c : AWS::Middleware::Context) {
        c.scope.push_cancel_handle(inner_handle)
        captured = true
        sleep 200.milliseconds
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })
    end
    captured.should be_true
    inner_handle.cancelled?.should be_true
  end

  it "sets context.cancelled? so a survived work fiber sees the kill before wire" do
    # A work fiber that outlives the timer (before any connection holds a cancel
    # handle) must still be stopped before the wire; `cancelled?` covers that gap.
    mw = AWS::OperationTimeoutMiddleware.new
    ctx = make_context(api_call_timeout: 10.milliseconds)
    expect_raises(AWS::OperationTimeoutError) do
      mw.call(ctx, ->(_c : AWS::Middleware::Context) {
        sleep 200.milliseconds
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })
    end
    ctx.cancelled?.should be_true
  end

  it "leaves context.cancelled? alone at attempt level" do
    # Retries share the operation scope, so an attempt timeout must not cancel it.
    mw = AWS::AttemptTimeoutMiddleware.new
    ctx = make_context(api_call_attempt_timeout: 10.milliseconds)
    expect_raises(AWS::OperationTimeoutError) do
      mw.call(ctx, ->(_c : AWS::Middleware::Context) {
        sleep 200.milliseconds
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      })
    end
    ctx.cancelled?.should be_false
  end
end

describe "retry + attempt-timeout integration" do
  it "retries when AttemptTimeoutMiddleware raises and consumes a token" do
    # Attempt timeouts are retryable.
    bucket = TestBucket.new
    starting = bucket.available_tokens
    attempt_mw = AWS::AttemptTimeoutMiddleware.new
    retry_mw = SilentRetry.new(max_retries: 2, base_backoff: 1.microsecond, token_bucket: bucket)
    ctx = make_context(api_call_attempt_timeout: 10.milliseconds)

    calls = 0
    terminal = ->(_ctx : AWS::Middleware::Context) {
      calls += 1
      if calls < 3
        sleep 200.milliseconds
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      else
        HTTP::Client::Response.new(HTTP::Status::OK, body: "got it")
      end
    }
    inner = ->(c : AWS::Middleware::Context) { attempt_mw.call(c, terminal) }

    response = retry_mw.call(ctx, inner)
    response.body.should eq("got it")
    calls.should eq(3)
    # Two timeout retries withdraw 2 x TIMEOUT_RETRY_COST; the retried success
    # refunds one.
    expected = starting - AWS::RetryTokenBucket::TIMEOUT_RETRY_COST
    bucket.available_tokens.should eq(expected)
  end

  it "surfaces the OperationTimeoutError when every retry attempt times out" do
    bucket = TestBucket.new
    attempt_mw = AWS::AttemptTimeoutMiddleware.new
    retry_mw = SilentRetry.new(max_retries: 1, base_backoff: 1.microsecond, token_bucket: bucket)
    ctx = make_context(api_call_attempt_timeout: 5.milliseconds)

    calls = 0
    terminal = ->(_ctx : AWS::Middleware::Context) {
      calls += 1
      sleep 50.milliseconds
      HTTP::Client::Response.new(HTTP::Status::OK, body: "")
    }
    inner = ->(c : AWS::Middleware::Context) { attempt_mw.call(c, terminal) }

    ex = expect_raises(AWS::OperationTimeoutError) do
      retry_mw.call(ctx, inner)
    end
    ex.level.attempt?.should be_true
    calls.should eq(2) # initial + 1 retry
  end

  it "retries the attempt when operation+attempt timers coexist and the first attempt is slow" do
    # With both timers set, the attempt timeout cancels only its own handle, so
    # the operation handle stays clean and the retry's post-backoff cancel guard
    # lets the retry run.
    bucket = TestBucket.new
    op_mw = AWS::OperationTimeoutMiddleware.new
    attempt_mw = AWS::AttemptTimeoutMiddleware.new
    retry_mw = SilentRetry.new(max_retries: 2, base_backoff: 1.microsecond, token_bucket: bucket)
    ctx = make_context(
      api_call_timeout: 5.seconds,               # generous: covers full retry window
      api_call_attempt_timeout: 10.milliseconds, # tight: attempt 1 will exceed
    )

    calls = 0
    terminal = ->(_c : AWS::Middleware::Context) {
      calls += 1
      if calls == 1
        sleep 200.milliseconds
        HTTP::Client::Response.new(HTTP::Status::OK, body: "")
      else
        HTTP::Client::Response.new(HTTP::Status::OK, body: "ok")
      end
    }
    attempt_then_terminal = ->(c : AWS::Middleware::Context) { attempt_mw.call(c, terminal) }
    retry_then_attempt = ->(c : AWS::Middleware::Context) { retry_mw.call(c, attempt_then_terminal) }

    response = op_mw.call(ctx, retry_then_attempt)
    response.body.should eq("ok")
    calls.should eq(2)
  end

  # `CancellationContext` is keyed by fiber, so the middleware re-pushes the
  # context inside its spawned work fiber; sub-fetches there (auth refresh,
  # endpoint discovery, S3 Express CreateSession) can then `guard!` against it.
  it "pushes the operation context on the spawned work fiber so sub-fetches see it" do
    ctx = make_context(api_call_attempt_timeout: 500.milliseconds)
    seen_by_work_fiber = false
    terminal = ->(_c : AWS::Middleware::Context) {
      # `cancelled?` is true only if the context is on this fiber's stack.
      _c.scope.cancel!
      seen_by_work_fiber = AWS::CancellationContext.cancelled?
      HTTP::Client::Response.new(HTTP::Status::OK, body: "ok")
    }
    AWS::AttemptTimeoutMiddleware.new.call(ctx, terminal)
    seen_by_work_fiber.should be_true
  end

  # A nested client call (e.g. endpoint discovery) spawns its own work fiber;
  # each spawn re-pushes the parent fiber's whole stack, so the deepest call
  # still sees the outer operation's `attempt_cancelled?`.
  it "inherits the parent fiber's whole stack on each nested spawn" do
    outer_ctx = make_context(api_call_attempt_timeout: 500.milliseconds)
    inner_ctx = make_context(api_call_attempt_timeout: 500.milliseconds)
    saw_outer_from_deepest_fiber = false
    deepest = ->(_c : AWS::Middleware::Context) {
      outer_ctx.__attempt_cancel!
      saw_outer_from_deepest_fiber = AWS::CancellationContext.cancelled?
      HTTP::Client::Response.new(HTTP::Status::OK, body: "ok")
    }
    inner_timeout = ->(_c : AWS::Middleware::Context) {
      AWS::AttemptTimeoutMiddleware.new.call(inner_ctx, deepest)
    }
    AWS::AttemptTimeoutMiddleware.new.call(outer_ctx, inner_timeout)
    saw_outer_from_deepest_fiber.should be_true
  end

  # `scope.disarm_timeouts!` stops the attempt watchdog once the body is handed
  # to the caller: the attempt timeout bounds time to first byte only.
  it "disarm_timeouts! stops the watchdog so long body-reads run past the deadline" do
    ctx = make_context(api_call_attempt_timeout: 10.milliseconds)
    terminal = ->(c : AWS::Middleware::Context) {
      # Headers arrived; the body is about to go to the caller's block.
      c.scope.disarm_timeouts!
      sleep 40.milliseconds
      HTTP::Client::Response.new(HTTP::Status::OK, body: "ok")
    }
    response = AWS::AttemptTimeoutMiddleware.new.call(ctx, terminal)
    response.status_code.should eq(200)
  end

  # `api_call_timeout` bounds the whole call, body read included, so the
  # operation timer does not register for disarm.
  it "operation-timeout does NOT disarm on first-byte (total-call contract preserved)" do
    ctx = make_context(api_call_timeout: 10.milliseconds)
    terminal = ->(c : AWS::Middleware::Context) {
      c.scope.disarm_timeouts!
      sleep 40.milliseconds
      HTTP::Client::Response.new(HTTP::Status::OK, body: "ok")
    }
    expect_raises(AWS::OperationTimeoutError) do
      AWS::OperationTimeoutMiddleware.new.call(ctx, terminal)
    end
  end
end
