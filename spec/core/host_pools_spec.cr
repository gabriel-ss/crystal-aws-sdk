require "../spec_helper"
require "../support/mt_stress"

# `HTTP::Client` connects lazily, so nothing here opens a socket: these check
# which host/port each pool's clients target and how pools are keyed.

private def pools_for(endpoint : String, http : AWS::Config::HTTP = AWS::Config::HTTP.new) : AWS::Core::HostPools
  AWS::Core::HostPools.new(URI.parse(endpoint), http)
end

describe AWS::Core::HostPools do
  it "routes a nil host to the default endpoint, preserving its port" do
    pools = pools_for("http://localhost:4566")
    pools.checkout(nil) do |client|
      client.host.should eq("localhost")
      client.port.should eq(4566)
    end
    pools.host_count.should eq(1)
  end

  it "shares one pool between nil and the default host spelled explicitly, case-insensitively" do
    pools = pools_for("https://s3.us-east-1.amazonaws.com")
    first = pools.checkout(nil) { |client| client }
    again = pools.checkout("S3.US-EAST-1.AMAZONAWS.COM") { |client| client }
    again.should be(first)
    pools.host_count.should eq(1)
  end

  it "connects to a rewritten host instead of the default endpoint" do
    pools = pools_for("https://s3.us-east-1.amazonaws.com")
    pools.checkout("my-bucket.s3-accelerate.amazonaws.com") do |client|
      client.host.should eq("my-bucket.s3-accelerate.amazonaws.com")
      client.port.should eq(443) # scheme default, not the endpoint's
    end
    pools.checkout(nil) { |client| client.host.should eq("s3.us-east-1.amazonaws.com") }
    pools.host_count.should eq(2)
  end

  it "keeps distinct pools per host with independent connections" do
    pools = pools_for("https://s3.us-east-1.amazonaws.com")
    a = pools.checkout("a.example.com") { |client| client }
    b = pools.checkout("b.example.com") { |client| client }
    a.should_not be(b)
    pools.pool_for("a.example.com").size.should eq(1)
    pools.pool_for("b.example.com").size.should eq(1)
  end

  it "honors an explicit port in the Host value" do
    pools = pools_for("https://s3.us-east-1.amazonaws.com")
    pools.checkout("minio.internal:9000") do |client|
      client.host.should eq("minio.internal")
      client.port.should eq(9000)
    end
  end

  it "closes every pool on close and refuses later lookups" do
    pools = pools_for("https://s3.us-east-1.amazonaws.com")
    opened = {nil, "other.example.com"}.map do |host|
      pools.checkout(host) { }
      pools.pool_for(host)
    end
    pools.close
    pools.closed?.should be_true
    opened.each do |pool|
      pool.size.should eq(0)
      expect_raises(AWS::PoolClosedError) { pool.checkout { } }
    end
    # Also for a host first seen after close.
    {nil, "other.example.com", "brand-new.example.com"}.each do |host|
      expect_raises(AWS::ClientClosedError) { pools.pool_for(host) }
    end
  end

  it "close is idempotent" do
    pools = pools_for("https://s3.us-east-1.amazonaws.com")
    pools.checkout(nil) { }
    pools.close
    pools.close # must not raise
    pools.closed?.should be_true
  end

  it "doesn't fragment the default endpoint into two pools when a non-default port is in use" do
    # The default key is the canonical `host:port`, so `pool_for(nil)` (no
    # Host header yet) and `pool_for("localhost:4566")` share a pool.
    pools = pools_for("http://localhost:4566")
    pool_via_default = pools.pool_for(nil)
    pool_via_host = pools.pool_for("localhost:4566")
    pool_via_default.should be(pool_via_host)
  end

  it "fast-paths the default-endpoint URI verbatim even on a non-default port" do
    # `uri_for` returns the endpoint URI itself for the default key, even on
    # a non-default port.
    endpoint = URI.parse("http://localhost:4566/some-prefix")
    pools = AWS::Core::HostPools.new(endpoint, AWS::Config::HTTP.new)

    routed = pools.uri_for("localhost:4566")
    routed.should be(endpoint)

    # Another host or port gets a new URI.
    pools.uri_for("other.example.com:4566").should_not be(endpoint)
    pools.uri_for("localhost:5566").should_not be(endpoint)
  end

  it "sweeps another pool's expired idle connections on checkout" do
    pools = pools_for("https://s3.us-east-1.amazonaws.com", AWS::Config::HTTP.new(idle_timeout: 15.milliseconds))
    pools.checkout("quiet.example.com") { }
    pools.pool_for("quiet.example.com").size.should eq(1)
    sleep 25.milliseconds
    # A pool reaps lazily on its own checkouts; traffic to another host
    # sweeps the quiet pool's stale socket.
    pools.checkout("busy.example.com") { }
    pools.pool_for("quiet.example.com").size.should eq(0)
  end

  # `example.com` and `example.com:443` are the same authority (RFC 3986
  # §3.2.3) and share a pool.
  it "pools https hosts with explicit :443 the same as without" do
    pools = pools_for("https://s3.us-east-1.amazonaws.com")
    first = pools.checkout("api.example.com") { |c| c }
    same = pools.checkout("api.example.com:443") { |c| c }
    same.should be(first)
    pools.host_count.should eq(1)
  end

  it "pools http hosts with explicit :80 the same as without" do
    pools = pools_for("http://localhost:4566")
    first = pools.checkout("api.example.com") { |c| c }
    same = pools.checkout("api.example.com:80") { |c| c }
    same.should be(first)
  end

  it "keeps non-default ports as distinct keys" do
    pools = pools_for("https://api.example.com")
    a = pools.checkout("api.example.com:4566") { |c| c }
    b = pools.checkout("api.example.com:8080") { |c| c }
    a.should_not be(b)
  end

  describe "tls context resolution" do
    it "accepts tls: false with an http endpoint (no scheme mismatch)" do
      http = AWS::Config::HTTP.new(tls: false)
      pools_for("http://localhost:4566", http).should_not be_nil
    end

    it "rejects tls: false with an https endpoint (typed AWS::Error)" do
      http = AWS::Config::HTTP.new(tls: false)
      expect_raises(AWS::Error, /tls: false but the default endpoint scheme is `https`/) do
        pools_for("https://api.example.com", http)
      end
    end

    it "rejects tls: true with an http endpoint (typed AWS::Error)" do
      # Otherwise stdlib raises "TLS context given for HTTP URI" on first exec.
      http = AWS::Config::HTTP.new(tls: true)
      expect_raises(AWS::Error, /tls: true but the default endpoint scheme is `http`/) do
        pools_for("http://localhost:4566", http)
      end
    end

    it "accepts tls: true with an https endpoint" do
      # Upgrades to one shared default context (private, so only successful
      # construction is checked).
      http = AWS::Config::HTTP.new(tls: true)
      pools_for("https://api.example.com", http).should_not be_nil
    end

    it "rejects a user OpenSSL context with an http endpoint (typed AWS::Error)" do
      ctx = OpenSSL::SSL::Context::Client.new
      http = AWS::Config::HTTP.new(tls: ctx)
      expect_raises(AWS::Error, /TLS context on a non-https endpoint/) do
        pools_for("http://localhost:4566", http)
      end
    end
  end

  describe "dormant-pool eviction" do
    it "drops pool objects that were touched but never checked out past the TTL" do
      # Hosts accumulate with vhost buckets and access-point ARNs. A pool
      # with no sockets and no waiters, unused past `dormant_pool_ttl`, is
      # evicted. `pool_for` creates an empty pool, eligible at once.
      pools = AWS::Core::HostPools.new(
        URI.parse("https://api.example.com"),
        AWS::Config::HTTP.new,
        dormant_pool_ttl: 1.millisecond,
      )
      1000.times { |i| pools.pool_for("h#{i}.api.example.com") }
      pools.host_count.should eq(1000)
      sleep 5.milliseconds
      pools.sweep_expired_idle
      pools.host_count.should eq(0)
    end

    it "does NOT evict a pool with live checkouts even past TTL" do
      # Evicting a pool with a live checkout would orphan its client.
      pools = AWS::Core::HostPools.new(
        URI.parse("https://api.example.com"),
        AWS::Config::HTTP.new,
        dormant_pool_ttl: 1.millisecond,
      )
      pool = pools.pool_for("live.api.example.com")
      pool.checkout do
        sleep 5.milliseconds
        pools.sweep_expired_idle
        pools.pool_for("live.api.example.com").should be(pool)
      end
    end
  end

  describe "concurrent access" do
    it "gives every concurrent first lookup of a host the same pool" do
      # Each set races only once, on its first lookup. Plain http skips the
      # TLS context.
      sets = Array.new(200) { AWS::Core::HostPools.new(URI.parse("http://localhost:4566"), AWS::Config::HTTP.new) }
      seen = Array.new(8) { [] of UInt64 }
      AWS::Spec.mt_stress(fibers: 8, iterations: 1) do |i|
        sets.each { |pools| seen[i] << pools.pool_for("a.example.com").object_id }
      end
      seen.uniq.size.should eq(1)
      seen[0].size.should eq(200)
    end
  end
end
