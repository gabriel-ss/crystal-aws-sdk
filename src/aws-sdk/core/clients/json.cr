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

  # Declarative form of a generated awsJson operation: the method, its
  # error-code dispatch and its keyword overload. `errors` entries are
  # either a bare error class (wire code = class name) or a
  # `{ErrorClass, "code", ...}` tuple. `input` / `output` are nil for
  # Unit; `return_type` covers the Unit-output case.
  macro json_operation(name, wire_name, input, output, errors = nil, traits = nil, endpoint_params = nil, static_endpoint_params = nil, host_prefix = nil, idempotency_token = false, return_type = nil)
    def {{ name.id }}({% if input %}input : {{ input }}{% end %}) : {{ output || return_type }}
      {% if input %}
        {% if idempotency_token %}
          input.refresh_idempotency_tokens!
        {% end %}
        input.validate! if @config.validate_input?
      {% end %}
      response = exec({{ wire_name }}, {% if input %}input.to_json{% else %}"{}"{% end %}{% if traits %}, traits: AWS::Middleware::OperationTraits.new({{ traits.double_splat }}){% end %}, endpoint_params: {{ endpoint_params || "EndpointParams.new".id }}, static_endpoint_params: {{ static_endpoint_params || "EndpointParams.new".id }}{% if host_prefix %}, host_prefix: {{ host_prefix }}{% end %})
      body = response.body
      return {% if output %}{{ output }}.from_json(body.empty? ? "{}" : body).tap(&.correct_required_defaults!){% end %} if response.success?
      {% if errors %}
        case get_error_model(response, body)
        {% for e in errors %}
          {% if e.is_a?(TupleLiteral) %}
            when {{ e[1..-1].splat }} then raise {{ e[0] }}.from_response(response, body)
          {% else %}
            when {{ e.names.last.stringify }} then raise {{ e }}.from_response(response, body)
          {% end %}
        {% end %}
        else raise ServiceError.from_response(response, body)
        end
      {% else %}
        raise ServiceError.from_response(response, body)
      {% end %}
    end

    {% if input %}
      define_kwargs_overload({{ name.symbolize }}, {{ input }}, {{ output || return_type }})
    {% end %}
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
