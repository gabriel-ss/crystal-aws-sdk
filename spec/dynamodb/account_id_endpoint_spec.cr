require "../spec_helper"
require "../../src/aws-sdk/dynamodb/endpoint_resolver"

# Counts `#credentials` calls and returns a distinctive AccountId, so specs
# can see whether the provider was consulted and whether its value was used.
private class SpyCredentialProvider
  include AWS::Auth::CredentialProvider

  getter calls = 0
  getter account_id : String?

  def initialize(@account_id : String? = nil, @raise : ::Exception? = nil)
  end

  def credentials : AWS::Auth::Credentials
    @calls += 1
    if ex = @raise
      raise ex
    end
    AWS::Auth::Credentials.new("AKID", "secret", account_id: @account_id)
  end
end

# Rule sets binding `AWS::Auth::AccountId` (DynamoDB) fetch it from
# credentials only when no earlier source (contextParam,
# staticContextParam, `Config#account_id`) supplied one, as Go and Rust
# do.
describe "DynamoDB AccountId endpoint built-in" do
  it "skips the provider when endpoint_params.account_id is supplied" do
    spy = SpyCredentialProvider.new(account_id: "SPY-ACCOUNT")
    config = AWS::Config.new(region: "us-east-1", credentials_provider: spy)
    params = AWS::DynamoDB::Client::EndpointParams.new(account_id: "444455556666")
    resolved = AWS::DynamoDB::Client.resolve_endpoint(config, params)
    resolved.url.host.not_nil!.should contain("444455556666")
    resolved.url.host.not_nil!.should_not contain("SPY-ACCOUNT")
    spy.calls.should eq(0)
  end

  it "skips the provider when Config#account_id is supplied" do
    spy = SpyCredentialProvider.new(account_id: "SPY-ACCOUNT")
    config = AWS::Config.new(
      region: "us-east-1", credentials_provider: spy,
      account_id: "111122223333",
    )
    resolved = AWS::DynamoDB::Client.resolve_endpoint(config)
    resolved.url.host.not_nil!.should contain("111122223333")
    spy.calls.should eq(0)
  end

  it "consults the provider once when no earlier source supplies AccountId" do
    spy = SpyCredentialProvider.new(account_id: "222233334444")
    config = AWS::Config.new(region: "us-east-1", credentials_provider: spy)
    resolved = AWS::DynamoDB::Client.resolve_endpoint(config)
    resolved.url.host.not_nil!.should contain("222233334444")
    spy.calls.should eq(1)
  end

  it "skips the provider when unsigned: true" do
    spy = SpyCredentialProvider.new(account_id: "SPY-ACCOUNT")
    config = AWS::Config.new(region: "us-east-1", credentials_provider: spy)
    AWS::DynamoDB::Client.resolve_endpoint(config, unsigned: true)
    spy.calls.should eq(0)
  end

  it "skips the provider when config.account_id_endpoint_mode is \"disabled\"" do
    spy = SpyCredentialProvider.new(account_id: "SPY-ACCOUNT")
    config = AWS::Config.new(
      region: "us-east-1", credentials_provider: spy,
      account_id_endpoint_mode: AWS::Config::AccountIdEndpointMode::Disabled,
    )
    AWS::DynamoDB::Client.resolve_endpoint(config)
    spy.calls.should eq(0)
  end

  # The mode is taken from static_endpoint_params > endpoint_params >
  # config, in both directions: "required" in params forces the fetch,
  # "disabled" in params skips it.
  it "honors endpoint_params.account_id_endpoint_mode over config-side mode" do
    spy = SpyCredentialProvider.new(account_id: "777788889999")
    config = AWS::Config.new(
      region: "us-east-1", credentials_provider: spy,
      account_id_endpoint_mode: AWS::Config::AccountIdEndpointMode::Disabled,
    )
    params = AWS::DynamoDB::Client::EndpointParams.new(account_id_endpoint_mode: "required")
    resolved = AWS::DynamoDB::Client.resolve_endpoint(config, params)
    resolved.url.host.not_nil!.should contain("777788889999")
    spy.calls.should eq(1)
  end

  it "endpoint_params 'disabled' suppresses the fetch even when config is 'preferred'" do
    spy = SpyCredentialProvider.new(account_id: "SPY-ACCOUNT")
    config = AWS::Config.new(
      region: "us-east-1", credentials_provider: spy,
      account_id_endpoint_mode: AWS::Config::AccountIdEndpointMode::Preferred,
    )
    params = AWS::DynamoDB::Client::EndpointParams.new(account_id_endpoint_mode: "disabled")
    AWS::DynamoDB::Client.resolve_endpoint(config, params)
    spy.calls.should eq(0)
  end

  it "doesn't ask an anonymous provider for credentials" do
    # In "required" mode the provider's own error would surface.
    config = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::Auth::AnonymousCredentials.new,
      account_id_endpoint_mode: AWS::Config::AccountIdEndpointMode::Required,
    )
    expect_raises(AWS::Endpoints::ResolutionError, /no AccountID was provided/) do
      AWS::DynamoDB::Client.resolve_endpoint(config)
    end
  end

  # In "required" mode the provider's own error surfaces instead of the
  # rule set's generic "no AccountID" message; "preferred" swallows it.
  it "surfaces provider failures in 'required' mode instead of hiding behind the rule-set error" do
    spy = SpyCredentialProvider.new(raise: AWS::Error.new("IMDS timeout: credential rotation failed"))
    config = AWS::Config.new(
      region: "us-east-1", credentials_provider: spy,
      account_id_endpoint_mode: AWS::Config::AccountIdEndpointMode::Required,
    )
    ex = expect_raises(AWS::Error, /IMDS timeout/) do
      AWS::DynamoDB::Client.resolve_endpoint(config)
    end
    ex.message.not_nil!.should_not contain("AccountIdEndpointMode is required")
  end

  it "swallows provider failures in 'preferred' mode (best-effort AccountId routing)" do
    spy = SpyCredentialProvider.new(raise: AWS::Error.new("IMDS transient failure"))
    config = AWS::Config.new(
      region: "us-east-1", credentials_provider: spy,
      account_id_endpoint_mode: AWS::Config::AccountIdEndpointMode::Preferred,
    )
    # Falls back to the non-account endpoint, as Go does.
    resolved = AWS::DynamoDB::Client.resolve_endpoint(config)
    resolved.url.host.not_nil!.should eq("dynamodb.us-east-1.amazonaws.com")
  end

  # static_endpoint_params ranks highest. No model binds `AccountId` there,
  # but `Client.resolve_endpoint` callers can pass it.
  it "skips the provider when static_endpoint_params.account_id is supplied" do
    spy = SpyCredentialProvider.new(account_id: "SPY-ACCOUNT")
    config = AWS::Config.new(region: "us-east-1", credentials_provider: spy)
    static_params = AWS::DynamoDB::Client::EndpointParams.new(account_id: "555566667777")
    resolved = AWS::DynamoDB::Client.resolve_endpoint(
      config, AWS::DynamoDB::Client::EndpointParams.new, static_params,
    )
    resolved.url.host.not_nil!.should contain("555566667777")
    spy.calls.should eq(0)
  end

  it "honors static_endpoint_params.account_id_endpoint_mode over config-side mode" do
    spy = SpyCredentialProvider.new(account_id: "SPY-ACCOUNT")
    config = AWS::Config.new(
      region: "us-east-1", credentials_provider: spy,
      account_id_endpoint_mode: AWS::Config::AccountIdEndpointMode::Preferred,
    )
    static_params = AWS::DynamoDB::Client::EndpointParams.new(account_id_endpoint_mode: "disabled")
    AWS::DynamoDB::Client.resolve_endpoint(
      config, AWS::DynamoDB::Client::EndpointParams.new, static_params,
    )
    spy.calls.should eq(0)
  end

  # Anonymity gates only the credentials fetch; `Config#account_id` is
  # still used.
  it "reads Config#account_id even when the provider is anonymous (preferred)" do
    config = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::Auth::AnonymousCredentials.new,
      account_id: "111122223333",
    )
    resolved = AWS::DynamoDB::Client.resolve_endpoint(config)
    resolved.url.host.not_nil!.should contain("111122223333")
  end

  it "reads Config#account_id even when the provider is anonymous (required)" do
    config = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::Auth::AnonymousCredentials.new,
      account_id: "111122223333",
      account_id_endpoint_mode: AWS::Config::AccountIdEndpointMode::Required,
    )
    # The config value satisfies `required`; no fetch needed.
    resolved = AWS::DynamoDB::Client.resolve_endpoint(config)
    resolved.url.host.not_nil!.should contain("111122223333")
  end

  it "reads Config#account_id under unsigned: true" do
    # `unsigned: true` likewise gates only the fetch (DynamoDB has no
    # unsigned operations).
    config = AWS::Config.new(
      region: "us-east-1", credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
      account_id: "111122223333",
    )
    resolved = AWS::DynamoDB::Client.resolve_endpoint(config, unsigned: true)
    resolved.url.host.not_nil!.should contain("111122223333")
  end
end
