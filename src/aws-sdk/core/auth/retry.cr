require "openssl"
require "socket"
require "http/client"
require "../middleware/retry"
require "../cancellation_context"

module AWS::Auth
  DEFAULT_MAX_ATTEMPTS = 4
  DEFAULT_BASE_BACKOFF = 0.25.seconds

  # Retries a credential-refresh HTTP call (IMDS, ECS, STS, SSO), which cannot
  # go through the middleware stack it serves. Retries the responses
  # `RetryMiddleware.response_retryable?` accepts, plus `IO::Error` and
  # `OpenSSL::SSL::Error`, with full-jitter backoff. When attempts run out,
  # returns the last retryable response or raises the last transport error.
  def self.with_retry(
    *,
    max_attempts : Int32 = DEFAULT_MAX_ATTEMPTS,
    base_backoff : Time::Span = DEFAULT_BASE_BACKOFF,
    sleep_for : Proc(Time::Span, Nil) = ->(span : Time::Span) { sleep span; nil },
    # Additional retryable error codes (web identity adds `InvalidIdentityToken`, as Go does).
    extra_retryable_codes : Enumerable(String) = ([] of String),
    &
  ) : ::HTTP::Client::Response
    attempt = 0
    last_response = nil
    loop do
      attempt += 1
      hint = begin
        response = yield
        return response if attempt >= max_attempts
        return response unless RetryMiddleware.response_retryable?(response, extra_retryable_codes)
        last_response = response
        RetryMiddleware.parse_retry_after(response)
      rescue ex : ::File::NotFoundError
        # A missing token file is a configuration error.
        raise ex
      rescue ex : ::IO::Error | ::OpenSSL::SSL::Error
        # Keep this a literal union: an alias of the two would match every
        # `Exception`.
        # Preserve the last AWS response for typed error decoding, but
        # never carry its Retry-After hint into a later transport retry.
        if attempt >= max_attempts
          return last_response || raise ex
        end
        nil
      end

      ::AWS::CancellationContext.guard!
      backoff = RetryMiddleware.backoff_delay(base_backoff, attempt - 1)
      sleep_for.call(RetryMiddleware.clamp_retry_after(hint, backoff))
      ::AWS::CancellationContext.guard!
    end
  end
end
