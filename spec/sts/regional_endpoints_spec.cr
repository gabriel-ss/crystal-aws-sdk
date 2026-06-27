require "../spec_helper"
require "../../src/aws-sdk/sts"

# `Config#sts_regional_endpoints` feeds the STS rule set's
# `UseGlobalEndpoint`: `regional` (default) uses `sts.<region>.amazonaws.com`;
# `legacy` uses `sts.amazonaws.com` signed in us-east-1. The STS model's
# endpoint tests cover the same case.

private def resolve_sts(config : AWS::Config) : AWS::Endpoints::ResolvedEndpoint
  AWS::STS::Client.resolve_endpoint(config)
end

describe "AWS::STS regional/legacy endpoint" do
  it "defaults to the regional endpoint" do
    result = resolve_sts(AWS::Config.new(
      region: "us-west-2",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    ))
    result.url.host.should eq("sts.us-west-2.amazonaws.com")
  end

  it "resolves to the legacy global endpoint when sts_regional_endpoints: legacy (us-west-2)" do
    result = resolve_sts(AWS::Config.new(
      region: "us-west-2",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
      sts_regional_endpoints: AWS::Config::RegionalEndpointMode::Legacy,
    ))
    result.url.host.should eq("sts.amazonaws.com")
    result.auth_schemes.should_not be_empty
    result.auth_schemes.first.signing_region.should eq("us-east-1")
  end

  it "the S3 us-east-1 regional knob does NOT bleed into STS" do
    # `UseGlobalEndpoint` is gated on `sdk_id`; the S3 setting feeds only S3.
    result = resolve_sts(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
      s3_us_east_1_regional_endpoint: AWS::Config::RegionalEndpointMode::Legacy, # S3 knob; must not affect STS
    ))
    result.url.host.should eq("sts.us-east-1.amazonaws.com")
  end
end
