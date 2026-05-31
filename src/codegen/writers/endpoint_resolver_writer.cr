require "../../aws-sdk/core/endpoints/rule_set"

# Lowers a Smithy `@endpointRuleSet` into a typed, straight-line Crystal
# resolver method:
#   * Parameters become `param_<name>` locals of their declared type, filled
#     from endpoint params, builtIns and defaults at method entry.
#   * `assign:` bindings become `bound_<name>` locals of the RHS type.
#   * Trivial functions (`isSet`, `not`, `booleanEquals`, `stringEquals`) are
#     inlined; the rest call `Builtins.*_typed`. `getAttr` compiles to
#     named-tuple access, templates to string interpolation.
#   * Unknown functions, builtIns or constructs raise `Unlowerable` at codegen time.
class AWS::Codegen::Render::EndpointResolverWriter
  class Unlowerable < ::Exception
    getter service : String
    getter construct : String

    def initialize(@service : String, @construct : String)
      super("endpoint-resolver lowering: unsupported construct `#{@construct}` in service `#{@service}`. Add a branch to `EndpointResolverWriter`.")
    end
  end

  # Crystal types a lowered value can have. `LOpaque` means an untyped value
  # (an unknown ref or a nil literal).
  enum LoweredType
    LString
    LBool
    LStringArray
    LPartition
    LArn
    LUrl
    LInt
    LOpaque
  end

  # A lowered expression: Crystal source plus its type. The value may be nil.
  record Lowered, source : String, type : LoweredType

  getter module_name : String, rule_set : ::AWS::Endpoints::RuleSet
  # Smithy `sdkId`, used for the per-service env var name
  # (`AWS_ENDPOINT_URL_APPLICATION_AUTO_SCALING`, as the CLI and Go derive it).
  # Defaults to `module_name`.
  getter sdk_id : String

  # Struct field for `AWS::Auth::AccountIdEndpointMode`; nil when the rule set
  # doesn't bind `AWS::Auth::AccountId`.
  @account_id_endpoint_mode_field : String?

  # The declared type and its Config expression belong together. A nil
  # expression denotes a special binding or one with no Config fallback.
  private BUILTINS = {
    "AWS::Region"                             => {"string", "config.region.presence"},
    "AWS::UseFIPS"                            => {"boolean", "config.use_fips?"},
    "AWS::UseDualStack"                       => {"boolean", "config.use_dualstack?"},
    "AWS::Auth::AccountId"                    => {"string", nil},
    "AWS::Auth::AccountIdEndpointMode"        => {"string", "config.account_id_endpoint_mode.try(&.to_wire)"},
    "AWS::Auth::CredentialScope"              => {"string", nil},
    "AWS::S3::ForcePathStyle"                 => {"boolean", "config.force_path_style?"},
    "AWS::S3::Accelerate"                     => {"boolean", "config.use_accelerate?"},
    "AWS::S3::UseArnRegion"                   => {"boolean", "config.use_arn_region"},
    "AWS::S3::UseGlobalEndpoint"              => {"boolean", "config.s3_us_east_1_regional_endpoint.legacy?"},
    "AWS::S3::DisableMultiRegionAccessPoints" => {"boolean", "config.disable_multi_region_access_points"},
    "AWS::S3Control::UseArnRegion"            => {"boolean", "config.use_arn_region"},
    "AWS::STS::UseGlobalEndpoint"             => {"boolean", "config.sts_regional_endpoints.legacy?"},
    "SDK::Endpoint"                           => {"string", nil},
  }
  BUILTIN_EXPECTED_TYPE = BUILTINS.transform_values(&.first)

  # Config reads for `clientContextParams` that S3's rule set declares
  # without a builtIn, by parameter name.
  private CLIENT_CONTEXT_PARAMS = {
    "DisableS3ExpressSessionAuth" => "config.disable_s3_express_session_auth",
  }

  private PARAMETER_TYPES = {
    "string"      => {LoweredType::LString, "::String?"},
    "boolean"     => {LoweredType::LBool, "::Bool?"},
    "stringarray" => {LoweredType::LStringArray, "::Array(::String)?"},
  }

  # True when an operation binds `operationContextParams`, the only user of
  # `EndpointParams#copy_with`.
  getter? emits_copy_with : Bool

  def initialize(@module_name : String, @rule_set : ::AWS::Endpoints::RuleSet, @sdk_id : String = module_name, @emits_copy_with : Bool = false)
    # Crystal local and type for each parameter or assignment in scope.
    @bindings = {} of String => Lowered
    verify_builtin_types
    @account_id_endpoint_mode_field = resolve_account_id_endpoint_mode_field
  end

  # Raises `Unlowerable` when a builtIn parameter's declared type differs from
  # `BUILTIN_EXPECTED_TYPE`; the emitted chain would type as a union that
  # never matches.
  private def verify_builtin_types : Nil
    @rule_set.parameters.each do |name, decl|
      next if decl.built_in.nil?
      expected = BUILTIN_EXPECTED_TYPE[decl.built_in]?
      next if expected.nil?
      actual = decl.type.downcase
      if actual != expected
        raise Unlowerable.new(@module_name, "parameter `#{name}` binds builtIn `#{decl.built_in}` with declared type `#{decl.type}` — expected `#{expected}` (the Config-side read the writer emits assumes that type). Divergent typing would silently degrade the emitted chain to a Union that never matches.")
      end
    end
  end

  # Struct field of the parameter bound to `AWS::Auth::AccountIdEndpointMode`,
  # which the AccountId fetch reads. Raises `Unlowerable` when AccountId is
  # bound without it.
  private def resolve_account_id_endpoint_mode_field : String?
    account_id_entry = @rule_set.parameters.find { |_, decl| decl.built_in == "AWS::Auth::AccountId" }
    return if account_id_entry.nil?
    mode_entry = @rule_set.parameters.find { |_, decl| decl.built_in == "AWS::Auth::AccountIdEndpointMode" }
    if mode_entry.nil?
      raise Unlowerable.new(@module_name, "rule set binds `AWS::Auth::AccountId` without a peer `AWS::Auth::AccountIdEndpointMode` parameter — the AccountId fetch emit reads that mode field, so both must be declared together (matches every service in the current AWS corpus)")
    end
    mode_entry.first.underscore
  end

  def to_s(io : IO) : Nil
    fields = parameter_fields
    emit_header(io)
    emit_typed_params_struct(io, fields)
    emit_resolve_signature(io)
    emit_parameter_bindings(io)
    io << "\n"
    @rule_set.rules.each { |rule| emit_rule(io, rule, indent: 2) }
    unless @rule_set.rules.any? { |rule| always_resolves?(rule) }
      io << "    raise ::AWS::Endpoints::ResolutionError.new(\"no rule matched the given parameters\")\n"
    end
    emit_footer(io)
  end

  # ── file scaffolding ──────────────────────────────────────────

  private def emit_header(io : IO) : Nil
    io << <<-CR
      require "../core/endpoints/rule_set"
      require "../core/endpoints/builtins"

      class AWS::#{@module_name}::Client


      CR
  end

  private def emit_resolve_signature(io : IO) : Nil
    # Public, so callers can resolve an endpoint without dispatching.
    # `unsigned` skips the credentials-provider AccountId fallback, so
    # unauthenticated ops (`AssumeRoleWithWebIdentity`) don't resolve credentials.
    io << "  def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint\n"
  end

  private def emit_footer(io : IO) : Nil
    io << "  end\n"
    io << "end\n"
  end

  # ── typed EndpointParams struct ──────────────────────────────

  # Resolve the type once for both the generated fields and rule expressions.
  private def parameter_fields
    @rule_set.parameters.map_with_index do |(name, decl), idx|
      type, source = PARAMETER_TYPES[decl.type.downcase]? || raise Unlowerable.new(@module_name, "parameter type `#{decl.type}`")
      @bindings[name] = Lowered.new(param_var(name), type)
      trailing = idx == @rule_set.parameters.size - 1 ? "" : ","
      {name.underscore, source, trailing}
    end
  end

  private def emit_typed_params_struct(io : IO, fields) : Nil
    io << "  struct EndpointParams\n"
    fields.each do |name, type, _|
      io << "    getter #{name} : #{type}\n"
    end
    io << "\n    def initialize(\n"
    fields.each do |name, type, trailing|
      io << "      @#{name} : #{type} = nil#{trailing}\n"
    end
    io << "    )\n"
    io << "    end\n"
    if emits_copy_with?
      io << "\n    def copy_with(\n"
      fields.each do |name, type, trailing|
        io << "      #{name} : #{type} = @#{name}#{trailing}\n"
      end
      io << "    ) : self\n"
      io << "      self.class.new(\n"
      fields.each do |name, _, trailing|
        io << "        #{name}: #{name}#{trailing}\n"
      end
      io << "      )\n"
      io << "    end\n"
    end
    io << "  end\n\n"
  end

  # Static context, operation context, built-in, default. Boolean fallbacks
  # must check for nil so an explicit false wins over lower-priority sources.
  private def emit_parameter_bindings(io : IO) : Nil
    if @rule_set.parameters.any? { |_, decl| decl.built_in == "SDK::Endpoint" }
      io << "    __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, #{@sdk_id.inspect})\n"
    end

    @rule_set.parameters.each do |name, decl|
      var = @bindings[name].source
      field = name.underscore
      type = @bindings[name].type
      io << "    #{var} = static_endpoint_params.#{field}\n"
      emit_fallback(io, var, type, "endpoint_params.#{field}")

      builtin = decl.built_in
      source = builtin && BUILTINS.fetch(builtin) { raise Unlowerable.new(@module_name, "builtIn `#{builtin}`") }.last
      source ||= CLIENT_CONTEXT_PARAMS[name]? if builtin.nil?
      case builtin
      when "SDK::Endpoint"        then io << "    #{var} ||= __override_url\n"
      when "AWS::Auth::AccountId" then emit_account_id(io, var)
      else
        emit_fallback(io, var, type, source) if source
      end
      if default = decl.default
        emit_default(io, var, type, default)
      end
      if decl.required? && decl.default.nil? && source.nil?
        io << "    raise ::AWS::Endpoints::ResolutionError.new(\"required endpoint parameter not provided: #{name}\") if #{var}.nil?\n"
      end
    end
  end

  private def emit_fallback(io : IO, var : String, type : LoweredType, source : String) : Nil
    if type == LoweredType::LBool
      io << "    #{var} = #{source} if #{var}.nil?\n"
    else
      io << "    #{var} ||= #{source}\n"
    end
  end

  private def emit_default(io : IO, var : String, type : LoweredType, default : ::JSON::Any) : Nil
    case raw = default.raw
    when Bool
      emit_fallback(io, var, type, raw.to_s) if type == LoweredType::LBool
    when String
      emit_fallback(io, var, type, raw.inspect) if type == LoweredType::LString
    when Array
      return unless type == LoweredType::LStringArray
      io << "    if #{var}.nil?\n"
      io << "      #{var} = [] of String\n"
      raw.each do |elem|
        if elem_str = elem.as_s?
          io << "      #{var}.not_nil! << #{elem_str.inspect}\n"
        end
      end
      io << "    end\n"
    end
  end

  # Consult credentials only for signed requests in a mode that allows it.
  # Provider errors propagate only when the account ID is required.
  private def emit_account_id(io : IO, var : String) : Nil
    # Non-nil: construction raises `Unlowerable` when the mode peer is missing.
    mode_field = @account_id_endpoint_mode_field.not_nil!
    io << "    __effective_mode = static_endpoint_params.#{mode_field}\n"
    io << "    __effective_mode ||= endpoint_params.#{mode_field}\n"
    io << "    __effective_mode ||= config.account_id_endpoint_mode.try(&.to_wire)\n"
    io << "    if #{var}.nil? && __effective_mode != \"disabled\"\n"
    io << "      #{var} = config.account_id.try(&.presence)\n"
    io << "      if #{var}.nil? && !unsigned && !config.credentials_provider.anonymous?\n"
    io << "        begin\n"
    io << "          #{var} = config.credentials_provider.credentials.account_id.try(&.presence)\n"
    io << "        rescue ex\n"
    io << "          raise ex if __effective_mode == \"required\"\n"
    io << "        end\n"
    io << "      end\n"
    io << "    end\n"
  end

  # ── rule emission ────────────────────────────────────────────

  # Whether evaluation never continues past this rule.
  private def always_resolves?(rule : ::AWS::Endpoints::Rule) : Bool
    return false unless rule.conditions.empty?
    return true unless rule.is_a?(::AWS::Endpoints::TreeRule)
    rule.rules.any? { |child| always_resolves?(child) }
  end

  private def emit_rule(io : IO, rule : ::AWS::Endpoints::Rule, indent : Int32) : Nil
    # A nested rule sees all parent assignments, but assignments to the
    # same name in sibling branches may have different types.
    outer = @bindings
    @bindings = outer.dup if rule.conditions.any?(&.assign)
    rule.conditions.each do |cond|
      lowered = lower_function_call(cond.fn, cond.argv)
      io << ("  " * indent) << "if "
      if name = cond.assign
        # An assignment in a failed condition still overwrites a Crystal local.
        # Give a shadowing assignment its own local so siblings keep the parent.
        previous = @bindings[name]?
        local = previous ? "_#{previous.source}" : "bound_#{name.underscore}"
        io << local << " = " << lowered.source
        @bindings[name] = Lowered.new(local, lowered.type)
      else
        io << truthy_source_inline(lowered)
      end
      io << "\n"
      indent += 1
    end

    case rule
    when ::AWS::Endpoints::TreeRule
      rule.rules.each { |child| emit_rule(io, child, indent) }
    when ::AWS::Endpoints::EndpointRule
      emit_endpoint(io, rule.endpoint, "  " * indent)
    when ::AWS::Endpoints::ErrorRule
      io << ("  " * indent) << "raise ::AWS::Endpoints::ResolutionError.new(" << lower_string_expression(rule.error) << ")\n"
    else
      raise Unlowerable.new(@module_name, "rule type `#{rule.class}`")
    end

    rule.conditions.size.times do
      indent -= 1
      io << ("  " * indent) << "end\n"
    end
  ensure
    @bindings = outer if outer
  end

  private def emit_endpoint(io : IO, endpoint : ::AWS::Endpoints::Endpoint, pad : String) : Nil
    io << pad << "return ::AWS::Endpoints::ResolvedEndpoint.new(\n"
    io << pad << "  url: ::URI.parse(" << lower_string_expression(endpoint.url) << "),\n"
    io << pad << "  headers: " << lower_headers(endpoint.headers) << ",\n"
    io << pad << "  auth_schemes: " << lower_auth_schemes(endpoint.properties) << ",\n"
    extras = lower_extra_properties(endpoint.properties)
    io << pad << "  extra_properties: " << extras << ",\n" unless extras == "nil"
    io << pad << ")\n"
  end

  # ── expression lowering ──────────────────────────────────────

  private def lower_expression(expr : ::JSON::Any) : Lowered
    case raw = expr.raw
    when Hash
      if ref = raw["ref"]?
        return binding_for(ref.as_s)
      end
      if fn = raw["fn"]?
        argv = raw["argv"]?.try(&.as_a) || [] of ::JSON::Any
        return lower_function_call(fn.as_s, argv)
      end
      raise Unlowerable.new(@module_name, "expression shape (hash without ref/fn)")
    when String
      Lowered.new(lower_scalar_string(raw), LoweredType::LString)
    when Bool
      Lowered.new(raw.to_s, LoweredType::LBool)
    when Int64
      Lowered.new("#{raw}_i32", LoweredType::LInt)
    when Nil
      Lowered.new("nil", LoweredType::LOpaque)
    else
      raise Unlowerable.new(@module_name, "expression literal type `#{raw.class}`")
    end
  end

  # Each function's return type is fixed by the spec; trivial ones are inlined,
  # the rest call `Builtins.*_typed`.
  private def lower_function_call(fn : String, argv : Array(::JSON::Any)) : Lowered
    case fn
    when "isSet"
      inner = lower_expression(argv[0])
      Lowered.new("!(#{inner.source}).nil?", LoweredType::LBool)
    when "not"
      inner = lower_expression(argv[0])
      test = inner.type == LoweredType::LBool ? inner.source : truthy_source_inline(inner)
      Lowered.new("!(#{test})", LoweredType::LBool)
    when "booleanEquals", "stringEquals"
      # A nil-safe call avoids introducing temporaries into large resolvers.
      builtin_call("equals", LoweredType::LBool, lower_expression(argv[0]).source, lower_expression(argv[1]).source)
    when "getAttr"
      lower_get_attr(argv)
    when "aws.partition"
      builtin_call("aws_partition", LoweredType::LPartition, lower_expression(argv[0]).source)
    when "aws.parseArn"
      builtin_call("aws_parse_arn", LoweredType::LArn, lower_expression(argv[0]).source)
    when "parseURL"
      builtin_call("parse_url", LoweredType::LUrl, lower_expression(argv[0]).source)
    when "substring"
      builtin_call("substring", LoweredType::LString, lower_expression(argv[0]).source,
        literal_int(argv[1]), literal_int(argv[2]), literal_bool(argv[3]))
    when "uriEncode"
      builtin_call("uri_encode", LoweredType::LString, lower_expression(argv[0]).source)
    when "isValidHostLabel"
      builtin_call("is_valid_host_label", LoweredType::LBool, lower_expression(argv[0]).source, literal_bool(argv[1]))
    when "aws.isVirtualHostableS3Bucket"
      builtin_call("aws_is_virtual_hostable_s3_bucket", LoweredType::LBool, lower_expression(argv[0]).source, literal_bool(argv[1]))
    else
      raise Unlowerable.new(@module_name, fn)
    end
  end

  private def builtin_call(name : String, type : LoweredType, *args : String) : Lowered
    Lowered.new("::AWS::Endpoints::Builtins.#{name}_typed(#{args.join(", ")})", type)
  end

  # `getAttr(record, "path.with.dots[0]")` with a literal path, compiled to
  # named-tuple / array access; nil at any step propagates.
  private def lower_get_attr(argv : Array(::JSON::Any)) : Lowered
    source_lowered = lower_expression(argv[0])
    path = argv[1].as_s? || raise Unlowerable.new(@module_name, "getAttr non-literal path")
    tokens = tokenize_get_attr_path(path)
    raise Unlowerable.new(@module_name, "getAttr malformed path #{path.inspect}") if tokens.nil?

    current_type = source_lowered.type
    accessor = "(" + source_lowered.source + ")"
    # Record fields are never nil, so only an un-narrowed root or an
    # array index (`[n]?`) makes the rest of the chain nilable.
    root = argv[0].raw
    nilable = !(root.is_a?(Hash) && (ref = root["ref"]?) && narrowed_binding?(ref.as_s))
    tokens.each do |t|
      case t
      when Int32
        # Array index — only meaningful on LArn's `resourceId`.
        raise Unlowerable.new(@module_name, "getAttr index on #{current_type} (path #{path.inspect})") unless current_type == LoweredType::LStringArray
        accessor += nilable ? ".try(&.[#{t}]?)" : "[#{t}]?"
        nilable = true
        current_type = LoweredType::LString
      else
        field = t.as(String)
        field_type = record_field_type(current_type, field)
        raise Unlowerable.new(@module_name, "getAttr `#{field}` on #{current_type} (path #{path.inspect})") if field_type.nil?
        accessor += nilable ? ".try(&.[:#{field}])" : "[:#{field}]"
        current_type = field_type
      end
    end
    Lowered.new(accessor, current_type)
  end

  # A `bound_<name>` is only read inside the `if bound_<name> = ...` that bound
  # it, where it is narrowed to non-nil. Parameters are never narrowed.
  private def narrowed_binding?(name : String) : Bool
    !@rule_set.parameters.has_key?(name)
  end

  # Field types of the record NamedTuples, for type tracking through getAttr chains.
  private def record_field_type(record : LoweredType, field : String) : LoweredType?
    case record
    when LoweredType::LPartition
      case field
      when "name", "dnsSuffix", "dualStackDnsSuffix", "implicitGlobalRegion" then LoweredType::LString
      when "supportsFIPS", "supportsDualStack"                               then LoweredType::LBool
      end
    when LoweredType::LArn
      case field
      when "partition", "service", "region", "accountId" then LoweredType::LString
      when "resourceId"                                  then LoweredType::LStringArray
      end
    when LoweredType::LUrl
      case field
      when "scheme", "authority", "path", "normalizedPath" then LoweredType::LString
      when "isIp"                                          then LoweredType::LBool
      end
    end
  end

  # Rule-set truthiness of an expression: `== true` for booleans,
  # non-nil for everything else.
  private def truthy_source_inline(lowered : Lowered) : String
    case lowered.type
    when LoweredType::LBool then "(#{lowered.source}) == true"
    else                         "!(#{lowered.source}).nil?"
    end
  end

  private def literal_int(expr : ::JSON::Any) : String
    raw = expr.raw
    return raw.to_s if raw.is_a?(Int64) || raw.is_a?(Int32)
    raise Unlowerable.new(@module_name, "expected literal int, got #{expr.to_json}")
  end

  private def literal_bool(expr : ::JSON::Any) : String
    raw = expr.raw
    return raw.to_s if raw.is_a?(Bool)
    raise Unlowerable.new(@module_name, "expected literal bool, got #{expr.to_json}")
  end

  # ── template lowering ────────────────────────────────────────

  # Lowers a template like `"https://{Region}.{PartitionResult#dnsSuffix}"` to
  # string interpolation. Interpolation rather than `String.build`: a block per
  # template makes the single resolver method costlier to type-check.
  private def lower_template_string(raw : String) : String
    reader = ::Char::Reader.new(raw)
    String.build do |io|
      io << '"'
      literal = ::String::Builder.new
      while ch = reader.current_char?
        if (ch == '{' || ch == '}') && reader.peek_next_char == ch
          # Smithy escapes a literal brace by doubling it.
          literal << ch
          reader.next_char
        elsif ch == '{'
          start = reader.pos + 1
          close = raw.byte_index('}', start) || raise Unlowerable.new(@module_name, "unbalanced `{` in template: #{raw}")
          ref = raw.byte_slice(start, close - start)
          # Escape the entire literal together so a literal `#` followed by
          # an escaped brace cannot introduce Crystal interpolation.
          io << literal.to_s.inspect[1..-2]
          literal = ::String::Builder.new
          io << "\#{" << lower_template_ref(ref) << '}'
          reader.pos = close
        else
          literal << ch
        end
        reader.next_char
      end
      io << literal.to_s.inspect[1..-2] << '"'
    end
  end

  private def lower_template_ref(ref : String) : String
    fields = ref.split('#')
    name = fields.shift
    binding = binding_for(name)
    type = binding.type
    access = binding.source
    narrowed = narrowed_binding?(name)
    access = "(#{access})" unless narrowed || fields.empty?
    fields.each do |field|
      type = record_field_type(type, field) || raise Unlowerable.new(@module_name, "template drill `#{field}` on #{type} (ref `#{ref}`)")
      access += narrowed ? "[:#{field}]" : ".try(&.[:#{field}])"
    end

    case type
    when LoweredType::LString
      "::AWS::Endpoints::Builtins.typed_template_string(#{access}, #{ref.inspect})"
    when LoweredType::LBool
      "::AWS::Endpoints::Builtins.typed_template_bool(#{access}, #{ref.inspect})"
    else
      reason = fields.empty? ? "on" : "terminal type"
      raise Unlowerable.new(@module_name, "template splice #{reason} #{type} (ref `#{ref}`)")
    end
  end

  # ── string / URL / property lowering ─────────────────────────

  private def lower_string_expression(expr : ::JSON::Any) : String
    case raw = expr.raw
    when String
      lower_scalar_string(raw)
    when Hash
      # Function result (e.g. `getAttr` on a parseURL `path`); must be a string.
      lowered = lower_expression(expr)
      case lowered.type
      when LoweredType::LString
        "((#{lowered.source}) || raise ::AWS::Endpoints::ResolutionError.new(\"endpoint string expression resolved to nil\"))"
      else
        raise Unlowerable.new(@module_name, "string expression produced #{lowered.type}")
      end
    else
      raise Unlowerable.new(@module_name, "string expression literal type `#{raw.class}`")
    end
  end

  private def lower_headers(headers : Hash(String, Array(::JSON::Any))) : String
    entries = headers.join(", ") do |(name, values)|
      strings = values.join(", ") { |value| lower_string_expression(value) }
      "#{name.inspect} => [#{strings}] of ::String"
    end
    "{#{entries}} of ::String => ::Array(::String)"
  end

  # `properties.authSchemes` as typed `AuthScheme.new(...)` entries.
  private def lower_auth_schemes(properties : Hash(String, ::JSON::Any)) : String
    schemes = properties["authSchemes"]?.try(&.as_a?)
    entries = schemes.try &.join(", ") { |scheme| lower_auth_scheme(scheme) }
    "[#{entries}] of ::AWS::Endpoints::AuthScheme"
  end

  private def lower_auth_scheme(scheme : ::JSON::Any) : String
    fields = scheme.as_h? || raise Unlowerable.new(@module_name, "authSchemes entry not an object")
    args = ::String::Builder.new
    args << "::AWS::Endpoints::AuthScheme.new("
    name = fields["name"]?.try(&.as_s?) || raise Unlowerable.new(@module_name, "authScheme without `name`")
    args << "name: " << lower_scalar_string(name)
    if signing_name = fields["signingName"]?.try(&.as_s?)
      args << ", signing_name: " << lower_scalar_string(signing_name)
    end
    if signing_region = fields["signingRegion"]?.try(&.as_s?)
      args << ", signing_region: " << lower_scalar_string(signing_region)
    end
    # Nil check, not truthiness: an explicit `false` must be kept.
    if !(disable = fields["disableDoubleEncoding"]?.try(&.as_bool?)).nil?
      args << ", disable_double_encoding: " << disable
    end
    if region_set = fields["signingRegionSet"]?.try(&.as_a?)
      args << ", signing_region_set: " << lower_string_array(region_set)
    end
    args << ")"
    args.to_s
  end

  # Every property other than `authSchemes` (S3's `backend`, DynamoDB's
  # `metricValues`); nil when there are none.
  private def lower_extra_properties(properties : Hash(String, ::JSON::Any)) : String
    extras = properties.reject { |k, _| k == "authSchemes" }
    return "nil" if extras.empty?
    entries = extras.join(", ") do |(key, value)|
      "#{key.inspect} => #{lower_extra_property_value(value)}"
    end
    "{#{entries}} of ::String => (::String | ::Bool | ::Array(::String))"
  end

  private def lower_string_array(values : Array(::JSON::Any)) : String
    strings = values.compact_map(&.as_s?).join(", ") { |s| lower_scalar_string(s) }
    "[#{strings}] of ::String"
  end

  private def lower_extra_property_value(value : ::JSON::Any) : String
    case raw = value.raw
    when String
      lower_scalar_string(raw)
    when Bool
      raw.to_s
    when Array
      lower_string_array(raw)
    else
      raise Unlowerable.new(@module_name, "extra_property literal type `#{raw.class}`")
    end
  end

  # A string literal, or an interpolation when it has `{Ref}` placeholders.
  private def lower_scalar_string(raw : String) : String
    raw.includes?('{') ? lower_template_string(raw) : raw.inspect
  end

  # Same tokenization as `Builtins.tokenize_path`, done at codegen time.
  private def tokenize_get_attr_path(path : String) : Array(String | Int32)?
    tokens = [] of String | Int32
    reader = ::Char::Reader.new(path)
    while reader.has_next?
      case reader.current_char
      when '['
        reader.next_char
        digits = ::String::Builder.new
        while reader.has_next? && reader.current_char != ']'
          digits << reader.current_char
          reader.next_char
        end
        return unless reader.has_next?
        index = digits.to_s.to_i?
        return if index.nil?
        tokens << index
        reader.next_char
      else
        key = ::String::Builder.new
        while reader.has_next? && (ch = reader.current_char) != '.' && ch != '['
          key << ch
          reader.next_char
        end
        tokens << key.to_s
      end
      reader.next_char if reader.has_next? && reader.current_char == '.'
    end
    tokens
  end

  # ── naming ───────────────────────────────────────────────────

  private def param_var(name : String) : String
    "param_" + name.underscore
  end

  private def binding_for(name : String) : Lowered
    @bindings[name]? || Lowered.new("bound_#{name.underscore}", LoweredType::LOpaque)
  end
end
