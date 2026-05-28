# restXml struct emission: request-side `make_xml_body` / `to_xml`, the
# per-member XML writers, and the error wrapper. XML reading
# (`write_struct_from_xml`) is shared with awsQuery.
class AWS::Codegen::Render::Structure
  private def write_rest_xml_methods(io : IO) : Nil
    write_make_xml_body(io) if input_reachable?
    # A streaming response body is the payload, not an XML document, so
    # `from_streaming_response` is the only constructor for these shapes.
    if has_streaming_payload?
      write_struct_to_xml(io)
      # Input shapes (PutObjectRequest) also carry streaming members.
      write_from_streaming_response(io) if output_reachable?
    elsif has_event_stream_payload?
      # The response body is an event stream (S3 `SelectObjectContent`), not XML.
      write_struct_to_xml(io)
      write_from_event_stream_response(io) if output_reachable?
    elsif s3_unwrapped_xml_output?
      # `aws.customizations#s3UnwrappedXmlOutput`: the body's root element is
      # the member's value (S3 `GetBucketLocation`).
      write_unwrapped_xml_from_response(io) if output_reachable?
    else
      # `from_xml` for output-reachable shapes only; `to_xml` for every shape,
      # since union variants and protocol-test round-trips can reference any.
      write_struct_from_xml(io) if output_reachable?
      write_struct_to_xml(io)
      # restXml outputs always get `from_response`, since the default JSON
      # constructor can't read an XML body.
      write_from_response(io) if output_reachable?
    end
  end

  # `aws.customizations#s3UnwrappedXmlOutput`: the root element is the single
  # member's value, e.g. S3 `GetBucketLocation` returns
  # `<LocationConstraint>us-west-2</LocationConstraint>`. Shapes with more
  # than one body member get a codegen warning and use the first.
  private def write_unwrapped_xml_from_response(io : IO)
    payload_members = @shape_members.reject { |m| out_of_body?(m) }
    if payload_members.size != 1
      ::AWS::Codegen.warn(
        "aws.customizations#s3UnwrappedXmlOutput shape #{@shape_name} has #{payload_members.size} payload members; expected exactly one. Emitting first-member parser only."
      )
    end
    member = payload_members.first
    out_of_body_members = @shape_members.select { |m| out_of_body?(m) }

    io << "\n    def self.from_response(response : ::HTTP::Client::Response) : self\n"
    io << "      body = response.body || \"\"\n"
    io << "      reader = ::XML::Reader.new(body)\n"
    io << "      loop do\n"
    io << "        break unless reader.read\n"
    io << "        break if reader.node_type.element?\n"
    io << "      end\n"
    # An empty `<LocationConstraint/>` (us-east-1) reads as "".
    io << "      __payload_text = AWS::Core::XML.read_text(reader)\n"
    member_expr = unwrapped_xml_value_expression(member, "__payload_text")

    io << "      result = new\n"
    # `accessor_name`: a pseudo-method collision renames the setter (`hash_v=`).
    io << "      result." << member.accessor_name << " = " << member_expr << "\n"
    out_of_body_members.each do |om|
      io << "      result." << om.accessor_name << " = " << out_of_body_optional_expression(om) << "\n"
    end
    emit_response_checksum_algorithm_reader(io, "result", "response")
    io << "      result\n"
    io << "    end\n"
  end

  # Text payload as the member's value; enums parse with the forward-compat fallback.
  private def unwrapped_xml_value_expression(member, text_expr : String) : String
    rendered = member.rendered_type
    if enum_match = rendered.match(/\A\(([A-Za-z0-9:_]+)\s*\|\s*::String\)\??\z/)
      enum_type = enum_match[1]
      "(#{enum_type}.parse?(#{text_expr}) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(#{enum_type}, #{text_expr}))"
    elsif rendered.starts_with?("::String")
      text_expr
    else
      # Any other type fails to compile rather than decode wrongly.
      text_expr
    end
  end

  # `make_xml_body(root_name)`: `to_xml` wrapped in a complete XML document.
  private def write_make_xml_body(io : IO)
    io << "\n    def make_xml_body(root_name : ::String = " << @xml_root_name.inspect << ") : ::String\n"
    io << "      ::String.build do |__io|\n"
    io << "        __builder = ::XML::Builder.new(__io)\n"
    io << "        __builder.start_document(\"1.0\", \"UTF-8\")\n"
    io << "        to_xml(__builder, root_name, top_level: true)\n"
    io << "        __builder.end_document\n"
    io << "      end\n"
    io << "    end\n"
  end

  # restXml `to_xml(builder, element_name)`: every member not bound outside
  # the body, under `element_name`. The shape's `@xmlNamespace` is only written
  # when `top_level` (Smithy: shape-level namespaces apply to the root
  # element only). `extra_attrs` carries a parent member's `@xmlNamespace`.
  private def write_struct_to_xml(io : IO)
    io << "\n    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil\n"

    attribute_members = @shape_members.select(&.xml_attribute?)
    body_members = @shape_members.reject do |member|
      restxml_out_of_xml_body?(member) || member.xml_attribute?
    end

    io << "      __attrs = {} of ::String => ::String\n"
    if uri = @xml_namespace_uri
      # `@xmlNamespace(uri:, prefix:)` → `xmlns:<prefix>`; without a prefix, `xmlns`.
      key = (prefix = @xml_namespace_prefix) ? "xmlns:#{prefix}" : "xmlns"
      io << "      __attrs[" << key.inspect << "] = " << uri.inspect << " if top_level\n"
    end
    attribute_members.each do |member|
      attr_name = member.xml_response_name
      var = "__#{member.property_name}"
      io << "      " << var << " = @" << member.property_name << "\n"
      # Same text conversion as element values, so `@timestampFormat` applies.
      value_expr = AWS::Codegen::Render.render_to_xml_text_expression(
        @shapes,
        member.target_name,
        timestamp_format: member.timestamp_format,
        value_var: var,
      )
      io << "      __attrs[" << attr_name.inspect << "] = " << value_expr << " unless " << var << ".nil?\n"
    end
    io << "      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }\n"
    io << "      builder.element(element_name, __attrs) do\n"

    body_members.each do |member|
      emit_to_xml_member(io, member)
    end

    io << "      end\n"
    io << "    end\n"
  end

  # One member of `to_xml`: structs recurse, lists and maps honor
  # `@xmlFlattened`, scalars go through the text-format helper.
  private def emit_to_xml_member(io : IO, member : AWS::Codegen::Render::ShapeMember, *, base_indent : String = "        ")
    element_name = member.xml_response_name
    target = member.target_shape
    # Member-level `@xmlNamespace`, or nil.
    attrs_literal = xmlns_attrs_literal(member.xml_namespace_uri, member.xml_namespace_prefix)

    case target
    when AWS::Codegen::ServiceAPI::Shape::Structure
      extras = attrs_literal ? ", #{attrs_literal}" : ""
      io << base_indent << "@" << member.property_name << ".try(&.to_xml(builder, " << element_name.inspect << extras << "))\n"
    when AWS::Codegen::ServiceAPI::Shape::ShapeUnion
      # Union `to_xml` is a module method, not an instance method.
      union_module = "AWS::#{@module_name}::#{@renderer.canonicalize_name(member.target_name)}"
      extras = attrs_literal ? ", #{attrs_literal}" : ""
      io << base_indent << "@" << member.property_name << ".try { |__u| " << union_module << ".to_xml(__u, builder, " << element_name.inspect << extras << ") }\n"
    when AWS::Codegen::ServiceAPI::Shape::List
      emit_to_xml_list_member(io, member, target, element_name, attrs_literal, base_indent: base_indent)
    when AWS::Codegen::ServiceAPI::Shape::Map
      emit_to_xml_map_member(io, member, target, element_name, attrs_literal, base_indent: base_indent)
    else
      emit_to_xml_scalar_member(io, member, element_name, attrs_literal, base_indent: base_indent)
    end
  end

  # `{"xmlns(:prefix)" => uri}` literal, or nil when there's no namespace.
  private def xmlns_attrs_literal(uri : String?, prefix : String?) : String?
    AWS::Codegen::Render::Renderer.xmlns_attrs_literal(uri, prefix)
  end

  private def emit_to_xml_scalar_member(io : IO, member : AWS::Codegen::Render::ShapeMember, element_name : String, attrs_literal : String?, *, base_indent : String = "        ")
    text_expr = AWS::Codegen::Render.render_to_xml_text_expression(
      @shapes, member.target_name,
      timestamp_format: member.timestamp_format,
    )
    attrs_arg = attrs_literal ? ", #{attrs_literal}" : ""
    io << base_indent << "@" << member.property_name << ".try do |__value|\n"
    io << base_indent << "  builder.element(" << element_name.inspect << attrs_arg << ") { builder.text(" << text_expr << ") }\n"
    io << base_indent << "end\n"
  end

  private def emit_to_xml_list_member(io : IO, member : AWS::Codegen::Render::ShapeMember, list_shape : AWS::Codegen::ServiceAPI::Shape::List, element_name : String, outer_attrs_literal : String?, *, base_indent : String = "        ")
    # Per https://smithy.io/2.0/aws/protocols/aws-restxml-protocol.html#list-serialization,
    # a wrapped list has one child per item, named `member` unless the list's
    # member has `@xmlName`. A `@xmlFlattened` list repeats the structure
    # member's element per item.
    item_target_name = list_shape.member.target
    item_shape = @shapes[item_target_name]?
    item_xml_name = list_shape.member.traits.try(&.xml_name) || "member"
    item_timestamp = list_shape.member.traits.try(&.timestamp_format)
    # `@xmlNamespace` on the list's member target goes on each item element.
    item_attrs_literal = xmlns_attrs_literal(
      list_shape.member.traits.try(&.xml_namespace_uri),
      list_shape.member.traits.try(&.xml_namespace_prefix),
    )
    outer_attrs_arg = outer_attrs_literal ? ", #{outer_attrs_literal}" : ""

    if member.flattened?
      # Each item is wrapped in `element_name`, carrying the member's namespace.
      iterator = "@#{member.property_name}.try &.each"
      io << base_indent << iterator << " do |__item|\n"
      emit_to_xml_list_item(io, item_target_name, item_shape, element_name, item_timestamp, outer_attrs_literal || item_attrs_literal, indent: base_indent + "  ")
      io << base_indent << "end\n"
    else
      io << base_indent << "@" << member.property_name << ".try do |__list|\n"
      io << base_indent << "  builder.element(" << element_name.inspect << outer_attrs_arg << ") do\n"
      io << base_indent << "    __list.each do |__item|\n"
      emit_to_xml_list_item(io, item_target_name, item_shape, item_xml_name, item_timestamp, item_attrs_literal, indent: base_indent + "      ")
      io << base_indent << "    end\n"
      io << base_indent << "  end\n"
      io << base_indent << "end\n"
    end
  end

  # One list item, through `emit_xml_value` so nested collections recurse.
  private def emit_to_xml_list_item(io : IO, target_name : String, shape : AWS::Codegen::ServiceAPI::Shape?, item_element_name : String, timestamp_format : String?, attrs_literal : String?, *, indent : String)
    emit_xml_value(io, shape, target_name, "__item", item_element_name, timestamp_format, attrs_literal, indent: indent, depth: 1)
  end

  # Writes the `builder.element(...)` (or recursive call) for a value of
  # `shape`. Delegates to `Renderer#emit_xml_value`, which union variants
  # share. `depth` suffixes loop variables so nested collections don't shadow
  # their parent's.
  private def emit_xml_value(io : IO, shape : AWS::Codegen::ServiceAPI::Shape?, target_name : String, value_expr : String, element_name : String, timestamp_format : String?, attrs_literal : String? = nil, *, indent : String, depth : Int32 = 1)
    @renderer.emit_xml_value(io, shape, target_name, value_expr, element_name, timestamp_format, attrs_literal, indent: indent, depth: depth)
  end

  private def emit_to_xml_map_member(io : IO, member : AWS::Codegen::Render::ShapeMember, map_shape : AWS::Codegen::ServiceAPI::Shape::Map, element_name : String, outer_attrs_literal : String?, *, base_indent : String = "        ")
    # Per https://smithy.io/2.0/aws/protocols/aws-restxml-protocol.html#map-serialization,
    # a wrapped map is `<element><entry><key>K</key><value>V</value></entry>…</element>`;
    # a `@xmlFlattened` map repeats `<element><key>K</key><value>V</value></element>`
    # per pair. `<key>` / `<value>` honor `@xmlName`.
    key_name = map_shape.key.traits.try(&.xml_name) || "key"
    value_name = map_shape.value.traits.try(&.xml_name) || "value"
    key_target_name = map_shape.key.target
    value_target_name = map_shape.value.target
    key_shape = @shapes[key_target_name]?
    value_shape = @shapes[value_target_name]?
    key_timestamp = map_shape.key.traits.try(&.timestamp_format)
    value_timestamp = map_shape.value.traits.try(&.timestamp_format)
    # `@xmlNamespace` on the map's key / value targets applies to each pair's
    # `<K>` / `<V>` elements.
    key_attrs_literal = xmlns_attrs_literal(
      map_shape.key.traits.try(&.xml_namespace_uri),
      map_shape.key.traits.try(&.xml_namespace_prefix),
    )
    value_attrs_literal = xmlns_attrs_literal(
      map_shape.value.traits.try(&.xml_namespace_uri),
      map_shape.value.traits.try(&.xml_namespace_prefix),
    )
    outer_attrs_arg = outer_attrs_literal ? ", #{outer_attrs_literal}" : ""

    if member.flattened?
      iterator = "@#{member.property_name}.try &.each"
      io << base_indent << iterator << " do |__k, __v|\n"
      io << base_indent << "  builder.element(" << element_name.inspect << outer_attrs_arg << ") do\n"
      emit_to_xml_map_pair(io, key_name, value_name, key_target_name, value_target_name, key_shape, value_shape, key_timestamp, value_timestamp, key_attrs_literal, value_attrs_literal, indent: base_indent + "    ")
      io << base_indent << "  end\n"
      io << base_indent << "end\n"
    else
      io << base_indent << "@" << member.property_name << ".try do |__map|\n"
      io << base_indent << "  builder.element(" << element_name.inspect << outer_attrs_arg << ") do\n"
      io << base_indent << "    __map.each do |__k, __v|\n"
      io << base_indent << "      builder.element(\"entry\") do\n"
      emit_to_xml_map_pair(io, key_name, value_name, key_target_name, value_target_name, key_shape, value_shape, key_timestamp, value_timestamp, key_attrs_literal, value_attrs_literal, indent: base_indent + "        ")
      io << base_indent << "      end\n"
      io << base_indent << "    end\n"
      io << base_indent << "  end\n"
      io << base_indent << "end\n"
    end
  end

  # One map pair as `<key>` / `<value>` children; the caller supplies the
  # wrapping element (`<entry>`, or the member name when flattened).
  private def emit_to_xml_map_pair(io : IO, key_name : String, value_name : String, key_target_name : String, value_target_name : String, key_shape : AWS::Codegen::ServiceAPI::Shape?, value_shape : AWS::Codegen::ServiceAPI::Shape?, key_timestamp : String?, value_timestamp : String?, key_attrs_literal : String?, value_attrs_literal : String?, *, indent : String)
    emit_xml_value(io, key_shape, key_target_name, "__k", key_name, key_timestamp, key_attrs_literal, indent: indent, depth: 2)
    emit_xml_value(io, value_shape, value_target_name, "__v", value_name, value_timestamp, value_attrs_literal, indent: indent, depth: 2)
  end

  # True when an HTTP binding puts the member outside the XML body.
  private def restxml_out_of_xml_body?(member : AWS::Codegen::Render::ShapeMember) : Bool
    member.http_payload? || member.http_response_code? || member.http_uri_param? ||
      member.http_query_params? || !member.http_header.nil? ||
      !member.http_prefix_headers.nil? || !member.http_query_param.nil?
  end

  # restXml error wrapper. Errors arrive as
  # `<ErrorResponse><Error>…</Error><RequestId>…</RequestId></ErrorResponse>`,
  # or, from S3, as a bare `<Error>`; both are accepted.
  private def write_rest_xml_error_wrapper(io : IO)
    payload_name = "#{@shape_name}Payload"

    io << "module AWS::" << @module_name << "\n"

    write_error_payload(io, payload_name, @shape_members)
    emit_exception_wrapper_open(io, payload_name)

    io << "    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self\n"
    io << "      payload = " << payload_name << ".new\n"
    io << "      unless body.empty?\n"
    io << "        begin\n"
    io << "          reader = ::XML::Reader.new(body)\n"
    io << "          loop do\n"
    io << "            break unless reader.read\n"
    io << "            next unless reader.node_type.element?\n"
    # Local name, so prefixed envelopes (`<x:ErrorResponse>`) match too.
    io << "            case AWS::Core::XML.local_name(reader)\n"
    io << "            when \"ErrorResponse\"\n"
    io << "              AWS::Core::XML.each_child_element(reader) do |__name|\n"
    io << "                case __name\n"
    io << "                when \"Error\" then payload = " << payload_name << ".from_xml(reader)\n"
    io << "                else               AWS::Core::XML.skip_element(reader)\n"
    io << "                end\n"
    io << "              end\n"
    io << "              break\n"
    io << "            when \"Error\"\n"
    io << "              payload = " << payload_name << ".from_xml(reader)\n"
    io << "              break\n"
    io << "            else AWS::Core::XML.skip_element(reader)\n"
    io << "            end\n"
    io << "          end\n"
    io << "        rescue ::XML::Error\n"
    io << "        end\n"
    io << "      end\n"
    # Out-of-body bindings, through `accessor_name` (pseudo-method renames).
    @shape_members.each do |member|
      next if member.json_serializable?
      io << "      payload." << member.accessor_name << " = " << out_of_body_optional_expression(member) << "\n"
    end
    # Same diagnostic fields as the catch-all `ServiceError.from_response`.
    # The body's `<Message>` covers payloads without a `message` member.
    io << "      new(payload,\n"
    io << "        message: AWS::Core::RestXmlErrorDispatch.message_from(body),\n"
    # HEAD 404s (S3 HeadBucket / HeadObject) have no body and so no `<Code>`;
    # the shape name is the error code.
    io << "        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || " << @shape_name.inspect << ",\n"
    # Some services carry the request id only in the body's `<RequestId>`.
    io << "        aws_request_id: response.headers[\"x-amz-request-id\"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),\n"
    io << "        aws_extended_request_id: response.headers[\"x-amz-id-2\"]?,\n"
    io << "        http_status_code: response.status_code,\n"
    io << "        raw_body: body,\n"
    io << "      )\n"
    io << "    end\n\n"

    # A modeled `message` member wins over the body's `<Message>`.
    msg_member = @shape_members.find { |member| member.name.downcase == "message" }
    emit_exception_wrapper_initialize(io, payload_name, msg_member)

    io << "  end\n"
    io << "end\n\n"
  end
end
