require "mutex"

# Endpoint-discovery cache for services with
# `aws.api#clientEndpointDiscovery`: DynamoDB (optional, off unless
# `Config#endpoint_discovery_enabled`) and Timestream Write/Query
# (required on data-plane operations).
#
# In-memory and per-process; entries are keyed by credential identity
# and expire by TTL.
module AWS::EndpointDiscovery
  # A discovered address and the absolute time it expires.
  struct CacheEntry
    getter address : String
    getter expires_at : Time

    def initialize(@address : String, @expires_at : Time)
    end

    def expired?(now : Time = Time.utc) : Bool
      now >= @expires_at
    end
  end

  # Thread-safe map of composed key → `CacheEntry`; every operation takes
  # the mutex. Passive: the endpoint-discovery middleware calls
  # `DescribeEndpoints` on a miss or expiry and stores the result.
  class Cache
    @entries = {} of String => CacheEntry
    @mutex = Mutex.new

    # The entry for `key`, expired or not; the caller checks `expired?`.
    def get?(key : String) : CacheEntry?
      @mutex.synchronize { @entries[key]? }
    end

    # Inserts or replaces the entry for `key`; `cache_period` comes from
    # the response's `CachePeriodInMinutes`. Also prunes expired entries,
    # since rotated credentials leave old keys behind.
    def put(key : String, address : String, cache_period : Time::Span) : CacheEntry
      entry = CacheEntry.new(address, Time.utc + cache_period)
      @mutex.synchronize do
        prune_expired_locked
        @entries[key] = entry
      end
      entry
    end

    # Caller holds the mutex.
    private def prune_expired_locked : Nil
      now = ::Time.utc
      @entries.reject! { |_, entry| entry.expired?(now) }
    end

    # Drops and returns the entry for `key`; the middleware calls this
    # on `InvalidEndpointException`.
    def evict(key : String) : CacheEntry?
      @mutex.synchronize { @entries.delete(key) }
    end

    # Number of stored entries, expired ones included.
    def size : Int32
      @mutex.synchronize { @entries.size }
    end

    # Drops every entry.
    def clear : Nil
      @mutex.synchronize { @entries.clear }
    end

    # Joins the credential identity (access-key id) and an optional
    # operation cache key, for `@clientEndpointDiscoveryId` input fields.
    # No AWS service models that trait, so the middleware passes only
    # `identity`.
    def self.compose_key(identity : String?, operation_cache_key : String? = nil) : String
      # As Java's SDK: identity (empty when anonymous), then `:cacheKey`.
      base = identity || ""
      operation_cache_key.try { |k| "#{base}:#{k}" } || base
    end
  end
end
