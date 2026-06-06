require "http/client"
require "uri"
require "./connection_pool"
require "./config"
require "./sigv4_signer"
require "./patched_http_client"

module AWS::Core
  # Routes checkouts to a `ConnectionPool` per target host, so the
  # connection goes where the request's final `Host` points. Middlewares
  # rewrite the host (S3 virtual-hosted buckets, Transfer Acceleration,
  # access points), and accelerate and access-point hosts are different
  # fleets from the regional endpoint.
  #
  # - A `nil` host, or one equal to the default endpoint's, connects to
  #   `default_endpoint` verbatim, keeping its scheme and explicit port.
  # - Any other host connects to `scheme://host[:port]` with the default
  #   endpoint's scheme.
  # - Keys are case-folded (RFC 9110: Host is case-insensitive).
  #
  # Pools are created lazily. Each checkout reaps the other pools' expired
  # idle connections and closes pools left empty and unused for
  # `dormant_pool_ttl`.
  class HostPools
    @default_key : String
    @default_host : String?
    # Every pool in one instance uses the default endpoint's scheme.
    @default_scheme : String
    @tls_context : ::HTTP::Client::TLSContext

    # How long a pool with no live sockets and no waiters may go unused
    # before it is dropped, so many-host workloads (one pool per S3
    # bucket host) don't accumulate pools.
    DORMANT_POOL_TTL = 5.minutes

    getter dormant_pool_ttl : Time::Span

    def initialize(@default_endpoint : URI, @http : AWS::Config::HTTP, @dormant_pool_ttl : Time::Span = DORMANT_POOL_TTL)
      @mutex = Mutex.new
      @pools = Hash(String, ConnectionPool(HTTP::Client)).new
      # Monotonic, so a wall-clock step can't skew eviction.
      @pool_last_access = Hash(String, Time::Instant).new
      @closed = false
      @default_scheme = (@default_endpoint.scheme || "https").downcase
      # One TLS context for every connection. Without it stdlib builds a
      # context per socket, re-parsing the CA bundle each time and losing
      # session resumption.
      @tls_context = build_shared_tls_context
      # Bare, case-folded host for `uri_for`.
      @default_host = @default_endpoint.host.try(&.downcase)
      # The canonical Host form the signer uses (port included when
      # non-default), so `pool_for("localhost:4566")` hits the default pool.
      @default_key = normalize_key(::AWS::Core::SigV4Signer.canonical_host(@default_endpoint))
    end

    # Checks out a connection to `host` (falling back to the default
    # endpoint when `nil`) and yields it with its lease. Cancellation
    # handles pass straight through to the underlying pool.
    def checkout(host : String?, cancellation : Array(AWS::CancellationHandle) = NO_CANCELLATION, & : HTTP::Client, ConnectionLease -> R) : R forall R
      pool = pool_for(host)
      # The target pool reaps its own idle entries on acquire.
      sweep_expired_idle(except: pool)
      pool.checkout(cancellation) { |client, lease| yield client, lease }
    end

    # The pool serving `host`, created on first use. Raises
    # `AWS::ClientClosedError` after `close`, rather than building a fresh
    # pool.
    def pool_for(host : String?) : ConnectionPool(HTTP::Client)
      key = host ? normalize_key(host) : @default_key
      @mutex.synchronize do
        raise AWS::ClientClosedError.new if @closed
        @pool_last_access[key] = Time.instant
        @pools[key] ||= build_pool(key)
      end
    end

    # Number of distinct host pools created so far.
    def host_count : Int32
      @mutex.synchronize { @pools.size }
    end

    # Closes every pool; later `pool_for` calls raise
    # `AWS::ClientClosedError`. Idempotent.
    def close : Nil
      pools = @mutex.synchronize do
        @closed = true
        @pools.values
      end
      pools.each(&.close)
    end

    # Whether `close` has been called.
    def closed? : Bool
      @mutex.synchronize { @closed }
    end

    # The TLS context shared by every pool, from `Config::HTTP#tls`:
    #   nil     → a shared context on https (from `ca_bundle` when set),
    #             nil on http.
    #   false   → http endpoints only; raises on https.
    #   true    → https endpoints only; becomes a shared context (from
    #             `ca_bundle` when set).
    #   Context → https endpoints only; used as given, ignoring
    #             `ca_bundle`.
    private def build_shared_tls_context : ::HTTP::Client::TLSContext
      user = @http.tls
      is_https = @default_scheme == "https"
      case user
      in Nil
        {% if flag?(:without_openssl) %}
          is_https
        {% else %}
          is_https ? default_client_context : nil
        {% end %}
      in false
        if is_https
          raise ::AWS::Error.new(
            "Config::HTTP#tls: false but the default endpoint scheme is `https` — " \
            "disabling TLS on an https endpoint is a configuration mismatch. " \
            "Either drop the tls: kwarg or switch the endpoint to http://."
          )
        end
        false
      in true
        if !is_https
          raise ::AWS::Error.new(
            "Config::HTTP#tls: true but the default endpoint scheme is `http` — " \
            "TLS on a non-https endpoint is a configuration mismatch. " \
            "Either drop the tls: kwarg or switch the endpoint to https://."
          )
        end
        {% if flag?(:without_openssl) %}
          true
        {% else %}
          default_client_context
        {% end %}
      in ::OpenSSL::SSL::Context::Client
        if !is_https
          raise ::AWS::Error.new(
            "Config::HTTP#tls was supplied but the default endpoint scheme is `http` — " \
            "TLS context on a non-https endpoint is a configuration mismatch. " \
            "Either drop the tls: kwarg or switch the endpoint to https://."
          )
        end
        user
      end
    end

    {% unless flag?(:without_openssl) %}
      # The context when the caller didn't supply one: trusting only
      # `ca_bundle` when set, otherwise the system store.
      private def default_client_context : ::OpenSSL::SSL::Context::Client
        if bundle = @http.ca_bundle
          ::AWS::Core::TLS.client_context(bundle)
        else
          ::OpenSSL::SSL::Context::Client.new
        end
      end
    {% end %}

    private def normalize_key(host : String) : String
      # Drops the scheme's default port (RFC 3986 §3.2.3) so
      # `example.com:443` and `example.com` share a key.
      lowered = host.downcase
      default_port = @default_scheme == "https" ? ":443" : ":80"
      lowered.ends_with?(default_port) ? lowered[0...-default_port.size] : lowered
    end

    # Reaps expired idle connections in every pool but `except`, and
    # closes pools with no live sockets or waiters unused for longer than
    # `dormant_pool_ttl`. Runs on every `checkout`; public for callers
    # that only use `pool_for`.
    def sweep_expired_idle(except : ConnectionPool(HTTP::Client)? = nil) : Nil
      # Not held across per-pool mutexes, for lock ordering.
      entries = @mutex.synchronize { @pools.to_a }
      now = Time.instant
      evict_keys = [] of String
      entries.each do |(key, pool)|
        next if except && pool.same?(except)
        pool.reap_expired_idle
        last = @mutex.synchronize { @pool_last_access[key]? }
        next if last.nil?
        next unless pool.size.zero? && pool.waiting_count.zero?
        evict_keys << key if (now - last) > @dormant_pool_ttl
      end
      return if evict_keys.empty?
      to_close = @mutex.synchronize do
        evict_keys.compact_map do |key|
          # Re-checked under the mutex: a checkout may have used the pool
          # since the snapshot.
          last = @pool_last_access[key]?
          pool = @pools[key]?
          next if last.nil? || pool.nil?
          next unless pool.size.zero? && pool.waiting_count.zero?
          next if (now - last) <= @dormant_pool_ttl
          @pools.delete(key)
          @pool_last_access.delete(key)
          pool
        end
      end
      to_close.each(&.close)
    end

    private def build_pool(key : String) : ConnectionPool(HTTP::Client)
      target = uri_for(key)
      http = @http
      ConnectionPool(HTTP::Client).new(
        max_size: http.pool_size,
        max_idle: http.idle_pool_size,
        checkout_timeout: http.checkout_timeout,
        idle_timeout: http.idle_timeout,
      ) do
        # `PatchedHTTPClient` drops stdlib's silent resend on IO error.
        # `HTTP::Client.new` raises when given a TLS context for an http
        # URI, so http targets get `nil`.
        effective_tls = target.scheme == "http" ? nil.as(::HTTP::Client::TLSContext) : @tls_context
        client = AWS::PatchedHTTPClient.new(target, effective_tls)
        client.connect_timeout = http.connect_timeout
        client.read_timeout = http.read_timeout
        client.write_timeout = http.write_timeout
        # No transparent gzip decoding, as in other AWS SDKs: response
        # checksums cover the stored bytes, not decompressed ones.
        client.compress = false
        client
      end
    end

    # The URI a pool for normalized `key` connects to.
    def uri_for(key : String) : URI
      host, port = split_host_port(key)
      if host == @default_host && (port.nil? || port == @default_endpoint.port)
        return @default_endpoint
      end
      URI.new(scheme: @default_endpoint.scheme, host: host, port: port)
    end

    # Splits a Host value into hostname and optional port, handling
    # bracketed IPv6 (`[::1]:443`) and bare IPv6. IPv6 hosts keep their
    # brackets, as `URI#host` does, so `URI.new(host:)` round-trips.
    private def split_host_port(key : String) : {String, Int32?}
      if key.starts_with?('[')
        closing = key.index(']')
        return {key, nil} if closing.nil?
        rest = key[(closing + 1)..]
        if rest.starts_with?(':') && (port = rest[1..].to_i?)
          return {key[0..closing], port}
        end
        return {key, nil}
      end
      # More than one colon without brackets = bare IPv6, no port.
      return {key, nil} if key.count(':') > 1
      host, _, port_part = key.rpartition(':')
      return {key, nil} if host.empty?
      if port = port_part.to_i?
        {host, port}
      else
        {key, nil}
      end
    end
  end
end
