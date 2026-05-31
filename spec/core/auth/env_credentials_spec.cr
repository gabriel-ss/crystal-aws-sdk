require "../../spec_helper"
require "./spec_helpers"
require "../../../src/aws-sdk/core/auth"
require "../../../src/aws-sdk/core/credentials_resolver"

describe AWS::Auth::EnvCredentials do
  describe ".resolve" do
    it "returns a provider when both required env vars are set" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => "AKIA_FROM_ENV",
        "AWS_SECRET_ACCESS_KEY" => "secret-from-env",
        "AWS_SESSION_TOKEN"     => nil,
      } of String => String?) do
        provider = AWS::Auth::EnvCredentials.resolve
        provider.should_not be_nil
        provider.not_nil!.credentials.access_key_id.should eq("AKIA_FROM_ENV")
        provider.not_nil!.credentials.secret_access_key.should eq("secret-from-env")
        provider.not_nil!.credentials.session_token.should be_nil
      end
    end

    it "includes AWS_SESSION_TOKEN when present" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => "AKIA_X",
        "AWS_SECRET_ACCESS_KEY" => "secret",
        "AWS_SESSION_TOKEN"     => "session-tok",
      } of String => String?) do
        AWS::Auth::EnvCredentials.resolve.not_nil!.credentials.session_token.should eq("session-tok")
      end
    end

    it "returns nil when AWS_ACCESS_KEY_ID is missing" do
      # `resolve` requires both halves, so a half-set env never yields a provider
      # that fails at signing.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => nil,
        "AWS_SECRET_ACCESS_KEY" => "secret",
      } of String => String?) do
        AWS::Auth::EnvCredentials.resolve.should be_nil
      end
    end

    it "returns nil when AWS_SECRET_ACCESS_KEY is missing" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => "AKIA_X",
        "AWS_SECRET_ACCESS_KEY" => nil,
      } of String => String?) do
        AWS::Auth::EnvCredentials.resolve.should be_nil
      end
    end

    # Access key and secret each resolve from the canonical or legacy name, so
    # mixed pairs work, and `.resolve` agrees with `.new`. Go resolves them
    # independently too.

    it "accepts canonical AWS_ACCESS_KEY_ID paired with legacy AWS_SECRET_KEY" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => "AKIA_CANONICAL",
        "AWS_SECRET_ACCESS_KEY" => nil,
        "AWS_ACCESS_KEY"        => nil,
        "AWS_SECRET_KEY"        => "legacy-secret",
      } of String => String?) do
        provider = AWS::Auth::EnvCredentials.resolve.not_nil!
        provider.credentials.access_key_id.should eq("AKIA_CANONICAL")
        provider.credentials.secret_access_key.should eq("legacy-secret")
      end
    end

    it "accepts legacy AWS_ACCESS_KEY paired with canonical AWS_SECRET_ACCESS_KEY" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => nil,
        "AWS_SECRET_ACCESS_KEY" => "canonical-secret",
        "AWS_ACCESS_KEY"        => "AKIA_LEGACY",
        "AWS_SECRET_KEY"        => nil,
      } of String => String?) do
        provider = AWS::Auth::EnvCredentials.resolve.not_nil!
        provider.credentials.access_key_id.should eq("AKIA_LEGACY")
        provider.credentials.secret_access_key.should eq("canonical-secret")
      end
    end

    # Legacy env aliases, also honored by Go.
    describe "legacy env credential aliases" do
      it "canonical pair takes precedence over legacy alias" do
        AuthSpecHelpers.with_isolated_aws({
          "AWS_REGION"            => "us-east-1",
          "AWS_ACCESS_KEY_ID"     => "AKIA_CANON",
          "AWS_SECRET_ACCESS_KEY" => "SK_CANON",
          "AWS_ACCESS_KEY"        => "AKIA_LEGACY",
          "AWS_SECRET_KEY"        => "SK_LEGACY",
        } of String => String?) do
          provider = AWS::CredentialsResolver.default_chain
          provider.credentials.access_key_id.should eq("AKIA_CANON")
          provider.credentials.secret_access_key.should eq("SK_CANON")
        end
      end
    end
  end

  describe "blank-value rejection (.presence semantics)" do
    # Blank keys would derive a bogus signing key and burn retries on
    # `InvalidClientTokenId`. This covers direct construction
    # (`credential_source = Environment`).
    it "raises on AWS_ACCESS_KEY_ID=\"\" rather than constructing a blank credential" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => "",
        "AWS_SECRET_ACCESS_KEY" => "secret",
      } of String => String?) do
        expect_raises(AWS::Error, /AWS_ACCESS_KEY_ID/) do
          AWS::Auth::EnvCredentials.new
        end
      end
    end

    it "raises on AWS_SECRET_ACCESS_KEY=\"\"" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => "AKIDEXAMPLE",
        "AWS_SECRET_ACCESS_KEY" => "",
      } of String => String?) do
        expect_raises(AWS::Error, /AWS_SECRET_ACCESS_KEY/) do
          AWS::Auth::EnvCredentials.new
        end
      end
    end

    it "drops AWS_SESSION_TOKEN=\"\" rather than signing a blank token onto the wire" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => "AKIDEXAMPLE",
        "AWS_SECRET_ACCESS_KEY" => "secret",
        "AWS_SESSION_TOKEN"     => "",
      } of String => String?) do
        AWS::Auth::EnvCredentials.new.credentials.session_token.should be_nil
      end
    end
  end

  # Rotators may set `AWS_CREDENTIAL_EXPIRATION` (ISO 8601 UTC, as in boto3).
  # When set, the provider re-reads env on each `credentials` call.
  describe "AWS_CREDENTIAL_EXPIRATION" do
    it "populates Credentials#expiration when set" do
      expiry = Time.utc(2099, 1, 2, 3, 4, 5)
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"         => "AKIDEXAMPLE",
        "AWS_SECRET_ACCESS_KEY"     => "secret",
        "AWS_CREDENTIAL_EXPIRATION" => "2099-01-02T03:04:05Z",
      } of String => String?) do
        creds = AWS::Auth::EnvCredentials.new.credentials
        creds.expiration.should eq(expiry)
      end
    end

    it "re-reads env on each `credentials` call when expiration is set" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"         => "AKID_first",
        "AWS_SECRET_ACCESS_KEY"     => "secret",
        "AWS_CREDENTIAL_EXPIRATION" => "2099-01-01T00:00:00Z",
      } of String => String?) do
        provider = AWS::Auth::EnvCredentials.new
        provider.credentials.access_key_id.should eq("AKID_first")

        AuthSpecHelpers.with_env({
          "AWS_ACCESS_KEY_ID"     => "AKID_rotated",
          "AWS_SECRET_ACCESS_KEY" => "secret-rotated",
        } of String => String?) do
          provider.credentials.access_key_id.should eq("AKID_rotated")
        end
      end
    end

    it "stays cached forever when no expiration is set (preserves the static fast path)" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => "AKID_first",
        "AWS_SECRET_ACCESS_KEY" => "secret",
      } of String => String?) do
        provider = AWS::Auth::EnvCredentials.new
        provider.credentials.access_key_id.should eq("AKID_first")
        # Without an expiration the cached copy is kept.
        AuthSpecHelpers.with_env({
          "AWS_ACCESS_KEY_ID"     => "AKID_changed",
          "AWS_SECRET_ACCESS_KEY" => "secret-changed",
        } of String => String?) do
          provider.credentials.access_key_id.should eq("AKID_first")
        end
      end
    end

    it "picks up AWS_CREDENTIAL_EXPIRATION exported AFTER construction (no static-forever latch)" do
      # A rotator may add the expiration only at its first rotation, so a nil
      # expiration at construction must not mean static for the process lifetime.
      future = Time.utc + 1.hour
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => "AKID_first",
        "AWS_SECRET_ACCESS_KEY" => "secret",
      } of String => String?) do
        provider = AWS::Auth::EnvCredentials.new
        provider.credentials.access_key_id.should eq("AKID_first")

        AuthSpecHelpers.with_env({
          "AWS_ACCESS_KEY_ID"         => "AKID_rotated",
          "AWS_SECRET_ACCESS_KEY"     => "secret-rotated",
          "AWS_CREDENTIAL_EXPIRATION" => future.to_rfc3339,
        } of String => String?) do
          fresh = provider.credentials
          fresh.access_key_id.should eq("AKID_rotated")
          fresh.expiration.not_nil!.should be_close(future, 1.second)
        end
      end
    end

    it "raises CredentialsExpiredError when env vars remain populated but their advertised expiration is past" do
      # The rotator is late; the creds would fail with `ExpiredToken`, so raise.
      past = Time.utc - 1.hour
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"         => "AKID_stale",
        "AWS_SECRET_ACCESS_KEY"     => "secret-stale",
        "AWS_CREDENTIAL_EXPIRATION" => past.to_rfc3339,
      } of String => String?) do
        provider = AWS::Auth::EnvCredentials.new
        err = expect_raises(AWS::Auth::CredentialsExpiredError) { provider.credentials }
        err.expiration.should be_close(past, 1.second)
      end
    end

    it "raises CredentialsExpiredError when env clears AND cache is past hard-expiration" do
      # Env cleared and cache past hard expiration: raise, as boto3 does
      # (CredentialRetrievalError).
      past = Time.utc - 1.hour
      provider = nil.as(AWS::Auth::EnvCredentials?)
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"         => "AKID_old",
        "AWS_SECRET_ACCESS_KEY"     => "secret-old",
        "AWS_CREDENTIAL_EXPIRATION" => past.to_rfc3339,
      } of String => String?) do
        provider = AWS::Auth::EnvCredentials.new
      end
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => nil,
        "AWS_SECRET_ACCESS_KEY" => nil,
      } of String => String?) do
        err = expect_raises(AWS::Auth::CredentialsExpiredError) { provider.not_nil!.credentials }
        err.expiration.should be_close(past, 1.second)
      end
    end

    it "serves cached when env clears but cache is still within expiration window" do
      # Inside the window the env update may still be in progress, so the cache
      # is served.
      future = Time.utc + 1.hour
      provider = nil.as(AWS::Auth::EnvCredentials?)
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"         => "AKID_valid",
        "AWS_SECRET_ACCESS_KEY"     => "secret-valid",
        "AWS_CREDENTIAL_EXPIRATION" => future.to_rfc3339,
      } of String => String?) do
        provider = AWS::Auth::EnvCredentials.new
      end
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => nil,
        "AWS_SECRET_ACCESS_KEY" => nil,
      } of String => String?) do
        provider.not_nil!.credentials.access_key_id.should eq("AKID_valid")
      end
    end

    it "silently ignores a malformed expiration value" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"         => "AKIDEXAMPLE",
        "AWS_SECRET_ACCESS_KEY"     => "secret",
        "AWS_CREDENTIAL_EXPIRATION" => "not-a-date",
      } of String => String?) do
        AWS::Auth::EnvCredentials.new.credentials.expiration.should be_nil
      end
    end
  end
end
