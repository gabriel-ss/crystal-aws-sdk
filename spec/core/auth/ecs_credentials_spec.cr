require "../../spec_helper"
require "../../support/stub_http"
require "./spec_helpers"
require "../../../src/aws-sdk/core/auth"

# `ECSCredentials`: the relative URI targets link-local `169.254.170.2`;
# the full URI may point at any allowed endpoint. StubHTTP stubs both.

private SUCCESS_BODY = <<-JSON
  {
    "AccessKeyId": "ASIA_ECS",
    "SecretAccessKey": "secret-ecs",
    "Token": "session-ecs",
    "Expiration": "2030-12-01T00:00:00Z",
    "RoleArn": "arn:aws:iam::123:role/ecs-task"
  }
  JSON

describe AWS::Auth::ECSCredentials do
  describe ".resolve" do
    it "returns nil when neither env var is set" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
      } of String => String?) do
        AWS::Auth::ECSCredentials.resolve.should be_nil
      end
    end

    it "returns a provider when AWS_CONTAINER_CREDENTIALS_RELATIVE_URI is set" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/abc",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
      } of String => String?) do
        AWS::Auth::ECSCredentials.resolve.should be_a(AWS::Auth::ECSCredentials)
      end
    end

    it "returns a provider when AWS_CONTAINER_CREDENTIALS_FULL_URI is set" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "http://169.254.170.23:8080/role-creds",
      } of String => String?) do
        AWS::Auth::ECSCredentials.resolve.should be_a(AWS::Auth::ECSCredentials)
      end
    end
  end

  # Whoever can set `AWS_CONTAINER_CREDENTIALS_FULL_URI` could otherwise
  # redirect the credential fetch (and the authorization token) to their own
  # server. Allowlist, as in boto3 and Go v2: loopback, 169.254.170.{2,23},
  # or any HTTPS host.
  describe "FULL_URI host validation" do
    it "accepts the ECS task link-local 169.254.170.2" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "http://169.254.170.2/v2/credentials/abc",
      } of String => String?) do
        AWS::Auth::ECSCredentials.new.should be_a(AWS::Auth::ECSCredentials)
      end
    end

    it "accepts IPv6 loopback ::1" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "http://[::1]:8080/local-server",
      } of String => String?) do
        AWS::Auth::ECSCredentials.new.should be_a(AWS::Auth::ECSCredentials)
      end
    end

    it "accepts arbitrary HTTPS hosts (TLS authenticates the destination)" do
      # TLS authenticates the destination.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "https://credentials.example.com/role",
      } of String => String?) do
        AWS::Auth::ECSCredentials.new.should be_a(AWS::Auth::ECSCredentials)
      end
    end

    it "accepts the IPv6 EKS Pod Identity endpoint [fd00:ec2::23]" do
      # The IPv6 form of the EKS Pod Identity endpoint.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "http://[fd00:ec2::23]/v1/credentials",
      } of String => String?) do
        AWS::Auth::ECSCredentials.new.should be_a(AWS::Auth::ECSCredentials)
      end
    end

    it "rejects names that merely start with `127.`" do
      # A label over 63 characters fails to resolve without a DNS query.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "http://127.#{"a" * 64}.example/leak",
      } of String => String?) do
        expect_raises(AWS::Auth::ECSCredentialsFullURIInvalidError, /not loopback/) do
          AWS::Auth::ECSCredentials.new
        end
      end
    end

    it "accepts the full 127.0.0.0/8 loopback range (e.g. 127.0.0.42)" do
      # RFC 1122: all of 127.0.0.0/8 is loopback.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "http://127.0.0.42:8080/local-server",
      } of String => String?) do
        AWS::Auth::ECSCredentials.new.should be_a(AWS::Auth::ECSCredentials)
      end
    end

    # Hostnames that resolve only to loopback are accepted, as in Go. Fail-closed:
    # a DNS failure or any non-loopback address rejects.
    it "accepts `localhost` (resolves only to loopback addresses)" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "http://localhost:8080/role-creds",
      } of String => String?) do
        AWS::Auth::ECSCredentials.new.should be_a(AWS::Auth::ECSCredentials)
      end
    end

    it "rejects a hostname that resolves to a public address" do
      # The resolver reads 134744072 as 8.8.8.8, without a DNS query.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "http://134744072/leak",
      } of String => String?) do
        expect_raises(AWS::Auth::ECSCredentialsFullURIInvalidError, /not loopback/) do
          AWS::Auth::ECSCredentials.new
        end
      end
    end

    it "rejects a hostname that does not resolve, naming the URI" do
      uri = "http://#{"a" * 64}.example/leak"
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => uri,
      } of String => String?) do
        ex = expect_raises(AWS::Auth::ECSCredentialsFullURIInvalidError) do
          AWS::Auth::ECSCredentials.new
        end
        ex.raw_uri.should eq(uri)
        ex.message.not_nil!.should contain(uri)
      end
    end

    it "rejects http://169.254.169.254 (IMDS endpoint — wrong link-local)" do
      # IMDS (169.254.169.254) via FULL_URI would sidestep IMDSv2's hop-limit
      # protection.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "http://169.254.169.254/latest/meta-data/iam/security-credentials/role",
      } of String => String?) do
        expect_raises(AWS::Auth::ECSCredentialsFullURIInvalidError, /not loopback/) do
          AWS::Auth::ECSCredentials.new
        end
      end
    end

    it "rejects unsupported schemes (ftp, file, etc.)" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "ftp://169.254.170.2/role",
      } of String => String?) do
        expect_raises(AWS::Auth::ECSCredentialsFullURIInvalidError, /unsupported scheme/) do
          AWS::Auth::ECSCredentials.new
        end
      end
    end
  end

  describe "URI selection when both env vars are set" do
    it "treats an exported-empty RELATIVE_URI as absent, deferring to FULL_URI" do
      # An empty RELATIVE_URI (an unsubstituted CI export) is treated as unset
      # and FULL_URI is used.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "http://169.254.170.23/creds",
        "AWS_CONTAINER_AUTHORIZATION_TOKEN"      => nil,
        "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE" => nil,
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new
        seen_host : String? = nil
        StubHTTP.wrap do
          StubHTTP.stub(:get, "http://169.254.170.23/creds").to_return do |request|
            seen_host = request.headers["Host"]?
            ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
          end
          provider.credentials
        end
        seen_host.not_nil!.should eq("169.254.170.23")
      end
    end

    it "prefers RELATIVE_URI (link-local) over FULL_URI when both are set" do
      # RELATIVE wins when both are set, per
      # https://docs.aws.amazon.com/sdkref/latest/guide/feature-container-credentials.html
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/relative-wins",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => "http://other.example.com/should-not-be-hit",
        "AWS_CONTAINER_AUTHORIZATION_TOKEN"      => nil,
        "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE" => nil,
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new
        seen_uri : URI? = nil
        StubHTTP.wrap do
          StubHTTP.stub(:get, "http://169.254.170.2/v2/credentials/relative-wins").to_return do |request|
            seen_uri = URI.parse(request.resource)
            ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
          end
          provider.credentials
        end
        seen_uri.not_nil!.path.should eq("/v2/credentials/relative-wins")
      end
    end
  end

  describe "#refresh" do
    it "fetches credentials from the relative URI endpoint" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/abc",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
        "AWS_CONTAINER_AUTHORIZATION_TOKEN"      => nil,
        "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE" => nil,
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new

        StubHTTP.wrap do
          StubHTTP.stub(:get, "http://169.254.170.2/v2/credentials/abc").to_return(status: 200, body: SUCCESS_BODY)
          creds = provider.credentials
          creds.access_key_id.should eq("ASIA_ECS")
          creds.session_token.should eq("session-ecs")
        end
      end
    end

    it "reads the auth token from AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE when set" do
      # EKS Pod Identity writes a rotating token file; it takes precedence over
      # the inline AWS_CONTAINER_AUTHORIZATION_TOKEN.
      token_path = ::File.tempname("ecs-auth-token", "")
      ::File.write(token_path, "file-rotated-token\n")
      begin
        AuthSpecHelpers.with_isolated_aws({
          "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/eks",
          "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
          "AWS_CONTAINER_AUTHORIZATION_TOKEN"      => "env-token-loses",
          "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE" => token_path,
        } of String => String?) do
          provider = AWS::Auth::ECSCredentials.new

          seen_authorization : String? = nil
          StubHTTP.wrap do
            StubHTTP.stub(:get, "http://169.254.170.2/v2/credentials/eks").to_return do |request|
              seen_authorization = request.headers["Authorization"]?
              ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
            end
            provider.credentials
          end
          # The file wins, with the trailing newline stripped.
          seen_authorization.should eq("file-rotated-token")
        end
      ensure
        ::File.delete(token_path) if ::File.exists?(token_path)
      end
    end

    it "falls through to the inline token when AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE is exported empty" do
      # An empty path is treated as unset (`.presence`), not passed to `File.read`.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/eks",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
        "AWS_CONTAINER_AUTHORIZATION_TOKEN"      => "inline-fallback",
        "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE" => "",
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new
        seen_authorization : String? = nil
        StubHTTP.wrap do
          StubHTTP.stub(:get, "http://169.254.170.2/v2/credentials/eks").to_return do |request|
            seen_authorization = request.headers["Authorization"]?
            ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
          end
          provider.credentials
        end
        seen_authorization.should eq("inline-fallback")
      end
    end

    it "rejects an AWS_CONTAINER_CREDENTIALS_RELATIVE_URI that doesn't start with /" do
      # The value becomes the URI path verbatim, so it must start with `/`.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "..//something",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
      } of String => String?) do
        expect_raises(AWS::Auth::ECSCredentialsConfigurationError, /must begin with/) do
          AWS::Auth::ECSCredentials.new
        end
      end
    end

    it "rejects an authorization token containing embedded CRLF" do
      # A CRLF in a sidecar-written token would split the header on the wire.
      # Go v2 rejects it too.
      token_path = ::File.tempname("ecs-malicious-token", "")
      ::File.write(token_path, "good-token\r\nInjected-Header: evil\n")
      begin
        AuthSpecHelpers.with_isolated_aws({
          "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/x",
          "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
          "AWS_CONTAINER_AUTHORIZATION_TOKEN"      => nil,
          "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE" => token_path,
        } of String => String?) do
          provider = AWS::Auth::ECSCredentials.new
          expect_raises(AWS::Auth::ECSCredentialsConfigurationError, /CR\/LF/) do
            provider.credentials
          end
        end
      ensure
        ::File.delete(token_path) if ::File.exists?(token_path)
      end
    end

    it "rejects an inline AWS_CONTAINER_AUTHORIZATION_TOKEN containing CRLF" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/x",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
        "AWS_CONTAINER_AUTHORIZATION_TOKEN"      => "good\nInjected: evil",
        "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE" => nil,
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new
        expect_raises(AWS::Auth::ECSCredentialsConfigurationError, /CR\/LF/) do
          provider.credentials
        end
      end
    end

    it "sends no Authorization header when both env vars are exported empty" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/eks",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
        "AWS_CONTAINER_AUTHORIZATION_TOKEN"      => "",
        "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE" => "",
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new
        seen_authorization : String? = nil
        seen_authorization_set = false
        StubHTTP.wrap do
          StubHTTP.stub(:get, "http://169.254.170.2/v2/credentials/eks").to_return do |request|
            seen_authorization = request.headers["Authorization"]?
            seen_authorization_set = true
            ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
          end
          provider.credentials
        end
        seen_authorization_set.should be_true
        seen_authorization.should be_nil
      end
    end

    it "raises ECSCredentialsConfigurationError when neither URI is set" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => nil,
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
      } of String => String?) do
        expect_raises(AWS::Auth::ECSCredentialsConfigurationError, /neither/) { AWS::Auth::ECSCredentials.new }
      end
    end

    it "retries the credentials fetch on a transient 503" do
      # The endpoint can 503 under host load or during an agent restart.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/abc",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
        "AWS_CONTAINER_AUTHORIZATION_TOKEN"      => nil,
        "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE" => nil,
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new

        calls = 0
        StubHTTP.wrap do
          StubHTTP.stub(:get, "http://169.254.170.2/v2/credentials/abc").to_return do |_request|
            calls += 1
            calls < 3 ? ::HTTP::Client::Response.new(503, body: "") : ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
          end
          provider.credentials.access_key_id.should eq("ASIA_ECS")
        end
        calls.should eq(3)
      end
    end

    it "sends the auth token when AWS_CONTAINER_AUTHORIZATION_TOKEN is set" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/xyz",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
        "AWS_CONTAINER_AUTHORIZATION_TOKEN"      => "container-auth-token",
        "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE" => nil,
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new

        seen_authorization : String? = nil
        StubHTTP.wrap do
          StubHTTP.stub(:get, "http://169.254.170.2/v2/credentials/xyz").to_return do |request|
            seen_authorization = request.headers["Authorization"]?
            ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
          end
          provider.credentials
        end
        seen_authorization.should eq("container-auth-token")
      end
    end
  end

  # As in Go, a body with only AccessKeyId + SecretAccessKey (e.g. a local
  # agent issuing long-lived keys) is valid; `Token`, `RoleArn`, and
  # `Expiration` are optional.
  describe "static (non-rotating) endpoint responses" do
    it "accepts a response without Token / RoleArn / Expiration" do
      static_body = %({"AccessKeyId":"AKIA_STATIC","SecretAccessKey":"static-secret"})
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/static",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new
        StubHTTP.wrap do
          StubHTTP.stub(:get, "http://169.254.170.2/v2/credentials/static").to_return(status: 200, body: static_body)
          creds = provider.credentials
          creds.access_key_id.should eq("AKIA_STATIC")
          creds.secret_access_key.should eq("static-secret")
          creds.session_token.should be_nil
          creds.expiration.should be_nil
        end
      end
    end

    it "propagates AccountId into Credentials when the response carries it" do
      body_with_account = %({"AccessKeyId":"ASIA_X","SecretAccessKey":"s","Token":"t","AccountId":"123456789012"})
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/with-account",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new
        StubHTTP.wrap do
          StubHTTP.stub(:get, "http://169.254.170.2/v2/credentials/with-account").to_return(status: 200, body: body_with_account)
          provider.credentials.account_id.should eq("123456789012")
        end
      end
    end
  end

  describe "non-success HTTP status handling" do
    it "raises CredentialMetadataFetchError on 404 (task-role unconfigured)" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/xyz",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new
        StubHTTP.wrap do
          StubHTTP.stub(:get, "http://169.254.170.2/v2/credentials/xyz").to_return(status: 404, body: "not found")
          ex = expect_raises(AWS::Auth::CredentialMetadataFetchError) { provider.credentials }
          ex.status_code.should eq(404)
          ex.message.not_nil!.should contain("ECS")
          # The body is quoted, not parsed.
          ex.message.not_nil!.should contain("not found")
        end
      end
    end

    # The parse-error message must not echo the body: field order isn't
    # guaranteed and truncation is not redaction. The body is non-JSON so the
    # parse fails at position 1 and the sentinel lies within the 200-char
    # message truncation window.
    it "reports an unparseable 200 body as CredentialMetadataFetchError, without echoing it" do
      leaked_secret = "AKIA_LEAK_INTO_LOGS"
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/xyz",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new
        StubHTTP.wrap do
          StubHTTP.stub(:get, "http://169.254.170.2/v2/credentials/xyz").to_return(
            status: 200,
            body: "#{leaked_secret}_not_valid_json",
          )
          ex = expect_raises(AWS::Auth::CredentialMetadataFetchError) { provider.credentials }
          ex.status_code.should eq(200)
          ex.message.not_nil!.should contain("ECS")
          ex.message.not_nil!.should contain("failed to parse")
          ex.message.not_nil!.should_not contain(leaked_secret)
        end
      end
    end
  end

  describe "static stability" do
    it "serves recently expired credentials while the endpoint is failing" do
      expired = %({"AccessKeyId":"ASIA_ECS","SecretAccessKey":"s","Token":"t","Expiration":"#{(Time.utc - 1.minute).to_rfc3339}"})
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/credentials/abc",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
      } of String => String?) do
        provider = AWS::Auth::ECSCredentials.new
        calls = 0
        StubHTTP.wrap do
          StubHTTP.stub(:get, "http://169.254.170.2/v2/credentials/abc").to_return do |_request|
            calls += 1
            calls == 1 ? ::HTTP::Client::Response.new(200, body: expired) : ::HTTP::Client::Response.new(404, body: "")
          end
          provider.refresh
          creds = provider.credentials
          creds.access_key_id.should eq("ASIA_ECS")
          creds.expiration.not_nil!.should be > Time.utc
        end
        calls.should eq(2)
      end
    end
  end

  describe "#async_refresh?" do
    it "stays on the blocking tier" do
      # Link-local, short timeouts, and static stability, as for IMDS.
      AuthSpecHelpers.with_isolated_aws({
        "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI" => "/v2/creds",
        "AWS_CONTAINER_CREDENTIALS_FULL_URI"     => nil,
      } of String => String?) do
        AWS::Auth::ECSCredentials.new.async_refresh?.should be_false
      end
    end
  end
end
