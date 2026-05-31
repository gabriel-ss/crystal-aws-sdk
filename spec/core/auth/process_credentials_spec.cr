require "../../spec_helper"
require "file_utils"
require "./spec_helpers"
require "../../../src/aws-sdk/core/auth"
require "../../../src/aws-sdk/core/credentials_resolver"

# `credential_process` provider (1Password, aws-vault, granted, ...). The
# directive runs through the platform shell (`/bin/sh -c`, `cmd.exe /c`) so
# `$VAR`, `~`, and pipes work as in other SDKs.

# Writes a helper that prints `body` and exits 0; yields its path.
private def with_stub_helper(body : String, &)
  dir = ::File.tempname("cred-process-stub", "")
  ::Dir.mkdir_p(dir)
  path = "#{dir}/awsh"
  ::File.write(path, "#!/bin/sh\ncat <<'EOF'\n#{body}\nEOF\n")
  ::File.chmod(path, 0o755)
  yield path
ensure
  dir.try { |d| ::FileUtils.rm_rf(d) }
end

# Writes a helper that prints to stderr and exits with `code`.
private def with_failing_helper(stderr_body : String, code : Int32, &)
  dir = ::File.tempname("cred-process-fail", "")
  ::Dir.mkdir_p(dir)
  path = "#{dir}/awsh"
  ::File.write(path, "#!/bin/sh\necho '#{stderr_body}' >&2\nexit #{code}\n")
  ::File.chmod(path, 0o755)
  yield path
ensure
  dir.try { |d| ::FileUtils.rm_rf(d) }
end

private def cred_envelope(*, expiration : Time? = nil) : String
  body = {
    "Version"         => 1,
    "AccessKeyId"     => "ASIA_PROCESS",
    "SecretAccessKey" => "secret-process",
    "SessionToken"    => "session-process",
  } of String => String | Int32
  json = String.build do |io|
    io << "{"
    body.each_with_index do |(k, v), i|
      io << ',' if i > 0
      io << '"' << k << "\":"
      case v
      in String
        io << '"' << v << '"'
      in Int32
        io << v
      end
    end
    if expiration
      io << ",\"Expiration\":\"" << expiration.to_rfc3339 << '"'
    end
    io << "}"
  end
  json
end

describe AWS::Auth::ProcessCredentials do
  describe "#initialize" do
    it "raises CredentialProcessParseError on an empty directive" do
      expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessParseError, /empty/) do
        AWS::Auth::ProcessCredentials.new("")
      end
      expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessParseError, /empty/) do
        AWS::Auth::ProcessCredentials.new("   ")
      end
    end

    it "rejects sub-second timeouts with a typed AWS::Error" do
      # A sub-second timeout can fire before the child handle exists, leaving the
      # helper running; the constructor's floor rules that out.
      expect_raises(AWS::Error, /at least 1 second/) do
        AWS::Auth::ProcessCredentials.new("/bin/true", timeout: 100.milliseconds)
      end
      expect_raises(AWS::Error, /at least 1 second/) do
        AWS::Auth::ProcessCredentials.new("/bin/true", timeout: 0.seconds)
      end
      expect_raises(AWS::Error, /at least 1 second/) do
        AWS::Auth::ProcessCredentials.new("/bin/true", timeout: (-5).seconds)
      end
    end
  end

  describe "#refresh (success path)" do
    it "parses a Version=1 envelope WITH Expiration into refreshable Credentials" do
      future = Time.utc(2099, 1, 1)
      with_stub_helper(cred_envelope(expiration: future)) do |path|
        provider = AWS::Auth::ProcessCredentials.new(path)
        creds = provider.credentials
        creds.access_key_id.should eq("ASIA_PROCESS")
        creds.secret_access_key.should eq("secret-process")
        creds.session_token.should eq("session-process")
        creds.expiration.should eq(future)
      end
    end

    it "parses a Version=1 envelope WITHOUT Expiration into static-shaped Credentials" do
      with_stub_helper(cred_envelope(expiration: nil)) do |path|
        provider = AWS::Auth::ProcessCredentials.new(path)
        creds = provider.credentials
        creds.access_key_id.should eq("ASIA_PROCESS")
        creds.expiration.should be_nil
      end
    end

    it "threads AccountId into Credentials for account-routed endpoint resolution" do
      # `EndpointResolver#resolve_account_id` reads `credentials.account_id`, so
      # the helper's `AccountId` is enough for account-routed endpoints.
      body = %({"Version":1,"AccessKeyId":"AKE","SecretAccessKey":"SK","AccountId":"111122223333"})
      with_stub_helper(body) do |path|
        provider = AWS::Auth::ProcessCredentials.new(path)
        provider.credentials.account_id.should eq("111122223333")
      end
    end

    it "tolerates unknown envelope keys (helper-specific extensions)" do
      body = %({"Version":1,"AccessKeyId":"AKE","SecretAccessKey":"SK","FutureKey":"x"})
      with_stub_helper(body) do |path|
        provider = AWS::Auth::ProcessCredentials.new(path)
        provider.credentials.access_key_id.should eq("AKE")
      end
    end

    it "expands env vars in the directive, as a shell does" do
      directive = %q(printf '{"Version":1,"AccessKeyId":"AKE","SecretAccessKey":"SK","SessionToken":"%s"}' "$MARKER")
      AuthSpecHelpers.with_isolated_aws({"MARKER" => "expanded-by-shell"} of String => String?) do
        provider = AWS::Auth::ProcessCredentials.new(directive)
        provider.credentials.session_token.should eq("expanded-by-shell")
      end
    end

    it "resolves a shell pipeline in the directive" do
      # e.g. `aws-vault exec profile --json | jq '.'`.
      dir = ::File.tempname("cred-process-pipe", "")
      ::Dir.mkdir_p(dir)
      path = "#{dir}/awsh"
      ::File.write(path, "#!/bin/sh\nprintf '{\"Version\":1,\"AccessKeyId\":\"AKP\",\"SecretAccessKey\":\"SK\"}\\n'\n")
      ::File.chmod(path, 0o755)
      begin
        provider = AWS::Auth::ProcessCredentials.new(%Q(#{path.inspect} | cat))
        provider.credentials.access_key_id.should eq("AKP")
      ensure
        ::FileUtils.rm_rf(dir)
      end
    end
  end

  describe "#refresh (error path)" do
    it "raises CredentialProcessError on non-zero exit, carrying the exit code" do
      with_failing_helper("helper says no", 7) do |path|
        provider = AWS::Auth::ProcessCredentials.new(path)
        ex = expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessError) { provider.credentials }
        ex.exit_code.should eq(7)
        # Helper stderr goes to the parent's terminal; the message says so instead
        # of quoting it.
        ex.message.not_nil!.should contain("exited")
      end
    end

    it "raises CredentialProcessError with nil exit_code when the helper is killed by a signal" do
      # `Process::Status#exit_code` raises RuntimeError for a signal-killed child;
      # only `exit_code?` returns nil.
      dir = ::File.tempname("cred-process-signal", "")
      ::Dir.mkdir_p(dir)
      begin
        path = "#{dir}/awsh"
        # SIGKILL: uncatchable, abnormal exit.
        ::File.write(path, "#!/bin/sh\necho 'about to be killed' >&2\nkill -9 $$\n")
        ::File.chmod(path, 0o755)
        # `exec`: some shells (dash) would otherwise outlive the helper and
        # exit with 137 themselves.
        provider = AWS::Auth::ProcessCredentials.new("exec #{path}")
        ex = expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessError) { provider.credentials }
        ex.exit_code.should be_nil
      ensure
        ::FileUtils.rm_rf(dir)
      end
    end

    it "raises CredentialProcessParseError when the helper exits 0 with unparseable stdout" do
      with_stub_helper("<html>not json</html>") do |path|
        provider = AWS::Auth::ProcessCredentials.new(path)
        ex = expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessParseError) { provider.credentials }
        ex.message.not_nil!.should contain("JSON parse failed")
      end
    end

    it "raises CredentialProcessParseError when Version is not 1" do
      body = %({"Version":2,"AccessKeyId":"AKE","SecretAccessKey":"SK"})
      with_stub_helper(body) do |path|
        provider = AWS::Auth::ProcessCredentials.new(path)
        ex = expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessParseError, /Version/) { provider.credentials }
        ex.directive.should eq(path)
      end
    end

    it "raises CredentialProcessParseError when AccessKeyId is missing" do
      body = %({"Version":1,"SecretAccessKey":"SK"})
      with_stub_helper(body) do |path|
        provider = AWS::Auth::ProcessCredentials.new(path)
        expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessParseError, /AccessKeyId/) do
          provider.credentials
        end
      end
    end

    it "raises CredentialProcessParseError when SecretAccessKey is missing" do
      body = %({"Version":1,"AccessKeyId":"AKE"})
      with_stub_helper(body) do |path|
        provider = AWS::Auth::ProcessCredentials.new(path)
        expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessParseError, /SecretAccessKey/) do
          provider.credentials
        end
      end
    end

    # Empty AKID / secret would fail later with a 400 that hides the cause.
    # Go rejects zero-length fields too.
    it "raises CredentialProcessParseError when AccessKeyId is present but empty" do
      body = %({"Version":1,"AccessKeyId":"","SecretAccessKey":"SK"})
      with_stub_helper(body) do |path|
        provider = AWS::Auth::ProcessCredentials.new(path)
        expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessParseError, /AccessKeyId.*empty/) do
          provider.credentials
        end
      end
    end

    it "raises CredentialProcessParseError when SecretAccessKey is present but empty" do
      body = %({"Version":1,"AccessKeyId":"AKE","SecretAccessKey":""})
      with_stub_helper(body) do |path|
        provider = AWS::Auth::ProcessCredentials.new(path)
        expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessParseError, /SecretAccessKey.*empty/) do
          provider.credentials
        end
      end
    end

    it "raises on an empty stdout body even with exit 0" do
      dir = ::File.tempname("cred-process-empty", "")
      ::Dir.mkdir_p(dir)
      path = "#{dir}/awsh"
      ::File.write(path, "#!/bin/sh\nexit 0\n")
      ::File.chmod(path, 0o755)
      begin
        provider = AWS::Auth::ProcessCredentials.new(path)
        expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessParseError, /empty/) do
          provider.credentials
        end
      ensure
        ::FileUtils.rm_rf(dir)
      end
    end
  end

  describe "process timeout" do
    it "kills a hung helper after the wall-clock deadline" do
      # A hung helper would block every signed request. The default deadline is
      # 1 minute, as in boto3.
      pid_file = ::File.tempname("cred-process-hang", ".pid")
      begin
        # `exec` leaves one process, whose PID is the shell's `$$`. One second
        # is the constructor's floor.
        provider = AWS::Auth::ProcessCredentials.new("echo $$ > #{pid_file}; exec sleep 30", timeout: 1.second)
        ex = expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessError, /exceeded 1s deadline/) do
          provider.credentials
        end
        ex.exit_code.should be_nil

        helper = ::File.read(pid_file).to_i
        200.times do
          break unless ::Process.exists?(helper)
          sleep 5.milliseconds
        end
        ::Process.exists?(helper).should be_false
      ensure
        ::File.delete?(pid_file)
      end
    end
  end

  describe "resolver integration" do
    it "a profile carrying ONLY `credential_process` is dispatched to ProcessCredentials (not short-circuited)" do
      with_stub_helper(cred_envelope(expiration: nil)) do |helper_path|
        cfg = "[default]\ncredential_process = #{helper_path}\n"
        AuthSpecHelpers.with_isolated_aws(credentials: cfg) do
          AuthSpecHelpers.with_env({
            "AWS_REGION" => "us-east-1",
          } of String => String?) do
            provider = AWS::CredentialsResolver.default_chain
            provider.should be_a(AWS::Auth::ProcessCredentials)
            provider.credentials.access_key_id.should eq("ASIA_PROCESS")
          end
        end
      end
    end
  end

  describe "already-expired refresh envelope" do
    it "raises when the helper returns credentials whose Expiration is in the past" do
      # Expired credentials would make the refresh loop re-invoke the helper (and
      # its Touch ID / MFA prompt) on every signing call. Botocore raises here too.
      body = %({"Version":1,"AccessKeyId":"AKIA","SecretAccessKey":"secret","SessionToken":"tok","Expiration":"2000-01-01T00:00:00Z"})
      with_stub_helper(body) do |path|
        provider = AWS::Auth::ProcessCredentials.new(directive: path, timeout: 5.seconds)
        expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessError, /already expired/) do
          provider.refresh
        end
      end
    end
  end

  describe "bounded output" do
    it "raises when a helper streams more than max_output bytes" do
      provider = AWS::Auth::ProcessCredentials.new(
        directive: "yes",
        timeout: 5.seconds,
        max_output: 256,
      )
      expect_raises(AWS::Auth::ProcessCredentials::CredentialProcessError, /exceeded 256 bytes mid-stream/) do
        provider.refresh
      end
    end
  end
end
