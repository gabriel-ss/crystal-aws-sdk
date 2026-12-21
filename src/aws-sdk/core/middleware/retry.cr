require "openssl"
require "json"
require "xml"
require "./pipeline"
require "./retry_token_bucket"
require "./client_rate_limiter"
require "../codecs/error_code_extractor"
require "../codecs/cbor_errors"
require "../codecs/xml_cursor"
require "../errors"
require "../retryable_file_body"

# Retries transient transport errors, the retryable status codes, and 4xx
# responses carrying a retryable AWS error code (some throttles arrive as
# `400 ThrottlingException`). Full-jitter exponential backoff; each attempt runs
# on a fresh context with `attempt` incremented, so signing re-signs it.
class AWS::RetryMiddleware < AWS::Middleware::Base
  # Standard mode: 3 attempts in total.
  DEFAULT_MAX_RETRIES = 2
  # Base of the full-jitter exponential backoff (AWS SDK family default).
  DEFAULT_BASE_BACKOFF = 1.second

  # Shared with `AWS::ServiceError` so `retryable?` / `throttling?` agree with retry.
  THROTTLING_CODES          = ::AWS::ServiceError::HARDCODED_THROTTLING_CODES
  RETRYABLE_STATUS_CODES    = ::AWS::ServiceError::RETRYABLE_STATUS_CODES
  RETRYABLE_AWS_ERROR_CODES = ::AWS::ServiceError::HARDCODED_RETRYABLE_CODES
  RETRYABLE_AUTH_SKEW_CODES = ::AWS::ServiceError::HARDCODED_AUTH_SKEW_CODES

  # `token_bucket` is the per-client retry budget: retries withdraw from it,
  # first attempts don't. When it runs dry, the last attempt's response or
  # exception is surfaced unchanged (as in Ruby and botocore). `PooledClient`
  # builds one middleware per client so all operations share the budget.
  def initialize(
    @max_retries : Int32 = DEFAULT_MAX_RETRIES,
    @base_backoff : Time::Span = DEFAULT_BASE_BACKOFF,
    @token_bucket : RetryTokenBucket = RetryTokenBucket.new,
    # Non-nil only in `adaptive` retry mode: every attempt acquires a token
    # from it and every outcome updates it.
    @client_rate_limiter : ClientRateLimiter? = nil,
  )
  end

  getter token_bucket : RetryTokenBucket
  getter client_rate_limiter : ClientRateLimiter?

  # Cap on a server-requested wait (AWS SDK family convention).
  RETRY_AFTER_MAX = 60.seconds
  # How far `Retry-After` may extend the jittered backoff (Go's
  # `adjustForRetryAfterHeader`). Keeps a fleet given the same hint from
  # retrying in lockstep.
  RETRY_AFTER_HEADROOM = 5.seconds
  # Per-attempt sleep ceiling (AWS SDK family convention).
  BACKOFF_MAX = 20.seconds

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    original_body = context.request.body
    if context.traits.request_streaming? && !replayable_body?(original_body)
      return send_once(context, next_call)
    end

    # Clone even the first attempt. The original context stays on the cancellation
    # stack, so an attempt timeout must not mark it cancelled. Each retry restores
    # the original headers and body offset, isolated from abandoned worker fibers.
    initial_pos = body_position(original_body)
    context.capture_request_snapshot!
    context = context.clone_for_new_attempt
    last_cost = RetryTokenBucket::Kind::Transient

    loop do
      outcome, kind = send_attempt(context, next_call)
      @client_rate_limiter.try &.update(throttling: kind == RetryTokenBucket::Kind::Throttling)

      if outcome.is_a?(Exception)
        # A retry would deliver bytes to the caller's block twice.
        raise outcome if context.response_consumed
      elsif outcome.success?
        @token_bucket.record_success(retried: context.attempt > 0, last_cost_kind: last_cost)
        return outcome
      end

      # Only pay for an eligible retry. Return or raise this attempt's outcome
      # unchanged if either the per-call limit or the client budget is exhausted.
      unless kind && context.attempt < @max_retries && @token_bucket.try_withdraw_for(kind)
        raise outcome if outcome.is_a?(Exception)
        return outcome
      end

      last_cost = kind
      hint = outcome.is_a?(HTTP::Client::Response) ? AWS::RetryMiddleware.parse_retry_after(outcome) : nil
      context = context.clone_for_new_attempt
      context.attempt += 1
      cancellable_sleep(context, clamp_retry_after(hint, backoff_delay(context.attempt - 1)))
      if context.cancellation_observed?
        @token_bucket.refund_for(last_cost)
        raise AWS::RequestCancelledError.new
      end
      context.request.body = dup_body_for_retry(original_body, initial_pos)
    end
  end

  # One-shot bodies bypass request cloning and retries. Only the adaptive
  # limiter needs their error classification.
  private def send_once(context, next_call) : HTTP::Client::Response
    @client_rate_limiter.try &.acquire_token(context)
    response = begin
      next_call.call(context)
    rescue ex : AWS::ServiceError
      @client_rate_limiter.try &.update(throttling: classify(context, ex) == RetryTokenBucket::Kind::Throttling)
      raise ex
    end
    @client_rate_limiter.try &.update(throttling: classify(context, response) == RetryTokenBucket::Kind::Throttling)
    @token_bucket.record_success(retried: false) if response.success?
    response
  end

  # Only failures handled by the retry policy enter the loop. Keep each
  # outcome together with its retry cost (nil for a terminal response).
  private def send_attempt(context, next_call) : {HTTP::Client::Response | Exception, RetryTokenBucket::Kind?}
    @client_rate_limiter.try &.acquire_token(context)
    response = next_call.call(context)
    {response, classify(context, response)}
  rescue ex : AWS::ServiceError
    # Streaming dispatch raises modeled errors before handing off the body.
    {ex, classify(context, ex)}
  rescue ex : AWS::OperationTimeoutError
    raise ex unless ex.level.attempt?
    {ex, RetryTokenBucket::Kind::Timeout}
  rescue ex : IO::TimeoutError | AWS::PoolCheckoutTimeoutError
    {ex, RetryTokenBucket::Kind::Timeout}
  rescue ex : OpenSSL::SSL::Error | IO::Error | AWS::ChecksumMismatchError
    {ex, RetryTokenBucket::Kind::Transient}
  end

  private def replayable_body?(body) : Bool
    body.nil? || body.is_a?(::IO::Memory | ::AWS::Core::RetryableFileBody | ::File)
  end

  # Content-Length was computed from this offset, which may be nonzero.
  private def body_position(body : IO?) : Int64
    body ? body.pos.to_i64 : 0_i64
  rescue ::IO::Error
    0_i64
  end

  # Always copy from the caller's original body. An abandoned attempt may
  # still be reading its own copy, so files must have independent descriptors.
  private def dup_body_for_retry(original, initial_pos : Int64)
    copy = case original
           when Nil                            then return
           when ::IO::Memory                   then original.dup
           when ::AWS::Core::RetryableFileBody then original.rebuild_for_retry
           when ::File                         then ::File.new(original.path, "rb")
           else
             raise ::AWS::Error.new("RetryMiddleware cannot replay a body of type #{original.class}")
           end
    copy.pos = initial_pos
    copy
  end

  # Buffered responses and service errors raised by the streaming dispatcher
  # share one classification policy. Don't parse successful bodies.
  private def classify(context, outcome : HTTP::Client::Response | AWS::ServiceError) : RetryTokenBucket::Kind?
    status = outcome.is_a?(AWS::ServiceError) ? outcome.http_status_code : outcome.status_code
    return unless status
    return RetryTokenBucket::Kind::Throttling if status == 429
    retryable_status = RETRYABLE_STATUS_CODES.includes?(status)
    return unless retryable_status || (400..499).includes?(status)

    code = outcome.is_a?(AWS::ServiceError) ? outcome.aws_error_code : AWS::RetryMiddleware.extract_aws_error_code(outcome)
    # Even a 5xx can carry a throttle, e.g. EC2 RequestLimitExceeded.
    if code && (AWS::ServiceError.throttling_code?(code) || context.traits.throttling_error_codes.includes?(code))
      return RetryTokenBucket::Kind::Throttling
    end
    return RetryTokenBucket::Kind::Transient if retryable_status
    return unless code

    # One skew retry per operation, independent of earlier transient retries.
    if RETRYABLE_AUTH_SKEW_CODES.includes?(code)
      return if context.clock_skew_retry_used?
      context.clock_skew_retry_used!
      return RetryTokenBucket::Kind::Transient
    end
    return RetryTokenBucket::Kind::Transient if RETRYABLE_AWS_ERROR_CODES.includes?(code) || context.traits.retryable_error_codes.includes?(code)
    nil
  end

  # Credential refresh has no operation traits or clock-skew retry state.
  def self.response_retryable?(response : HTTP::Client::Response, extra_retryable_codes : Enumerable(String) = ([] of String)) : Bool
    return true if RETRYABLE_STATUS_CODES.includes?(response.status_code)
    return false unless (400..499).includes?(response.status_code)
    code = extract_aws_error_code(response)
    return false unless code
    AWS::ServiceError.throttling_code?(code) || RETRYABLE_AWS_ERROR_CODES.includes?(code) || extra_retryable_codes.includes?(code)
  end

  # CBOR has its own precedence and ignores X-Amzn-Errortype. For other
  # protocols, check the query and error-type headers before parsing the body.
  protected def self.extract_aws_error_code(response : HTTP::Client::Response) : String?
    body = response.body
    return ::AWS::Core::CBOR.error_code(response, body) if cbor_response?(response)
    if code = AWS::Core::ErrorCodeExtractor.from_headers(response.headers)
      return code
    end
    case body.lstrip[0]?
    when '{' then AWS::Core::ErrorCodeExtractor.from_json_body(body)
    when '<' then extract_xml_error_code(body)
    end
  end

  # An RPC v2 CBOR response, by `smithy-protocol` header or content type.
  protected def self.cbor_response?(response : HTTP::Client::Response) : Bool
    response.headers["smithy-protocol"]? == "rpc-v2-cbor" ||
      response.mime_type.try(&.media_type) == "application/cbor"
  end

  private def self.extract_xml_error_code(body : String) : String?
    reader = ::XML::Reader.new(body)
    while reader.read
      next unless reader.node_type.element? && ::AWS::Core::XML.local_name(reader) == "Code"
      reader.read
      return reader.value if reader.node_type.text?
      return
    end
    nil
  rescue ::XML::Error
    nil
  end

  # Overridden by specs to capture backoff without actually sleeping.
  protected def cancellable_sleep(context : AWS::Middleware::Context, duration : Time::Span) : Nil
    context.scope.sleep_until_cancelled(duration)
  end

  # Parse hints without constructing a middleware or retry budget during
  # credential refresh. AWS milliseconds take precedence over HTTP seconds
  # or a date. A malformed AWS header falls back to the HTTP header.
  def self.parse_retry_after(response : HTTP::Client::Response) : Time::Span?
    headers = response.headers
    ms = headers["X-Amz-Retry-After"]?.try(&.to_i64?)
    return Math.min(ms.milliseconds, RETRY_AFTER_MAX) if ms && ms > 0

    raw = headers["Retry-After"]?
    return if raw.nil? || raw.empty?
    if seconds = raw.to_i?
      return Math.min(seconds.seconds, RETRY_AFTER_MAX) if seconds > 0
      return
    end

    if raw =~ /\A\d+\./
      ::AWS::Log.debug { "Ignoring fractional Retry-After #{raw.inspect}. Expected integer seconds or an HTTP date." }
      return
    end
    deadline = Time::Format::HTTP_DATE.parse(raw)
    # Use the server clock to account for skew. An invalid Date falls back
    # to the local clock, while an invalid Retry-After is ignored.
    reference = parse_server_date(headers["Date"]?)
    unless reference
      ::AWS::Log.debug { "No parseable Date header for Retry-After. Using the local clock." }
      reference = Time.utc
    end
    remaining = deadline - reference
    Math.min(remaining, RETRY_AFTER_MAX) unless remaining.negative?
  rescue Time::Format::Error
    nil
  end

  private def self.parse_server_date(raw : String?) : Time?
    Time::Format::HTTP_DATE.parse(raw) if raw && !raw.empty?
  rescue Time::Format::Error
    nil
  end

  # Full jitter for both service and credential retries. Cap before drawing
  # so no probability accumulates at the ceiling. A shift of 31 overflows Int32.
  def self.backoff_delay(base : Time::Span, attempt : Int32) : Time::Span
    ceiling = base * (1 << Math.min(attempt, 30))
    Math.min(ceiling, BACKOFF_MAX) * rand
  end

  def self.clamp_retry_after(hint : Time::Span?, backoff : Time::Span) : Time::Span
    hint ? hint.clamp(backoff, backoff + RETRY_AFTER_HEADROOM) : backoff
  end

  def backoff_delay(attempt : Int32) : Time::Span
    RetryMiddleware.backoff_delay(@base_backoff, attempt)
  end

  def clamp_retry_after(hint : Time::Span?, backoff : Time::Span) : Time::Span
    RetryMiddleware.clamp_retry_after(hint, backoff)
  end
end
