require "../../spec_helper"
require "../../support/stub_http"
require "./spec_helpers"
require "../../../src/aws-sdk/core/credentials_resolver"

describe AWS::CredentialsResolver do
  describe ".static" do
    it "constructs a StaticCredentials provider with the given keys" do
      provider = AWS::CredentialsResolver.static("AKIA_X", "secret-y", "session-z")
      provider.should be_a(AWS::Auth::StaticCredentials)
      provider.credentials.access_key_id.should eq("AKIA_X")
      provider.credentials.secret_access_key.should eq("secret-y")
      provider.credentials.session_token.should eq("session-z")
    end

    it "allows omitting the session token" do
      AWS::CredentialsResolver.static("AKIA_X", "secret").credentials.session_token.should be_nil
    end
  end

  describe ".profile" do
    it "returns SharedCredentials for a plain static profile" do
      creds = "[plain]\naws_access_key_id = AKIA_PLAIN\naws_secret_access_key = secret\n"
      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        provider = AWS::CredentialsResolver.profile("plain")
        provider.should be_a(AWS::Auth::SharedCredentials)
        provider.credentials.access_key_id.should eq("AKIA_PLAIN")
      end
    end

    # `profile(name)` applies the same malformed-profile validation as
    # `default_chain(profile: name)`.
    it "raises MalformedProfileError on static+role_arn (matches default_chain)" do
      creds = <<-INI
        [dev]
        aws_access_key_id = AKIA_STATIC
        aws_secret_access_key = static-secret
        role_arn = arn:aws:iam::123456789012:role/Target
        INI
      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        expect_raises(AWS::Auth::MalformedProfileError, /role_arn/) do
          AWS::CredentialsResolver.profile("dev")
        end
      end
    end

    it "raises MalformedProfileError when a `source_profile` target carries a stray `role_arn`" do
      # The `source_profile` recursion validates `role_arn` too; otherwise the
      # base's role hop is dropped and the outer AssumeRole signs with raw static keys.
      creds = <<-INI
        [base]
        aws_access_key_id = AKIA_BASE
        aws_secret_access_key = base-secret
        role_arn = arn:aws:iam::123456789012:role/StraySource

        [assume]
        source_profile = base
        role_arn = arn:aws:iam::123456789012:role/Target
        INI
      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        expect_raises(AWS::Auth::MalformedProfileError, /role_arn/) do
          AWS::CredentialsResolver.profile("assume")
        end
      end
    end

    it "propagates role_arn, region, and role_session_name from the profile to AssumeRole" do
      creds = <<-INI
        [base]
        aws_access_key_id = AKIA_BASE
        aws_secret_access_key = base-secret

        [assume]
        source_profile = base
        role_arn = arn:aws:iam::123456789012:role/Pinned
        region = eu-west-1
        role_session_name = pinned-session-from-profile
        INI

      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        provider = AWS::CredentialsResolver.profile("assume").as(AWS::Auth::AssumeRoleCredentials)
        provider.@role_arn.should eq("arn:aws:iam::123456789012:role/Pinned")
        provider.@region.should eq("eu-west-1")
        provider.@role_session_name.should eq("pinned-session-from-profile")
      end
    end

    it "keeps STS settings and the refresh callback scoped to the correct role in a chain" do
      config = <<-INI
        [profile target]
        role_arn = arn:aws:iam::123:role/Target
        source_profile = source
        ca_bundle = /target.pem
        ignore_configured_endpoint_urls = true

        [profile source]
        role_arn = arn:aws:iam::123:role/Source
        credential_process = /bin/echo "{}"
        region = eu-west-1
        ca_bundle = /source.pem
        duration_seconds = 1800
        INI
      AuthSpecHelpers.with_isolated_aws({
        "AWS_REGION"                          => nil,
        "AWS_DEFAULT_REGION"                  => nil,
        "AWS_CA_BUNDLE"                       => nil,
        "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS" => nil,
        "AWS_ENDPOINT_URL_STS"                => "https://sts.example.test",
      } of String => String?) do
        AuthSpecHelpers.with_aws_files(config: config) do
          callback = ->(_role : AWS::Auth::AssumeRoleCredentials) { nil }
          target = AWS::CredentialsResolver.profile("target", before_refresh: callback).as(AWS::Auth::AssumeRoleCredentials)
          source = target.@source_credential_provider.as(AWS::Auth::AssumeRoleCredentials)

          target.@before_refresh.should eq(callback)
          source.@before_refresh.should be_nil
          target.@region.should eq("eu-west-1")
          target.@sts_endpoint_url.should be_nil
          source.@sts_endpoint_url.should eq("https://sts.example.test")
          source.@ca_bundle.should eq("/target.pem")
          source.duration.should eq(30.minutes)
        end
      end
    end

    # Env `AWS_REGION` beats profile `region` for the AssumeRole STS call,
    # so it goes to the same region as every other request in the process.
    it "resolves AssumeRole region with AWS_REGION winning over profile region" do
      creds = <<-INI
        [base]
        aws_access_key_id = AKIA_BASE
        aws_secret_access_key = base-secret

        [assume]
        source_profile = base
        role_arn = arn:aws:iam::123456789012:role/Pinned
        region = us-east-1
        INI

      AuthSpecHelpers.with_isolated_aws({"AWS_REGION" => "eu-west-1"}, credentials: creds) do
        provider = AWS::CredentialsResolver.profile("assume").as(AWS::Auth::AssumeRoleCredentials)
        provider.@region.should eq("eu-west-1")
      end
    end

    it "routes the canonical modern SSO shape (sso_session + sso_account_id) to SSOCredentials" do
      # Modern SSO needs `sso_session` plus `sso_account_id`/`sso_role_name`; the
      # multi-source check counts these as one source, not two.
      cfg = <<-INI
        [sso-session my-org]
        sso_start_url = https://example.awsapps.com/start
        sso_region = us-east-1

        [profile sso-modern]
        sso_session = my-org
        sso_account_id = 123456789012
        sso_role_name = TestRole
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        provider = AWS::CredentialsResolver.profile("sso-modern")
        provider.should be_a(AWS::Auth::SSOCredentials)
      end
    end

    it "routes a partial-legacy SSO profile (no sso_account_id) to SSOCredentials so the typed missing-field error surfaces" do
      # Partial SSO keys count as credential intent, so the profile reaches
      # `SSOCredentials`, which raises `ProfileMissingFieldError` naming the
      # missing field instead of a generic missing-`aws_access_key_id` error.
      cfg = <<-INI
        [profile sso-partial]
        sso_start_url = https://example.awsapps.com/start
        sso_region = us-east-1
        sso_role_name = TestRole
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        ex = expect_raises(AWS::Auth::ProfileMissingFieldError) do
          AWS::CredentialsResolver.profile("sso-partial")
        end
        ex.field.should eq("sso_account_id")
      end
    end

    it "legacy SSO profile with no sso_session and no role/account raises the missing-field error, not the bearer-only marker" do
      # The bearer-only carve-out requires `sso_session`. Without it this is a
      # partially configured SigV4 SSO profile (as Go's
      # `validateLegacySSOConfiguration` treats it), not an unsigned client.
      cfg = <<-INI
        [profile legacy-partial]
        sso_start_url = https://example.awsapps.com/start
        sso_region = us-east-1
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        ex = expect_raises(AWS::Auth::ProfileMissingFieldError) do
          AWS::CredentialsResolver.profile("legacy-partial")
        end
        ex.field.should eq("sso_role_name")
      end
    end

    it "bearer-only SSO profile (sso_session with no role/account) routes to BearerOnlyProfileCredentials" do
      # Bearer-only profiles (e.g. CodeCatalyst) have no role/account to
      # exchange the token for. The marker fills the credentials slot and raises
      # a named-profile error on `.credentials`, instead of `AnonymousCredentials`
      # sending SigV4 requests unsigned.
      cfg = <<-INI
        [profile bearer-only]
        region = us-east-1
        sso_session = my-session

        [sso-session my-session]
        sso_start_url = https://example.awsapps.com/start
        sso_region = us-east-1
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        provider = AWS::CredentialsResolver.profile("bearer-only")
        provider.should be_a(AWS::Auth::BearerOnlyProfileCredentials)
        provider.anonymous?.should be_false
        ex = expect_raises(AWS::Error, /bearer-only SSO profile/) do
          provider.credentials
        end
        ex.message.not_nil!.should contain("\"bearer-only\"")
      end
    end

    it "raises ProfileNotFoundError when the profile doesn't exist" do
      AuthSpecHelpers.with_isolated_aws(credentials: "[default]\naws_access_key_id = x\naws_secret_access_key = y\n") do
        expect_raises(AWS::Auth::ProfileNotFoundError, "missing") do
          AWS::CredentialsResolver.profile("missing")
        end
      end
    end

    describe "login_session profile" do
      # `login_session` (cached by `aws login`) is recognized but not implemented:
      # an explicit pin raises a typed error, and `default_chain` does not fall
      # through to ECS / EC2 metadata.
      it "raises LoginSessionNotSupportedError on explicit .profile pin" do
        creds = <<-INI
          [dev]
          login_session = arn:aws:sso::123:token/foo
          INI
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          err = expect_raises(AWS::Auth::LoginSessionNotSupportedError) do
            AWS::CredentialsResolver.profile("dev")
          end
          err.profile.should eq("dev")
          err.session_arn.should eq("arn:aws:sso::123:token/foo")
        end
      end
    end

    describe "AssumeRole profile-field threading" do
      it "accepts a duration_seconds of 900, the STS minimum, and rejects anything below" do
        # STS would answer a lower value with an opaque `ValidationError`.
        profile = ->(seconds : Int32) {
          <<-INI
            [base]
            aws_access_key_id = AKIA_BASE
            aws_secret_access_key = base-secret

            [timed]
            source_profile = base
            role_arn = arn:aws:iam::123:role/Whatever
            duration_seconds = #{seconds}
            INI
        }

        {-3600, 0, 899}.each do |seconds|
          AuthSpecHelpers.with_isolated_aws(credentials: profile.call(seconds)) do
            ex = expect_raises(::AWS::Error, /must be at least 900/) do
              AWS::CredentialsResolver.profile("timed")
            end
            ex.message.not_nil!.should contain("\"timed\"")
            ex.message.not_nil!.should contain("\"#{seconds}\"")
          end
        end

        AuthSpecHelpers.with_isolated_aws(credentials: profile.call(900)) do
          AWS::CredentialsResolver.profile("timed").as(AWS::Auth::AssumeRoleCredentials).duration.should eq(15.minutes)
        end
      end

      it "raises a typed AWS::Error naming the profile + bad value when duration_seconds is unparseable" do
        creds = <<-INI
          [base]
          aws_access_key_id = AKIA_BASE
          aws_secret_access_key = base-secret

          [bad-duration]
          source_profile = base
          role_arn = arn:aws:iam::123:role/Whatever
          duration_seconds = forever
          INI

        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          ex = expect_raises(::AWS::Error, /duration_seconds = "forever"/) do
            AWS::CredentialsResolver.profile("bad-duration")
          end
          ex.message.not_nil!.should contain("\"bad-duration\"")
          ex.message.not_nil!.should contain("not a valid integer")
        end
      end

      it "threads mfa_serial and duration_seconds from the profile" do
        creds = <<-INI
          [base]
          aws_access_key_id = AKIA_BASE
          aws_secret_access_key = base-secret

          [mfa-role]
          source_profile = base
          role_arn = arn:aws:iam::123:role/MfaGuarded
          mfa_serial = arn:aws:iam::123:mfa/alice
          duration_seconds = 7200
          INI

        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          provider = AWS::CredentialsResolver.profile("mfa-role").as(AWS::Auth::AssumeRoleCredentials)
          provider.@mfa_serial.should eq("arn:aws:iam::123:mfa/alice")
          provider.duration.should eq(7200.seconds)
        end
      end

      it "treats a blank `region = ` in the profile as absent" do
        creds = <<-INI
          [base]
          aws_access_key_id = AKIA_BASE
          aws_secret_access_key = base-secret

          [assume-blank-region]
          source_profile = base
          role_arn = arn:aws-cn:iam::123:role/Pinned
          region =
          INI

        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          provider = AWS::CredentialsResolver.profile("assume-blank-region").as(AWS::Auth::AssumeRoleCredentials)
          # The role ARN's partition decides next.
          provider.@region.should eq("cn-north-1")
        end
      end

      it "takes the STS endpoint from the profile's sts block, then its services section, then its endpoint_url" do
        cfg = <<-INI
          [profile base]
          aws_access_key_id = AKIA_BASE
          aws_secret_access_key = base-secret

          [profile nested]
          source_profile = base
          role_arn = arn:aws:iam::123:role/T
          endpoint_url = https://generic.example
          services = local
          sts =
            endpoint_url = https://nested.example

          [profile via-services]
          source_profile = base
          role_arn = arn:aws:iam::123:role/T
          endpoint_url = https://generic.example
          services = local

          [profile generic]
          source_profile = base
          role_arn = arn:aws:iam::123:role/T
          endpoint_url = https://generic.example

          [services local]
          sts =
            endpoint_url = https://services.example
          INI

        AuthSpecHelpers.with_isolated_aws(config: cfg) do
          {
            "nested"       => "https://nested.example",
            "via-services" => "https://services.example",
            "generic"      => "https://generic.example",
          }.each do |name, url|
            AWS::CredentialsResolver.profile(name).as(AWS::Auth::AssumeRoleCredentials).@sts_endpoint_url.should eq(url)
          end
        end
      end

      it "honors AWS_DEFAULT_REGION as a fallback alongside AWS_REGION" do
        creds = <<-INI
          [base]
          aws_access_key_id = AKIA_BASE
          aws_secret_access_key = base-secret

          [assume-no-region]
          source_profile = base
          role_arn = arn:aws:iam::123:role/Pinned
          INI

        AuthSpecHelpers.with_isolated_aws({"AWS_REGION" => nil, "AWS_DEFAULT_REGION" => "ap-southeast-1"} of String => String?) do
          AuthSpecHelpers.with_aws_files(credentials: creds) do
            provider = AWS::CredentialsResolver.profile("assume-no-region").as(AWS::Auth::AssumeRoleCredentials)
            provider.@region.should eq("ap-southeast-1")
          end
        end
      end

      it "raises typed ProfileChainCycleError on profile loop" do
        creds = <<-INI
          [a]
          source_profile = b
          role_arn = arn:aws:iam::1:role/A

          [b]
          source_profile = a
          role_arn = arn:aws:iam::1:role/B
          INI

        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          ex = expect_raises(AWS::Auth::ProfileChainCycleError) do
            AWS::CredentialsResolver.profile("a")
          end
          ex.profile.should eq("a")
          ex.visited.should contain("a")
          ex.visited.should contain("b")
          ex.is_a?(AWS::Error).should be_true
        end
      end

      it "wires `credential_source = Environment` into an AssumeRoleCredentials whose source reads env vars" do
        cfg = <<-INI
          [profile pipeline-target]
          role_arn = arn:aws:iam::123:role/PipelineTarget
          credential_source = Environment
          external_id = pipeline-deputy
          region = eu-west-1
          INI

        AuthSpecHelpers.with_isolated_aws({
          "AWS_ACCESS_KEY_ID"     => "AKIDPIPELINE",
          "AWS_SECRET_ACCESS_KEY" => "secret-pipeline",
        }) do
          AuthSpecHelpers.with_aws_files(config: cfg) do
            provider = AWS::CredentialsResolver.profile("pipeline-target").as(AWS::Auth::AssumeRoleCredentials)
            provider.@role_arn.should eq("arn:aws:iam::123:role/PipelineTarget")
            provider.@external_id.should eq("pipeline-deputy")
            provider.@region.should eq("eu-west-1")
            provider.@source_credential_provider.should be_a(AWS::Auth::EnvCredentials)
          end
        end
      end

      it "wires `credential_source = EcsContainer` into an AssumeRoleCredentials backed by ECSCredentials" do
        cfg = <<-INI
          [profile ecs-target]
          role_arn = arn:aws:iam::123:role/EcsTarget
          credential_source = EcsContainer
          INI

        AuthSpecHelpers.with_isolated_aws({"AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/creds"}) do
          AuthSpecHelpers.with_aws_files(config: cfg) do
            provider = AWS::CredentialsResolver.profile("ecs-target").as(AWS::Auth::AssumeRoleCredentials)
            provider.@source_credential_provider.should be_a(AWS::Auth::ECSCredentials)
          end
        end
      end

      it "wires `credential_source = Ec2InstanceMetadata` with the IMDS settings of that profile, not AWS_PROFILE" do
        cfg = <<-INI
          [profile ec2-target]
          role_arn = arn:aws:iam::123:role/Ec2Target
          credential_source = Ec2InstanceMetadata
          ec2_metadata_service_endpoint = http://target-imds.example

          [profile ambient]
          ec2_metadata_service_endpoint = http://ambient-imds.example
          INI

        AuthSpecHelpers.with_isolated_aws({"AWS_PROFILE" => "ambient", "AWS_EC2_METADATA_DISABLED" => nil}, config: cfg) do
          provider = AWS::CredentialsResolver.profile("ec2-target").as(AWS::Auth::AssumeRoleCredentials)
          source = provider.@source_credential_provider.as(AWS::Auth::EC2Credentials)
          source.@imds_base.host.should eq("target-imds.example")
        end
      end

      # `AWS_EC2_METADATA_DISABLED=true` also applies to the profile-driven
      # `credential_source = Ec2InstanceMetadata` path.
      it "rejects `credential_source = Ec2InstanceMetadata` when AWS_EC2_METADATA_DISABLED=true" do
        cfg = <<-INI
          [profile pin]
          role_arn = arn:aws:iam::123:role/Whatever
          credential_source = Ec2InstanceMetadata
          INI

        AuthSpecHelpers.with_isolated_aws(config: cfg) do
          AuthSpecHelpers.with_env({
            "AWS_EC2_METADATA_DISABLED" => "true",
          } of String => String?) do
            expect_raises(::AWS::Error, /AWS_EC2_METADATA_DISABLED/) do
              AWS::CredentialsResolver.profile("pin")
            end
          end
        end
      end

      it "rejects an unknown `credential_source` value with a typed error naming the valid set" do
        # Boto3 / AWS CLI accept exactly three case-sensitive values.
        cfg = <<-INI
          [profile bad]
          role_arn = arn:aws:iam::123:role/Whatever
          credential_source = environment
          INI

        AuthSpecHelpers.with_isolated_aws(config: cfg) do
          ex = expect_raises(::AWS::Error, /Environment.*Ec2InstanceMetadata.*EcsContainer/) do
            AWS::CredentialsResolver.profile("bad")
          end
          ex.message.not_nil!.should contain("\"environment\"")
        end
      end
    end

    it "raises ProfileMissingFieldError when source_profile is set but role_arn is missing" do
      # The target's missing role_arn takes precedence over a missing source.
      creds = <<-INI
        [chained]
        source_profile = missing
        INI
      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        ex = expect_raises(AWS::Auth::ProfileMissingFieldError) do
          AWS::CredentialsResolver.profile("chained")
        end
        ex.field.should eq("role_arn")
        ex.message.not_nil!.should contain("chained")
      end
    end

    it "raises ProfileMissingFieldError when credential_source is set but role_arn is missing" do
      creds = <<-INI
        [solo]
        credential_source = Environment
        INI
      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        ex = expect_raises(AWS::Auth::ProfileMissingFieldError) do
          AWS::CredentialsResolver.profile("solo")
        end
        ex.field.should eq("role_arn")
      end
    end

    describe "profile with static keys + SSO keys resolves the static keys" do
      # Tools like `yawsso` and `aws configure export-credentials` write static
      # keys under the same profile name as an SSO config. Static keys win, as in
      # Go (static + SSO is outside `validateCredentialType`'s exclusivity set).
      it "returns SharedCredentials from the static keys when sso_* is also present" do
        config_ini = <<-INI
          [profile synced]
          sso_start_url = https://d-123.awsapps.com/start
          sso_region = us-east-1
          sso_account_id = 111122223333
          sso_role_name = ReadOnly
          INI
        creds_ini = <<-INI
          [synced]
          aws_access_key_id = ASIAEXAMPLE
          aws_secret_access_key = secret-synced
          aws_session_token = token-synced
          INI
        AuthSpecHelpers.with_isolated_aws(credentials: creds_ini, config: config_ini) do
          provider = AWS::CredentialsResolver.profile("synced")
          provider.should be_a(AWS::Auth::SharedCredentials)
          provider.credentials.access_key_id.should eq("ASIAEXAMPLE")
          provider.credentials.secret_access_key.should eq("secret-synced")
          provider.credentials.session_token.should eq("token-synced")
        end
      end
    end

    # Inline static keys + `source_profile = <self>` + `role_arn` is a
    # Go-supported shape: the inline keys are the source identity, not a
    # second source.
    describe "same-profile static creds + source_profile = <self>" do
      it "accepts the self-reference and wraps in AssumeRoleCredentials" do
        creds = <<-INI
          [chained]
          aws_access_key_id = AKID_BASE
          aws_secret_access_key = SK_BASE
          source_profile = chained
          role_arn = arn:aws:iam::123:role/Target
          region = us-west-2
          INI
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          AuthSpecHelpers.with_env({"AWS_REGION" => "us-west-2"} of String => String?) do
            provider = AWS::CredentialsResolver.profile("chained").as(AWS::Auth::AssumeRoleCredentials)
            provider.@role_arn.should eq("arn:aws:iam::123:role/Target")
            source = provider.@source_credential_provider.as(AWS::Auth::SharedCredentials)
            source.credentials.access_key_id.should eq("AKID_BASE")
            source.credentials.secret_access_key.should eq("SK_BASE")
          end
        end
      end

      it "resolves source_profile → elsewhere and ignores the inline static creds" do
        # Static keys are outside Go's role-source exclusivity set: with
        # `source_profile` pointing elsewhere, the inline keys are unused.
        creds = <<-INI
          [chained]
          aws_access_key_id = AKID_INLINE
          aws_secret_access_key = SK_INLINE
          source_profile = elsewhere
          role_arn = arn:aws:iam::123:role/Target

          [elsewhere]
          aws_access_key_id = AKID_ELSEWHERE
          aws_secret_access_key = SK_ELSEWHERE
          INI
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          AuthSpecHelpers.with_env({"AWS_REGION" => "us-west-2"} of String => String?) do
            provider = AWS::CredentialsResolver.profile("chained").as(AWS::Auth::AssumeRoleCredentials)
            source = provider.@source_credential_provider.as(AWS::Auth::SharedCredentials)
            source.credentials.access_key_id.should eq("AKID_ELSEWHERE")
          end
        end
      end
    end

    # `credential_process + role_arn` uses the process as the source identity
    # for AssumeRole, like `source_profile + role_arn`. Go wraps it too.
    describe "credential_process + role_arn wraps in AssumeRole" do
      it "wraps process credentials in AssumeRoleCredentials when role_arn is present" do
        creds = <<-INI
          [chained]
          credential_process = /bin/echo "{}"
          role_arn = arn:aws:iam::000:role/Target
          region = us-west-2
          INI
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          AuthSpecHelpers.with_env({
            "AWS_REGION" => "us-west-2",
          } of String => String?) do
            provider = AWS::CredentialsResolver.profile("chained").as(AWS::Auth::AssumeRoleCredentials)
            provider.@role_arn.should eq("arn:aws:iam::000:role/Target")
            provider.@source_credential_provider.should be_a(AWS::Auth::ProcessCredentials)
          end
        end
      end

      it "routes to static keys when a merged profile carries both static and credential_process (matches Go/botocore)" do
        # Merged profile (static keys from a recent SSO login + `credential_process`):
        # Go's `resolveCredsFromProfile` and botocore both prefer static.
        creds = <<-INI
          [merged]
          aws_access_key_id = AKIAEXAMPLE
          aws_secret_access_key = secret
          aws_session_token = tok
          credential_process = /bin/echo "{}"
          INI
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          AuthSpecHelpers.with_env({
            "AWS_REGION" => "us-east-1",
          } of String => String?) do
            provider = AWS::CredentialsResolver.profile("merged")
            provider.should be_a(AWS::Auth::SharedCredentials)
            provider.credentials.access_key_id.should eq("AKIAEXAMPLE")
            provider.credentials.session_token.should eq("tok")
          end
        end
      end

      it "routes to SSO when a merged profile carries both SSO and credential_process (matches Go/botocore)" do
        # Go's `resolveCredsFromProfile` and botocore check SSO before
        # `credential_process`.
        creds = <<-INI
          [both]
          sso_start_url = https://example.awsapps.com/start
          sso_region = us-east-1
          sso_account_id = 000000000000
          sso_role_name = Reader
          credential_process = /bin/echo "{}"
          INI
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          AuthSpecHelpers.with_env({
            "AWS_REGION" => "us-east-1",
          } of String => String?) do
            provider = AWS::CredentialsResolver.profile("both")
            provider.should be_a(AWS::Auth::SSOCredentials)
          end
        end
      end
    end

    # Profile-driven `AssumeRoleCredentials` / `WebIdentityCredentials` infer
    # the default region from the role ARN's partition (as the env path does),
    # so `aws-cn`, `aws-us-gov`, and `aws-iso*` roles don't sign for us-east-1.
    describe "role region from the ARN's partition" do
      it "aws-cn role ARN with no explicit region → cn-north-1" do
        creds = <<-INI
          [chained]
          aws_access_key_id = AKID_BASE
          aws_secret_access_key = SK_BASE
          source_profile = chained
          role_arn = arn:aws-cn:iam::123:role/T
          INI
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          provider = AWS::CredentialsResolver.profile("chained").as(AWS::Auth::AssumeRoleCredentials)
          provider.@region.should eq("cn-north-1")
        end
      end

      it "explicit profile region still wins over ARN-partition inference" do
        creds = <<-INI
          [chained]
          aws_access_key_id = AKID_BASE
          aws_secret_access_key = SK_BASE
          source_profile = chained
          role_arn = arn:aws-cn:iam::123:role/T
          region = cn-northwest-1
          INI
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          provider = AWS::CredentialsResolver.profile("chained").as(AWS::Auth::AssumeRoleCredentials)
          provider.@region.should eq("cn-northwest-1")
        end
      end

      it "aws-partition role ARN preserves the us-east-1 fallback" do
        creds = <<-INI
          [chained]
          aws_access_key_id = AKID_BASE
          aws_secret_access_key = SK_BASE
          source_profile = chained
          role_arn = arn:aws:iam::123:role/T
          INI
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          provider = AWS::CredentialsResolver.profile("chained").as(AWS::Auth::AssumeRoleCredentials)
          provider.@region.should eq("us-east-1")
        end
      end
    end
  end

  describe ".default_chain" do
    it "returns EnvCredentials when env vars are set (env wins over profile)" do
      creds = "[default]\naws_access_key_id = AKIA_PROFILE\naws_secret_access_key = profile-secret\n"
      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        AuthSpecHelpers.with_env({
          "AWS_ACCESS_KEY_ID"     => "AKIA_FROM_ENV",
          "AWS_SECRET_ACCESS_KEY" => "env-secret",
        } of String => String?) do
          provider = AWS::CredentialsResolver.default_chain
          provider.credentials.access_key_id.should eq("AKIA_FROM_ENV")
        end
      end
    end

    it "falls through to shared profile when env vars are absent" do
      creds = "[default]\naws_access_key_id = AKIA_PROFILE\naws_secret_access_key = profile-secret\n"
      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        AuthSpecHelpers.with_env({
          "AWS_EC2_METADATA_DISABLED" => "true",
        } of String => String?) do
          provider = AWS::CredentialsResolver.default_chain
          provider.credentials.access_key_id.should eq("AKIA_PROFILE")
        end
      end
    end

    it "honors AWS_PROFILE when the caller doesn't pass an explicit profile" do
      creds = <<-INI
        [default]
        aws_access_key_id = AKIA_DEFAULT
        aws_secret_access_key = default-secret

        [prod]
        aws_access_key_id = AKIA_PROD
        aws_secret_access_key = prod-secret
        INI

      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        AuthSpecHelpers.with_env({
          "AWS_PROFILE"               => "prod",
          "AWS_EC2_METADATA_DISABLED" => "true",
        } of String => String?) do
          AWS::CredentialsResolver.default_chain.credentials.access_key_id.should eq("AKIA_PROD")
        end
      end
    end

    it "explicit `profile` arg overrides AWS_PROFILE" do
      creds = <<-INI
        [default]
        aws_access_key_id = AKIA_DEFAULT
        aws_secret_access_key = default-secret

        [prod]
        aws_access_key_id = AKIA_PROD
        aws_secret_access_key = prod-secret

        [staging]
        aws_access_key_id = AKIA_STAGING
        aws_secret_access_key = staging-secret
        INI

      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        AuthSpecHelpers.with_env({
          "AWS_PROFILE"               => "prod",
          "AWS_EC2_METADATA_DISABLED" => "true",
        } of String => String?) do
          AWS::CredentialsResolver.default_chain("staging").credentials.access_key_id.should eq("AKIA_STAGING")
        end
      end
    end

    it "returns the not-found marker, deferring the error to first signing, when nothing resolves" do
      # The chain does not raise when nothing resolves: unsigned or bearer-only
      # clients must still build a Config. The error comes on first signing.
      AuthSpecHelpers.with_isolated_aws do
        provider = AWS::CredentialsResolver.default_chain.as(AWS::Auth::UnresolvedCredentials)
        # Not anonymous: an unsigned request would fail with an opaque 403.
        provider.anonymous?.should be_false

        # An absent provider is not a cause; attaching one would make an
        # unconfigured machine look like a broken metadata endpoint.
        provider.failures.should be_empty
        error = expect_raises(AWS::Auth::CredentialsNotFoundError) { provider.credentials }
        error.cause.should be_nil
      end
    end

    it "threads a reachable-but-broken IMDS through the chain into the marker" do
      # Checks that the chain passes its failure accumulator to
      # `EC2Credentials.resolve`, so the marker can report the IMDS error.
      AuthSpecHelpers.with_isolated_aws({
        # IMDS must be reachable and answer with an error status.
        "AWS_EC2_METADATA_DISABLED"    => nil,
        "AWS_EC2_METADATA_V1_DISABLED" => "true",
      }) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 500, body: "")

          marker = AWS::CredentialsResolver.default_chain.as(AWS::Auth::UnresolvedCredentials)
          marker.failures.size.should eq(1)
          marker.failures.first.should be_a(AWS::Auth::IMDSv2UnavailableError)

          error = expect_raises(AWS::Auth::CredentialsNotFoundError, /IMDSv2/) { marker.credentials }
          error.cause.should be_a(AWS::Auth::IMDSv2UnavailableError)
        end
      end
    end

    it "treats a region-only [default] profile as not-a-credentials-profile and falls through" do
      # A region-only `[default]` (common on EC2 hosts) has no credential intent,
      # so the chain continues to ECS/IMDS instead of raising.
      cfg = <<-INI
        [default]
        region = us-west-2
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        AWS::CredentialsResolver.default_chain.should be_a(AWS::Auth::UnresolvedCredentials)
      end
    end

    # `AWS_PROFILE=""` is treated as unset, not as a profile named "".
    it "treats AWS_PROFILE=\"\" as unset, defaulting to `default`" do
      creds = <<-INI
        [default]
        aws_access_key_id = AKID_default
        aws_secret_access_key = SK_default
        INI
      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        AuthSpecHelpers.with_env({
          "AWS_REGION"  => "us-east-1",
          "AWS_PROFILE" => "",
        } of String => String?) do
          AWS::CredentialsResolver.default_chain.credentials.access_key_id.should eq("AKID_default")
        end
      end
    end

    it "an explicit `profile:` argument suppresses env-driven web identity" do
      # On an IRSA pod, naming a profile must not resolve to the pod's role.
      # Matches boto3's `disable_env_vars` behavior.
      creds = <<-INI
        [prod]
        aws_access_key_id = AKIA_PROD
        aws_secret_access_key = prod-secret
        INI
      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        AuthSpecHelpers.with_env({
          "AWS_WEB_IDENTITY_TOKEN_FILE" => "/var/run/secrets/wi-token",
          "AWS_ROLE_ARN"                => "arn:aws:iam::123456789012:role/IRSA",
        } of String => String?) do
          provider = AWS::CredentialsResolver.default_chain(profile: "prod")
          provider.should be_a(AWS::Auth::SharedCredentials)
          provider.credentials.access_key_id.should eq("AKIA_PROD")
        end
      end
    end

    it "without an explicit profile, env-driven web identity still resolves" do
      AuthSpecHelpers.with_isolated_aws(credentials: "") do
        AuthSpecHelpers.with_env({
          "AWS_WEB_IDENTITY_TOKEN_FILE" => "/var/run/secrets/wi-token",
          "AWS_ROLE_ARN"                => "arn:aws:iam::123456789012:role/IRSA",
        } of String => String?) do
          provider = AWS::CredentialsResolver.default_chain
          provider.should be_a(AWS::Auth::WebIdentityCredentials)
        end
      end
    end

    # File-driven web identity, as boto3 and the Go and Java v2 SDKs support.
    it "dispatches `web_identity_token_file + role_arn` profile to WebIdentityCredentials" do
      creds = <<-INI
        [default]
        role_arn = arn:aws:iam::123456789012:role/WI
        web_identity_token_file = /var/run/secrets/wi-token
        role_session_name = wi-session
        region = ap-south-1
        INI
      AuthSpecHelpers.with_isolated_aws(credentials: creds) do
        provider = AWS::CredentialsResolver.default_chain.as(AWS::Auth::WebIdentityCredentials)
        provider.@role_arn.should eq("arn:aws:iam::123456789012:role/WI")
        provider.@token_file.should eq("/var/run/secrets/wi-token")
        provider.@role_session_name.should eq("wi-session")
        provider.@region.should eq("ap-south-1")
      end
    end

    # A selected profile (explicit name, `AWS_PROFILE`, or `AWS_DEFAULT_PROFILE`)
    # that doesn't exist raises instead of falling through to instance/task
    # metadata. The implicit "default" still falls through. Go does the same.
    describe "selected missing profile" do
      it "raises ProfileNotFoundError when an explicit programmatic profile is missing" do
        AuthSpecHelpers.with_isolated_aws(credentials: "[default]\naws_access_key_id = a\naws_secret_access_key = b\n") do
          AuthSpecHelpers.with_env({
            "AWS_REGION" => "us-east-1",
          } of String => String?) do
            expect_raises(AWS::Auth::ProfileNotFoundError, /typo/) do
              AWS::CredentialsResolver.default_chain(profile: "typo")
            end
          end
        end
      end

      it "raises ProfileNotFoundError when AWS_PROFILE names a missing profile" do
        AuthSpecHelpers.with_isolated_aws(credentials: "[default]\naws_access_key_id = a\naws_secret_access_key = b\n") do
          AuthSpecHelpers.with_env({
            "AWS_REGION"  => "us-east-1",
            "AWS_PROFILE" => "missing-prod",
          } of String => String?) do
            expect_raises(AWS::Auth::ProfileNotFoundError, /missing-prod/) do
              AWS::CredentialsResolver.default_chain
            end
          end
        end
      end
    end

    # A half-configured profile raises rather than falling through, which would
    # sign with the instance identity instead.
    describe "partial credential profiles" do
      it "raises MalformedProfileError when only aws_secret_access_key is present" do
        creds = "[default]\naws_secret_access_key = SECRET_ONLY\n"
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          AuthSpecHelpers.with_env({
            "AWS_REGION" => "us-east-1",
          } of String => String?) do
            expect_raises(AWS::Auth::MalformedProfileError, /aws_secret_access_key/) do
              AWS::CredentialsResolver.default_chain
            end
          end
        end
      end

      it "raises MalformedProfileError on web_identity_token_file without role_arn" do
        creds = "[default]\nweb_identity_token_file = /tmp/never-read\n"
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          AuthSpecHelpers.with_env({
            "AWS_REGION" => "us-east-1",
          } of String => String?) do
            expect_raises(AWS::Auth::MalformedProfileError, /role_arn/) do
              AWS::CredentialsResolver.default_chain
            end
          end
        end
      end

      # `role_arn` is only legal next to `source_profile`, `credential_source`,
      # `credential_process`, or `web_identity_token_file`. Like Ruby, any other
      # shape raises at construction.

      {
        "role_arn is the only credential field"   => "",
        "static credentials sit next to role_arn" => "aws_access_key_id = AKIA_STATIC\naws_secret_access_key = STATIC_SECRET",
        "SSO sits next to role_arn"               => "sso_session = my-sso\nsso_account_id = 111122223333\nsso_role_name = ViewOnly",
      }.each do |shape, keys|
        it "raises MalformedProfileError when #{shape}" do
          creds = "[default]\nrole_arn = arn:aws:iam::123:role/Target\n#{keys}\n"
          AuthSpecHelpers.with_isolated_aws(credentials: creds) do
            expect_raises(AWS::Auth::MalformedProfileError, /`role_arn` requires one of/) do
              AWS::CredentialsResolver.default_chain
            end
          end
        end
      end
    end

    # A profile mixing credential sources is ambiguous and is refused rather
    # than resolved by priority order.
    describe "multi-source profile rejection" do
      it "raises MultiSourceProfileError when source_profile + credential_process coexist" do
        creds = <<-INI
          [default]
          source_profile = base
          role_arn = arn:aws:iam::000:role/Target
          credential_process = /bin/true
          [base]
          aws_access_key_id = AKID_BASE
          aws_secret_access_key = SK_BASE
          INI
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          AuthSpecHelpers.with_env({
            "AWS_REGION" => "us-east-1",
          } of String => String?) do
            expect_raises(AWS::Auth::MultiSourceProfileError, /conflicting credential sources/) do
              AWS::CredentialsResolver.default_chain
            end
          end
        end
      end

      it "allows web_identity_token_file + sso_session to coexist and dispatches to WebIdentity" do
        # Go's `validateCredentialType` enforces exclusivity only among the four
        # role-source keys. Web identity + SSO (e.g. an IRSA pod config that also
        # has a developer's SSO stanza) resolves to the role source.
        creds = <<-INI
          [default]
          web_identity_token_file = /tmp/token
          role_arn = arn:aws:iam::000:role/T
          sso_session = my-session
          INI
        AuthSpecHelpers.with_isolated_aws(credentials: creds) do
          AuthSpecHelpers.with_env({
            "AWS_REGION" => "us-east-1",
          } of String => String?) do
            provider = AWS::CredentialsResolver.default_chain
            provider.should be_a(AWS::Auth::WebIdentityCredentials)
          end
        end
      end
    end

    it "default_chain: a complete SSO profile wins over container credentials" do
      # Legacy shape: `sso_start_url` / `sso_region` on the profile itself.
      cfg = <<-INI
        [default]
        sso_start_url = https://example.awsapps.com/start
        sso_region = us-east-1
        sso_account_id = 123456789012
        sso_role_name = TestRole
        INI

      AuthSpecHelpers.with_isolated_aws({"AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/creds"}, config: cfg) do
        AWS::CredentialsResolver.default_chain.should be_a(AWS::Auth::SSOCredentials)
      end
    end

    it "default_chain: bearer-only SSO profile does NOT pre-empt ECS / IMDS" do
      # A leftover `sso_session` in a container image must not shadow the
      # container's identity. Asserted by making a container source available and
      # checking it wins: the chain's tail would produce a marker either way.
      cfg = <<-INI
        [default]
        region = us-east-1
        sso_session = my-session

        [sso-session my-session]
        sso_start_url = https://example.awsapps.com/start
        sso_region = us-east-1
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        AuthSpecHelpers.with_env({
          "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/task-guid",
          "AWS_EC2_METADATA_DISABLED"              => "true",
        } of String => String?) do
          AWS::CredentialsResolver.default_chain.should be_a(AWS::Auth::ECSCredentials)
        end
      end
    end

    it "default_chain: names a bearer-only profile once the chain runs dry" do
      # With nothing to defer to, the chain names the bearer-only profile, as
      # `Config.for_profile` does for the same profile.
      cfg = <<-INI
        [default]
        region = us-east-1
        sso_session = my-session

        [sso-session my-session]
        sso_start_url = https://example.awsapps.com/start
        sso_region = us-east-1
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        AuthSpecHelpers.with_env({
          "AWS_EC2_METADATA_DISABLED" => "true",
        } of String => String?) do
          provider = AWS::CredentialsResolver.default_chain
          provider.should be_a(AWS::Auth::BearerOnlyProfileCredentials)
          expect_raises(AWS::Error, /bearer-only SSO profile/) { provider.credentials }
        end
      end
    end

    it "default_chain: a SELECTED bearer-only profile is not replaced by container identity" do
      # The implicit-default walk skips bearer-only profiles, but a profile the
      # caller named is never replaced by the host's identity.
      cfg = <<-INI
        [profile bearer-only]
        region = us-east-1
        sso_session = my-session

        [sso-session my-session]
        sso_start_url = https://example.awsapps.com/start
        sso_region = us-east-1
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        {"programmatic", "env"}.each do |via|
          env = {
            "AWS_ACCESS_KEY_ID"           => nil,
            "AWS_SECRET_ACCESS_KEY"       => nil,
            "AWS_WEB_IDENTITY_TOKEN_FILE" => nil,
            # Container credentials are available and must lose.
            "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/task-guid",
            "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
            "AWS_EC2_METADATA_DISABLED"              => "true",
            "AWS_PROFILE"                            => via == "env" ? "bearer-only" : nil,
            "AWS_DEFAULT_PROFILE"                    => nil,
          } of String => String?

          AuthSpecHelpers.with_env(env) do
            provider = via == "env" ? AWS::CredentialsResolver.default_chain : AWS::CredentialsResolver.default_chain("bearer-only")
            provider.should be_a(AWS::Auth::BearerOnlyProfileCredentials)
          end
        end
      end
    end

    it "default_chain: a broken IMDS outranks a bearer-only profile as the reported cause" do
      # A reachable-but-erroring IMDS is more actionable than the profile shape,
      # so the bearer-only branch does not claim the error when a provider failed.
      cfg = <<-INI
        [default]
        region = us-east-1
        sso_session = my-session

        [sso-session my-session]
        sso_start_url = https://example.awsapps.com/start
        sso_region = us-east-1
        INI

      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        AuthSpecHelpers.with_env({
          "AWS_EC2_METADATA_DISABLED"    => nil,
          "AWS_EC2_METADATA_V1_DISABLED" => "true",
        } of String => String?) do
          StubHTTP.wrap do
            StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 500, body: "")

            marker = AWS::CredentialsResolver.default_chain.as(AWS::Auth::UnresolvedCredentials)
            marker.failures.first.should be_a(AWS::Auth::IMDSv2UnavailableError)
            error = expect_raises(AWS::Auth::CredentialsNotFoundError, /IMDSv2/) { marker.credentials }
            error.cause.should be_a(AWS::Auth::IMDSv2UnavailableError)
          end
        end
      end
    end

    it "default_chain raises LoginSessionNotSupportedError instead of falling through to ECS/EC2" do
      creds = <<-INI
        [profile dev]
        login_session = arn:aws:sso::123:token/foo
        INI
      AuthSpecHelpers.with_isolated_aws(config: creds) do
        AuthSpecHelpers.with_env({
          "AWS_REGION"                => "us-east-1",
          "AWS_PROFILE"               => "dev",
          "AWS_EC2_METADATA_DISABLED" => "true",
        } of String => String?) do
          expect_raises(AWS::Auth::LoginSessionNotSupportedError) do
            AWS::CredentialsResolver.default_chain
          end
        end
      end
    end
  end
end

describe AWS::Auth::AnonymousCredentials do
  it "AnonymousCredentials#credentials raises with a clear diagnostic" do
    # Callers must check `anonymous?` first; a zeroed credential would produce
    # an invalid signature, so misuse raises.
    provider = AWS::Auth::AnonymousCredentials.new
    provider.anonymous?.should be_true
    expect_raises(AWS::Error, /anonymous provider signals unsigned dispatch/) do
      provider.credentials
    end
  end
end
