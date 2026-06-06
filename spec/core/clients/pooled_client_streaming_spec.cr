require "../../spec_helper"
require "../../support/stub_http"
require "digest/sha256"
require "../../support/middleware_context"
require "../../../src/aws-sdk/s3"
require "../../../src/aws-sdk/bedrockruntime"
require "../../../src/aws-sdk/cloudwatchlogs"
require "../../../src/aws-sdk/core/clients/pooled_client"

# `PooledClient#stream_dispatch` and the checksum gate for streamed responses.

# SHA-256 of the empty string.
private EMPTY_BODY_SHA256 = "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"

private def aws_config
  AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
  )
end

# Records the response returned by the rest of the pipeline.
private class StreamDispatchProbeMiddleware < AWS::Middleware::Base
  property captured_response : ::HTTP::Client::Response? = nil

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> ::HTTP::Client::Response) : ::HTTP::Client::Response
    response = next_call.call(context)
    @captured_response = response
    response
  end
end

# Minimal client driving `stream_dispatch` without protocol layers.
private class StreamDispatchProbeClient
  include AWS::PooledClient

  # Generated clients emit this; here the partition-based host is used.
  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params, static_endpoint_params, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
    ::AWS::Endpoints::ResolvedEndpoint.new(url: ::AWS::EndpointResolver.new("s3").resolve_base(config))
  end

  getter probe : StreamDispatchProbeMiddleware

  def initialize
    @config = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
    )
    @endpoint_prefix = "s3"
    @endpoint_resolver = AWS::EndpointResolver.new(@endpoint_prefix)
    @endpoint = @endpoint_resolver.resolve_base(@config)
    @signer = ::AWS::Core::SigV4Signer.new(@endpoint_prefix, @config.region, @config.credentials_provider)
    @probe = StreamDispatchProbeMiddleware.new
    # The probe is last in the pipeline, next to the terminal block.
    @retry_token_bucket = AWS::RetryTokenBucket.new
    @pipeline = AWS::PooledClient.default_pipeline(@signer, [@probe.as(AWS::Middleware::Base)], token_bucket: @retry_token_bucket)
    @connection_pool = AWS::PooledClient.build_pools(@endpoint, @config)
  end

  def stream_get : Nil
    request = ::HTTP::Request.new("GET", "/some-key", ::HTTP::Headers.new)
    stream_dispatch(
      request, "TestStreamOp",
      endpoint_params: AWS::EndpointResolver::EndpointParams.new,
      static_endpoint_params: AWS::EndpointResolver::EndpointParams.new,
    ) do |response|
      response.body_io?.try(&.gets_to_end)
    end
  end
end

private def streaming_ctx(
  *,
  validate : Bool = true,
  algorithms : Array(String) = ["CRC32"],
  response_checksum_validation : AWS::Config::ChecksumPolicy = AWS::Config::ChecksumPolicy::WhenSupported,
  checksum_mode_header : String? = nil,
)
  headers = HTTP::Headers.new
  headers["x-amz-checksum-mode"] = checksum_mode_header if checksum_mode_header
  MiddlewareSpecHelpers.context(
    headers: headers,
    config: MiddlewareSpecHelpers.config(response_checksum_validation: response_checksum_validation),
    traits: AWS::Middleware::OperationTraits.new(
      response_streaming: true,
      response_checksum_algorithms: algorithms,
      validate_response_checksum: validate,
    ),
  )
end

describe AWS::PooledClient do
  describe "#stream_dispatch" do
    # The operation's own traits reach the pool: only an event stream, whose body
    # has no end to drain to, gives up a keep-alive connection.
    it "discards an event stream's connection instead of draining it" do
      client = AWS::CloudWatchLogs::Client.new(aws_config)
      host = ""
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |request|
          host = request.headers["Host"]
          ::HTTP::Client::Response.new(200, body_io: ::IO::Memory.new)
        end
        client.start_live_tail(AWS::CloudWatchLogs::StartLiveTailRequest.new(log_group_identifiers: ["arn"])) { |_response| }
      end

      client.@connection_pool.pool_for(host).size.should eq(0)
    end

    it "stops the attempt timeout once the caller has the response" do
      client = AWS::S3::Client.new(aws_config.with(api_call_attempt_timeout: 50.milliseconds, max_attempts: 1))
      body = nil
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return(body: "slowly read")
        client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "k")) do |output|
          sleep 100.milliseconds
          body = output.body.try(&.gets_to_end)
        end
      end
      body.should eq("slowly read")
    end

    it "signs the empty-body SHA-256 for a response-streaming op with no request body" do
      client = AWS::S3::Client.new(aws_config)
      captured_sha : ::String? = nil

      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |request|
          captured_sha = request.headers["X-Amz-Content-Sha256"]?
          ::HTTP::Client::Response.new(200, body: "ok", headers: ::HTTP::Headers{"ETag" => "\"x\""})
        end

        client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "k")) { |_output| }
      end

      captured_sha.should eq(EMPTY_BODY_SHA256)
    end

    it "signs the SHA-256 of the JSON body for an event-stream output op (Bedrock ConverseStream)" do
      client = AWS::BedrockRuntime::Client.new(aws_config)
      captured_sha : ::String? = nil
      captured_body = ""

      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |request|
          captured_sha = request.headers["X-Amz-Content-Sha256"]?
          captured_body = StubHTTP.body(request) || ""
          ::HTTP::Client::Response.new(200, body: "")
        end

        client.converse_stream(AWS::BedrockRuntime::ConverseStreamRequest.new(
          model_id: "model",
          messages: [
            AWS::BedrockRuntime::Message.new(
              role: "user",
              content: [AWS::BedrockRuntime::ContentBlock.text("hi")],
            ),
          ],
        )) { |_stream| }
      end

      captured_body.should contain(%("text":"hi"))
      captured_sha.should eq(::Digest::SHA256.hexdigest(captured_body))
    end

    # `IO::Error | OpenSSL::SSL::Error` off the wire is wrapped as
    # `AWS::NetworkError`. The caller's block runs inside that rescue, so once
    # `context.response_consumed` is set an `IO::Error` (e.g. from the caller's
    # sink) propagates unchanged.
    it "reports the response once and propagates the caller's IO::Error unchanged" do
      events = [] of Symbol
      client = AWS::S3::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
        on_response: ->(_event : AWS::Observability::ResponseEvent) {
          events << :response
          nil
        },
        on_error: ->(_event : AWS::Observability::ErrorEvent) {
          events << :error
          nil
        },
      ))

      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return(status: 200, body: "streamed content")
        # The block's `IO::Error` reaches the caller as-is, not as NetworkError.
        expect_raises(::IO::Error, /caller-side sink failed/) do
          client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "k")) do |_response|
            events << :consumer
            raise ::IO::Error.new("caller-side sink failed")
          end
        end
      end
      events.should eq([:response, :consumer])
    ensure
      client.try(&.close)
    end

    # So outer middlewares see e.g. 206 rather than a synthetic 200.
    it "the pipeline's terminal returns the real response with real status and headers" do
      client = StreamDispatchProbeClient.new
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return(
          status: 206, # partial content — a "non-200 success" status
          body: "the bytes",
          headers: ::HTTP::Headers{
            "Content-Type"     => "application/octet-stream",
            "ETag"             => "\"real-etag\"",
            "x-amz-request-id" => "req-id-123",
            "x-amz-version-id" => "v-real",
          },
        )

        client.stream_get

        captured = client.probe.captured_response.not_nil!
        captured.status_code.should eq(206)
        captured.headers["ETag"]?.should eq("\"real-etag\"")
        captured.headers["x-amz-request-id"]?.should eq("req-id-123")
        captured.headers["x-amz-version-id"]?.should eq("v-real")
      end
    end
  end

  # The same `Config#response_checksum_validation` policy as
  # `ResponseChecksumMiddleware`.
  describe ".validate_streaming_response_checksum?" do
    it "validates by default when the op models response checksums" do
      AWS::PooledClient.validate_streaming_response_checksum?(streaming_ctx).should be_true
    end

    it "skips when the op doesn't model response checksums" do
      AWS::PooledClient.validate_streaming_response_checksum?(
        streaming_ctx(validate: false)
      ).should be_false
    end

    it "skips when the algorithm set is empty (no responseAlgorithms in trait)" do
      AWS::PooledClient.validate_streaming_response_checksum?(
        streaming_ctx(algorithms: [] of String)
      ).should be_false
    end

    describe "Config#response_checksum_validation == \"when_required\"" do
      it "skips when the caller did NOT set ChecksumMode: ENABLED" do
        AWS::PooledClient.validate_streaming_response_checksum?(
          streaming_ctx(response_checksum_validation: AWS::Config::ChecksumPolicy::WhenRequired)
        ).should be_false
      end

      it "validates when the caller DID set ChecksumMode: ENABLED" do
        # The input serializer writes `ChecksumMode: ENABLED` to the
        # `x-amz-checksum-mode` header before middleware runs.
        AWS::PooledClient.validate_streaming_response_checksum?(
          streaming_ctx(
            response_checksum_validation: AWS::Config::ChecksumPolicy::WhenRequired,
            checksum_mode_header: "ENABLED",
          )
        ).should be_true
      end
    end
  end

  # A checksum header on an error response must not raise `ChecksumMismatchError`
  # ahead of the real `ServiceError`, and a ranged response carries the full
  # object's checksum, so neither is validated.
  describe ".streaming_checksum_target" do
    it "skips wrapping when the response is an error" do
      {403, 503}.each do |status|
        headers = HTTP::Headers{"x-amz-checksum-crc32" => "junk-would-mismatch"}
        resp = HTTP::Client::Response.new(status, body_io: IO::Memory.new("<Error/>"), headers: headers)
        AWS::PooledClient.streaming_checksum_target(streaming_ctx, resp).should be_nil
      end
    end

    it "wraps on a 200 with a matching algorithm advertised" do
      ctx = streaming_ctx
      headers = HTTP::Headers{"x-amz-checksum-crc32" => "AAAAAA=="}
      resp = HTTP::Client::Response.new(200, body_io: IO::Memory.new("payload"), headers: headers)
      chosen = AWS::PooledClient.streaming_checksum_target(ctx, resp)
      chosen.should_not be_nil
      chosen.not_nil![0].should eq("CRC32")
    end

    it "skips wrapping on 206 Partial Content (ranged GET, full-object hash mismatches partial body)" do
      ctx = streaming_ctx
      headers = HTTP::Headers{"x-amz-checksum-crc32" => "AAAAAA=="}
      resp = HTTP::Client::Response.new(206, body_io: IO::Memory.new("range-slice"), headers: headers)
      AWS::PooledClient.streaming_checksum_target(ctx, resp).should be_nil
    end

    it "skips a 200 that carries Content-Range" do
      # Some intermediaries turn a 206 into a 200 but keep Content-Range.
      context = AWS::Middleware::Context.new(
        request: HTTP::Request.new("GET", "/"),
        endpoint: URI.parse("https://example.amazonaws.com"),
        service: "s3",
        region: "us-east-1",
        operation: "GetObject",
        config: AWS::Config.new(region: "us-east-1", credentials_provider: AWS::CredentialsResolver.static("AK", "SK")),
        traits: AWS::Middleware::OperationTraits.new(
          response_streaming: true,
          response_checksum_algorithms: ["CRC32"],
          validate_response_checksum: true,
        ),
      )
      headers = HTTP::Headers{"x-amz-checksum-crc32" => "AAAAAA=="}
      whole = HTTP::Client::Response.new(200, body_io: IO::Memory.new("abcdef"), headers: headers)
      AWS::PooledClient.streaming_checksum_target(context, whole).should eq({"CRC32", "AAAAAA=="})

      headers["Content-Range"] = "bytes 0-5/100"
      ranged = HTTP::Client::Response.new(200, body_io: IO::Memory.new("abcdef"), headers: headers)
      AWS::PooledClient.streaming_checksum_target(context, ranged).should be_nil
    end
  end
end
