require "../../spec_helper"
require "../../support/stub_http"
require "../auth/spec_helpers"
require "../../../src/aws-sdk/codecatalyst"
require "../../../src/aws-sdk/dynamodb"
require "../../../src/aws-sdk/bedrock"

# Every SigV4 credential source removed, so the default chain runs dry.
private CREDENTIAL_FREE_ENV = {
  "AWS_ACCESS_KEY_ID"                      => nil,
  "AWS_SECRET_ACCESS_KEY"                  => nil,
  "AWS_SESSION_TOKEN"                      => nil,
  "AWS_WEB_IDENTITY_TOKEN_FILE"            => nil,
  "AWS_ROLE_ARN"                           => nil,
  "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
  "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
  "AWS_PROFILE"                            => nil,
  "AWS_BEARER_TOKEN_BEDROCK"               => nil,
  "AWS_EC2_METADATA_DISABLED"              => "true",
  "AWS_SHARED_CREDENTIALS_FILE"            => "/nonexistent/credentials",
  "AWS_CONFIG_FILE"                        => "/nonexistent/config",
} of String => String?

# A bearer-only SSO profile (`sso_session`, no role material), as both
# `[default]` and a named profile.
private BEARER_ONLY_PROFILE_CONFIG = <<-INI
  [profile bearer-only]
  region = us-east-1
  sso_session = my-session

  [default]
  region = us-east-1
  sso_session = my-session

  [sso-session my-session]
  sso_start_url = https://example.awsapps.com/start
  sso_region = us-east-1
  INI

# The `Authorization` header of a Bedrock request sent with these auth sources.
private def bedrock_authorization(
  *,
  credentials : AWS::Auth::CredentialProvider = AWS::CredentialsResolver.static("AKIDEXAMPLE", "SecretKey"),
  bearer : String? = nil,
  preference : Array(String)? = nil,
  env_token : String? = nil,
) : String
  authorization : String? = nil
  AuthSpecHelpers.with_env({"AWS_BEARER_TOKEN_BEDROCK" => env_token} of String => String?) do
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        authorization = request.headers["Authorization"]?
        ::HTTP::Client::Response.new(200, body: %({"modelSummaries":[]}), headers: ::HTTP::Headers{"Content-Type" => "application/json"})
      end
      config = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: credentials,
        bearer_token_provider: bearer.try { |token| AWS::Auth::StaticBearerToken.new(token) },
        auth_scheme_preference: preference,
      )
      AWS::Bedrock::Client.new(config).list_foundation_models(AWS::Bedrock::ListFoundationModelsRequest.new)
    end
  end
  authorization.not_nil!
end

# RFC 6750 bearer auth end to end. CodeCatalyst's model declares
# `smithy.api#httpBearerAuth` as its only scheme.
describe "bearer authentication wiring" do
  it "signs a CodeCatalyst request with the config-supplied bearer token" do
    captured_headers : ::HTTP::Headers? = nil
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured_headers = request.headers.dup
        ::HTTP::Client::Response.new(200, body: %({"items":[]}), headers: ::HTTP::Headers{"Content-Type" => "application/json"})
      end

      config = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        bearer_token_provider: AWS::Auth::StaticBearerToken.new("secret-token"),
      )
      client = AWS::CodeCatalyst::Client.new(config)
      client.list_spaces(AWS::CodeCatalyst::ListSpacesRequest.new)
    end

    headers = captured_headers.not_nil!
    headers["Authorization"].should eq("Bearer secret-token")
    # Bearer clients never sign with SigV4.
    headers["X-Amz-Date"]?.should be_nil
    headers["X-Amz-Security-Token"]?.should be_nil
  end

  it "raises at construction when a bearer-only service (CodeCatalyst) has no bearer source configured" do
    # A silent SigV4 fallback would 401 with no hint about bearer.
    config = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
    )
    expect_raises(AWS::Error, /bearer-only service/) do
      AWS::CodeCatalyst::Client.new(config)
    end
  end

  it "builds a bearer-only client from Config.default on a machine with no IAM credentials" do
    # `Config.default` walks the SigV4 chain even for a bearer-only service; an
    # empty chain yields the not-found marker so CodeCatalyst can be built on a
    # machine without IAM credentials.
    captured_headers : ::HTTP::Headers? = nil
    AuthSpecHelpers.with_env(CREDENTIAL_FREE_ENV) do
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |request|
          captured_headers = request.headers.dup
          ::HTTP::Client::Response.new(200, body: %({"items":[]}), headers: ::HTTP::Headers{"Content-Type" => "application/json"})
        end

        config = AWS::Config.default(fallback_region: "us-east-1").with(
          bearer_token_provider: AWS::Auth::StaticBearerToken.new("secret-token"),
        )
        config.credentials_provider.should be_a(AWS::Auth::UnresolvedCredentials)

        client = AWS::CodeCatalyst::Client.new(config)
        client.list_spaces(AWS::CodeCatalyst::ListSpacesRequest.new)
      end
    end

    captured_headers.not_nil!["Authorization"].should eq("Bearer secret-token")
  end

  it "defers the empty-chain error to first dispatch for a SigV4 client" do
    # The same credential-less Config still fails for SigV4, at signing.
    AuthSpecHelpers.with_env(CREDENTIAL_FREE_ENV) do
      config = AWS::Config.default(fallback_region: "us-east-1")
      client = AWS::DynamoDB::Client.new(config)

      expect_raises(AWS::Auth::CredentialsNotFoundError) do
        client.list_tables(AWS::DynamoDB::ListTablesRequest.new)
      end
    end
  end

  # Bedrock declares `[sigv4, httpBearerAuth]`. Selection picks the first
  # declared scheme with an identity source, so a config with both IAM
  # credentials and a bearer provider (any modern SSO profile with role
  # material) signs SigV4, as Go/JS/Rust/Ruby do.
  describe "dual-mode Bedrock" do
    it "signs SigV4 when both credential and bearer providers are present" do
      bedrock_authorization(bearer: "unused").should start_with("AWS4-HMAC-SHA256 ")
    end

    # The preference picks the scheme but does not supply credentials.
    it "signs bearer when auth_scheme_preference promotes httpBearerAuth" do
      bedrock_authorization(bearer: "via-preference", preference: ["httpBearerAuth"]).should eq("Bearer via-preference")
    end

    # `AWS_BEARER_TOKEN_<SERVICE>` both supplies the token and promotes
    # `httpBearerAuth`, like Go's `resolveEnvBearerToken`, Rust, and Ruby's
    # `BearerAuthorization`.
    it "signs bearer when AWS_BEARER_TOKEN_BEDROCK is set" do
      bedrock_authorization(env_token: "via-env").should eq("Bearer via-env")
    end

    it "lets AWS_BEARER_TOKEN_BEDROCK override an auth_scheme_preference that names sigv4" do
      bedrock_authorization(env_token: "via-env", preference: ["sigv4"]).should eq("Bearer via-env")
    end

    # There is no SigV4 identity to select. Go does the same
    # (`ignoreAnonymousAuth`).
    it "falls through from sigv4 to bearer when credentials_provider is anonymous" do
      bedrock_authorization(credentials: AWS::Auth::AnonymousCredentials.new, bearer: "via-fallthrough").should eq("Bearer via-fallthrough")
    end
  end

  it "does NOT reroute to bearer when the SigV4 chain is merely empty" do
    # An empty chain may be a misconfiguration, so sigv4 stays selected and
    # the error surfaces at signing. Go, Rust, and Java gate on a resolver being
    # present, and error from a present-but-failing one.
    AuthSpecHelpers.with_env(CREDENTIAL_FREE_ENV) do
      config = AWS::Config.default(fallback_region: "us-east-1").with(
        bearer_token_provider: AWS::Auth::StaticBearerToken.new("bearer-not-used"),
      )
      config.credentials_provider.should be_a(AWS::Auth::UnresolvedCredentials)

      client = AWS::Bedrock::Client.new(config)
      expect_raises(AWS::Auth::CredentialsNotFoundError) do
        client.list_foundation_models(AWS::Bedrock::ListFoundationModelsRequest.new)
      end
    end
  end

  # A bearer-only SSO profile on a dual-mode service doesn't reroute either:
  # Go builds a present-but-failing SSO resolver for this shape and errors
  # on sigv4 too. The error names both ways to ask for bearer, and is the
  # same via `Config.default` and `Config.for_profile`.
  it "raises an actionable error for a bearer-only profile on a dual-mode service (for_profile)" do
    AuthSpecHelpers.with_env(CREDENTIAL_FREE_ENV) do
      AuthSpecHelpers.with_aws_files(config: BEARER_ONLY_PROFILE_CONFIG) do
        config = AWS::Config.for_profile("bearer-only")
        config.credentials_provider.should be_a(AWS::Auth::BearerOnlyProfileCredentials)

        client = AWS::Bedrock::Client.new(config)
        error = expect_raises(AWS::Error, /bearer-only SSO profile/) do
          client.list_foundation_models(AWS::Bedrock::ListFoundationModelsRequest.new)
        end
        # Names the remedies.
        error.message.to_s.should contain("auth_scheme_preference")
        error.message.to_s.should contain("AWS_BEARER_TOKEN_")
      end
    end
  end

  it "raises the SAME error for that profile via Config.default" do
    # The chain walks past the bearer-only profile to ECS / IMDS; once those
    # are empty too, it names the profile, as `for_profile` does.
    AuthSpecHelpers.with_env(CREDENTIAL_FREE_ENV) do
      AuthSpecHelpers.with_aws_files(config: BEARER_ONLY_PROFILE_CONFIG) do
        config = AWS::Config.default(fallback_region: "us-east-1")
        config.credentials_provider.should be_a(AWS::Auth::BearerOnlyProfileCredentials)

        client = AWS::Bedrock::Client.new(config)
        expect_raises(AWS::Error, /bearer-only SSO profile/) do
          client.list_foundation_models(AWS::Bedrock::ListFoundationModelsRequest.new)
        end
      end
    end
  end

  it "honors auth_scheme_preference to reach bearer from a bearer-only profile" do
    # The remedy the error names has to actually work.
    captured_headers : ::HTTP::Headers? = nil
    AuthSpecHelpers.with_env(CREDENTIAL_FREE_ENV) do
      AuthSpecHelpers.with_aws_files(config: BEARER_ONLY_PROFILE_CONFIG) do
        StubHTTP.wrap do
          StubHTTP.stub(:any, /.*/).to_return do |request|
            captured_headers = request.headers.dup
            ::HTTP::Client::Response.new(200, body: %({"modelSummaries":[]}), headers: ::HTTP::Headers{"Content-Type" => "application/json"})
          end

          config = AWS::Config.for_profile("bearer-only").with(
            bearer_token_provider: AWS::Auth::StaticBearerToken.new("bearer-via-preference"),
            auth_scheme_preference: ["httpBearerAuth"],
          )
          client = AWS::Bedrock::Client.new(config)
          client.list_foundation_models(AWS::Bedrock::ListFoundationModelsRequest.new)
        end
      end
    end

    captured_headers.not_nil!["Authorization"].should eq("Bearer bearer-via-preference")
  end

  # A missing `[sso-session <name>]` section doesn't fail Config construction
  # (SigV4 clients don't need it), but a bearer client raises
  # `SSOSessionUnavailableError` carrying the load error as cause.
  it "surfaces the sso-session load error from a bearer-needing client, without breaking Config construction" do
    cfg = <<-INI
      [profile broken-sso]
      region = us-east-1
      sso_session = does-not-exist
      INI

    AuthSpecHelpers.with_aws_files(config: cfg, credentials: nil) do
      AuthSpecHelpers.with_env({
        "AWS_REGION"               => nil,
        "AWS_DEFAULT_REGION"       => nil,
        "AWS_PROFILE"              => nil,
        "AWS_BEARER_TOKEN_BEDROCK" => nil,
      } of String => String?) do
        config = AWS::Config.for_profile("broken-sso")
        config.sso_session_load_failure.should_not be_nil
        config.bearer_token_provider.should be_nil

        # CodeCatalyst, because a bearer-only service always reaches the wrapping
        # arm; a dual-mode service would select SigV4 and report missing role
        # material instead.
        ex = expect_raises(AWS::Auth::SSOSessionUnavailableError, /does-not-exist/) do
          AWS::CodeCatalyst::Client.new(config)
        end
        ex.cause.should_not be_nil
        ex.session_name.should eq("does-not-exist")
      end
    end
  end

  # With static SigV4 keys, a broken sso-session stays dormant for SigV4
  # clients.
  it "leaves SigV4-only clients unaffected when a profile has real IAM creds plus a broken sso-session" do
    cfg = <<-INI
      [profile mixed-broken]
      region = us-east-1
      aws_access_key_id = AKIDEXAMPLE
      aws_secret_access_key = SecretKey
      sso_session = does-not-exist
      INI

    captured_headers : ::HTTP::Headers? = nil
    AuthSpecHelpers.with_aws_files(config: cfg, credentials: nil) do
      AuthSpecHelpers.with_env({
        "AWS_REGION"               => nil,
        "AWS_DEFAULT_REGION"       => nil,
        "AWS_PROFILE"              => nil,
        "AWS_BEARER_TOKEN_BEDROCK" => nil,
      } of String => String?) do
        config = AWS::Config.for_profile("mixed-broken")
        config.sso_session_load_failure.should_not be_nil
        StubHTTP.wrap do
          StubHTTP.stub(:any, /.*/).to_return do |request|
            captured_headers = request.headers.dup
            ::HTTP::Client::Response.new(200, body: %({"TableNames":[]}), headers: ::HTTP::Headers{"Content-Type" => "application/x-amz-json-1.0"})
          end
          client = AWS::DynamoDB::Client.new(config)
          client.list_tables(AWS::DynamoDB::ListTablesRequest.new)
        end
      end
    end

    headers = captured_headers.not_nil!
    headers["Authorization"].not_nil!.should contain("AWS4-HMAC-SHA256")
  end

  # DynamoDB declares only `aws.auth#sigv4`, so bearer is never resolved.
  it "auth_scheme_preference cannot force bearer on a SigV4-only service" do
    captured_headers : ::HTTP::Headers? = nil
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured_headers = request.headers.dup
        ::HTTP::Client::Response.new(200, body: %({"TableNames":[]}), headers: ::HTTP::Headers{"Content-Type" => "application/x-amz-json-1.0"})
      end

      config = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "SecretKey"),
        bearer_token_provider: AWS::Auth::StaticBearerToken.new("bearer-should-not-apply"),
        auth_scheme_preference: ["httpBearerAuth", "sigv4"],
      )
      client = AWS::DynamoDB::Client.new(config)
      client.list_tables(AWS::DynamoDB::ListTablesRequest.new)
    end

    headers = captured_headers.not_nil!
    headers["Authorization"].not_nil!.should contain("AWS4-HMAC-SHA256")
    headers["Authorization"].not_nil!.should_not contain("Bearer")
  end
end
