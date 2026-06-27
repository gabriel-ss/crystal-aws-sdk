require "../spec_helper"
require "../../src/aws-sdk/s3"

# S3 endpoint rule set routing for each addressing shape (vhost, path-style,
# accelerate, dualstack, access-point ARNs).

private def s3_config(force_path_style : Bool = false, use_accelerate : Bool = false, use_dualstack : Bool = false, use_arn_region : Bool = false, region : String = "us-east-1") : AWS::Config
  AWS::Config.new(
    region: region,
    credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
    force_path_style: force_path_style,
    use_accelerate: use_accelerate,
    use_dualstack: use_dualstack,
    use_arn_region: use_arn_region,
  )
end

private def resolve(config : AWS::Config, bucket : String? = nil) : URI
  params = bucket ? AWS::S3::Client::EndpointParams.new(bucket: bucket) : AWS::S3::Client::EndpointParams.new
  AWS::S3::Client.resolve_endpoint(config, params).url
end

private def resolve_with(config : AWS::Config) : ::URI
  AWS::S3::Client.resolve_endpoint(config).url
end

describe "S3 endpoint rule set" do
  it "routes a DNS-safe bucket to vhost addressing" do
    uri = resolve(s3_config, bucket: "my-bucket")
    uri.host.should eq("my-bucket.s3.us-east-1.amazonaws.com")
    uri.path.should eq("")
  end

  it "falls back to path-style when the bucket contains a `.` (TLS cert constraint)" do
    # A dotted vhost name would not match S3's wildcard certificate.
    uri = resolve(s3_config, bucket: "my.dotted.bucket")
    uri.host.should eq("s3.us-east-1.amazonaws.com")
    uri.path.should eq("/my.dotted.bucket")
  end

  it "uses path-style when force_path_style is set" do
    uri = resolve(s3_config(force_path_style: true), bucket: "my-bucket")
    uri.host.should eq("s3.us-east-1.amazonaws.com")
    uri.path.should eq("/my-bucket")
  end

  it "routes through Transfer Acceleration when use_accelerate is set" do
    uri = resolve(s3_config(use_accelerate: true), bucket: "my-bucket")
    uri.host.should eq("my-bucket.s3-accelerate.amazonaws.com")
  end

  it "composes dualstack-only with vhost addressing" do
    uri = resolve(s3_config(use_dualstack: true), bucket: "my-bucket")
    uri.host.should eq("my-bucket.s3.dualstack.us-east-1.amazonaws.com")
  end

  it "falls back to path-style for DNS-unsafe bucket names" do
    uri = resolve(s3_config, bucket: "-leading-hyphen")
    uri.host.should eq("s3.us-east-1.amazonaws.com")
    uri.path.should eq("/-leading-hyphen")
  end

  it "returns the bare regional host with no Bucket param (service-level ops like ListBuckets)" do
    uri = resolve(s3_config)
    uri.host.should eq("s3.us-east-1.amazonaws.com")
  end

  it "routes an access-point ARN bucket to the s3-accesspoint host" do
    uri = resolve(s3_config, bucket: "arn:aws:s3:us-east-1:123456789012:accesspoint/myap")
    uri.host.should eq("myap-123456789012.s3-accesspoint.us-east-1.amazonaws.com")
  end

  it "honors UseArnRegion for a cross-region access-point ARN" do
    # Built-ins such as `UseArnRegion` come only from Config; input members
    # cannot shadow them.
    uri = resolve(
      s3_config(use_arn_region: true),
      bucket: "arn:aws:s3:us-west-2:123456789012:accesspoint/myap",
    )
    uri.host.should eq("myap-123456789012.s3-accesspoint.us-west-2.amazonaws.com")
  end

  it "routes a GovCloud access-point ARN to the GovCloud access-point host" do
    uri = resolve(
      s3_config(region: "us-gov-west-1"),
      bucket: "arn:aws-us-gov:s3:us-gov-west-1:999999999999:accesspoint/secure-ap",
    )
    uri.host.should eq("secure-ap-999999999999.s3-accesspoint.us-gov-west-1.amazonaws.com")
  end

  describe "clientContextParams" do
    it "signs directory bucket requests with plain SigV4 when disable_s3_express_session_auth is set" do
      scheme = ->(disabled : Bool?) do
        config = AWS::Config.new(
          region: "us-west-2",
          credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
          disable_s3_express_session_auth: disabled,
        )
        params = AWS::S3::Client::EndpointParams.new(bucket: "logs--usw2-az1--x-s3")
        AWS::S3::Client.resolve_endpoint(config, params).auth_schemes.first.name
      end
      scheme.call(nil).should eq("sigv4-s3express")
      scheme.call(false).should eq("sigv4-s3express")
      scheme.call(true).should eq("sigv4")
    end

    it "rejects a Multi-Region Access Point ARN when disable_multi_region_access_points is set" do
      config = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        disable_multi_region_access_points: true,
      )
      mrap_arn = "arn:aws:s3::123456789012:accesspoint/my-mrap"
      expect_raises(AWS::Endpoints::ResolutionError, "Multi-Region Access Point ARNs are disabled") do
        AWS::S3::Client.resolve_endpoint(config, AWS::S3::Client::EndpointParams.new(bucket: mrap_arn))
      end
    end
  end

  # `Config#s3_us_east_1_regional_endpoint` sets the S3 rule set's
  # `AWS::S3::UseGlobalEndpoint` built-in. The default is `"regional"` (as in
  # current Java v2, Rust and boto3); `"legacy"` selects the global
  # `s3.amazonaws.com` host.
  describe "us-east-1 regional/legacy endpoint" do
    it "defaults to the regional endpoint for us-east-1" do
      uri = resolve_with(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
      ))
      uri.host.should eq("s3.us-east-1.amazonaws.com")
    end

    it "resolves to the legacy global endpoint when s3_us_east_1_regional_endpoint: legacy" do
      uri = resolve_with(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
        s3_us_east_1_regional_endpoint: AWS::Config::RegionalEndpointMode::Legacy,
      ))
      # The flag only affects us-east-1.
      uri.host.should eq("s3.amazonaws.com")
    end

    it "ignores the legacy flag in non-us-east-1 regions" do
      uri = resolve_with(AWS::Config.new(
        region: "us-west-2",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
        s3_us_east_1_regional_endpoint: AWS::Config::RegionalEndpointMode::Legacy,
      ))
      uri.host.should eq("s3.us-west-2.amazonaws.com")
    end

    it "RegionalEndpointMode.parse rejects an invalid s3_us_east_1_regional_endpoint value" do
      expect_raises(AWS::Error, /s3_us_east_1_regional_endpoint/) do
        AWS::Config::RegionalEndpointMode.parse("neither", :s3_us_east_1_regional_endpoint)
      end
    end
  end
end
