require "../spec_helper"
require "../support/stub_http"
require "./auth/spec_helpers"
require "../../src/aws-sdk/core/region_resolver"

# `RegionResolver.from_environment` order: AWS_REGION, AWS_DEFAULT_REGION,
# the profile's `region`, then IMDS. Raises `RegionNotFoundError` when every
# source is silent.

private TWO_PROFILES = <<-INI
  [profile prod]
  region = us-west-2
  [profile staging]
  region = eu-north-1
  INI

describe AWS::RegionResolver do
  describe ".from_environment" do
    it "returns AWS_REGION when set, regardless of profile config" do
      AuthSpecHelpers.with_isolated_aws({"AWS_REGION" => "eu-central-1"}, credentials: "[default]\nregion = us-east-1\n") do
        AWS::RegionResolver.from_environment.should eq("eu-central-1")
      end
    end

    it "raises RegionNotFoundError carrying the profile name when nothing resolves" do
      # There is no default region.
      AuthSpecHelpers.with_isolated_aws(credentials: "[default]\naws_access_key_id = x\n") do
        err = expect_raises(AWS::RegionResolver::RegionNotFoundError) do
          AWS::RegionResolver.from_environment("nonexistent-profile")
        end
        err.profile.should eq("nonexistent-profile")
        err.message.not_nil!.should contain("nonexistent-profile")
      end
    end

    # The CLI's `AWS_DEFAULT_REGION`, honored by every AWS SDK.
    it "consults AWS_DEFAULT_REGION when AWS_REGION is unset" do
      AuthSpecHelpers.with_isolated_aws({"AWS_DEFAULT_REGION" => "ap-northeast-1"}) do
        AWS::RegionResolver.from_environment.should eq("ap-northeast-1")
      end
    end

    it "prefers AWS_REGION over AWS_DEFAULT_REGION when both are set" do
      AuthSpecHelpers.with_isolated_aws({"AWS_REGION" => "us-east-1", "AWS_DEFAULT_REGION" => "eu-west-1"}) do
        AWS::RegionResolver.from_environment.should eq("us-east-1")
      end
    end

    # An exported-but-empty env var counts as unset (`ENV["X"]?` returns
    # `""`), as in `CredentialsResolver`.
    it "falls past an empty AWS_REGION to AWS_DEFAULT_REGION" do
      AuthSpecHelpers.with_isolated_aws({"AWS_REGION" => "", "AWS_DEFAULT_REGION" => "ap-northeast-1"}) do
        AWS::RegionResolver.from_environment.should eq("ap-northeast-1")
      end
    end

    it "raises when both env vars are empty strings and no profile carries region" do
      AuthSpecHelpers.with_isolated_aws({"AWS_REGION" => "", "AWS_DEFAULT_REGION" => ""}) do
        expect_raises(AWS::RegionResolver::RegionNotFoundError) do
          AWS::RegionResolver.from_environment
        end
      end
    end

    it "does not accept a blank profile region" do
      AuthSpecHelpers.with_isolated_aws(credentials: "[default]\nregion = \n") do
        expect_raises(AWS::RegionResolver::RegionNotFoundError) do
          AWS::RegionResolver.from_environment
        end
      end
    end

    # A nil profile means `AWS_PROFILE`, as in `CredentialsResolver.default_chain`.
    it "consults AWS_PROFILE when called with profile: nil" do
      AuthSpecHelpers.with_isolated_aws({"AWS_PROFILE" => "prod"}, config: TWO_PROFILES) do
        AWS::RegionResolver.from_environment.should eq("us-west-2")
      end
    end

    it "consults AWS_DEFAULT_PROFILE when AWS_PROFILE is unset" do
      # As the AWS CLI, boto3 and Go do.
      AuthSpecHelpers.with_isolated_aws({"AWS_DEFAULT_PROFILE" => "prod"}, config: TWO_PROFILES) do
        AWS::RegionResolver.from_environment.should eq("us-west-2")
      end
    end

    it "AWS_PROFILE wins over AWS_DEFAULT_PROFILE when both are set" do
      AuthSpecHelpers.with_isolated_aws({"AWS_PROFILE" => "staging", "AWS_DEFAULT_PROFILE" => "prod"}, config: TWO_PROFILES) do
        AWS::RegionResolver.from_environment.should eq("eu-north-1")
      end
    end

    it "lets an explicit profile arg override AWS_PROFILE" do
      AuthSpecHelpers.with_isolated_aws({"AWS_PROFILE" => "prod"}, config: TWO_PROFILES) do
        AWS::RegionResolver.from_environment("staging").should eq("eu-north-1")
      end
    end

    # With no other source, the resolver probes IMDS
    # `/latest/meta-data/placement/region` (as Rust's default chain does).
    describe "IMDS fallback" do
      it "resolves region from IMDS when every prior source is silent" do
        AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil}) do
          StubHTTP.wrap do
            StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-v2-token")
            StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/placement/region").to_return(status: 200, body: "us-west-2")
            AWS::RegionResolver.from_environment.should eq("us-west-2")
          end
        end
      end

      it "does NOT probe IMDS when AWS_EC2_METADATA_DISABLED=true" do
        AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => "true"}) do
          StubHTTP.wrap do
            # No stub: a probe would raise `BadRequest` instead.
            expect_raises(AWS::RegionResolver::RegionNotFoundError) do
              AWS::RegionResolver.from_environment
            end
          end
        end
      end

      it "does not take the body of a non-2xx IMDS response as the region" do
        AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil}) do
          StubHTTP.wrap do
            StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-v2-token")
            StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/placement/region").to_return(status: 404, body: "<html>404 Not Found</html>")
            expect_raises(AWS::RegionResolver::RegionNotFoundError) do
              AWS::RegionResolver.from_environment
            end
          end
        end
      end

      it "prefers a profile-file region over the IMDS probe (IMDS never touched)" do
        AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil}, credentials: "[default]\nregion = ap-southeast-2\n") do
          StubHTTP.wrap do
            # No stub: the profile region must return before any IMDS request.
            AWS::RegionResolver.from_environment.should eq("ap-southeast-2")
          end
        end
      end
    end
  end
end
