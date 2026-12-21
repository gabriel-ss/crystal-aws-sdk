require "http/client"
require "../connection_pool"
require "../host_pools"
require "../endpoint_resolver"
require "../cancellation_context"
require "./prepared_request"
require "./trailer_request"
require "../checksums/hashing_io"
require "../truncation_watch_io"
require "../middleware/pipeline"
require "../middleware/signing"
require "../middleware/bearer_signing"
require "../middleware/retry"
require "../middleware/endpoint_path_prefix"
require "../middleware/compression"
require "../middleware/content_length"
require "../middleware/content_md5"
require "../middleware/request_checksum"
require "../middleware/user_agent"
require "../middleware/sdk_invocation_headers"
require "../middleware/lambda_recursion_detection"
require "../middleware/timeout"
require "../middleware/response_checksum"
require "../checksums/algorithm"

module AWS::PooledClient
  @endpoint_prefix : String

  # Public so tests and the `aws-sdk/testing` stubs can inspect it.
  getter config : Config

  # Base endpoint from `EndpointResolver#resolve_base`: seeds the connection
  # pool and its TLS context. Requests are routed per dispatch by
  # `self.class.resolve_endpoint`, not by this URI.
  protected getter endpoint : URI
  # Carries `endpoint_prefix` and `sdk_id` only; the rule set is evaluated
  # by `self.class.resolve_endpoint`.
  protected getter endpoint_resolver : AWS::EndpointResolver
  # Protected so presigners can reuse the client's signing settings.
  protected getter signer : ::AWS::Core::SigV4Signer
  private getter pipeline : Middleware::Pipeline
  private getter connection_pool : AWS::Core::HostPools

  # Each client owns one pipeline, including its retry budget and rate limiter.
  protected def self.build_pipeline(
    signer : ::AWS::Core::SigV4Signer,
    config : Config,
    bearer_auth_env_key : String?,
    bearer_only : Bool,
    service_middlewares : Array(Middleware::Base) = [] of Middleware::Base,
    retried_service_middlewares : Array(Middleware::Base) = [] of Middleware::Base,
  ) : Middleware::Pipeline
    bearer_signer = resolve_bearer_signer(config, bearer_auth_env_key: bearer_auth_env_key, bearer_only: bearer_only)
    default_pipeline(
      signer, service_middlewares,
      token_bucket: RetryTokenBucket.new,
      client_rate_limiter: maybe_build_rate_limiter(config),
      config: config,
      retried_service_middlewares: retried_service_middlewares,
      bearer_signer: bearer_signer,
    )
  end

  # Closes every pooled connection. Idempotent; the client is unusable afterwards.
  def close : Nil
    @connection_pool.close
  end

  # Builds a restJson1 / restXml request. `content_type` applies only when
  # there is a body and no `@httpHeader`-bound Content-Type. `query_params`
  # merge onto any query the URI template already carries.
  protected def build_rest_request(
    method : String,
    path : String,
    headers : HTTP::Headers?,
    body : HTTP::Client::BodyType,
    query_params : URI::Params?,
    content_type : String?,
  ) : HTTP::Request
    request_headers = headers || HTTP::Headers.new
    if !content_type.nil? && !body.nil? && !request_headers.has_key?("content-type")
      request_headers["content-type"] = content_type
    end

    request = HTTP::Request.new(method, path, request_headers, body)

    unless query_params.nil? || query_params.empty?
      # RFC 3986 encoding (`%20`, not form-encoding's `+`) so the query matches
      # SigV4's canonical query. Skipped when empty: `query = ""` emits a trailing `?`.
      request.query = AWS::PooledClient.build_rfc3986_query(request.query, query_params)
    end

    request
  end

  # Merges `existing` (URI-template literals like `?x-id=GetObject`) with
  # `query_params`, RFC 3986-encoding every key and value as SigV4 does.
  def self.build_rfc3986_query(existing : String?, query_params : URI::Params) : String
    # On a key collision the operation's value wins.
    operation_keys = Set(String).new
    query_params.each { |k, _| operation_keys << k }
    String.build do |io|
      first = true
      # A nil value writes a bare key (`?analytics`): S3 routes on it, and
      # `?analytics=` is a different route.
      append = ->(k : String, v : String?) do
        io << '&' unless first
        first = false
        URI.encode_path_segment(io, k)
        if v
          io << '='
          URI.encode_path_segment(io, v)
        end
      end
      if existing && !existing.empty?
        existing.split('&').each do |pair|
          next if pair.empty?
          eq = pair.index('=')
          if eq
            # `URI.decode` leaves `+` literal, the inverse of `encode_path_segment`.
            key = URI.decode(pair[0...eq])
            next if operation_keys.includes?(key)
            append.call(key, URI.decode(pair[(eq + 1)..]))
          else
            key = URI.decode(pair)
            next if operation_keys.includes?(key)
            append.call(key, nil)
          end
        end
      end
      query_params.each { |k, v| append.call(k, v) }
    end
  end

  # Assembles the default chain, outermost first:
  #
  #   OperationTimeout → service_middlewares → UserAgent → LambdaRecursionDetection
  #     → EndpointPathPrefix → Compression → ContentMd5 → RequestChecksum → ContentLength
  #     → Retry → SdkInvocationHeaders → retried_service_middlewares
  #     → ResponseChecksum → AttemptTimeout → Signing | BearerSigning → HTTP
  #
  # Everything before Retry runs once per operation (rerunning would e.g.
  # double-compress); everything after runs per attempt, so each attempt is
  # re-signed. OperationTimeout's deadline covers retries; AttemptTimeout's
  # expiry is retryable.
  #
  # Pipelines for one client must share a retry budget. `retried_service_middlewares`
  # see the response before retry classification (e.g. S3's 200-with-Error
  # rewrite to 500). A non-nil `bearer_signer` replaces SigV4 signing;
  # `signer` is then unused.
  def self.default_pipeline(
    signer : ::AWS::Core::SigV4Signer,
    service_middlewares : Array(AWS::Middleware::Base) = [] of AWS::Middleware::Base,
    *,
    token_bucket : RetryTokenBucket,
    client_rate_limiter : ClientRateLimiter? = nil,
    config : Config? = nil,
    retried_service_middlewares : Array(AWS::Middleware::Base) = [] of AWS::Middleware::Base,
    bearer_signer : ::AWS::Core::BearerSigner? = nil,
  ) : Middleware::Pipeline
    # `service_middlewares` run before `EndpointPathPrefixMiddleware`:
    # `S3VhostMiddleware` strips `/{Bucket}` from the bare operation path,
    # which it cannot recognize once the endpoint's path prefix is spliced in.
    middlewares = [
      OperationTimeoutMiddleware.new,
    ] of AWS::Middleware::Base
    middlewares.concat(service_middlewares)
    middlewares.concat([
      UserAgentMiddleware.new,
      LambdaRecursionDetectionMiddleware.new,
      EndpointPathPrefixMiddleware.new,
      CompressionMiddleware.new,
      ContentMd5Middleware.new,
      # `aws.protocols#httpChecksum`; `ContentMd5Middleware` serves the
      # legacy `@httpChecksumRequired`. An operation enables at most one.
      RequestChecksumMiddleware.new,
      # After Compression (compressed size) and RequestChecksum (which sets
      # the aws-chunked encoded size in trailer mode; this only fills an
      # absent header).
      ContentLengthMiddleware.new,
    ] of AWS::Middleware::Base)
    max_retries = AWS::PooledClient.resolve_max_retries(config)
    # `client_rate_limiter` is nil outside adaptive retry mode.
    middlewares << RetryMiddleware.new(max_retries: max_retries, token_bucket: token_bucket, client_rate_limiter: client_rate_limiter)
    # Inside retry so `amz-sdk-request`'s `attempt=N` is per attempt.
    middlewares << SdkInvocationHeadersMiddleware.new(max_retries: max_retries)
    middlewares.concat(retried_service_middlewares)
    middlewares << ResponseChecksumMiddleware.new
    middlewares << AttemptTimeoutMiddleware.new
    if bearer_signer
      middlewares << BearerSigningMiddleware.new(bearer_signer)
    else
      middlewares << SigningMiddleware.new(signer)
    end
    Middleware::Pipeline.new(middlewares)
  end

  # Picks the auth scheme: a `BearerSigner` for `httpBearerAuth`, nil for
  # SigV4. Walks the model's `@auth` order, reordered by
  # `auth_scheme_preference`; the first scheme with an identity source
  # wins. A configured bearer token alone does not switch a dual-mode
  # service to bearer (as in Go, JS and Rust).
  #
  # * `bearer_auth_env_key`: the key for `AWS_BEARER_TOKEN_<KEY>`; when that
  #   variable is set, `httpBearerAuth` goes first.
  # * `bearer_only`: no SigV4 fallback; raises without a bearer token.
  # * `declared_auth_schemes`: the model's `@auth` list; derived from the
  #   other two when nil.
  def self.resolve_bearer_signer(
    config : Config, *,
    bearer_auth_env_key : String? = nil,
    bearer_only : Bool = false,
    declared_auth_schemes : Array(String)? = nil,
  ) : ::AWS::Core::BearerSigner?
    declared = declared_auth_schemes || default_declared_auth_schemes(bearer_auth_env_key, bearer_only)

    env_bearer_provider = bearer_auth_env_key.try { |key| Auth::EnvBearerToken.resolve(key) }

    # Effective order: `httpBearerAuth` if `AWS_BEARER_TOKEN_<KEY>` is set
    # (as Go and Ruby do), then `auth_scheme_preference`, then the declared
    # order. Undeclared names are skipped below.
    preference = config.auth_scheme_preference || [] of String
    effective = [] of String
    if env_bearer_provider && declared.includes?("httpBearerAuth")
      effective << "httpBearerAuth"
    end
    preference.each { |s| effective << s unless effective.includes?(s) }
    declared.each { |s| effective << s unless effective.includes?(s) }

    effective.each do |scheme|
      next unless declared.includes?(scheme)
      case scheme
      when "sigv4"
        # Only anonymous credentials skip SigV4. Credentials that will fail
        # to resolve still select it, so the failure surfaces instead of a
        # silent switch of identity (Go, Rust and Java gate on presence too).
        return unless config.credentials_provider.anonymous?
      when "httpBearerAuth"
        provider = config.bearer_token_provider || env_bearer_provider
        return ::AWS::Core::BearerSigner.new(provider) if provider
        # A broken `[sso-session]` section is reported only once a client
        # needs bearer, so SigV4-only clients are unaffected.
        if failure = config.sso_session_load_failure
          raise Auth::SSOSessionUnavailableError.new(session_name: failure.session_name, cause: failure.cause)
        end
      when "noAuth"
        # The SigV4 pipeline is used; it still signs, which `noAuth`
        # services accept.
        return
      end
    end

    if bearer_only
      raise ::AWS::Error.new(
        "bearer-only service constructed without a bearer token source. " \
        "Set `Config#bearer_token_provider` (e.g. `AWS::Auth::StaticBearerToken.new(token)` " \
        "or `AWS::Auth::SSOBearerToken.for_sso_session(name)`) — no SigV4 fallback exists " \
        "because the service refuses IAM-signed requests."
      )
    end

    nil
  end

  private def self.default_declared_auth_schemes(bearer_auth_env_key : String?, bearer_only : Bool) : Array(String)
    return ["httpBearerAuth"] if bearer_only
    return ["sigv4", "httpBearerAuth"] unless bearer_auth_env_key.nil?
    ["sigv4"]
  end

  # A per-request endpoint with the rule set's auth-scheme overrides and
  # headers. Resolved even for empty `endpoint_params`: the default endpoint
  # can still override signing (e.g. the `account` service's signing region).
  private record ResolvedEndpointWithOverrides,
    url : URI,
    signing_name : String? = nil,
    signing_region : String? = nil,
    auth_scheme : String? = nil,
    headers : Hash(String, Array(String)) = {} of String => Array(String)

  private def resolve_endpoint_with_overrides(endpoint_params : T, static_endpoint_params : T, unsigned : Bool = false) : ResolvedEndpointWithOverrides forall T
    resolved = self.class.resolve_endpoint(@config, endpoint_params, static_endpoint_params, unsigned: unsigned)
    auth_scheme, signing_name, signing_region = AWS::EndpointResolver.extract_auth_scheme(resolved.auth_schemes, @config.auth_scheme_preference)
    # Preferred SigV4a where the endpoint offers only SigV4 (or nothing)
    # drops the endpoint's SigV4 signing region, as Go does (STS's global
    # endpoint pins `us-east-1` for SigV4 only).
    if (auth_scheme.nil? || auth_scheme == "sigv4") && sigv4a_preferred?
      auth_scheme = "sigv4a"
      signing_region = nil
    end
    ResolvedEndpointWithOverrides.new(
      url: resolved.url,
      signing_name: signing_name,
      signing_region: signing_region,
      auth_scheme: auth_scheme,
      headers: resolved.headers,
    )
  end

  # Whether `auth_scheme_preference` selects SigV4a for this client:
  # its model declares SigV4a (`SIGV4A_DECLARED`, generated) and the
  # preference ranks `sigv4a` ahead of `sigv4`.
  private def sigv4a_preferred? : Bool
    {% if @type.has_constant?("SIGV4A_DECLARED") %}
      preference = @config.auth_scheme_preference
      return false if preference.nil?
      sigv4a = preference.index("sigv4a")
      return false if sigv4a.nil?
      sigv4 = preference.index("sigv4")
      sigv4.nil? || sigv4a < sigv4
    {% else %}
      false
    {% end %}
  end

  # Adds rule-set headers the request does not already carry; each value
  # becomes its own header entry.
  private def apply_rule_set_headers(request : HTTP::Request, headers : Hash(String, Array(String))) : Nil
    return if headers.empty?
    headers.each do |name, values|
      next if request.headers.has_key?(name)
      values.each { |v| request.headers.add(name, v) }
    end
  end

  # Pools keyed by host, since middlewares may rewrite the Host (S3 vhost,
  # accelerate, access points). Returned rather than assigned so
  # `initialize` sets `@connection_pool` directly (ivar init analysis).
  protected def self.build_pools(endpoint : URI, config : Config) : AWS::Core::HostPools
    AWS::Core::HostPools.new(endpoint, config.effective_http)
  end

  # Retries (max attempts - 1) from code > `AWS_MAX_ATTEMPTS` > profile
  # `max_attempts` > default.
  def self.resolve_max_retries(config : Config? = nil) : Int32
    if code_attempts = config.try(&.code_max_attempts)
      return code_attempts - 1
    end
    if raw = ENV["AWS_MAX_ATTEMPTS"]?.presence
      parsed = raw.to_i?
      if parsed.nil? || parsed < 1
        raise ::AWS::Error.new(
          "Invalid AWS_MAX_ATTEMPTS=#{raw.inspect} — must be a positive integer (attempts INCLUDES the initial call)."
        )
      end
      return parsed - 1
    end
    if profile_attempts = config.try(&.profile_max_attempts)
      return profile_attempts - 1
    end
    RetryMiddleware::DEFAULT_MAX_RETRIES
  end

  def self.maybe_build_rate_limiter(config : Config? = nil) : ClientRateLimiter?
    # Retry mode from code > `AWS_RETRY_MODE` > profile `retry_mode`; an
    # empty env var counts as unset.
    code_mode = config.try(&.code_retry_mode)
    env_mode = ENV["AWS_RETRY_MODE"]?.presence.try { |raw| Config::RetryMode.parse(raw, :AWS_RETRY_MODE) }
    profile_mode = config.try(&.profile_retry_mode)
    effective_mode = code_mode || env_mode || profile_mode
    return unless effective_mode == Config::RetryMode::Adaptive
    source = if code_mode == Config::RetryMode::Adaptive
               "Config.retry_mode"
             elsif env_mode == Config::RetryMode::Adaptive
               "AWS_RETRY_MODE"
             else
               "profile retry_mode"
             end
    ::AWS::Log.debug do
      "#{source}=adaptive — AIMD client-side rate limiter active on this Client."
    end
    ClientRateLimiter.new
  end

  # Runs `request` through the middleware pipeline and returns the
  # buffered response.
  #
  # The request body is fully consumed before this returns;
  # `TransferManager` reuses part buffers on that assumption.
  def dispatch(
    request : HTTP::Request,
    operation : String,
    traits : Middleware::OperationTraits = Middleware::OperationTraits.new,
    *,
    endpoint_params : T,
    host_prefix : String? = nil,
    static_endpoint_params : T,
  ) : HTTP::Client::Response forall T
    execute_request(request, operation, traits, endpoint_params, static_endpoint_params, host_prefix)
  end

  # Block form of `dispatch` for streaming responses: yields the response
  # while the connection is held; the connection returns to the pool when
  # the block exits. Checksums are validated incrementally by `HashingIO`.
  def stream_dispatch(
    request : HTTP::Request,
    operation : String,
    traits : Middleware::OperationTraits = Middleware::OperationTraits.new,
    *,
    endpoint_params : T,
    host_prefix : String? = nil,
    static_endpoint_params : T,
    &block : HTTP::Client::Response ->
  ) : Nil forall T
    execute_request(request, operation, traits, endpoint_params, static_endpoint_params, host_prefix, block)
  end

  private def execute_request(
    request : HTTP::Request,
    operation : String,
    traits : Middleware::OperationTraits,
    endpoint_params : T,
    static_endpoint_params : T,
    host_prefix : String?,
    consumer = nil,
  ) : HTTP::Client::Response forall T
    resolved = resolve_endpoint_with_overrides(endpoint_params, static_endpoint_params, unsigned: traits.unsigned?)
    endpoint_uri = resolved.url
    # `@endpoint(hostPrefix:)`, already expanded (e.g. `"tenant42.data."`).
    if host_prefix && !host_prefix.empty? && (host = endpoint_uri.host) && !@config.disable_host_prefix_injection?
      endpoint_uri = endpoint_uri.dup
      endpoint_uri.host = "#{host_prefix}#{host}"
    end
    # Before signing: rule-set headers are signed (S3 Outposts).
    apply_rule_set_headers(request, resolved.headers)
    context = Middleware::Context.new(
      request: request,
      endpoint: endpoint_uri,
      service: @endpoint_prefix,
      region: @config.region,
      operation: operation,
      config: @config,
      traits: traits,
      signing_name_override: resolved.signing_name,
      signing_region_override: resolved.signing_region,
      auth_scheme_override: resolved.auth_scheme,
      endpoint_is_override: @endpoint_resolver.endpoint_override?(@config),
      base_endpoint_host: @endpoint.host,
    )

    # Sub-requests (credential refresh, endpoint discovery, S3 Express)
    # inherit cancellation from this operation.
    ::AWS::CancellationContext.with(context) do
      @pipeline.call(context) { |ctx| execute_attempt(ctx, consumer) }
    end
  rescue ex : ::IO::Error | ::OpenSSL::SSL::Error
    # After handoff an IO error may be from the caller's own sink.
    raise ex if consumer && context && context.response_consumed
    raise AWS::NetworkError.new(ex)
  end

  private def execute_attempt(ctx : Middleware::Context, consumer) : HTTP::Client::Response
    AWS::PooledClient.guard_pre_wire_cancel!(ctx)
    fire_request_hook(ctx)
    started = Time.instant
    pool_wait = nil
    # Exactly one of `on_response` / `on_error` fires per attempt: a raise
    # from the caller's block after the response arrived gets `on_response`
    # only.
    response_hook_fired = false
    block_error = nil
    begin
      # Route by the final, signed Host. A timeout in any enclosing
      # operation closes the leased connection to interrupt blocked IO.
      response = @connection_pool.checkout(ctx.request.headers["Host"]?, ::AWS::CancellationContext.current_cancel_handles) do |client, lease|
        pool_wait = lease.pool_wait
        request = build_effective_request(ctx)
        if consumer
          client.exec(request) do |resp|
            fire_response_hook(ctx, resp, Time.instant - started, pool_wait)
            response_hook_fired = true
            block_error = consume_stream(ctx, resp, lease, consumer)
            resp
          end
        else
          resp = client.exec(request)
          # Not re-pooled after `Connection: close` on either side: servers
          # often don't echo a request's `Connection: close` (RFC 9112 §9.6).
          lease.discard! unless resp.keep_alive? && effective_request_keeps_alive?(ctx)
          # Check inside the lease so a truncated body discards the connection.
          AWS::PooledClient.raise_on_truncated_body!(resp, ctx.request.method)
          resp
        end
      end
      if error = block_error
        raise error
      end
      fire_response_hook(ctx, response, Time.instant - started, pool_wait) unless response_hook_fired
      response
    rescue ex
      ex.operation ||= ctx.operation if ex.is_a?(HasOperationContext)
      fire_error_hook(ctx, ex, Time.instant - started, pool_wait) unless response_hook_fired
      raise ex
    end
  end

  # Return the block's error for re-raising after checkout. An error response
  # decoded to EOF before raising a ServiceError leaves a reusable connection.
  private def consume_stream(
    ctx : Middleware::Context,
    response : HTTP::Client::Response,
    lease : AWS::Core::ConnectionLease,
    consumer : HTTP::Client::Response ->,
  ) : Exception?
    delivered, watch = prepare_stream(ctx, response)
    # Errors decoded by the generated block are still eligible for retry.
    ctx.response_consumed = true if response.success?
    # The disarm list is shared across attempts. A cancelled attempt must
    # leave the next attempt's watchdog running.
    ctx.scope.disarm_timeouts! unless ctx.attempt_cancelled?

    error = nil
    begin
      consumer.call(delivered)
    rescue ex
      error = ex
    ensure
      # Never drain an unbounded event stream. Drain bounded bodies through
      # the truncation watch, bypassing the checksum wrapper so only the
      # caller's own reads can complete checksum validation.
      if ctx.traits.event_stream?
        lease.discard!
      else
        reusable = response.keep_alive? && effective_request_keeps_alive?(ctx) &&
                   AWS::Core.drain_for_reuse?(watch || response.body_io?)
        if watch && watch.truncated?
          reusable = false
          error ||= truncated_body_error(watch)
        end
        lease.discard! unless reusable
      end
    end
    error
  end

  # Raises a (retryable) `IO::Error` when the buffered body is shorter or
  # longer than `Content-Length`: `IO::Sized` returns short at EOF without
  # raising when the connection closes mid-body.
  #
  # Skipped for HEAD (RFC 9110 §9.3.2), for 1xx/204/304 (no body, RFC 9110
  # §6.4.1), for chunked responses, and for a missing or non-integer
  # `Content-Length`.
  def self.raise_on_truncated_body!(response : ::HTTP::Client::Response, request_method : String) : Nil
    return if request_method == "HEAD"
    status = response.status_code
    return if status == 204 || status == 304 || (100 <= status < 200)
    return if response.headers["Transfer-Encoding"]?.try(&.downcase.includes?("chunked"))
    raw_length = response.headers["Content-Length"]?
    return if raw_length.nil?
    declared = raw_length.to_i64?
    return if declared.nil?
    delivered = response.body.bytesize.to_i64
    return if delivered == declared
    raise ::IO::Error.new(
      "response body truncated: server declared Content-Length=#{declared} " \
      "but delivered #{delivered} bytes (connection closed mid-body)"
    )
  end

  # In trailing-checksum mode, wraps the body in a `TrailerRequest` per
  # attempt, so the `RequestHashingIO` is fresh on each retry and
  # `ctx.request` keeps its replayable body. The `TrailerRequest` shares
  # `ctx.request.headers`, which were already signed.
  private def build_effective_request(ctx : Middleware::Context) : ::HTTP::Request
    effective =
      if ctx.trailing_checksum_mode? &&
         (body = ctx.request.body).is_a?(::IO) &&
         (algorithm = ctx.trailing_checksum_algorithm) &&
         (trailer_header_name = ctx.request.headers["x-amz-trailer"]?)
        hashing_body = ::AWS::Core::RequestHashingIO.new(body, algorithm)
        ::AWS::Core::TrailerRequest.new(
          method: ctx.request.method,
          resource: ctx.request.resource,
          headers: ctx.request.headers,
          hashing_body: hashing_body,
          trailer_header_name: trailer_header_name,
        )
      else
        ctx.request
      end
    # On the wrapped request: the trailer wrappers are what it detects.
    AWS::PooledClient.disable_keepalive_for_risky_body!(effective)
    effective
  end

  # Debug-logs a buffered response body. Bodies of operations whose output
  # has `@sensitive` members (STS credentials, tokens) are redacted.
  protected def log_response_body(operation : String, response : ::HTTP::Client::Response, traits : Middleware::OperationTraits) : Nil
    if traits.response_contains_sensitive?
      ::AWS::Log.debug { "Operation #{operation.inspect} responded with status #{response.status_code} (body redacted: contains @sensitive members; #{response.body.bytesize} bytes)" }
    else
      ::AWS::Log.debug { "Operation #{operation.inspect} responded with:\n#{response.body}" }
    end
  end

  # Whether a streamed response's checksum is validated: the operation
  # models response checksums (`httpChecksum`), and under `WhenRequired`
  # the request opted in with `x-amz-checksum-mode: ENABLED`.
  def self.validate_streaming_response_checksum?(ctx : Middleware::Context) : Bool
    AWS::ResponseChecksumMiddleware.should_validate?(ctx)
  end

  # The `{algorithm, expected}` to validate a streamed response against, or
  # nil. Error and ranged (206 / `Content-Range`) responses are not
  # validated: a stray checksum header on an error body would mask the
  # `ServiceError`.
  def self.streaming_checksum_target(ctx : Middleware::Context, response : ::HTTP::Client::Response) : {String, String}?
    return unless validate_streaming_response_checksum?(ctx)
    return unless response.success?
    return if response.status_code == 206
    return unless response.headers["Content-Range"]?.nil?
    AWS::Core::ChecksumAlgorithm.select_from_response(
      response.headers,
      ctx.traits.response_checksum_algorithms,
    )
  end

  # Watch the framed body before hashing it. The caller reads through both
  # layers, but the pool can drain through the watch alone.
  private def prepare_stream(ctx : Middleware::Context, response : HTTP::Client::Response) : {HTTP::Client::Response, AWS::Core::TruncationWatchIO?}
    source = response.body_io?
    watch = AWS::Core::TruncationWatchIO.new(source) if source.is_a?(::HTTP::FixedLengthContent)
    body = watch

    # Only the SDK may set the validated-algorithm header.
    response.headers.delete(AWS::ResponseChecksumMiddleware::VALIDATED_HEADER)
    if chosen = AWS::PooledClient.streaming_checksum_target(ctx, response)
      algorithm, expected = chosen
      # Validate on the last byte even if the caller never reads past it.
      length = response.headers["Content-Length"]?.try(&.to_i64?)
      body = AWS::Core::HashingIO.new(body || response.body_io, algorithm, expected, length)
      response.headers[AWS::ResponseChecksumMiddleware::VALIDATED_HEADER] = algorithm
    end
    return {response, nil} unless body

    delivered = HTTP::Client::Response.new(
      status_code: response.status_code,
      status_message: response.status_message,
      headers: response.headers,
      body_io: body,
      version: response.version,
    )
    {delivered, watch}
  end

  # A `NetworkError`, as for other transport failures.
  private def truncated_body_error(watch : AWS::Core::TruncationWatchIO) : AWS::NetworkError
    ::AWS::NetworkError.new(::IO::Error.new(
      "streaming response body truncated: connection closed with #{watch.read_remaining} bytes still framed against Content-Length"
    ))
  end

  # A raising observability hook is logged and swallowed, never failing
  # the request. The bare rescue is deliberate.
  private def safe_call_hook(name : String, &) : Nil
    yield
  rescue ex
    AWS::Log.warn(exception: ex) { "AWS observability hook #{name.inspect} raised; swallowed to preserve request flow" }
  end

  # False when the sent request's `Connection` header has a `close` token.
  private def effective_request_keeps_alive?(ctx : AWS::Middleware::Context) : Bool
    conn = ctx.request.headers["Connection"]?
    return true if conn.nil?
    !conn.split(',').any? { |token| token.strip.compare("close", case_insensitive: true) == 0 }
  end

  # Sets `Connection: close` when stdlib's `HTTP::Client` could not safely
  # resend the body after a dropped keep-alive connection: a one-shot
  # `RequestHashingIO` or `TrailerRequest`, or an IO not at position 0
  # (stdlib's resend would rewind it to 0).
  def self.disable_keepalive_for_risky_body!(request : HTTP::Request) : Nil
    return if request.headers["Connection"]?
    body = request.body
    risky = case body
            when ::AWS::Core::RequestHashingIO
              true
            when ::IO
              # Non-seekable IOs (pipes, sockets) raise on `pos`: risky.
              probed_pos = if body.responds_to?(:pos)
                             begin
                               body.pos
                             rescue ::IO::Error
                               nil
                             end
                           end
              probed_pos.nil? || probed_pos > 0
            else
              false
            end
    risky ||= request.is_a?(::AWS::Core::TrailerRequest)
    return unless risky
    request.headers["Connection"] = "close"
  end

  # Raises before the wire send when a timeout already cancelled the
  # operation or attempt: a timed-out work fiber keeps running, and must not
  # send a (possibly mutating) request the caller has given up on.
  def self.guard_pre_wire_cancel!(ctx : Middleware::Context) : Nil
    return unless ctx.cancelled? || ctx.attempt_cancelled?
    raise AWS::RequestCancelledError.new("operation cancelled before wire send (likely after a timeout)")
  end

  # Hooks are resolved per event, so global hooks registered after the
  # client was built still apply. Each hook is isolated by `safe_call_hook`.
  private def fire_request_hook(ctx : Middleware::Context) : Nil
    hooks = Observability.effective_hooks(@config.on_request, Observability.global_request_hooks)
    return if hooks.empty?
    event = Observability::RequestEvent.new(
      operation: ctx.operation,
      service: ctx.service,
      region: ctx.region,
      attempt: ctx.attempt,
      request: ctx.request,
    )
    hooks.each do |hook|
      safe_call_hook("on_request") { hook.call(event) }
    end
  end

  private def fire_response_hook(ctx : Middleware::Context, response : HTTP::Client::Response, duration : Time::Span, pool_wait : Time::Span? = nil) : Nil
    hooks = Observability.effective_hooks(@config.on_response, Observability.global_response_hooks)
    return if hooks.empty?
    event = Observability::ResponseEvent.new(
      operation: ctx.operation,
      service: ctx.service,
      region: ctx.region,
      attempt: ctx.attempt,
      request: ctx.request,
      response: response,
      duration: duration,
      pool_wait: pool_wait,
    )
    hooks.each do |hook|
      safe_call_hook("on_response") { hook.call(event) }
    end
  end

  private def fire_error_hook(ctx : Middleware::Context, ex : Exception, duration : Time::Span, pool_wait : Time::Span? = nil) : Nil
    hooks = Observability.effective_hooks(@config.on_error, Observability.global_error_hooks)
    return if hooks.empty?
    event = Observability::ErrorEvent.new(
      operation: ctx.operation,
      service: ctx.service,
      region: ctx.region,
      attempt: ctx.attempt,
      request: ctx.request,
      error: ex,
      duration: duration,
      pool_wait: pool_wait,
    )
    hooks.each do |hook|
      safe_call_hook("on_error") { hook.call(event) }
    end
  end
end
