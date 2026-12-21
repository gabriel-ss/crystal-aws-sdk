class AWS::Codegen::Render::ShapeUnion
  # Emits a Smithy `union` as:
  #
  #   module AWS::<Module>::<UnionName>
  #     module Readers; ...; end
  #     class Unknown; include Core::TaggedUnion::UnknownMember; end
  #     module Variants
  #       class Variant1; getter value : InnerType; include Readers; ...; end
  #       ...
  #     end
  #     alias Type = Variants::Variant1 | ... | Unknown
  #     def self.from_json(pull) : Type ; ... end
  #     def self.to_json(value : Type, json) ; ... end
  #     def self.from_xml(reader) : Type ; ... end          # restXml + awsQuery + ec2Query
  #     def self.to_xml(value : Type, builder, name) ; ... end   # restXml only
  #   end
  #
  # The variant classes live in `Variants` so member names can't shadow
  # `alias Type` (ACM has a `type` member). `Readers` and `Unknown` sit
  # outside `Variants` so members named `readers` / `unknown` don't collide
  # with them.
  #
  # A variant instance is itself a `Type` value; match with `case/in`. The
  # module is also the `JSON::Field` converter for members of this union.
  def to_s(io : IO) : Nil
    io << Doc.format_with_deprecation(@deprecated, @documentation, indent: "")
    io << "module AWS::" << @module_name << "::" << @shape_name << "\n"

    # Emitted before `Variants`, whose classes `include Readers`.
    emit_variant_readers_module(io)
    emit_unknown_class(io)

    io << "  module Variants\n"
    @members.each do |member, type, _, converter, _, doc, deprecated|
      # Absolute: S3 `AnalyticsFilter`'s `Tag` variant wraps the `Tag` shape,
      # which a bare `Tag` inside the class would not resolve to.
      qualified_type = absolute_type(type)
      io << Doc.format_with_deprecation(deprecated, doc, indent: "    ")
      io << "    class " << member << "\n"
      if @protocol.aws_query? || @protocol.ec2_query?
        io << "      include ::AWS::Core::QueryEncodable\n"
      end
      io << "      getter value : " << qualified_type << "\n\n"
      io << "      def initialize(@value : " << qualified_type << ")\n      end\n\n"
      # No `forward_missing_to @value`, so methods match the type. The
      # payload is read with `value`, `as_<x>?` (nil for other variants) or
      # `as_<x>` (raises `TypeCastError`); this variant overrides its own.
      if type != "::Nil"
        accessor = reader_accessor_for(member)
        io << "      include Readers\n"
        io << "      override_variant_reader(" << accessor << ", " << qualified_type << ")\n\n"
      end

      # JSON coding, where `json_methods?` holds.
      if json_methods?
        # Called by the module-level `from_json` after reading the tag.
        io << "      def self.new(pull : ::JSON::PullParser)\n"
        target_kind = @shapes[@targets[member]]?
        if type == "::Nil"
          # A Unit variant's value is `{}`.
          io << "        pull.read_begin_object\n        pull.read_end_object\n        new(nil)\n"
        elsif target_kind.is_a?(AWS::Codegen::ServiceAPI::Shape::List)
          # Explicitly typed loop: `JSON::ArrayConverter`'s `typeof` drops
          # variants of a recursive union (DynamoDB `AttributeValue::L`).
          emit_list_from_pull(io, target_kind, qualified_type)
        elsif target_kind.is_a?(AWS::Codegen::ServiceAPI::Shape::Map)
          emit_map_from_pull(io, target_kind, qualified_type)
        else
          io << "        new("
          if converter.nil?
            io << qualified_type << ".new(pull)"
          else
            io << converter << ".from_json(pull)"
          end
          io << ")\n"
        end
        io << "      end\n\n"

        # The inner value only; the module-level `to_json` adds the tag.
        io << "      def to_json(json : ::JSON::Builder)\n        "
        if type == "::Nil"
          io << "json.object { }"
        elsif converter.nil?
          io << "value.to_json(json)"
        else
          io << converter << ".to_json(value, json)"
        end
        io << "\n      end\n"
      end

      # RPC v2 CBOR: a variant is a one-entry map from its tag to its
      # value; a Unit variant's value is an empty map.
      if @protocol.rpc_v2_cbor?
        tag = @members.find! { |found_member, _, _, _, _, _| found_member == member }[2]
        io << "\n      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil\n"
        io << "        encoder.write_map_start(1)\n"
        io << "        encoder.write(" << tag.inspect << ")\n"
        if type == "::Nil"
          io << "        encoder.write_map_start(0)\n"
        else
          io << "        ::AWS::Core::CBOR.write_value(encoder, value)\n"
        end
        io << "      end\n"
      end

      # `{tag: <payload>}`, for the protocol-test runner; emitted only for
      # protocol-test services.
      if @renderer.protocol_test_service?
        smithy_name = @members.find! { |found_member, _, _, _, _, _| found_member == member }[4]
        io << "\n      def to_protocol_test_form : ::JSON::Any\n"
        io << "        h = {} of ::String => ::JSON::Any\n"
        if type == "::Nil"
          io << "        h[" << smithy_name.inspect << "] = ::JSON::Any.new({} of ::String => ::JSON::Any)\n"
        else
          io << "        h[" << smithy_name.inspect << "] = ::AWS::Core::ProtocolTestForm.convert(value)\n"
        end
        io << "        ::JSON::Any.new(h)\n"
        io << "      end\n"
      end
      # awsQuery encodes a union as a struct with one member set:
      # `<key_path>.<Tag>...`; a Unit variant as an empty value.
      if @protocol.aws_query? || @protocol.ec2_query?
        tag = @xml_tags[member]
        # The variant's `@timestampFormat`, if any.
        ts_fmt = @timestamp_formats[member]?
        format_kw = ts_fmt ? ", format: #{ts_fmt.inspect}" : ""
        io << "\n      def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil\n"
        if type == "::Nil"
          io << "        params.add(([*key_path, " << tag.inspect << "]).join(\".\"), \"\")\n"
        else
          io << "        ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, " << tag.inspect << "]" << format_kw << ")\n"
        end
        io << "      end\n"
      end
      io << "    end\n\n"
    end

    io << "  end\n\n"

    io << "  alias Type = "
    @members.each_with_index do |(member, _, _, _, _, _), i|
      io << " | " unless i == 0
      io << "Variants::" << member
    end
    io << " | Unknown\n\n"

    emit_variant_factories(io)
    if json_methods?
      emit_json_methods(io)
      emit_json_collection_converters(io)
    end

    # Query requests use `encode_query_into`, so only `from_xml` is needed.
    emit_xml_methods(io) if @protocol.rest_xml?
    emit_xml_reader(io) if @protocol.aws_query? || @protocol.ec2_query?
    emit_cbor_reader(io) if @protocol.rpc_v2_cbor?

    io << "end\n\n"
  end

  # Factory methods (`Core::define_variant_factories`) return `Type`, so a
  # literal like `{"a" => Union.s("x")}` infers `Hash(String, Type)`, which
  # Crystal won't widen to from a narrower variant type. A name that is a
  # Crystal keyword (IoTFleetWise's `struct`) or an `Object` method gets a
  # `_v` suffix.
  RESERVED_FACTORY_NAMES = AWS::Codegen::Render::Naming::CRYSTAL_KEYWORDS + AWS::Codegen::Render::Naming::OBJECT_METHODS

  private def emit_variant_factories(io : IO) : Nil
    return if @members.empty?
    io << "  define_variant_factories(\n"
    @members.each do |member, type, _, _, smithy_name, _, _|
      factory_name = factory_name_for(smithy_name)
      payload_type = absolute_type(type)
      io << "    {" << factory_name << ", " << member << ", " << payload_type << "},\n"
    end
    io << "  )\n\n"
  end

  # Shared by the factory (`<name>`) and readers (`as_<name>`), so a `_v`
  # suffix applies to both.
  private def factory_name_for(smithy_name : String) : String
    base = smithy_name.underscore
    RESERVED_FACTORY_NAMES.includes?(base) ? "#{base}_v" : base
  end

  private def reader_accessor_for(member : String) : String
    smithy_name = @members.find! { |found_member, _, _, _, _, _| found_member == member }[4]
    "as_#{factory_name_for(smithy_name)}"
  end

  # Emits `Readers`: `as_<x>?` (nil) and `as_<x>` (raises `TypeCastError`)
  # for every non-Unit variant, as on `JSON::Any`. Each variant overrides
  # its own.
  private def emit_variant_readers_module(io : IO) : Nil
    non_unit = @members.reject { |_, type, _, _, _, _| type == "::Nil" }
    if non_unit.empty?
      io << "  module Readers\n  end\n\n"
      return
    end

    io << "  module Readers\n"
    io << "    define_variant_readers(\n"
    non_unit.each do |member, type, _, _, _, _|
      accessor = reader_accessor_for(member)
      payload_type = absolute_type(type)
      io << "      {" << accessor << ", Variants::" << member << ", " << payload_type << "},\n"
    end
    io << "    )\n"
    io << "  end\n\n"
  end

  # Emits `Unknown`, the value for a tag newer than the model. It can't be
  # serialized.
  private def emit_unknown_class(io : IO) : Nil
    io << "  class Unknown\n"
    io << "    include Core::TaggedUnion::UnknownMember\n"
    io << "    include Readers\n"
    if @protocol.aws_query? || @protocol.ec2_query?
      io << "    include ::AWS::Core::QueryEncodable\n"
      io << "\n    def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil\n"
      io << "      raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new\n"
      io << "    end\n"
    end
    if @protocol.rpc_v2_cbor?
      io << "\n    def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil\n"
      io << "      ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))\n"
      io << "      raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new\n"
      io << "    end\n"
    end
    if @renderer.protocol_test_service?
      io << "\n    def to_protocol_test_form : ::JSON::Any\n"
      io << "      raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new\n"
      io << "    end\n"
    end
    io << "  end\n\n"
  end

  # Whether the union carries JSON coding: where JSON is the wire
  # format, and on protocol-test services, whose runner seeds inputs
  # with `from_json` (the rule structures follow, see
  # `Structure#json_serializable?`).
  private def json_methods? : Bool
    @protocol.aws_json1_0? || @protocol.aws_json1_1? || @protocol.rest_json1? ||
      @renderer.protocol_test_service?
  end

  # Module-level RPC v2 CBOR reader: the same rules as `from_json`
  # (null members and an unrecognized `__type` ignored, exactly one
  # member set), with an unknown tag read as `Unknown`.
  private def emit_cbor_reader(io : IO) : Nil
    io << "  def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type\n"
    io << "    value : Type? = nil\n"
    io << "    decoder.read_map do |union_tag|\n"
    io << "      next if decoder.null?\n"
    io << "      if union_tag == \"__type\"\n"
    io << "        decoder.skip\n"
    io << "        next\n"
    io << "      end\n"
    io << "      parsed = case union_tag\n"
    @members.each do |member, type, tag, _, _, _, _|
      io << "               when " << tag.inspect << " then "
      if type == "::Nil"
        io << "(decoder.skip; Variants::" << member << ".new(nil))\n"
      else
        io << "Variants::" << member << ".new(::AWS::Core::CBOR.read_value(decoder, " << absolute_type(type) << "))\n"
      end
    end
    io << "               else (decoder.skip; Unknown.new)\n"
    io << "               end\n"
    io << "      unless value.nil?\n"
    io << "        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(" << @shape_name.inspect << ", \"multiple non-null members on the wire (second key: \#{union_tag.inspect})\")\n"
    io << "      end\n"
    io << "      value = parsed\n"
    io << "    end\n"
    io << "    value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(" << @shape_name.inspect << ", \"no non-null member on the wire (Smithy requires exactly one)\")\n"
    io << "  end\n\n"
  end

  # Module-level `from_json` / `to_json`, also used as the `JSON::Field`
  # converter.
  private def emit_json_methods(io : IO) : Nil
    io << <<-CR
      def self.from_json(pull : ::JSON::PullParser) : Type
        # Exactly one member must be set (Smithy unions). Null members and
        # awsJson's `__type` key don't count.
        value : Type? = nil
        pull.read_object do |union_tag|
          if pull.kind.null?
            pull.read_null
            next
          end
          if union_tag == "__type"
            pull.skip
            next
          end
          parsed = case union_tag
      CR

    @members.each do |member, _, tag, _, _, _, _|
      io << "                   when " << tag.inspect << " then Variants::" << member << ".new(pull)\n"
    end

    io << <<-CR
                   else Unknown.new(pull)
                   end
          unless value.nil?
            raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
              #{@shape_name.inspect},
              "multiple non-null members on the wire (second key: \#{union_tag.inspect})",
            )
          end
          value = parsed
        end
        if value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            #{@shape_name.inspect},
            "no non-null member on the wire (Smithy requires exactly one)",
          )
        end
        value.not_nil!
      end

      def self.from_json(string_or_io : String | IO) : Type
        from_json(::JSON::PullParser.new(string_or_io))
      end

      def self.to_json(value : Type, json : ::JSON::Builder)
        json.object do
          tag = case value
      CR

    @members.each do |member, _, tag, _, _, _, _|
      io << "                in Variants::" << member << " then " << tag.inspect << "\n"
    end

    io << <<-CR
                in Unknown
                  # The hook runs before the raise.
                  ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("#{@module_name}::#{@shape_name}::Unknown"))
                  raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
                end
          json.field(tag, value)
        end
      end

      def self.to_json(value : Type) : String
        ::JSON.build { |json| to_json(value, json) }
      end
      CR
    io << "\n"
  end

  # Converters for `Array(Type)` / `Hash(String, Type)` members. The stdlib
  # converters infer the element type with `typeof`, which can drop
  # variants of a recursive union.
  private def emit_json_collection_converters(io : IO) : Nil
    io << <<-CR
      module JSONArrayConverter
        def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
          arr = [] of Type
          pull.read_array { arr << ::AWS::#{@module_name}::#{@shape_name}.from_json(pull) }
          arr
        end

        def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
          json.array do
            value.each { |__v| ::AWS::#{@module_name}::#{@shape_name}.to_json(__v, json) }
          end
        end
      end

      module JSONHashValueConverter
        def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
          h = {} of ::String => Type
          pull.read_object do |__k|
            h[__k] = ::AWS::#{@module_name}::#{@shape_name}.from_json(pull)
          end
          h
        end

        def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
          json.object do
            value.each { |__k, __v| json.field(__k) { ::AWS::#{@module_name}::#{@shape_name}.to_json(__v, json) } }
          end
        end
      end

      CR
  end

  # restXml `to_xml` / `from_xml`: one child element named after the active
  # variant (Smithy restXml union serialization).
  private def emit_xml_methods(io : IO) : Nil
    io << <<-CR
      def self.to_xml(value : Type, builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil) : Nil
        if extra_attrs && !extra_attrs.empty?
          builder.element(element_name, extra_attrs) { emit_variant_xml(value, builder) }
        else
          builder.element(element_name) { emit_variant_xml(value, builder) }
        end
      end

      private def self.emit_variant_xml(value : Type, builder : ::XML::Builder) : Nil
        case value
      CR

    @members.each do |member, type, _, _, _, _, _|
      target_name = @targets[member]
      tag = @xml_tags[member]
      emit_variant_to_xml(io, member, type, target_name, tag)
    end

    io << <<-CR
        in Unknown
          # The hook runs before the raise.
          ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("#{@module_name}::#{@shape_name}::Unknown"))
          raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
        end
      end

      CR

    emit_xml_reader(io)
  end

  # `from_xml` for restXml and the query protocols. Exactly one child
  # element is accepted (Smithy unions); an unrecognized one reads as
  # `Unknown`, zero or several raise.
  private def emit_xml_reader(io : IO) : Nil
    io << <<-CR
      def self.from_xml(reader : ::XML::Reader) : Type
        value : Type? = nil
        AWS::Core::XML.each_child_element(reader) do |__name|
          unless value.nil?
            raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
              #{@shape_name.inspect},
              "multiple member elements on the wire (second element: \#{__name.inspect})",
            )
          end
          case __name
      CR

    @members.each do |member, type, _, _, _, _, _|
      target_name = @targets[member]
      tag = @xml_tags[member]
      emit_variant_from_xml(io, member, type, target_name, tag)
    end

    io << <<-CR
          else
            AWS::Core::XML.skip_element(reader)
            value = Unknown.new
          end
        end
        if value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            #{@shape_name.inspect},
            "no member elements on the wire (Smithy requires exactly one)",
          )
        end
        value.not_nil!
      end
      CR
    io << "\n"
  end

  # Emits one `in <Variant>` branch of the `emit_variant_xml` case.
  private def emit_variant_to_xml(io : IO, member : String, type : String, target_name : String, tag : String) : Nil
    target_shape = @shapes[target_name]?
    qualified_member = "::AWS::#{@module_name}::#{@shape_name}::Variants::#{member}"
    case target_shape
    when AWS::Codegen::ServiceAPI::Shape::Structure
      io << "        in " << qualified_member << " then value.value.to_xml(builder, " << tag.inspect << ")\n"
    when AWS::Codegen::ServiceAPI::Shape::ShapeUnion
      # Nested union: `<Union>::Type` → the module's `to_xml`.
      inner_module = absolute_type(type).rchop("::Type")
      io << "        in " << qualified_member << " then " << inner_module << ".to_xml(value.value, builder, " << tag.inspect << ")\n"
    when AWS::Codegen::ServiceAPI::Shape::List,
         AWS::Codegen::ServiceAPI::Shape::Map
      # Same list/map serialization as `Structure#to_xml`.
      io << "        in " << qualified_member << "\n"
      @renderer.emit_xml_value(io, target_shape, target_name, "value.value", tag, nil, nil, indent: "          ", depth: 1)
    else
      text_expr = case type
                  when "::Bool"  then "(value.value ? \"true\" : \"false\")"
                  when "::Bytes" then "::Base64.strict_encode(value.value)"
                  when "::Time"  then timestamp_format_expr(member)
                  else                "value.value.to_s"
                  end
      io << "        in " << qualified_member << " then builder.element(" << tag.inspect << ") { builder.text(" << text_expr << ") }\n"
    end
  end

  # Timestamp writer for the variant's `@timestampFormat` (member, then
  # target shape); `date-time` by default, as for XML.
  private def timestamp_format_expr(member : String) : String
    case @timestamp_formats[member]?
    when "epoch-seconds" then "AWS::Core::Timestamps.format_epoch_seconds(value.value)"
    when "http-date"     then "AWS::Core::Timestamps.format_http_date(value.value.to_utc)"
    else                      "AWS::Core::Timestamps.format_date_time(value.value.to_utc)"
    end
  end

  private def timestamp_read_expr(member : String) : String
    case @timestamp_formats[member]?
    when "epoch-seconds" then "AWS::Core::XML.read_epoch_seconds(reader)"
    when "http-date"     then "AWS::Core::XML.read_http_date(reader)"
    else                      "AWS::Core::XML.read_time(reader)"
    end
  end

  # Emits one `when "<tag>"` branch of `from_xml`.
  private def emit_variant_from_xml(io : IO, member : String, type : String, target_name : String, tag : String) : Nil
    target_shape = @shapes[target_name]?
    parse_expr = case target_shape
                 when AWS::Codegen::ServiceAPI::Shape::Structure
                   "#{absolute_type(type)}.from_xml(reader)"
                 when AWS::Codegen::ServiceAPI::Shape::ShapeUnion
                   "#{absolute_type(type).rchop("::Type")}.from_xml(reader)"
                 when AWS::Codegen::ServiceAPI::Shape::List,
                      AWS::Codegen::ServiceAPI::Shape::Map,
                      AWS::Codegen::ServiceAPI::Shape::Enum,
                      AWS::Codegen::ServiceAPI::Shape::IntEnum
                   # Same parsing as structure members.
                   @renderer.render_from_xml_expression(target_name)
                 else
                   case type
                   when "::Bool"    then "AWS::Core::XML.read_bool(reader)"
                   when "::Bytes"   then "AWS::Core::XML.read_bytes(reader)"
                   when "::Time"    then timestamp_read_expr(member)
                   when "::Int8"    then "AWS::Core::XML.read_i8(reader)"
                   when "::Int16"   then "AWS::Core::XML.read_i16(reader)"
                   when "::Int32"   then "AWS::Core::XML.read_i32(reader)"
                   when "::Int64"   then "AWS::Core::XML.read_i64(reader)"
                   when "::Float32" then "AWS::Core::XML.read_f32(reader)"
                   when "::Float64" then "AWS::Core::XML.read_f64(reader)"
                   else                  "AWS::Core::XML.read_text(reader)"
                   end
                 end
    io << "          when " << tag.inspect << " then value = Variants::" << member << ".new(" << parse_expr << ")\n"
  end

  # `pull.read_array` into an explicitly typed Array, for List variants
  # (see the caller). `qualified_type` is the variant's `::Array(...)` type.
  private def emit_list_from_pull(io : IO, list_shape : AWS::Codegen::ServiceAPI::Shape::List, qualified_type : String) : Nil
    element_type_full = qualified_type.sub(/^::Array\((.+)\)$/) { $1 }
    # A `?` element type means a sparse list.
    sparse = element_type_full.ends_with?("?")
    bare_element_type = sparse ? element_type_full.rchop("?") : element_type_full
    element_target = list_shape.member.target
    element_expr = element_read_expression(element_target, bare_element_type)
    io << "        arr = [] of " << element_type_full << "\n"
    if sparse
      io << "        pull.read_array do\n"
      io << "          if pull.kind.null?\n"
      io << "            pull.read_null\n"
      io << "            arr << nil\n"
      io << "          else\n"
      io << "            arr << " << element_expr << "\n"
      io << "          end\n"
      io << "        end\n"
    else
      io << "        pull.read_array { arr << " << element_expr << " }\n"
    end
    io << "        new(arr)\n"
  end

  # The Map counterpart of `emit_list_from_pull`.
  private def emit_map_from_pull(io : IO, map_shape : AWS::Codegen::ServiceAPI::Shape::Map, qualified_type : String) : Nil
    key_type, value_type_full = split_hash_type(qualified_type)
    sparse = value_type_full.ends_with?("?")
    bare_value_type = sparse ? value_type_full.rchop("?") : value_type_full
    value_target = map_shape.value.target
    value_expr = element_read_expression(value_target, bare_value_type)
    io << "        h = {} of " << key_type << " => " << value_type_full << "\n"
    io << "        pull.read_object do |__key|\n"
    if sparse
      io << "          if pull.kind.null?\n"
      io << "            pull.read_null\n"
      io << "            h[__key] = nil\n"
      io << "          else\n"
      io << "            h[__key] = " << value_expr << "\n"
      io << "          end\n"
    else
      io << "          h[__key] = " << value_expr << "\n"
    end
    io << "        end\n"
    io << "        new(h)\n"
  end

  # Splits `::Hash(K, V)` into `{K, V}` at the comma at parenthesis depth
  # zero, so nested value types (`::Hash(::String, ::Hash(...))`) split right.
  private def split_hash_type(qualified_type : String) : {String, String}
    raise "Unexpected Hash type in union variant: #{qualified_type}" unless qualified_type.starts_with?("::Hash(") && qualified_type.ends_with?(")")
    inner = qualified_type[7..-2]
    depth = 0
    split_at = nil.as(Int32?)
    inner.each_char_with_index do |ch, i|
      case ch
      when '(' then depth += 1
      when ')' then depth -= 1
      when ','
        if depth == 0
          split_at = i
          break
        end
      end
    end
    raise "Unexpected Hash type in union variant: #{qualified_type}" if split_at.nil?
    {inner[0...split_at], inner[(split_at + 1)..].lstrip}
  end

  # Expression reading one element of `target_name` from `pull`: the union
  # module's `from_json`, the type's converter, or `.new(pull)`.
  private def element_read_expression(target_name : String, element_type : String) : String
    target_shape = @shapes[target_name]?
    if target_shape.is_a?(AWS::Codegen::ServiceAPI::Shape::ShapeUnion)
      "#{element_type.rchop("::Type")}.from_json(pull)"
    elsif conv = @renderer.render_converter(target_name, @module_name)
      "#{conv}.from_json(pull)"
    else
      "#{element_type}.new(pull)"
    end
  end

  # Prefixes bare service shape names (including the enum in
  # `(EnumName | ::String)`) with `::AWS::<module>::`.
  private def absolute_type(type : String) : String
    if match = type.match(/\A\(([\w:]+)\s*\|\s*(.+)\)\z/)
      inner, rest = match[1], match[2]
      inner = absolute_type(inner)
      return "(#{inner} | #{rest})"
    end
    return type if type.starts_with?("::")
    return type if type.includes?("::")
    "::AWS::#{@module_name}::#{type}"
  end
end
