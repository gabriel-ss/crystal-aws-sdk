require "http/client"
require "http/request"
require "uri"
require "../converters/json"
require "../event_stream/iterator"
require "../jmespath/jmespath"
require "./json_error_parsing"
require "./pooled_client"
require "../macros/kwargs_overload"
require "../macros/variant_factories"
require "../macros/variant_readers"
require "../macros/field_accessors"

private module AWS::JSONClient
  include PooledClient
  include JSONErrorParsing

  def initialize(
    @target_prefix : String,
    @endpoint_prefix : String,
    @json_version : String,
    @config = Config.default,
    *,
    signing_name : String? = nil,
    # `aws.protocols#awsQueryCompatible` (e.g. SQS): requests carry
    # `x-amzn-query-mode: true` so errors use the legacy awsQuery codes.
    @query_compatible : Bool = false,
    sdk_id : String? = nil,
    # Run outside the retry loop, before signing (endpoint discovery).
    service_middlewares : Array(AWS::Middleware::Base) = [] of AWS::Middleware::Base,
    # Run inside the retry loop, e.g. DynamoDB's CRC32 validator, so a
    # `ChecksumMismatchError` is retried.
    retried_service_middlewares : Array(AWS::Middleware::Base) = [] of AWS::Middleware::Base,
    bearer_auth_env_key : String? = nil,
    bearer_only : Bool = false,
  )
    @endpoint_resolver = AWS::EndpointResolver.new(@endpoint_prefix, sdk_id: sdk_id)
    @endpoint = @endpoint_resolver.resolve_base(@config)
    @signer = ::AWS::Core::SigV4Signer.new(signing_name || @endpoint_prefix, @config.region, @config.credentials_provider)
    @pipeline = AWS::PooledClient.build_pipeline(@signer, @config, bearer_auth_env_key, bearer_only,
      service_middlewares, retried_service_middlewares)
    @connection_pool = AWS::PooledClient.build_pools(@endpoint, @config)
  end

  def exec(
    command : String,
    body : HTTP::Client::BodyType = nil,
    traits : Middleware::OperationTraits = Middleware::OperationTraits.new,
    *,
    endpoint_params : T,
    host_prefix : String? = nil,
    static_endpoint_params : T,
  ) : HTTP::Client::Response forall T
    request = HTTP::Request.new("POST", "/", make_headers(command), body)
    response = dispatch(request, command, traits, endpoint_params: endpoint_params, host_prefix: host_prefix, static_endpoint_params: static_endpoint_params)
    log_response_body(command, response, traits)
    response
  end

  # Block form of `exec` for event-stream responses (Kinesis
  # `SubscribeToShard`, CloudWatchLogs `StartLiveTail`): the block reads
  # the body incrementally; it is never buffered.
  def stream_exec(
    command : String,
    body : HTTP::Client::BodyType = nil,
    traits : Middleware::OperationTraits = Middleware::OperationTraits.new,
    *,
    endpoint_params : T,
    host_prefix : String? = nil,
    static_endpoint_params : T,
    &block : HTTP::Client::Response ->
  ) : Nil forall T
    request = HTTP::Request.new("POST", "/", make_headers(command), body)
    stream_dispatch(request, command, traits, endpoint_params: endpoint_params, host_prefix: host_prefix, static_endpoint_params: static_endpoint_params) do |response|
      block.call(response)
    end
  end

  private def make_headers(command)
    headers = HTTP::Headers{
      "X-Amz-Target" => "#{@target_prefix}.#{command}",
      "Content-Type" => "application/x-amz-json-#{@json_version}",
    }
    headers["x-amzn-query-mode"] = "true" if @query_compatible
    headers
  end
end
