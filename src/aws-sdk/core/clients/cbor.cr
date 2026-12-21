require "http/client"
require "http/request"
require "uri"
require "../codecs/cbor_values"
require "../codecs/cbor_errors"
require "./pooled_client"
require "../macros/kwargs_overload"
require "../macros/variant_factories"
require "../macros/variant_readers"
require "../macros/field_accessors"

# Smithy RPC v2 CBOR
# (https://smithy.io/2.0/additional-specs/protocols/smithy-rpc-v2-cbor.html):
# every operation is a POST to `/service/<Service>/operation/<Operation>`
# with a CBOR body, and the response is CBOR too.
private module AWS::CborClient
  include PooledClient

  def initialize(
    @service_name : String,
    @endpoint_prefix : String,
    @config = Config.default,
    *,
    signing_name : String? = nil,
    # `aws.protocols#awsQueryCompatible` (CloudWatch): requests carry
    # `x-amzn-query-mode: true` and errors take their legacy code from
    # `x-amzn-query-error`, as for awsJson.
    @query_compatible : Bool = false,
    sdk_id : String? = nil,
    bearer_auth_env_key : String? = nil,
    bearer_only : Bool = false,
  )
    @endpoint_resolver = AWS::EndpointResolver.new(@endpoint_prefix, sdk_id: sdk_id)
    @endpoint = @endpoint_resolver.resolve_base(@config)
    @signer = ::AWS::Core::SigV4Signer.new(signing_name || @endpoint_prefix, @config.region, @config.credentials_provider)
    @pipeline = AWS::PooledClient.build_pipeline(@signer, @config, bearer_auth_env_key, bearer_only)
    @connection_pool = AWS::PooledClient.build_pools(@endpoint, @config)
  end

  # `body` is nil for an operation without input: such requests carry
  # neither a body nor a `Content-Type`.
  def exec(
    command : String,
    body : Bytes?,
    traits : Middleware::OperationTraits = Middleware::OperationTraits.new,
    *,
    endpoint_params : T,
    host_prefix : String? = nil,
    static_endpoint_params : T,
  ) : HTTP::Client::Response forall T
    request = HTTP::Request.new("POST", "/service/#{@service_name}/operation/#{command}", make_headers(body), body)
    response = dispatch(request, command, traits, endpoint_params: endpoint_params, host_prefix: host_prefix, static_endpoint_params: static_endpoint_params)
    log_response_body(command, response, traits)
    response
  end

  # Declarative form of a generated RPC v2 CBOR operation, like
  # `json_operation`: the method, its error-code dispatch and its
  # keyword overload.
  macro cbor_operation(name, wire_name, input, output, errors = nil, traits = nil, endpoint_params = nil, static_endpoint_params = nil, host_prefix = nil, idempotency_token = false, return_type = nil)
    def {{ name.id }}({% if input %}input : {{ input }}{% end %}) : {{ output || return_type }}
      {% if input %}
        {% if idempotency_token %}
          input.refresh_idempotency_tokens!
        {% end %}
        input.validate! if @config.validate_input?
      {% end %}
      response = exec({{ wire_name }}, {% if input %}input.to_cbor{% else %}nil{% end %}{% if traits %}, traits: AWS::Middleware::OperationTraits.new({{ traits.double_splat }}){% end %}, endpoint_params: {{ endpoint_params || "EndpointParams.new".id }}, static_endpoint_params: {{ static_endpoint_params || "EndpointParams.new".id }}{% if host_prefix %}, host_prefix: {{ host_prefix }}{% end %})
      body = response.body
      {% if output %}
        return (body.empty? ? {{ output }}.new : {{ output }}.from_cbor(body)).tap(&.correct_required_defaults!) if response.success?
      {% else %}
        return if response.success?
      {% end %}
      {% if errors %}
        case ::AWS::Core::CBOR.error_code(response, body)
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

  private def make_headers(body : Bytes?) : HTTP::Headers
    headers = HTTP::Headers{
      "smithy-protocol" => "rpc-v2-cbor",
      "Accept"          => "application/cbor",
    }
    headers["Content-Type"] = "application/cbor" if body
    headers["x-amzn-query-mode"] = "true" if @query_compatible
    headers
  end
end
