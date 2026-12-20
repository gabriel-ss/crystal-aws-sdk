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

  # Declarative form of a generated REST operation with a buffered
  # response: the method, its keyword overload, and the
  # `_<name>_request_parts` helper the presigner uses. `uri` is the
  # modeled URI template; `path_shape` (the input shape's name, for the
  # unset-label error) is given when the template has labels. `decode`
  # is `:json` (body only) or `:response` (body plus HTTP-bound fields).
  macro rest_operation(name, wire_name, input, output, method, uri, errors = nil, traits = nil, endpoint_params = nil, static_endpoint_params = nil, host_prefix = nil, idempotency_token = false, return_type = nil, body = nil, content_type = nil, path_shape = nil, path = nil, decode = :json)
    def {{ name.id }}({% if input %}input : {{ input }}{% end %}) : {{ output || return_type }}
      {% if input %}
        {% if idempotency_token %}
          input.refresh_idempotency_tokens!
        {% end %}
        input.validate! if @config.validate_input?
      {% end %}
      path = {% if path %}{{ path }}{% elsif path_shape %}input.make_path({{ uri }}, {{ path_shape }}){% else %}{{ uri }}{% end %}
      headers = {% if input %}input.make_headers{% else %}HTTP::Headers.new{% end %}
      body = {{ body }}
      response = exec({{ method }}, path, {{ wire_name }}, headers, body, {% if input %}input.make_params{% else %}URI::Params.new{% end %}, content_type: {{ content_type }}{% if traits %}, traits: AWS::Middleware::OperationTraits.new({{ traits.double_splat }}){% end %}, endpoint_params: {{ endpoint_params || "EndpointParams.new".id }}, static_endpoint_params: {{ static_endpoint_params || "EndpointParams.new".id }}{% if host_prefix %}, host_prefix: {{ host_prefix }}{% end %})
      body = response.body
      return {% if output %}{% if decode == :response %}{{ output }}.from_response(response).tap(&.correct_required_defaults!){% else %}{{ output }}.from_json(body.empty? ? "{}" : body).tap(&.correct_required_defaults!){% end %}{% end %} if response.success?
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

    protected def _{{ name.id }}_request_parts({% if input %}input : {{ input }}{% end %}) : ::AWS::PreparedRequest({{ @type }}::EndpointParams)
      {% if input %}
        {% if idempotency_token %}
          input.refresh_idempotency_tokens!
        {% end %}
        input.validate! if @config.validate_input?
      {% end %}
      path = {% if path %}{{ path }}{% elsif path_shape %}input.make_path({{ uri }}, {{ path_shape }}){% else %}{{ uri }}{% end %}
      ::AWS::PreparedRequest({{ @type }}::EndpointParams).new(
        http_method: {{ method }},
        operation_name: {{ wire_name }},
        path: path,
        headers: {% if input %}input.make_headers{% else %}::HTTP::Headers.new{% end %},
        params: {% if input %}(input.make_params || ::URI::Params.new){% else %}::URI::Params.new{% end %},
        endpoint_params: {{ endpoint_params || "EndpointParams.new".id }},
        {% if static_endpoint_params %}
          static_endpoint_params: {{ static_endpoint_params }},
        {% end %}
        {% if host_prefix %}
          host_prefix: {{ host_prefix }},
        {% end %}
        {% if input %}
          body: {{ body }},
          {% if content_type %}
            content_type: {{ content_type }},
          {% end %}
        {% end %}
      )
    end
  end
end
