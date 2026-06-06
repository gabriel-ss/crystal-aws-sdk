require "http/client"
require "http/request"
require "uri"
require "../converters/json"
require "./pooled_client"
# Event streams occur in both restJson1 and restXml (S3 SelectObjectContent).
require "../event_stream/iterator"
require "../macros/kwargs_overload"
require "../macros/variant_factories"
require "../macros/variant_readers"
require "../macros/field_accessors"

# Shared client for the REST protocols (`restJson1` and `restXml`).
private module AWS::RestCommonClient
  include PooledClient

  def initialize(
    @endpoint_prefix : String,
    @config = Config.default,
    *,
    signing_name : String? = nil,
    service_middlewares : Array(AWS::Middleware::Base) = [] of AWS::Middleware::Base,
    retried_service_middlewares : Array(AWS::Middleware::Base) = [] of AWS::Middleware::Base,
    sdk_id : String? = nil,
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
    method : String,
    path : String,
    operation : String,
    headers : HTTP::Headers? = nil,
    body : HTTP::Client::BodyType = nil,
    query_params : URI::Params? = nil,
    content_type : String? = nil,
    traits : Middleware::OperationTraits = Middleware::OperationTraits.new,
    *,
    endpoint_params : T,
    host_prefix : String? = nil,
    static_endpoint_params : T,
  ) : HTTP::Client::Response forall T
    request = build_rest_request(method, path, headers, body, query_params, content_type)
    response = dispatch(request, operation, traits, endpoint_params: endpoint_params, host_prefix: host_prefix, static_endpoint_params: static_endpoint_params)
    log_response_body(operation, response, traits)
    response
  end

  # Block form of `exec` for streaming-output operations (S3 `GetObject`):
  # the block reads the live response body while the connection is held.
  def stream_exec(
    method : String,
    path : String,
    operation : String,
    headers : HTTP::Headers? = nil,
    body : HTTP::Client::BodyType = nil,
    query_params : URI::Params? = nil,
    content_type : String? = nil,
    traits : Middleware::OperationTraits = Middleware::OperationTraits.new,
    *,
    endpoint_params : T,
    host_prefix : String? = nil,
    static_endpoint_params : T,
    &block : HTTP::Client::Response ->
  ) : Nil forall T
    request = build_rest_request(method, path, headers, body, query_params, content_type)
    stream_dispatch(request, operation, traits, endpoint_params: endpoint_params, host_prefix: host_prefix, static_endpoint_params: static_endpoint_params) do |response|
      block.call(response)
    end
  end
end
