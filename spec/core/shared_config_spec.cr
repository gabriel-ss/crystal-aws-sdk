require "../spec_helper"
require "file_utils"
require "./auth/spec_helpers"
require "../../src/aws-sdk/core/auth"
require "../../src/aws-sdk/core/shared_config"

# Writes `content` to a temp config file with a fixed whole-second mtime and
# points `AWS_CONFIG_FILE` at it. The cache keys on mtime, and a whole-second
# stamp round-trips through `File.touch`, so specs can reproduce it exactly.
private FIXED_MTIME = Time.utc(2020, 1, 1, 0, 0, 0)

private def with_stamped_config_file(content : String, &)
  dir = ::File.tempname("aws-shared-config-spec", "")
  ::Dir.mkdir_p(dir)
  path = ::Path[dir, "config"].to_s
  ::File.write(path, content)
  ::File.touch(path, FIXED_MTIME)

  AuthSpecHelpers.with_env({
    "AWS_CONFIG_FILE"             => path,
    "AWS_SHARED_CREDENTIALS_FILE" => ::Path[dir, "credentials"].to_s,
  } of String => String?) do
    AWS::SharedConfig.clear_cache!
    yield path
  end
ensure
  AWS::SharedConfig.clear_cache!
  dir.try { |d| ::FileUtils.rm_rf(d) }
end

describe AWS::SharedConfig do
  describe "parsed-file caching" do
    it "serves the cached parse while the file's filesystem stamp is unchanged" do
      # Same length and mtime: a stamp-based cache serves the old parse,
      # which proves reads come from the cache.
      with_stamped_config_file("[default]\nregion = us-east-1\n") do |path|
        AWS::SharedConfig.load_profile("default").not_nil!["region"].should eq("us-east-1")

        ::File.write(path, "[default]\nregion = eu-west-9\n")
        ::File.touch(path, FIXED_MTIME)

        AWS::SharedConfig.load_profile("default").not_nil!["region"].should eq("us-east-1")

        AWS::SharedConfig.clear_cache!
        AWS::SharedConfig.load_profile("default").not_nil!["region"].should eq("eu-west-9")
      end
    end

    it "picks up a rewrite that moves the stamp" do
      # e.g. `aws configure` rewriting the file mid-process.
      with_stamped_config_file("[default]\nregion = us-east-1\n") do |path|
        AWS::SharedConfig.load_profile("default").not_nil!["region"].should eq("us-east-1")

        ::File.write(path, "[default]\nregion = ap-southeast-2\noutput = json\n")

        AWS::SharedConfig.load_profile("default").not_nil!["region"].should eq("ap-southeast-2")
      end
    end

    it "stops resolving once the file is deleted rather than serving a stale parse" do
      with_stamped_config_file("[default]\nregion = us-east-1\n") do |path|
        AWS::SharedConfig.load_profile("default").should_not be_nil

        ::File.delete(path)

        AWS::SharedConfig.load_profile("default").should be_nil
      end
    end

    it "returns nil for a path that is a directory" do
      dir = ::File.tempname("aws-shared-config-dir", "")
      ::Dir.mkdir_p(dir)
      begin
        AuthSpecHelpers.with_env({
          "AWS_CONFIG_FILE"             => dir,
          "AWS_SHARED_CREDENTIALS_FILE" => ::Path[dir, "credentials"].to_s,
        } of String => String?) do
          AWS::SharedConfig.clear_cache!
          AWS::SharedConfig.load_profile("default").should be_nil
        end
      ensure
        ::FileUtils.rm_rf(dir)
      end
    end

    it "hands every caller its own copy so a merge cannot corrupt the cache" do
      # `load_profile` merges the credentials file into the config section
      # in place; a cached hash would then leak credentials-file keys into
      # later `load_config_section` calls.
      dir = ::File.tempname("aws-shared-config-copy", "")
      ::Dir.mkdir_p(dir)
      config_path = ::Path[dir, "config"].to_s
      creds_path = ::Path[dir, "credentials"].to_s
      ::File.write(config_path, "[profile dev]\nregion = us-west-2\n")
      ::File.write(creds_path, "[dev]\naws_access_key_id = AKID\naws_secret_access_key = SK\n")

      begin
        AuthSpecHelpers.with_env({
          "AWS_CONFIG_FILE"             => config_path,
          "AWS_SHARED_CREDENTIALS_FILE" => creds_path,
        } of String => String?) do
          AWS::SharedConfig.clear_cache!

          merged = AWS::SharedConfig.load_profile("dev").not_nil!
          merged["region"].should eq("us-west-2")
          merged["aws_access_key_id"].should eq("AKID")

          section = AWS::SharedConfig.load_config_section("profile dev").not_nil!
          section["region"].should eq("us-west-2")
          section.has_key?("aws_access_key_id").should be_false
          section.has_key?("aws_secret_access_key").should be_false
        end
      ensure
        AWS::SharedConfig.clear_cache!
        ::FileUtils.rm_rf(dir)
      end
    end
  end

  describe ".load_profile" do
    it "reads from ~/.aws/credentials when the profile exists there" do
      creds = <<-INI
        [default]
        aws_access_key_id = AKIA_FROM_CREDS
        aws_secret_access_key = secret-from-creds
        INI

      AuthSpecHelpers.with_aws_files(credentials: creds) do
        data = AWS::Auth::SharedCredentials.load_profile("default")
        data.should_not be_nil
        data.not_nil!["aws_access_key_id"].should eq("AKIA_FROM_CREDS")
      end
    end

    it "falls through to ~/.aws/config with the `profile <name>` prefix for named profiles" do
      # The config file names profiles `[profile <name>]` (except `[default]`);
      # the credentials file uses `[<name>]`.
      cfg = <<-INI
        [profile production]
        aws_access_key_id = AKIA_FROM_CFG
        aws_secret_access_key = secret-from-cfg
        region = us-west-2
        INI

      AuthSpecHelpers.with_aws_files(config: cfg) do
        data = AWS::Auth::SharedCredentials.load_profile("production")
        data.should_not be_nil
        data.not_nil!["region"].should eq("us-west-2")
      end
    end

    it "reads `[default]` (NO `profile ` prefix) from ~/.aws/config" do
      # The CLI writes `[default]`, never `[profile default]`, in the config file
      # (e.g. `aws sso login` with no profile, or a default `region`).
      cfg = <<-INI
        [default]
        region = us-east-1
        sso_start_url = https://example.awsapps.com/start
        sso_account_id = 123456789012
        sso_role_name = AdminAccess
        sso_region = us-east-1
        INI

      AuthSpecHelpers.with_aws_files(config: cfg) do
        data = AWS::Auth::SharedCredentials.load_profile("default")
        data.should_not be_nil
        data.not_nil!["region"].should eq("us-east-1")
        data.not_nil!["sso_start_url"].should eq("https://example.awsapps.com/start")
      end
    end

    # botocore and Go also accept `[profile default]` in the config file.
    it "matches `[profile default]` in the config file (botocore/Go tolerance)" do
      cfg = <<-INI
        [profile default]
        region = ap-southeast-4
        INI

      AuthSpecHelpers.with_aws_files(config: cfg) do
        data = AWS::Auth::SharedCredentials.load_profile("default")
        data.should_not be_nil
        data.not_nil!["region"].should eq("ap-southeast-4")
      end
    end

    it "prefers ~/.aws/credentials when the profile is in both files" do
      # The CLI's documented precedence.
      creds = <<-INI
        [overlap]
        aws_access_key_id = AKIA_CREDS_WINS
        aws_secret_access_key = creds-wins
        INI

      cfg = <<-INI
        [profile overlap]
        aws_access_key_id = AKIA_CFG_LOSES
        aws_secret_access_key = cfg-loses
        INI

      AuthSpecHelpers.with_aws_files(credentials: creds, config: cfg) do
        AWS::Auth::SharedCredentials.load_profile("overlap").not_nil!["aws_access_key_id"].should eq("AKIA_CREDS_WINS")
      end
    end

    it "returns nil when the profile is absent from both files" do
      AuthSpecHelpers.with_aws_files(credentials: "[default]\naws_access_key_id = AKIA\naws_secret_access_key = secret\n") do
        AWS::Auth::SharedCredentials.load_profile("not-a-real-profile").should be_nil
      end
    end

    it "returns nil when neither config file exists" do
      AuthSpecHelpers.with_env({
        "AWS_SHARED_CREDENTIALS_FILE" => "/nonexistent/credentials",
        "AWS_CONFIG_FILE"             => "/nonexistent/config",
      } of String => String?) do
        AWS::Auth::SharedCredentials.load_profile("default").should be_nil
      end
    end
  end

  # An exported-but-empty path env var falls back to the `~/.aws` default, as
  # in the Go SDK.
  describe "path env vars" do
    it "AWS_CONFIG_FILE='' falls through to ~/.aws/config" do
      AuthSpecHelpers.with_env({"AWS_CONFIG_FILE" => "", "HOME" => "/tmp/sdk-spec-home"} of String => String?) do
        AWS::SharedConfig.config_file_path.to_s.should eq("/tmp/sdk-spec-home/.aws/config")
      end
    end

    it "AWS_SHARED_CREDENTIALS_FILE='' falls through to ~/.aws/credentials" do
      AuthSpecHelpers.with_env({"AWS_SHARED_CREDENTIALS_FILE" => "", "HOME" => "/tmp/sdk-spec-home"} of String => String?) do
        AWS::SharedConfig.credentials_file_path.to_s.should eq("/tmp/sdk-spec-home/.aws/credentials")
      end
    end
  end
end
