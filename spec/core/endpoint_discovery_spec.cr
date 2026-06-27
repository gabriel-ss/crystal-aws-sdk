require "../spec_helper"
require "../support/mt_stress"
require "../../src/aws-sdk/core/endpoint_discovery"

# Storage contract of the endpoint-discovery cache; the middleware specs
# cover the `DescribeEndpoints` wire interaction.

describe AWS::EndpointDiscovery::Cache do
  it "returns nil for an unseen key" do
    cache = AWS::EndpointDiscovery::Cache.new
    cache.get?("never-set").should be_nil
  end

  it "preserves expiry as `Time.utc + cache_period` (absolute, not relative)" do
    cache = AWS::EndpointDiscovery::Cache.new
    before = Time.utc
    cache.put("k", "addr", 10.minutes)
    after = Time.utc

    entry = cache.get?("k").not_nil!
    entry.expires_at.should be >= (before + 10.minutes)
    entry.expires_at.should be <= (after + 10.minutes)
  end

  it "CacheEntry#expired? returns false when now < expires_at" do
    entry = AWS::EndpointDiscovery::CacheEntry.new("addr", Time.utc + 1.hour)
    entry.expired?.should be_false
  end

  it "CacheEntry#expired? returns true when now >= expires_at" do
    entry = AWS::EndpointDiscovery::CacheEntry.new("addr", Time.utc - 1.second)
    entry.expired?.should be_true
  end

  it "`put` replaces an existing entry for the same key" do
    cache = AWS::EndpointDiscovery::Cache.new
    cache.put("k", "old-addr", 5.minutes)
    cache.put("k", "new-addr", 5.minutes)
    cache.get?("k").not_nil!.address.should eq("new-addr")
    cache.size.should eq(1)
  end

  it "`put` drops entries that have expired" do
    cache = AWS::EndpointDiscovery::Cache.new
    cache.put("old", "old-addr", -1.second)
    cache.put("new", "new-addr", 5.minutes)
    cache.get?("old").should be_nil
    cache.size.should eq(1)
  end

  it "different keys do not collide" do
    cache = AWS::EndpointDiscovery::Cache.new
    cache.put("k1", "addr1", 5.minutes)
    cache.put("k2", "addr2", 5.minutes)
    cache.get?("k1").not_nil!.address.should eq("addr1")
    cache.get?("k2").not_nil!.address.should eq("addr2")
    cache.size.should eq(2)
  end

  it "`evict` removes the entry and returns it" do
    cache = AWS::EndpointDiscovery::Cache.new
    cache.put("k", "addr", 5.minutes)
    evicted = cache.evict("k").not_nil!
    evicted.address.should eq("addr")
    cache.get?("k").should be_nil
    cache.size.should eq(0)
  end

  it "`clear` drops every entry" do
    cache = AWS::EndpointDiscovery::Cache.new
    cache.put("a", "1", 5.minutes)
    cache.put("b", "2", 5.minutes)
    cache.clear
    cache.size.should eq(0)
    cache.get?("a").should be_nil
  end

  describe ".compose_key" do
    it "uses the bare identity when no operation_cache_key is supplied" do
      AWS::EndpointDiscovery::Cache.compose_key("AKIAEXAMPLE").should eq("AKIAEXAMPLE")
    end

    it "joins identity and operation cache key with a `:` separator" do
      AWS::EndpointDiscovery::Cache.compose_key("AKIAEXAMPLE", "GetItem").should eq("AKIAEXAMPLE:GetItem")
    end

    it "anonymous credentials collapse to `\"\"` (Java parity)" do
      # As Java's `EndpointDiscoveryRefreshCache.getKey`: a nil identity
      # keys as the empty string.
      AWS::EndpointDiscovery::Cache.compose_key(nil).should eq("")
      AWS::EndpointDiscovery::Cache.compose_key(nil, "GetItem").should eq(":GetItem")
    end
  end

  describe "concurrent access" do
    it "get/put/get concurrent access observes a consistent view per key" do
      cache = AWS::EndpointDiscovery::Cache.new
      # Distinct keys per fiber: every read must see its own write.
      hits = ::Atomic(Int32).new(0)
      AWS::Spec.mt_stress(fibers: 8, iterations: 100) do |i|
        key = "svc-#{i}"
        addr = "endpoint-#{i}-#{Fiber.current.object_id}"
        cache.put(key, addr, 5.minutes)
        if (entry = cache.get?(key)) && entry.address.starts_with?("endpoint-#{i}-")
          hits.add(1)
        end
      end
      hits.get.should eq(8 * 100)
    end
  end
end
