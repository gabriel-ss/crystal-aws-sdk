require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/core/clients/pooled_client"

# The `Config` and global observability hooks fire with the right fields.
# A minimal PooledClient drives dispatch without a protocol layer.
private class TestClient
  include AWS::PooledClient

  def initialize(@config = AWS::Config.new)
    @endpoint_prefix = "execute-api"
    @endpoint_resolver = AWS::EndpointResolver.new(@endpoint_prefix)
    @endpoint = @endpoint_resolver.resolve_base(@config)
    @signer = AWS::Core::SigV4Signer.new(@endpoint_prefix, @config.region, @config.credentials_provider)
    @retry_token_bucket = AWS::RetryTokenBucket.new
    @pipeline = AWS::PooledClient.default_pipeline(@signer, token_bucket: @retry_token_bucket, config: @config)
    @connection_pool = AWS::PooledClient.build_pools(@endpoint, @config)
  end

  # Generated clients emit this; here the partition-based host is used.
  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params, static_endpoint_params, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    ::AWS::Endpoints::ResolvedEndpoint.new(url: ::AWS::EndpointResolver.new("execute-api").resolve_base(config))
  end

  def fire(method : String = "GET", path : String = "/") : HTTP::Client::Response
    request = HTTP::Request.new(method, path, HTTP::Headers.new)
    dispatch(
      request, "TestOperation",
      endpoint_params: AWS::EndpointResolver::EndpointParams.new,
      static_endpoint_params: AWS::EndpointResolver::EndpointParams.new,
    )
  end
end

private def base_config(
  on_request : (AWS::Observability::RequestHook | Array(AWS::Observability::RequestHook))? = nil,
  on_response : (AWS::Observability::ResponseHook | Array(AWS::Observability::ResponseHook))? = nil,
  on_error : (AWS::Observability::ErrorHook | Array(AWS::Observability::ErrorHook))? = nil,
  max_attempts : Int32? = nil,
)
  AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
    http: AWS::Config::HTTP.new(connect_timeout: 1.seconds, read_timeout: 1.seconds),
    on_request: on_request,
    on_response: on_response,
    on_error: on_error,
    max_attempts: max_attempts,
  )
end

# Sends one request whose connection is reset. A single attempt, so no backoff.
private def fire_into_reset(config : AWS::Config) : AWS::NetworkError
  StubHTTP.wrap do
    StubHTTP.stub(:any, /.*/).to_return { |_request| raise ::IO::Error.new("connection reset") }
    expect_raises(AWS::NetworkError, /connection reset/) { TestClient.new(config).fire }
  end
end

describe "AWS::Config observability hooks" do
  it "fires on_request and on_response on a successful call" do
    seen_request : AWS::Observability::RequestEvent? = nil
    seen_response : AWS::Observability::ResponseEvent? = nil

    config = base_config(
      on_request: ->(event : AWS::Observability::RequestEvent) {
        seen_request = event
        nil
      },
      on_response: ->(event : AWS::Observability::ResponseEvent) {
        seen_response = event
        nil
      },
    )

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: "ok")
      TestClient.new(config).fire
    end

    seen_request.should_not be_nil
    seen_request.not_nil!.operation.should eq("TestOperation")
    seen_request.not_nil!.service.should eq("execute-api")
    seen_request.not_nil!.region.should eq("us-east-1")
    seen_request.not_nil!.attempt.should eq(0)

    seen_response.should_not be_nil
    seen_response.not_nil!.response.status_code.should eq(200)
    seen_response.not_nil!.duration.should be >= Time::Span.zero
    # Pool wait is reported once a connection was acquired.
    pool_wait = seen_response.not_nil!.pool_wait
    pool_wait.should_not be_nil
    pool_wait.not_nil!.should be >= Time::Span.zero
    pool_wait.not_nil!.should be <= seen_response.not_nil!.duration
  end

  it "fires on_request once per attempt across retries" do
    request_attempts = [] of Int32
    response_attempts = [] of Int32

    config = base_config(
      on_request: ->(event : AWS::Observability::RequestEvent) {
        request_attempts << event.attempt
        nil
      },
      on_response: ->(event : AWS::Observability::ResponseEvent) {
        response_attempts << event.attempt
        nil
      },
    )

    call_count = 0
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do
        call_count += 1
        if call_count < 3
          ::HTTP::Client::Response.new(503, body: "")
        else
          ::HTTP::Client::Response.new(200, body: "ok")
        end
      end

      TestClient.new(config).fire
    end

    request_attempts.should eq([0, 1, 2])
    response_attempts.should eq([0, 1, 2])
  end

  it "fires on_error, and not on_response, when the wire raises a transport exception" do
    errors = [] of AWS::Observability::ErrorEvent
    responses = 0
    fire_into_reset(base_config(
      on_response: ->(_event : AWS::Observability::ResponseEvent) { responses += 1; nil },
      on_error: ->(event : AWS::Observability::ErrorEvent) { errors << event; nil },
      max_attempts: 1,
    ))

    responses.should eq(0)
    errors.size.should eq(1)
    errors[0].operation.should eq("TestOperation")
    errors[0].attempt.should eq(0)
    errors[0].error.should be_a(::IO::Error)
  end

  it "is a no-op when no hooks are set (default config)" do
    config = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
    )
    config.on_request.should be_nil
    config.on_response.should be_nil
    config.on_error.should be_nil

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: "ok")
      TestClient.new(config).fire
    end
  end

  it "swallows an on_request hook exception instead of failing the request" do
    # A failing hook must not fail the request or consume a retry token.
    on_request = ->(_event : AWS::Observability::RequestEvent) {
      raise "logger ate it"
    }
    config = base_config(on_request: on_request)
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: "ok")
      # The hook's exception is logged at warn level.
      response = TestClient.new(config).fire
      response.status_code.should eq(200)
    end
  end

  it "swallows an on_response hook exception" do
    config = base_config(on_response: ->(_event : AWS::Observability::ResponseEvent) { raise "logger ate it" })
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: "ok")
      TestClient.new(config).fire.status_code.should eq(200)
    end
  end

  it "surfaces the transport error, not an on_error hook's exception" do
    fire_into_reset(base_config(
      on_error: ->(_event : AWS::Observability::ErrorEvent) { raise "logger ate it" },
      max_attempts: 1,
    ))
  end

  it "preserves hooks across Config#with overrides" do
    on_request = ->(_event : AWS::Observability::RequestEvent) { nil }
    base = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("X", "Y"),
      on_request: on_request,
    )
    overridden = base.with(endpoint_url: "https://localhost:9999/")
    # The constructor normalizes a bare proc to a one-element list.
    overridden.on_request.should eq([on_request])
  end

  it "accepts an array of hooks and fires each one" do
    # Hooks are additive, so tracing and metrics can coexist.
    calls = [] of String
    config = base_config(on_request: [
      ->(_event : AWS::Observability::RequestEvent) { calls << "metrics"; nil },
      ->(_event : AWS::Observability::RequestEvent) { calls << "tracing"; nil },
    ])
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: "ok")
      TestClient.new(config).fire
    end
    calls.should eq(["metrics", "tracing"])
  end

  describe "process-global hooks" do
    it "fires for a config that sets no hooks of its own" do
      seen = [] of String
      AWS::Observability.on_request { |event| seen << "request:#{event.operation}" }
      AWS::Observability.on_response { |event| seen << "response:#{event.response.status_code}" }
      begin
        StubHTTP.wrap do
          StubHTTP.stub(:any, /.*/).to_return(status: 200, body: "ok")
          TestClient.new(base_config).fire
        end
      ensure
        AWS::Observability.clear_global_hooks
      end
      seen.should eq(["request:TestOperation", "response:200"])
    end

    it "fires hooks registered AFTER the client was constructed (late-bound lookup)" do
      # Global hooks are looked up per request, so clients built before the
      # hook was registered still fire it.
      seen = 0
      client = TestClient.new(base_config)
      AWS::Observability.on_request { |_event| seen += 1 }
      begin
        StubHTTP.wrap do
          StubHTTP.stub(:any, /.*/).to_return(status: 200, body: "ok")
          client.fire
        end
      ensure
        AWS::Observability.clear_global_hooks
      end
      seen.should eq(1)
    end

    it "is suppressed by an explicit empty hook list on the config (per-client opt-out)" do
      global_calls = 0
      AWS::Observability.on_request { |_event| global_calls += 1 }
      begin
        config = base_config(on_request: [] of AWS::Observability::RequestHook)
        StubHTTP.wrap do
          StubHTTP.stub(:any, /.*/).to_return(status: 200, body: "ok")
          TestClient.new(config).fire
        end
      ensure
        AWS::Observability.clear_global_hooks
      end
      global_calls.should eq(0)
    end

    it "fires global hooks first, then the config's own (additive)" do
      calls = [] of String
      AWS::Observability.on_request { |_event| calls << "global" }
      begin
        config = base_config(
          on_request: ->(_event : AWS::Observability::RequestEvent) { calls << "config"; nil },
        )
        StubHTTP.wrap do
          StubHTTP.stub(:any, /.*/).to_return(status: 200, body: "ok")
          TestClient.new(config).fire
        end
      ensure
        AWS::Observability.clear_global_hooks
      end
      calls.should eq(["global", "config"])
    end

    it "keeps firing later hooks when an earlier one raises" do
      # Each subscriber is isolated: one raising does not silence the others.
      survivor_calls = 0
      AWS::Observability.on_request { |_event| raise "exporter down" }
      AWS::Observability.on_request { |_event| survivor_calls += 1 }
      begin
        StubHTTP.wrap do
          StubHTTP.stub(:any, /.*/).to_return(status: 200, body: "ok")
          response = TestClient.new(base_config).fire
          response.status_code.should eq(200)
        end
      ensure
        AWS::Observability.clear_global_hooks
      end
      survivor_calls.should eq(1)
    end

    it "fires global on_error hooks for transport failures" do
      errors = [] of AWS::Observability::ErrorEvent
      AWS::Observability.on_error { |event| errors << event }
      begin
        fire_into_reset(base_config(max_attempts: 1))
      ensure
        AWS::Observability.clear_global_hooks
      end
      errors.map(&.operation).should eq(["TestOperation"])
      errors[0].error.should be_a(::IO::Error)
    end
  end

  describe ".redact_headers" do
    {
      "Authorization",
      "Proxy-Authorization",
      "Proxy-Authenticate",
      "Cookie",
      "Set-Cookie",
      "X-Amz-Security-Token",
      # S3 Express session credential, set by `S3ExpressMiddleware` and the presigner.
      "x-amz-s3session-token",
      # SSO OIDC access token, sole auth for the SSO portal calls.
      "x-amz-sso_bearer_token",
      # S3 SSE-C keys, for the object and for a CopyObject source.
      "x-amz-server-side-encryption-customer-key",
      "x-amz-server-side-encryption-customer-key-md5",
      "x-amz-copy-source-server-side-encryption-customer-key",
      "x-amz-copy-source-server-side-encryption-customer-key-md5",
      # WorkDocs user token, distinct from SigV4's `Authorization`.
      "Authentication",
    }.each do |name|
      it "redacts #{name}" do
        AWS::Observability.redact_headers(HTTP::Headers{name => "secret"}).get(name).should eq(["[REDACTED]"])
      end
    end

    it "keeps other headers" do
      headers = HTTP::Headers{"X-Amz-Date" => "20260101T000000Z", "Content-Type" => "application/json"}
      AWS::Observability.redact_headers(headers).should eq(headers)
    end

    it "matches sensitive header names case-insensitively" do
      headers = HTTP::Headers{
        "authorization"        => "lower",
        "AUTHORIZATION"        => "upper",
        "X-Amz-Security-Token" => "mixed",
      }
      redacted = AWS::Observability.redact_headers(headers)
      redacted["authorization"]?.should eq "[REDACTED]"
      redacted["X-Amz-Security-Token"]?.should eq "[REDACTED]"
    end

    it "honors the `extra` list for service-specific sensitive headers" do
      headers = HTTP::Headers{
        "X-My-Auth"    => "secret-thing",
        "Content-Type" => "application/json",
      }
      redacted = AWS::Observability.redact_headers(headers, extra: ["X-My-Auth"])
      redacted["X-My-Auth"].should eq "[REDACTED]"
      redacted["Content-Type"].should eq "application/json"
    end

    it "preserves multi-value non-sensitive headers" do
      # `HTTP::Headers` is a multimap; every value of a non-sensitive header
      # is kept.
      headers = HTTP::Headers.new
      headers.add("X-Custom", "v1")
      headers.add("X-Custom", "v2")
      headers.add("X-Custom", "v3")
      redacted = AWS::Observability.redact_headers(headers)
      redacted.get("X-Custom").should eq(["v1", "v2", "v3"])
    end

    it "does not mutate the input headers" do
      headers = HTTP::Headers{"Authorization" => "secret"}
      AWS::Observability.redact_headers(headers)
      headers["Authorization"].should eq "secret"
    end
  end
end
