# Frame dispatch is the same for REST and awsJson. Each protocol handles
# the surrounding HTTP response and any initial-response frame separately.
module AWS::Codegen::Render::EventStreamWriter
  # A pull parser over the event payload; an empty payload parses as `{}`.
  EMPTY_PAYLOAD_TOLERANT_PULL_PARSER = "::JSON::PullParser.new(__payload.empty? ? \"{}\" : ::String.new(__payload))"

  private def emit_event_decoders(io : IO, info : EventStreamInfo) : String
    union_type = info.union_type
    fq_union = Render.qualify_in_module("#{union_type}::Type", @module_name)
    unknown_class = Render.qualify_in_module("#{union_type}::Unknown", @module_name)
    io << "          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {\n"
    io << "            case __event_type\n"
    info.event_variants.each do |variant|
      variant_class = Render.qualify_in_module("#{union_type}::Variants::#{variant.variant_class}", @module_name)
      io << "            when " << variant.wire_name.inspect << "\n"
      io << "              " << variant_class << ".new(" << event_variant_decode(variant) << ").as(" << fq_union << "?)\n"
    end
    io << "            else " << unknown_class << ".new.as(" << fq_union << "?)\n"
    io << "            end\n"
    io << "          }\n"
    io << "          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {\n"
    io << "            case __exception_type\n"
    info.exception_variants.each do |variant|
      exception_class = Render.qualify_in_module(variant.exception_class, @module_name)
      if @renderer.protocol.rest_xml?
        # `parse_root` positions the reader on the root element, where
        # `from_xml` expects it.
        io << "            when " << variant.wire_name.inspect << " then ::AWS::Core::XML.parse_root(::String.new(__payload)) { |__reader| " << exception_class
        io << ".from_xml(__reader) }.as(::Exception?)\n"
      else
        io << "            when " << variant.wire_name.inspect << "\n"
        # Exception frames whose members are all optional can arrive with an
        # empty payload; parse that as `{}`.
        io << "              __payload_str = ::String.new(__payload)\n"
        io << "              __ex = " << exception_class << ".from_json(__payload_str.empty? ? \"{}\" : __payload_str)\n"
        io << "              __ex.aws_error_code = __exception_type\n"
        io << "              __ex.as(::Exception?)\n"
      end
    end
    io << "            end\n"
    io << "          }\n"
    fq_union
  end

  private def event_variant_decode(variant : EventStreamVariant) : String
    xml = @renderer.protocol.rest_xml?
    shape = @renderer.shapes[variant.target]?
    unless shape.is_a?(ServiceAPI::Shape::Structure)
      raise "Unexpected event-stream variant target: #{variant.target}" if xml
      return EMPTY_PAYLOAD_TOLERANT_PULL_PARSER
    end
    event = Render.qualify_in_module(@renderer.canonicalize_name(variant.target), @module_name)
    return "#{event}.new" if shape.members.empty?

    payload = shape.members.find { |_, member| member.traits.try(&.event_payload?) }
    unless payload
      raise "restXml event-stream variant #{variant.target} has members but no @eventPayload — not yet supported (would need full-body XML decode of multiple members)" if xml
      return EMPTY_PAYLOAD_TOLERANT_PULL_PARSER
    end
    name, member = payload
    property = Render::ShapeMember.property_name_for(name)
    target = @renderer.shapes[member.target]?
    value = if target.is_a?(ServiceAPI::Shape::Blob)
              "__payload"
            elsif !xml && target.is_a?(ServiceAPI::Shape::StringLike)
              "::String.new(__payload)"
            elsif target.is_a?(ServiceAPI::Shape::Structure)
              qualified = Render.qualify_in_module(@renderer.canonicalize_name(member.target), @module_name)
              if xml
                "::AWS::Core::XML.parse_root(::String.new(__payload)) { |__reader| #{qualified}.from_xml(__reader) }"
              else
                "#{qualified}.from_json(::String.new(__payload))"
              end
            else
              protocol = xml ? "restXml" : (@renderer.protocol.rest_json1? ? "restJson" : "awsJson")
              supported = xml ? "Blob/Structure" : "Blob/String/Structure"
              raise "#{protocol} event-stream variant #{variant.target} @eventPayload target #{member.target} is #{target.class.name} — only #{supported} supported"
            end
    "#{event}.new(#{property}: #{value})"
  end
end
