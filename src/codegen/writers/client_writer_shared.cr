# Emitters shared by the protocol-client writers (json / query / rest_json /
# rest_xml).
module AWS::Codegen::Render::ClientWriterShared
  # Emits the `, traits: AWS::Middleware::OperationTraits.new(…)` tail of an
  # `exec(…)` call (leading comma included); nothing when `traits_args` is empty.
  def self.emit_traits_args(io : IO, traits_args : Array(String)) : Nil
    return if traits_args.empty?
    io << ", traits: AWS::Middleware::OperationTraits.new(" << traits_args.join(", ") << ")"
  end

  # Emits the `, endpoint_params: …, static_endpoint_params: …` tail of an
  # `exec(…)` / `stream_exec(…)` call. Both are always emitted (empty
  # `EndpointParams` when unused) so `exec`'s `forall T` infers the
  # service's `EndpointParams` type rather than the default's.
  def self.emit_endpoint_params_arg(io : IO, operation, module_name : String? = nil) : Nil
    expr = endpoint_params_expression_for(operation, module_name: module_name)
    io << ", endpoint_params: " << expr
    static_expr = static_endpoint_params_expression_for(operation, module_name: module_name) ||
                  "::AWS::#{module_name}::Client::EndpointParams.new"
    io << ", static_endpoint_params: " << static_expr
  end

  # Crystal source for the operation's `EndpointParams` value: the
  # `@contextParam` members (`input.context_params`) merged with any
  # `operationContextParams`, or an empty `EndpointParams.new`.
  def self.endpoint_params_expression_for(operation, module_name : String? = nil) : String
    operation_ctx = operation.operation_context_params
    has_members = operation.has_context_params? && !operation.unit_input?
    has_op_ctx = !operation_ctx.empty? && !operation.unit_input?
    mod = module_name || "UNKNOWN"
    empty_struct = "::AWS::#{mod}::Client::EndpointParams.new"
    return empty_struct if !has_members && !has_op_ctx

    base = has_members ? "input.context_params" : empty_struct

    return base unless has_op_ctx

    # Each operationContextParams JMESPath lowers at codegen time to a typed
    # accessor chain on `input` (`OpCtxPath`), typed by the rule set's
    # parameter type. A set contextParam value takes precedence, so the
    # merge only fills nil fields; booleans use `.nil?` so an explicit
    # `false` is kept.
    String.build do |b|
      b << "(__ep = " << base << "; __ep.copy_with("
      operation_ctx.each_with_index do |(name, jmes), i|
        b << ", " if i > 0
        param_type = operation.op_ctx_param_type(name).downcase
        field = name.underscore
        op_ctx_expr = OpCtxPath.compile(jmes, param_type, receiver: "input") ||
                      raise "unsupported operationContextParams JMESPath #{jmes.inspect} " \
                            "(param #{name}, type #{param_type}) — extend Render::OpCtxPath's lowering surface"
        if param_type == "boolean"
          b << field << ": (__ep." << field << ".nil? ? " << op_ctx_expr << " : __ep." << field << ")"
        else
          b << field << ": __ep." << field << " || " << op_ctx_expr
        end
      end
      b << "))"
    end
  end

  # `EndpointParams` literal from the operation's `staticContextParams`, or
  # nil when it has none. Kept apart from `endpoint_params` so the resolver
  # can give static params precedence over contextParam values, per Smithy's
  # endpoint parameter precedence.
  def self.static_endpoint_params_expression_for(operation, module_name : String? = nil) : String?
    static = operation.static_context_params
    return if static.empty?
    mod = module_name || "UNKNOWN"
    String.build do |b|
      b << "::AWS::" << mod << "::Client::EndpointParams.new("
      static.each_with_index do |(name, expr), i|
        b << ", " if i > 0
        b << name.underscore << ": " << expr
      end
      b << ")"
    end
  end

  # Emits `, host_prefix: <expr>` for operations with `@endpoint(hostPrefix:)`;
  # the client prepends the value to the endpoint host before signing.
  def self.emit_host_prefix_arg(io : IO, operation) : Nil
    expression = operation.host_prefix_expression
    return if expression.nil?
    io << ", host_prefix: " << expression
  end

  # The keyword arguments shared by the declarative operation macros
  # (`json_operation`, `rest_operation`): error table, operation traits,
  # endpoint parameters, host prefix and idempotency-token refresh, each
  # emitted only when it differs from the macro's default.
  def self.emit_operation_macro_kwargs(io : IO, operation, traits : Array(String), module_name : String) : Nil
    if (errors = operation.errors) && !errors.empty?
      io << ",\n      errors: ["
      errors.each_with_index do |error, i|
        io << ", " if i > 0
        if error.wire_codes == [error.crystal_type]
          io << error.crystal_type
        else
          io << "{" << error.crystal_type << ", " << error.wire_codes.map(&.inspect).join(", ") << "}"
        end
      end
      io << "]"
    end
    io << ",\n      traits: {" << traits.join(", ") << "}" unless traits.empty?
    default_params = "::AWS::#{module_name}::Client::EndpointParams.new"
    params = endpoint_params_expression_for(operation, module_name: module_name)
    io << ",\n      endpoint_params: " << params unless params == default_params
    if (static_params = static_endpoint_params_expression_for(operation, module_name: module_name)) && static_params != default_params
      io << ",\n      static_endpoint_params: " << static_params
    end
    if host_prefix = operation.host_prefix_expression
      io << ",\n      host_prefix: " << host_prefix
    end
    io << ",\n      idempotency_token: true" if !operation.unit_input? && operation.input_has_idempotency_token?
  end

  # Emits `input.validate! if @config.validate_input?` (raises for nil
  # `@required` members) at the top of an operation method. Skipped for
  # Unit-input operations.
  def self.emit_validate_input(io : IO, operation) : Nil
    return if operation.unit_input?
    # Tokens are filled before `validate!`: many idempotency-token members
    # are also `@required`.
    emit_refresh_idempotency_tokens(io, operation)
    io << "      input.validate! if @config.validate_input?\n"
  end

  # Emits `input.refresh_idempotency_tokens!` for inputs with an
  # `@idempotencyToken` member (the method exists only on those). It fills
  # nil tokens only, so a reused input keeps its token, as in Go and Ruby.
  def self.emit_refresh_idempotency_tokens(io : IO, operation) : Nil
    return if operation.unit_input?
    return unless operation.input_has_idempotency_token?
    io << "      input.refresh_idempotency_tokens!\n"
  end

  # Emits `define_kwargs_overload[_with_block](:op, Input, Output)` with
  # fully-qualified names (the macro doesn't see the class's lexical
  # scope). Skipped for Unit-input ops.
  def self.emit_kwargs_overload(io : IO, operation_name : String, operation, module_name : String, *, with_block : Bool = false) : Nil
    return if operation.unit_input?
    macro_name = with_block ? "define_kwargs_overload_with_block" : "define_kwargs_overload"
    return_type = Render.qualify_in_module(operation.return_type, module_name)
    io << "    " << macro_name << "(:" << operation_name.underscore << ", "
    io << Render.qualify_in_module(operation.input_type, module_name) << ", "
    io << return_type << ")\n\n"
  end

  # Emits `protected def _<op>_request_parts(input) : AWS::PreparedRequest`,
  # which builds the request without sending it, for the presigner
  # (`enable_presigning_for`). Used by the REST writers; query clients get it
  # from the `query_operation` macro, and awsJson clients can't be presigned.
  def self.emit_request_parts_helper(io : IO, operation_name : String, operation, module_name : String? = nil) : Nil
    method_args = operation.unit_input? ? "" : "input : #{operation.input_type}"
    headers_expr = operation.unit_input? ? "::HTTP::Headers.new" : "input.make_headers"
    params_expr = operation.unit_input? ? "::URI::Params.new" : "(input.make_params || ::URI::Params.new)"
    endpoint_params_expr = endpoint_params_expression_for(operation, module_name: module_name)
    static_endpoint_params_expr = static_endpoint_params_expression_for(operation, module_name: module_name)

    prepared_type = module_name ? "::AWS::PreparedRequest(::AWS::#{module_name}::Client::EndpointParams)" : "::AWS::PreparedRequest"
    io << "    # The request this operation would send, unsent; used by the\n"
    io << "    # presigner (`enable_presigning_for`).\n"
    io << "    protected def _" << operation_name.underscore << "_request_parts(" << method_args << ") : " << prepared_type << "\n"
    emit_validate_input(io, operation)
    io << "      path = " << operation.path_expression << "\n"
    io << "      " << prepared_type << ".new(\n"
    io << "        http_method: " << operation.http_method.inspect << ",\n"
    io << "        operation_name: " << operation_name.inspect << ",\n"
    io << "        path: path,\n"
    io << "        headers: " << headers_expr << ",\n"
    io << "        params: " << params_expr << ",\n"
    io << "        endpoint_params: " << endpoint_params_expr << ",\n"
    if static_endpoint_params_expr
      io << "        static_endpoint_params: " << static_endpoint_params_expr << ",\n"
    end
    if expression = operation.host_prefix_expression
      io << "        host_prefix: " << expression << ",\n"
    end
    # Body and content type let the presigner sign the real payload hash
    # and Content-Type.
    unless operation.unit_input?
      io << "        body: " << operation.body_expression << ",\n"
      if ct = operation.content_type
        io << "        content_type: " << ct.inspect << ",\n"
      end
    end
    io << "      )\n"
    io << "    end\n\n"
  end

  # Emits the JSON-protocol error dispatch: a `case get_error_model(...)` over
  # the modeled errors, or a bare `raise ServiceError...` (no body parse) when
  # the op has none. `response_var` / `body_var` name the locals to use.
  def self.emit_json_error_dispatch(io : IO, operation, response_var : String, body_var : String, indent : String) : Nil
    errors = operation.errors
    if errors.nil? || errors.empty?
      io << indent << "raise ServiceError.from_response(" << response_var << ", " << body_var << ")\n"
      return
    end
    io << indent << "case get_error_model(" << response_var << ", " << body_var << ")\n"
    errors.each do |error|
      io << indent << "when " << error.wire_codes.map(&.inspect).join(", ") << " then raise " << error.crystal_type
      io << ".from_response(" << response_var << ", " << body_var << ")\n"
    end
    io << indent << "else raise ServiceError.from_response(" << response_var << ", " << body_var << ")\n"
    io << indent << "end\n"
  end

  # Emits paginators, waiters and the `OPERATIONS` manifest, then closes the
  # `Client` class and the service module.
  def self.emit_footer(io : IO, operations) : Nil
    AWS::Codegen::Render::ClientHelpers.emit(io, operations)
    AWS::Codegen::Render::ClientOperationsManifest.emit(io, operations)

    io << <<-CR
        end
      end

      CR
  end
end
