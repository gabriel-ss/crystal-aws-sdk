require "../spec_helper"
require "./auth/spec_helpers"
require "../../src/aws-sdk/core/endpoint_resolver"
require "../../src/aws-sdk/sts"
require "../../src/aws-sdk/acm"
require "../../src/aws-sdk/neptunegraph"
require "../../src/aws-sdk/dynamodb/endpoint_resolver"
require "../../src/aws-sdk/s3/endpoint_resolver"
require "../../src/aws-sdk/s3control/endpoint_resolver"
require "../../src/aws-sdk/applicationautoscaling/endpoint_resolver"
require "../../src/aws-sdk/cloudwatchlogs/endpoint_resolver"

private def static_config(
  region : String,
  endpoint_url : String? = nil,
  use_fips : Bool = false,
  use_dualstack : Bool = false,
  force_path_style : Bool = false,
)
  AWS::Config.new(
    region: region,
    credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
    endpoint_url: endpoint_url,
    use_fips: use_fips,
    use_dualstack: use_dualstack,
    force_path_style: force_path_style,
  )
end

private def static_credentials
  AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY")
end

private def resolve_sts(config : AWS::Config) : ::URI
  AWS::STS::Client.resolve_endpoint(config).url
end

private def base_config : AWS::Config
  AWS::Config.new(region: "us-east-1", credentials_provider: AWS::CredentialsResolver.static("AK", "SK"))
end

describe AWS::EndpointResolver do
  describe "partition and host" do
    it "builds the default commercial endpoint" do
      AWS::STS::Client.resolve_endpoint(static_config("us-east-1")).url
        .should eq(URI.parse("https://sts.us-east-1.amazonaws.com"))
    end

    it "honors config.endpoint_url override verbatim" do
      AWS::STS::Client.resolve_endpoint(static_config("us-east-1", endpoint_url: "http://localhost:9000")).url
        .should eq(URI.parse("http://localhost:9000"))
    end

    it "rejects an endpoint_url carrying userinfo as a credential-leak vector" do
      # Userinfo would be signed into every request and appear in logged URLs;
      # the `parseURL` builtin rejects it for the same reason.
      ex = expect_raises(::AWS::Error, /must not include `user:password@`/) do
        AWS::STS::Client.resolve_endpoint(static_config("us-east-1", endpoint_url: "https://AKIDEXAMPLE:secret@sts.example.com/"))
      end
      ex.message.not_nil!.should contain("config.endpoint_url")
      # Crystal parses `https://:secret@host/` as user=nil, password="secret".
      expect_raises(::AWS::Error, /must not include `user:password@`/) do
        AWS::STS::Client.resolve_endpoint(static_config("us-east-1", endpoint_url: "https://:secret@sts.example.com/"))
      end
    end

    it "infixes -fips when config.use_fips? is true" do
      AWS::STS::Client.resolve_endpoint(static_config("us-east-1", use_fips: true)).url
        .should eq(URI.parse("https://sts-fips.us-east-1.amazonaws.com"))
    end

    it "swaps to the partition's dual_stack_dns_suffix when config.use_dualstack? is true" do
      # The partition's `dual_stack_dns_suffix` (`api.aws`) marks dualstack,
      # as the rule-set evaluator emits it, not a `.dualstack.` infix.
      AWS::STS::Client.resolve_endpoint(static_config("us-east-1", use_dualstack: true)).url
        .should eq(URI.parse("https://sts.us-east-1.api.aws"))
    end

    it "combines -fips with the dual_stack_dns_suffix when both are set" do
      AWS::STS::Client.resolve_endpoint(static_config("us-east-1", use_fips: true, use_dualstack: true)).url
        .should eq(URI.parse("https://sts-fips.us-east-1.api.aws"))
    end
  end

  # `AccountId` and `AccountIdEndpointMode` are reserved built-in names that
  # account-aware rule sets reference.
  describe "AccountId endpoint built-ins" do
    it "lets a contextParam-bound AccountId reach the S3Control rule set" do
      # `@contextParam` outranks built-ins (Smithy rules-engine parameter
      # precedence). S3Control's AccountId is contextParam-only, so the
      # caller's value must reach `RequiresAccountId` without
      # `Config#account_id`.
      config = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
      )
      params = AWS::S3Control::Client::EndpointParams.new(account_id: "999999999999")
      static_params = AWS::S3Control::Client::EndpointParams.new(requires_account_id: true)
      resolved = AWS::S3Control::Client.resolve_endpoint(config, params, static_params)
      resolved.url.host.not_nil!.should contain("999999999999")
    end

    it "AccountIdEndpointMode.parse rejects unknown values" do
      expect_raises(AWS::Error, /must be one of preferred \/ disabled \/ required/) do
        AWS::Config::AccountIdEndpointMode.parse("garbage")
      end
    end

    it "AccountIdEndpointMode.parse accepts each of the three documented modes case-insensitively" do
      {"preferred" => AWS::Config::AccountIdEndpointMode::Preferred,
       "disabled"  => AWS::Config::AccountIdEndpointMode::Disabled,
       "required"  => AWS::Config::AccountIdEndpointMode::Required,
       "REQUIRED"  => AWS::Config::AccountIdEndpointMode::Required}.each do |raw, expected|
        AWS::Config::AccountIdEndpointMode.parse(raw).should eq(expected)
      end
    end
  end

  describe "endpoint URL override" do
    # `EndpointResolver` takes the first endpoint URL override found:
    #
    #   1. `Config#endpoint_url` (code)
    #   2. `AWS_ENDPOINT_URL_<SDK_ID>`
    #   3. `AWS_ENDPOINT_URL`
    #   4. `Config#profile_endpoint_url` (`endpoint_url` in the profile)
    #
    # `AWS_IGNORE_CONFIGURED_ENDPOINT_URLS` (or the profile's
    # `ignore_configured_endpoint_urls`) suppresses 2-4. The profile value is
    # loaded into `profile_endpoint_url`, not `endpoint_url`, so the sources
    # stay distinct, as in Go.
    describe "precedence" do
      it "code-supplied Config#endpoint_url beats both env variables" do
        AuthSpecHelpers.with_env({
          "AWS_ENDPOINT_URL"     => "http://env.example",
          "AWS_ENDPOINT_URL_STS" => "http://sts.env.example",
        } of String => String?) do
          uri = resolve_sts(AWS::Config.new(
            region: "us-east-1",
            credentials_provider: static_credentials,
            endpoint_url: "http://code.example",
          ))
          uri.to_s.should eq("http://code.example")
        end
      end

      it "AWS_ENDPOINT_URL_<SDK_ID> beats generic AWS_ENDPOINT_URL" do
        AuthSpecHelpers.with_env({
          "AWS_ENDPOINT_URL_STS" => "http://sts.env.example",
          "AWS_ENDPOINT_URL"     => "http://generic.env.example",
        } of String => String?) do
          uri = resolve_sts(AWS::Config.new(
            region: "us-east-1",
            credentials_provider: static_credentials,
          ))
          uri.to_s.should eq("http://sts.env.example")
        end
      end

      it "AWS_ENDPOINT_URL beats profile endpoint_url" do
        cfg = <<-INI
          [profile dev]
          endpoint_url = http://profile.example
          INI
        AuthSpecHelpers.with_aws_files(config: cfg) do
          AuthSpecHelpers.with_env({
            "AWS_REGION"            => "us-east-1",
            "AWS_ACCESS_KEY_ID"     => "AKIDEXAMPLE",
            "AWS_SECRET_ACCESS_KEY" => "secret",
            "AWS_PROFILE"           => "dev",
            "AWS_ENDPOINT_URL"      => "http://env.example",
          } of String => String?) do
            uri = resolve_sts(AWS::Config.default)
            uri.to_s.should eq("http://env.example")
          end
        end
      end

      it "profile endpoint_url applies when nothing else is set" do
        cfg = <<-INI
          [profile dev]
          endpoint_url = http://profile.example
          INI
        AuthSpecHelpers.with_aws_files(config: cfg) do
          AuthSpecHelpers.with_env({
            "AWS_REGION"            => "us-east-1",
            "AWS_ACCESS_KEY_ID"     => "AKIDEXAMPLE",
            "AWS_SECRET_ACCESS_KEY" => "secret",
            "AWS_PROFILE"           => "dev",
            "AWS_ENDPOINT_URL"      => nil,
            "AWS_ENDPOINT_URL_STS"  => nil,
          } of String => String?) do
            uri = resolve_sts(AWS::Config.default)
            uri.to_s.should eq("http://profile.example")
          end
        end
      end

      it "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS=true suppresses the profile value" do
        cfg = <<-INI
          [profile dev]
          endpoint_url = http://profile.example
          INI
        AuthSpecHelpers.with_aws_files(config: cfg) do
          AuthSpecHelpers.with_env({
            "AWS_REGION"                          => "us-east-1",
            "AWS_ACCESS_KEY_ID"                   => "AKIDEXAMPLE",
            "AWS_SECRET_ACCESS_KEY"               => "secret",
            "AWS_PROFILE"                         => "dev",
            "AWS_ENDPOINT_URL"                    => nil,
            "AWS_ENDPOINT_URL_STS"                => nil,
            "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS" => "true",
          } of String => String?) do
            uri = resolve_sts(AWS::Config.default)
            uri.host.should eq("sts.us-east-1.amazonaws.com")
          end
        end
      end

      it "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS=false leaves the profile value in effect" do
        # Only "true" engages the ignore, as in Go.
        cfg = <<-INI
          [profile dev]
          endpoint_url = http://profile.example
          INI
        AuthSpecHelpers.with_aws_files(config: cfg) do
          AuthSpecHelpers.with_env({
            "AWS_REGION"                          => "us-east-1",
            "AWS_ACCESS_KEY_ID"                   => "AKIDEXAMPLE",
            "AWS_SECRET_ACCESS_KEY"               => "secret",
            "AWS_PROFILE"                         => "dev",
            "AWS_ENDPOINT_URL"                    => nil,
            "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS" => "false",
          } of String => String?) do
            uri = resolve_sts(AWS::Config.default)
            uri.to_s.should eq("http://profile.example")
          end
        end
      end

      it "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS does NOT suppress code-supplied Config#endpoint_url" do
        AuthSpecHelpers.with_env({
          "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS" => "true",
        } of String => String?) do
          uri = resolve_sts(AWS::Config.new(
            region: "us-east-1",
            credentials_provider: static_credentials,
            endpoint_url: "http://code.example",
          ))
          uri.to_s.should eq("http://code.example")
        end
      end

      # Go's `ResolveServiceBaseEndpoint` checks the ignore flag before any
      # ambient source, environment included.
      it "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS=true also suppresses AWS_ENDPOINT_URL_<SERVICE>" do
        AuthSpecHelpers.with_env({
          "AWS_ENDPOINT_URL_STS"                => "http://env-service.example",
          "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS" => "true",
        } of String => String?) do
          uri = resolve_sts(AWS::Config.new(
            region: "us-east-1",
            credentials_provider: static_credentials,
          ))
          uri.host.should eq("sts.us-east-1.amazonaws.com")
        end
      end

      it "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS=true also suppresses AWS_ENDPOINT_URL (generic)" do
        AuthSpecHelpers.with_env({
          "AWS_ENDPOINT_URL"                    => "http://env-generic.example",
          "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS" => "true",
        } of String => String?) do
          uri = resolve_sts(AWS::Config.new(
            region: "us-east-1",
            credentials_provider: static_credentials,
          ))
          uri.host.should eq("sts.us-east-1.amazonaws.com")
        end
      end

      # The profile form of the ignore flag suppresses the same sources.
      it "profile ignore_configured_endpoint_urls=true suppresses the profile endpoint_url" do
        cfg = <<-INI
          [profile dev]
          endpoint_url = http://profile.example
          ignore_configured_endpoint_urls = true
          INI
        AuthSpecHelpers.with_aws_files(config: cfg) do
          AuthSpecHelpers.with_env({
            "AWS_REGION"            => "us-east-1",
            "AWS_ACCESS_KEY_ID"     => "AKIDEXAMPLE",
            "AWS_SECRET_ACCESS_KEY" => "secret",
            "AWS_PROFILE"           => "dev",
          } of String => String?) do
            uri = resolve_sts(AWS::Config.default)
            uri.host.should eq("sts.us-east-1.amazonaws.com")
          end
        end
      end

      # A set env flag, even `false`, takes precedence over the profile's, as
      # in Go.
      it "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS=false env overrides profile true" do
        cfg = <<-INI
          [profile dev]
          endpoint_url = http://profile.example
          ignore_configured_endpoint_urls = true
          INI
        AuthSpecHelpers.with_aws_files(config: cfg) do
          AuthSpecHelpers.with_env({
            "AWS_REGION"                          => "us-east-1",
            "AWS_ACCESS_KEY_ID"                   => "AKIDEXAMPLE",
            "AWS_SECRET_ACCESS_KEY"               => "secret",
            "AWS_PROFILE"                         => "dev",
            "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS" => "false",
          } of String => String?) do
            uri = resolve_sts(AWS::Config.default)
            uri.to_s.should eq("http://profile.example")
          end
        end
      end

      it "profile ignore_configured_endpoint_urls=true also suppresses AWS_ENDPOINT_URL (env)" do
        cfg = <<-INI
          [profile dev]
          ignore_configured_endpoint_urls = true
          INI
        AuthSpecHelpers.with_aws_files(config: cfg) do
          AuthSpecHelpers.with_env({
            "AWS_REGION"            => "us-east-1",
            "AWS_ACCESS_KEY_ID"     => "AKIDEXAMPLE",
            "AWS_SECRET_ACCESS_KEY" => "secret",
            "AWS_PROFILE"           => "dev",
            "AWS_ENDPOINT_URL"      => "http://env.example",
          } of String => String?) do
            uri = resolve_sts(AWS::Config.default)
            uri.host.should eq("sts.us-east-1.amazonaws.com")
          end
        end
      end

      # `aws configure set default.sts.endpoint_url ...` writes a nested
      # `sts =` block; it wins over the profile's generic `endpoint_url` for STS.
      it "honors `[default] sts =` nested endpoint_url override" do
        cfg = <<-INI
          [default]
          region = us-east-1
          sts =
            endpoint_url = http://sts-scoped.example
          endpoint_url = http://generic-fallback.example
          INI

        AuthSpecHelpers.with_aws_files(config: cfg) do
          AuthSpecHelpers.with_env({
            "AWS_ENDPOINT_URL_STS"  => nil,
            "AWS_ENDPOINT_URL"      => nil,
            "AWS_ACCESS_KEY_ID"     => "AKIDEXAMPLE",
            "AWS_SECRET_ACCESS_KEY" => "secret",
          } of String => String?) do
            cfg_obj = AWS::Config.default
            cfg_obj.profile_service_endpoint_urls["sts"]?.should eq("http://sts-scoped.example")
            uri = resolve_sts(cfg_obj)
            uri.host.should eq("sts-scoped.example")
            uri.scheme.should eq("http")
          end
        end
      end

      it "generic AWS_ENDPOINT_URL beats a per-service profile override (env > profile)" do
        cfg = <<-INI
          [default]
          region = us-east-1
          sts =
            endpoint_url = http://sts-profile.example
          INI

        AuthSpecHelpers.with_aws_files(config: cfg) do
          AuthSpecHelpers.with_env({
            "AWS_ENDPOINT_URL"      => "http://env-generic.example",
            "AWS_ACCESS_KEY_ID"     => "AKIDEXAMPLE",
            "AWS_SECRET_ACCESS_KEY" => "secret",
          } of String => String?) do
            uri = resolve_sts(AWS::Config.default)
            uri.host.should eq("env-generic.example")
          end
        end
      end
    end

    describe "through the generated clients" do
      it "does NOT honor AWS_ENDPOINT_URL_<OTHER> when the prefix differs" do
        AuthSpecHelpers.with_env({
          "AWS_ENDPOINT_URL_DYNAMODB" => "http://localhost:8000",
          "AWS_ENDPOINT_URL"          => nil,
        } of String => String?) do
          AWS::S3::Client.resolve_endpoint(static_config("us-east-1")).url
            .should eq(URI.parse("https://s3.us-east-1.amazonaws.com"))
        end
      end

      it "honors the generic AWS_ENDPOINT_URL when no service-specific is set" do
        AuthSpecHelpers.with_env({
          "AWS_ENDPOINT_URL"          => "http://localhost:4566",
          "AWS_ENDPOINT_URL_DYNAMODB" => nil,
        } of String => String?) do
          AWS::DynamoDB::Client.resolve_endpoint(static_config("us-east-1")).url
            .should eq(URI.parse("http://localhost:4566"))
        end
      end

      it "config.endpoint_url threads through the S3 rule set" do
        # The override is the rule set's `Endpoint` built-in, not a bypass
        # (as boto3, Go and Rust do), so the rule set still vhosts against
        # it: `http://my-bucket.localhost:4566`.
        params = AWS::S3::Client::EndpointParams.new(bucket: "my-bucket")
        AWS::S3::Client.resolve_endpoint(
          static_config("us-east-1", endpoint_url: "http://localhost:4566"),
          params,
        ).url.should eq(URI.parse("http://my-bucket.localhost:4566"))
      end

      it "force_path_style preserves the override URL literally" do
        params = AWS::S3::Client::EndpointParams.new(bucket: "my-bucket")
        AWS::S3::Client.resolve_endpoint(
          static_config("us-east-1", endpoint_url: "http://localhost:4566", force_path_style: true),
          params,
        ).url.host.should eq("localhost")
      end

      it "normalizes hyphens to underscores in the per-service env var name" do
        # As the AWS CLI: `application-autoscaling` →
        # `AWS_ENDPOINT_URL_APPLICATION_AUTOSCALING`.
        AuthSpecHelpers.with_env({
          "AWS_ENDPOINT_URL_APPLICATION_AUTOSCALING" => "http://localhost:7777",
        } of String => String?) do
          url = AWS::EndpointResolver.resolve_endpoint_override(
            static_config("us-east-1"), "application-autoscaling",
          )
          url.should eq("http://localhost:7777")
        end
      end
    end

    # The variable derives from `sdkId` (uppercased, spaces and hyphens to
    # underscores, as the AWS CLI and Go's `normalizeEnv`), not from
    # `endpointPrefix`.
    describe "per-service env var name" do
      # Generated `Client.resolve_endpoint` passes the `sdkId`, not the module
      # name (which would give `..._APPLICATIONAUTOSCALING`).
      it "codegen'd Client.resolve_endpoint reads AWS_ENDPOINT_URL_APPLICATION_AUTO_SCALING (sdkId form)" do
        AuthSpecHelpers.with_env({"AWS_ENDPOINT_URL_APPLICATION_AUTO_SCALING" => "http://from-correct-env:9999"}) do
          result = AWS::ApplicationAutoScaling::Client.resolve_endpoint(static_config("us-east-1"))
          result.url.to_s.should eq("http://from-correct-env:9999")
        end
      end

      it "codegen'd Client.resolve_endpoint reads AWS_ENDPOINT_URL_CLOUDWATCH_LOGS (spacey sdkId)" do
        AuthSpecHelpers.with_env({"AWS_ENDPOINT_URL_CLOUDWATCH_LOGS" => "http://logs.mock:8000"}) do
          result = AWS::CloudWatchLogs::Client.resolve_endpoint(static_config("us-east-1"))
          result.url.to_s.should eq("http://logs.mock:8000")
        end
      end

      it "codegen'd Client.resolve_endpoint ignores the endpointPrefix-derived form" do
        AuthSpecHelpers.with_env({"AWS_ENDPOINT_URL_APPLICATION_AUTOSCALING" => "http://from-wrong-env:8888"}) do
          result = AWS::ApplicationAutoScaling::Client.resolve_endpoint(static_config("us-east-1"))
          result.url.host.should eq("application-autoscaling.us-east-1.amazonaws.com")
        end
      end
    end

    # An empty endpoint env var counts as unset (CI often cannot `unset`), as
    # in Go.
    describe "empty env vars" do
      it "treats AWS_ENDPOINT_URL=\"\" as unset and falls through to the rule set" do
        AuthSpecHelpers.with_env({"AWS_ENDPOINT_URL" => ""}) do
          AWS::DynamoDB::Client.resolve_endpoint(static_config("us-east-1")).url
            .should eq(URI.parse("https://dynamodb.us-east-1.amazonaws.com"))
        end
      end

      it "treats AWS_ENDPOINT_URL_<SERVICE>=\"\" as unset" do
        AuthSpecHelpers.with_env({"AWS_ENDPOINT_URL_DYNAMODB" => ""}) do
          AWS::DynamoDB::Client.resolve_endpoint(static_config("us-east-1")).url
            .should eq(URI.parse("https://dynamodb.us-east-1.amazonaws.com"))
        end
      end
    end
  end

  # The anchor `HostPools` builds its pools against, so every override source
  # must reach it: otherwise an `http://` override inherits the rule set's
  # `https` scheme and the pool attempts TLS against a plaintext port.
  describe "#resolve_base" do
    it "propagates a code-supplied http endpoint_url into the anchor scheme" do
      cfg = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: static_credentials,
        endpoint_url: "http://localhost:4566",
      )
      base = AWS::EndpointResolver.new("s3", sdk_id: "S3").resolve_base(cfg)
      base.scheme.should eq("http")
      base.host.should eq("localhost")
      base.port.should eq(4566)
    end

    it "propagates AWS_ENDPOINT_URL_<SDK_ID> env into the anchor" do
      AuthSpecHelpers.with_env({
        "AWS_ENDPOINT_URL_STS" => "http://sts.mock:9000",
      } of String => String?) do
        cfg = AWS::Config.new(
          region: "us-east-1",
          credentials_provider: static_credentials,
        )
        base = AWS::EndpointResolver.new("sts", sdk_id: "STS").resolve_base(cfg)
        base.to_s.should eq("http://sts.mock:9000")
      end
    end

    it "falls back to the partition template when nothing overrides" do
      AuthSpecHelpers.with_env({
        "AWS_ENDPOINT_URL"     => nil,
        "AWS_ENDPOINT_URL_S3"  => nil,
        "AWS_ENDPOINT_URL_STS" => nil,
      } of String => String?) do
        cfg = AWS::Config.new(
          region: "us-east-1",
          credentials_provider: static_credentials,
        )
        base = AWS::EndpointResolver.new("s3", sdk_id: "S3").resolve_base(cfg)
        base.scheme.should eq("https")
        base.host.should eq("s3.us-east-1.amazonaws.com")
      end
    end

    it "rejects a userinfo-carrying override on the anchor path" do
      # Rejected on the anchor path as on the dispatch path, so credentials
      # in a URL never reach the pool.
      cfg = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: static_credentials,
        endpoint_url: "https://AKID:secret@sts.example.com/",
      )
      expect_raises(AWS::Error, /must not include `user:password@`/) do
        AWS::EndpointResolver.new("sts", sdk_id: "STS").resolve_base(cfg)
      end
    end

    # ACM's rule set requires `ServiceType` and NeptuneGraph's `ApiType`, both
    # per-operation `staticContextParam`s absent at construction, so the base
    # URI comes from the partition; each request still resolves through the
    # rule set.
    describe "with op-required endpoint params" do
      it "derives ACM's base host from its endpoint prefix" do
        AWS::ACM::Client.new(base_config).@endpoint.host.should eq("acm.us-east-1.amazonaws.com")
      end

      it "derives NeptuneGraph's base host from its SDK id, since it has no endpoint prefix" do
        AWS::NeptuneGraph::Client.new(base_config).@endpoint.host.should eq("neptune-graph.us-east-1.amazonaws.com")
      end
    end
  end

  describe ".extract_auth_scheme" do
    # Per Smithy auth-scheme negotiation, the client picks the first
    # scheme it supports, falling through entries it can't satisfy.
    it "falls through a scheme it can't sign to the next" do
      schemes = [
        AWS::Endpoints::AuthScheme.new(name: "httpBearerAuth"),
        AWS::Endpoints::AuthScheme.new(name: "sigv4", signing_name: "sustainability", signing_region: "us-east-1"),
      ]
      AWS::EndpointResolver.extract_auth_scheme(schemes).should eq({"sigv4", "sustainability", "us-east-1"})
    end

    it "returns no override for an empty authSchemes list" do
      AWS::EndpointResolver.extract_auth_scheme([] of AWS::Endpoints::AuthScheme).should eq({nil, nil, nil})
    end

    it "uses a generic actionable message for other unsupported schemes" do
      schemes = [AWS::Endpoints::AuthScheme.new(name: "bedrock-2024-private")]
      expect_raises(AWS::UnsupportedAuthSchemeError, /file an issue/i) do
        AWS::EndpointResolver.extract_auth_scheme(schemes)
      end
    end
  end
end
