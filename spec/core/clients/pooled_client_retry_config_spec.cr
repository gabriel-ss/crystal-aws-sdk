require "../../spec_helper"
require "../auth/spec_helpers"
require "../../../src/aws-sdk/core/clients/pooled_client"

private def creds
  AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY")
end

describe AWS::PooledClient do
  # Constructor > env > profile > default. `Config` keeps the constructor value
  # (`@max_attempts`) apart from the profile one (`@profile_max_attempts`) so the
  # resolver can tell them apart.
  describe ".resolve_max_retries" do
    it "code wins over env" do
      cfg = AWS::Config.new(region: "us-east-1", credentials_provider: creds, max_attempts: 10)
      AuthSpecHelpers.with_env({"AWS_MAX_ATTEMPTS" => "1"} of String => String?) do
        AWS::PooledClient.resolve_max_retries(cfg).should eq(9)
      end
    end

    it "env wins over profile" do
      cfg = AWS::Config.new(region: "us-east-1", credentials_provider: creds, profile_max_attempts: 8)
      AuthSpecHelpers.with_env({"AWS_MAX_ATTEMPTS" => "3"} of String => String?) do
        AWS::PooledClient.resolve_max_retries(cfg).should eq(2)
      end
    end

    it "profile wins over the default when no env is set" do
      cfg = AWS::Config.new(region: "us-east-1", credentials_provider: creds, profile_max_attempts: 7)
      AuthSpecHelpers.with_env({"AWS_MAX_ATTEMPTS" => nil} of String => String?) do
        AWS::PooledClient.resolve_max_retries(cfg).should eq(6)
      end
    end

    it "falls through to the default when nothing is set" do
      cfg = AWS::Config.new(region: "us-east-1", credentials_provider: creds)
      AuthSpecHelpers.with_env({"AWS_MAX_ATTEMPTS" => nil} of String => String?) do
        AWS::PooledClient.resolve_max_retries(cfg).should eq(AWS::RetryMiddleware::DEFAULT_MAX_RETRIES)
      end
    end

    it "rejects non-numeric AWS_MAX_ATTEMPTS" do
      AuthSpecHelpers.with_env({"AWS_MAX_ATTEMPTS" => "lots"} of String => String?) do
        expect_raises(AWS::Error, /AWS_MAX_ATTEMPTS/) do
          AWS::PooledClient.resolve_max_retries
        end
      end
    end

    it "rejects non-positive AWS_MAX_ATTEMPTS" do
      {"0", "-1", "-7"}.each do |value|
        AuthSpecHelpers.with_env({"AWS_MAX_ATTEMPTS" => value} of String => String?) do
          expect_raises(AWS::Error, /AWS_MAX_ATTEMPTS/) do
            AWS::PooledClient.resolve_max_retries
          end
        end
      end
    end

    it "accepts a positive AWS_MAX_ATTEMPTS and returns attempts-1" do
      AuthSpecHelpers.with_env({"AWS_MAX_ATTEMPTS" => "5"} of String => String?) do
        AWS::PooledClient.resolve_max_retries.should eq(4)
      end
    end
  end

  # Code beats env beats profile, in both the opt-in and opt-out direction.
  describe ".maybe_build_rate_limiter — code > env > profile precedence" do
    it "code=adaptive wins over env=standard" do
      cfg = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
        retry_mode: AWS::Config::RetryMode::Adaptive,
      )
      AuthSpecHelpers.with_env({"AWS_RETRY_MODE" => "standard"} of String => String?) do
        AWS::PooledClient.maybe_build_rate_limiter(cfg).should_not be_nil
      end
    end

    it "code=standard wins over env=adaptive" do
      cfg = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
        retry_mode: AWS::Config::RetryMode::Standard,
      )
      AuthSpecHelpers.with_env({"AWS_RETRY_MODE" => "adaptive"} of String => String?) do
        AWS::PooledClient.maybe_build_rate_limiter(cfg).should be_nil
      end
    end

    it "env=standard wins over profile retry_mode=adaptive" do
      cfg = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
        profile_retry_mode: AWS::Config::RetryMode::Adaptive,
      )
      AuthSpecHelpers.with_env({"AWS_RETRY_MODE" => "standard"} of String => String?) do
        AWS::PooledClient.maybe_build_rate_limiter(cfg).should be_nil
      end
    end

    it "env=adaptive wins over profile retry_mode=standard" do
      cfg = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
        profile_retry_mode: AWS::Config::RetryMode::Standard,
      )
      AuthSpecHelpers.with_env({"AWS_RETRY_MODE" => "adaptive"} of String => String?) do
        AWS::PooledClient.maybe_build_rate_limiter(cfg).should_not be_nil
      end
    end

    it "exported-empty env falls through to profile (treated as unset, not as standard)" do
      cfg = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
        profile_retry_mode: AWS::Config::RetryMode::Adaptive,
      )
      AuthSpecHelpers.with_env({"AWS_RETRY_MODE" => ""} of String => String?) do
        AWS::PooledClient.maybe_build_rate_limiter(cfg).should_not be_nil
      end
    end

    it "rejects unknown AWS_RETRY_MODE (including `legacy`)" do
      # Unknown values, including `legacy`, raise rather than fall back to standard.
      cfg = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
      )
      {"legacy", "bogus"}.each do |mode|
        AuthSpecHelpers.with_env({"AWS_RETRY_MODE" => mode} of String => String?) do
          expect_raises(AWS::Error, /AWS_RETRY_MODE/) do
            AWS::PooledClient.maybe_build_rate_limiter(cfg)
          end
        end
      end
    end
  end
end
