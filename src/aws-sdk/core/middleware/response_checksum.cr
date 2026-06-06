require "./pipeline"
require "../checksums/algorithm"
require "../checksums/hashing_io"

# Verifies buffered response bodies against `x-amz-checksum-<algo>` for
# operations whose `@httpChecksum` trait declares `responseAlgorithms`.
# Streaming responses are verified by `HashingIO` in
# `PooledClient.stream_dispatch` instead.
#
# Inside `RetryMiddleware` so a buffered mismatch is retried; outside
# `AttemptTimeoutMiddleware` so hashing doesn't count against the attempt
# deadline.
class AWS::ResponseChecksumMiddleware < AWS::Middleware::Base
  # Wire form of the `requestValidationModeMember` (`ChecksumMode`) in every
  # AWS model; asks the service to return a checksum header.
  REQUEST_CHECKSUM_MODE_HEADER = "x-amz-checksum-mode"

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    # Read before the SDK injects the header: at this point an `ENABLED`
    # header can only come from the caller's input.
    validate = ResponseChecksumMiddleware.should_validate?(context)
    if validate
      context.request.headers[REQUEST_CHECKSUM_MODE_HEADER] ||= "ENABLED"
    end

    response = next_call.call(context)
    # Only this middleware may set the validated header; drop a received one.
    response.headers.delete(VALIDATED_HEADER)
    return response unless validate
    # 200 only, as in Go: a 206 carries the full object's checksum, and a
    # 204 has no body to check.
    return response unless response.status_code == 200
    # A streaming response's `body` is empty here; `HashingIO` validates it.
    return response if context.traits.response_streaming?

    chosen = AWS::Core::ChecksumAlgorithm.select_from_response(
      response.headers,
      context.traits.response_checksum_algorithms,
    )
    if chosen.nil?
      # No supported checksum header: the body goes unvalidated. Warn, as
      # Ruby's SDK does.
      ::AWS::Log.warn do
        "response checksum validation requested for #{context.operation} but no supported algorithm " \
        "(#{context.traits.response_checksum_algorithms.join(", ")}) was returned by the server; " \
        "body is being trusted without validation"
      end
      return response
    end

    algorithm, expected = chosen
    # Empty bodies are validated too, to catch truncation to zero bytes.
    AWS::Core::ChecksumAlgorithm.validate!(algorithm, expected, response.body)
    response.headers[VALIDATED_HEADER] = algorithm
    ::AWS::Log.debug do
      "response checksum validated for #{context.operation} using #{algorithm}"
    end
    response
  end

  # SDK-internal response header naming the validated algorithm. Generated
  # `from_response` code reads it into the output's
  # `checksum_validated_algorithm`, which Smithy's `httpChecksum` trait
  # requires clients to expose. `call` deletes any copy received off the wire.
  VALIDATED_HEADER = "x-aws-sdk-checksum-validated"

  # `Config#response_checksum_validation`:
  #   * `when_supported` (default): validate whenever the operation models
  #     the trait, as Smithy's `httpChecksum` trait requires by default.
  #   * `when_required`: validate only when the caller set `ChecksumMode: ENABLED`.
  def self.should_validate?(context : AWS::Middleware::Context) : Bool
    return false unless context.traits.validate_response_checksum?
    return false if context.traits.response_checksum_algorithms.empty?
    case context.config.response_checksum_validation
    in ::AWS::Config::ChecksumPolicy::WhenRequired  then context.request.headers[REQUEST_CHECKSUM_MODE_HEADER]? == "ENABLED"
    in ::AWS::Config::ChecksumPolicy::WhenSupported then true
    end
  end
end
