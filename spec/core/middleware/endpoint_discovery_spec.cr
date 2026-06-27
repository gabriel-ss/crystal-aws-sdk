require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/endpoint_discovery"

# Endpoint-discovery middleware against a fake fetcher and terminal: cache and
# TTL, required vs preferred mode, and `InvalidEndpointException` eviction with
# a one-shot retry.

private def fake_context(operation : String, traits : AWS::Middleware::OperationTraits, config : AWS::Config) : AWS::Middleware::Context
  MiddlewareSpecHelpers.context(method: "POST", body: "", endpoint: "https://service.us-east-1.amazonaws.com", operation: operation, config: config, traits: traits)
end

private def fake_config(access_key : String = "AKIA_TEST", discovery_enabled : Bool? = nil) : AWS::Config
  AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static(access_key, "secret-#{access_key}"),
    endpoint_discovery_enabled: discovery_enabled,
  )
end

private class FakeFetcher
  property call_count = 0
  property endpoints : Array(AWS::EndpointDiscovery::DiscoveredEndpoint)
  property raise_with : ::Exception? = nil

  def initialize(@endpoints : Array(AWS::EndpointDiscovery::DiscoveredEndpoint) = [] of AWS::EndpointDiscovery::DiscoveredEndpoint)
  end

  def to_proc : AWS::EndpointDiscoveryMiddleware::Fetcher
    -> {
      @call_count += 1
      if ex = @raise_with
        raise ex
      end
      @endpoints
    }
  end
end

# Records the endpoint host used and can answer once with an awsJson-style 4xx
# whose `__type` is `error_code`.
private class FakeTerminal
  property invocations : Array(String) = [] of String
  property error_code : String? = nil
  property error_status : Int32 = 400

  def to_proc : AWS::Middleware::Context -> ::HTTP::Client::Response
    ->(ctx : AWS::Middleware::Context) {
      @invocations << ctx.endpoint.host.to_s
      if code = @error_code
        # Fires once, so the refresh dispatch succeeds.
        @error_code = nil
        return ::HTTP::Client::Response.new(
          @error_status,
          body: %({"__type":"#{code}","message":"synthetic"}),
          headers: ::HTTP::Headers{"Content-Type" => "application/x-amz-json-1.0"},
        )
      end
      ::HTTP::Client::Response.new(200, body: "")
    }
  end
end

describe AWS::EndpointDiscoveryMiddleware do
  describe "discovery skip conditions" do
    it "skips when the operation models no discovery trait" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      ctx = fake_context("GetItem", AWS::Middleware::OperationTraits.new, fake_config)

      middleware.call(ctx, terminal.to_proc)

      fetcher.call_count.should eq(0)
      cache.size.should eq(0)
      terminal.invocations.should eq(["service.us-east-1.amazonaws.com"])
    end

    it "skips on a `required: false` op when Config#endpoint_discovery_enabled is false" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_modeled: true)
      ctx = fake_context("GetItem", traits, fake_config(discovery_enabled: false))

      middleware.call(ctx, terminal.to_proc)

      fetcher.call_count.should eq(0)
      terminal.invocations.should eq(["service.us-east-1.amazonaws.com"])
    end

    # An explicit opt-out wins even for `required: true` ops: the standard
    # regional endpoint is used, as in Go and JS.
    it "bypasses discovery on a `required: true` op when explicitly disabled" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([AWS::EndpointDiscovery::DiscoveredEndpoint.new("ts-host.amazonaws.com", 5.minutes)])
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true)
      ctx = fake_context("WriteRecords", traits, fake_config(discovery_enabled: false))

      middleware.call(ctx, terminal.to_proc)

      fetcher.call_count.should eq(0)
      terminal.invocations.should eq(["service.us-east-1.amazonaws.com"])
    end

    it "skips a `required: false` op when Config#endpoint_discovery_enabled is unset" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([AWS::EndpointDiscovery::DiscoveredEndpoint.new("aws.ddb.us-east-1.amazonaws.com", 5.minutes)])
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_modeled: true)

      middleware.call(fake_context("GetItem", traits, fake_config), terminal.to_proc)

      fetcher.call_count.should eq(0)
      terminal.invocations.should eq(["service.us-east-1.amazonaws.com"])
    end

    it "raises when the user EXPLICITLY enabled discovery + custom override" do
      # Discovery explicitly enabled together with a custom endpoint is
      # contradictory; rejected up front, as in Go.
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = AWS::Middleware::Context.new(
        request: ::HTTP::Request.new("POST", "/", body: ""),
        endpoint: ::URI.parse("http://localhost:4566"),
        service: "test-service",
        region: "us-east-1",
        operation: "WriteRecords",
        config: AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AKIA_TEST", "secret"),
          endpoint_discovery_enabled: true,
        ),
        traits: traits,
        endpoint_is_override: true,
      )

      expect_raises(AWS::EndpointDiscoveryMiddleware::CustomEndpointWithRequiredDiscoveryError, /WriteRecords/) do
        middleware.call(ctx, FakeTerminal.new.to_proc)
      end
    end

    # Timestream ops are `@clientDiscoveredEndpoint(required: true)`. With a
    # custom endpoint (e.g. LocalStack) and discovery not explicitly enabled,
    # discovery is skipped and the custom host is used, as in Go.
    it "honors custom endpoint on a required op when discovery isn't explicitly enabled (matches Go)" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = AWS::Middleware::Context.new(
        request: ::HTTP::Request.new("POST", "/", body: ""),
        endpoint: ::URI.parse("http://localhost:4566"),
        service: "test-service",
        region: "us-east-1",
        operation: "WriteRecords",
        config: AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AKIA_TEST", "secret"),
        ),
        traits: traits,
        endpoint_is_override: true,
      )

      middleware.call(ctx, terminal.to_proc)
      terminal.invocations.should eq(["localhost"])
      ctx.endpoint.host.should eq("localhost")
      fetcher.call_count.should eq(0)
    end

    it "skips on the configured discovery operation itself (anti-recursion)" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("DescribeEndpoints", traits, fake_config)

      middleware.call(ctx, terminal.to_proc)

      # Fetching here would recurse: the fetcher itself calls DescribeEndpoints.
      fetcher.call_count.should eq(0)
    end
  end

  describe "required-mode fetch + cache" do
    it "calls the fetcher on first invocation and rewrites the request host" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("discovered.ddb.us-east-1.amazonaws.com", 10.minutes),
      ])
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("WriteRecords", traits, fake_config)

      middleware.call(ctx, terminal.to_proc)

      fetcher.call_count.should eq(1)
      terminal.invocations.should eq(["discovered.ddb.us-east-1.amazonaws.com"])
      cache.size.should eq(1)
    end

    it "second call within TTL uses the cache and does NOT re-fetch" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("first.ddb.us-east-1.amazonaws.com", 10.minutes),
      ])
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      config = fake_config

      middleware.call(fake_context("WriteRecords", traits, config), terminal.to_proc)
      middleware.call(fake_context("WriteRecords", traits, config), terminal.to_proc)

      fetcher.call_count.should eq(1)
      terminal.invocations.should eq(["first.ddb.us-east-1.amazonaws.com", "first.ddb.us-east-1.amazonaws.com"])
    end

    it "fetches again once the cached entry has expired" do
      cache = AWS::EndpointDiscovery::Cache.new
      cache.put(AWS::EndpointDiscovery::Cache.compose_key("AKIA_TEST"), "old.ddb.us-east-1.amazonaws.com", -1.minutes)
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("fresh.ddb.us-east-1.amazonaws.com", 10.minutes),
      ])
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)

      middleware.call(fake_context("WriteRecords", traits, fake_config), terminal.to_proc)

      fetcher.call_count.should eq(1)
      terminal.invocations.should eq(["fresh.ddb.us-east-1.amazonaws.com"])
    end

    it "raises DiscoveryFailedError when fetch returns an empty list in required mode" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([] of AWS::EndpointDiscovery::DiscoveredEndpoint)
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("WriteRecords", traits, fake_config)
      terminal = FakeTerminal.new

      expect_raises(AWS::EndpointDiscoveryMiddleware::DiscoveryFailedError, /WriteRecords/) do
        middleware.call(ctx, terminal.to_proc)
      end
    end

    it "raises DiscoveryFailedError wrapping the underlying cause when the fetcher itself raises" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new
      fetcher.raise_with = ::AWS::Error.new("DescribeEndpoints died")
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("WriteRecords", traits, fake_config)
      terminal = FakeTerminal.new

      ex = expect_raises(AWS::EndpointDiscoveryMiddleware::DiscoveryFailedError) do
        middleware.call(ctx, terminal.to_proc)
      end
      ex.cause.should_not be_nil
      ex.cause.not_nil!.message.should eq("DescribeEndpoints died")
    end
  end

  describe "preferred-mode fetch + cache" do
    it "engages when Config#endpoint_discovery_enabled? is true" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("preferred.ddb.us-east-1.amazonaws.com", 5.minutes),
      ])
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      # DynamoDB-style: modeled, `required: false`.
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_modeled: true)
      config = fake_config(discovery_enabled: true)
      ctx = fake_context("GetItem", traits, config)

      middleware.call(ctx, terminal.to_proc)

      fetcher.call_count.should eq(1)
      terminal.invocations.should eq(["preferred.ddb.us-east-1.amazonaws.com"])
    end

    it "falls back to the default endpoint when the fetcher raises (no error escalation)" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new
      fetcher.raise_with = ::AWS::Error.new("DescribeEndpoints died")
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_modeled: true)
      config = fake_config(discovery_enabled: true)
      ctx = fake_context("GetItem", traits, config)

      middleware.call(ctx, terminal.to_proc)

      terminal.invocations.should eq(["service.us-east-1.amazonaws.com"])
    end
  end

  describe "InvalidEndpointException eviction" do
    it "evicts the cached entry and retries once with fresh discovery" do
      # Generated clients raise typed errors only after `exec` returns, so the
      # middleware detects IEE from the response (`__type`), not an exception.
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("stale.ddb.us-east-1.amazonaws.com", 10.minutes),
      ])
      terminal = FakeTerminal.new
      terminal.error_code = "InvalidEndpointException"
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("WriteRecords", traits, fake_config)

      # Seed the cache directly, so the fetcher runs only for the refresh.
      cache.put(
        AWS::EndpointDiscovery::Cache.compose_key("AKIA_TEST"),
        "stale.ddb.us-east-1.amazonaws.com",
        10.minutes,
      )

      response = middleware.call(ctx, terminal.to_proc)

      # Attempt 1 hits the seeded host and gets IEE; eviction triggers one fetch
      # and attempt 2 succeeds.
      terminal.invocations.size.should eq(2)
      fetcher.call_count.should eq(1)
      response.status_code.should eq(200)
    end

    it "detects InvalidEndpointException via X-Amzn-Errortype header (header takes precedence over body)" do
      cache = AWS::EndpointDiscovery::Cache.new
      cache.put(
        AWS::EndpointDiscovery::Cache.compose_key("AKIA_TEST"),
        "stale.ddb.us-east-1.amazonaws.com",
        10.minutes,
      )
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("fresh.ddb.us-east-1.amazonaws.com", 10.minutes),
      ])
      header_only_terminal = ->(ctx : AWS::Middleware::Context) {
        if ctx.endpoint.host == "stale.ddb.us-east-1.amazonaws.com"
          ::HTTP::Client::Response.new(
            400,
            body: %({"__type":"ValidationException"}),
            headers: ::HTTP::Headers{"X-Amzn-Errortype" => "InvalidEndpointException"},
          )
        else
          ::HTTP::Client::Response.new(200, body: "")
        end
      }
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("WriteRecords", traits, fake_config)

      response = middleware.call(ctx, header_only_terminal)
      response.status_code.should eq(200)
      fetcher.call_count.should eq(1)
    end

    it "lets non-IEE error responses propagate without eviction" do
      cache = AWS::EndpointDiscovery::Cache.new
      cache.put(
        AWS::EndpointDiscovery::Cache.compose_key("AKIA_TEST"),
        "still-good.ddb.us-east-1.amazonaws.com",
        10.minutes,
      )
      fetcher = FakeFetcher.new
      terminal = FakeTerminal.new
      terminal.error_code = "ThrottlingException"
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("WriteRecords", traits, fake_config)

      # Non-IEE errors are returned as is; the generated client raises them.
      response = middleware.call(ctx, terminal.to_proc)
      response.status_code.should eq(400)

      cache.size.should eq(1)
      fetcher.call_count.should eq(0)
    end

    it "rewinds the request body between the IEE-drain and the re-dispatch" do
      # The first dispatch drains the body; the IEE re-dispatch must start from
      # the pre-dispatch position, or it sends zero bytes under a non-zero
      # Content-Length.
      cache = AWS::EndpointDiscovery::Cache.new
      cache.put(
        AWS::EndpointDiscovery::Cache.compose_key("AKIA_TEST"),
        "stale.ddb.us-east-1.amazonaws.com",
        10.minutes,
      )
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("fresh.ddb.us-east-1.amazonaws.com", 10.minutes),
      ])
      body_positions_seen = [] of Int32
      terminal = ->(ctx : AWS::Middleware::Context) {
        body = ctx.request.body
        if body.is_a?(IO::Memory)
          body_positions_seen << body.pos.to_i32
          body.gets_to_end # drain
        end
        if ctx.endpoint.host == "stale.ddb.us-east-1.amazonaws.com"
          ::HTTP::Client::Response.new(400, body: %({"__type":"InvalidEndpointException"}))
        else
          ::HTTP::Client::Response.new(200, body: "")
        end
      }
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_modeled: true)
      ctx = fake_context("Query", traits, fake_config(discovery_enabled: true))
      body_bytes = "payload"
      ctx.request.body = IO::Memory.new(body_bytes)

      middleware.call(ctx, terminal)

      body_positions_seen.should eq([0, 0])
    end

    it "falls back to the base regional endpoint when re-discovery yields nil" do
      # Re-discovery after IEE fails: the retry goes to the base regional
      # endpoint, never back to the known-bad host (as in Go).
      cache = AWS::EndpointDiscovery::Cache.new
      cache.put(
        AWS::EndpointDiscovery::Cache.compose_key("AKIA_TEST"),
        "stale.ddb.us-east-1.amazonaws.com",
        10.minutes,
      )
      fetcher = FakeFetcher.new
      fetcher.raise_with = ::Exception.new("fetch broke")
      hosts_seen = [] of String
      terminal = ->(ctx : AWS::Middleware::Context) {
        hosts_seen << ctx.endpoint.host.to_s
        if ctx.endpoint.host == "stale.ddb.us-east-1.amazonaws.com"
          ::HTTP::Client::Response.new(
            400,
            body: %({"__type":"InvalidEndpointException"}),
          )
        else
          ::HTTP::Client::Response.new(200, body: "")
        end
      }
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_modeled: true)
      ctx = fake_context("Query", traits, fake_config(discovery_enabled: true))

      middleware.call(ctx, terminal)

      hosts_seen.first.should eq("stale.ddb.us-east-1.amazonaws.com")
      hosts_seen.last.should eq("service.us-east-1.amazonaws.com")
      ctx.endpoint.host.should eq("service.us-east-1.amazonaws.com")
    end
  end

  describe "address application" do
    it "accepts a bare hostname under the partition suffix and keeps the request's existing scheme" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("plain.ddb.us-east-1.amazonaws.com", 5.minutes),
      ])
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("WriteRecords", traits, fake_config)

      middleware.call(ctx, terminal.to_proc)

      ctx.endpoint.host.should eq("plain.ddb.us-east-1.amazonaws.com")
      ctx.endpoint.scheme.should eq("https") # inherited from the pre-discovery URI
      ctx.request.headers["Host"].should eq("plain.ddb.us-east-1.amazonaws.com")
    end

    it "extracts the host from a full URL response and ignores discovered scheme/port" do
      # Only the host is taken: a forged DescribeEndpoints response cannot
      # downgrade TLS or change the port (as in Go).
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("http://plain.ddb.us-east-1.amazonaws.com:8000", 5.minutes),
      ])
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("WriteRecords", traits, fake_config)

      middleware.call(ctx, terminal.to_proc)

      ctx.endpoint.host.should eq("plain.ddb.us-east-1.amazonaws.com")
      ctx.endpoint.scheme.should eq("https")
      ctx.endpoint.port.should be_nil
    end

    it "refuses a discovered host outside the caller's partition DNS suffix" do
      # A forged response must not redirect signed traffic to another domain.
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("evil.attacker.example", 5.minutes),
      ])
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("WriteRecords", traits, fake_config)

      expect_raises(AWS::EndpointDiscoveryMiddleware::DiscoveryFailedError, /not under the caller's partition DNS suffix/) do
        middleware.call(ctx, terminal.to_proc)
      end
      terminal.invocations.should be_empty
    end

    it "refuses a discovered host that spoofs the partition suffix as a filename suffix" do
      # `evil-amazonaws.com` passes a bare `ends_with?("amazonaws.com")`; the
      # check anchors on `.<suffix>`.
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("evil-amazonaws.com", 5.minutes),
      ])
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("WriteRecords", traits, fake_config)

      expect_raises(AWS::EndpointDiscoveryMiddleware::DiscoveryFailedError, /not under the caller's partition DNS suffix/) do
        middleware.call(ctx, terminal.to_proc)
      end
      terminal.invocations.should be_empty
    end

    it "accepts the partition suffix itself as a bare host (host == suffix, subdomain case with no leading label)" do
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("amazonaws.com", 5.minutes),
      ])
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("WriteRecords", traits, fake_config)

      middleware.call(ctx, terminal.to_proc)
      ctx.endpoint.host.should eq("amazonaws.com")
    end

    it "accepts a subdomain of the dualstack partition suffix (api.aws)" do
      # Dualstack discovery can return hosts under `api.aws`; both partition
      # suffixes are accepted.
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("foo.api.aws", 5.minutes),
      ])
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, fetcher.to_proc)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)
      ctx = fake_context("WriteRecords", traits, fake_config)

      middleware.call(ctx, terminal.to_proc)
      ctx.endpoint.host.should eq("foo.api.aws")
    end
  end

  describe "single-flight under concurrent cold-cache bursts" do
    it "issues exactly one DescribeEndpoints call regardless of how many fibers race the cold cache" do
      # The per-key slot is refcounted and lives until the last waiter leaves, so
      # a late fiber cannot create a second slot and fetch in parallel.
      cache = AWS::EndpointDiscovery::Cache.new
      fetcher = FakeFetcher.new([
        AWS::EndpointDiscovery::DiscoveredEndpoint.new("plain.ddb.us-east-1.amazonaws.com", 5.minutes),
      ])
      # Slow fetch, so the other fibers arrive while the leader holds the slot.
      slow_fetcher = -> {
        fetcher.call_count += 1
        ::sleep 50.milliseconds
        fetcher.endpoints
      }
      terminal = FakeTerminal.new
      middleware = AWS::EndpointDiscoveryMiddleware.new(cache, slow_fetcher)
      traits = AWS::Middleware::OperationTraits.new(endpoint_discovery_required: true, endpoint_discovery_modeled: true)

      done = ::Channel(Nil).new(8)
      8.times do
        ::spawn do
          ctx = fake_context("WriteRecords", traits, fake_config)
          middleware.call(ctx, terminal.to_proc)
        ensure
          done.send(nil)
        end
      end
      8.times { done.receive }
      fetcher.call_count.should eq(1)
      # Every waiter released its slot reference. A leftover entry would grow
      # `@refresh_locks` without bound under rotating credentials (the key
      # includes the access key id).
      middleware.refresh_locks_size.should eq(0)
    end
  end
end
