require "http/client"

module AWS
  # Root of every exception the SDK raises, so callers can rescue at one
  # point. `ServiceError` subclasses are failures reported by AWS; other
  # subclasses are SDK-side (configuration, signing, timeouts, pool).
  #
  # ```
  # begin
  #   client.do_thing(input)
  # rescue ex : AWS::S3::NoSuchBucket
  #   # most specific
  # rescue ex : AWS::ServiceError
  #   # any service-side error
  # rescue ex : AWS::Error
  #   # anything raised by the SDK
  # end
  # ```
  class Error < Exception
    # Whether retrying the failed operation is sensible, for app-level
    # backoff loops. The SDK's own retry middleware applies its own policy
    # and doesn't call this. Default `false`.
    #
    # ```
    # begin
    #   client.do_thing(input)
    # rescue ex : AWS::Error
    #   raise ex unless ex.retryable?
    #   sleep backoff
    #   retry
    # end
    # ```
    def retryable? : Bool
      false
    end

    # Whether this is a throttling signal from the service (back off harder)
    # rather than a generic transient failure. Default `false`.
    def throttling? : Bool
      false
    end
  end

  # Raises for a body IO other than `IO::Memory` at a call site that only
  # handles in-memory bodies (generated code always produces them; streaming
  # bodies take other paths). Draining an arbitrary IO here would break
  # retry rewinds or buffer a streaming body. `where` names the call site.
  def self.raise_unsupported_body_io(where : String, body_io : IO) : NoReturn
    raise Error.new(
      "#{where}: unsupported body IO #{body_io.class}. " \
      "It can't be read here without consuming it. " \
      "For streaming uploads, set `request_streaming: true` on the " \
      "operation traits — `SigningMiddleware` switches the signer to " \
      "`UNSIGNED-PAYLOAD` and `CompressionMiddleware` short-circuits. " \
      "For non-streaming uploads with a foreign IO, buffer it into " \
      "an IO::Memory before invoking the SDK: " \
      "`IO::Memory.new(io.gets_to_end)`."
    )
  end

  # Mixed into SDK-side errors that carry the operation name. It defaults
  # to nil; dispatch fills it in (`ex.operation ||= ...`) when the raise
  # site didn't know it. `ServiceError` doesn't include it: its class
  # already identifies the failure.
  module HasOperationContext
    property operation : String? = nil
  end

  # Base class for errors reported by an AWS service. Generated subclasses
  # carry the modeled error shape as `payload` and forward its `message`.
  class ServiceError < Error
    # 408, 429, and transient 5xx statuses.
    RETRYABLE_STATUS_CODES = {408, 429, 500, 502, 503, 504}

    # Retryable, non-throttling ("transient") error codes, per
    # https://docs.aws.amazon.com/sdkref/latest/guide/feature-retry-behavior.html.
    # Throttling codes go in `HARDCODED_THROTTLING_CODES`.
    HARDCODED_RETRYABLE_CODES = {
      "RequestTimeout",
      "RequestTimeoutException",
      # A transient IdP failure in STS federation flows.
      "IDPCommunicationError",
    }

    # Throttling codes the Ruby, Go, Python and Rust SDKs agree on (Java
    # differs on `BandwidthLimitExceeded` and `PriorRequestNotComplete`).
    # Codes starting with `Throttl` also count; see `throttling_code?`.
    HARDCODED_THROTTLING_CODES = Set{
      "ProvisionedThroughputExceededException",
      "RequestLimitExceeded",
      "TooManyRequestsException",
      "RequestThrottled",
      "RequestThrottledException",
      "SlowDown",
      "TransactionInProgressException",
      "EC2ThrottledException",
      "BandwidthLimitExceeded",
      "LimitExceededException",
      "PriorRequestNotComplete",
    }

    # Auth and clock-skew codes. Retryable from the caller's view: the
    # middleware corrects the skew and re-signs, capped at one retry per
    # operation.
    HARDCODED_AUTH_SKEW_CODES = {
      "RequestTimeTooSkewed",
      "RequestExpired",
      "SignatureDoesNotMatch",
      "InvalidSignatureException",
      "AuthFailure",
      "RequestInTheFuture",
    }

    # Whether a bare error code is a throttling code.
    def self.throttling_code?(code : String) : Bool
      code.starts_with?("Throttl") || HARDCODED_THROTTLING_CODES.includes?(code)
    end

    # AWS wire identifier for the error type (`<Code>` for awsQuery, `__type`
    # / `X-Amzn-Errortype` for JSON protocols). `nil` when the response
    # carried none or its body couldn't be parsed (e.g. proxy HTML); check
    # `http_status_code` and `aws_request_id` then.
    #
    # A property so event-stream dispatch can set it from the
    # `:exception-type` header after construction.
    property aws_error_code : String?

    # `<Type>Sender|Receiver</Type>` from the awsQuery error envelope.
    # `nil` for JSON-flavored protocols, which don't model this field.
    getter aws_error_type : String?

    # Server-issued request id, the one to quote to AWS support: from
    # `<RequestId>` (awsQuery), `x-amzn-requestid` (JSON protocols), or
    # `x-amz-request-id` (S3).
    getter aws_request_id : String?

    # S3 extended request id (`x-amz-id-2`), which AWS support asks for
    # alongside the request id. Nil for other protocols.
    getter aws_extended_request_id : String?

    # HTTP status of the error response, when known.
    getter http_status_code : Int32?

    # The raw response body, so an unparseable error (proxy HTML on a 503)
    # stays inspectable. A property for the same reason as `aws_error_code`.
    property raw_body : String?

    def initialize(
      message : String? = nil,
      *,
      @aws_error_code : String? = nil,
      @aws_error_type : String? = nil,
      @aws_request_id : String? = nil,
      @aws_extended_request_id : String? = nil,
      @http_status_code : Int32? = nil,
      @raw_body : String? = nil,
      cause : ::Exception? = nil,
    )
      # `cause` keeps a wrapped parse failure reachable via `#cause`.
      super(message, cause)
    end

    # True for a status in `RETRYABLE_STATUS_CODES` or a throttling,
    # transient, or auth-skew error code. Per-operation modeled retryable
    # errors aren't visible from the error; rescue those by type.
    def retryable? : Bool
      if (status = http_status_code) && RETRYABLE_STATUS_CODES.includes?(status)
        return true
      end
      code = aws_error_code
      return false if code.nil?
      ServiceError.throttling_code?(code) ||
        HARDCODED_RETRYABLE_CODES.includes?(code) ||
        HARDCODED_AUTH_SKEW_CODES.includes?(code)
    end

    # True for HTTP 429 or a throttling error code.
    def throttling? : Bool
      return true if http_status_code == 429
      code = aws_error_code
      return false if code.nil?
      ServiceError.throttling_code?(code)
    end
  end

  # Raised when a `@required` `@httpPayload` member is absent because the
  # response body was empty (a proxy returning 204, a stripped body). An
  # SDK-detected contract violation on a success response, so it is not a
  # `ServiceError`.
  class EmptyResponseBodyError < Error
    getter http_status_code : Int32?
    getter aws_request_id : String?
    # S3 extended request id (`x-amz-id-2`); nil for other protocols.
    getter aws_extended_request_id : String?

    def initialize(shape_name : String, member_name : String, response : ::HTTP::Client::Response)
      @http_status_code = response.status_code
      # JSON protocols send `x-amzn-RequestId`; S3 sends `x-amz-request-id`.
      @aws_request_id = response.headers["x-amzn-requestid"]? || response.headers["x-amz-request-id"]?
      @aws_extended_request_id = response.headers["x-amz-id-2"]?
      super(
        "#{shape_name}: required @httpPayload member `#{member_name}` was absent — response body is empty (HTTP #{response.status_code}). " \
        "An intermediary may have stripped the body, or the server returned 204 in violation of the operation's contract."
      )
    end
  end

  # Raised when a response body's computed checksum doesn't match the
  # server's `x-amz-checksum-<algo>` header. Only checked when the input
  # sets `ChecksumMode: ENABLED` and the response carries a header for an
  # algorithm the operation's `@httpChecksum` trait declares.
  #
  # `expected` is the server's base64 value; `computed` is the SDK's.
  #
  # For a streamed body it is raised by the read that reaches EOF, after
  # the caller has consumed the bytes.
  class ChecksumMismatchError < Error
    include HasOperationContext

    getter algorithm : String
    getter expected : String
    getter computed : String

    def initialize(@algorithm : String, @expected : String, @computed : String)
      super("response checksum mismatch: #{@algorithm} expected #{@expected.inspect}, computed #{@computed.inspect}")
    end
  end

  # Parent of the SDK's timeout errors (`OperationTimeoutError`,
  # `PoolCheckoutTimeoutError`). Unrelated to the socket layer's
  # `IO::TimeoutError`.
  class TimeoutError < Error
  end

  # Raised when a required field is nil where the SDK needs its value:
  # - `validate!` on a shape (run on the input before signing when
  #   `Config#validate_input?`);
  # - `required_field!` / `required_non_blank_field!` on `@httpLabel` and
  #   `@hostLabel` members;
  # - `<field>!` bang accessors on a nil field.
  #
  # `shape` is the shape's short name. The message gives no fix, since that
  # depends on which of these raised it.
  class MissingRequiredFieldError < Error
    getter shape : String
    getter field : String

    def initialize(@shape : String, @field : String)
      # Not "required field": bang accessors also raise this for optional
      # response members.
      super("#{@shape}: field `#{@field}` is missing.")
    end
  end

  # Raised when an `@hostLabel` value isn't a valid RFC 1123 label
  # (1..63 characters of `[a-zA-Z0-9-]`, no leading or trailing hyphen),
  # before it reaches the host.
  class InvalidHostLabelError < Error
    getter operation : String
    getter field : String
    getter value : String

    def initialize(@operation : String, @field : String, @value : String, reason : String)
      super(
        "#{@operation}: `#{@field}` = #{@value.inspect} is not a valid hostname label (#{reason}). " \
        "Smithy `@hostLabel` members must be RFC 1123 labels: 1..63 characters of `[a-zA-Z0-9-]`, " \
        "no leading/trailing hyphen. Fix the input or set `Config#disable_host_prefix_injection = true` " \
        "when routing through a proxy that doesn't require the modeled subdomain."
      )
    end
  end

  # Returns `value`, or raises `MissingRequiredFieldError` when it is nil.
  # Guards `@httpLabel` inputs, which would otherwise render as an empty
  # path segment.
  def self.required_field!(value : T?, shape : String, field : String) : T forall T
    raise MissingRequiredFieldError.new(shape, field) if value.nil?
    value
  end

  # Like `required_field!`, but also rejects empty strings. For
  # `@hostLabel` members: the Smithy endpoint-traits spec says clients
  # MUST fail on an empty or null host label.
  def self.required_non_blank_field!(value : String?, shape : String, field : String) : String
    raise MissingRequiredFieldError.new(shape, field) if value.nil? || value.empty?
    value
  end

  # Raised when no pooled connection became available within
  # `Config::HTTP#checkout_timeout`; the request never reached a socket.
  class PoolCheckoutTimeoutError < TimeoutError
    include HasOperationContext

    getter timeout : Time::Span
    # Pool state when the timeout fired, read in one critical section.
    # `pool_size` is the configured maximum. `live == pool_size` with no
    # idle connections means capacity is exhausted.
    getter pool_size : Int32
    getter live : Int32
    getter idle : Int32
    getter waiters : Int32

    def initialize(
      @timeout : Time::Span,
      *,
      @pool_size : Int32 = 0,
      @live : Int32 = 0,
      @idle : Int32 = 0,
      @waiters : Int32 = 0,
    )
      super("no pooled connection available after #{@timeout.total_milliseconds.round(1)}ms " \
            "(pool_size=#{@pool_size} live=#{@live} idle=#{@idle} waiters=#{@waiters})")
    end
  end

  # Raised when a `CancellationHandle` guarding a pool checkout or
  # sub-fetch fired. Normally unseen: the timeout middleware has already
  # raised `OperationTimeoutError` to the caller, and this only unwinds the
  # abandoned work fiber.
  class RequestCancelledError < Error
    def initialize(message : String = "request cancelled")
      super(message)
    end
  end

  # Raised by `checkout` on a pool that has been closed.
  class PoolClosedError < Error
    def initialize(message : String = "connection pool is closed")
      super(message)
    end
  end

  # Raised by `HostPools#pool_for` after `Client#close`, so no new pool
  # is built for a host first used after shutdown.
  class ClientClosedError < Error
    def initialize(message : String = "client is closed (Client#close was called); no new operations can be dispatched")
      super(message)
    end
  end

  # Wraps the transport exception (`IO::Error`, `Socket::Error`,
  # `OpenSSL::SSL::Error`) that escapes the pipeline after retries; the
  # original is `#cause`. The retry middleware classifies the bare stdlib
  # types.
  class NetworkError < Error
    getter underlying : Exception

    def initialize(@underlying : Exception)
      super("transport error (#{@underlying.class.name}): #{@underlying.message}", @underlying)
    end

    # Transport failures are always worth retrying.
    def retryable? : Bool
      true
    end
  end

  # Raised when the SDK can sign with none of the auth schemes the request
  # may use (from the endpoint rule set or the operation). Names the first
  # scheme advertised.
  class UnsupportedAuthSchemeError < Error
    getter scheme : String

    def initialize(@scheme : String)
      super("unsupported auth scheme #{@scheme.inspect}: the Crystal SDK signs with `sigv4`, `sigv4a` and `sigv4-s3express`. File an issue if this scheme is blocking you so we can prioritize.")
    end
  end

  # Raised when `checksum_algorithm:` is passed to a `presign_*` method:
  # the SDK never sees the body, so it can't compute the digest. The
  # recipient must send the `x-amz-checksum-<algo>` header. The JS and Go
  # SDKs also refuse; boto3 warns and omits the header.
  class PresignChecksumNotSupportedError < Error
    getter operation : String
    getter algorithm : String

    def initialize(@operation : String, @algorithm : String)
      super("cannot presign #{@operation} with `checksum_algorithm: #{@algorithm}` — the SDK can't compute a checksum over a body it doesn't see at sign time. Omit the algorithm and let the recipient compute the digest, or attach the `x-amz-checksum-<algo>` header to the eventual request alongside the presigned URL's signed headers.")
    end
  end

  # Raised for a checksum algorithm the runtime can't compute (see
  # `AWS::Core::ChecksumAlgorithm`). Generated code filters response
  # algorithms to supported ones; this catches a caller-supplied one.
  class UnsupportedChecksumAlgorithmError < Error
    getter algorithm : String

    def initialize(@algorithm : String)
      super("unsupported checksum algorithm #{@algorithm.inspect}: this Crystal SDK supports CRC32 / CRC32C / CRC64NVME / SHA1 / SHA256 / SHA512 / MD5.")
    end
  end

  # Raised for an event-stream frame that violates the wire format: a
  # missing `:message-type`, one outside `event` / `exception` / `error`,
  # or a structured `:content-type` on a blob `@eventPayload`. Not
  # retryable.
  class MalformedEventStreamFrameError < Error
  end

  # Raised instead of sending a trailing checksum over plain HTTP: the body
  # is signed as `STREAMING-UNSIGNED-PAYLOAD-TRAILER`, so without TLS the
  # body and trailer can be rewritten together undetected. Go's SDK also
  # refuses.
  class TrailerChecksumNotSupportedError < Error
    def initialize(endpoint_url : String)
      super(
        "Refusing to send a streaming request with a trailing checksum over plain HTTP " \
        "(#{endpoint_url}). The trailer is signed as STREAMING-UNSIGNED-PAYLOAD-TRAILER; " \
        "without TLS, an on-path attacker can rewrite both the body and the trailer " \
        "without detection. Use HTTPS, buffer the body to enable inline signing, or " \
        "omit the checksum_algorithm input."
      )
    end
  end

  # Raised when a trailing-checksum streaming body has no derivable size:
  # aws-chunked needs `Content-Length` set to the encoded size, and S3
  # rejects uploads without a length. Fix by spooling to a `File` or
  # `IO::Memory`, setting `Content-Length`, or using multipart upload.
  class TrailerChecksumLengthRequiredError < Error
    getter operation : String
    getter body_type : String

    def initialize(@operation : String, @body_type : String)
      super(
        "Operation #{@operation.inspect} is sending a streaming body with a trailing " \
        "checksum, whose wire form requires Content-Length = the aws-chunked encoded size. " \
        "The supplied body (#{@body_type}) doesn't expose a derivable size, so the SDK " \
        "can't construct the request (and S3 rejects length-less single-shot uploads). " \
        "Spool the stream to a File or IO::Memory, supply a Content-Length header, or " \
        "use a multipart upload."
      )
    end
  end

  # Raised for a `@requiresLength` streaming payload (Glacier
  # `UploadArchive`, Omics uploads) whose body has no derivable size. Fix by
  # buffering the body, setting `Content-Length`, or spooling to a `File`.
  class RequiresLengthError < Error
    getter operation : String
    getter body_type : String

    def initialize(@operation : String, @body_type : String)
      super(
        "Operation #{@operation.inspect} models `@requiresLength` on its input payload — " \
        "the wire format demands a Content-Length header. The supplied body (#{@body_type}) " \
        "doesn't expose a derivable size; the SDK can't compute Content-Length and the service " \
        "would reject the request. Buffer the body to memory or supply Content-Length explicitly."
      )
    end
  end

  # Raised when a streaming operation without `aws.auth#unsignedPayload`
  # gets a non-seekable body the signer can't hash and rewind. The SDK
  # doesn't substitute `UNSIGNED-PAYLOAD`, which the model didn't allow.
  # Fix by buffering the body or spooling it to a `File`.
  class UnsignedStreamingNotPermittedError < Error
    getter operation : String
    getter body_type : String

    def initialize(@operation : String, @body_type : String)
      super(
        "Operation #{@operation.inspect} models a streaming request body but does NOT opt into `aws.auth#unsignedPayload`. " \
        "The supplied body (#{@body_type}) isn't seekable, so the SDK can't compute the SigV4 payload SHA-256. " \
        "Buffer the body to memory or spool to a File so the signer can hash-and-rewind."
      )
    end
  end

  # Raised when a wall-clock deadline is hit. `level`:
  # - `Attempt`: one attempt exceeded `Config#api_call_attempt_timeout`.
  #   Retried; it reaches the caller only if every attempt timed out.
  # - `Operation`: the whole operation, retries and backoff included,
  #   exceeded `Config#api_call_timeout`. Not retried.
  #
  # `elapsed` is the time spent before it fired, at least `deadline`.
  class OperationTimeoutError < TimeoutError
    include HasOperationContext

    enum Level
      Attempt
      Operation
    end

    getter level : Level
    getter deadline : Time::Span
    getter elapsed : Time::Span

    def initialize(@level : Level, @deadline : Time::Span, @elapsed : Time::Span, @operation : String? = nil)
      super("#{@level.to_s.downcase} timeout after #{@elapsed.total_milliseconds.round(1)}ms (deadline #{@deadline.total_milliseconds.round(1)}ms)")
    end
  end
end
