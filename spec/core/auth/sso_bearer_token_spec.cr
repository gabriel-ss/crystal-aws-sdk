require "../../spec_helper"
require "digest/sha1"
require "../../support/stub_http"
require "file_utils"
require "./spec_helpers"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/auth"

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

# A login whose token still works but is due for a refresh.
private def write_refreshable_login(home : String, session : String) : Nil
  AuthSpecHelpers.write_sso_cache(home, session, {
    "accessToken"           => "will-refresh",
    "expiresAt"             => (Time.utc + 1.minute).to_rfc3339,
    "refreshToken"          => "raw-refresh-token",
    "clientId"              => "cid",
    "clientSecret"          => "raw-client-secret",
    "registrationExpiresAt" => (Time.utc + 30.days).to_rfc3339,
  })
end

describe AWS::Auth::SSOBearerToken do
  it "starts no refresh for a cancelled caller, and detaches one that starts" do
    AuthSpecHelpers.with_sso_home do |home|
      write_refreshable_login(home, "my-session")
      provider = AWS::Auth::SSOBearerToken.new(session_name: "my-session", region: "us-east-1")
      # The stub runs on the fiber that sends the request.
      frames = [] of Int32
      StubHTTP.wrap do
        StubHTTP.stub(:post, /oidc/).to_return do |_request|
          frames << AWS::CancellationContext.snapshot_current_stack.size
          ::HTTP::Client::Response.new(200, body: %({"accessToken":"refreshed","expiresIn":3600,"refreshToken":"next"}))
        end
        AWS::CancellationContext.with(CancelledCaller.new) do
          expect_raises(AWS::RequestCancelledError) { provider.token }
        end
        frames.should be_empty

        AWS::CancellationContext.with(MiddlewareSpecHelpers.context) do
          provider.token.value.should eq("refreshed")
        end
        frames.should eq([0])
      end
    end
  end

  it "keeps the stored refresh token when the response carries no new one" do
    AuthSpecHelpers.with_sso_home do |home|
      write_refreshable_login(home, "my-session")
      StubHTTP.wrap do
        StubHTTP.stub(:post, /oidc/).to_return(body: %({"accessToken":"refreshed","expiresIn":3600}))
        AWS::Auth::SSOBearerToken.new(session_name: "my-session", region: "us-east-1").token.value.should eq("refreshed")
      end
      path = ::Path[home, ".aws", "sso", "cache", "#{::Digest::SHA1.hexdigest("my-session")}.json"]
      stored = ::JSON.parse(::File.read(path))
      stored["accessToken"].should eq("refreshed")
      stored["refreshToken"].should eq("raw-refresh-token")
    end
  end

  it "does not print the tokens or client secret of a cache file" do
    AuthSpecHelpers.with_sso_home do |home|
      write_refreshable_login(home, "my-session")
      path = ::Path[home, ".aws", "sso", "cache", "#{::Digest::SHA1.hexdigest("my-session")}.json"]
      cache = AWS::Auth::SSOCredentials::CacheFile.from_json(::File.read(path))
      [cache.inspect, cache.pretty_inspect].each(&.should_not(match(/will-refresh|raw-refresh-token|raw-client-secret/)))
    end
  end

  it "reads a fresh cached accessToken and returns it as a BearerToken" do
    AuthSpecHelpers.with_sso_home do |home|
      AuthSpecHelpers.write_sso_cache(home, "my-session", {
        "accessToken" => "cached-bearer",
        "expiresAt"   => Time.utc(2099, 1, 1).to_rfc3339,
      } of String => ::JSON::Any::Type)

      provider = AWS::Auth::SSOBearerToken.new(session_name: "my-session", region: "us-east-1")
      token = provider.token
      token.value.should eq("cached-bearer")
      token.expiration.should eq(Time.utc(2099, 1, 1))
    end
  end

  it "raises SSOTokenNotFoundError with an actionable diagnostic when the cache file is missing" do
    AuthSpecHelpers.with_sso_home do
      provider = AWS::Auth::SSOBearerToken.new(session_name: "never-logged-in", region: "us-east-1")
      expect_raises(AWS::Auth::SSOCredentials::SSOTokenNotFoundError, /aws sso login/) do
        provider.token
      end
    end
  end

  it "raises SSOTokenExpiredError when the cache file is past hard expiry and unrefreshable" do
    AuthSpecHelpers.with_sso_home do |home|
      AuthSpecHelpers.write_sso_cache(home, "my-session", {
        "accessToken" => "stale-token",
        "expiresAt"   => (Time.utc - 1.hour).to_rfc3339,
      } of String => ::JSON::Any::Type)

      provider = AWS::Auth::SSOBearerToken.new(session_name: "my-session", region: "us-east-1")
      expect_raises(AWS::Auth::SSOCredentials::SSOTokenExpiredError, /Run `aws sso login`/) do
        provider.token
      end
    end
  end

  it "persists the rotated refreshToken + 0600 perms after a successful refresh" do
    AuthSpecHelpers.with_sso_home do |home|
      sha = ::Digest::SHA1.hexdigest("perms-session")
      cache_path = ::Path[home, ".aws", "sso", "cache", "#{sha}.json"].to_s
      ::File.write(cache_path, {
        "accessToken"           => "expired-access",
        "expiresAt"             => (Time.utc + 1.minute).to_rfc3339,
        "refreshToken"          => "old-refresh",
        "clientId"              => "cid",
        "clientSecret"          => "csecret",
        "registrationExpiresAt" => (Time.utc + 30.days).to_rfc3339,
      }.to_json)
      # A permissive mode must be clamped back to 0600 (Go's ssocreds uses 0600).
      ::File.chmod(cache_path, 0o644)

      StubHTTP.wrap do
        StubHTTP.stub(:post, /oidc\.us-east-1\.amazonaws\.com\/token/)
          .to_return(status: 200, body: {
            "accessToken"  => "rotated-access",
            "expiresIn"    => 3600,
            "refreshToken" => "rotated-refresh",
          }.to_json)

        provider = AWS::Auth::SSOBearerToken.new(session_name: "perms-session", region: "us-east-1")
        provider.token.value.should eq("rotated-access")
      end

      # The write-then-rename rewrite doesn't keep the input file's mode.
      (::File.info(cache_path).permissions.value & 0o777).should eq(0o600)
      persisted = ::JSON.parse(::File.read(cache_path))
      persisted["refreshToken"].as_s.should eq("rotated-refresh")
      persisted["accessToken"].as_s.should eq("rotated-access")
    end
  end

  it "on cross-process invalid_grant, returns the fresh token AND its fresh expiration (not the stale expiration)" do
    # The expiration comes from the refreshed token, not the stale `cache`
    # object, so the fresh token isn't treated as expired. `refresh_via_oidc`
    # sets both on both paths.
    AuthSpecHelpers.with_sso_home do |home|
      sha = ::Digest::SHA1.hexdigest("racy-session")
      cache_path = ::Path[home, ".aws", "sso", "cache", "#{sha}.json"].to_s
      stale_expiry = Time.utc + 1.minute
      fresh_expiry = Time.utc + 1.hour
      ::File.write(cache_path, {
        "accessToken"           => "our-view",
        "expiresAt"             => stale_expiry.to_rfc3339,
        "refreshToken"          => "old-refresh",
        "clientId"              => "cid",
        "clientSecret"          => "csecret",
        "registrationExpiresAt" => (Time.utc + 30.days).to_rfc3339,
      }.to_json)

      StubHTTP.wrap do
        StubHTTP.stub(:post, /oidc\.us-east-1\.amazonaws\.com\/token/)
          .to_return do |_req|
            ::File.write(cache_path, {
              "accessToken"           => "fresh-from-other-process",
              "expiresAt"             => fresh_expiry.to_rfc3339,
              "refreshToken"          => "post-race-refresh",
              "clientId"              => "cid",
              "clientSecret"          => "csecret",
              "registrationExpiresAt" => (Time.utc + 30.days).to_rfc3339,
            }.to_json)
            ::HTTP::Client::Response.new(400, body: %({"error":"invalid_grant","error_description":"consumed"}))
          end

        provider = AWS::Auth::SSOBearerToken.new(session_name: "racy-session", region: "us-east-1")
        token = provider.token
        token.value.should eq("fresh-from-other-process")
        # Second precision: RFC 3339 drops nanoseconds.
        token.expiration.not_nil!.to_unix.should eq(fresh_expiry.to_unix)
      end
    end
  end

  it "single-flights concurrent refreshes: two providers on the same cache issue exactly one CreateToken" do
    # Two providers on the same path serialize on `cache_path_mutex`; the second
    # sees the first's write and doesn't reuse the consumed refresh token.
    AuthSpecHelpers.with_sso_home do |home|
      sha = ::Digest::SHA1.hexdigest("shared-session")
      cache_path = ::Path[home, ".aws", "sso", "cache", "#{sha}.json"].to_s
      ::File.write(cache_path, {
        "accessToken"           => "will-refresh",
        "expiresAt"             => (Time.utc + 1.minute).to_rfc3339,
        "refreshToken"          => "one-time-use",
        "clientId"              => "cid",
        "clientSecret"          => "csecret",
        "registrationExpiresAt" => (Time.utc + 30.days).to_rfc3339,
      }.to_json)

      call_count = ::Atomic(Int32).new(0)
      StubHTTP.wrap do
        StubHTTP.stub(:post, /oidc\.us-east-1\.amazonaws\.com\/token/)
          .to_return do |_req|
            call_count.add(1)
            # Lets the other provider run while this refresh is in flight.
            Fiber.yield
            ::HTTP::Client::Response.new(200, body: {
              "accessToken"  => "single-shot-refresh",
              "expiresIn"    => 3600,
              "refreshToken" => "new-refresh",
            }.to_json)
          end

        a = AWS::Auth::SSOBearerToken.new(session_name: "shared-session", region: "us-east-1")
        b = AWS::Auth::SSOBearerToken.new(session_name: "shared-session", region: "us-east-1")

        done = Channel(String).new(2)
        spawn { done.send(a.token.value) }
        spawn { done.send(b.token.value) }
        tokens = [done.receive, done.receive]
        tokens.should eq(["single-shot-refresh", "single-shot-refresh"])
        call_count.get.should eq(1)
      end
    end
  end

  it "the cache-file path hashes the session name (matching the AWS CLI's writer)" do
    AuthSpecHelpers.with_sso_home do |home|
      # Cached under the session-name hash, not the start URL's.
      AuthSpecHelpers.write_sso_cache(home, "explicit-session", {
        "accessToken" => "keyed-by-session",
        "expiresAt"   => Time.utc(2099, 1, 1).to_rfc3339,
      } of String => ::JSON::Any::Type)

      provider = AWS::Auth::SSOBearerToken.new(
        session_name: "explicit-session",
        start_url: "https://different-url.example.com/start",
        region: "us-east-1",
      )
      provider.token.value.should eq("keyed-by-session")
    end
  end

  it "start-URL only (legacy shape): hashes the start URL for the cache-file key" do
    AuthSpecHelpers.with_sso_home do |home|
      AuthSpecHelpers.write_sso_cache(home, "https://legacy.example.com/start", {
        "accessToken" => "legacy-cached",
        "expiresAt"   => Time.utc(2099, 1, 1).to_rfc3339,
      } of String => ::JSON::Any::Type)

      provider = AWS::Auth::SSOBearerToken.new(
        start_url: "https://legacy.example.com/start",
        region: "us-east-1",
      )
      provider.token.value.should eq("legacy-cached")
    end
  end

  it "refuses to construct without either session_name: or start_url:" do
    expect_raises(ArgumentError, /session_name.*start_url/) do
      AWS::Auth::SSOBearerToken.new(region: "us-east-1")
    end
  end

  it "for_sso_session raises when the config file lacks the named session" do
    dir = ::File.tempname("aws-sso-bearer-noc", "")
    ::Dir.mkdir_p(::Path[dir, ".aws"].to_s)
    ::File.write(::Path[dir, ".aws", "config"].to_s, "[profile default]\nregion = us-east-1\n")
    AuthSpecHelpers.with_env({"HOME" => dir, "AWS_SDK_SSO_CACHE_DIR" => nil, "AWS_CONFIG_FILE" => nil} of String => String?) do
      expect_raises(AWS::Auth::SSOCredentials::SSOSessionNotFoundError, /missing-session/) do
        AWS::Auth::SSOBearerToken.for_sso_session("missing-session")
      end
    end
  ensure
    dir.try { |d| ::FileUtils.rm_rf(d) }
  end
end
