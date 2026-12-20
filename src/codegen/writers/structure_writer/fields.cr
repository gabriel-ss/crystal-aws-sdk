# Per-member field declarations, JSON::Field annotations and default literals.
class AWS::Codegen::Render::Structure
  # `checksum_validated_algorithm` on outputs of ops with
  # `@httpChecksum { responseAlgorithms }`, filled by `from_response` from the
  # SDK-internal `x-aws-sdk-checksum-validated` header.
  private def emit_response_checksum_algorithm_field(io : IO) : Nil
    return unless response_checksum_validating_output?
    io << "\n"
    io << "    # Response-body checksum algorithm the SDK validated, or `nil` when\n"
    io << "    # none was validated. Set by the SDK; never sent on the wire.\n"
    if json_serializable?
      io << "    @[::JSON::Field(ignore: true)]\n"
    end
    io << "    property checksum_validated_algorithm : ::String? = nil\n"
  end

  private def member_key(member) : String
    query_protocol? ? member.query_name : member.json_name
  end

  # Keep the docs with their declaration in both macro and expanded forms.
  private def write_member_doc(io : IO, member : AWS::Codegen::Render::ShapeMember) : Nil
    io << "\n"
    io << "    # **Required.**\n" if member.modeled_required?
    io << Doc.format_with_deprecation(member.deprecated, member.documentation, indent: "    ")
    if member.http_prefix_headers
      io << http_prefix_headers_note(member, indent: "    ")
    elsif member.http_header == "x-amz-copy-source"
      io << copy_source_passthrough_note(indent: "    ")
    end
  end

  private def write_dsl_members(io : IO, members) : Nil
    # Ordinary Query structures only use JSON converters in protocol tests.
    emit_converters = !query_protocol? || error? || protocol_test_service?
    members.each do |member|
      key = member_key(member)
      write_member_doc(io, member)
      io << "    member " << member.property_name << " : " << member.rendered_type << ", " << key.inspect
      default = constructor_param_default(member)
      io << ", default: " << default unless default == "nil"
      member.converter.try { |converter| io << ", converter: " << converter } if emit_converters
      write_json_exclusion(io, member)
      io << ", accessor: " << member.property_name << "_v" if pseudo_method_collision?(member.property_name)
      io << ", test_key: " << member.name.inspect if protocol_test_service? && member.name != key
      write_dsl_bindings(io, member)
      io << "\n"
    end
    io << "\n    define_shape_methods\n"
  end

  private def write_dsl_bindings(io : IO, member) : Nil
    if error?
      io << http_binding_kwargs(member) unless member.json_serializable?
      io << ",\n      " << xml_read_kwargs(member) if query_protocol?
      return
    end

    required = member.modeled_required?
    io << ", required: true" if required
    io << ", skip_validate: true" if required && @module_name == "Glacier" && member.name == "accountId" && !query_protocol?
    io << ", host_label: true" if member.host_label?
    io << ", nonblank: true" if required && member.context_param_name && member.rendered_type == "::String"
    if query_protocol?
      io << ",\n      " << query_encode_kwargs(member) if input_reachable?
      io << ",\n      " << xml_read_kwargs(member) if output_reachable?
    else
      io << http_binding_kwargs(member)
    end
  end

  private def write_properties(io : IO, members) : Nil
    members.each do |member|
      write_member_doc(io, member)
      write_json_field(io, member) if error? || json_serializable?
      emit_field_declaration(io, member)
    end
  end

  # REST bindings outside the body must not be serialized. On errors the
  # response parser also reads them directly from the HTTP response.
  private def write_json_exclusion(io : IO, member) : Nil
    return if member.json_serializable?
    io << (error? ? ", ignore: true" : ", ignore_serialize: true")
  end

  private def write_json_field(io : IO, member) : Nil
    key = member_key(member)
    io << "    @[::JSON::Field(key: " << key.inspect
    # Event-stream iterator members are filled from frames, never JSON.
    if !error? && !query_protocol? && member.event_stream_iterator?
      io << ", ignore: true"
    else
      write_json_exclusion(io, member)
      member.converter.try { |converter| io << ", converter: " << converter }
    end
    io << ")]\n"
    emit_protocol_test_form_test_key(io, member) if member.name != key
  end

  private def http_prefix_headers_note(member : AWS::Codegen::Render::ShapeMember, *, indent : String) : String
    "#{indent}#\n" \
    "#{indent}# **Key normalization is asymmetric by design:**\n" \
    "#{indent}#   - **Send side:** keys are written to the wire VERBATIM. The user-\n" \
    "#{indent}#     supplied case is preserved on the wire and in any server-side\n" \
    "#{indent}#     store that retains it (S3 metadata, for example).\n" \
    "#{indent}#   - **Receive side:** keys are stripped of the\n" \
    "#{indent}#     `#{member.http_prefix_headers}` prefix and lowercased per RFC 9110 §5.1\n" \
    "#{indent}#     (header names are case-insensitive on the wire, and Crystal's\n" \
    "#{indent}#     stdlib `HTTP::Headers` lowercases on parse).\n" \
    "#{indent}#\n" \
    "#{indent}# Lowercasing on send would lose the user's case in a way visible\n" \
    "#{indent}# via other tools, so the asymmetry is intentional.\n"
  end

  # The S3 model requires callers to URL-encode `x-amz-copy-source`; the value
  # is sent unchanged, as the Go, JS, Rust and Ruby SDKs do (boto3 encodes it).
  private def copy_source_passthrough_note(*, indent : String) : String
    "#{indent}#\n" \
    "#{indent}# **The SDK does not URL-encode this value.** Per the S3 contract it\n" \
    "#{indent}# must arrive encoded: pass `\"bucket/key%20with%20space\"`, not\n" \
    "#{indent}# `\"bucket/key with space\"`. A `?versionId=…` suffix is read as-is; only\n" \
    "#{indent}# the bucket/key part needs encoding, e.g. `URI.encode_path(\"bucket/\#{key}\")`.\n"
  end

  # Names whose `<name>?` accessor would clash with a Crystal pseudo-method
  # (`is_a?`, `responds_to?`, ...), e.g. DataZone's `isA`. Wire keys are
  # unaffected.
  PSEUDO_METHOD_NAMES = AWS::Codegen::Render::Naming::PSEUDO_ACCESSOR_COLLISIONS

  # True when `<name>?` would clash with a Crystal pseudo-method; the accessor
  # then gets a `_v` suffix while the ivar keeps its name.
  private def pseudo_method_collision?(property_name : String) : Bool
    PSEUDO_METHOD_NAMES.includes?(property_name)
  end

  # Emits the field declaration for one struct member, whatever its
  # `@required` / `@default` traits:
  #
  #   * Storage: `@field : T? = (literal | nil)`, always nilable: `@required`
  #     is not a deserialization guarantee, and nil keeps "absent" distinct
  #     from "empty".
  #   * Accessors: `field` returns `T?`, `field!` returns `T` or raises
  #     `AWS::MissingRequiredFieldError`, the setter takes `T?`.
  #
  # The ivar is declared separately from the accessors so its
  # `@[JSON::Field(converter: ...)]` annotation stays visible to
  # `JSON::Serializable` (`getter!` would re-declare the ivar and hide it).
  #
  # The initializer is the Smithy `@default` literal when there is one
  # (`JSON::Serializable` reads defaults from the ivar initializer, not from
  # `@[JSON::Field]`), otherwise `nil`.
  private def emit_field_declaration(io : IO, member : AWS::Codegen::Render::ShapeMember) : Nil
    name = member.property_name
    type = member.rendered_type
    accessor = pseudo_method_collision?(name) ? "#{name}_v" : name

    io << "    @" << name << " : " << type << "? = " << constructor_param_default(member) << "\n"
    if accessor == name
      io << "    define_field_accessors(" << name << ", " << type << ")\n"
    else
      # Same shape as the `define_field_accessors` macro, under the `_v` name.
      # Nil check rather than `|| raise`, which would treat `false` as missing;
      # the error names the field by `property_name`, like `validate!`.
      io << "    def " << accessor << " : " << type << "?\n"
      io << "      @" << name << "\n"
      io << "    end\n"
      io << "    def " << accessor << "! : " << type << "\n"
      io << "      v = @" << name << "\n"
      io << "      raise ::AWS::MissingRequiredFieldError.new(self.class.name.split(\"::\").last, " << name.inspect << ") if v.nil?\n"
      io << "      v\n"
      io << "    end\n"
      io << "    def " << accessor << "=(value : " << type << "?)\n"
      io << "      @" << name << " = value\n"
      io << "    end\n"
    end
  end

  # Emits an `inspect` override that redacts `@sensitive` members (directly or
  # transitively sensitive), or every member when the struct itself is
  # `@sensitive`. Shapes without sensitive members keep the default `inspect`.
  # awsQuery / ec2Query error payloads pass `members` without the message.
  private def emit_sensitive_inspect(io : IO, members : Array(AWS::Codegen::Render::ShapeMember) = @shape_members) : Nil
    struct_sensitive = @target.sensitive?
    return unless struct_sensitive || members.any?(&.sensitive?)
    io << "\n    def inspect(io : ::IO) : ::Nil\n"
    io << "      io << \"#<\" << self.class.name\n"
    members.each_with_index do |member, i|
      io << "      io << \"" << (i == 0 ? " " : ", ") << member.accessor_name << "=\"\n"
      if struct_sensitive || member.sensitive?
        # Redacted whether set or nil, so presence isn't revealed.
        io << "      io << \"[REDACTED]\"\n"
      else
        io << "      @" << member.property_name << ".inspect(io)\n"
      end
    end
    io << "      io << \">\"\n"
    io << "    end\n"
  end
end
