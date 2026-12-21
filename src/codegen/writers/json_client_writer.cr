class AWS::Codegen::Render::JSONClient
  include EventStreamWriter

  def to_s(io : IO) : Nil
    return write_cbor_client(io) if cbor?
    io << "require \"../core/clients/json\"\n"
    io << "require \"../core/codecs/http_field\"\n"
    io << "require \"../core/errors\"\n"
    io << "require \"./service_error\"\n"
    if endpoint_discovery?
      io << "require \"../core/middleware/endpoint_discovery\"\n"
    end
    if @module_name == "MachineLearning"
      io << "require \"../core/middleware/machinelearning_predict\"\n"
    end
    if @module_name == "DynamoDB"
      io << "require \"../core/middleware/dynamodb_response_crc32\"\n"
    end
    io << "\n"
    io << "module AWS::#{@module_name}\n"
    io << "  class Client\n"
    io << "    include JSONClient\n\n"
    if endpoint_discovery?
      emit_endpoint_discovery_state(io)
    end
    io << "    def initialize(config = Config.default)\n"
    if endpoint_discovery?
      # Per instance, so clients with different config don't share discovered
      # hosts. Set before `super` because the middleware builder reads it.
      io << "      @endpoint_discovery_cache = ::AWS::EndpointDiscovery::Cache.new\n"
    end
    discovery_arg = endpoint_discovery? ? ", service_middlewares: [build_endpoint_discovery_middleware(config)] of AWS::Middleware::Base" : ""
    if @module_name == "MachineLearning"
      # MachineLearning `Predict` sends the request to `input.PredictEndpoint`.
      discovery_arg = ", service_middlewares: [AWS::MachineLearningPredictMiddleware.new] of AWS::Middleware::Base"
    end
    io << "      super(#{@target_prefix.to_s.inspect}, #{@endpoint_prefix.to_s.inspect}, #{@json_version.to_s.inspect}, config"
    io << signing_kwarg
    io << ", query_compatible: true" if aws_query_compatible?
    io << discovery_arg
    io << sdk_kwargs
    if @module_name == "DynamoDB"
      # DynamoDB's `X-Amz-Crc32` header isn't covered by `@httpChecksum`. The
      # middleware runs inside the retry loop so a mismatch is retried.
      io << ", retried_service_middlewares: [AWS::DynamoDbResponseCrc32Middleware.new] of AWS::Middleware::Base"
    end
    io << ")\n"
    io << "    end\n\n"

    # HTTP/2-only operations are left out, so calling one fails at compile time.
    emittable_operations = @operations.reject do |operation_name, _|
      http2_required?(operation_name)
    end

    TraitKwargs.emit_checksum_constants(io, emittable_operations)
    TraitKwargs.emit_retry_constants(io, emittable_operations)

    emittable_operations.each do |operation_name, operation|
      # Event-stream outputs (Kinesis `SubscribeToShard`, CloudWatch Logs
      # `StartLiveTail`) get a block-form method yielding the response with an
      # `EventStream(T)` attached.
      if operation.event_stream_output
        emit_event_stream_operation(io, operation_name, operation)
        next
      end
      if dsl = json_operation_call(operation_name, operation)
        Doc.emit_docs_with_deprecation(io, operation.deprecated, operation.documentation, indent: "    ")
        io << dsl << "\n\n"
        next
      end
      method_args = operation.unit_input? ? "" : "input : #{operation.input_type}"
      # awsJson Unit-input operations send `{}`, not an empty body.
      body_expr = operation.unit_input? ? %("{}") : "input.to_json"

      Doc.emit_docs_with_deprecation(io, operation.deprecated, operation.documentation, indent: "    ")
      io << "    def " << operation_name.underscore << "(" << method_args << ") : " << operation.return_type << "\n"
      ClientWriterShared.emit_validate_input(io, operation)
      io << "      response = exec(" << operation_name.inspect << ", " << body_expr
      ClientWriterShared.emit_traits_args(io, trait_kwargs(operation_name, operation))
      ClientWriterShared.emit_endpoint_params_arg(io, operation, module_name: @module_name)
      ClientWriterShared.emit_host_prefix_arg(io, operation)
      io << ")\n"
      io << "      body = response.body\n"
      # Guard-style early return keeps the per-op body flat; ~4 lines
      # saved × ~60 ops × 432 services adds up to noticeable compile-
      # memory headroom.
      io << "      return " << operation.return_expression << " if response.success?\n"
      ClientWriterShared.emit_json_error_dispatch(io, operation, "response", "body", "      ")
      io << "    end\n\n"

      ClientWriterShared.emit_kwargs_overload(io, operation_name, operation, @module_name)
    end

    ClientWriterShared.emit_footer(io, emittable_operations)
  end

  # awsJson operations whose model requires HTTP/2 (Kinesis `SubscribeToShard`).
  # `HTTP::Client` is HTTP/1.1, so these are not emitted.
  HTTP2_REQUIRED_OPS = {
    "Kinesis" => ["SubscribeToShard"],
  }

  private def http2_required?(operation_name : String) : Bool
    HTTP2_REQUIRED_OPS[@module_name]?.try(&.includes?(operation_name)) || false
  end

  # Emits the per-Client endpoint-discovery cache and the
  # `build_endpoint_discovery_middleware` helper. The cache is per Client, not
  # per class: clients with different region or endpoint config must not share
  # discovered hosts.
  private def emit_endpoint_discovery_state(io : IO) : Nil
    op = @endpoint_discovery_op.not_nil!
    io << "    # Per-Client endpoint-discovery cache; set before `super` in `initialize`.\n"
    io << "    @endpoint_discovery_cache : ::AWS::EndpointDiscovery::Cache\n\n"
    io << "    # Exposed for specs.\n"
    io << "    def endpoint_discovery_cache : ::AWS::EndpointDiscovery::Cache\n"
    io << "      @endpoint_discovery_cache\n"
    io << "    end\n\n"
    io << "    # The fetcher calls `#{op.underscore}` on this Client, through the same pipeline.\n"
    io << "    private def build_endpoint_discovery_middleware(config : ::AWS::Config) : ::AWS::EndpointDiscoveryMiddleware\n"
    io << "      ::AWS::EndpointDiscoveryMiddleware.new(\n"
    io << "        @endpoint_discovery_cache,\n"
    io << "        ->{\n"
    io << "          response = #{op.underscore}(#{op}Request.new)\n"
    io << "          endpoints = response.endpoints || ::Array(::AWS::#{@module_name}::Endpoint).new\n"
    io << "          endpoints.map do |e|\n"
    io << "            ::AWS::EndpointDiscovery::DiscoveredEndpoint.new(\n"
    io << "              e.address.not_nil!,\n"
    # A zero or missing `CachePeriodInMinutes` (the struct defaults it to 0)
    # gets AWS's documented 60-minute default.
    io << "              (e.cache_period_in_minutes.try(&.to_i).try { |v| v > 0 ? v : nil } || 60).minutes,\n"
    io << "            )\n"
    io << "          end\n"
    io << "        },\n"
    io << "        discovery_operation: #{op.inspect},\n"
    io << "      )\n"
    io << "    end\n\n"
  end

  # Smithy RPC v2 CBOR client: the awsJson client's shape over the
  # `CborClient` runtime. Every operation is a `cbor_operation`
  # declaration; event streams and endpoint discovery aren't supported
  # on this protocol yet, and their operations are left out.
  private def write_cbor_client(io : IO) : Nil
    raise "RPC v2 CBOR service #{@module_name} uses endpoint discovery, which the CBOR client doesn't support" if endpoint_discovery?
    io << "require \"../core/clients/cbor\"\n"
    io << "require \"../core/errors\"\n"
    io << "require \"./service_error\"\n\n"
    io << "module AWS::#{@module_name}\n"
    io << "  class Client\n"
    io << "    include CborClient\n\n"
    io << "    def initialize(config = Config.default)\n"
    io << "      super(#{@target_prefix.to_s.inspect}, #{@endpoint_prefix.to_s.inspect}, config"
    io << signing_kwarg
    io << ", query_compatible: true" if aws_query_compatible?
    io << sdk_kwargs
    io << ")\n"
    io << "    end\n\n"

    emittable_operations = @operations.reject do |operation_name, operation|
      skip = JSONClient.cbor_left_out?(operation)
      STDERR.puts "[codegen] note: #{@module_name}.#{operation_name} left out: event streams over RPC v2 CBOR aren't supported yet" if skip
      skip
    end
    TraitKwargs.emit_checksum_constants(io, emittable_operations)
    TraitKwargs.emit_retry_constants(io, emittable_operations)
    emittable_operations.each do |operation_name, operation|
      output_type = operation.return_expression.empty? ? nil : Render.qualify_in_module(operation.return_type, @module_name)
      Doc.emit_docs_with_deprecation(io, operation.deprecated, operation.documentation, indent: "    ")
      io << "    cbor_operation " << operation_name.underscore << ", " << operation_name.inspect << ", "
      io << (operation.unit_input? ? "nil" : Render.qualify_in_module(operation.input_type, @module_name)) << ", "
      io << (output_type || "nil")
      io << ", return_type: " << operation.return_type if output_type.nil?
      ClientWriterShared.emit_operation_macro_kwargs(io, operation, trait_kwargs(operation_name, operation), @module_name)
      io << "\n\n"
    end
    ClientWriterShared.emit_footer(io, emittable_operations)
  end

  # RPC v2 CBOR operations the client leaves out: event streams in
  # either direction aren't supported on this protocol yet. The
  # compile-check writer skips the same operations.
  def self.cbor_left_out?(operation) : Bool
    !operation.event_stream_output.nil? || operation.bidirectional? || operation.event_stream_input?
  end

  # The `json_operation` macro call for an operation on the common
  # path, or nil when its response decoding doesn't match what the
  # macro emits (the caller then writes the method out in full).
  private def json_operation_call(operation_name : String, operation) : String?
    output_type = nil
    unless operation.return_expression.empty?
      output_type = Render.qualify_in_module(operation.return_type, @module_name)
      expected = "#{operation.return_type}.from_json(body.empty? ? \"{}\" : body).tap(&.correct_required_defaults!)"
      return unless operation.return_expression == expected
    end
    String.build do |io|
      io << "    json_operation " << operation_name.underscore << ", " << operation_name.inspect << ", "
      io << (operation.unit_input? ? "nil" : Render.qualify_in_module(operation.input_type, @module_name)) << ", "
      io << (output_type || "nil")
      io << ", return_type: " << operation.return_type if output_type.nil?
      ClientWriterShared.emit_operation_macro_kwargs(io, operation, trait_kwargs(operation_name, operation), @module_name)
    end
  end

  private def trait_kwargs(operation_name, operation) : Array(String)
    # awsJson and awsQuery don't support `@streaming` body members.
    TraitKwargs.build(operation_name, operation, include_streaming: false)
  end

  # AwsJson event-stream output operation. Differs from restJson1's in that
  # the request is a POST to `/` with an `X-Amz-Target` header, and the
  # non-streaming output members come from the `initial-response` frame's
  # JSON payload (awsJson has no HTTP bindings).
  private def emit_event_stream_operation(io : IO, operation_name : String, operation)
    info = operation.event_stream_output.not_nil!
    response_type = Render.qualify_in_module(operation.return_type, @module_name)
    method_args = operation.unit_input? ? "" : "input : #{operation.input_type}"
    params = operation.unit_input? ? "" : "#{method_args}, "
    # awsJson Unit-input ops send `{}`, not an empty body.
    body_expr = operation.unit_input? ? %("{}") : "input.to_json"

    Doc.emit_docs_with_deprecation(io, operation.deprecated, operation.documentation, indent: "    ")
    io << "    def " << operation_name.underscore << "(" << params << "&__user_block : " << response_type << " ->) : Nil\n"
    ClientWriterShared.emit_validate_input(io, operation)
    # `for_stream_exec: true` skips buffered response-checksum validation:
    # the body is consumed frame by frame.
    traits_args = TraitKwargs.build(operation_name, operation, include_streaming: false, for_stream_exec: true)
    traits_str = "AWS::Middleware::OperationTraits.new(#{traits_args.join(", ")})"
    io << "      stream_exec(" << operation_name.inspect << ", " << body_expr
    io << ", traits: " << traits_str
    ClientWriterShared.emit_endpoint_params_arg(io, operation, module_name: @module_name)
    ClientWriterShared.emit_host_prefix_arg(io, operation)
    io << ") do |__response|\n"
    io << "        if __response.success?\n"
    fq_union = emit_event_decoders(io, info)
    # WebMock-stubbed responses only populate `body`.
    io << "          __body_io = __response.body_io? || ::IO::Memory.new(__response.body || \"\")\n"
    io << "          __decoder = ::AWS::Core::EventStream::Decoder.new(__body_io)\n"
    # Raises `MalformedEventStreamFrameError` without an `initial-response`
    # frame; an exception frame raises the modeled exception.
    io << "          __initial = ::AWS::Core::EventStream.read_initial_response!(__decoder, __on_exception)\n"
    io << "          __stream = ::AWS::Core::EventStream::EventStream(" << fq_union << ").new(__decoder, __on_event, __on_exception)\n"
    io << "          __user_block.call(" << response_type << ".from_awsjson_event_stream_response(__response, __initial, __stream))\n"
    io << "        else\n"
    io << "          __err_body = __response.body_io?.try(&.gets_to_end) || \"\"\n"
    ClientWriterShared.emit_json_error_dispatch(io, operation, "__response", "__err_body", "          ")
    io << "        end\n"
    io << "      end\n"
    io << "    end\n\n"
    ClientWriterShared.emit_kwargs_overload(io, operation_name, operation, @module_name, with_block: true)
  end
end
