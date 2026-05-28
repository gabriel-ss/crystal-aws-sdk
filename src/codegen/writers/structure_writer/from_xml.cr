# Cursor-driven `from_xml(reader)` for `Render::Structure`, shared by the
# awsQuery and restXml response paths.
class AWS::Codegen::Render::Structure
  # Walks the element's children, reading known members (by `@xmlName` when
  # set) and skipping unknown ones.
  private def write_struct_from_xml(io : IO)
    io << "\n    def self.from_xml(reader : ::XML::Reader) : self\n"

    # `__var_` keeps member locals from colliding with `reader`, `__name`
    # and `__attr_raw`.
    @shape_members.each do |member|
      io << "      __var_" << member.property_name << " : " << member.rendered_type << "? = nil\n"
    end

    # `@xmlAttribute` members must be read before `each_child_element`
    # moves the reader past the start tag.
    attribute_members = @shape_members.select(&.xml_attribute?)
    body_members = @shape_members.reject(&.xml_attribute?)
    attribute_members.each do |member|
      attr_name = member.xml_response_name
      coerced = xml_attribute_value_expression(member, "__attr_raw")
      io << "      __attr_raw = reader[" << attr_name.inspect << "]?\n"
      io << "      __var_" << member.property_name << " = " << coerced << " unless __attr_raw.nil?\n"
    end

    io << "\n      AWS::Core::XML.each_child_element(reader) do |__name|\n"
    io << "        case __name\n"
    body_members.each do |member|
      branch = flattened_case_body(member) || "__var_#{member.property_name} = #{member.from_xml_expression}"
      io << "        when " << member.xml_response_name.inspect << " then " << branch << "\n"
    end
    io << "        else AWS::Core::XML.skip_element(reader)\n"
    io << "        end\n"
    io << "      end\n\n"

    # A member absent from the wire takes its Smithy `@default`. Absence is
    # tested with `.nil?`, not `||`, so a wire `false` is kept.
    io << "      new(\n"
    @shape_members.each do |member|
      var = "__var_#{member.property_name}"
      if raw_default = member.default
        target_canonical_type = "AWS::#{@module_name}::#{@renderer.canonicalize_name(member.target_name)}" if member.target_shape.is_a?(AWS::Codegen::ServiceAPI::Shape::Enum)
        default_expr = AWS::Codegen::Render.crystal_default_literal(raw_default, member.rendered_type, member.target_shape, target_canonical_type)
        io << "        " << var << ".nil? ? (" << default_expr << ") : " << var
      else
        # Missing members stay nil, required or not: storage is nilable and
        # `field!` raises on access, as the JSON path and other SDKs do.
        io << "        " << var
      end
      io << ",\n"
    end
    io << "      )\n"
    io << "    end\n"
  end

  # Converts an `@xmlAttribute` string to the member's Crystal type.
  private def xml_attribute_value_expression(member : AWS::Codegen::Render::ShapeMember, raw_var : String) : String
    case member.rendered_type
    when "::String"  then raw_var
    when "::Bool"    then "#{raw_var} == \"true\""
    when "::Int8"    then "#{raw_var}.to_i8"
    when "::Int16"   then "#{raw_var}.to_i16"
    when "::Int32"   then "#{raw_var}.to_i32"
    when "::Int64"   then "#{raw_var}.to_i64"
    when "::UInt8"   then "#{raw_var}.to_u8"
    when "::UInt16"  then "#{raw_var}.to_u16"
    when "::UInt32"  then "#{raw_var}.to_u32"
    when "::UInt64"  then "#{raw_var}.to_u64"
    when "::Float32" then "#{raw_var}.to_f32"
    when "::Float64" then "#{raw_var}.to_f64"
    when "::Time"
      # Defaults to ISO 8601, as for element text.
      case member.timestamp_format
      when "epoch-seconds" then "::Time.unix(#{raw_var}.to_i64)"
      when "http-date"     then "::Time::Format::HTTP_DATE.parse(#{raw_var})"
      else                      "::Time.parse_iso8601(#{raw_var})"
      end
    else
      # Known enum values become the enum member; unknown ones stay strings.
      target = @shapes[member.target_name]?
      case target
      when ::AWS::Codegen::ServiceAPI::Shape::IntEnum
        "#{member.rendered_type}.from_value(#{raw_var}.to_i32)"
      when ::AWS::Codegen::ServiceAPI::Shape::Enum
        enum_class = enum_class_of(member)
        "(#{enum_class}.parse?(#{raw_var}) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(#{enum_class}, #{raw_var}))"
      else
        raw_var
      end
    end
  end

  # The `when` branch body for an `@xmlFlattened` member: each occurrence of
  # the element is one entry, appended to an accumulator. Nil otherwise.
  private def flattened_case_body(member : AWS::Codegen::Render::ShapeMember) : String?
    return unless member.flattened?
    accumulator = "(__var_#{member.property_name} ||= #{member.rendered_type}.new)"
    if elem_expr = member.flattened_element_expression
      "#{accumulator} << (#{elem_expr})"
    elsif (key_expr = member.flattened_map_key_expression) && (value_expr = member.flattened_map_value_expression)
      "AWS::Core::XML.read_map_entry(reader, #{accumulator}, " \
      "key_name: #{member.flattened_map_key_xml_name.inspect}, value_name: #{member.flattened_map_value_xml_name.inspect}, " \
      "read_key: ->(reader : ::XML::Reader) { #{key_expr} }, " \
      "read_value: ->(reader : ::XML::Reader) { #{value_expr} })"
    end
  end
end
