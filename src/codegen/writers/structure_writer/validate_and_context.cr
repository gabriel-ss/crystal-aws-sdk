# Input-side `validate!` and `context_params`, plus the output-side
# `correct_required_defaults!`.
class AWS::Codegen::Render::Structure
  # Emits `def validate!`, which raises `MissingRequiredFieldError` for a nil
  # `@required` member (storage is nilable for every member), an empty
  # `@hostLabel`, or a blank required `@contextParam` string, then validates
  # nested structures. Called before dispatch unless
  # `Config#validate_input?` is off, as Boto3 and the Java, Go and Ruby
  # SDKs do.
  #
  # Glacier's `accountId` is exempt: it defaults to `"-"` (the caller's
  # account) per the Glacier customizations, as in Go's SDK.
  private def write_validate!(io : IO)
    required_members = @shape_members.select(&.modeled_required?)
    if @module_name == "Glacier"
      required_members = required_members.reject { |m| m.name == "accountId" }
    end
    host_label_members = @shape_members.select(&.host_label?)
    nested_recursion_lines = @shape_members.compact_map { |m| nested_validation_expression(m) }
    io << "\n    def validate! : Nil\n"
    required_members.each do |member|
      io << "      raise ::AWS::MissingRequiredFieldError.new(" << @shape_name.inspect << ", " << member.property_name.inspect << ") if @" << member.property_name << ".nil?\n"
    end
    # Smithy endpoint traits: clients MUST fail on an empty hostPrefix label.
    host_label_members.each do |member|
      io << "      raise ::AWS::MissingRequiredFieldError.new(" << @shape_name.inspect << ", " << member.property_name.inspect << ") if @" << member.property_name << " == \"\"\n"
    end
    # Smithy rules-engine parameters: a required parameter that is empty or
    # only whitespace MUST NOT be sent.
    contextparam_required_string_members = @shape_members.select do |m|
      next false unless m.modeled_required?
      next false if m.context_param_name.nil?
      m.rendered_type == "::String"
    end
    contextparam_required_string_members.each do |member|
      io << "      raise ::AWS::MissingRequiredFieldError.new(" << @shape_name.inspect << ", " << member.property_name.inspect << ") if @" << member.property_name << ".try(&.blank?)\n"
    end
    # Nested structures (through lists, maps and unions) validate too, as
    # in Go's SDK; nil members are skipped.
    nested_recursion_lines.each do |line|
      io << "      " << line << "\n"
    end
    io << "    end\n"
  end

  # Smithy client error correction
  # (https://smithy.io/2.0/spec/aggregate-types.html#client-error-correction):
  # a `@required` output member the server omitted gets a zero value
  # (see `required_member_zero_default`), as Rust's SDK does. Emitted on
  # every output-reachable struct, possibly empty, since operations call
  # it unconditionally.
  def write_correct_required_defaults!(io : IO)
    return unless output_reachable?
    required_members = @shape_members.select(&.modeled_required?)
    defaultable = required_members.compact_map do |member|
      default_expr = required_member_zero_default(member)
      next if default_expr.nil?
      {member.property_name, default_expr}
    end

    io << "\n    def correct_required_defaults! : Nil\n"
    defaultable.each do |property_name, default_expr|
      io << "      @" << property_name << " = " << default_expr << " if @" << property_name << ".nil?\n"
    end
    io << "    end\n"
  end

  # The correction value for a required output member, or nil for types
  # not corrected (Document, Structure, Union, Enum, IntEnum), which stay nil.
  private def required_member_zero_default(member : AWS::Codegen::Render::ShapeMember) : String?
    inner = member.rendered_type.rchop('?')
    case inner
    when "::String" then %("")
    when "::Bool"   then "false"
    when "::Int8", "::Int16", "::Int32", "::Int64", "::Int128",
         "::UInt8", "::UInt16", "::UInt32", "::UInt64", "::UInt128"
      "0"
    when "::Float32" then "0.0_f32"
    when "::Float64" then "0.0_f64"
    when "::Time"    then "::Time.unix(0)"
    when "::Bytes"   then "::Bytes.empty"
    else
      if inner.starts_with?("::Array(") || inner.starts_with?("::Hash(")
        "#{inner}.new"
      end
    end
  end

  # The `validate!` call for a member whose target reaches a Structure
  # through any nesting of List / Map / Union; nil when nothing does.
  private def nested_validation_expression(member : AWS::Codegen::Render::ShapeMember) : String?
    inner = validation_body_for_shape(member.target_name, "__v0", 1, Set(String).new)
    return if inner.nil?
    if member.target_shape.is_a?(AWS::Codegen::ServiceAPI::Shape::Structure)
      return "@#{member.property_name}.try(&.validate!)"
    end
    String.build do |io|
      io << "@" << member.property_name << ".try do |__v0|\n"
      io << "        " << inner << "\n"
      io << "      end"
    end
  end

  # Validation code for the value named `access`; `depth` keeps nested
  # block variable names unique. Nil when there is nothing to validate.
  private def validation_body_for_shape(shape_id : String?, access : String, depth : Int32, visited : Set(String)) : String?
    shape = shape_id ? @shapes[shape_id]? : nil
    # The walk stops at a Structure (it has its own `validate!`); `visited`
    # stops cycles through recursive lists, maps and unions.
    return if shape_id && visited.includes?(shape_id)
    case shape
    when AWS::Codegen::ServiceAPI::Shape::Structure
      "#{access}.validate!"
    when AWS::Codegen::ServiceAPI::Shape::List
      var = "__v#{depth}"
      inner = validation_body_for_shape(shape.member.target, var, depth + 1, visited + Set{shape_id.not_nil!})
      return if inner.nil?
      "#{access}.each#{validation_block(var, inner, shape.sparse?)}"
    when AWS::Codegen::ServiceAPI::Shape::Map
      var = "__v#{depth}"
      inner = validation_body_for_shape(shape.value.target, var, depth + 1, visited + Set{shape_id.not_nil!})
      return if inner.nil?
      "#{access}.each_value#{validation_block(var, inner, shape.sparse?)}"
    when AWS::Codegen::ServiceAPI::Shape::ShapeUnion
      union_dispatch_body(shape, shape_id.not_nil!, access, depth, visited + Set{shape_id.not_nil!})
    end
  end

  # The block that validates each element; `@sparse` elements may be nil.
  private def validation_block(var : String, inner : String, sparse : Bool) : String
    return "(&.#{sparse ? "try(&.validate!)" : "validate!"})" if inner == "#{var}.validate!"
    sparse ? " { |#{var}| #{var}.try { |#{var}| #{inner} } }" : " { |#{var}| #{inner} }"
  end

  # A `case` over the union's variants that need validation; nil if none do.
  private def union_dispatch_body(union_shape : AWS::Codegen::ServiceAPI::Shape::ShapeUnion, union_id : String, access : String, depth : Int32, visited : Set(String)) : String?
    union_type = @renderer.render_type(union_id, module_name: @module_name)
    # `AWS::<Mod>::<Shape>::Type` → the module holding `Variants::`.
    return unless union_type.ends_with?("::Type")
    union_module = union_type.rchop("::Type")

    var = "__u#{depth}"
    variants = [] of {String, String}
    union_shape.members.each do |variant_name, variant_target|
      inner = validation_body_for_shape(variant_target.target, "#{var}.value", depth + 1, visited)
      next if inner.nil?
      variants << {AWS::Codegen::Render::Naming.variant_class_name(variant_name), inner}
    end
    return if variants.empty?

    String.build do |io|
      io << access << ".try do |" << var << "|\n"
      indent = "        " + "  " * depth
      io << indent << "case " << var << "\n"
      variants.each do |variant_class, inner|
        io << indent << "when " << union_module << "::Variants::" << variant_class << "\n"
        io << indent << "  " << inner << "\n"
      end
      io << indent << "end\n"
      io << "      " + "  " * (depth - 1) << "end"
    end
  end

  # Emits `def context_params`, returning the service's `EndpointParams`
  # with the members bound by `smithy.rules#contextParam` (S3 `Bucket`,
  # DynamoDB `ResourceArn`, ...) for the endpoint resolver. A nil value
  # counts as unset.
  private def write_context_params(io : IO)
    return unless has_context_params?
    io << "    def context_params : ::AWS::" << @module_name << "::Client::EndpointParams\n"
    io << "      ::AWS::" << @module_name << "::Client::EndpointParams.new(\n"
    @shape_members.each do |member|
      next if (cp_name = member.context_param_name).nil?
      io << "        " << cp_name.underscore << ": @" << member.property_name << ",\n"
    end
    io << "      )\n"
    io << "    end\n"
  end
end
