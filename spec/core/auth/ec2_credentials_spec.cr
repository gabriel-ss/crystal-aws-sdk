require "../../spec_helper"
require "../../support/stub_http"
require "./spec_helpers"
require "../../../src/aws-sdk/core/auth"

# `EC2Credentials` (IMDSv2): PUT /latest/api/token, then GET the role name
# and the role's credentials from /latest/meta-data/iam/security-credentials,
# both with the token. StubHTTP stubs all three.

private CREDENTIALS_BODY = <<-JSON
  {
    "AccessKeyId": "ASIA_EC2",
    "SecretAccessKey": "secret-ec2",
    "Token": "session-ec2",
    "Expiration": "2030-01-01T00:00:00Z"
  }
  JSON

describe AWS::Auth::EC2Credentials do
  describe "lazy construction" do
    it "does NOT hit IMDS during `new`" do
      # Direct construction is lazy; only `.resolve` probes IMDS eagerly.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          # No IMDS stubs: any request would raise.
          provider = AWS::Auth::EC2Credentials.new
          provider.should be_a(AWS::Auth::EC2Credentials)
        end
      end
    end

    it "still probes IMDS at construction under `.resolve` for chain fallback" do
      # `.resolve` probes at construction so the chain can fall through
      # immediately on non-EC2 hosts.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_DISABLED"    => nil,
        "AWS_EC2_METADATA_V1_DISABLED" => "true",
      } of String => String?) do
        StubHTTP.wrap do
          # 400 on the token PUT raises IMDSv2UnavailableError (V1 disabled), which
          # `.resolve` turns into nil.
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 400, body: "")
          AWS::Auth::EC2Credentials.resolve.should be_nil
        end
      end
    end
  end

  describe ".resolve" do
    it "treats AWS_EC2_METADATA_DISABLED case-insensitively (TRUE, True both work)" do
      # Other AWS SDKs accept the value case-insensitively.
      {"TRUE", "True", "tRuE"}.each do |value|
        AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => value} of String => String?) do
          AWS::Auth::EC2Credentials.resolve.should be_nil
        end
      end
    end

    it "records a reachable-but-broken IMDS into the failures accumulator" do
      # An endpoint that answers with an error (hop limit 1, detached role) is
      # actionable, unlike a non-EC2 host, so the cause is kept for the eventual
      # no-credentials error.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_DISABLED"    => nil,
        "AWS_EC2_METADATA_V1_DISABLED" => "true",
        # Pin everything that can move the IMDS base off the stubbed address (env
        # knobs and a host `~/.aws/config`); a miss raises
        # `StubHTTP::BadRequest`, which `.resolve` does not rescue.
        "AWS_EC2_METADATA_SERVICE_ENDPOINT"      => nil,
        "AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE" => nil,
        "AWS_PROFILE"                            => nil,
        "AWS_CONFIG_FILE"                        => "/nonexistent/config",
        "AWS_SHARED_CREDENTIALS_FILE"            => "/nonexistent/credentials",
      } of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 500, body: "")
          failures = [] of Exception
          AWS::Auth::EC2Credentials.resolve(failures).should be_nil
          failures.size.should eq(1)
          failures.first.should be_a(AWS::Auth::IMDSv2UnavailableError)
        end
      end
    end

    it "leaves the failures accumulator empty when IMDS is merely disabled" do
      # The opt-out is not a failure and must not become the error's cause.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => "true"} of String => String?) do
        failures = [] of Exception
        AWS::Auth::EC2Credentials.resolve(failures).should be_nil
        failures.should be_empty
      end
    end
  end

  describe "#refresh (success)" do
    it "walks the IMDSv2 PUT-token / GET-role / GET-credentials sequence" do
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-v2-token")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "my-instance-role")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/my-instance-role").to_return(status: 200, body: CREDENTIALS_BODY)

          provider = AWS::Auth::EC2Credentials.new
          creds = provider.credentials
          creds.access_key_id.should eq("ASIA_EC2")
          creds.secret_access_key.should eq("secret-ec2")
          creds.session_token.should eq("session-ec2")
          creds.expiration.not_nil!.should eq(Time.utc(2030, 1, 1, 0, 0, 0))
          # Neither the credentials nor the cached IMDS token.
          provider.inspect.should_not match(/secret-ec2|session-ec2|imds-v2-token/)
        end
      end
    end

    it "caches the IMDS token across credential refreshes (one PUT, many GETs)" do
      # IMDSv2 tokens last ~6 hours; the provider re-PUTs only when the cached
      # token nears its TTL.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          put_count = 0
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return do |_request|
            put_count += 1
            ::HTTP::Client::Response.new(200, body: "imds-tok-#{put_count}")
          end
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "role")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/role").to_return(status: 200, body: CREDENTIALS_BODY)

          provider = AWS::Auth::EC2Credentials.new
          provider.refresh
          provider.refresh
          provider.refresh

          put_count.should eq(1)
        end
      end
    end

    it "reuses a short-lease IMDS token instead of thrashing PUTs (margin scales with granted TTL)" do
      # The staleness margin scales to half the granted TTL for short leases, so
      # a 60s token (e.g. from a proxy) is reused instead of PUT on every GET.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          put_count = 0
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return do |_request|
            put_count += 1
            ::HTTP::Client::Response.new(200,
              body: "short-tok-#{put_count}",
              headers: ::HTTP::Headers{"X-aws-ec2-metadata-token-ttl-seconds" => "60"},
            )
          end
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "role")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/role").to_return(status: 200, body: CREDENTIALS_BODY)

          provider = AWS::Auth::EC2Credentials.new
          provider.refresh
          provider.refresh
          put_count.should eq(1)
        end
      end
    end

    it "retries the credentials fetch on a transient 503 when AWS_METADATA_SERVICE_NUM_ATTEMPTS > 1" do
      # IMDS can 503 under load. Retries are opt-in via
      # `AWS_METADATA_SERVICE_NUM_ATTEMPTS` (default 1, as in boto3).
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil, "AWS_METADATA_SERVICE_NUM_ATTEMPTS" => "3"} of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-tok")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "role")

          calls = 0
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/role").to_return do |_request|
            calls += 1
            if calls < 3
              ::HTTP::Client::Response.new(503, body: "Service Unavailable")
            else
              ::HTTP::Client::Response.new(200, body: CREDENTIALS_BODY)
            end
          end

          provider = AWS::Auth::EC2Credentials.new
          creds = provider.credentials
          creds.access_key_id.should eq("ASIA_EC2")
          calls.should eq(3)
        end
      end
    end

    it "reads AWS_METADATA_SERVICE_NUM_ATTEMPTS from the active profile when the env var is absent" do
      # Like the other IMDS knobs, num_attempts resolves env, then profile, then
      # default via `imds_config_string`.
      cfg = <<-INI
        [default]
        metadata_service_num_attempts = 4
        INI
      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        AuthSpecHelpers.with_env({
          "AWS_METADATA_SERVICE_NUM_ATTEMPTS" => nil,
          "AWS_PROFILE"                       => nil,
          "AWS_DEFAULT_PROFILE"               => nil,
        } of String => String?) do
          AWS::Auth::EC2Credentials.imds_max_attempts.should eq(4)
        end
      end
    end

    it "env AWS_METADATA_SERVICE_NUM_ATTEMPTS wins over the profile value" do
      cfg = <<-INI
        [default]
        metadata_service_num_attempts = 4
        INI
      AuthSpecHelpers.with_isolated_aws(config: cfg) do
        AuthSpecHelpers.with_env({
          "AWS_METADATA_SERVICE_NUM_ATTEMPTS" => "2",
          "AWS_PROFILE"                       => nil,
          "AWS_DEFAULT_PROFILE"               => nil,
        } of String => String?) do
          AWS::Auth::EC2Credentials.imds_max_attempts.should eq(2)
        end
      end
    end

    it "PUTs the token-acquire request with the X-aws-ec2-metadata-token-ttl-seconds header" do
      # IMDSv2 returns 400 without the TTL header; the stubs ignore headers, so
      # this asserts it explicitly.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          seen_ttl : String? = nil
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return do |request|
            seen_ttl = request.headers["X-aws-ec2-metadata-token-ttl-seconds"]?
            ::HTTP::Client::Response.new(200, body: "imds-tok")
          end
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "role")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/role").to_return(status: 200, body: CREDENTIALS_BODY)

          AWS::Auth::EC2Credentials.new.credentials
          seen_ttl.should eq(AWS::Auth::EC2Credentials::IMDS_TOKEN_TTL_SECONDS.to_s)
        end
      end
    end

    it "sends the IMDS token on every credential fetch" do
      # IMDSv2 rejects credential GETs without the token with 401.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-tok")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "role")

          seen_token : String? = nil
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/role").to_return do |request|
            seen_token = request.headers["X-aws-ec2-metadata-token"]?
            ::HTTP::Client::Response.new(200, body: CREDENTIALS_BODY)
          end

          provider = AWS::Auth::EC2Credentials.new
          provider.credentials
          seen_token.should eq("imds-tok")
        end
      end
    end
  end

  describe "IMDSv2 token request error handling" do
    it "raises IMDSv2UnavailableError when the token PUT fails AND V1 fallback is disabled" do
      # A failing token PUT raises only when `AWS_EC2_METADATA_V1_DISABLED=true`;
      # otherwise the provider falls back to IMDSv1.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_DISABLED"    => nil,
        "AWS_EC2_METADATA_V1_DISABLED" => "true",
      } of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(
            status: 403,
            body: "<html><body>403 Forbidden</body></html>",
          )

          ex = expect_raises(AWS::Auth::IMDSv2UnavailableError) do
            AWS::Auth::EC2Credentials.new.credentials
          end
          ex.status_code.should eq(403)
          ex.message.not_nil!.should contain("hop-limit")
        end
      end
    end

    # The remediation text depends on the status class, so operators are not
    # sent to fix the hop limit for a 500 or a 429.
    describe "status-aware remediation text" do
      it "gives hop-limit advice on 401/403 (the containerized-client shape)" do
        {401, 403}.each do |status|
          hint = AWS::Auth::IMDSv2UnavailableError.remediation_for(status)
          hint.should contain("hop-limit")
          hint.should contain("modify-instance-metadata-options")
        end
      end

      it "does NOT prescribe the hop-limit CLI fix on 500 (metadata agent unhealthy)" do
        # The hop-limit CLI command must not appear for unrelated causes (the text
        # may still say "not a hop-limit issue").
        hint = AWS::Auth::IMDSv2UnavailableError.remediation_for(500)
        hint.should_not contain("modify-instance-metadata-options")
        hint.should contain("server-side error")
      end

      it "does NOT prescribe the hop-limit CLI fix on 429 (IMDS throttling)" do
        hint = AWS::Auth::IMDSv2UnavailableError.remediation_for(429)
        hint.should_not contain("modify-instance-metadata-options")
        hint.should contain("throttled")
      end

      it "does NOT prescribe the hop-limit CLI fix on 400 (malformed PUT — usually an emulator/proxy)" do
        hint = AWS::Auth::IMDSv2UnavailableError.remediation_for(400)
        hint.should_not contain("modify-instance-metadata-options")
        hint.should contain("malformed")
      end

      it "surfaces the status-appropriate hint on the constructed error's message" do
        ex = AWS::Auth::IMDSv2UnavailableError.new(500, "internal server error")
        ex.message.not_nil!.should_not contain("modify-instance-metadata-options")
        ex.message.not_nil!.should contain("server-side")
      end
    end

    it "falls through as not-on-EC2 when the token PUT never gets a response AND V1 is disabled" do
      # An `IO::Error` on the PUT means nothing answered, which is
      # indistinguishable from not running on EC2: `.resolve` falls through
      # without recording a failure or a made-up status code.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_DISABLED"              => nil,
        "AWS_EC2_METADATA_V1_DISABLED"           => "true",
        "AWS_EC2_METADATA_SERVICE_ENDPOINT"      => nil,
        "AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE" => nil,
        "AWS_PROFILE"                            => nil,
        "AWS_CONFIG_FILE"                        => "/nonexistent/config",
        "AWS_SHARED_CREDENTIALS_FILE"            => "/nonexistent/credentials",
      } of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return do
            raise ::IO::Error.new("not on EC2")
          end
          failures = [] of Exception
          AWS::Auth::EC2Credentials.resolve(failures).should be_nil
          failures.should be_empty
        end
      end
    end

    it "falls back to IMDSv1 (unauthenticated GETs) when the token PUT 4xxs and V1 fallback is allowed (default)" do
      # Older instances and IMDS proxies without V2: after one failed token PUT,
      # the GETs go without the token header. Allowed by default, as in Go.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_DISABLED"    => nil,
        "AWS_EC2_METADATA_V1_DISABLED" => nil,
      } of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 403, body: "no token PUT")
          seen_headers = [] of ::HTTP::Headers
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return do |req|
            seen_headers << req.headers.dup
            ::HTTP::Client::Response.new(200, body: "v1-role")
          end
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/v1-role").to_return do |req|
            seen_headers << req.headers.dup
            ::HTTP::Client::Response.new(200, body: CREDENTIALS_BODY)
          end
          AWS::Auth::EC2Credentials.new.credentials.access_key_id.should eq("ASIA_EC2")
          # The header is omitted, not sent empty (which would 401).
          seen_headers.map(&.has_key?("X-aws-ec2-metadata-token")).should eq([false, false])
        end
      end
    end

    it "falls back to IMDSv1 when the token PUT returns an empty 200" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_DISABLED"    => nil,
        "AWS_EC2_METADATA_V1_DISABLED" => nil,
      } of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "")
          seen_headers = [] of ::HTTP::Headers
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return do |req|
            seen_headers << req.headers.dup
            ::HTTP::Client::Response.new(200, body: "v1-role")
          end
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/v1-role").to_return do |req|
            seen_headers << req.headers.dup
            ::HTTP::Client::Response.new(200, body: CREDENTIALS_BODY)
          end
          AWS::Auth::EC2Credentials.new.credentials.access_key_id.should eq("ASIA_EC2")
          # The header is omitted, not sent empty (which would 401).
          seen_headers.map(&.has_key?("X-aws-ec2-metadata-token")).should eq([false, false])
        end
      end
    end

    it "falls back to IMDSv1 when the token PUT times out (hop-limit-1 container symptom)" do
      # Docker's default network drops IMDS responses past one hop, so the PUT
      # gets no response (`IO::Error`). Go falls back to v1 on send failure as
      # it does on 401/403.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_DISABLED"    => nil,
        "AWS_EC2_METADATA_V1_DISABLED" => nil,
      } of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return do
            raise ::IO::Error.new("simulated hop-limit-1 packet drop")
          end
          seen_headers = [] of ::HTTP::Headers
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return do |req|
            seen_headers << req.headers.dup
            ::HTTP::Client::Response.new(200, body: "v1-role")
          end
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/v1-role").to_return do |req|
            seen_headers << req.headers.dup
            ::HTTP::Client::Response.new(200, body: CREDENTIALS_BODY)
          end
          AWS::Auth::EC2Credentials.new.credentials.access_key_id.should eq("ASIA_EC2")
          # The header is omitted, not sent empty (which would 401).
          seen_headers.map(&.has_key?("X-aws-ec2-metadata-token")).should eq([false, false])
        end
      end
    end

    it "treats HTTP 400 on the token PUT as terminal (no v1 fallback)" do
      # As in Go: 401/403 fall back to v1, but 400 (malformed request) is terminal.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_DISABLED"    => nil,
        "AWS_EC2_METADATA_V1_DISABLED" => nil,
      } of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 400, body: "Bad Request")
          ex = expect_raises(AWS::Auth::IMDSv2UnavailableError) do
            AWS::Auth::EC2Credentials.new.credentials
          end
          ex.status_code.should eq(400)
        end
      end
    end

    it "raises CredentialMetadataFetchError when the role-name GET returns 404" do
      # A role-less instance returns 404 with an HTML body, which must not be
      # used as the role name in the next GET's path.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-tok")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(
            status: 404,
            body: "<html><body>404 Not Found</body></html>",
          )

          ex = expect_raises(AWS::Auth::CredentialMetadataFetchError) do
            AWS::Auth::EC2Credentials.new.credentials
          end
          ex.status_code.should eq(404)
          ex.message.not_nil!.should contain("EC2")
        end
      end
    end

    it "raises CredentialMetadataFetchError when the role-name GET returns 200-with-empty-body" do
      # An empty role name would make the next GET hit the listing path.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-tok")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "")
          ex = expect_raises(AWS::Auth::CredentialMetadataFetchError) do
            AWS::Auth::EC2Credentials.new.credentials
          end
          ex.message.not_nil!.should contain("empty")
        end
      end
    end

    it "strips surrounding whitespace from the role-name body before stashing" do
      # The role name is interpolated into the credentials path, so surrounding
      # whitespace (e.g. CRLF from a proxy) is stripped.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          captured_path = ""
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-tok")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "  my-role  \n")
          StubHTTP.stub(:any, /security-credentials\/.+/).to_return do |req|
            captured_path = req.resource
            ::HTTP::Client::Response.new(200, body: CREDENTIALS_BODY, headers: ::HTTP::Headers{"Content-Type" => "application/json"})
          end
          creds = AWS::Auth::EC2Credentials.new
          creds.credentials # force the credentials GET
          captured_path.should end_with("/security-credentials/my-role")
          captured_path.should_not contain("my-role  ")
          captured_path.should_not contain("\n")
        end
      end
    end

    it "takes the first line when the role-name body is a multi-role listing" do
      # The listing is newline-separated; emulators and proxies can return
      # several roles. Take the first line, as Go and Ruby do.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          captured_path = ""
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-tok")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "role-a\nrole-b\n")
          StubHTTP.stub(:any, /security-credentials\/.+/).to_return do |req|
            captured_path = req.resource
            ::HTTP::Client::Response.new(200, body: CREDENTIALS_BODY, headers: ::HTTP::Headers{"Content-Type" => "application/json"})
          end
          AWS::Auth::EC2Credentials.new.credentials
          captured_path.should end_with("/security-credentials/role-a")
          captured_path.should_not contain("role-b")
          captured_path.should_not contain("\n")
        end
      end
    end

    it "raises CredentialMetadataFetchError when the role-name body is all whitespace" do
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-tok")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "   \n  ")
          ex = expect_raises(AWS::Auth::CredentialMetadataFetchError) do
            AWS::Auth::EC2Credentials.new.credentials
          end
          ex.message.not_nil!.should contain("whitespace")
        end
      end
    end

    it "raises CredentialMetadataFetchError when the credentials body is missing a required field" do
      # Missing required fields raise the typed error, not `JSON::SerializableError`.
      partial_body = %({"AccessKeyId":"x","SecretAccessKey":"y","Expiration":"2030-01-01T00:00:00Z"}) # Token missing
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-tok")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "my-role")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/my-role").to_return(status: 200, body: partial_body)
          provider = AWS::Auth::EC2Credentials.new
          ex = expect_raises(AWS::Auth::CredentialMetadataFetchError) do
            provider.credentials
          end
          ex.message.not_nil!.should contain("failed to parse")
        end
      end
    end

    # The parse-error message must not echo the body: field order isn't
    # guaranteed and truncation is not redaction, so a leading `SecretAccessKey`
    # could reach logs. The body is non-JSON so the parse fails at position 1
    # and the sentinel lies within the 200-char message truncation window.
    it "reports a non-JSON credentials body as CredentialMetadataFetchError, without echoing it" do
      leaked_secret = "AKIA_LEAK_INTO_LOGS"
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-tok")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "role")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/role").to_return(
            status: 200,
            body: "#{leaked_secret}_not_valid_json",
          )
          provider = AWS::Auth::EC2Credentials.new
          ex = expect_raises(AWS::Auth::CredentialMetadataFetchError) { provider.credentials }
          ex.message.not_nil!.should contain("failed to parse")
          ex.message.not_nil!.should_not contain(leaked_secret)
        end
      end
    end

    it "raises CredentialMetadataFetchError when the credentials GET returns a 404" do
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-tok")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "role")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/role").to_return(
            status: 404,
            body: "<html>no such role</html>",
          )

          provider = AWS::Auth::EC2Credentials.new
          ex = expect_raises(AWS::Auth::CredentialMetadataFetchError) do
            provider.refresh
          end
          ex.status_code.should eq(404)
          ex.message.not_nil!.should contain("EC2")
          # The body is quoted, not parsed.
          ex.message.not_nil!.should contain("no such role")
        end
      end
    end

    it "raises IMDSv2UnavailableError on 200-with-empty-body when V1 disabled" do
      # An empty token is non-nil, so caching it would send an empty token header
      # on every GET. With V1 disabled this raises; the default falls back to V1.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_DISABLED"    => nil,
        "AWS_EC2_METADATA_V1_DISABLED" => "true",
      } of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "")
          ex = expect_raises(AWS::Auth::IMDSv2UnavailableError) do
            AWS::Auth::EC2Credentials.new.credentials
          end
          ex.message.not_nil!.should contain("empty body")
        end
      end
    end
  end

  # `modify-instance-metadata-options` can revoke live IMDSv2 tokens before
  # their TTL. On 401/403 the provider refreshes the token and retries once,
  # as boto3 and Go v2 do.
  describe "IMDS token revocation mid-flight" do
    it "force-refreshes the token and retries once on 401 from the credentials GET" do
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        token_requests = 0
        creds_requests = 0
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return do |_request|
            token_requests += 1
            ::HTTP::Client::Response.new(200, body: "imds-tok-#{token_requests}")
          end
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "my-role")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/my-role").to_return do |_request|
            creds_requests += 1
            if creds_requests == 1
              ::HTTP::Client::Response.new(401, body: "token expired")
            else
              ::HTTP::Client::Response.new(200, body: CREDENTIALS_BODY)
            end
          end
          provider = AWS::Auth::EC2Credentials.new
          provider.credentials.access_key_id.should eq("ASIA_EC2")
          token_requests.should be >= 2 # original + forced refresh
          creds_requests.should eq(2)   # initial 401 + retry success
        end
      end
    end

    it "force-refreshes the token and retries once on 401 from the role-name GET too" do
      # A revoked token 401s on the role-name GET first; that GET also invalidates
      # the token and retries, as Go does for every IMDS operation.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        token_requests = 0
        role_requests = 0
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return do |_request|
            token_requests += 1
            ::HTTP::Client::Response.new(200, body: "imds-tok-#{token_requests}")
          end
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return do |_request|
            role_requests += 1
            if role_requests == 1
              ::HTTP::Client::Response.new(401, body: "token expired on role-name")
            else
              ::HTTP::Client::Response.new(200, body: "my-role")
            end
          end
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/my-role").to_return(status: 200, body: CREDENTIALS_BODY)
          provider = AWS::Auth::EC2Credentials.new
          provider.credentials.access_key_id.should eq("ASIA_EC2")
          token_requests.should be >= 2 # original + forced refresh on role-name 401
          role_requests.should eq(2)    # initial 401 + retry success
        end
      end
    end

    it "resets the one-shot flag across `refresh` calls so a subsequent revocation recovers" do
      # `@imds_token_invalidated_this_refresh` is reset at the start of each
      # refresh, so a later revocation gets the recovery path again.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        token_seq = 0
        creds_seq = 0
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return do |_request|
            token_seq += 1
            ::HTTP::Client::Response.new(200, body: "imds-tok-#{token_seq}")
          end
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "my-role")
          # 401, recover, 200; then on the second refresh 401, recover, 200.
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/my-role").to_return do |_request|
            creds_seq += 1
            case creds_seq
            when 1, 3 then ::HTTP::Client::Response.new(401, body: "revoked")
            else           ::HTTP::Client::Response.new(200, body: CREDENTIALS_BODY)
            end
          end
          provider = AWS::Auth::EC2Credentials.new
          provider.credentials # first refresh: 401 → fresh token → 200
          provider.refresh     # second refresh: must enter recovery again
          creds_seq.should eq(4)
        end
      end
    end

    it "surfaces a second consecutive 401 without looping (one-shot)" do
      # A second 401 with a fresh token means the role is revoked: raise, don't loop.
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        creds_requests = 0
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-tok")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "my-role")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/my-role").to_return do |_request|
            creds_requests += 1
            ::HTTP::Client::Response.new(403, body: "role revoked")
          end
          provider = AWS::Auth::EC2Credentials.new
          ex = expect_raises(AWS::Auth::CredentialMetadataFetchError) { provider.credentials }
          ex.status_code.should eq(403)
          creds_requests.should eq(2) # one-shot retry, no looping
        end
      end
    end

    # The v1-fallback latch clears on a v1 GET 401, so an instance that starts
    # enforcing v2 (HttpTokens=required) recovers instead of 401ing until
    # restart. Go's token provider does the same.
    it "clears v1-fallback latch when v1 metadata GET returns 401 (recover to v2 in-place)" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_DISABLED"    => nil,
        "AWS_EC2_METADATA_V1_DISABLED" => nil,
      } of String => String?) do
        StubHTTP.wrap do
          # First token PUT fails, engaging v1 fallback.
          put_attempts = 0
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return do |_req|
            put_attempts += 1
            if put_attempts == 1
              raise ::IO::Error.new("first-blip: simulate hop-limit drop")
            else
              ::HTTP::Client::Response.new(200, body: "imds-tok-recovered")
            end
          end
          get_attempts = 0
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return do |_|
            get_attempts += 1
            ::HTTP::Client::Response.new(200, body: "role-x")
          end
          creds_attempts = 0
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/role-x").to_return do |_|
            creds_attempts += 1
            # v1 GET 401s (v2 now enforced); the retry with a fresh v2 token succeeds.
            if creds_attempts == 1
              ::HTTP::Client::Response.new(401, body: "Token required")
            else
              ::HTTP::Client::Response.new(200, body: CREDENTIALS_BODY)
            end
          end
          provider = AWS::Auth::EC2Credentials.new
          provider.credentials.access_key_id.should eq("ASIA_EC2")
          # The v2 PUT was retried, so the latch cleared.
          put_attempts.should be >= 2
        end
      end
    end
  end

  # IPv6-only instances use the IPv6 link-local. `AWS_EC2_METADATA_SERVICE_ENDPOINT`
  # overrides the base URL; `_MODE` picks `ipv4` / `ipv6`. boto3 and the Go and
  # Java v2 SDKs honor both.
  describe "IMDS endpoint override" do
    it "defaults to the IPv4 link-local 169.254.169.254" do
      AuthSpecHelpers.with_isolated_aws do
        AWS::Auth::EC2Credentials.resolve_imds_base.host.should eq("169.254.169.254")
      end
    end

    it "treats AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE case-insensitively" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE" => "IPv6",
      } of String => String?) do
        AWS::Auth::EC2Credentials.resolve_imds_base.host.should eq("[fd00:ec2::254]")
      end
    end

    it "keeps the IPv4 default when MODE is explicit `ipv4`" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE" => "ipv4",
      } of String => String?) do
        AWS::Auth::EC2Credentials.resolve_imds_base.host.should eq("169.254.169.254")
      end
    end

    it "rejects garbage / typos for MODE strictly" do
      # Other SDKs also reject anything but ipv4/ipv6.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE" => "garbage",
      } of String => String?) do
        expect_raises(AWS::Error, /must be `ipv4` or `ipv6`/) do
          AWS::Auth::EC2Credentials.resolve_imds_base
        end
      end
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE" => "ipv_6",
      } of String => String?) do
        expect_raises(AWS::Error, /must be `ipv4` or `ipv6`/) do
          AWS::Auth::EC2Credentials.resolve_imds_base
        end
      end
    end

    it "rejects a non-http/https AWS_EC2_METADATA_SERVICE_ENDPOINT scheme" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_SERVICE_ENDPOINT" => "file:///etc/passwd",
      } of String => String?) do
        expect_raises(AWS::Error, /scheme must be `http` or `https`/) do
          AWS::Auth::EC2Credentials.resolve_imds_base
        end
      end
    end

    it "applies AWS_METADATA_SERVICE_TIMEOUT to connect and read, ignoring garbage and values under 0.1s" do
      {
        "12"      => {12.seconds, 12.seconds},
        "0.1"     => {100.milliseconds, 100.milliseconds},
        "0.09"    => {1.second, 5.seconds},
        "garbage" => {1.second, 5.seconds},
      }.each do |value, timeouts|
        AuthSpecHelpers.with_isolated_aws({"AWS_METADATA_SERVICE_TIMEOUT" => value} of String => String?) do
          {AWS::Auth::EC2Credentials.imds_connect_timeout, AWS::Auth::EC2Credentials.imds_timeout}.should eq(timeouts)
        end
      end
    end

    it "honors metadata_service_timeout from the profile when the env var is absent" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_METADATA_SERVICE_TIMEOUT" => nil,
        "AWS_PROFILE"                  => "custom",
      } of String => String?) do
        AuthSpecHelpers.with_aws_files(config: <<-INI
          [profile custom]
          metadata_service_timeout = 7
          INI
        ) do
          AWS::Auth::EC2Credentials.imds_timeout.should eq(7.seconds)
        end
      end
    end

    it "prefers env over profile for metadata_service_timeout when both are set" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_METADATA_SERVICE_TIMEOUT" => "3",
        "AWS_PROFILE"                  => "custom",
      } of String => String?) do
        AuthSpecHelpers.with_aws_files(config: <<-INI
          [profile custom]
          metadata_service_timeout = 20
          INI
        ) do
          AWS::Auth::EC2Credentials.imds_timeout.should eq(3.seconds)
        end
      end
    end

    it "falls back to a single attempt on a non-positive AWS_METADATA_SERVICE_NUM_ATTEMPTS" do
      {"0", "-1"}.each do |value|
        AuthSpecHelpers.with_isolated_aws({"AWS_METADATA_SERVICE_NUM_ATTEMPTS" => value} of String => String?) do
          AWS::Auth::EC2Credentials.imds_max_attempts.should eq(1)
        end
      end
    end

    it "reads IMDS knobs from a programmatically pinned profile (not ambient AWS_PROFILE)" do
      # `imds_config_string` reads the pinned profile (e.g. from
      # `Config.for_profile`), not `ENV["AWS_PROFILE"]`.
      config_body = <<-INI
        [profile prod]
        ec2_metadata_service_endpoint = http://prod-imds-mock.local:8181

        [profile dev]
        ec2_metadata_service_endpoint = http://dev-imds-mock.local:9191
        INI
      AuthSpecHelpers.with_isolated_aws(config: config_body) do
        AuthSpecHelpers.with_env({
          "AWS_PROFILE"                       => "dev",
          "AWS_EC2_METADATA_SERVICE_ENDPOINT" => nil,
        } of String => String?) do
          base = AWS::Auth::EC2Credentials.resolve_imds_base(profile: "prod")
          base.host.should eq("prod-imds-mock.local")
          base.port.should eq(8181)
          # A nil profile falls back to AWS_PROFILE.
          fallback = AWS::Auth::EC2Credentials.resolve_imds_base
          fallback.host.should eq("dev-imds-mock.local")
        end
      end
    end

    it "AWS_EC2_METADATA_SERVICE_ENDPOINT overrides the full base URL" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_SERVICE_ENDPOINT"      => "http://imds-mock.local:8080",
        "AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE" => "ipv6",
      } of String => String?) do
        base = AWS::Auth::EC2Credentials.resolve_imds_base
        base.host.should eq("imds-mock.local")
        base.port.should eq(8080)
      end
    end

    it "uses the resolved base for the IMDSv2 token PUT (verified end-to-end with IPv6 mock)" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_DISABLED"              => nil,
        "AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE" => "ipv6",
      } of String => String?) do
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://[fd00:ec2::254]/latest/api/token").to_return(status: 200, body: "imds-tok-v6")
          StubHTTP.stub(:get, "http://[fd00:ec2::254]/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "my-role")
          StubHTTP.stub(:get, "http://[fd00:ec2::254]/latest/meta-data/iam/security-credentials/my-role").to_return(status: 200, body: CREDENTIALS_BODY)
          provider = AWS::Auth::EC2Credentials.new
          provider.credentials.access_key_id.should eq("ASIA_EC2")
        end
      end
    end
  end

  describe "static stability" do
    it "serves recently expired credentials while IMDS is failing" do
      expired = CREDENTIALS_BODY.sub("2030-01-01T00:00:00Z", (Time.utc - 1.minute).to_rfc3339)
      AuthSpecHelpers.with_isolated_aws({"AWS_EC2_METADATA_DISABLED" => nil} of String => String?) do
        calls = 0
        StubHTTP.wrap do
          StubHTTP.stub(:put, "http://169.254.169.254/latest/api/token").to_return(status: 200, body: "imds-tok")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials").to_return(status: 200, body: "role")
          StubHTTP.stub(:get, "http://169.254.169.254/latest/meta-data/iam/security-credentials/role").to_return do |_request|
            calls += 1
            calls == 1 ? ::HTTP::Client::Response.new(200, body: expired) : ::HTTP::Client::Response.new(404, body: "")
          end
          provider = AWS::Auth::EC2Credentials.new
          provider.refresh
          creds = provider.credentials
          creds.access_key_id.should eq("ASIA_EC2")
          creds.expiration.not_nil!.should be > Time.utc
        end
        calls.should eq(2)
      end
    end
  end

  describe "#async_refresh?" do
    it "stays on the blocking tier" do
      # IMDS is link-local with short timeouts and static stability, so no fiber.
      # Construction resolves the IMDS base, which raises on a bad scheme or mode
      # from env or profile, so every source is pinned.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_EC2_METADATA_DISABLED"              => nil,
        "AWS_EC2_METADATA_SERVICE_ENDPOINT"      => nil,
        "AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE" => nil,
        "AWS_PROFILE"                            => nil,
        "AWS_CONFIG_FILE"                        => "/nonexistent/config",
        "AWS_SHARED_CREDENTIALS_FILE"            => "/nonexistent/credentials",
      } of String => String?) do
        AWS::Auth::EC2Credentials.new.async_refresh?.should be_false
      end
    end
  end
end
