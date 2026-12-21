# Shared emission for modeled error payloads and exception wrappers.
class AWS::Codegen::Render::Structure
  private def write_error_payload(io : IO, payload_name : String, members) : Nil
    xml = @protocol.rest_xml? || query_protocol?
    io << (xml ? "  class " : "  struct ") << payload_name << "\n"
    io << "    include ::JSON::Serializable\n" if json_serializable?
    emit_protocol_test_form_include(io)
    write_properties(io, members)
    write_initialize(io, members)
    if xml
      # Header and status members are set later by from_response.
      body = @protocol.rest_xml? ? members.reject { |m| restxml_out_of_xml_body?(m) } : members
      emit_error_payload_from_xml(io, body)
    end
    emit_sensitive_inspect(io, members)
    io << "  end\n\n"
  end

  # Payload XML factory for awsQuery and restXml. Locals carry a `__var_`
  # prefix so a member named `Reader` can't shadow the `reader` parameter;
  # `flattened_case_body` relies on that prefix. Keyword construction because
  # `from_xml` may hold only a subset of the members (restXml header/status
  # members are set by `from_response`).
  private def emit_error_payload_from_xml(io : IO, members : Array(AWS::Codegen::Render::ShapeMember)) : Nil
    io << "\n    def self.from_xml(reader : ::XML::Reader) : self\n"
    members.each do |member|
      io << "      __var_" << member.property_name << " : " << member.rendered_type << "? = nil\n"
    end
    io << "\n      AWS::Core::XML.each_child_element(reader) do |__name|\n"
    io << "        case __name\n"
    members.each do |member|
      branch = flattened_case_body(member) || "__var_#{member.property_name} = #{member.from_xml_expression}"
      io << "        when " << member.xml_response_name.inspect << " then " << branch << "\n"
    end
    io << "        else AWS::Core::XML.skip_element(reader)\n"
    io << "        end\n"
    io << "      end\n\n"
    io << "      new(\n"
    members.each do |member|
      io << "        " << member.property_name << ": __var_" << member.property_name << ",\n"
    end
    io << "      )\n"
    io << "    end\n"
  end

  # Exception-wrapper class header. `has_payload: false` is for awsQuery errors
  # whose only member is the message, which the envelope carries.
  private def emit_exception_wrapper_open(io : IO, payload_name : String, has_payload : Bool = true) : Nil
    io << Doc.format_with_deprecation(@deprecated, @documentation, indent: "  ")
    io << "  class " << @shape_name << " < ServiceError\n"
    io << "    getter payload : " << payload_name << "\n\n" if has_payload
  end

  # Exception-wrapper constructor, the same on every protocol: the full
  # base-class kwarg set, and a payload defaulting to an empty one, so
  # `Name.new(message: "boom")` works. The message is the modeled message
  # member (via `accessor_name`, which handles `_v` renames) or else `message:`.
  private def emit_exception_wrapper_initialize(io : IO, payload_name : String, msg_member : AWS::Codegen::Render::ShapeMember?) : Nil
    io << "    def initialize(@payload : " << payload_name << " = " << payload_name << ".new,\n"
    io << "                   *,\n"
    io << "                   message : ::String? = nil,\n"
    io << "                   aws_error_code : ::String? = nil,\n"
    io << "                   aws_error_type : ::String? = nil,\n"
    io << "                   aws_request_id : ::String? = nil,\n"
    io << "                   aws_extended_request_id : ::String? = nil,\n"
    io << "                   http_status_code : ::Int32? = nil,\n"
    io << "                   raw_body : ::String? = nil)\n"
    if msg_member
      io << "      super(@payload." << msg_member.accessor_name << " || message,\n"
    else
      io << "      super(message,\n"
    end
    io << "        aws_error_code: aws_error_code,\n"
    io << "        aws_error_type: aws_error_type,\n"
    io << "        aws_request_id: aws_request_id,\n"
    io << "        aws_extended_request_id: aws_extended_request_id,\n"
    io << "        http_status_code: http_status_code,\n"
    io << "        raw_body: raw_body,\n"
    io << "      )\n"
    io << "    end\n"
  end

  # The members an error's payload type carries: awsQuery / ec2Query
  # drop the message, which the envelope carries.
  private def error_payload_members : Array(AWS::Codegen::Render::ShapeMember)
    return @shape_members unless query_protocol?
    @shape_members.reject { |member| member.name.downcase == "message" }
  end

  # The JSON-protocol error member carrying the error's message: a
  # String member under one of the generic message keys (`message`,
  # `Message`, `errorMessage`) or named like one, as smithy-rs's JSON
  # error parsing matches them.
  private def json_error_message_member : AWS::Codegen::Render::ShapeMember?
    @shape_members.find do |member|
      next false unless member.json_serializable?
      next false unless member.rendered_type == "::String" || member.rendered_type == "::String?"
      json_name = member.json_name
      json_name == "message" || json_name == "Message" || json_name == "errorMessage" ||
        member.name.downcase == "message" || member.name.downcase == "errormessage" ||
        member.name.downcase == "exceptionmessage"
    end
  end

  # Whether this error is emitted in macro form (`AWS::Core::ShapeDSL`
  # payload + `json_error` / `query_error`; restXml stays expanded).
  # Members outside the body must be header, prefix-header or status
  # bindings; XML body members need a shape-runtime reader.
  private def error_dsl_eligible? : Bool
    return false if @protocol.rest_xml?
    error_payload_members.all? do |member|
      next false if member.event_stream_iterator?
      if !member.json_serializable?
        next false unless member.http_header || member.http_prefix_headers || member.http_response_code?
        next false if http_binding_kwargs(member).nil?
      elsif query_protocol?
        next false if xml_read_kwargs(member).nil?
      end
      true
    end
  end

  private def write_error_dsl(io : IO) : Nil
    members = error_payload_members
    query = query_protocol?
    payload_name = "#{@shape_name}Payload"
    http = members.any? { |member| !member.json_serializable? }

    io << "require \"../core/macros/shape_dsl\"\n"
    io << "require \"../core/macros/error_dsl\"\n"
    io << "module AWS::" << @module_name << "\n"
    has_payload = !query || !members.empty?
    if has_payload
      io << "  " << (query ? "class" : "struct") << " " << payload_name << "\n"
      io << "    include ::JSON::Serializable\n" if json_serializable?
      io << "    include ::AWS::Core::ShapeDSL::Lazy\n"
      io << "    include ::AWS::Core::ShapeDSL::Http\n" if http
      io << "    include ::AWS::Core::ShapeDSL::XmlDecoding\n" if query
      io << "    include ::AWS::Core::ShapeDSL::CborCoding\n" if @protocol.rpc_v2_cbor?
      emit_protocol_test_form_include(io)
      write_dsl_members(io, members)
      emit_sensitive_inspect(io, members)
      io << "  end\n\n"
    end

    io << Doc.format_with_deprecation(@deprecated, @documentation, indent: "  ")
    io << "  class " << @shape_name << " < ServiceError\n"
    if query
      io << "    query_error"
      io << " " << payload_name if has_payload
      io << (has_payload ? ", " : " ") << "ec2: true" if @protocol.ec2_query?
    elsif @protocol.rpc_v2_cbor?
      io << "    cbor_error " << payload_name
      json_error_message_member.try { |m| io << ", message: " << m.accessor_name }
    else
      io << "    json_error " << payload_name
      json_error_message_member.try { |m| io << ", message: " << m.accessor_name << ", message_key: " << m.json_name.inspect }
      io << ", http: true" if http
    end
    io << "\n  end\n"
    io << "end\n\n"
  end
end
