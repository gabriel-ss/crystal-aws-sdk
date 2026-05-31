require "../../spec_helper"
require "../../support/stub_http"
require "http/server"
require "./spec_helpers"
require "../../../src/aws-sdk/core/auth"

# `AssumeRoleCredentials` dispatches through the generated `AWS::STS::Client`;
# StubHTTP stubs the STS endpoint.

private SUCCESS_BODY = <<-XML
  <AssumeRoleResponse xmlns="https://sts.amazonaws.com/doc/2011-06-15/">
    <AssumeRoleResult>
      <Credentials>
        <AccessKeyId>ASIA_FROM_STS</AccessKeyId>
        <SecretAccessKey>secret-from-sts</SecretAccessKey>
        <SessionToken>session-token-from-sts</SessionToken>
        <Expiration>2030-01-01T00:00:00Z</Expiration>
      </Credentials>
      <AssumedRoleUser>
        <AssumedRoleId>AROAEXAMPLEID:default-session</AssumedRoleId>
        <Arn>arn:aws:sts::111122223333:assumed-role/Admin/default-session</Arn>
      </AssumedRoleUser>
    </AssumeRoleResult>
    <ResponseMetadata>
      <RequestId>req-id-success</RequestId>
    </ResponseMetadata>
  </AssumeRoleResponse>
  XML

private ERROR_BODY = <<-XML
  <ErrorResponse xmlns="https://sts.amazonaws.com/doc/2011-06-15/">
    <Error>
      <Type>Sender</Type>
      <Code>AccessDenied</Code>
      <Message>User arn:aws:iam::123:user/bob is not authorized to perform sts:AssumeRole</Message>
    </Error>
    <RequestId>req-id-error</RequestId>
  </ErrorResponse>
  XML

# Only the stubbed request is allowed; anything else raises.
private def with_stubbed_sts(method : Symbol, url : ::Regex, status : Int32, body : String, &)
  StubHTTP.wrap do
    StubHTTP.stub(method, url).to_return(status: status, body: body)
    yield
  end
end

# A caller whose timeout can fire while its request is in flight.
private class TimedCaller
  include ::AWS::CancellableContext
  getter handle = ::AWS::CancellationHandle.new

  def cancelled? : Bool
    @handle.cancelled?
  end

  def attempt_cancelled? : Bool
    false
  end

  def cancel_handles_snapshot : Array(::AWS::CancellationHandle)
    [@handle]
  end
end

describe AWS::Auth::AssumeRoleCredentials do
  source = AWS::Auth::StaticCredentials.new("AKIA_SOURCE", "source-secret")

  # Other callers share the result, so it must not depend on who asked first.
  it "completes the refresh when the caller that started it times out" do
    caller = TimedCaller.new
    requests = 0
    server = HTTP::Server.new do |context|
      requests += 1
      caller.handle.cancel!
      context.response.content_type = "text/xml"
      context.response.print SUCCESS_BODY
    end
    address = server.bind_tcp("127.0.0.1", 0)
    spawn { server.listen }

    provider = AWS::Auth::AssumeRoleCredentials.new(
      region: "us-east-1",
      source_credential_provider: source,
      role_arn: "arn:aws:iam::123:role/Admin",
      sts_endpoint_url: "http://#{address}",
    )
    AWS::CancellationContext.with(caller) do
      provider.credentials.access_key_id.should eq("ASIA_FROM_STS")
    end
    provider.credentials.access_key_id.should eq("ASIA_FROM_STS")
    requests.should eq(1)
  ensure
    server.try(&.close)
  end

  describe "#refresh (success)" do
    it "parses the STS response and stores fresh credentials" do
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/Admin",
      )

      with_stubbed_sts(:post, /sts\.us-east-1\.amazonaws\.com/, 200, SUCCESS_BODY) do
        creds = provider.credentials
        creds.access_key_id.should eq("ASIA_FROM_STS")
        creds.secret_access_key.should eq("secret-from-sts")
        creds.session_token.should eq("session-token-from-sts")
        creds.expiration.not_nil!.should eq(Time.utc(2030, 1, 1, 0, 0, 0))
      end
    end

    it "extracts account_id from AssumedRoleUser.Arn" do
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::111122223333:role/Admin",
      )

      with_stubbed_sts(:post, /sts\.us-east-1\.amazonaws\.com/, 200, SUCCESS_BODY) do
        provider.credentials.account_id.should eq("111122223333")
      end
    end

    it "sends the role, session name, duration, policy and external ID in the AssumeRole request" do
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/Wire",
        role_session_name: "pinned-session-name",
        duration: 1.hour,
        policy: %({"Version":"2012-10-17"}),
        external_id: "deputy-token",
      )

      seen_body : String? = nil
      StubHTTP.wrap do
        StubHTTP.stub(:post, /sts\.us-east-1\.amazonaws\.com/).to_return do |request|
          seen_body = request.body.try(&.gets_to_end)
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        provider.credentials
      end

      params = ::URI::Params.parse(seen_body.not_nil!)
      params["Action"].should eq("AssumeRole")
      params["Version"].should eq("2011-06-15")
      params["RoleArn"].should eq("arn:aws:iam::123:role/Wire")
      params["RoleSessionName"].should eq("pinned-session-name")
      params["DurationSeconds"].should eq("3600")
      params["Policy"].should eq(%({"Version":"2012-10-17"}))
      params["ExternalId"].should eq("deputy-token")
    end

    it "invokes `before_refresh` before every STS call (MFA token rotation)" do
      # As Ruby's `before_refresh`: called with `self` before each refresh so a
      # caller can rotate fields such as a ~30s MFA OTP. `refresh` is called
      # directly to bypass the cache.
      counter = 0
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/MfaGuarded",
        mfa_serial: "arn:aws:iam::123:mfa/alice",
        before_refresh: ->(cred : AWS::Auth::AssumeRoleCredentials) do
          counter += 1
          cred.mfa_token_code = "otp-#{counter}"
          nil
        end,
      )

      seen_bodies = [] of String
      StubHTTP.wrap do
        StubHTTP.stub(:post, /sts\.us-east-1\.amazonaws\.com/).to_return do |request|
          seen_bodies << (request.body.try(&.gets_to_end) || "")
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        provider.refresh
        provider.refresh
      end

      counter.should eq(2)
      params1 = ::URI::Params.parse(seen_bodies[0])
      params2 = ::URI::Params.parse(seen_bodies[1])
      params1["SerialNumber"].should eq("arn:aws:iam::123:mfa/alice")
      params1["TokenCode"].should eq("otp-1")
      params2["TokenCode"].should eq("otp-2")
    end

    it "raises before calling STS when an MFA device has no token source" do
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/MfaGuarded",
        mfa_serial: "arn:aws:iam::123:mfa/alice",
      )

      # No stub: a request would raise `BadRequest` instead.
      StubHTTP.wrap do
        expect_raises(AWS::Error, /requires a token source/) { provider.credentials }
      end
    end

    it "encodes spaces in form values as %20, not + (RFC 3986)" do
      # The awsQuery protocol requires RFC 3986 encoding (spaces as `%20`), which
      # matters for `Policy` JSON with spaces.
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/Spaces",
        policy: %({"Version": "2012-10-17"}),
      )

      seen_body : String? = nil
      StubHTTP.wrap do
        StubHTTP.stub(:post, /sts\.us-east-1\.amazonaws\.com/).to_return do |request|
          seen_body = request.body.try(&.gets_to_end)
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        provider.credentials
      end

      seen_body.not_nil!.should contain("%20")
      seen_body.not_nil!.should_not match(/Policy=[^&]*\+/)
    end

    it "defaults RoleSessionName to a UUID-suffixed name when not passed" do
      # Concurrent refreshes must not collide on RoleSessionName.
      seen_sessions = [] of String
      StubHTTP.wrap do
        StubHTTP.stub(:post, /sts\.us-east-1\.amazonaws\.com/).to_return do |request|
          body = request.body.try(&.gets_to_end).not_nil!
          seen_sessions << ::URI::Params.parse(body)["RoleSessionName"]
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end

        2.times do
          provider = AWS::Auth::AssumeRoleCredentials.new(
            region: "us-east-1",
            source_credential_provider: source,
            role_arn: "arn:aws:iam::123:role/UUIDed",
          )
          provider.credentials
        end
      end

      seen_sessions.size.should eq(2)
      seen_sessions[0].should start_with("aws-crystal-session-")
      seen_sessions[0].should_not eq(seen_sessions[1])
    end
  end

  describe "#refresh (signing)" do
    it "signs the AssumeRole request with SigV4 using the source credentials" do
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "eu-central-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/Signed",
      )

      seen_authorization : String? = nil
      StubHTTP.wrap do
        StubHTTP.stub(:post, /sts\.eu-central-1\.amazonaws\.com/).to_return do |request|
          seen_authorization = request.headers["Authorization"]?
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        provider.credentials
      end

      seen_authorization.not_nil!.should start_with("AWS4-HMAC-SHA256 ")
      seen_authorization.not_nil!.should contain("/sts/aws4_request")
      seen_authorization.not_nil!.should contain("Credential=AKIA_SOURCE/")
    end
  end

  describe "#refresh (error envelope)" do
    it "wraps a typed STS error as STSAuthenticationError with the parsed fields" do
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/NotAllowed",
      )

      with_stubbed_sts(:post, /sts\.us-east-1\.amazonaws\.com/, 403, ERROR_BODY) do
        err = expect_raises(AWS::Auth::STSAuthenticationError) { provider.credentials }
        err.aws_error_code.should eq("AccessDenied")
        err.aws_error_type.should eq("Sender")
        err.aws_request_id.should eq("req-id-error")
        err.http_status_code.should eq(403)
        err.message.not_nil!.should contain("is not authorized")
        # The typed STS error is kept as `#cause`.
        err.cause.should be_a(AWS::STS::ServiceError)
      end
    end
  end

  describe "STS host partition routing" do
    it "routes cn-* regions to the .com.cn DNS suffix" do
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "cn-north-1",
        source_credential_provider: source,
        role_arn: "arn:aws-cn:iam::123:role/Admin",
      )
      with_stubbed_sts(:post, /sts\.cn-north-1\.amazonaws\.com\.cn/, 200, SUCCESS_BODY) do
        creds = provider.credentials
        creds.access_key_id.should eq("ASIA_FROM_STS")
      end
    end

    it "routes us-gov-* regions to the commercial-suffix .com (GovCloud convention)" do
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-gov-west-1",
        source_credential_provider: source,
        role_arn: "arn:aws-us-gov:iam::123:role/Admin",
      )
      with_stubbed_sts(:post, /sts\.us-gov-west-1\.amazonaws\.com/, 200, SUCCESS_BODY) do
        creds = provider.credentials
        creds.access_key_id.should eq("ASIA_FROM_STS")
      end
    end

    it "honors use_fips: true (profile-driven FIPS routing)" do
      # A commercial region, because aws-us-gov's regional STS endpoint already
      # is FIPS and has no `-fips` form.
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/Admin",
        use_fips: true,
      )
      with_stubbed_sts(:post, /sts-fips\.us-east-1\.amazonaws\.com/, 200, SUCCESS_BODY) do
        provider.credentials.access_key_id.should eq("ASIA_FROM_STS")
      end
    end

    it "honors use_dualstack: true" do
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/Admin",
        use_dualstack: true,
      )
      with_stubbed_sts(:post, /sts\.us-east-1\.api\.aws/, 200, SUCCESS_BODY) do
        provider.credentials.access_key_id.should eq("ASIA_FROM_STS")
      end
    end
  end

  describe "sts_endpoint_url override (LocalStack / gateway)" do
    # Dispatch through `EndpointResolver` keeps the override URL's path prefix.
    it "posts against the override URL and preserves its path prefix" do
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/LocalStack",
        sts_endpoint_url: "http://gateway.internal:4566/sts-mirror",
      )

      seen_path : String? = nil
      StubHTTP.wrap do
        StubHTTP.stub(:post, /gateway\.internal:4566/).to_return do |request|
          seen_path = request.resource
          ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
        end
        provider.credentials
      end

      seen_path.not_nil!.should start_with("/sts-mirror")
    end

    # The STS rule set rejects FIPS + custom endpoint, so an explicit override
    # suppresses FIPS/dualstack on the nested Config.
    it "suppresses use_fips + use_dualstack when an endpoint override is set" do
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/Mirror",
        use_fips: true,
        use_dualstack: true,
        sts_endpoint_url: "http://mirror.internal:4566",
      )
      StubHTTP.wrap do
        StubHTTP.stub(:post, /mirror\.internal:4566/).to_return(status: 200, body: SUCCESS_BODY)
        provider.credentials.access_key_id.should eq("ASIA_FROM_STS")
      end
    end

    # An env-sourced override (`AWS_ENDPOINT_URL_STS` / `AWS_ENDPOINT_URL`)
    # suppresses FIPS/dualstack too; otherwise the rule set raises mid-refresh.
    it "suppresses FIPS when the endpoint override comes from AWS_ENDPOINT_URL_STS (direct construction)" do
      AuthSpecHelpers.with_isolated_aws({
        "AWS_ENDPOINT_URL_STS"  => "http://env-mirror.internal:4566",
        "AWS_USE_FIPS_ENDPOINT" => "true",
      } of String => String?) do
        provider = AWS::Auth::AssumeRoleCredentials.new(
          region: "us-east-1",
          source_credential_provider: source,
          role_arn: "arn:aws:iam::123:role/EnvMirror",
        )
        StubHTTP.wrap do
          StubHTTP.stub(:post, /env-mirror\.internal:4566/).to_return(status: 200, body: SUCCESS_BODY)
          provider.credentials.access_key_id.should eq("ASIA_FROM_STS")
        end
      end
    end
  end

  describe "sts_regional_endpoints" do
    it "calls the global STS endpoint in Legacy mode" do
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-west-2",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/Legacy",
        sts_regional_endpoints: AWS::Config::RegionalEndpointMode::Legacy,
      )
      with_stubbed_sts(:post, %r{\Ahttps://sts\.amazonaws\.com/}, 200, SUCCESS_BODY) do
        provider.credentials.access_key_id.should eq("ASIA_FROM_STS")
      end
    end
  end

  describe "direct-construction env fallback" do
    # Direct construction falls back to `AWS_USE_FIPS_ENDPOINT`.
    it "picks up AWS_USE_FIPS_ENDPOINT when use_fips is nil" do
      AuthSpecHelpers.with_isolated_aws({"AWS_USE_FIPS_ENDPOINT" => "true"} of String => String?) do
        provider = AWS::Auth::AssumeRoleCredentials.new(
          region: "us-east-1",
          source_credential_provider: source,
          role_arn: "arn:aws:iam::123:role/Admin",
        )
        with_stubbed_sts(:post, /sts-fips\.us-east-1\.amazonaws\.com/, 200, SUCCESS_BODY) do
          provider.credentials.access_key_id.should eq("ASIA_FROM_STS")
        end
      end
    end
  end

  describe "build_sts_refresh_config" do
    # `Config::HTTP.new` defaults to 60s connect / 60s read. Refresh uses 5s / 10s
    # so a blackholed STS host doesn't hold the refresh mutex for minutes.
    it "threads the auth-specific 5s connect / 10s read timeouts into Config#http" do
      config = AWS::Auth.build_sts_refresh_config(
        credentials_provider: source,
        region: "us-east-1",
      )
      config.http.connect_timeout.should eq(AWS::Auth::DEFAULT_AUTH_CONNECT_TIMEOUT)
      config.http.read_timeout.should eq(AWS::Auth::DEFAULT_AUTH_READ_TIMEOUT)
    end

    # Profile `ignore_configured_endpoint_urls = true` reaches the nested STS
    # Config, so refresh ignores `AWS_ENDPOINT_URL[_STS]` like the data plane.
    # The FIPS suppression check must see the same scrubbed env: otherwise the
    # ignored env URL would turn FIPS off while the request goes to the non-FIPS
    # partition host.
    it "does NOT suppress FIPS when profile ignore-flag scrubs the env URL the sniff would see" do
      AuthSpecHelpers.with_isolated_aws({"AWS_ENDPOINT_URL_STS" => "http://sts-mock.example"}) do
        config = AWS::Auth.build_sts_refresh_config(
          credentials_provider: source,
          region: "us-east-1",
          use_fips: true,
          profile_ignore_configured_endpoint_urls: true,
        )
        config.use_fips?.should be_true
        result = AWS::STS::Client.resolve_endpoint(config)
        result.url.host.should eq("sts-fips.us-east-1.amazonaws.com")
      end
    end
  end

  describe "malformed 200 response" do
    # A success body missing a required credential field raises
    # `STSAuthenticationError`, like the error path.
    it "raises STSAuthenticationError when Credentials.AccessKeyId is empty" do
      malformed = <<-XML
        <AssumeRoleResponse xmlns="https://sts.amazonaws.com/doc/2011-06-15/">
          <AssumeRoleResult>
            <Credentials>
              <AccessKeyId></AccessKeyId>
              <SecretAccessKey>x</SecretAccessKey>
              <SessionToken>x</SessionToken>
              <Expiration>2030-01-01T00:00:00Z</Expiration>
            </Credentials>
          </AssumeRoleResult>
        </AssumeRoleResponse>
        XML
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/Malformed",
      )
      with_stubbed_sts(:post, /sts\.us-east-1\.amazonaws\.com/, 200, malformed) do
        err = expect_raises(AWS::Auth::STSAuthenticationError) { provider.credentials }
        err.message.not_nil!.should contain("AccessKeyId")
      end
    end
  end

  describe "#async_refresh?" do
    it "opts into background refresh for a plain assume-role provider" do
      # The STS round-trip is worth moving off the request path.
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/Admin",
      )
      provider.async_refresh?.should be_true
    end

    it "opts OUT when an MFA device is configured" do
      # `before_refresh` is how callers supply a fresh OTP, and firing
      # it from a detached fiber would prompt for a token code with no
      # request waiting on the answer.
      provider = AWS::Auth::AssumeRoleCredentials.new(
        region: "us-east-1",
        source_credential_provider: source,
        role_arn: "arn:aws:iam::123:role/Admin",
        mfa_serial: "arn:aws:iam::123:mfa/device",
        mfa_token_code: "123456",
      )
      provider.async_refresh?.should be_false
    end
  end
end
