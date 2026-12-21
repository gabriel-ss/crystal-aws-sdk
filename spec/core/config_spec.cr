require "../spec_helper"
require "./auth/spec_helpers"
require "../../src/aws-sdk/core/auth"
require "../../src/aws-sdk/core/config"

private STATIC_ENV = {
  "AWS_REGION"            => "us-east-1",
  "AWS_ACCESS_KEY_ID"     => "AKIDEXAMPLE",
  "AWS_SECRET_ACCESS_KEY" => "secret",
}

# `Config.default` with a region and keys in the environment, `env` on top,
# and `profile` as the body of the config file's `[default]` section.
private def default_config(env = {} of String => String?, profile : String = "") : AWS::Config
  AuthSpecHelpers.with_isolated_aws(STATIC_ENV.merge(env), config: "[default]\n#{profile}\n") do
    AWS::Config.default
  end
end

private def base_config : AWS::Config
  AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
  )
end

# `original` must differ from `default` in every field, so that a copy which
# loses one is noticed.
private def should_copy_every_field(original : T, copy : T, default : T) : Nil forall T
  {% for ivar in T.instance_vars %}
    original.@{{ ivar.name }}.should_not eq(default.@{{ ivar.name }}), "set a non-default @{{ ivar.name }} in this example"
    copy.@{{ ivar.name }}.should eq(original.@{{ ivar.name }}), "@{{ ivar.name }} was not copied"
  {% end %}
end

describe AWS::Config do
  it "shares profile settings across factories while letting environment credentials win only for an implicit profile" do
    cfg = <<-INI
      [profile prod]
      region = eu-central-1
      aws_access_key_id = PROFILE_KEY
      aws_secret_access_key = secret
      endpoint_discovery_enabled = true
      disable_request_compression = true
      services = prod
      s3 =
        endpoint_url = https://profile.s3.example

      [services prod]
      s3 =
        endpoint_url = https://services.s3.example
      sts =
        endpoint_url = https://services.sts.example
      INI

    AuthSpecHelpers.with_isolated_aws({
      "AWS_PROFILE"                     => "prod",
      "AWS_ACCESS_KEY_ID"               => "ENV_KEY",
      "AWS_SECRET_ACCESS_KEY"           => "secret",
      "AWS_ENABLE_ENDPOINT_DISCOVERY"   => " fAlSe ",
      "AWS_DISABLE_REQUEST_COMPRESSION" => "invalid",
    }, config: cfg) do
      implicit = AWS::Config.default
      explicit = AWS::Config.for_profile("prod")
      implicit.credentials.access_key_id.should eq("ENV_KEY")
      explicit.credentials.access_key_id.should eq("PROFILE_KEY")
      {implicit, explicit}.each do |config|
        config.endpoint_discovery_enabled.should be_false
        config.disable_request_compression.should be_true
        config.profile_service_endpoint_urls.should eq({
          "s3"  => "https://profile.s3.example",
          "sts" => "https://services.sts.example",
        })
      end
    end
  end

  it "forwards before_refresh to the role provider through both profile factories" do
    cfg = <<-INI
      [profile prod]
      region = us-east-1
      role_arn = arn:aws:iam::123456789012:role/Prod
      source_profile = source

      [profile source]
      aws_access_key_id = SOURCE_KEY
      aws_secret_access_key = secret
      INI

    AuthSpecHelpers.with_isolated_aws(config: cfg) do
      callback = ->(_role : AWS::Auth::AssumeRoleCredentials) { nil }
      configs = {
        AWS::Config.default("prod", before_refresh: callback),
        AWS::Config.for_profile("prod", before_refresh: callback),
      }
      configs.each do |config|
        role = config.credentials_provider.as(AWS::Auth::AssumeRoleCredentials)
        role.@before_refresh.should eq(callback)
      end
    end
  end

  describe ".default" do
    two_profiles = <<-INI
      [profile prod]
      region = us-west-2
      aws_access_key_id = AKID_PROD
      aws_secret_access_key = secret
      [profile staging]
      region = eu-north-1
      aws_access_key_id = AKID_STAGING
      aws_secret_access_key = secret
      INI

    it "consults AWS_PROFILE when called with no profile argument" do
      AuthSpecHelpers.with_isolated_aws({"AWS_PROFILE" => "prod"}, config: two_profiles) do
        config = AWS::Config.default
        config.region.should eq("us-west-2")
        config.credentials.access_key_id.should eq("AKID_PROD")
      end
    end

    it "lets an explicit profile arg override AWS_PROFILE" do
      AuthSpecHelpers.with_isolated_aws({"AWS_PROFILE" => "prod"}, config: two_profiles) do
        config = AWS::Config.default("staging")
        config.region.should eq("eu-north-1")
        config.credentials.access_key_id.should eq("AKID_STAGING")
      end
    end

    it "treats an empty-string profile as no profile, for region and credentials alike" do
      cfg = <<-INI
        [default]
        region = ap-south-1
        aws_access_key_id = AKID_DEFAULT
        aws_secret_access_key = secret
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        config = AWS::Config.default(profile: "")
        config.region.should eq("ap-south-1")
        config.credentials.access_key_id.should eq("AKID_DEFAULT")
      end
    end

    it "fallback_region: kwarg lets an unconfigured machine construct a Config without RegionNotFoundError" do
      # With no region from env or profile, `.default` would raise before a
      # `.with(region:)` could apply.
      config = AuthSpecHelpers.with_isolated_aws({
        "AWS_ACCESS_KEY_ID"     => "AKIDEXAMPLE",
        "AWS_SECRET_ACCESS_KEY" => "secret",
      }) { AWS::Config.default(fallback_region: "eu-west-1") }
      config.region.should eq("eu-west-1")
    end

    it "fallback_region: does NOT override env AWS_REGION when env resolves" do
      config = AuthSpecHelpers.with_isolated_aws(STATIC_ENV) { AWS::Config.default(fallback_region: "eu-west-1") }
      config.region.should eq("us-east-1")
    end

    # Env and profile accept "true" and "false" in any case; anything else
    # counts as unset, so env falls through to the profile, then to false.
    it "resolves FIPS and dualstack from env, then the profile" do
      cases = [
        {"env" => nil, "profile" => nil, "result" => "false"},
        {"env" => "true", "profile" => nil, "result" => "true"},
        {"env" => "TRUE", "profile" => nil, "result" => "true"},
        {"env" => "yes", "profile" => nil, "result" => "false"},
        {"env" => nil, "profile" => "true", "result" => "true"},
        {"env" => nil, "profile" => "yes", "result" => "false"},
        {"env" => "true", "profile" => "false", "result" => "true"},
        {"env" => "false", "profile" => "true", "result" => "false"},
        {"env" => "", "profile" => "true", "result" => "true"},
        {"env" => "yes", "profile" => "true", "result" => "true"},
      ]
      cases.each do |row|
        expected = row["result"] == "true"
        profile = row["profile"]

        fips = default_config({"AWS_USE_FIPS_ENDPOINT" => row["env"]}, profile ? "use_fips_endpoint = #{profile}" : "")
        {fips.use_fips?, fips.use_dualstack?}.should eq({expected, false}), "FIPS: #{row}"

        dualstack = default_config({"AWS_USE_DUALSTACK_ENDPOINT" => row["env"]}, profile ? "use_dualstack_endpoint = #{profile}" : "")
        {dualstack.use_fips?, dualstack.use_dualstack?}.should eq({false, expected}), "dualstack: #{row}"
      end
    end

    # Profile `max_attempts` and `retry_mode`, as boto3, Java v2 and Go read.
    it "reads max_attempts and retry_mode from the profile" do
      config = default_config(profile: "max_attempts = 10\nretry_mode = adaptive")
      config.max_attempts.should eq(10)
      config.retry_mode.should eq(AWS::Config::RetryMode::Adaptive)
    end

    it "rejects a non-numeric or non-positive max_attempts in the profile" do
      {"lots", "0", "-1"}.each do |value|
        expect_raises(AWS::Error, /max_attempts=/) { default_config(profile: "max_attempts = #{value}") }
      end
    end

    it "rejects unknown retry_mode in the profile (including `legacy`, which the SDK does not implement)" do
      # `legacy` (a boto3 / Java v2 strategy) is not implemented here and
      # must not silently become standard.
      {"legacy", "bogus", "AGGRESSIVE"}.each do |mode|
        expect_raises(AWS::Error, /retry_mode/) { default_config(profile: "retry_mode = #{mode}") }
      end
    end

    # The lowest-priority override source, so it must not land in
    # `endpoint_url`, which outranks the environment.
    it "loads endpoint_url from the profile into profile_endpoint_url (not endpoint_url)" do
      config = default_config(profile: "endpoint_url = http://localhost:4566")
      config.profile_endpoint_url.should eq("http://localhost:4566")
      config.endpoint_url.should be_nil
    end

    # Checksum modes (Smithy `httpChecksum` trait): env over profile; only
    # `when_supported` / `when_required` (case-insensitive), anything else
    # falls back to `when_supported`.
    it "defaults checksum modes to when_supported" do
      config = default_config
      config.request_checksum_calculation.should eq(AWS::Config::ChecksumPolicy::WhenSupported)
      config.response_checksum_validation.should eq(AWS::Config::ChecksumPolicy::WhenSupported)
    end

    it "reads checksum modes from env vars (case-insensitive)" do
      config = default_config({
        "AWS_REQUEST_CHECKSUM_CALCULATION" => "WHEN_REQUIRED",
        "AWS_RESPONSE_CHECKSUM_VALIDATION" => "when_required",
      })
      config.request_checksum_calculation.should eq(AWS::Config::ChecksumPolicy::WhenRequired)
      config.response_checksum_validation.should eq(AWS::Config::ChecksumPolicy::WhenRequired)
    end

    it "reads checksum modes from the profile when env is unset" do
      config = default_config(profile: "request_checksum_calculation = when_required\nresponse_checksum_validation = when_required")
      config.request_checksum_calculation.should eq(AWS::Config::ChecksumPolicy::WhenRequired)
      config.response_checksum_validation.should eq(AWS::Config::ChecksumPolicy::WhenRequired)
    end

    it "prefers the env checksum mode over the profile's" do
      config = default_config({"AWS_REQUEST_CHECKSUM_CALCULATION" => "when_supported"}, "request_checksum_calculation = when_required")
      config.request_checksum_calculation.should eq(AWS::Config::ChecksumPolicy::WhenSupported)
    end

    it "falls back to the default checksum mode on an unknown value" do
      config = default_config({"AWS_REQUEST_CHECKSUM_CALCULATION" => "whenever"})
      config.request_checksum_calculation.should eq(AWS::Config::ChecksumPolicy::WhenSupported)
    end

    # Feeds the S3 rule set's `UseGlobalEndpoint`.
    it "defaults s3_us_east_1_regional_endpoint to regional" do
      default_config.s3_us_east_1_regional_endpoint.should eq(AWS::Config::RegionalEndpointMode::Regional)
    end

    it "reads s3_us_east_1_regional_endpoint from env (case-insensitive)" do
      default_config({"AWS_S3_US_EAST_1_REGIONAL_ENDPOINT" => "LEGACY"})
        .s3_us_east_1_regional_endpoint.should eq(AWS::Config::RegionalEndpointMode::Legacy)
    end

    it "reads s3_us_east_1_regional_endpoint from the profile when env is unset" do
      default_config(profile: "s3_us_east_1_regional_endpoint = legacy")
        .s3_us_east_1_regional_endpoint.should eq(AWS::Config::RegionalEndpointMode::Legacy)
    end

    it "prefers the env s3_us_east_1_regional_endpoint over the profile's" do
      default_config({"AWS_S3_US_EAST_1_REGIONAL_ENDPOINT" => "regional"}, "s3_us_east_1_regional_endpoint = legacy")
        .s3_us_east_1_regional_endpoint.should eq(AWS::Config::RegionalEndpointMode::Regional)
    end

    # Tri-state: unset values are not passed to the rule set.
    describe "S3 endpoint flags from env/profile" do
      it "defaults all three S3 flags to nil (tri-state: unset means \"don't feed\")" do
        config = default_config
        config.use_arn_region.should be_nil
        config.disable_multi_region_access_points.should be_nil
        config.disable_s3_express_session_auth.should be_nil
      end

      it "reads the three flags from env" do
        config = default_config({
          "AWS_S3_USE_ARN_REGION"                    => "false",
          "AWS_S3_DISABLE_MULTIREGION_ACCESS_POINTS" => "true",
          "AWS_S3_DISABLE_EXPRESS_SESSION_AUTH"      => "true",
        })
        config.use_arn_region.should be_false
        config.disable_multi_region_access_points.should be_true
        config.disable_s3_express_session_auth.should be_true
      end

      it "reads the three flags from the profile when env is unset" do
        config = default_config(profile: <<-INI)
          s3_use_arn_region = true
          s3_disable_multiregion_access_points = true
          s3_disable_express_session_auth = false
          INI
        config.use_arn_region.should be_true
        config.disable_multi_region_access_points.should be_true
        config.disable_s3_express_session_auth.should be_false
      end
    end

    describe "AccountId endpoint mode from env/profile" do
      it "defaults to \"preferred\"" do
        default_config.account_id_endpoint_mode.should eq(AWS::Config::AccountIdEndpointMode::Preferred)
      end

      it "reads AWS_ACCOUNT_ID_ENDPOINT_MODE from env (case-insensitive)" do
        default_config({"AWS_ACCOUNT_ID_ENDPOINT_MODE" => "DISABLED"})
          .account_id_endpoint_mode.should eq(AWS::Config::AccountIdEndpointMode::Disabled)
      end

      it "reads account_id_endpoint_mode from the profile" do
        default_config(profile: "account_id_endpoint_mode = required")
          .account_id_endpoint_mode.should eq(AWS::Config::AccountIdEndpointMode::Required)
      end

      # Unknown values raise, as in the constructor: a typo must not weaken
      # `required` routing.

      it "raises on an unknown AWS_ACCOUNT_ID_ENDPOINT_MODE env value" do
        expect_raises(AWS::Error, /requred/) { default_config({"AWS_ACCOUNT_ID_ENDPOINT_MODE" => "requred"}) }
      end

      it "raises on an unknown account_id_endpoint_mode in the profile" do
        expect_raises(AWS::Error, /requred/) { default_config(profile: "account_id_endpoint_mode = requred") }
      end
    end

    # `AWS_ACCOUNT_ID` / `aws_account_id` feed AccountId-based endpoint
    # routing (DynamoDB, Lambda) without passing it to every client.
    describe "account_id resolution" do
      it "reads AWS_ACCOUNT_ID from env" do
        default_config({"AWS_ACCOUNT_ID" => "123456789012"}).account_id.should eq("123456789012")
      end

      it "reads aws_account_id from the profile when env is unset" do
        default_config(profile: "aws_account_id = 999988887777").account_id.should eq("999988887777")
      end

      it "env takes precedence over profile" do
        default_config({"AWS_ACCOUNT_ID" => "111122223333"}, "aws_account_id = 999988887777").account_id.should eq("111122223333")
      end

      it "exported-empty AWS_ACCOUNT_ID falls through to the profile" do
        default_config({"AWS_ACCOUNT_ID" => ""}, "aws_account_id = 999988887777").account_id.should eq("999988887777")
      end

      it "is nil when neither env nor profile provides one" do
        default_config.account_id.should be_nil
      end
    end

    describe "sts_regional_endpoints resolution" do
      it "reads AWS_STS_REGIONAL_ENDPOINTS from env" do
        default_config({"AWS_STS_REGIONAL_ENDPOINTS" => "legacy"})
          .sts_regional_endpoints.should eq(AWS::Config::RegionalEndpointMode::Legacy)
      end

      it "reads sts_regional_endpoints from the profile when env is unset" do
        default_config(profile: "sts_regional_endpoints = legacy")
          .sts_regional_endpoints.should eq(AWS::Config::RegionalEndpointMode::Legacy)
      end

      it "defaults to regional when nothing supplies it" do
        default_config.sts_regional_endpoints.should eq(AWS::Config::RegionalEndpointMode::Regional)
      end

      it "unrecognized env values fall through to the default" do
        default_config({"AWS_STS_REGIONAL_ENDPOINTS" => "garbage"})
          .sts_regional_endpoints.should eq(AWS::Config::RegionalEndpointMode::Regional)
      end
    end

    # Smithy `@requestCompression` knobs: env > profile > nil (the trait
    # default). The min size is capped at 10 MiB.
    describe "compression config knobs" do
      it "reads AWS_DISABLE_REQUEST_COMPRESSION from env (case-insensitive)" do
        default_config({"AWS_DISABLE_REQUEST_COMPRESSION" => "TRUE"}).disable_request_compression.should be_true
      end

      it "profile disable_request_compression is consulted when env is unset" do
        default_config(profile: "disable_request_compression = false").disable_request_compression.should be_false
      end

      it "env AWS_REQUEST_MIN_COMPRESSION_SIZE_BYTES parses to Int32" do
        default_config({"AWS_REQUEST_MIN_COMPRESSION_SIZE_BYTES" => "20480"}).request_min_compression_size_bytes.should eq(20480)
      end

      it "reads request_min_compression_size_bytes from the profile when env is unset" do
        default_config(profile: "request_min_compression_size_bytes = 4096").request_min_compression_size_bytes.should eq(4096)
      end

      it "accepts a min-size of exactly 10 MiB and rejects one byte more" do
        default_config({"AWS_REQUEST_MIN_COMPRESSION_SIZE_BYTES" => "10485760"}).request_min_compression_size_bytes.should eq(10_485_760)
        expect_raises(::AWS::Error, /out of range/) do
          default_config({"AWS_REQUEST_MIN_COMPRESSION_SIZE_BYTES" => "10485761"})
        end
      end

      it "rejects a non-integer min-size" do
        expect_raises(::AWS::Error, /not an integer/) do
          default_config({"AWS_REQUEST_MIN_COMPRESSION_SIZE_BYTES" => "10kb"})
        end
      end
    end
  end

  describe ".for_profile" do
    it "takes the region, credentials and endpoint_url from the named profile" do
      cfg = <<-INI
        [profile prod]
        region = eu-central-1
        endpoint_url = https://prod-mock.local
        INI
      creds = <<-INI
        [prod]
        aws_access_key_id = AKID_PROD
        aws_secret_access_key = secret-prod
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg, credentials: creds) do
        config = AWS::Config.for_profile("prod")
        config.region.should eq("eu-central-1")
        config.credentials.access_key_id.should eq("AKID_PROD")
        config.profile_endpoint_url.should eq("https://prod-mock.local")
      end
    end

    it "auto-wires an SSOBearerToken when the profile carries an sso_session" do
      # As JS's client-codecatalyst default: a profile with `sso_session`
      # gives bearer-capable clients an SSO bearer provider.
      cfg = <<-INI
        [profile with-sso]
        region = us-east-1
        sso_session = my-session

        [sso-session my-session]
        sso_start_url = https://example.awsapps.com/start
        sso_region = us-east-1
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        AWS::Config.for_profile("with-sso").bearer_token_provider.should be_a(AWS::Auth::SSOBearerToken)
      end
    end

    it "leaves bearer_token_provider nil for a profile without sso_session (SigV4-only clients not silently converted)" do
      cfg = <<-INI
        [profile plain]
        region = us-east-1
        aws_access_key_id = AKID
        aws_secret_access_key = secret
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        AWS::Config.for_profile("plain").bearer_token_provider.should be_nil
      end
    end
  end

  describe "auth_scheme_preference" do
    it "reads auth_scheme_preference from AWS_AUTH_SCHEME_PREFERENCE (comma-separated, whitespace tolerated)" do
      default_config({"AWS_AUTH_SCHEME_PREFERENCE" => "  httpBearerAuth  , \tsigv4 ,"})
        .auth_scheme_preference.should eq(["httpBearerAuth", "sigv4"])
    end

    it "reads auth_scheme_preference from the profile when the env var is unset" do
      default_config(profile: "auth_scheme_preference = sigv4a, httpBearerAuth")
        .auth_scheme_preference.should eq(["sigv4a", "httpBearerAuth"])
    end

    it "env AWS_AUTH_SCHEME_PREFERENCE beats a profile auth_scheme_preference" do
      default_config({"AWS_AUTH_SCHEME_PREFERENCE" => "httpBearerAuth"}, "auth_scheme_preference = sigv4")
        .auth_scheme_preference.should eq(["httpBearerAuth"])
    end
  end

  # `Config#with` and `Config::HTTP#with`, both generated by `define_with_copy`
  # from `initialize`'s arguments, must round-trip every field.
  describe "#with" do
    it "returns a copy with every field preserved when called with no kwargs" do
      original = AWS::Config.new(
        region: "eu-west-1",
        credentials_provider: AWS::CredentialsResolver.static("AK2", "SK2"),
        endpoint_url: "https://code.example",
        http: AWS::Config::HTTP.new(pool_size: 3),
        profile_endpoint_url: "https://profile.example",
        profile_ca_bundle: "/profile-ca.pem",
        use_fips: true,
        use_dualstack: true,
        force_path_style: true,
        use_accelerate: true,
        use_arn_region: false,
        disable_multi_region_access_points: true,
        disable_s3_express_session_auth: true,
        disable_host_prefix_injection: true,
        on_request: ->(_event : AWS::Observability::RequestEvent) { nil },
        on_response: ->(_event : AWS::Observability::ResponseEvent) { nil },
        on_error: ->(_event : AWS::Observability::ErrorEvent) { nil },
        api_call_attempt_timeout: 1.second,
        api_call_timeout: 2.seconds,
        validate_input: false,
        max_attempts: 7,
        retry_mode: AWS::Config::RetryMode::Adaptive,
        profile_max_attempts: 8,
        profile_retry_mode: AWS::Config::RetryMode::Standard,
        account_id: "123456789012",
        account_id_endpoint_mode: AWS::Config::AccountIdEndpointMode::Disabled,
        request_checksum_calculation: AWS::Config::ChecksumPolicy::WhenRequired,
        response_checksum_validation: AWS::Config::ChecksumPolicy::WhenRequired,
        s3_us_east_1_regional_endpoint: AWS::Config::RegionalEndpointMode::Legacy,
        sts_regional_endpoints: AWS::Config::RegionalEndpointMode::Legacy,
        endpoint_discovery_enabled: true,
        disable_request_compression: true,
        request_min_compression_size_bytes: 1,
        profile_service_endpoint_urls: {"s3" => "https://s3.example"},
        profile_ignore_configured_endpoint_urls: true,
        bearer_token_provider: AWS::Auth::StaticBearerToken.new("bearer-token"),
        auth_scheme_preference: ["sigv4a"],
        sigv4a_signing_region_set: ["*"],
        sso_session_load_failure: AWS::Auth::SSOSessionLoadFailure.new("corp", AWS::Error.new("missing")),
      )

      should_copy_every_field(original, original.with, default: base_config)
    end

    it "overrides exactly the named field" do
      original = base_config
      copy = original.with(endpoint_url: "http://localhost:4566")

      copy.endpoint_url.should eq("http://localhost:4566")
      copy.region.should eq(original.region)
      copy.credentials_provider.should be(original.credentials_provider)
      copy.use_fips?.should be_false
    end

    it "isolates profile_service_endpoint_urls from caller mutation on ingest and on with-copy" do
      # Endpoint resolution reads this hash on every dispatch, so neither
      # the caller's hash nor a `.with` copy may share it.
      external = {"s3" => "http://original.example"}
      original = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        profile_service_endpoint_urls: external,
      )
      external["s3"] = "http://caller-mutated.example"
      original.profile_service_endpoint_urls["s3"].should eq("http://original.example")

      copy = original.with(region: "eu-west-1")
      copy.profile_service_endpoint_urls["s3"] = "http://copy-only.example"
      original.profile_service_endpoint_urls["s3"].should eq("http://original.example")
      copy.profile_service_endpoint_urls["s3"].should eq("http://copy-only.example")
    end

    it "isolates auth_scheme_preference from caller mutation on ingest and on with-copy" do
      external = ["sigv4"]
      original = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        auth_scheme_preference: external,
      )
      external << "httpBearerAuth"
      original.auth_scheme_preference.should eq(["sigv4"])

      copy = original.with(region: "eu-west-1")
      copy.auth_scheme_preference.not_nil! << "noAuth"
      original.auth_scheme_preference.should eq(["sigv4"])
      copy.auth_scheme_preference.should eq(["sigv4", "noAuth"])
    end

    it "preserves the shared clock-skew slot across a with-copy" do
      # The clock-skew slot is shared by reference, so a skew recorded
      # later on any copy reaches signers built from the others (S3 Express,
      # presigner).
      original = base_config
      original.clock_skew = 12.minutes
      copy = original.with(region: "eu-west-1")
      copy.clock_skew_slot.should be(original.clock_skew_slot)
      copy.clock_skew.should eq(12.minutes)
      original.clock_skew = 8.minutes
      copy.clock_skew.should eq(8.minutes)
    end
  end

  describe "RetryMode.parse" do
    it "accepts standard and adaptive case-insensitively" do
      # Env-var values are case-insensitive across AWS SDKs.
      {"standard" => AWS::Config::RetryMode::Standard,
       "STANDARD" => AWS::Config::RetryMode::Standard,
       "Adaptive" => AWS::Config::RetryMode::Adaptive}.each do |raw, expected|
        AWS::Config::RetryMode.parse(raw).should eq(expected)
      end
    end
  end

  describe ".new — retry validation" do
    it "rejects non-positive max_attempts (< 1)" do
      {0, -1, -7}.each do |n|
        expect_raises(AWS::Error, /max_attempts/) do
          AWS::Config.new(
            region: "us-east-1",
            credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
            max_attempts: n,
          )
        end
      end
    end
  end
end

describe AWS::Config::HTTP do
  describe "#with" do
    it "returns a copy with every HTTP field preserved when called with no kwargs" do
      original = AWS::Config::HTTP.new(
        connect_timeout: 1.second,
        read_timeout: 2.seconds,
        pool_size: 3,
        idle_pool_size: 4,
        checkout_timeout: 6.seconds,
        idle_timeout: 7.seconds,
        tls: OpenSSL::SSL::Context::Client.new,
        write_timeout: 8.seconds,
        ca_bundle: "/ca.pem",
      )

      should_copy_every_field(original, original.with, default: AWS::Config::HTTP.new)
    end

    it "overrides exactly the named field" do
      original = AWS::Config::HTTP.new
      copy = original.with(pool_size: 50)

      copy.pool_size.should eq(50)
      copy.read_timeout.should eq(original.read_timeout)
      copy.idle_pool_size.should eq(original.idle_pool_size)
    end

    it "defaults write_timeout to 60s (symmetric with read_timeout) and survives the with-copy" do
      # Bounds a peer that accepts the connection but stops reading the
      # body, as Ruby's 60s default does. Slow streams pass nil.
      original = AWS::Config::HTTP.new
      original.write_timeout.should eq(60.seconds)
      copy = original.with(write_timeout: nil)
      copy.write_timeout.should be_nil
      copy.read_timeout.should eq(original.read_timeout) # untouched
    end
  end
end
