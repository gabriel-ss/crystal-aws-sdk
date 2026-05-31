require "../../spec_helper"
require "../../support/stub_http"
require "../../../src/aws-sdk/core/auth/s3_express_identity_cache"
require "../../../src/aws-sdk/core/credentials_resolver"

# `S3ExpressIdentityCache` caches `CreateSession` results per bucket and
# source identity, refreshing on a soft-expiry window. These specs use an
# `s3` signer; production `S3ExpressMiddleware` supplies `s3express`.

private SUCCESS_BODY = <<-XML
  <?xml version="1.0" encoding="UTF-8"?>
  <CreateSessionResult>
    <Credentials>
      <AccessKeyId>EXPRESS_AKID</AccessKeyId>
      <SecretAccessKey>EXPRESS_SECRET</SecretAccessKey>
      <SessionToken>express-session-token</SessionToken>
      <Expiration>2099-01-01T00:00:00Z</Expiration>
    </Credentials>
  </CreateSessionResult>
  XML

private def make_signer : AWS::Core::SigV4Signer
  AWS::Core::SigV4Signer.new(
    "s3",
    "us-west-2",
    AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
  )
end

private def bucket_endpoint(bucket : String) : URI
  URI.parse("https://#{bucket}.s3express-usw2-az1.us-west-2.amazonaws.com")
end

describe AWS::Auth::S3ExpressIdentityCache do
  describe "#credentials_for" do
    it "fetches fresh session credentials on a cache miss" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      bucket = "my-bucket--usw2-az1--x-s3"
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://#{Regex.escape(bucket)}\.s3express-usw2-az1\.us-west-2\.amazonaws\.com/\?session})
          .to_return(status: 200, body: SUCCESS_BODY)
        creds = cache.credentials_for(bucket, bucket_endpoint(bucket), make_signer)
        creds.access_key_id.should eq("EXPRESS_AKID")
        creds.secret_access_key.should eq("EXPRESS_SECRET")
        creds.session_token.should eq("express-session-token")
        creds.expiration.should eq(Time.utc(2099, 1, 1))
      end
    end

    it "returns the cached entry on a second call (no second wire request)" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      bucket = "my-bucket--usw2-az1--x-s3"
      calls = 0
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return do
          calls += 1
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        cache.credentials_for(bucket, bucket_endpoint(bucket), make_signer)
        cache.credentials_for(bucket, bucket_endpoint(bucket), make_signer)
      end
      calls.should eq(1)
    end

    it "shares one CreateSession between concurrent misses for the same bucket" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      bucket = "my-bucket--usw2-az1--x-s3"
      calls = 0
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return do
          calls += 1
          # Lets the other fiber run while this fetch is in flight.
          Fiber.yield
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        done = Channel(String).new(2)
        2.times do
          spawn { done.send(cache.credentials_for(bucket, bucket_endpoint(bucket), make_signer).access_key_id) }
        end
        [done.receive, done.receive].should eq(["EXPRESS_AKID", "EXPRESS_AKID"])
      end
      calls.should eq(1)
    end

    it "keys the cache by bucket name (two buckets → two fetches)" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      calls = 0
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return do
          calls += 1
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        cache.credentials_for("a--usw2-az1--x-s3", bucket_endpoint("a--usw2-az1--x-s3"), make_signer)
        cache.credentials_for("b--usw2-az1--x-s3", bucket_endpoint("b--usw2-az1--x-s3"), make_signer)
      end
      calls.should eq(2)
    end

    it "raises S3ExpressCreateSessionError on a non-success response" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return(status: 403, body: "<Error><Code>AccessDenied</Code></Error>")
        expect_raises(AWS::Auth::S3ExpressCreateSessionError, /HTTP 403/) do
          cache.credentials_for("b--usw2-az1--x-s3", bucket_endpoint("b--usw2-az1--x-s3"), make_signer)
        end
      end
    end

    it "raises on a 200 response missing the <Credentials> block (malformed envelope)" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return(status: 200, body: "<CreateSessionResult/>")
        expect_raises(AWS::Auth::S3ExpressCreateSessionError) do
          cache.credentials_for("b--usw2-az1--x-s3", bucket_endpoint("b--usw2-az1--x-s3"), make_signer)
        end
      end
    end

    # `XML.parse("")` raises `XML::Error`; it must become the typed error.
    it "raises typed S3ExpressCreateSessionError on an empty response body" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return(status: 200, body: "")
        expect_raises(AWS::Auth::S3ExpressCreateSessionError, /not parseable XML/) do
          cache.credentials_for("b--usw2-az1--x-s3", bucket_endpoint("b--usw2-az1--x-s3"), make_signer)
        end
      end
    end

    # Cached empty credentials would fail later as `SignatureDoesNotMatch`.
    it "raises typed S3ExpressCreateSessionError when SessionToken is present but empty" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      body = <<-XML
        <?xml version="1.0"?>
        <CreateSessionResult>
          <Credentials>
            <AccessKeyId>AKID</AccessKeyId>
            <SecretAccessKey>SECRET</SecretAccessKey>
            <SessionToken></SessionToken>
          </Credentials>
        </CreateSessionResult>
        XML
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return(status: 200, body: body)
        expect_raises(AWS::Auth::S3ExpressCreateSessionError, /missing or empty/) do
          cache.credentials_for("b--usw2-az1--x-s3", bucket_endpoint("b--usw2-az1--x-s3"), make_signer)
        end
      end
    end

    # `Time.parse_iso8601` raises `Time::Format::Error` (bad shape),
    # `ArgumentError` (out-of-range component), or
    # `Time::Location::InvalidTimezoneOffsetError` (bad offset); all three
    # become the typed error.
    [
      {"not-a-timestamp", "pattern-shape mismatch"},
      {"2026-02-30T00:00:00Z", "out-of-range calendar day"},
      {"2026-01-01T99:00:00Z", "out-of-range hour"},
      {"2026-01-01T00:00:00+99:99", "invalid tz offset"},
    ].each do |raw_expiration, description|
      it "raises typed S3ExpressCreateSessionError when <Expiration> is #{description}" do
        cache = AWS::Auth::S3ExpressIdentityCache.new
        body = <<-XML
          <?xml version="1.0"?>
          <CreateSessionResult>
            <Credentials>
              <AccessKeyId>AKID</AccessKeyId>
              <SecretAccessKey>SECRET</SecretAccessKey>
              <SessionToken>tok</SessionToken>
              <Expiration>#{raw_expiration}</Expiration>
            </Credentials>
          </CreateSessionResult>
          XML
        StubHTTP.wrap do
          StubHTTP.stub(:get, %r{https://.*?session}).to_return(status: 200, body: body)
          expect_raises(AWS::Auth::S3ExpressCreateSessionError, /ISO-8601/) do
            cache.credentials_for("b--usw2-az1--x-s3", bucket_endpoint("b--usw2-az1--x-s3"), make_signer)
          end
        end
      end
    end

    # `XML::Node#text` concatenates nested text, so the reason string must not
    # include `ex.message` or the raw `<Expiration>` text.
    it "does not echo any part of <Expiration>'s parsed text back into the parse-error diagnostic" do
      leaked_secret = "AKIA_LEAK_INTO_LOGS"
      # Credentials are intact so parsing reaches `Time.parse_iso8601`; a nested
      # `<Inner>` folds the sentinel into `<Expiration>`'s text.
      malformed = <<-XML
        <?xml version="1.0"?>
        <CreateSessionResult>
          <Credentials>
            <AccessKeyId>AKID</AccessKeyId>
            <SecretAccessKey>SECRET_MUST_NOT_APPEAR</SecretAccessKey>
            <SessionToken>tok</SessionToken>
            <Expiration>2026-01-01<Inner>#{leaked_secret}</Inner></Expiration>
          </Credentials>
        </CreateSessionResult>
        XML
      cache = AWS::Auth::S3ExpressIdentityCache.new
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return(status: 200, body: malformed)
        ex = expect_raises(AWS::Auth::S3ExpressCreateSessionError, /ISO-8601/) do
          cache.credentials_for("b--usw2-az1--x-s3", bucket_endpoint("b--usw2-az1--x-s3"), make_signer)
        end
        ex.message.not_nil!.should_not contain(leaked_secret)
      end
    end

    # A CreateSession body holds real credentials, and truncation is not
    # redaction, so the parse-error message must not echo it.
    it "does not include the raw body in the parse-error diagnostic when SessionToken is missing" do
      leaked_secret = "AKIA_LEAK_INTO_LOGS"
      malformed = <<-XML
        <?xml version="1.0"?>
        <CreateSessionResult>
          <Credentials>
            <AccessKeyId>#{leaked_secret}</AccessKeyId>
            <SecretAccessKey>SECRET_MUST_NOT_APPEAR</SecretAccessKey>
          </Credentials>
        </CreateSessionResult>
        XML
      cache = AWS::Auth::S3ExpressIdentityCache.new
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return(status: 200, body: malformed)
        ex = expect_raises(AWS::Auth::S3ExpressCreateSessionError) do
          cache.credentials_for("b--usw2-az1--x-s3", bucket_endpoint("b--usw2-az1--x-s3"), make_signer)
        end
        ex.message.not_nil!.should_not contain(leaked_secret)
        ex.message.not_nil!.should_not contain("SECRET_MUST_NOT_APPEAR")
      end
    end

    it "signs `Host: <host>:<port>` when the endpoint URL carries a non-default port" do
      # Signing must use the same host form as the wire `Host` header
      # (`SigV4Signer.canonical_host`), as the main signing middleware does.
      cache = AWS::Auth::S3ExpressIdentityCache.new
      bucket = "my-bucket--usw2-az1--x-s3"
      endpoint = URI.parse("http://localhost:4566/")
      captured_host : String? = nil
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{http://localhost:4566/\?session}).to_return do |req|
          captured_host = req.headers["Host"]?
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        cache.credentials_for(bucket, endpoint, make_signer)
      end
      captured_host.should eq("localhost:4566")
    end

    it "signs the bare host when the endpoint URL uses the scheme default port" do
      # `canonical_host` strips scheme-default ports, as `HTTP::Client` does.
      cache = AWS::Auth::S3ExpressIdentityCache.new
      bucket = "my-bucket--usw2-az1--x-s3"
      endpoint = URI.parse("https://s3express.example.com/")
      captured_host : String? = nil
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://s3express.example.com/\?session}).to_return do |req|
          captured_host = req.headers["Host"]?
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        cache.credentials_for(bucket, endpoint, make_signer)
      end
      captured_host.should eq("s3express.example.com")
    end

    # A custom endpoint path (`https://proxy/api`) is kept, so CreateSession
    # goes through the same gateway prefix as data-plane requests.
    it "preserves a custom-endpoint path on the CreateSession request" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      bucket = "my-bucket--usw2-az1--x-s3"
      endpoint = URI.parse("https://proxy.example.com/api/v1")
      captured_resource : String? = nil
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://proxy.example.com/api/v1\?session}).to_return do |req|
          captured_resource = req.resource
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        cache.credentials_for(bucket, endpoint, make_signer)
      end
      captured_resource.not_nil!.should start_with("/api/v1?session")
    end
  end

  describe "#needs_refresh?" do
    it "is true when expiration is nil (no soft window to compare)" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      creds = AWS::Auth::Credentials.new("AK", "SK", "token", expiration: nil)
      cache.needs_refresh?(creds).should be_true
    end

    it "is true when expiration is within the soft-expiry window" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      creds = AWS::Auth::Credentials.new("AK", "SK", "token", expiration: Time.utc + 30.seconds)
      cache.needs_refresh?(creds).should be_true
    end

    it "is false when expiration is comfortably in the future" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      creds = AWS::Auth::Credentials.new("AK", "SK", "token", expiration: Time.utc + 1.hour)
      cache.needs_refresh?(creds).should be_false
    end

    it "judges expiration by the server's clock" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      creds = AWS::Auth::Credentials.new("AK", "SK", "token", expiration: Time.utc + 1.hour)
      cache.needs_refresh?(creds, clock_skew: 2.hours).should be_true
    end
  end

  describe "cache key includes principal identity" do
    # CreateSession credentials derive from the calling principal, so clients
    # with different credentials must not share them.
    it "fetches separately when the signer's access key id differs" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      bucket = "tenant--usw2-az1--x-s3"
      signer_alice = AWS::Core::SigV4Signer.new("s3", "us-west-2", AWS::CredentialsResolver.static("AKIA_ALICE", "secret"))
      signer_bob = AWS::Core::SigV4Signer.new("s3", "us-west-2", AWS::CredentialsResolver.static("AKIA_BOB", "secret"))
      fetches = 0
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return do
          fetches += 1
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        cache.credentials_for(bucket, bucket_endpoint(bucket), signer_alice)
        cache.credentials_for(bucket, bucket_endpoint(bucket), signer_bob)
      end
      fetches.should eq(2)
    end

    # Same AKID with a different secret (mid-rotation) is a different identity.
    it "fetches separately when the signer's secret differs at the same AKID" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      bucket = "tenant--usw2-az1--x-s3"
      signer_v1 = AWS::Core::SigV4Signer.new("s3", "us-west-2", AWS::CredentialsResolver.static("AKID_SHARED", "secret-v1"))
      signer_v2 = AWS::Core::SigV4Signer.new("s3", "us-west-2", AWS::CredentialsResolver.static("AKID_SHARED", "secret-v2"))
      fetches = 0
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return do
          fetches += 1
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        cache.credentials_for(bucket, bucket_endpoint(bucket), signer_v1)
        cache.credentials_for(bucket, bucket_endpoint(bucket), signer_v2)
      end
      fetches.should eq(2)
    end

    it "fetches separately when only the session token differs" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      bucket = "tenant--usw2-az1--x-s3"
      fetches = 0
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return do
          fetches += 1
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        {"token-v1", "token-v2"}.each do |token|
          signer = AWS::Core::SigV4Signer.new("s3", "us-west-2", AWS::CredentialsResolver.static("AKID_SHARED", "secret", token))
          cache.credentials_for(bucket, bucket_endpoint(bucket), signer)
        end
      end
      fetches.should eq(2)
    end
  end

  describe "LRU eviction when the entry cap is reached" do
    it "drops the least-recently-used entry when MAX_ENTRIES is exceeded" do
      # Each credential rotation mints new keys per bucket, so the map is bounded
      # and evicts the coldest entry.
      cache = AWS::Auth::S3ExpressIdentityCache.new
      cap = AWS::Auth::S3ExpressIdentityCache::MAX_ENTRIES
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return(status: 200, body: SUCCESS_BODY)
        (0...cap).each do |i|
          bucket = "b#{i}--usw2-az1--x-s3"
          cache.credentials_for(bucket, bucket_endpoint(bucket), make_signer)
        end
        # Overflow evicts the oldest entry, b0.
        overflow_bucket = "b#{cap}--usw2-az1--x-s3"
        cache.credentials_for(overflow_bucket, bucket_endpoint(overflow_bucket), make_signer)

        pre_evict_calls = 0
        StubHTTP.reset
        StubHTTP.stub(:get, %r{https://.*?session}).to_return do
          pre_evict_calls += 1
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        cache.credentials_for("b0--usw2-az1--x-s3", bucket_endpoint("b0--usw2-az1--x-s3"), make_signer)
        cache.credentials_for(overflow_bucket, bucket_endpoint(overflow_bucket), make_signer)
        pre_evict_calls.should eq(1)
      end
    end

    it "cache reads move the entry to the tail (recency, not just write order)" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      cap = AWS::Auth::S3ExpressIdentityCache::MAX_ENTRIES
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return(status: 200, body: SUCCESS_BODY)
        (0...cap).each do |i|
          bucket = "b#{i}--usw2-az1--x-s3"
          cache.credentials_for(bucket, bucket_endpoint(bucket), make_signer)
        end
        # Reading b0 makes it the newest.
        cache.credentials_for("b0--usw2-az1--x-s3", bucket_endpoint("b0--usw2-az1--x-s3"), make_signer)
        # Overflow now evicts b1.
        overflow_bucket = "b#{cap}--usw2-az1--x-s3"
        cache.credentials_for(overflow_bucket, bucket_endpoint(overflow_bucket), make_signer)

        refetches = 0
        StubHTTP.reset
        StubHTTP.stub(:get, %r{https://.*?session}).to_return do
          refetches += 1
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        cache.credentials_for("b0--usw2-az1--x-s3", bucket_endpoint("b0--usw2-az1--x-s3"), make_signer)
        cache.credentials_for("b1--usw2-az1--x-s3", bucket_endpoint("b1--usw2-az1--x-s3"), make_signer)
        refetches.should eq(1)
      end
    end
  end

  describe "#invalidate" do
    it "drops the bucket's entry, and no other bucket's" do
      cache = AWS::Auth::S3ExpressIdentityCache.new
      dropped = "dropped--usw2-az1--x-s3"
      kept = "kept--usw2-az1--x-s3"
      fetched = [] of String
      StubHTTP.wrap do
        StubHTTP.stub(:get, %r{https://.*?session}).to_return do |request|
          fetched << request.headers["Host"].split('.').first
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        {dropped, kept}.each { |bucket| cache.credentials_for(bucket, bucket_endpoint(bucket), make_signer) }
        cache.invalidate(dropped)
        {dropped, kept}.each { |bucket| cache.credentials_for(bucket, bucket_endpoint(bucket), make_signer) }
      end
      fetched.should eq([dropped, kept, dropped])
    end
  end
end
