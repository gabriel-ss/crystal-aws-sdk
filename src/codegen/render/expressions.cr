require "json"

# Crystal-source expression helpers. Module functions need no per-service
# state; `Renderer` methods resolve shape IDs to Crystal names and so honor
# the service's rename maps.
module AWS::Codegen::Render
  def self.ec2_query_default_name(name : String) : String
    return name if name.empty?
    name[0].upcase.to_s + name[1..]
  end

  # Prepends `::AWS::<module>::` to a rendered shape name unless it is already
  # absolute or a prelude type (`Nil`, `Bytes`), for contexts without lexical
  # lookup (macro arguments resolved via `.resolve`).
  def self.qualify_in_module(rendered : String, module_name : String) : String
    return rendered if rendered.starts_with?("::")
    return "::#{rendered}" if rendered == "Nil" || rendered == "Bytes"
    "::AWS::#{module_name}::#{rendered}"
  end

  # Strips a Smithy namespace (`foo.bar#Name`) and makes the rest a Crystal
  # constant (no spaces or leading underscores, first letter uppercased):
  # `"API Gateway"` → `"APIGateway"`. Shape IDs should go through
  # `Renderer#canonicalize_name`, which applies the service's renames.
  def self.canonicalize_name(name : String) : String
    base = name.split('#').last.gsub(' ', "").lstrip('_')
    base.empty? ? base : base[0].upcase.to_s + base[1..]
  end

  # Crystal types for the Smithy prelude shapes, which the model doesn't define.
  # https://smithy.io/2.0/spec/model.html#smithy-prelude
  SMITHY_PRELUDE_TYPES = {
    "smithy.api#Blob"             => "::Bytes",
    "smithy.api#Boolean"          => "::Bool",
    "smithy.api#PrimitiveBoolean" => "::Bool",
    "smithy.api#String"           => "::String",
    "smithy.api#Byte"             => "::Int8",
    "smithy.api#PrimitiveByte"    => "::Int8",
    "smithy.api#Short"            => "::Int16",
    "smithy.api#PrimitiveShort"   => "::Int16",
    "smithy.api#Integer"          => "::Int32",
    "smithy.api#PrimitiveInteger" => "::Int32",
    "smithy.api#Long"             => "::Int64",
    "smithy.api#PrimitiveLong"    => "::Int64",
    "smithy.api#Float"            => "::Float32",
    "smithy.api#PrimitiveFloat"   => "::Float32",
    "smithy.api#Double"           => "::Float64",
    "smithy.api#PrimitiveDouble"  => "::Float64",
    # BigInteger / BigDecimal are absent on purpose (`render_type` raises):
    # `::BigInt` / `::BigDecimal` would link libgmp into every binary using
    # the service. No AWS service uses them; Go's SDK rejects them too.
    "smithy.api#Timestamp" => "::Time",
    "smithy.api#Document"  => "::AWS::Document",
    # https://smithy.io/2.0/spec/simple-types.html#unit-type
    # Union variants and `intEnum` members target `Unit` for "no payload".
    "smithy.api#Unit" => "::Nil",
  }

  # Re-emits a JSON string lexeme (with quotes) as a Crystal string literal.
  # Model text must never be spliced into generated source raw: `#{...}`
  # would interpolate, backticks would run commands, and `\"` would end the
  # literal.
  def self.crystal_string_literal(raw_lexeme : String) : String
    ::JSON.parse(raw_lexeme).as_s.inspect
  end

  # Crystal expression for a raw Smithy `@default` JSON literal, typed to the
  # member's rendered type (numeric suffixes, Bytes, Time, Document, enum
  # constants).
  def self.crystal_default_literal(raw_default : String, rendered_type : String, target_shape : ServiceAPI::Shape? = nil, target_canonical_type : String? = nil) : String
    # An enum default renders as its constant (Bedrock
    # `GuardrailStreamConfiguration.trace` → `GuardrailTrace::Disabled`). A
    # default that is not an enum member stays a raw string, which the
    # `(Enum | ::String)` type accepts.
    if target_shape.is_a?(ServiceAPI::Shape::Enum) && target_canonical_type
      trimmed = raw_default.strip
      if trimmed =~ /^"(.+)"$/
        wire_value = $1
        match = target_shape.members.find do |_member_name, member|
          enum_value = member.traits.try(&.enum_value)
          enum_value == wire_value
        end
        if match
          member_name, _ = match
          # Must match the constant name `Render::Enum` emits.
          return "#{target_canonical_type}::#{Render::Naming.enum_member_name(member_name)}"
        end
      end
    end
    trimmed = raw_default.strip
    # Document defaults need `::AWS::Document.new(...)`: bare `{}` / `[]` are
    # untyped.
    if rendered_type == "::AWS::Document"
      return "nil" if trimmed == "null"
      return "::AWS::Document.new({} of ::String => ::AWS::Document)" if trimmed == "{}"
      return "::AWS::Document.new([] of ::AWS::Document)" if trimmed == "[]"
      if trimmed =~ /\A".*"\z/m
        return "::AWS::Document.new(#{crystal_string_literal(trimmed)})"
      end
      # Composite defaults (`{"k":"v"}`) are parsed at runtime from an escaped
      # string literal, never spliced as source.
      return "::AWS::Document.from_json(#{trimmed.inspect})"
    end
    # Timestamp defaults are epoch seconds.
    if rendered_type == "::Time"
      return "nil" if trimmed == "null"
      return "::Time.unix(#{trimmed})"
    end
    case trimmed
    when "null" then "nil"
    when "[]"   then "#{rendered_type}.new"
    when "{}"   then "#{rendered_type}.new"
    when %("")
      # `@default("")` on a blob is an empty payload.
      rendered_type == "::Bytes" ? "::Bytes.empty" : trimmed
    when /^".*"$/
      # Blob defaults are base64; decode now and emit a `Bytes[...]` literal.
      if rendered_type == "::Bytes"
        decoded = Base64.decode(trimmed[1..-2])
        "::Bytes[#{decoded.join(", ")}]"
      else
        # Escape model text through `crystal_string_literal`, never splice it.
        crystal_string_literal(trimmed)
      end
    else
      case rendered_type
      when "::Float32"
        # A bare integer needs `.0_f32`; a literal with `.` or an exponent
        # takes only the suffix (`1E-5.0_f32` would not parse).
        float_shape = trimmed.includes?('.') || trimmed.includes?('e') || trimmed.includes?('E')
        float_shape ? "#{trimmed}_f32" : "#{trimmed}.0_f32"
      when "::Float64"
        float_shape = trimmed.includes?('.') || trimmed.includes?('e') || trimmed.includes?('E')
        float_shape ? trimmed : "#{trimmed}.0"
      when "::Int64"  then "#{trimmed}_i64"
      when "::UInt64" then "#{trimmed}_u64"
      when "::Int16"  then "#{trimmed}_i16"
      when "::UInt16" then "#{trimmed}_u16"
      when "::Int8"   then "#{trimmed}_i8"
      when "::UInt8"  then "#{trimmed}_u8"
      else                 trimmed
      end
    end
  end

  # `AWS::JSON::*Converter` for a `@timestampFormat`; nil means epoch seconds
  # (the awsJson default).
  def self.timestamp_converter_for(format : String?) : String
    case format
    when "date-time" then "AWS::JSON::DateTimeStringConverter"
    when "http-date" then "AWS::JSON::HttpDateStringConverter"
    else                  "AWS::JSON::EpochSecondsConverter"
    end
  end

  # Expression giving the XML text of a scalar held in `value_var`, for the
  # restXml writer's `builder.text(...)`. `timestamp_format` is the format
  # already resolved by the caller.
  def self.render_to_xml_text_expression(shapes : Hash(String, ServiceAPI::Shape), target_name : String, *, timestamp_format : String? = nil, value_var : String = "__value") : String
    formatter, format = xml_text_formatter(shapes, target_name, timestamp_format: timestamp_format)
    case formatter
    when "format_text" then "#{value_var}.to_s"
    when "format_time" then %(AWS::Core::XMLWriter.format_time(#{value_var}, #{format.inspect}))
    else                    "AWS::Core::XMLWriter.#{formatter}(#{value_var})"
    end
  end

  # The `AWS::Core::XMLWriter` formatter for a scalar of `target_name`, with
  # the timestamp format (`format_time` only). Strings, enums and numbers use
  # `format_text` (`to_s`), which prints the spec's decimal form or the enum's
  # wire value.
  def self.xml_text_formatter(shapes : Hash(String, ServiceAPI::Shape), target_name : String, *, timestamp_format : String? = nil) : {String, String?}
    case target_name
    when "smithy.api#Blob"                                   then return {"format_blob", nil}
    when "smithy.api#Boolean", "smithy.api#PrimitiveBoolean" then return {"format_bool", nil}
    when "smithy.api#Timestamp"                              then return {"format_time", timestamp_format}
    end
    case shape = shapes[target_name]?
    when ServiceAPI::Shape::Blob      then {"format_blob", nil}
    when ServiceAPI::Shape::Boolean   then {"format_bool", nil}
    when ServiceAPI::Shape::Timestamp then {"format_time", timestamp_format || shape.traits.try(&.timestamp_format)}
    else                                   {"format_text", nil}
    end
  end

  class Renderer
    # Shape-ID names: the service `rename` map first, then the I/O suffix
    # renames, then `Render.canonicalize_name`.
    def canonicalize_name(name : String) : String
      if name.includes?('#')
        if renamed = @service_rename[name]?
          return renamed
        end
        if io_renamed = @operation_io_renames[name]?
          return io_renamed
        end
      end
      Render.canonicalize_name(name)
    end

    def render_type(target : ServiceAPI::Target, *, module_name : String? = nil) : String
      render_type(target.target, module_name: module_name)
    end

    # Prelude types are fully qualified (`::Bool`) so a generated constant of
    # the same name can't shadow them (`AttributeValue::Bool`). `module_name`
    # likewise qualifies generated shape names, which included modules could
    # otherwise shadow (`Options` vs `JSON::Serializable::Options`).
    def render_type(shape_name : String, *, module_name : String? = nil) : String
      if shape_name == "smithy.api#BigInteger" || shape_name == "smithy.api#BigDecimal"
        raise <<-MSG
          Unsupported Smithy primitive: #{shape_name}

          Mapping #{shape_name} to Crystal's `::BigInt` / `::BigDecimal` would link
          `libgmp` into every binary that requires the affected service, even if
          the consumer never touches the offending field (verified: `require "big"`
          alone pulls `libgmp.so.10` via the `@[Link("gmp")]` annotation on
          `lib LibGMP`). Mapping to `String` (Go SDK's lossless alternative) is
          the other option but loses ergonomic math on the value.

          No AWS service uses BigInteger/BigDecimal today. If this error fires,
          AWS has shipped a new spec that does — decide between (a) `::String`
          mapping with a documented precision caveat, (b) `::BigInt`/`::BigDecimal`
          with a per-service opt-in flag so other services don't pay the libgmp
          cost, or (c) refusing to generate that specific service. Add the chosen
          mapping under `SMITHY_PRELUDE_TYPES` and revisit this guard.
          MSG
      end
      # https://smithy.io/2.0/additional-specs/protocols/smithy-rpc-v2-cbor.html#shape-serialization:
      # "Document types are not currently supported in this protocol."
      if @protocol.rpc_v2_cbor? && (shape_name == "smithy.api#Document" || @shapes[shape_name]?.is_a?(ServiceAPI::Shape::Document))
        raise "Unsupported Smithy type for RPC v2 CBOR: #{shape_name} in #{@selected_service_id}. The protocol defines no document encoding; decide how to handle the service before generating it."
      end
      if prelude = SMITHY_PRELUDE_TYPES[shape_name]?
        return prelude
      end
      qualify = ->(local : String) { module_name ? "AWS::#{module_name}::#{local}" : local }
      case shape = @shapes[shape_name]
      in ServiceAPI::Shape::Blob     then "::Bytes"
      in ServiceAPI::Shape::Boolean  then "::Bool"
      in ServiceAPI::Shape::Document then "::AWS::Document"
      in ServiceAPI::Shape::Double   then "::Float64"
      in ServiceAPI::Shape::Float    then "::Float32"
      in ServiceAPI::Shape::Long     then "::Int64"
      in ServiceAPI::Shape::Integer  then "::Int32"
      in ServiceAPI::Shape::List
        # https://smithy.io/2.0/spec/type-refinement-traits.html#sparse-trait
        element = render_type(shape.member, module_name: module_name)
        element += "?" if shape.sparse?
        "::Array(#{element})"
      in ServiceAPI::Shape::Map
        value_type = render_type(shape.value, module_name: module_name)
        value_type += "?" if shape.sparse?
        "::Hash(#{render_type(shape.key, module_name: module_name)}, #{value_type})"
      in ServiceAPI::Shape::StringLike then "::String"
      in ServiceAPI::Shape::Structure  then qualify.call(canonicalize_name(shape_name))
      in ServiceAPI::Shape::Timestamp  then "::Time"
      in ServiceAPI::Shape::Enum       then "(#{qualify.call(canonicalize_name(shape_name))} | ::String)"
      in ServiceAPI::Shape::IntEnum    then "::Int32"
      in ServiceAPI::Shape::ShapeUnion then "#{qualify.call(canonicalize_name(shape_name))}::Type"
      in ServiceAPI::Shape             then raise "Unresolved Shape #{shape_name}"
      end
    end

    # Expression that parses the value at the current `reader : ::XML::Reader`
    # element, for generated `from_xml` methods. The `Target` overload applies
    # the member's `@timestampFormat` over the target shape's.
    def render_from_xml_expression(target : ServiceAPI::Target) : String
      if reader = xml_scalar_reader(target.target, target.traits.try(&.timestamp_format))
        return "AWS::Core::XML.#{reader}(reader)"
      end
      render_from_xml_expression(target.target)
    end

    # The `AWS::Core::XML` reader (`read_text`, `read_i32`,
    # `read_epoch_seconds`, ...) for a scalar shape; nil for anything
    # else. A member's `@timestampFormat` overrides the shape's, which
    # overrides the XML protocols' default (`date-time`).
    def xml_scalar_reader(shape_name : String, timestamp_format : String? = nil) : String?
      case shape_name
      when "smithy.api#Blob"                                   then return "read_bytes"
      when "smithy.api#Boolean", "smithy.api#PrimitiveBoolean" then return "read_bool"
      when "smithy.api#Float", "smithy.api#PrimitiveFloat"     then return "read_f32"
      when "smithy.api#Double", "smithy.api#PrimitiveDouble"   then return "read_f64"
      when "smithy.api#Long", "smithy.api#PrimitiveLong"       then return "read_i64"
      when "smithy.api#Integer", "smithy.api#PrimitiveInteger" then return "read_i32"
        # Width matters: `Byte` is `Int8`, `Short` is `Int16`, matching
        # the declared property types.
      when "smithy.api#Short", "smithy.api#PrimitiveShort" then return "read_i16"
      when "smithy.api#Byte", "smithy.api#PrimitiveByte"   then return "read_i8"
      when "smithy.api#String"                             then return "read_text"
      when "smithy.api#Timestamp"                          then return xml_time_reader(timestamp_format)
      end
      case shape = @shapes[shape_name]?
      when ServiceAPI::Shape::Blob       then "read_bytes"
      when ServiceAPI::Shape::Boolean    then "read_bool"
      when ServiceAPI::Shape::Double     then "read_f64"
      when ServiceAPI::Shape::Float      then "read_f32"
      when ServiceAPI::Shape::Long       then "read_i64"
      when ServiceAPI::Shape::Integer    then "read_i32"
      when ServiceAPI::Shape::IntEnum    then "read_i32"
      when ServiceAPI::Shape::Enum       then nil
      when ServiceAPI::Shape::StringLike then "read_text"
      when ServiceAPI::Shape::Timestamp
        xml_time_reader(timestamp_format || shape.traits.try(&.timestamp_format))
      end
    end

    private def xml_time_reader(format : String?) : String
      case format
      when "epoch-seconds" then "read_epoch_seconds"
      when "http-date"     then "read_http_date"
      else                      "read_time"
      end
    end

    def render_from_xml_expression(shape_name : String) : String
      if reader = xml_scalar_reader(shape_name)
        return "AWS::Core::XML.#{reader}(reader)"
      end
      return %(raise "XML serialization not implemented for prelude shape #{shape_name}") if SMITHY_PRELUDE_TYPES.has_key?(shape_name)
      case shape = @shapes[shape_name]
      in ServiceAPI::Shape::Document then %(raise "XML serialization not implemented for Document shape #{shape_name}")
      in ServiceAPI::Shape::Blob, ServiceAPI::Shape::Boolean, ServiceAPI::Shape::Double, ServiceAPI::Shape::Float,
         ServiceAPI::Shape::Long, ServiceAPI::Shape::Integer, ServiceAPI::Shape::IntEnum, ServiceAPI::Shape::StringLike,
         ServiceAPI::Shape::Timestamp
        raise "unreachable: #{shape_name} is a scalar (xml_scalar_reader)"
      in ServiceAPI::Shape::Structure then "#{canonicalize_name(shape_name)}.from_xml(reader)"
      in ServiceAPI::Shape::List
        # `([] of T).tap` fixes the element type, which `read_array`'s `typeof`
        # infers incompletely for recursive unions. `@sparse` makes the element
        # type nilable to match `render_type`; xsi:nil itself is not detected.
        element_type = render_type(shape.member)
        element_type += "?" if shape.sparse?
        "(([] of #{element_type}).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << #{render_from_xml_expression(shape.member)} } })"
      in ServiceAPI::Shape::Enum
        # Known wire values parse to the enum, others stay strings, matching
        # the `(Enum | ::String)` type.
        "(__enum_v = AWS::Core::XML.read_text(reader); #{canonicalize_name(shape_name)}.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(#{canonicalize_name(shape_name)}, __enum_v))"
      in ServiceAPI::Shape::Map        then render_map_from_xml(shape)
      in ServiceAPI::Shape::ShapeUnion then "#{canonicalize_name(shape_name)}.from_xml(reader)"
      in ServiceAPI::Shape             then raise "Unresolved Shape #{shape_name}"
      end
    end

    def render_converter(target : ServiceAPI::Target, module_name : String)
      # The member's `@timestampFormat` overrides the target shape's, also for
      # list elements and map values.
      target_shape = @shapes[target.target]?
      if target.target == "smithy.api#Timestamp" || target_shape.is_a?(ServiceAPI::Shape::Timestamp)
        if fmt = target.traits.try(&.timestamp_format)
          return Render.timestamp_converter_for(fmt)
        end
      end
      render_converter(target.target, module_name)
    end

    def render_converter(shape_name : String, module_name : String)
      case shape_name
      when "smithy.api#Blob"                                 then return "AWS::JSON::Base64Converter"
      when "smithy.api#Timestamp"                            then return "AWS::JSON::EpochSecondsConverter"
      when "smithy.api#Float", "smithy.api#PrimitiveFloat"   then return "AWS::JSON::Float32Converter"
      when "smithy.api#Double", "smithy.api#PrimitiveDouble" then return "AWS::JSON::Float64Converter"
      end
      return if SMITHY_PRELUDE_TYPES.has_key?(shape_name)
      case shape = @shapes[shape_name]
      when ServiceAPI::Shape::List
        # Unions use their own `JSONArrayConverter`: `JSON::ArrayConverter`'s
        # `typeof` inference is incomplete for recursive unions.
        member_shape = @shapes[shape.member.target]?
        if member_shape.is_a?(ServiceAPI::Shape::ShapeUnion) && !shape.sparse?
          "AWS::#{module_name}::#{canonicalize_name(shape.member.target)}::JSONArrayConverter"
        else
          render_converter(shape.member, module_name).try do |item_converter|
            # `@sparse`: elements may be null.
            wrapped = shape.sparse? ? "AWS::JSON::NilableConverter(#{item_converter})" : item_converter
            "::JSON::ArrayConverter(#{wrapped})"
          end
        end
      when ServiceAPI::Shape::Map
        key_shape = @shapes[shape.key.target]?
        if key_shape.is_a?(ServiceAPI::Shape::Enum)
          # Enum-keyed maps: stdlib `Hash#from_json` can't parse union keys.
          # Values without a converter use `IdentityConverter(V)`.
          enum_class = "::AWS::#{module_name}::#{canonicalize_name(shape.key.target)}"
          value_type = render_type(shape.value, module_name: module_name)
          value_converter = render_converter(shape.value, module_name) || "AWS::JSON::IdentityConverter(#{value_type})"
          value_converter = "AWS::JSON::NilableConverter(#{value_converter})" if shape.sparse?
          "AWS::JSON::EnumKeyedHashConverter(#{enum_class}, #{value_converter})"
        else
          # Recursive-union values: as for lists.
          value_target_shape = @shapes[shape.value.target]?
          if value_target_shape.is_a?(ServiceAPI::Shape::ShapeUnion) && !shape.sparse?
            "AWS::#{module_name}::#{canonicalize_name(shape.value.target)}::JSONHashValueConverter"
          else
            render_converter(shape.value, module_name).try do |inner_converter|
              # `@sparse`: values may be null.
              wrapped = shape.sparse? ? "AWS::JSON::NilableConverter(#{inner_converter})" : inner_converter
              "::JSON::HashValueConverter(#{wrapped})"
            end
          end
        end
      when ServiceAPI::Shape::Blob      then "AWS::JSON::Base64Converter"
      when ServiceAPI::Shape::Enum      then "AWS::#{module_name}::Converters::#{canonicalize_name shape_name}"
      when ServiceAPI::Shape::Timestamp then Render.timestamp_converter_for(shape.traits.try(&.timestamp_format))
      when ServiceAPI::Shape::Float     then "AWS::JSON::Float32Converter"
      when ServiceAPI::Shape::Double    then "AWS::JSON::Float64Converter"
      when ServiceAPI::Shape::ShapeUnion
        # The union module acts as the `JSON::Field` converter
        # (`from_json(pull)` / `to_json(value, builder)`).
        "AWS::#{module_name}::#{canonicalize_name shape_name}"
      end
    end

    # Emits Crystal source that writes `value_expr` as XML element
    # `element_name` with `builder : ::XML::Builder`: structures and unions
    # via their `to_xml`, lists and maps as wrapper elements with recursion
    # per item / entry, scalars as text. `depth` suffixes loop variables
    # (`__item_1`) so nested loops don't shadow each other; `attrs_literal`
    # goes on the wrapping element (member `@xmlNamespace`). On `Renderer` so
    # union variants holding lists or maps share it.
    def emit_xml_value(io : IO, shape : ServiceAPI::Shape?, target_name : String, value_expr : String, element_name : String, timestamp_format : String?, attrs_literal : String? = nil, *, indent : String, depth : Int32 = 1) : Nil
      attrs_arg = attrs_literal ? ", #{attrs_literal}" : ""
      extras_arg = attrs_literal ? ", extra_attrs: #{attrs_literal}" : ""
      case shape
      when ServiceAPI::Shape::Structure
        io << indent << value_expr << ".to_xml(builder, " << element_name.inspect << extras_arg << ")\n"
      when ServiceAPI::Shape::ShapeUnion
        # Unions are modules with a class-method `to_xml`.
        union_module = "AWS::#{module_name}::#{canonicalize_name(target_name)}"
        io << indent << union_module << ".to_xml(" << value_expr << ", builder, " << element_name.inspect << extras_arg << ")\n"
      when ServiceAPI::Shape::List
        item_xml_name = shape.member.traits.try(&.xml_name) || "member"
        item_target_name = shape.member.target
        item_shape = @shapes[item_target_name]?
        item_timestamp = shape.member.traits.try(&.timestamp_format)
        item_attrs = Renderer.xmlns_attrs_literal(
          shape.member.traits.try(&.xml_namespace_uri),
          shape.member.traits.try(&.xml_namespace_prefix),
        )
        iter_var = "__item_#{depth}"
        io << indent << "builder.element(" << element_name.inspect << attrs_arg << ") do\n"
        io << indent << "  " << value_expr << ".each do |" << iter_var << "|\n"
        emit_xml_value(io, item_shape, item_target_name, iter_var, item_xml_name, item_timestamp, item_attrs, indent: indent + "    ", depth: depth + 1)
        io << indent << "  end\n"
        io << indent << "end\n"
      when ServiceAPI::Shape::Map
        key_name = shape.key.traits.try(&.xml_name) || "key"
        value_name = shape.value.traits.try(&.xml_name) || "value"
        key_target_name = shape.key.target
        value_target_name = shape.value.target
        key_shape = @shapes[key_target_name]?
        value_shape = @shapes[value_target_name]?
        key_timestamp = shape.key.traits.try(&.timestamp_format)
        value_timestamp = shape.value.traits.try(&.timestamp_format)
        key_attrs = Renderer.xmlns_attrs_literal(
          shape.key.traits.try(&.xml_namespace_uri),
          shape.key.traits.try(&.xml_namespace_prefix),
        )
        value_attrs = Renderer.xmlns_attrs_literal(
          shape.value.traits.try(&.xml_namespace_uri),
          shape.value.traits.try(&.xml_namespace_prefix),
        )
        k_var = "__k_#{depth}"
        v_var = "__v_#{depth}"
        io << indent << "builder.element(" << element_name.inspect << attrs_arg << ") do\n"
        io << indent << "  " << value_expr << ".each do |" << k_var << ", " << v_var << "|\n"
        io << indent << "    builder.element(\"entry\") do\n"
        emit_xml_value(io, key_shape, key_target_name, k_var, key_name, key_timestamp, key_attrs, indent: indent + "      ", depth: depth + 1)
        emit_xml_value(io, value_shape, value_target_name, v_var, value_name, value_timestamp, value_attrs, indent: indent + "      ", depth: depth + 1)
        io << indent << "    end\n"
        io << indent << "  end\n"
        io << indent << "end\n"
      else
        val_var = "__value_#{depth}"
        text_expr = Render.render_to_xml_text_expression(@shapes, target_name, timestamp_format: timestamp_format, value_var: val_var)
        io << indent << val_var << " = " << value_expr << "\n"
        io << indent << "builder.element(" << element_name.inspect << attrs_arg << ") { builder.text(" << text_expr << ") }\n"
      end
    end

    # Hash-literal source for an element's `@xmlNamespace` attribute, or nil.
    def self.xmlns_attrs_literal(uri : String?, prefix : String?) : String?
      return if uri.nil?
      key = prefix ? "xmlns:#{prefix}" : "xmlns"
      "{ #{key.inspect} => #{uri.inspect} } of ::String => ::String"
    end

    # `AWS::Core::XML.read_map` call for a map shape; key and value tags
    # follow their `@xmlName`.
    private def render_map_from_xml(shape : ServiceAPI::Shape::Map) : String
      key_name = shape.key.traits.try(&.xml_name) || "key"
      value_name = shape.value.traits.try(&.xml_name) || "value"
      key_expr = render_from_xml_expression(shape.key)
      value_expr = render_from_xml_expression(shape.value)
      # `@sparse`: cast values to `V?` to match the declared type; xsi:nil
      # itself is not detected.
      value_lambda = if shape.sparse?
                       value_type = render_type(shape.value)
                       "->(reader : ::XML::Reader) { #{value_expr}.as(#{value_type}?) }"
                     else
                       "->(reader : ::XML::Reader) { #{value_expr} }"
                     end
      "AWS::Core::XML.read_map(reader, " \
      "key_name: #{key_name.inspect}, value_name: #{value_name.inspect}, " \
      "read_key: ->(reader : ::XML::Reader) { #{key_expr} }, " \
      "read_value: #{value_lambda})"
    end
  end
end
