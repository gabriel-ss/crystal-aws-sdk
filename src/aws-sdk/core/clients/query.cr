require "http/client"
require "http/request"
require "uri"
require "../codecs/xml_cursor"
require "../converters/json"
require "./pooled_client"
require "../macros/kwargs_overload"
require "../macros/variant_factories"
require "../macros/variant_readers"
require "../macros/field_accessors"

module AWS::QueryClient
  include PooledClient

  def initialize(
    @endpoint_prefix : String,
    @service_version : String,
    @config = Config.default,
    *,
    signing_name : String? = nil,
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

  HEADERS = HTTP::Headers{"Content-Type" => "application/x-www-form-urlencoded"}

  def exec(
    command : String,
    params : URI::Params = URI::Params.new,
    traits : Middleware::OperationTraits = Middleware::OperationTraits.new,
    *,
    endpoint_params : T,
    host_prefix : String? = nil,
    static_endpoint_params : T,
  ) : HTTP::Client::Response forall T
    params["Action"] = command
    params["Version"] = @service_version
    # `dup`: the pipeline mutates request headers in place.
    # `space_to_plus: false`: awsQuery bodies MUST be RFC 3986 encoded;
    # AWS reads a `+` as a literal plus, not a space.
    request = HTTP::Request.new("POST", "/", HEADERS.dup, params.to_s(space_to_plus: false))
    response = dispatch(request, command, traits, endpoint_params: endpoint_params, host_prefix: host_prefix, static_endpoint_params: static_endpoint_params)
    log_response_body(command, response, traits)
    response
  end

  # Declarative form of a generated awsQuery / ec2Query operation: the
  # method, its keyword overload, and the GET-form `_<name>_request_parts`
  # helper the presigner uses. `errors` entries are a bare error class
  # (wire code = class name) or `{ErrorClass, "code", ...}`.
  macro query_operation(name, wire_name, input, output, ec2 = false, errors = nil, traits = nil, endpoint_params = nil, static_endpoint_params = nil, host_prefix = nil, idempotency_token = false, return_type = nil)
    def {{ name.id }}({% if input %}input : {{ input }}{% end %}) : {{ output || return_type }}
      {% if input %}
        {% if idempotency_token %}
          input.refresh_idempotency_tokens!
        {% end %}
        input.validate! if @config.validate_input?
      {% end %}
      params = URI::Params.new
      {% if input %}
        AWS::Core::QueryEncoder.encode(input, params, %w[])
      {% end %}
      response = exec({{ wire_name }}, params{% if traits %}, traits: AWS::Middleware::OperationTraits.new({{ traits.double_splat }}){% end %}, endpoint_params: {{ endpoint_params || "EndpointParams.new".id }}, static_endpoint_params: {{ static_endpoint_params || "EndpointParams.new".id }}{% if host_prefix %}, host_prefix: {{ host_prefix }}{% end %})
      body = response.body

      unless response.success?
        err = AWS::QueryClient.{{ (ec2 ? "parse_ec2_error_envelope" : "parse_error_envelope").id }}(body)
        {% if errors %}
          case err.code
          {% for e in errors %}
            {% if e.is_a?(TupleLiteral) %}
              when {{ e[1..-1].splat }} then raise {{ e[0] }}.from_response(body, err, response.status_code)
            {% else %}
              when {{ e.names.last.stringify }} then raise {{ e }}.from_response(body, err, response.status_code)
            {% end %}
          {% end %}
          else raise ServiceError.from_envelope(err, response.status_code, body)
          end
        {% else %}
          raise ServiceError.from_envelope(err, response.status_code, body)
        {% end %}
      end

      {% if output %}
        parse_response(body, {{ output }}, {{ wire_name + (ec2 ? "Response" : "Result") }}).tap(&.correct_required_defaults!)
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
      params = ::URI::Params.new
      {% if input %}
        AWS::Core::QueryEncoder.encode(input, params, %w[])
      {% end %}
      params["Action"] = {{ wire_name }}
      params["Version"] = @service_version
      ::AWS::PreparedRequest({{ @type }}::EndpointParams).new(
        http_method: "GET",
        operation_name: {{ wire_name }},
        path: "/",
        headers: ::HTTP::Headers.new,
        params: params,
        endpoint_params: {{ endpoint_params || "EndpointParams.new".id }},
        {% if static_endpoint_params %}
          static_endpoint_params: {{ static_endpoint_params }},
        {% end %}
        {% if host_prefix %}
          host_prefix: {{ host_prefix }},
        {% end %}
      )
    end
  end

  # Parses an awsQuery success body: advances the reader to the
  # `result_node` element and decodes it with the generated `from_xml`.
  # A body without that element decodes from the start of the document.
  def parse_response(body : String, result_type : T.class, result_node : String) : T forall T
    # A 200 may carry an empty body (Smithy awsQuery protocol tests);
    # `from_xml` then builds an output with every field unset.
    if body.blank?
      return result_type.from_xml(::XML::Reader.new(body))
    end
    reader = ::XML::Reader.new(body)
    loop do
      unless reader.read
        # No `<OperationResult>` wrapper (some compatible endpoints omit
        # it): decode with defaults rather than raise.
        return result_type.from_xml(::XML::Reader.new(body))
      end
      break if reader.node_type.element? && AWS::Core::XML.local_name(reader) == result_node
    end
    result_type.from_xml(reader)
  end

  # awsQuery error envelope:
  # `<ErrorResponse><Error><Type/><Code/><Message/></Error><RequestId/></ErrorResponse>`.
  # ec2Query has no `<Type>`.
  record ErrorEnvelope, code : String?, type : String?, message : String?, request_id : String?

  # Parses an awsQuery error body. A non-XML body (e.g. a proxy's HTML
  # page) yields a nil `code`, so callers raise the catch-all `ServiceError`.
  def self.parse_error_envelope(body : String) : ErrorEnvelope
    code = nil
    type = nil
    message = nil
    request_id = nil

    begin
      reader = ::XML::Reader.new(body)
      AWS::Core::XML.at_root(reader, "ErrorResponse") do
        AWS::Core::XML.each_child_element(reader) do |name|
          case name
          when "Error"
            fields = read_error_fields(reader, read_type: true)
            code = fields[:code]
            type = fields[:type]
            message = fields[:message]
          when "RequestId" then request_id = AWS::Core::XML.read_text(reader)
          else                  AWS::Core::XML.skip_element(reader)
          end
        end
      end
    rescue ::XML::Error
      # An empty body keeps `message` nil so `ServiceError.from_envelope`
      # falls back to `"HTTP <status>"`.
      truncated = ::AWS::Auth.truncate(body, 256)
      message = truncated.empty? ? message : (message || truncated)
    end

    ErrorEnvelope.new(code, type, message, request_id)
  end

  # Parses an ec2Query error body:
  # `<Response><Errors><Error><Code/><Message/></Error></Errors><RequestID/></Response>`.
  def self.parse_ec2_error_envelope(body : String) : ErrorEnvelope
    code = nil
    message = nil
    request_id = nil

    begin
      reader = ::XML::Reader.new(body)
      AWS::Core::XML.at_root(reader, "Response") do
        AWS::Core::XML.each_child_element(reader) do |name|
          case name
          when "Errors"
            # The first `<Error>` wins, as in the Rust, Ruby and Java SDKs.
            AWS::Core::XML.each_child_element(reader) do |errors_child|
              if errors_child == "Error" && code.nil?
                fields = read_error_fields(reader, read_type: false)
                code = fields[:code]
                message = fields[:message]
              else
                AWS::Core::XML.skip_element(reader)
              end
            end
          when "RequestID" then request_id = AWS::Core::XML.read_text(reader)
          else                  AWS::Core::XML.skip_element(reader)
          end
        end
      end
    rescue ::XML::Error
      # An empty body keeps `message` nil (`"HTTP <status>"` fallback).
      truncated = ::AWS::Auth.truncate(body, 256)
      message = truncated.empty? ? message : (message || truncated)
    end

    ErrorEnvelope.new(code, nil, message, request_id)
  end

  # Reads the children of an `<Error>` element; the reader must be on its
  # opening tag. `read_type` is false for ec2Query.
  private def self.read_error_fields(
    reader : ::XML::Reader,
    *,
    read_type : Bool,
  ) : NamedTuple(code: String?, type: String?, message: String?)
    code = nil
    type = nil
    message = nil
    AWS::Core::XML.each_child_element(reader) do |inner|
      case inner
      when "Code"
        code = AWS::Core::XML.read_text(reader)
      when "Type"
        if read_type
          type = AWS::Core::XML.read_text(reader)
        else
          AWS::Core::XML.skip_element(reader)
        end
      when "Message"
        message = AWS::Core::XML.read_text(reader)
      else
        AWS::Core::XML.skip_element(reader)
      end
    end
    {code: code, type: type, message: message}
  end
end
