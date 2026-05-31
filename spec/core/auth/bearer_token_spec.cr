require "../../spec_helper"
require "./spec_helpers"
require "../../../src/aws-sdk/core/auth"

describe AWS::Auth::BearerToken do
  it "rejects an empty token value" do
    expect_raises(AWS::Error, /cannot be empty/) do
      AWS::Auth::BearerToken.new("")
    end
  end

  describe "#redacted_value" do
    it "shows the first four characters plus an ellipsis for a normal-length token" do
      AWS::Auth::BearerToken.new("abcdefghij").redacted_value.should eq("abcd…")
    end

    it "fully redacts a token under eight characters" do
      # Four characters would be most of it.
      AWS::Auth::BearerToken.new("a").redacted_value.should eq("[REDACTED]")
      AWS::Auth::BearerToken.new("abcdefg").redacted_value.should eq("[REDACTED]")
      AWS::Auth::BearerToken.new("abcdefgh").redacted_value.should eq("abcd…")
    end
  end

  it "does not print the token through itself, its provider or a Config" do
    token = AWS::Auth::BearerToken.new("top-secret-token")
    provider = AWS::Auth::StaticBearerToken.new(token)
    config = AWS::Testing.config.with(bearer_token_provider: provider)
    [token, provider, config].each do |object|
      {object.inspect, object.to_s, object.pretty_inspect}.each(&.should_not(contain("secret-token")))
    end
    token.inspect.should contain("top-…")
  end
end

describe AWS::Auth::StaticBearerToken do
  it "carries an expiration when supplied" do
    expiration = Time.utc(2030, 1, 1)
    provider = AWS::Auth::StaticBearerToken.new("secret-token", expiration)
    provider.token.expiration.should eq(expiration)
  end
end

describe AWS::Auth::EnvBearerToken do
  describe ".env_var_name" do
    it "upper-cases the SigV4 signing name (Bedrock services share `bedrock` as their scope)" do
      # Bedrock and Bedrock Runtime both sign as `bedrock` (`aws.auth#sigv4.name`).
      AWS::Auth::EnvBearerToken.env_var_name("bedrock").should eq("AWS_BEARER_TOKEN_BEDROCK")
    end

    it "converts every non-alnum character (including punctuation) to underscore" do
      AWS::Auth::EnvBearerToken.env_var_name("foo-bar.baz").should eq("AWS_BEARER_TOKEN_FOO_BAR_BAZ")
    end
  end

  describe ".resolve" do
    it "returns a provider when the signing-name-scoped env var is populated" do
      AuthSpecHelpers.with_env({"AWS_BEARER_TOKEN_BEDROCK" => "envtoken"} of String => String?) do
        provider = AWS::Auth::EnvBearerToken.resolve("bedrock")
        provider.should_not be_nil
        provider.not_nil!.token.value.should eq("envtoken")
      end
    end

    it "returns nil when the env var is missing so the caller chain moves on" do
      AuthSpecHelpers.with_env({"AWS_BEARER_TOKEN_BEDROCK" => nil} of String => String?) do
        AWS::Auth::EnvBearerToken.resolve("bedrock").should be_nil
      end
    end

    it "treats an empty env var as missing" do
      AuthSpecHelpers.with_env({"AWS_BEARER_TOKEN_BEDROCK" => ""} of String => String?) do
        AWS::Auth::EnvBearerToken.resolve("bedrock").should be_nil
      end
    end
  end
end
