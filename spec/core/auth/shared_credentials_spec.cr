require "../../spec_helper"
require "./spec_helpers"
require "../../../src/aws-sdk/core/auth"

describe AWS::Auth::SharedCredentials do
  describe ".for_profile(profile)" do
    it "raises ProfileNotFoundError carrying the profile name when missing" do
      AuthSpecHelpers.with_aws_files(credentials: "[default]\naws_access_key_id = x\naws_secret_access_key = y\n") do
        err = expect_raises(AWS::Auth::ProfileNotFoundError) do
          AWS::Auth::SharedCredentials.for_profile("missing-profile")
        end
        err.profile.should eq("missing-profile")
        err.message.not_nil!.should contain("missing-profile")
      end
    end

    it "constructs from a loaded profile" do
      creds = "[default]\naws_access_key_id = AKIA_X\naws_secret_access_key = secret-y\n"
      AuthSpecHelpers.with_aws_files(credentials: creds) do
        provider = AWS::Auth::SharedCredentials.for_profile("default")
        provider.credentials.access_key_id.should eq("AKIA_X")
        provider.credentials.secret_access_key.should eq("secret-y")
      end
    end

    it "exposes session_token when set" do
      creds = "[default]\naws_access_key_id = AKIA_X\naws_secret_access_key = secret\naws_session_token = sess-tok\n"
      AuthSpecHelpers.with_aws_files(credentials: creds) do
        AWS::Auth::SharedCredentials.for_profile("default").credentials.session_token.should eq("sess-tok")
      end
    end

    # Validation runs at construction, raising `ProfileMissingFieldError`
    # instead of a `KeyError` on the first signed request.
    describe "field validation + caching" do
      it "raises ProfileMissingFieldError at construction when aws_access_key_id is missing" do
        creds = "[default]\naws_secret_access_key = secret-only\n"
        AuthSpecHelpers.with_aws_files(credentials: creds) do
          ex = expect_raises(AWS::Auth::ProfileMissingFieldError) do
            AWS::Auth::SharedCredentials.for_profile("default")
          end
          ex.field.should eq("aws_access_key_id")
          ex.message.not_nil!.should contain("default")
        end
      end

      it "raises ProfileMissingFieldError at construction when aws_secret_access_key is missing" do
        creds = "[default]\naws_access_key_id = AKIA_ORPHAN\n"
        AuthSpecHelpers.with_aws_files(credentials: creds) do
          ex = expect_raises(AWS::Auth::ProfileMissingFieldError) do
            AWS::Auth::SharedCredentials.for_profile("default")
          end
          ex.field.should eq("aws_secret_access_key")
        end
      end

      it "raises on present-but-empty aws_access_key_id (treated same as absent)" do
        # A blank key would derive a bogus signing key and burn retries on
        # `InvalidClientTokenId`; `.presence` treats it as missing.
        creds = "[default]\naws_access_key_id =\naws_secret_access_key = secret\n"
        AuthSpecHelpers.with_aws_files(credentials: creds) do
          ex = expect_raises(AWS::Auth::ProfileMissingFieldError) do
            AWS::Auth::SharedCredentials.for_profile("default")
          end
          ex.field.should eq("aws_access_key_id")
        end
      end

      it "drops a present-but-empty aws_session_token rather than signing it" do
        creds = "[default]\naws_access_key_id = AKIA\naws_secret_access_key = secret\naws_session_token =\n"
        AuthSpecHelpers.with_aws_files(credentials: creds) do
          AWS::Auth::SharedCredentials.for_profile("default").credentials.session_token.should be_nil
        end
      end

      it "names the profile in the error message (data-ctor path)" do
        # `CredentialsResolver.wrap_shared` uses this path for source_profile
        # chaining.
        ex = expect_raises(AWS::Auth::ProfileMissingFieldError) do
          AWS::Auth::SharedCredentials.new({"aws_access_key_id" => "AKIA"}, profile_name: "broken-profile")
        end
        ex.message.not_nil!.should contain("broken-profile")
      end
    end
  end

  it "does not print the profile's secrets" do
    provider = AWS::Auth::SharedCredentials.from_data({
      "aws_access_key_id"     => "AKIAEXAMPLEKEY",
      "aws_secret_access_key" => "raw-secret-key",
      "aws_session_token"     => "raw-session-token",
    })
    {provider.inspect, provider.to_s, provider.pretty_inspect}.each(&.should_not(contain("raw-se")))
  end
end

# `ProfileMissingFieldError` is raised for shared credentials, SSO
# profiles, and SSO session blocks; its advice must match the field.
describe AWS::Auth::ProfileMissingFieldError do
  it "points sso_account_id at ~/.aws/config on a plain profile section" do
    ex = AWS::Auth::ProfileMissingFieldError.new("sso_account_id", "prod")
    ex.field.should eq("sso_account_id")
    ex.message.not_nil!.should contain("~/.aws/config")
    ex.message.not_nil!.should contain("AWS_CONFIG_FILE")
    ex.message.not_nil!.should contain("sso_account_id")
    # Static-key advice would send the user to the wrong file.
    ex.message.not_nil!.should_not contain("aws_access_key_id")
    ex.message.not_nil!.should_not contain("~/.aws/credentials")
  end

  it "names the sso-session block when the missing field lives under one" do
    ex = AWS::Auth::ProfileMissingFieldError.new("sso_start_url", "sso-session corp")
    ex.message.not_nil!.should contain("~/.aws/config")
    ex.message.not_nil!.should contain("sso-session")
    ex.message.not_nil!.should contain("corp")
  end

  it "keeps the aws_* / ~/.aws/credentials advice for static-key fields" do
    ex = AWS::Auth::ProfileMissingFieldError.new("aws_access_key_id", "default")
    ex.message.not_nil!.should contain("~/.aws/credentials")
    ex.message.not_nil!.should contain("AWS_SHARED_CREDENTIALS_FILE")
    ex.message.not_nil!.should_not contain("AWS_CONFIG_FILE")
  end
end
