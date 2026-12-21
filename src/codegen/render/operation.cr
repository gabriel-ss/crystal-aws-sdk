# Per-operation view objects: `Operation`, `OperationError`, `PaginatedInfo`,
# and the waiter views (`Waiter`, `CompiledAcceptor`).
module AWS::Codegen::Render
  # Codegen view of the `smithy.api#paginated` trait.
  class PaginatedInfo
    # Public accessor names (`_v`-suffixed on Object-method collisions).
    getter input_token_property : String, output_token_property : String, items_property : String?, items_element_type : String?
    # Ivar name of the input token (keyword `_` suffix only). The paginator
    # assigns `@<ivar>` directly; using the accessor name would create a new
    # ivar and the token would never advance.
    getter input_token_ivar : String
    # Crystal type of the input token, without `?`. The paginator's reopened
    # `setter <token> : <type>?` must match the struct's field type exactly
    # (DynamoDB's token is `Hash(String, AttributeValue::Type)`).
    getter input_token_type : String

    def initialize(@input_token_property, @output_token_property, @items_property, @items_element_type, @input_token_type, @input_token_ivar)
    end
  end

  # One modeled error of an operation. `crystal_type` is the class raised;
  # `wire_codes` are the codes matched in error dispatch (`__type` /
  # `<Code>`; awsQuery-compatible errors also match their awsQueryError
  # code). `http_error_status` is the error's status code: `@httpError`, else
  # a name convention (`NotFound` → 404, `NotModified` → 304,
  # `PreconditionFailed` → 412), else 400 / 500 from `@error`. It is used only
  # for HEAD responses, which have no body to read a code from.
  # `retryable?` / `throttling?` come from `smithy.api#retryable`.
  record OperationError,
    crystal_type : String,
    wire_codes : Array(String),
    http_error_status : Int32,
    retryable : Bool = false,
    throttling : Bool = false do
    def retryable? : Bool
      retryable
    end

    def throttling? : Bool
      throttling
    end

    # Primary wire code: the awsQueryError code for `@awsQueryCompatible`
    # services, else the shape name.
    def wire_code : String
      wire_codes.first
    end
  end

  class Operation
    getter renderer : Renderer
    getter input_type : String, http_method, path_expression, body_expression, content_type : String?, return_type, return_expression, errors : Array(OperationError)?, paginated : PaginatedInfo?
    # Expression for the per-call host prefix (`"tenant.#{input.tenant_id}."`)
    # from `@endpoint(hostPrefix:)`, or nil.
    getter host_prefix_expression : String?
    # The modeled URI template, whether it carries `{label}` members, and
    # the input shape's model name (named in the unset-label error).
    getter request_uri : String = "/"
    getter? has_uri_labels : Bool = false
    getter input_shape_short_name : String = ""
    getter input_shape_id : String = ""
    # `{kwarg_name, rendered_type}` for every `@required` input member, for the
    # compile-check writer. Over-approximates: `@clientOptional` makes some of
    # these optional, and passing an optional kwarg is still valid.
    getter input_required_kwargs : Array({String, String})
    # Raw `@documentation` HTML.
    getter documentation : String?
    # Raw `smithy.api#deprecated` trait body, or nil.
    getter deprecated : ::JSON::Any?
    getter? http_checksum_required : Bool
    # `@httpChecksum` `responseAlgorithms`; empty without the trait.
    getter response_checksum_algorithms : Array(String)
    # Accessor of the input member enabling response validation
    # (`ChecksumMode` → `checksum_mode`), or nil.
    getter response_checksum_validation_member : String?
    # `@httpChecksum` `requestChecksumRequired`: a request checksum is sent
    # even when the caller picks no algorithm (CRC32 by default).
    getter? request_checksum_required : Bool
    # Explicit `smithy.api#auth: []`: the request is not signed (STS
    # `AssumeRoleWithSAML`).
    getter? unsigned : Bool
    # `aws.auth#unsignedPayload`: signs with `UNSIGNED-PAYLOAD` instead of the
    # body hash; headers are still signed.
    getter? unsigned_payload : Bool
    # `aws.api#clientDiscoveredEndpoint` present, and its `required` flag.
    # Required discovery is always used; otherwise only when
    # `Config#endpoint_discovery_enabled?`.
    getter? endpoint_discovery_modeled : Bool
    getter? endpoint_discovery_required : Bool
    # Accessor of the input member choosing the request checksum algorithm
    # (`ChecksumAlgorithm` → `checksum_algorithm`), or nil.
    getter request_checksum_algorithm_member : String?
    getter request_compression_encoding : String?
    # `requestMinCompressionSizeBytes`; meaningful only with
    # `request_compression_encoding`.
    getter request_min_compression_size : Int32?
    # The input's `@httpPayload` targets a `@streaming` shape: the request body
    # is an IO, so it is signed with `UNSIGNED-PAYLOAD` and not compressed,
    # MD5-hashed or retried. Output streaming doesn't count: services other
    # than S3 reject `UNSIGNED-PAYLOAD` (Bedrock `ConverseStream` sends a normal
    # JSON body).
    getter? streaming_payload : Bool
    # https://smithy.io/2.0/spec/http-bindings.html#smithy-api-requireslength-trait
    # The streaming payload needs a known Content-Length (Glacier
    # `UploadArchive`); a non-seekable IO is rejected before sending.
    getter? requires_length : Bool
    # Some shape in the output graph is `@sensitive`: the response body is
    # not logged.
    getter? response_contains_sensitive : Bool
    # The output streams: the client method has a block form that yields
    # `response.body_io` instead of buffering it.
    getter? streaming_output : Bool
    # The output's streaming `@httpPayload` member.
    getter streaming_output_payload : String?
    # The output's `@httpPayload` targets a `@streaming union` (event stream);
    # the client method yields decoded events.
    getter event_stream_output : EventStreamInfo?
    # The input's `@httpPayload` targets a `@streaming union`, which needs
    # HTTP/2 bidirectional streaming (unsupported by `HTTP::Client`).
    getter? bidirectional : Bool
    # The input has an event-stream member, payload-bound or not (RPC v2 CBOR
    # has no payload binding, so `bidirectional?` misses it).
    getter? event_stream_input : Bool = false
    # One per `@waitable` entry.
    getter waiters : Array(Waiter)
    # `smithy.api#Unit` input: the method takes no `input`, but a request is
    # still sent (`Action=Foo&Version=…`, `{}`, or a bare path).
    getter? unit_input : Bool
    # Some input member is an `@idempotencyToken`: each dispatch calls
    # `input.refresh_idempotency_tokens!`, which fills only nil tokens.
    getter? input_has_idempotency_token : Bool
    # Some input member has `smithy.rules#contextParam`: the client passes
    # `endpoint_params: input.context_params`.
    getter? has_context_params : Bool

    # `smithy.rules#staticContextParams` values as Crystal source literals
    # (`"true"`, `"\"x\""`).
    getter static_context_params : Hash(String, String)

    # `smithy.rules#operationContextParams`: parameter name → JMESPath path,
    # syntax-checked here and compiled by `Render::OpCtxPath`.
    getter operation_context_params : Hash(String, String)

    # Rule-set type ("string" | "boolean" | "stringArray") of an
    # `operationContextParams` parameter, so the extracted value matches the
    # `EndpointParams` field. "string" when the rule set doesn't declare it.
    def op_ctx_param_type(name : String) : String
      rule_set = @renderer.service.traits.endpoint_rule_set
      return "string" unless rule_set
      params = rule_set["parameters"]?.try(&.as_h?)
      return "string" unless params
      param = params[name]?.try(&.as_h?)
      return "string" unless param
      param["type"]?.try(&.as_s?) || "string"
    end

    private alias Members = Hash(String, ServiceAPI::Target)

    def initialize(@renderer : Renderer, op_target : ServiceAPI::Target, aws_query_compat : Bool = false)
      shapes = @renderer.shapes
      operation = shapes[op_target.target].as(ServiceAPI::Shape::Operation)
      traits = operation.traits
      @documentation = traits.try(&.documentation)
      @deprecated = traits.try(&.deprecated)
      @unsigned = traits.try(&.auth_explicitly_empty?) || false
      @unsigned_payload = traits.try(&.unsigned_payload?) || false

      checksum = traits.try(&.http_checksum)
      @http_checksum_required = traits.try(&.http_checksum_required?) || false
      @response_checksum_algorithms = checksum.try(&.response_algorithms) || [] of String
      @response_checksum_validation_member = checksum.try(&.request_validation_mode_member).try(&.underscore)
      @request_checksum_required = checksum.try(&.request_checksum_required) || false
      @request_checksum_algorithm_member = checksum.try(&.request_algorithm_member).try { |name| Naming.accessor_name(name) }
      compression = traits.try(&.request_compression)
      @request_compression_encoding = compression.try(&.encodings.find { |encoding| encoding == "gzip" })
      @request_min_compression_size = compression.try(&.request_min_compression_size_bytes)

      @input_shape_id = operation.input.target
      @input_shape_short_name = @input_shape_id.split('#').last
      @unit_input = @input_shape_id == "smithy.api#Unit"
      input = structure(operation.input)
      output = structure(operation.output)
      input_members = members_of(input)
      output_members = members_of(output)
      if output && !output.members.empty? && output_members.size != output.members.size
        AWS::Codegen.warn "output struct #{operation.output.target} on #{op_target.target} has mixin-supplied members — flattened map differs from raw .members (#{output_members.size} vs #{output.members.size})"
      end
      @input_type = unit_input? ? "Nil" : @renderer.render_type(operation.input)
      @input_required_kwargs = required_kwargs(input_members)
      @input_has_idempotency_token = input_members.any? { |_, member| member.traits.try(&.idempotency_token?) }

      discovery = traits.try(&.client_discovered_endpoint)
      @endpoint_discovery_modeled = !discovery.nil?
      @endpoint_discovery_required = discovery.try(&.required) || false
      @has_context_params = input_members.any? { |_, member| member.traits.try(&.context_param_name) }
      @static_context_params = static_parameters(traits.try(&.static_context_params))
      @operation_context_params = operation_parameters(traits.try(&.operation_context_params), op_target.target)

      @errors = modeled_errors(operation, aws_query_compat)
      @response_contains_sensitive = sensitive_response?(output, output_members, operation.errors)

      input_payload = input_members.find(&.[1].traits.try(&.http_payload?))
      payload = input_payload.try(&.[1])
      @streaming_payload = payload.try { |target| Render.streaming_target?(target, shapes) } || false
      @requires_length = payload.try { |target| Render.requires_length_target?(target, shapes) } || false
      @bidirectional = payload.try { |target| event_stream?(target) } || false
      @event_stream_input = input.try(&.members.any? { |_, member| event_stream?(member) }) || false
      @event_stream_output = detect_event_stream_output(output_members, shapes)
      @streaming_output_payload = raw_stream_accessor(output_members) unless @event_stream_output
      @streaming_output = !@streaming_output_payload.nil?

      http = traits.try(&.http)
      @http_method = http.try(&.method) || "POST"
      @request_uri = http.try(&.uri) || "/"
      @has_uri_labels = input_members.any? { |_, member| member.traits.try(&.http_uri_param?) }
      @path_expression = has_uri_labels? ? path_with_labels(input_members) : @request_uri.inspect
      @host_prefix_expression = host_prefix(traits.try(&.endpoint), op_target.target)
      has_body = body_members?(input_members)
      @body_expression = Operation.build_body_expression(unit_input?, input_payload, has_body, shapes, @renderer.protocol, operation, @renderer)
      @content_type = Operation.payload_content_type(input_payload, has_body, shapes, @renderer.protocol)
      @return_type = output ? @renderer.render_type(operation.output) : "Nil"
      @return_expression = output ? response_expression(output_members) : ""

      @waiters = traits.try(&.waiters).try(&.map { |name, trait| Waiter.new(name, trait, operation, shapes) }) || [] of Waiter
      @paginated = build_paginated_info(traits.try(&.paginated), input_members, output_members) if input && output
    end

    private def structure(target : ServiceAPI::Target) : ServiceAPI::Shape::Structure?
      @renderer.shapes[target.target].as(ServiceAPI::Shape::Structure) unless target.target == "smithy.api#Unit"
    end

    private def members_of(shape : ServiceAPI::Shape::Structure?) : Members
      return Members.new unless shape
      Render.flatten_mixins(shape, @renderer.shapes, @renderer.flatten_mixins_cache)
    end

    private def required_kwargs(members : Members) : Array({String, String})
      members.compact_map do |name, target|
        next unless target.traits.try(&.required?)
        type = @renderer.render_type(target)
        type = "::IO" if type == "::Bytes" && Render.streaming_target?(target, @renderer.shapes)
        {ShapeMember.property_name_for(name), type}
      end
    end

    # EndpointParams has no numeric fields. Only booleans are emitted unquoted.
    private def static_parameters(params) : Hash(String, String)
      return {} of String => String unless params
      params.transform_values do |entry|
        raw = entry.value.raw
        raw.is_a?(Bool) ? raw.to_s : raw.to_s.inspect
      end
    end

    private def operation_parameters(params, operation_id : String) : Hash(String, String)
      return {} of String => String unless params
      params.to_h do |name, entry|
        begin
          ::AWS::JMESPath::Parser.parse(entry.path)
        rescue ex : ::AWS::JMESPath::SyntaxError
          raise "operationContextParams[#{name}] on #{operation_id}: invalid JMESPath #{entry.path.inspect}: #{ex.message}"
        end
        {name, entry.path}
      end
    end

    private def sensitive_response?(output, members, errors) : Bool
      return true if output.try(&.sensitive?) || sensitive_members?(members)
      return false unless errors
      errors.any? do |error|
        shape = @renderer.shapes[error.target]?
        shape.is_a?(ServiceAPI::Shape::Structure) && (shape.sensitive? || sensitive_members?(members_of(shape)))
      end
    end

    private def sensitive_members?(members : Members) : Bool
      members.any? { |_, member| Render.contains_sensitive_target?(member, @renderer.shapes) }
    end

    # Operation errors come first. Service errors are bound to every operation.
    private def modeled_errors(operation, aws_query_compat : Bool) : Array(OperationError)?
      targets = (operation.errors || [] of ServiceAPI::Target) + @renderer.service.errors
      return if targets.empty?
      targets.uniq(&.target).map do |error|
        shape = @renderer.shapes[error.target]?.try(&.as(ServiceAPI::Shape::Structure))
        traits = shape.try(&.traits)
        # Match both the legacy query header and the raw Smithy name in the body.
        name = error.target.split('#').last
        codes = [name]
        legacy = traits.try(&.aws_query_error).try(&.code) if aws_query_compat
        codes.unshift(legacy) if legacy && legacy != name
        retryable = traits.try(&.retryable)
        OperationError.new(
          @renderer.render_type(error),
          codes,
          resolve_http_error_status(traits, name),
          retryable: !retryable.nil?,
          throttling: retryable.try(&.throttling) || false,
        )
      end
    end

    # HTTP status of AWS error names that don't model `@httpError`. S3 HEAD
    # operations (`head_object`) return these without a body, so the status
    # is the only way to identify them.
    HTTP_ERROR_NAME_DEFAULTS = {
      "NotFound"           => 404,
      "NotModified"        => 304,
      "PreconditionFailed" => 412,
    }

    private def resolve_http_error_status(traits, smithy_name : String) : Int32
      traits.try(&.http_error) || HTTP_ERROR_NAME_DEFAULTS[smithy_name]? ||
        (traits.try(&.error) == "server" ? 500 : 400)
    end

    # JSON and RPC event streams need no explicit HTTP payload binding.
    private def event_stream?(member : ServiceAPI::Target) : Bool
      shape = @renderer.shapes[member.target]?
      shape.is_a?(ServiceAPI::Shape::ShapeUnion) && (shape.traits.try(&.streaming?) || false)
    end

    private def raw_stream_accessor(members : Members) : String?
      name, member = members.find(&.[1].traits.try(&.http_payload?)) || return
      ShapeMember.accessor_name_for(name) if Render.streaming_target?(member, @renderer.shapes)
    end

    private def detect_event_stream_output(output_members : Members, shapes) : EventStreamInfo?
      _, target = output_members.find { |_, member| event_stream?(member) } || return
      target_shape = shapes[target.target].as(ServiceAPI::Shape::ShapeUnion)
      union_type = @renderer.canonicalize_name(target.target)
      members = target_shape.members.map do |member_name, member_target|
        target_struct = shapes[member_target.target]?
        is_error = target_struct.is_a?(ServiceAPI::Shape::Structure) &&
                   !target_struct.traits.try(&.error).nil?
        EventStreamInfo::MemberInfo.new(
          wire_name: member_name,
          target: member_target.target,
          error: is_error,
        )
      end
      EventStreamInfo.lift(union_type, members, ->(id : String) { @renderer.canonicalize_name(id) })
    end

    # Both path and host templates alternate literals and labels, including
    # empty literals between adjacent labels. Escape each literal as source.
    private def interpolate_labels(template : String, & : String -> String) : String
      parts = template.split(/[{}]/).map_with_index do |part, index|
        index.even? ? part.inspect : yield part
      end
      parts.pop if parts.last == %("")
      %({#{parts.join(", ")}}.join(""))
    end

    private def path_with_labels(members : Members) : String
      interpolate_labels(@request_uri) do |part|
        name = part.chomp('+')
        prop = ShapeMember.accessor_name_for(name)
        # Labels remain required even with input validation disabled. Glacier
        # accepts an omitted or empty accountId for the caller's own account.
        value = if @renderer.module_name == "Glacier" && name == "accountId"
                  "(input.#{prop}.presence || \"-\")"
                else
                  "::AWS.required_field!(input.#{prop}, #{@input_shape_short_name.inspect}, #{prop.inspect})"
                end
        label = "AWS::Core::HttpField.to_label(#{value}#{label_format(members[name]?)})"
        # Greedy labels keep slashes. All others form one segment.
        part.ends_with?('+') ? "URI.encode_path(#{label})" : "URI.encode_path_segment(#{label})"
      end
    end

    private def label_format(member : ServiceAPI::Target?) : String
      return "" unless member && member.traits.try(&.http_uri_param?)
      format = member.traits.try(&.timestamp_format)
      shape = @renderer.shapes[member.target]?
      format ||= shape.traits.try(&.timestamp_format) if shape.is_a?(ServiceAPI::Shape::Timestamp)
      format ? ", format: #{format.inspect}" : ""
    end

    private def host_prefix(endpoint, operation_id : String) : String?
      return unless endpoint
      template = endpoint.host_prefix
      # S3Control's endpoint rule set already supplies the account label.
      return if @static_context_params["RequiresAccountId"]? == "true" && template.includes?("{AccountId}")
      return template.inspect unless template.includes?('{')

      operation_name = operation_id.split('#').last
      interpolate_labels(template) do |name|
        prop = ShapeMember.accessor_name_for(name)
        # Host labels must also reject empty strings and invalid DNS labels.
        value = "::AWS.required_non_blank_field!(input.#{prop}, #{@input_shape_short_name.inspect}, #{prop.inspect})"
        "AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(#{value}), #{operation_name.inspect}, #{prop.inspect})"
      end
    end

    private def body_members?(members : Members) : Bool
      members.any? do |_, member|
        next true unless traits = member.traits
        !traits.http_payload? && !traits.http_uri_param? && !traits.http_query_params? &&
          traits.http_query_param.nil? && traits.http_header.nil? && traits.http_prefix_headers.nil?
      end
    end

    # Used by both the REST client and the protocol fixture writer. An
    # explicit payload is itself an HTTP response binding.
    def self.http_response_bound?(members : Members) : Bool
      members.any? do |_, member|
        next false unless traits = member.traits
        traits.http_payload? || traits.http_header || traits.http_prefix_headers || traits.http_response_code?
      end
    end

    # Unbound JSON outputs may have an empty body, for instance after a 204.
    private def response_expression(members : Members) : String
      if @renderer.protocol.rest_xml? || Operation.http_response_bound?(members)
        "#{@return_type}.from_response(response).tap(&.correct_required_defaults!)"
      else
        "#{@return_type}.from_json(body.empty? ? \"{}\" : body).tap(&.correct_required_defaults!)"
      end
    end

    # Request Content-Type for the payload
    # (https://smithy.io/2.0/aws/protocols/aws-restjson1-protocol.html#content-type):
    # member `@mediaType`, then the target shape's `@mediaType`, then the
    # type's default.
    def self.payload_content_type(input_payload, has_body_params, shapes, protocol : ServiceAPI::Shape::Service::Protocol) : String?
      # Structured body: `application/xml` for restXml, else `application/json`.
      structured_default = protocol.rest_xml? ? "application/xml" : "application/json"
      return has_body_params ? structured_default : nil if input_payload.nil?
      member_target = input_payload[1]
      if override = member_target.traits.try(&.media_type)
        return override
      end
      target_shape = shapes[member_target.target]?
      case target_shape
      when ServiceAPI::Shape::Blob       then return target_shape.traits.try(&.media_type) || "application/octet-stream"
      when ServiceAPI::Shape::StringLike then return target_shape.traits.try(&.media_type) || "text/plain"
        # Enum payloads are sent as plain text.
      when ServiceAPI::Shape::Enum    then return "text/plain"
      when ServiceAPI::Shape::IntEnum then return "text/plain"
      end
      case member_target.target
      when "smithy.api#Blob"     then "application/octet-stream"
      when "smithy.api#String"   then "text/plain"
      when "smithy.api#Document" then "application/json"
      else                            structured_default
      end
    end

    # Crystal expression for the request body: nil for Unit input, the
    # struct's serializer for body members, or the `@httpPayload` member.
    def self.build_body_expression(unit_input : Bool, input_payload, has_body_params : Bool, shapes, protocol : ServiceAPI::Shape::Service::Protocol, operation, renderer : Renderer) : String
      # Unit input: no body here; the JSON client writer sends `{}` itself.
      return "nil" if unit_input
      if input_payload.nil?
        # restXml uses the input's generated `make_xml_body`.
        return protocol.rest_xml? ? "input.make_xml_body" : "input.to_json" if has_body_params
        return "nil"
      end
      build_payload_expression(input_payload, shapes, protocol, renderer)
    end

    # Body expression for an `@httpPayload` member
    # (https://smithy.io/2.0/aws/protocols/aws-restjson1-protocol.html#httppayload-trait):
    # blobs as raw bytes, strings and enums as text, structures, unions and
    # documents through the protocol's encoder.
    private def self.build_payload_expression(input_payload, shapes, protocol, renderer) : String
      payload_target = shapes[input_payload[1].target]?
      bare = "input.#{ShapeMember.accessor_name_for(input_payload[0])}"
      case payload_target
      when ServiceAPI::Shape::Document
        # Smithy defines no XML form for documents.
        if protocol.rest_xml?
          raise "Document @httpPayload on a restXml operation is not supported — Smithy spec doesn't define Document → XML serialization."
        end
        build_structure_payload(input_payload, bare, protocol)
      when ServiceAPI::Shape::Structure
        build_structure_payload(input_payload, bare, protocol)
      when ServiceAPI::Shape::ShapeUnion
        build_union_payload(input_payload, bare, protocol, shapes, renderer, service_xml_namespace(renderer))
      when ServiceAPI::Shape::Enum
        # `(Enum | String)` isn't an `HTTP::Client::BodyType`; send its string.
        "#{bare}.try(&.to_s)"
      else
        bare
      end
    end

    # Renders the body expression for an `@httpPayload` member
    # targeting a Structure or Document shape.
    private def self.build_structure_payload(input_payload, bare : String, protocol) : String
      if protocol.rest_xml?
        # An omitted @httpPayload member emits an empty body —
        # the restXml `@httpPayload` spec says "if the value is
        # empty, the body is empty" which is the conservative
        # choice for both `nil` and `{}` cases.
        #
        # Member-level `@xmlName` on the @httpPayload member
        # renames the wire root element (the protocol-test
        # `HttpPayloadWithMemberXmlName` fixture wraps the body
        # in `<Hola>` even though the target struct's own
        # `@xmlName` is `Hello`). Pass the override into
        # `make_xml_body` so the caller's name wins; absent the
        # trait the default arg falls back to the shape's
        # `xml_root_name`.
        member_xml_name = input_payload[1].traits.try(&.xml_name)
        if member_xml_name
          %(#{bare}.try(&.make_xml_body(#{member_xml_name.inspect})) || "")
        else
          %(#{bare}.try(&.make_xml_body) || "")
        end
      else
        # Empty-struct payloads are wire-serialized as `"{}"`
        # even when the caller omits the member — restJson1
        # fixtures `RestJsonHttpWithEmptyStructurePayload` /
        # `RestJsonHttpWithHeadersButNoPayload` assert this.
        # Substitute the literal rather than letting `nil.to_json`
        # emit the JSON null token.
        %((#{bare}.try(&.to_json) || "{}"))
      end
    end

    # Renders the body expression for an `@httpPayload` member
    # targeting a Union shape. Unions can't be substituted by an
    # empty default — their wire form requires a tagged variant.
    # Leave nil → no body.
    private def self.build_union_payload(input_payload, bare : String, protocol, shapes, renderer, service_xmlns : String?) : String
      # Bare module name resolves inside the
      # `AWS::<Module>::Client` class scope. Unions are modules
      # with class-level `to_xml` / `to_json`, so we dispatch
      # through `<UnionModule>.to_xml(value, builder, name)` /
      # `<UnionModule>.to_json(value)` rather than calling on the
      # variant value.
      union_module = renderer.canonicalize_name(input_payload[1].target)
      if protocol.rest_xml?
        # restXml @httpPayload-Union wraps the body in the union's
        # own root element. Resolve the wrapping name: member-level
        # @xmlName wins, else the target union's @xmlName, else the
        # target's canonical name.
        member_xml_name = input_payload[1].traits.try(&.xml_name)
        target_shape = shapes[input_payload[1].target]?.as?(ServiceAPI::Shape::ShapeUnion)
        target_xml_name = target_shape.try(&.traits.try(&.xml_name))
        root_name = member_xml_name || target_xml_name || union_module
        # Service-level `@xmlNamespace` propagates onto the root
        # element of restXml payload bodies (Smithy spec: shape-
        # level namespaces render on the root, and for a
        # `@httpPayload`-Union the union IS the root). The
        # structure-payload path threads this via the shape's
        # own `to_xml(top_level: true)` gate; unions don't own
        # a namespace slot on their trait, so we pass the
        # service's namespace explicitly. Rust's generated
        # CloudFront / S3 input serializers do the same.
        attrs_expr = service_xmlns ? %(::Hash{"xmlns" => #{service_xmlns.inspect}}) : "nil"
        %(#{bare}.try { |__u| ::String.build { |__io| __b = ::XML::Builder.new(__io); __b.start_document("1.0", "UTF-8"); #{union_module}.to_xml(__u, __b, #{root_name.inspect}, #{attrs_expr}); __b.end_document } } || "")
      else
        # The union module's `to_json` writes the tagged `{tag: value}` form.
        "#{bare}.try { |__u| #{union_module}.to_json(__u) }"
      end
    end

    # Service-level `@xmlNamespace` URI, or nil.
    private def self.service_xml_namespace(renderer) : String?
      renderer.service.traits.xml_namespace.try(&.uri)
    end

    private def build_paginated_info(trait, input_members : Members, output_members : Members) : PaginatedInfo?
      return unless trait

      # Service-level `@paginated` defaults; operation fields win (Lambda
      # `ListAliases` declares only `items`).
      defaults = @renderer.service.traits.paginated_defaults
      input_token = trait.input_token || defaults.try(&.input_token)
      output_token = trait.output_token || defaults.try(&.output_token)
      return unless input_token && output_token
      unless input_member = input_members[input_token]?
        AWS::Codegen.warn "paginator skipped: input_token '#{input_token}' not in input members of #{@input_shape_id}"
        return
      end

      token = resolve_output_path(output_token, output_members, token: true) || return
      items_name = trait.items || defaults.try(&.items) || auto_detect_items_member(output_members)
      items = paginator_items(items_name, output_members) if items_name

      PaginatedInfo.new(
        # Accessor names (`type_`, `hash_v`).
        input_token_property: ShapeMember.accessor_name_for(input_token),
        input_token_ivar: ShapeMember.property_name_for(input_token),
        output_token_property: token[:accessor],
        items_property: items.try(&.[:accessor]),
        items_element_type: items.try(&.[:element_type]),
        input_token_type: @renderer.render_type(input_member),
      )
    end

    private def paginator_items(name : String, members : Members)
      if path = resolve_output_path(name, members)
        case shape = @renderer.shapes[path[:target].target]?
        when ServiceAPI::Shape::List
          return {accessor: path[:accessor], element_type: @renderer.render_type(shape.member)}
        when ServiceAPI::Shape::Map
          # Map items (APIGateway GetUsage) expose pages only.
          return
        end
      end
      AWS::Codegen.warn "paginator items dropped: '#{name}' did not resolve to a List target on #{@input_shape_id}"
      nil
    end

    # The only List-typed output member, or nil for none or several
    # (S3 `ListObjectsV2` has `Contents` and `CommonPrefixes`).
    private def auto_detect_items_member(output_members : Members) : String?
      candidates = output_members.select do |_, member|
        @renderer.shapes[member.target]?.is_a?(ServiceAPI::Shape::List)
      end
      candidates.first_key if candidates.size == 1
    end

    # A single walk resolves both the accessor chain and the final target.
    # A broken output token disables pagination. Bad items only disable the
    # item iterator, so the caller issues a separate warning for that case.
    private def resolve_output_path(path : String, members : Members, *, token : Bool = false) : {accessor: String, target: ServiceAPI::Target}?
      segments = path.split('.')
      accessors = [] of String
      segments.each_with_index do |segment, index|
        unless member = members[segment]?
          AWS::Codegen.warn "paginator skipped: outputToken segment '#{segment}' of '#{path}' not in struct members on #{@input_shape_id}" if token
          return
        end
        accessors << ShapeMember.accessor_name_for(segment)
        if index == segments.size - 1
          expression = accessors.join(".try(&.") + ")" * index
          return {accessor: expression, target: member}
        end

        shape = @renderer.shapes[member.target]?
        unless shape.is_a?(ServiceAPI::Shape::Structure)
          AWS::Codegen.warn "paginator skipped: outputToken segment '#{segment}' of '#{path}' is not a structure target on #{@input_shape_id}" if token
          return
        end
        members = shape.members
      end
      nil
    end
  end

  # Codegen view of one `@waitable` waiter, with each acceptor compiled.
  class Waiter
    getter name : String, method_name : String
    getter min_delay_seconds : Int32, max_delay_seconds : Int32
    getter acceptors : Array(CompiledAcceptor)
    # Waiter `documentation` (raw HTML).
    getter documentation : String?

    def initialize(@name : String, trait : ServiceAPI::Shape::Operation::Traits::Waiter, operation : ServiceAPI::Shape::Operation, shapes : Hash(String, ServiceAPI::Shape))
      @method_name = "wait_until_#{name.underscore}"
      @min_delay_seconds = trait.min_delay || 2
      @max_delay_seconds = trait.max_delay || 120
      @documentation = trait.documentation
      @acceptors = trait.acceptors.map { |a| CompiledAcceptor.new(a, operation, shapes) }
    end
  end

  # One acceptor: a state and its compiled matcher.
  class CompiledAcceptor
    enum Kind
      Success
      ErrorType
      Output
      Unsupported
    end

    getter state : String # "success"
    getter kind : Kind
    # `errorType` matcher: every code that counts as a match. Waiters name
    # errors by shape name or by awsQueryError code (IAM
    # `NoSuchEntityException` vs `NoSuchEntity`), so both are included.
    getter error_type_aliases : Array(String)?
    # `output` matcher: Bool expression over `__o`, the non-nil output.
    getter output_predicate : String?
    # `success` matcher value; `false` matches a failed call.
    getter success : Bool?

    def initialize(acceptor : ServiceAPI::Shape::Operation::Traits::Acceptor, operation : ServiceAPI::Shape::Operation, shapes : Hash(String, ServiceAPI::Shape))
      @state = acceptor.state
      matcher = acceptor.matcher
      if !(s = matcher.success).nil?
        @kind = Kind::Success
        @success = s
      elsif err = matcher.error_type
        @kind = Kind::ErrorType
        @error_type_aliases = CompiledAcceptor.resolve_error_type_aliases(err, operation, shapes)
      elsif output_match = matcher.output
        # Compiled against `__o` directly; renaming `__output` textually would
        # also hit string literals in the path.
        compiled = WaiterPath.compile(output_match.path, output_match.comparator, output_match.expected, operation.output.target, receiver: "__o")
        if compiled.nil?
          @kind = Kind::Unsupported
        else
          @kind = Kind::Output
          @output_predicate = compiled
        end
      else
        # `inputOutput` and unknown matchers; `client_helpers_writer` drops
        # these with a codegen warning.
        @kind = Kind::Unsupported
      end
    end

    # `error_type` plus the shape name and awsQueryError code of the modeled
    # error it names, if any.
    def self.resolve_error_type_aliases(error_type : String, operation : ServiceAPI::Shape::Operation, shapes : Hash(String, ServiceAPI::Shape)) : Array(String)
      aliases = [error_type]
      operation.errors.try &.each do |error_ref|
        error_shape = shapes[error_ref.target]?.try(&.as?(ServiceAPI::Shape::Structure))
        next if error_shape.nil?
        smithy_name = error_ref.target.split('#').last
        legacy = error_shape.traits.try(&.aws_query_error.try(&.code))
        matches = error_type == smithy_name || (!legacy.nil? && error_type == legacy)
        next unless matches
        aliases << smithy_name unless aliases.includes?(smithy_name)
        aliases << legacy unless legacy.nil? || aliases.includes?(legacy)
      end
      aliases
    end
  end
end
