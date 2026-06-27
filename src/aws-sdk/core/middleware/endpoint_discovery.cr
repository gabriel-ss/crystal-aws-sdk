require "./pipeline"
require "../endpoint_discovery"
require "../errors"
require "../codecs/error_code_extractor"

# Routes operations carrying `aws.api#clientDiscoveredEndpoint` to the host
# returned by the service's `DescribeEndpoints`.
#
# * `required: true` (Timestream): discovery must succeed, otherwise
#   `DiscoveryFailedError`.
# * `required: false` (DynamoDB): only when `endpoint_discovery_enabled`
#   is true; falls back to the regional endpoint when discovery fails.
#
# Entries are cached per access-key id for the response's
# `CachePeriodInMinutes`. An `InvalidEndpointException` response evicts the
# entry and re-dispatches once with fresh discovery, as botocore does. The
# error is detected on the response because modeled errors are raised
# after the pipeline returns. Runs outside `RetryMiddleware`.
class AWS::EndpointDiscoveryMiddleware < AWS::Middleware::Base
  # Raised when required discovery fails or returns no endpoints, or when a
  # discovered host is outside the partition's DNS suffixes. `cause` holds
  # the fetch error, if any.
  class DiscoveryFailedError < ::AWS::Error
    getter operation : String

    def initialize(@operation : String, cause : ::Exception? = nil, *, message : String? = nil)
      msg = String.build do |s|
        s << "Endpoint discovery failed for operation #{@operation.inspect}: "
        if m = message
          s << m
        elsif c = cause
          s << c.class.name << ": " << c.message
        else
          s << "`DescribeEndpoints` returned no endpoints"
        end
      end
      super(msg, cause: cause)
    end
  end

  # Raised when `endpoint_discovery_enabled` is explicitly true and a custom
  # endpoint is configured, as Go's SDK does.
  class CustomEndpointWithRequiredDiscoveryError < ::AWS::Error
    getter operation : String

    def initialize(@operation : String)
      super(
        "Operation #{@operation.inspect} requires endpoint discovery, but a custom endpoint is configured. " \
        "Set `Config#endpoint_url` / `AWS_ENDPOINT_URL_*` only against an endpoint that serves DescribeEndpoints, " \
        "or unset the custom endpoint to use the standard regional + discovered routing."
      )
    end
  end

  # Calls the service's `DescribeEndpoints` and normalizes the response.
  alias Fetcher = -> ::Array(AWS::EndpointDiscovery::DiscoveredEndpoint)

  # Single-flight slot for one cache key. Refcounted so the map entry lives
  # while any fiber is queued on its mutex; otherwise a newcomer could mint
  # a second slot and fetch concurrently.
  private class RefreshSlot
    getter mutex : Mutex
    property waiters : Int32

    def initialize
      @mutex = Mutex.new
      @waiters = 0
    end
  end

  def initialize(
    @cache : AWS::EndpointDiscovery::Cache,
    @fetcher : Fetcher,
    @discovery_operation : String = "DescribeEndpoints",
  )
    @refresh_locks_mutex = Mutex.new
    @refresh_locks = {} of String => RefreshSlot
  end

  # Number of live single-flight slots; zero when no refresh is in flight. For tests.
  def refresh_locks_size : Int32
    @refresh_locks_mutex.synchronize { @refresh_locks.size }
  end

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> ::HTTP::Client::Response) : ::HTTP::Client::Response
    # The fetcher's own `DescribeEndpoints` call would otherwise recurse.
    return next_call.call(context) if context.operation == @discovery_operation

    return next_call.call(context) unless should_discover?(context)

    # A custom endpoint skips discovery, even for `required: true` ops
    # (e.g. Timestream against LocalStack). Explicitly enabling discovery
    # alongside a custom endpoint is a configuration error, as in Go.
    if context.endpoint_is_override?
      if context.config.endpoint_discovery_enabled == true
        raise CustomEndpointWithRequiredDiscoveryError.new(context.operation)
      end
      return next_call.call(context)
    end

    identity = identity_for(context)
    key = AWS::EndpointDiscovery::Cache.compose_key(identity)
    address = resolve_address(context, key)

    # Restored if re-discovery after `InvalidEndpointException` yields nothing.
    base_host = context.endpoint.host
    base_scheme = context.endpoint.scheme
    base_port = context.endpoint.port

    apply_endpoint(context, address) if address

    # Dispatch drains the body; the re-dispatch must rewind it, or it sends
    # zero bytes under the original `Content-Length`. Only seekable bodies
    # can be rewound.
    body = context.request.body
    body_initial_pos = body.is_a?(::IO) && body.responds_to?(:pos) ? body.pos : nil

    response = next_call.call(context)
    return response if response.success?
    return response unless invalid_endpoint?(response)

    # The cached endpoint is stale: evict and re-dispatch once.
    @cache.evict(key)
    fresh_address = resolve_address(context, key)
    if fresh_address
      apply_endpoint(context, fresh_address)
    else
      # Don't re-send to the host that just rejected the request.
      restore_endpoint(context, base_host, base_scheme, base_port)
    end

    if body_initial_pos && body.is_a?(::IO) && body.responds_to?(:pos=)
      body.pos = body_initial_pos
    end
    # The re-dispatch runs the retry loop afresh, so attempts count from zero.
    context.attempt = 0
    next_call.call(context)
  end

  private def restore_endpoint(context : AWS::Middleware::Context, host : String?, scheme : String?, port : Int32?) : Nil
    context.endpoint.host = host
    context.endpoint.scheme = scheme
    context.endpoint.port = port
    if host
      host_header = port.nil? ? host : "#{host}:#{port}"
      context.request.headers["Host"] = host_header
    end
  end

  # Uses the same error-code extraction as `RetryMiddleware`.
  private def invalid_endpoint?(response : ::HTTP::Client::Response) : Bool
    body = response.body
    code = ::AWS::Core::ErrorCodeExtractor.from_response(response, body)
    code == "InvalidEndpointException"
  end

  # `Config#endpoint_discovery_enabled`: `false` disables discovery even for
  # `required` ops; `true` enables it for all modeled ops; `nil` (default)
  # enables it for `required` ops only.
  private def should_discover?(context : AWS::Middleware::Context) : Bool
    flag = context.config.endpoint_discovery_enabled
    return false if flag == false
    return true if context.traits.endpoint_discovery_required?
    context.traits.endpoint_discovery_modeled? && flag == true
  end

  # Cache key identity. A provider that raises yields the anonymous key.
  private def identity_for(context : AWS::Middleware::Context) : String?
    context.config.credentials_provider.credentials.access_key_id
  rescue
    nil
  end

  # Returns nil (use the regional endpoint) when non-required discovery fails.
  private def resolve_address(context : AWS::Middleware::Context, key : String) : String?
    if entry = @cache.get?(key)
      return entry.address unless entry.expired?
    end

    refresh_address(context, key)
  end

  # Fetches synchronously and caches the first endpoint. Concurrent misses
  # on one key serialize on a per-key mutex, so a cold-cache burst makes a
  # single `DescribeEndpoints` call.
  private def refresh_address(context : AWS::Middleware::Context, key : String) : String?
    slot = @refresh_locks_mutex.synchronize do
      s = @refresh_locks[key] ||= RefreshSlot.new
      s.waiters += 1
      s
    end
    slot.mutex.synchronize do
      # A fiber that held the lock before us may have filled the cache.
      if entry = @cache.get?(key)
        return entry.address unless entry.expired?
      end
      do_refresh(context, key)
    ensure
      # Drop the slot only when the last waiter leaves (see `RefreshSlot`).
      @refresh_locks_mutex.synchronize do
        slot.waiters -= 1
        @refresh_locks.delete(key) if slot.waiters == 0
      end
    end
  end

  private def do_refresh(context : AWS::Middleware::Context, key : String) : String?
    endpoints = @fetcher.call
    first = endpoints.first?
    if first.nil?
      if context.traits.endpoint_discovery_required?
        raise DiscoveryFailedError.new(context.operation)
      end
      return
    end
    @cache.put(key, first.address, first.cache_period)
    first.address
  rescue ex : DiscoveryFailedError
    raise ex
  rescue ex : ::Exception
    if context.traits.endpoint_discovery_required?
      raise DiscoveryFailedError.new(context.operation, cause: ex)
    end
    nil
  end

  # Applies a discovered address (bare host or URL) to the endpoint and Host
  # header. Only the host changes: scheme and port stay as configured, so a
  # forged response can't downgrade TLS or pick a port, as in Go's SDK.
  #
  # The host must be the partition's DNS suffix or a subdomain of it
  # (matched on `.<suffix>`, so `evil-amazonaws.com` is rejected).
  private def apply_endpoint(context : AWS::Middleware::Context, address : String) : Nil
    parsed = if address.starts_with?("http://") || address.starts_with?("https://")
               ::URI.parse(address)
             else
               ::URI.new(host: address)
             end
    host = parsed.host
    return if host.nil? || host.empty?

    # Dual-stack clients may be routed under `api.aws`.
    partition = ::AWS::Endpoints::Partitions.for(context.region)
    expected_suffixes = {partition.dns_suffix, partition.dual_stack_dns_suffix}
    matches = expected_suffixes.any? { |sfx| host == sfx || host.ends_with?(".#{sfx}") }
    unless matches
      raise DiscoveryFailedError.new(
        context.operation,
        message: "endpoint discovery returned #{host.inspect} which is not under the caller's partition DNS suffixes (#{expected_suffixes.inspect}); refusing to redirect signed traffic to an unvetted host",
      )
    end

    context.endpoint.host = host
    port = context.endpoint.port
    host_header = port.nil? ? host : "#{host}:#{port}"
    context.request.headers["Host"] = host_header
  end
end

# Service-agnostic record returned by per-service fetchers.
module AWS::EndpointDiscovery
  struct DiscoveredEndpoint
    getter address : String
    getter cache_period : Time::Span

    def initialize(@address : String, @cache_period : Time::Span)
    end
  end
end
