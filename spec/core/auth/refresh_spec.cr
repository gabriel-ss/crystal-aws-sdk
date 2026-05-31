require "../../spec_helper"
require "../../../src/aws-sdk/core/auth"

# A provider whose `refresh` raises on demand, for the soft-failure paths.
private class FlakyRefreshProvider
  include AWS::Auth::CredentialProviderWithRefresh

  getter refresh_count : Int32 = 0
  property? fail_next : Bool = false

  def initialize(initial_expiration : Time)
    # Pre-seeded so the soft-fail branch has something to serve.
    @credentials = AWS::Auth::Credentials.new(
      access_key_id: "AKIA_initial",
      secret_access_key: "secret",
      session_token: "tok-0",
      expiration: initial_expiration,
    )
  end

  def force_jitter(span : Time::Span)
    @refresh_jitter = span
  end

  def refresh
    @refresh_count += 1
    raise IO::Error.new("refresh blip") if @fail_next
    @credentials = AWS::Auth::Credentials.new(
      access_key_id: "AKIA_#{@refresh_count}",
      secret_access_key: "secret-#{@refresh_count}",
      session_token: "tok-#{@refresh_count}",
      expiration: Time.utc + 1.hour,
    )
  end
end

# Network-free provider for the mixin's `should_refresh?` / `credentials`
# logic; `refresh` counts calls.
private class FakeRefreshingProvider
  include AWS::Auth::CredentialProviderWithRefresh

  getter refresh_count : Int32 = 0

  def initialize(@next_expiration : Time? = nil, @next_token : String = "tok-0")
  end

  def force_jitter(span : Time::Span)
    @refresh_jitter = span
  end

  def refresh
    @refresh_count += 1
    @credentials = AWS::Auth::Credentials.new(
      access_key_id: "AKIA_#{@refresh_count}",
      secret_access_key: "secret-#{@refresh_count}",
      session_token: "#{@next_token}-#{@refresh_count}",
      expiration: @next_expiration,
    )
  end

  def stage_next(expiration : Time?, token : String = @next_token)
    @next_expiration = expiration
    @next_token = token
  end
end

# Opts into static stability, as the metadata-endpoint providers do.
private class StaticStabilityProvider < FlakyRefreshProvider
  STABILITY_WINDOW = 15.minutes

  def static_stability_window : Time::Span?
    STABILITY_WINDOW
  end
end

# A caller whose operation timed out.
private class CancelledCaller
  include ::AWS::CancellableContext

  def cancelled? : Bool
    true
  end

  def attempt_cancelled? : Bool
    false
  end

  def cancel_handles_snapshot : Array(::AWS::CancellationHandle)
    [] of ::AWS::CancellationHandle
  end
end

# `refresh` yields the fiber so concurrent `.credentials` calls interleave
# mid-refresh.
private class YieldingFakeProvider < FakeRefreshingProvider
  def refresh
    Fiber.yield
    super
  end
end

# Opts into the background-refresh tier.
private class AsyncRefreshProvider < FlakyRefreshProvider
  def async_refresh? : Bool
    true
  end
end

# Violates the contract: `refresh` returns without assigning credentials.
private class ContractViolatingProvider
  include AWS::Auth::CredentialProviderWithRefresh

  @credentials : AWS::Auth::Credentials?
  getter refresh_count : Int32 = 0

  def force_jitter(span : Time::Span)
    @refresh_jitter = span
  end

  def refresh
    @refresh_count += 1
  end
end

# Drives the background fiber without sleeping: the stub refreshes are pure
# CPU, so yielding lets the spawned fiber finish.
private def drain_background_refresh(provider, expect_at_least : Int32, attempts : Int32 = 50) : Nil
  attempts.times do
    break if provider.refresh_count >= expect_at_least
    Fiber.yield
  end
end

describe AWS::Auth::CredentialProviderWithRefresh do
  describe "#should_refresh?" do
    it "returns true when no credentials have been fetched yet" do
      provider = FakeRefreshingProvider.new
      provider.force_jitter(0.seconds)
      provider.should_refresh?.should be_true
    end

    it "returns false when credentials have no expiration (static-ish)" do
      provider = FakeRefreshingProvider.new(next_expiration: nil)
      provider.force_jitter(0.seconds)
      provider.refresh
      provider.should_refresh?.should be_false
    end

    it "returns false when credentials are fresh (well beyond the 5min window)" do
      provider = FakeRefreshingProvider.new(next_expiration: Time.utc + 1.hour)
      provider.force_jitter(0.seconds)
      provider.refresh
      provider.should_refresh?.should be_false
    end

    it "returns true when credentials expire inside the 5min refresh window" do
      provider = FakeRefreshingProvider.new(next_expiration: Time.utc + 1.minute)
      provider.force_jitter(0.seconds)
      provider.refresh
      provider.should_refresh?.should be_true
    end

    it "honors the jitter by widening the refresh window per-instance" do
      # 5min10s out is inside the window with a 30s jitter and outside it with none.
      tight = FakeRefreshingProvider.new(next_expiration: Time.utc + (5.minutes + 10.seconds))
      tight.force_jitter(0.seconds)
      tight.refresh
      tight.should_refresh?.should be_false

      jittered = FakeRefreshingProvider.new(next_expiration: Time.utc + (5.minutes + 10.seconds))
      jittered.force_jitter(30.seconds)
      jittered.refresh
      jittered.should_refresh?.should be_true
    end
  end

  describe "background refresh tier" do
    it "serves cached credentials without blocking inside the async window" do
      # 7 minutes out: past the 5-minute blocking window, inside the 10-minute
      # background one, so the caller gets the current credentials without waiting.
      provider = AsyncRefreshProvider.new(Time.utc + 7.minutes)
      provider.force_jitter(0.seconds)

      provider.should_refresh?.should be_false
      provider.should_refresh_async?.should be_true
      provider.credentials.access_key_id.should eq("AKIA_initial")

      drain_background_refresh(provider, 1)
      provider.refresh_count.should eq(1)
      provider.credentials.access_key_id.should eq("AKIA_1")
    end

    it "does not spawn a background refresh for providers that don't opt in" do
      # IMDS / ECS / credential_process are fast enough that a fiber isn't worth it.
      provider = FlakyRefreshProvider.new(Time.utc + 7.minutes)
      provider.force_jitter(0.seconds)

      provider.credentials.access_key_id.should eq("AKIA_initial")
      drain_background_refresh(provider, 1)
      provider.refresh_count.should eq(0)
    end

    it "coalesces concurrent callers onto a single background refresh" do
      # A failed refresh leaves the credentials stale, so every extra fiber
      # would call `refresh` again.
      provider = AsyncRefreshProvider.new(Time.utc + 7.minutes)
      provider.force_jitter(0.seconds)
      provider.fail_next = true

      10.times { provider.credentials.access_key_id.should eq("AKIA_initial") }

      20.times { Fiber.yield }
      provider.refresh_count.should eq(1)
    end

    it "starts another background refresh once the previous one is done" do
      provider = AsyncRefreshProvider.new(Time.utc + 7.minutes)
      # Puts the refreshed credentials, good for an hour, back in the window.
      provider.force_jitter(52.minutes)
      provider.refresh
      provider.should_refresh?.should be_false

      [2, 3].each do |count|
        provider.credentials
        drain_background_refresh(provider, count)
        # Lets the fiber finish.
        Fiber.yield
        provider.refresh_count.should eq(count)
      end
    end

    it "keeps a failed background refresh away from the caller and records the cooldown" do
      # The cached credentials are still valid, so the failure must not reach the
      # caller, but it is recorded so a broken endpoint doesn't get a fiber per call.
      provider = AsyncRefreshProvider.new(Time.utc + 7.minutes)
      provider.force_jitter(0.seconds)
      provider.fail_next = true

      provider.credentials.access_key_id.should eq("AKIA_initial")
      drain_background_refresh(provider, 1)
      provider.refresh_count.should eq(1)

      # Inside the cooldown: no raise, no new attempt.
      5.times { provider.credentials.access_key_id.should eq("AKIA_initial") }
      drain_background_refresh(provider, 2)
      provider.refresh_count.should eq(1)
    end

    it "invalidate! forces the next call to refresh even mid-async-window" do
      provider = AsyncRefreshProvider.new(Time.utc + 7.minutes)
      provider.force_jitter(0.seconds)

      provider.credentials.access_key_id.should eq("AKIA_initial")
      provider.invalidate!
      # With the cache dropped, the blocking tier runs regardless of expiry.
      provider.credentials.access_key_id.should eq("AKIA_1")
      provider.refresh_count.should eq(1)
    end

    it "still blocks and refreshes once the credentials reach the sync window" do
      # Within 5 minutes of expiry the caller waits for the refresh.
      provider = AsyncRefreshProvider.new(Time.utc + 1.minute)
      provider.force_jitter(0.seconds)

      provider.should_refresh?.should be_true
      provider.credentials.access_key_id.should eq("AKIA_1")
      provider.refresh_count.should eq(1)
    end
  end

  describe "#credentials" do
    it "re-refreshes when the cached credentials enter the refresh window" do
      provider = FakeRefreshingProvider.new(next_expiration: Time.utc + 1.hour)
      provider.force_jitter(0.seconds)
      provider.credentials
      provider.refresh_count.should eq(1)

      # Refresh with a 1-minute expiration so the next `credentials` call is
      # inside the refresh window.
      provider.stage_next(expiration: Time.utc + 1.minute)
      provider.refresh
      provider.credentials
      provider.refresh_count.should eq(3)
    end
  end

  describe "refresh jitter distribution" do
    # The per-instance offset (up to `REFRESH_JITTER`) keeps fleets from
    # refreshing at the same instant. Clumped jitter would still stampede, so
    # this checks the distribution, not just the range.
    it "spreads jitter values reasonably uniformly across the allowed range" do
      sample_size = 2000
      bin_count = 10
      max_seconds = AWS::Auth::CredentialProviderWithRefresh::REFRESH_JITTER.total_seconds.to_i
      # Whole seconds from 1 to the maximum, so each bin covers three values.
      bin_width = (max_seconds + 1) / bin_count.to_f
      bins = Array.new(bin_count, 0)

      sample_size.times do
        jitter_seconds = FakeRefreshingProvider.new.@refresh_jitter.total_seconds
        bin_index = (jitter_seconds / bin_width).to_i.clamp(0, bin_count - 1)
        bins[bin_index] += 1
      end

      # 200 expected per bin; 100..300 never flakes but catches a constant or
      # biased RNG.
      expected = sample_size // bin_count
      bins.each_with_index do |count, i|
        count.should be >= expected // 2,
          "bin #{i} ([#{(i * bin_width).round(1)}s, #{((i + 1) * bin_width).round(1)}s)) had #{count}, expected ~#{expected}"
        count.should be <= expected + expected // 2,
          "bin #{i} ([#{(i * bin_width).round(1)}s, #{((i + 1) * bin_width).round(1)}s)) had #{count}, expected ~#{expected}"
      end
    end
  end

  describe "concurrent refresh" do
    it "fires exactly one refresh under fiber contention" do
      provider = YieldingFakeProvider.new(next_expiration: Time.utc + 1.hour)
      provider.force_jitter(0.seconds)

      fiber_count = 10
      done = Channel(Nil).new(fiber_count)
      fiber_count.times do
        spawn do
          provider.credentials
          done.send(nil)
        end
      end
      fiber_count.times { done.receive }

      # The mutex + double-check lets exactly one fiber refresh.
      provider.refresh_count.should eq(1)
    end
  end

  describe "soft refresh failure within the expiration window" do
    it "serves cached credentials when refresh raises but the cache is still valid" do
      # 3 minutes from expiry: inside the refresh window. A transient failure
      # serves the cache instead of raising.
      provider = FlakyRefreshProvider.new(Time.utc + 3.minutes)
      provider.force_jitter(Time::Span.zero)
      provider.fail_next = true

      result = provider.credentials
      result.access_key_id.should eq("AKIA_initial")
      result.session_token.should eq("tok-0")
      provider.refresh_count.should eq(1) # refresh was attempted
    end

    it "re-raises when refresh fails AND the cached credentials are past their hard expiration" do
      provider = FlakyRefreshProvider.new(Time.utc - 1.second)
      provider.force_jitter(Time::Span.zero)
      provider.fail_next = true

      expect_raises(IO::Error, /refresh blip/) do
        provider.credentials
      end
    end

    it "serves cached credentials silently within the cooldown window after a soft-fail" do
      # The failure is cached, so calls within `REFRESH_FAILURE_COOLDOWN` serve the
      # cache without re-invoking an interactive helper (Touch ID, MFA, SSO).
      provider = FlakyRefreshProvider.new(Time.utc + 3.minutes)
      provider.force_jitter(Time::Span.zero)
      provider.fail_next = true
      provider.credentials.access_key_id.should eq("AKIA_initial")

      # The cooldown is still active even though the next refresh would succeed.
      provider.fail_next = false
      provider.credentials.access_key_id.should eq("AKIA_initial")
      provider.refresh_count.should eq(1)
    end

    # With expired credentials the failure is cached for the cooldown, so
    # interactive helpers aren't re-invoked on every signing call. boto3 caches
    # for ~30s too.
    it "short-caches the failure for the cooldown window when cached credentials are expired" do
      provider = FlakyRefreshProvider.new(Time.utc - 5.minutes)
      provider.force_jitter(Time::Span.zero)
      provider.fail_next = true

      expect_raises(IO::Error, "refresh blip") { provider.credentials }
      provider.refresh_count.should eq(1)

      expect_raises(IO::Error, "refresh blip") { provider.credentials }
      provider.refresh_count.should eq(1)
      expect_raises(IO::Error, "refresh blip") { provider.credentials }
      provider.refresh_count.should eq(1)
    end

    it "neither refreshes for an already-cancelled caller nor starts the cooldown" do
      provider = FakeRefreshingProvider.new
      AWS::CancellationContext.with(CancelledCaller.new) do
        expect_raises(::AWS::RequestCancelledError) { provider.credentials }
      end
      provider.refresh_count.should eq(0)
      provider.credentials
      provider.refresh_count.should eq(1)
    end
  end

  describe "static-stability opt-in for metadata-endpoint providers" do
    # Metadata endpoints have brownouts that outlast the credential lifetime.
    # Providers that override `static_stability_window` serve recently expired
    # credentials while refresh keeps retrying.
    it "extends expired-but-recently-valid credentials one window forward when refresh raises" do
      # Expired 30s ago, inside the 15-minute window: extended and served.
      provider = StaticStabilityProvider.new(Time.utc - 30.seconds)
      provider.force_jitter(Time::Span.zero)
      provider.fail_next = true

      result = provider.credentials
      result.access_key_id.should eq("AKIA_initial")
      new_expiration = result.expiration.not_nil!
      (new_expiration - Time.utc).total_minutes.should be_close(15.0, 0.1)
    end

    it "still re-raises when credentials are past the static-stability window" do
      # The window bounds staleness so a permanently broken endpoint still surfaces.
      provider = StaticStabilityProvider.new(Time.utc - 30.minutes)
      provider.force_jitter(Time::Span.zero)
      provider.fail_next = true

      expect_raises(IO::Error, /refresh blip/) do
        provider.credentials
      end
    end
  end

  describe "the refresh contract" do
    it "raises instead of spinning when refresh returns without populating" do
      # An empty slot after a successful refresh is a contract violation, so it
      # raises once: retrying would call the same `refresh`, and looping without a
      # yield point would starve every other fiber.
      provider = ContractViolatingProvider.new
      provider.force_jitter(Time::Span.zero)

      error = expect_raises(AWS::Auth::CredentialsRefreshIncompleteError) do
        provider.credentials
      end
      error.message.to_s.should contain("ContractViolatingProvider")
      provider.refresh_count.should eq(1)
    end

    # Not covered: an `invalidate!` between `should_refresh?` and the final
    # snapshot read (absorbed by the outer loop), the background fiber's
    # failure-state write inside the mutex, and the gate reopening after the
    # lock is released. None has a yield point, so a single-threaded scheduler
    # cannot reach them.
  end

  describe "#invalidate!" do
    it "drops the cached credentials so the next call re-resolves" do
      provider = FakeRefreshingProvider.new(next_expiration: Time.utc + 1.hour)
      provider.force_jitter(Time::Span.zero)

      provider.credentials.access_key_id.should eq("AKIA_1")
      # Fresh for an hour; without invalidation this would serve the cache.
      provider.credentials.access_key_id.should eq("AKIA_1")
      provider.refresh_count.should eq(1)

      provider.invalidate!

      provider.credentials.access_key_id.should eq("AKIA_2")
      provider.refresh_count.should eq(2)
    end

    it "clears the failure cooldown so the retry is a real attempt" do
      # Invalidation asks for a fresh attempt, not a replay of a cached error.
      # Two minutes to expiry: refresh is attempted, and its failure is absorbed.
      provider = FlakyRefreshProvider.new(Time.utc + 2.minutes)
      provider.force_jitter(Time::Span.zero)
      provider.fail_next = true

      provider.credentials.access_key_id.should eq("AKIA_initial")
      provider.refresh_count.should eq(1)

      provider.fail_next = false
      # Inside the 30s cooldown: no re-attempt.
      provider.credentials.access_key_id.should eq("AKIA_initial")
      provider.refresh_count.should eq(1)

      provider.invalidate!

      provider.credentials.access_key_id.should eq("AKIA_2")
      provider.refresh_count.should eq(2)
    end

    it "is a no-op on providers that hold no cache" do
      # Callers invalidate without type-checking, so the base module has a no-op.
      static = AWS::CredentialsResolver.static("AKIA_STATIC", "secret")
      static.invalidate!
      static.credentials.access_key_id.should eq("AKIA_STATIC")
    end

    it "is reachable through Config#invalidate_credentials!" do
      provider = FakeRefreshingProvider.new(next_expiration: Time.utc + 1.hour)
      provider.force_jitter(Time::Span.zero)
      config = AWS::Config.new(region: "us-east-1", credentials_provider: provider)

      config.credentials.access_key_id.should eq("AKIA_1")
      config.invalidate_credentials!
      config.credentials.access_key_id.should eq("AKIA_2")
    end
  end
end
