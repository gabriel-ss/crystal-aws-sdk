require "../../spec_helper"
require "digest/sha1"
require "../../support/stub_http"
require "file_utils"
require "./spec_helpers"
require "../../../src/aws-sdk/core/auth"

# `SSOCredentials` exchanges the token cached by `aws sso login` at the SSO
# portal for role credentials.

private SUCCESS_BODY = <<-JSON
  {
    "roleCredentials": {
      "accessKeyId": "ASIA_SSO",
      "secretAccessKey": "secret-sso",
      "sessionToken": "session-sso",
      "expiration": 1893456000000
    }
  }
  JSON

private ERROR_BODY = <<-JSON
  {
    "__type": "UnauthorizedException",
    "message": "Session token not authorized"
  }
  JSON

private def write_cache(home : String, key : String, access_token : String, expires_at : Time)
  AuthSpecHelpers.write_sso_cache(home, key, {accessToken: access_token, expiresAt: expires_at.to_rfc3339})
end

private def legacy_profile_data
  {
    "sso_start_url"  => "https://example.awsapps.com/start",
    "sso_region"     => "us-east-1",
    "sso_account_id" => "123456789012",
    "sso_role_name"  => "AdminAccess",
  }
end

describe AWS::Auth::SSOCredentials do
  describe "#refresh (success)" do
    it "reads the cached token, calls the portal, and returns role credentials" do
      AuthSpecHelpers.with_sso_home do |home|
        write_cache(home, "https://example.awsapps.com/start", "sso-access-token", Time.utc(2099, 1, 1))
        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        StubHTTP.wrap do
          StubHTTP.stub(:get, %r{\Ahttps://portal\.sso\.us-east-1\.amazonaws\.com/federation/credentials\?}).to_return(status: 200, body: SUCCESS_BODY)
          creds = provider.credentials
          creds.access_key_id.should eq("ASIA_SSO")
          creds.secret_access_key.should eq("secret-sso")
          creds.session_token.should eq("session-sso")
          creds.expiration.not_nil!.should eq(Time.unix_ms(1893456000000))
        end
      end
    end

    it "modern shape: resolves the cache key from the session name (not the start URL)" do
      # Modern shape: the profile names an `[sso-session <name>]` section holding
      # start_url / region, and the cache filename hashes the session name.
      AuthSpecHelpers.with_sso_home do |home|
        write_cache(home, "my-org", "sso-access-token-modern", Time.utc(2099, 1, 1))

        config = <<-INI
          [profile modern-sso]
          sso_session = my-org
          sso_account_id = 123456789012
          sso_role_name = AdminAccess

          [sso-session my-org]
          sso_start_url = https://example.awsapps.com/start
          sso_region = eu-west-1
          INI

        AuthSpecHelpers.with_aws_files(config: config) do
          profile_data = AWS::Auth::SharedCredentials.load_profile("modern-sso").not_nil!
          provider = AWS::Auth::SSOCredentials.new("modern-sso", profile_data)

          StubHTTP.wrap do
            seen_bearer : String? = nil
            StubHTTP.stub(:get, /portal\.sso\.eu-west-1\.amazonaws\.com/).to_return do |request|
              seen_bearer = request.headers["x-amz-sso_bearer_token"]?
              ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
            end
            provider.credentials
            # Both consumers use the same session-name key and token.
            seen_bearer.should eq("sso-access-token-modern")
            bearer = AWS::Auth::SSOBearerToken.for_sso_session("my-org").token
            bearer.value.should eq(seen_bearer)
            bearer.expiration.should eq(Time.utc(2099, 1, 1))
          end
        end
      end
    end
  end

  describe "#refresh (missing cache)" do
    it "raises SSOTokenNotFoundError pointing the user at `aws sso login`" do
      AuthSpecHelpers.with_sso_home do |_|
        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)
        err = expect_raises(AWS::Auth::SSOCredentials::SSOTokenNotFoundError) { provider.credentials }
        err.message.not_nil!.should contain("aws sso login")
      end
    end
  end

  describe "#refresh (expired cache)" do
    it "raises SSOTokenExpiredError pointing the user at `aws sso login`" do
      AuthSpecHelpers.with_sso_home do |home|
        write_cache(home, "https://example.awsapps.com/start", "expired-token", Time.utc(2000, 1, 1))
        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)
        err = expect_raises(AWS::Auth::SSOCredentials::SSOTokenExpiredError) { provider.credentials }
        err.message.not_nil!.should contain("aws sso login")
      end
    end
  end

  describe "#refresh (portal error envelope)" do
    it "raises SSOAuthenticationError with parsed __type / message" do
      AuthSpecHelpers.with_sso_home do |home|
        write_cache(home, "https://example.awsapps.com/start", "sso-token", Time.utc(2099, 1, 1))
        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        StubHTTP.wrap do
          StubHTTP.stub(:get, /portal\.sso\.us-east-1\.amazonaws\.com/).to_return(status: 401, body: ERROR_BODY)
          err = expect_raises(AWS::Auth::SSOAuthenticationError) { provider.credentials }
          err.aws_error_code.should eq("UnauthorizedException")
          err.http_status_code.should eq(401)
          err.message.not_nil!.should contain("not authorized")
        end
      end
    end

    it "surfaces the SSO portal's x-amzn-requestid response header on the typed error" do
      # The SSO portal returns the request ID in the `x-amzn-requestid` header,
      # not the body (unlike STS).
      AuthSpecHelpers.with_sso_home do |home|
        write_cache(home, "https://example.awsapps.com/start", "sso-token", Time.utc(2099, 1, 1))
        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        StubHTTP.wrap do
          StubHTTP.stub(:get, /portal\.sso\.us-east-1\.amazonaws\.com/).to_return(
            status: 401,
            body: ERROR_BODY,
            headers: ::HTTP::Headers{"x-amzn-requestid" => "sso-req-id-from-header"},
          )
          err = expect_raises(AWS::Auth::SSOAuthenticationError) { provider.credentials }
          err.aws_request_id.should eq("sso-req-id-from-header")
        end
      end
    end

    it "parses lowercase `code` and capitalized `Message` keys (SDK shape variants)" do
      # Error envelopes vary (`__type`/`message` vs `code`/`Message`); both
      # alternates are exercised.
      AuthSpecHelpers.with_sso_home do |home|
        write_cache(home, "https://example.awsapps.com/start", "sso-token", Time.utc(2099, 1, 1))
        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        StubHTTP.wrap do
          StubHTTP.stub(:get, /portal\.sso\.us-east-1\.amazonaws\.com/).to_return(
            status: 401,
            body: %({"code": "AlternateCodeKey", "Message": "alternate message key wins via Message"}),
          )
          err = expect_raises(AWS::Auth::SSOAuthenticationError) { provider.credentials }
          err.aws_error_code.should eq("AlternateCodeKey")
          err.message.not_nil!.should contain("alternate message key wins via Message")
        end
      end
    end

    # `__type` may carry the Smithy namespace
    # (`com.amazonaws.sso#ResourceNotFoundException`); `ErrorCodeExtractor.normalize`
    # strips it, as at every other JSON-error site.
    it "normalizes namespaced __type to the bare error code" do
      AuthSpecHelpers.with_sso_home do |home|
        write_cache(home, "https://example.awsapps.com/start", "sso-token", Time.utc(2099, 1, 1))
        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        StubHTTP.wrap do
          StubHTTP.stub(:get, /portal\.sso\.us-east-1\.amazonaws\.com/).to_return(
            status: 404,
            body: %({"__type": "com.amazonaws.sso#ResourceNotFoundException", "message": "no such role"}),
          )
          err = expect_raises(AWS::Auth::SSOAuthenticationError) { provider.credentials }
          err.aws_error_code.should eq("ResourceNotFoundException")
        end
      end
    end

    it "falls back to the raw body when the response isn't parseable JSON" do
      # A proxy may serve HTML; the body becomes the message instead of a
      # `JSON::ParseException`, as STSAuthenticationError does for bad XML.
      AuthSpecHelpers.with_sso_home do |home|
        write_cache(home, "https://example.awsapps.com/start", "sso-token", Time.utc(2099, 1, 1))
        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        StubHTTP.wrap do
          StubHTTP.stub(:get, /portal\.sso\.us-east-1\.amazonaws\.com/).to_return(status: 403, body: "<html>blocked by proxy</html>")
          err = expect_raises(AWS::Auth::SSOAuthenticationError) { provider.credentials }
          err.aws_error_code.should be_nil
          err.http_status_code.should eq(403)
          err.message.not_nil!.should contain("blocked by proxy")
        end
      end
    end
  end

  # Missing fields raise `ProfileMissingFieldError` at construction, as in
  # SharedCredentials.
  describe "profile field validation" do
    it "raises ProfileMissingFieldError for missing sso_role_name at construction" do
      data = {"sso_account_id" => "123", "sso_start_url" => "https://x", "sso_region" => "us-east-1"}
      ex = expect_raises(AWS::Auth::ProfileMissingFieldError) do
        AWS::Auth::SSOCredentials.new("broken-profile", data)
      end
      ex.field.should eq("sso_role_name")
      ex.message.not_nil!.should contain("broken-profile")
    end

    it "raises ProfileMissingFieldError for missing sso_account_id at construction" do
      data = {"sso_role_name" => "Role", "sso_start_url" => "https://x", "sso_region" => "us-east-1"}
      ex = expect_raises(AWS::Auth::ProfileMissingFieldError) do
        AWS::Auth::SSOCredentials.new("broken-profile", data)
      end
      ex.field.should eq("sso_account_id")
    end

    it "raises ProfileMissingFieldError for missing sso_start_url on legacy profile shape" do
      data = {"sso_role_name" => "Role", "sso_account_id" => "123", "sso_region" => "us-east-1"}
      ex = expect_raises(AWS::Auth::ProfileMissingFieldError) do
        AWS::Auth::SSOCredentials.new("broken-profile", data)
      end
      ex.field.should eq("sso_start_url")
    end

    it "raises ProfileMissingFieldError for missing sso_region on legacy profile shape" do
      data = {"sso_role_name" => "Role", "sso_account_id" => "123", "sso_start_url" => "https://x"}
      ex = expect_raises(AWS::Auth::ProfileMissingFieldError) do
        AWS::Auth::SSOCredentials.new("broken-profile", data)
      end
      ex.field.should eq("sso_region")
    end
  end

  # Modern caches carry `refreshToken`, `clientId`, `clientSecret`, and
  # `registrationExpiresAt`. Inside the soft-expiry window the provider calls
  # SSO OIDC `CreateToken`, writes the new token back, and uses it.
  describe "OIDC refresh (modern sso_session cache)" do
    modern_cache = ->(start_url : String, expires_at : Time, registration_expires_at : Time) {
      {
        accessToken:           "expired-access-token",
        expiresAt:             expires_at.to_rfc3339,
        refreshToken:          "rt-1",
        clientId:              "cid-1",
        clientSecret:          "csec-1",
        registrationExpiresAt: registration_expires_at.to_rfc3339,
        region:                "us-east-1",
        startUrl:              start_url,
      }.to_json
    }

    create_token_response = ->(access_token : String, expires_in : Int32, refresh_token : String?) {
      h = {
        "accessToken" => access_token,
        "tokenType"   => "Bearer",
        "expiresIn"   => expires_in,
      } of String => (String | Int32)
      h["refreshToken"] = refresh_token if refresh_token
      h.to_json
    }

    it "refreshes a soft-expired access token via OIDC and uses the new one for GetRoleCredentials" do
      start_url = "https://example.awsapps.com/start"
      AuthSpecHelpers.with_sso_home do |home|
        sha = ::Digest::SHA1.hexdigest(start_url)
        cache_path = ::Path[home, ".aws", "sso", "cache", "#{sha}.json"].to_s
        # 1 minute from expiry, inside the 15-minute window.
        ::File.write(cache_path, modern_cache.call(start_url, Time.utc + 1.minute, Time.utc + 60.days))

        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        bearer_seen = ""
        StubHTTP.wrap do
          StubHTTP.stub(:post, /oidc\.us-east-1\.amazonaws\.com\/token/)
            .to_return(status: 200, body: create_token_response.call("fresh-access-token", 28800, "rt-2"))
          StubHTTP.stub(:get, /portal\.sso\.us-east-1\.amazonaws\.com/).to_return do |request|
            bearer_seen = request.headers["x-amz-sso_bearer_token"]? || ""
            ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
          end

          creds = provider.credentials
          creds.access_key_id.should eq("ASIA_SSO")
        end
        # The portal call carries the refreshed token.
        bearer_seen.should eq("fresh-access-token")

        updated = ::JSON.parse(::File.read(cache_path))
        updated["accessToken"].as_s.should eq("fresh-access-token")
        updated["refreshToken"].as_s.should eq("rt-2")
        # Kept so the next refresh still works.
        updated["clientId"].as_s.should eq("cid-1")
        updated["clientSecret"].as_s.should eq("csec-1")
      end
    end

    # The cache file is shared with the CLI and other tools, so the rewrite
    # keeps keys it doesn't model (`JSON::Serializable::Unmapped`). Go keeps
    # `UnknownFields`; Ruby writes the parsed hash back whole.
    it "preserves fields other tools wrote when the cache is rewritten after a refresh" do
      start_url = "https://example.awsapps.com/start"
      AuthSpecHelpers.with_sso_home do |home|
        sha = ::Digest::SHA1.hexdigest(start_url)
        cache_path = ::Path[home, ".aws", "sso", "cache", "#{sha}.json"].to_s
        base = ::JSON.parse(modern_cache.call(start_url, Time.utc + 1.minute, Time.utc + 60.days)).as_h
        # e.g. newer CLIs' `expiresIn`, aws-vault's `session`.
        base["expiresIn"] = ::JSON::Any.new(3600i64)
        base["session"] = ::JSON::Any.new("aws-vault:my-profile")
        ::File.write(cache_path, base.to_json)

        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        StubHTTP.wrap do
          StubHTTP.stub(:post, /oidc\.us-east-1\.amazonaws\.com\/token/)
            .to_return(status: 200, body: create_token_response.call("fresh-access-token", 28800, "rt-2"))
          StubHTTP.stub(:get, /portal\.sso\.us-east-1\.amazonaws\.com/).to_return(status: 200, body: SUCCESS_BODY)

          provider.credentials
        end

        updated = ::JSON.parse(::File.read(cache_path))
        updated["accessToken"].as_s.should eq("fresh-access-token")
        updated["expiresIn"].as_i64.should eq(3600i64)
        updated["session"].as_s.should eq("aws-vault:my-profile")
      end
    end

    it "falls back to the soft-expired cached token when OIDC fails for a reason other than an expired login" do
      # The cached token stays valid until hard expiry.
      start_url = "https://example.awsapps.com/start"
      AuthSpecHelpers.with_sso_home do |home|
        sha = ::Digest::SHA1.hexdigest(start_url)
        cache_path = ::Path[home, ".aws", "sso", "cache", "#{sha}.json"].to_s
        # Soft-expired so refresh runs; not hard-expired, so the fallback is usable.
        ::File.write(cache_path, modern_cache.call(start_url, Time.utc + 1.minute, Time.utc + 60.days))

        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        StubHTTP.wrap do
          StubHTTP.stub(:post, /oidc\.us-east-1\.amazonaws\.com\/token/).to_return(status: 400, body: %({"error":"invalid_request"}))
          bearer_seen : String? = nil
          StubHTTP.stub(:get, /portal\.sso\.us-east-1\.amazonaws\.com/).to_return do |request|
            bearer_seen = request.headers["x-amz-sso_bearer_token"]?
            ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
          end
          provider.credentials.access_key_id.should eq("ASIA_SSO")
          bearer_seen.should eq("expired-access-token")
        end
      end
    end

    it "raises SSOTokenExpiredError when OIDC returns invalid_grant (refresh token consumed)" do
      start_url = "https://example.awsapps.com/start"
      AuthSpecHelpers.with_sso_home do |home|
        sha = ::Digest::SHA1.hexdigest(start_url)
        cache_path = ::Path[home, ".aws", "sso", "cache", "#{sha}.json"].to_s
        ::File.write(cache_path, modern_cache.call(start_url, Time.utc - 1.hour, Time.utc + 60.days))

        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        StubHTTP.wrap do
          StubHTTP.stub(:post, /oidc\.us-east-1\.amazonaws\.com\/token/).to_return(
            status: 400,
            body: %({"error":"invalid_grant","error_description":"refresh token consumed"}),
          )
          expect_raises(AWS::Auth::SSOCredentials::SSOTokenExpiredError, /refresh token consumed/) do
            provider.credentials
          end
        end
      end
    end

    it "on cross-process invalid_grant, uses the fresh token another process wrote instead of raising" do
      # If another process (e.g. the AWS CLI) consumed the refresh token and wrote
      # a fresh cache, that token is used instead of raising SSOTokenExpiredError.
      start_url = "https://example.awsapps.com/start"
      AuthSpecHelpers.with_sso_home do |home|
        sha = ::Digest::SHA1.hexdigest(start_url)
        cache_path = ::Path[home, ".aws", "sso", "cache", "#{sha}.json"].to_s
        ::File.write(cache_path, modern_cache.call(start_url, Time.utc + 1.minute, Time.utc + 60.days))

        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        StubHTTP.wrap do
          # Simulate the other process: rewrite the cache, then return invalid_grant.
          StubHTTP.stub(:post, /oidc\.us-east-1\.amazonaws\.com\/token/)
            .to_return do |_req|
              ::File.write(cache_path, {
                "accessToken"           => "cross-process-fresh",
                "expiresAt"             => (Time.utc + 1.hour).to_rfc3339,
                "refreshToken"          => "cross-process-refresh",
                "clientId"              => "cid",
                "clientSecret"          => "csec",
                "registrationExpiresAt" => (Time.utc + 30.days).to_rfc3339,
              }.to_json)
              ::HTTP::Client::Response.new(400, body: %({"error":"invalid_grant","error_description":"consumed"}))
            end

          portal_captured : ::HTTP::Headers? = nil
          StubHTTP.stub(:get, /portal\.sso\.us-east-1\.amazonaws\.com/)
            .to_return do |req|
              portal_captured = req.headers.dup
              ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
            end

          provider.credentials.access_key_id.should eq("ASIA_SSO")
          portal_captured.not_nil!["x-amz-sso_bearer_token"].should eq("cross-process-fresh")
        end
      end
    end

    it "raises SSOTokenExpiredError when the registration has expired (no OIDC call needed)" do
      start_url = "https://example.awsapps.com/start"
      AuthSpecHelpers.with_sso_home do |home|
        sha = ::Digest::SHA1.hexdigest(start_url)
        cache_path = ::Path[home, ".aws", "sso", "cache", "#{sha}.json"].to_s
        # Hard-expired token and expired registration: `can_refresh?` is false.
        ::File.write(cache_path, modern_cache.call(start_url, Time.utc - 1.hour, Time.utc - 1.day))

        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        StubHTTP.wrap do
          # No OIDC stub: any OIDC call fails the test.
          expect_raises(AWS::Auth::SSOCredentials::SSOTokenExpiredError) do
            provider.credentials
          end
        end
      end
    end

    it "leaves a fresh access token untouched (no OIDC call, no cache rewrite)" do
      start_url = "https://example.awsapps.com/start"
      AuthSpecHelpers.with_sso_home do |home|
        sha = ::Digest::SHA1.hexdigest(start_url)
        cache_path = ::Path[home, ".aws", "sso", "cache", "#{sha}.json"].to_s
        original = modern_cache.call(start_url, Time.utc + 1.hour, Time.utc + 60.days)
        ::File.write(cache_path, original)

        provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)

        StubHTTP.wrap do
          StubHTTP.stub(:get, /portal\.sso\.us-east-1\.amazonaws\.com/).to_return(status: 200, body: SUCCESS_BODY)
          # No OIDC stub: a fresh token must not trigger CreateToken.
          provider.credentials
        end

        ::File.read(cache_path).should eq(original)
      end
    end

    it "takes the OIDC endpoint's DNS suffix from the region's partition" do
      {
        "us-east-1"      => "oidc.us-east-1.amazonaws.com",
        "us-gov-west-1"  => "oidc.us-gov-west-1.amazonaws.com",
        "cn-north-1"     => "oidc.cn-north-1.amazonaws.com.cn",
        "us-iso-east-1"  => "oidc.us-iso-east-1.c2s.ic.gov",
        "us-isob-east-1" => "oidc.us-isob-east-1.sc2s.sgov.gov",
      }.each do |region, host|
        AWS::Auth::SSOCredentials::SSOOIDCClient.new(region).endpoint_uri.host.should eq(host)
      end
    end
  end

  describe "AWS_SDK_SSO_CACHE_DIR override" do
    # With the env var set the override wins; without it, HOME is used.
    it "uses AWS_SDK_SSO_CACHE_DIR verbatim when set" do
      AuthSpecHelpers.with_env({"AWS_SDK_SSO_CACHE_DIR" => "/tmp/custom-sso-cache"} of String => String?) do
        AWS::Auth::SSOCredentials.sso_cache_dir.to_s.should eq("/tmp/custom-sso-cache")
      end
    end

    it "falls back to HOME/.aws/sso/cache when the override is unset" do
      AuthSpecHelpers.with_env({
        "AWS_SDK_SSO_CACHE_DIR" => nil,
        "HOME"                  => "/home/example",
      } of String => String?) do
        AWS::Auth::SSOCredentials.sso_cache_dir.to_s.should eq("/home/example/.aws/sso/cache")
      end
    end

    it "treats an exported-empty override as unset (.presence semantics)" do
      AuthSpecHelpers.with_env({
        "AWS_SDK_SSO_CACHE_DIR" => "",
        "HOME"                  => "/home/example",
      } of String => String?) do
        AWS::Auth::SSOCredentials.sso_cache_dir.to_s.should eq("/home/example/.aws/sso/cache")
      end
    end
  end

  describe "GetRoleCredentials portal partition suffix" do
    # The portal suffix follows the partition (`.amazonaws.com.cn` for cn-*),
    # like the OIDC client's.
    it "calls portal.sso.<region>.amazonaws.com.cn for cn-* regions" do
      cn_profile = {
        "sso_start_url"  => "https://example.awsapps.com.cn/start",
        "sso_region"     => "cn-north-1",
        "sso_account_id" => "123456789012",
        "sso_role_name"  => "Admin",
      }
      AuthSpecHelpers.with_sso_home do |home|
        write_cache(home, "https://example.awsapps.com.cn/start", "tok", Time.utc(2099, 1, 1))
        provider = AWS::Auth::SSOCredentials.new("china", cn_profile)
        StubHTTP.wrap do
          seen_host : String? = nil
          StubHTTP.stub(:get, /portal\.sso\.cn-north-1\.amazonaws\.com\.cn/).to_return do |request|
            seen_host = request.headers["Host"]?
            ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
          end
          provider.credentials
          seen_host.not_nil!.should eq("portal.sso.cn-north-1.amazonaws.com.cn")
        end
      end
    end
  end

  describe "#async_refresh?" do
    it "opts into background refresh" do
      # The SSO portal round-trip is worth moving off the request path.
      provider = AWS::Auth::SSOCredentials.new("default", legacy_profile_data)
      provider.async_refresh?.should be_true
    end
  end
end
