require "http/client"
require "uri"
require "../config"
require "./cancellation_handle"
require "./operation_scope"
require "../cancellation_context"

# Middleware base class plus the supporting `Context` and `Pipeline` types.
#
# A middleware wraps a downstream call: it can mutate the request, observe
# or transform the response, decide whether to invoke the next stage at all
# (e.g. a circuit breaker), or invoke it multiple times (e.g. retry).
#
# ```
# class MyMiddleware < AWS::Middleware::Base
#   def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
#     context.request.headers["X-Marker"] = "yes"
#     response = next_call.call(context)
#     response
#   end
# end
# ```
#
# The terminal (innermost) call, supplied by the client, performs the HTTP
# exchange through the connection pool.
module AWS::Middleware
  # Per-operation flags generated from Smithy traits, read by middlewares
  # through `Context#traits`.
  struct OperationTraits
    getter? compress : Bool
    # `requestMinCompressionSizeBytes`: smaller bodies aren't compressed.
    getter request_min_compression_size : Int32
    getter? compute_content_md5 : Bool
    # The request body is an `IO`: signed as `UNSIGNED-PAYLOAD`, and
    # skipped by compression and Content-MD5, so it isn't consumed early.
    getter? request_streaming : Bool
    # The response body is read by the caller's block from
    # `response.body_io` (`stream_dispatch`); `response.body` stays empty.
    # Independent of `request_streaming?`.
    getter? response_streaming : Bool
    # A response-streaming op whose body is an unbounded event stream.
    # The pool doesn't drain these for reuse: draining would block until
    # the next frame or the read timeout.
    getter? event_stream : Bool
    # `@httpChecksum`'s `responseAlgorithms`; empty without the trait.
    getter response_checksum_algorithms : Array(String)
    # The op models response-checksum validation
    # (`httpChecksum.requestValidationModeMember`). Whether it runs is
    # decided by `ResponseChecksumMiddleware` from the config and the
    # caller's `ChecksumMode`.
    getter? validate_response_checksum : Bool
    # `httpChecksum.requestChecksumRequired`: a request checksum must be
    # sent even when the caller picked no algorithm.
    getter? request_checksum_required : Bool
    # The caller's `httpChecksum.requestAlgorithmMember` value, upper-case
    # (`CRC32`, `SHA256`, ...), or nil when unset.
    getter request_checksum_algorithm : String?
    # The op models `requestAlgorithmMember`, set or not, so the default
    # checksum applies under `when_supported` (e.g. S3 PutObject).
    getter? request_checksum_algorithm_modeled : Bool

    # `smithy.api#requiresLength` on the input payload: the request must
    # carry `Content-Length`, enforced by `ContentLengthMiddleware`.
    getter? requires_length : Bool = false

    # The output transitively contains a `@sensitive` member, so the
    # response body is never debug-logged.
    getter? response_contains_sensitive : Bool = false

    # `smithy.api#auth` is `[]` (e.g. STS `AssumeRoleWithWebIdentity`): the
    # request is sent unsigned and no credentials are resolved.
    # `optionalAuth` alone doesn't set this.
    getter? unsigned : Bool = false

    # `aws.auth#unsignedPayload`: the request is signed with
    # `UNSIGNED-PAYLOAD` as the payload hash, even for a buffered body.
    getter? unsigned_payload : Bool = false

    # `aws.api#clientDiscoveredEndpoint`: `modeled?` when the trait is
    # present, `required?` when it says `required: true`.
    getter? endpoint_discovery_required : Bool
    getter? endpoint_discovery_modeled : Bool

    # Error codes of the operation's `@retryable` errors, used by
    # `RetryMiddleware`; `throttling_error_codes` holds those marked
    # `throttling: true`.
    getter retryable_error_codes : Set(String)
    getter throttling_error_codes : Set(String)

    # Retries don't depend on idempotency, as in the other AWS SDKs:
    # `@idempotencyToken` lets the service deduplicate.

    def initialize(
      @compress : Bool = false,
      @compute_content_md5 : Bool = false,
      @request_streaming : Bool = false,
      @response_streaming : Bool = false,
      @event_stream : Bool = false,
      @response_checksum_algorithms : Array(String) = [] of String,
      @validate_response_checksum : Bool = false,
      @request_min_compression_size : Int32 = 10_240,
      @request_checksum_required : Bool = false,
      @request_checksum_algorithm : String? = nil,
      @request_checksum_algorithm_modeled : Bool = false,
      @unsigned : Bool = false,
      @unsigned_payload : Bool = false,
      @retryable_error_codes : Set(String) = Set(String).new,
      @throttling_error_codes : Set(String) = Set(String).new,
      @endpoint_discovery_required : Bool = false,
      @endpoint_discovery_modeled : Bool = false,
      @requires_length : Bool = false,
      @response_contains_sensitive : Bool = false,
    )
    end
  end

  # State that flows through the pipeline. Mutable on purpose so middlewares
  # can adjust the request, bump the attempt counter, etc.
  class Context
    include ::AWS::CancellableContext

    property request : HTTP::Request
    property endpoint : URI
    getter service : String
    getter region : String
    getter operation : String
    property attempt : Int32
    getter config : AWS::Config
    getter traits : OperationTraits
    # Shared by reference with every attempt's clone.
    getter scope : OperationScope

    # Part of `CancellableContext`.
    def cancel_handles_snapshot : Array(AWS::CancellationHandle)
      @scope.cancel_handles_snapshot
    end

    # Set by `stream_dispatch` just before the caller's block runs: from then
    # on any failure is terminal, since retrying would re-run a block that
    # has already consumed bytes. Set-once.
    #
    # A reference type, so every attempt clone shares it: the outer rescue
    # in `PooledClient#stream_dispatch` reads it on the original context to
    # tell a wire `IO::Error` from one raised by the caller's sink. Atomic
    # because writer and reader may run on different threads.
    private class SharedResponseConsumedFlag
      @consumed : ::Atomic(::UInt8) = ::Atomic(::UInt8).new(0_u8)

      def set! : Nil
        @consumed.set(1_u8)
      end

      def consumed? : Bool
        @consumed.get != 0_u8
      end
    end

    @response_consumed_flag : SharedResponseConsumedFlag = SharedResponseConsumedFlag.new

    def response_consumed : Bool
      @response_consumed_flag.consumed?
    end

    def response_consumed=(value : Bool) : Bool
      @response_consumed_flag.set! if value
      # Once set, stays set; `false` is ignored.
      value
    end

    # Set-once, operation-wide (shared across clones): `RetryMiddleware`
    # allows one clock-skew retry per operation, on any attempt.
    private class SharedClockSkewRetryFlag
      @used : ::Atomic(::UInt8) = ::Atomic(::UInt8).new(0_u8)

      def set! : Nil
        @used.set(1_u8)
      end

      def used? : Bool
        @used.get != 0_u8
      end
    end

    @clock_skew_retry_used_flag : SharedClockSkewRetryFlag = SharedClockSkewRetryFlag.new

    def clock_skew_retry_used? : Bool
      @clock_skew_retry_used_flag.used?
    end

    def clock_skew_retry_used! : Nil
      @clock_skew_retry_used_flag.set!
    end

    # Part of `CancellableContext`; set through `scope.cancel!`.
    def cancelled? : Bool
      @scope.cancelled?
    end

    # Per-attempt cancellation, set when the attempt timeout fires. Stops
    # an abandoned attempt's fiber that is still before checkout
    # (credentials, DNS) from sending its request alongside the retry:
    # `guard_pre_wire_cancel!` checks it. Atomic: set and read on
    # different threads.
    #
    # Each clone gets a fresh flag object (`__attempt_cancel_reset!`), so
    # the abandoned attempt keeps seeing its own flag set.
    private class AttemptCancelFlag
      @cancelled : ::Atomic(::UInt8) = ::Atomic(::UInt8).new(0_u8)

      def cancel! : Nil
        @cancelled.set(1_u8)
      end

      def cancelled? : Bool
        @cancelled.get != 0_u8
      end
    end

    @attempt_cancel_flag : AttemptCancelFlag = AttemptCancelFlag.new

    def attempt_cancelled? : Bool
      @attempt_cancel_flag.cancelled?
    end

    # SDK-internal; called by the timeout and retry middlewares.
    def __attempt_cancel! : Nil
      @attempt_cancel_flag.cancel!
    end

    def __attempt_cancel_reset! : Nil
      # Replace, don't clear: the abandoned attempt still holds the old flag.
      @attempt_cancel_flag = AttemptCancelFlag.new
    end

    # Set by `RequestChecksumMiddleware` when the checksum goes in a trailer;
    # signing then uses `STREAMING-UNSIGNED-PAYLOAD-TRAILER`.
    property? trailing_checksum_mode : Bool = false

    # Trailer algorithm (`CRC32`, `SHA256`, ...); the terminal uses it to
    # build each attempt's `RequestHashingIO`.
    property trailing_checksum_algorithm : String? = nil

    # Signing name / region from the resolved endpoint's auth scheme
    # (e.g. `s3-object-lambda`, `s3express`, an access point's region).
    # nil uses the signer's own.
    property signing_name_override : String?
    property signing_region_override : String?

    # Auth scheme named by the endpoint rules (`sigv4`, `sigv4-s3express`),
    # or nil. `S3ExpressMiddleware` keys on `sigv4-s3express`.
    property auth_scheme_override : String?

    # The endpoint came from a code/env/profile `endpoint_url` rather than
    # the rule set. Endpoint discovery is skipped for these.
    getter? endpoint_is_override : Bool = false

    # The client's base endpoint host, so `S3VhostMiddleware` can tell a
    # virtual-hosted bucket host from the base host (a bucket may be named
    # like the base host's first label).
    getter base_endpoint_host : String?

    # Session-token header name used instead of `X-Amz-Security-Token`
    # (S3 Express: `x-amz-s3session-token`).
    property session_token_header_override : String?

    # Credentials used for signing instead of the signer's provider
    # (S3 Express session credentials).
    property credentials_override : ::AWS::Auth::Credentials?

    # Caller-set `X-Amz-Content-Sha256` (a modeled member on CodeArtifact
    # and Glacier), captured by the signing middleware on the first attempt
    # and used as the payload hash on every attempt.
    property caller_supplied_content_sha256 : String?

    # `amz-sdk-invocation-id`, kept here so it survives
    # `clone_for_new_attempt` rebuilding headers from the snapshot.
    property invocation_id : String?

    # Request state captured by `RetryMiddleware` before the first attempt.
    # `clone_for_new_attempt` builds each attempt's request from it rather
    # than from the live headers, which an abandoned attempt may still be
    # writing (e.g. signing after a slow credential refresh); a concurrent
    # `Hash#dup` can crash or copy a torn state. nil without a
    # `RetryMiddleware`.
    #
    # `HTTP::Headers#dup` shares the per-key value arrays, so middlewares
    # inside the retry loop must replace or delete headers, never
    # `headers.add` to an existing key.
    private class RequestSnapshot
      getter method : String
      getter resource : String
      getter headers : ::HTTP::Headers
      getter version : String

      def initialize(request : ::HTTP::Request)
        @method = request.method
        @resource = request.resource
        @headers = request.headers.dup
        @version = request.version
      end
    end

    @request_snapshot : RequestSnapshot? = nil

    def capture_request_snapshot! : Nil
      @request_snapshot = RequestSnapshot.new(@request)
    end

    def initialize(
      @request : HTTP::Request,
      @endpoint : URI,
      @service : String,
      @region : String,
      @operation : String,
      @config : AWS::Config,
      @traits : OperationTraits = OperationTraits.new,
      @attempt : Int32 = 0,
      @signing_name_override : String? = nil,
      @signing_region_override : String? = nil,
      @auth_scheme_override : String? = nil,
      @endpoint_is_override : Bool = false,
      @base_endpoint_host : String? = nil,
      @scope : OperationScope = OperationScope.new,
    )
      @session_token_header_override = nil
      @credentials_override = nil
    end

    # A fresh `Context` for a retry attempt: shares `scope`, copies
    # `request` and `endpoint` so the abandoned attempt's writes don't
    # reach it, and resets the attempt cancel flag.
    def clone_for_new_attempt : Context
      copy = dup
      # `HTTP::Request.new`, not `#dup`: `dup` shares the memoized `@uri`,
      # so a `request.path =` on the abandoned attempt would leak through.
      if snapshot = @request_snapshot
        copy.request = ::HTTP::Request.new(
          snapshot.method,
          snapshot.resource,
          snapshot.headers.dup,
          @request.body,
          snapshot.version,
        )
      else
        copy.request = ::HTTP::Request.new(
          @request.method,
          @request.resource,
          @request.headers.dup,
          @request.body,
          @request.version,
        )
      end
      copy.endpoint = @endpoint.dup
      copy.__attempt_cancel_reset!
      copy
    end
  end

  # Composes an ordered list of middlewares around a terminal call. The
  # first middleware in the list is the outermost wrapper.
  class Pipeline
    getter middlewares : Array(Base)

    def initialize(@middlewares : Array(Base) = [] of Base)
    end

    # Runs the middlewares in order around `terminal`.
    def call(context : Context, &terminal : Context -> HTTP::Client::Response) : HTTP::Client::Response
      dispatch_at(context, 0, terminal)
    end

    private def dispatch_at(context : Context, index : Int32, terminal : Context -> HTTP::Client::Response) : HTTP::Client::Response
      if index < @middlewares.size
        middleware = @middlewares[index]
        middleware.call(context, ->(ctx : Context) { dispatch_at(ctx, index + 1, terminal) })
      else
        terminal.call(context)
      end
    end
  end

  # Subclass and implement `call`.
  abstract class Base
    abstract def call(context : Context, next_call : Context -> HTTP::Client::Response) : HTTP::Client::Response
  end
end
