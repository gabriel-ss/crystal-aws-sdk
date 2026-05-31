class AWS::Codegen::Render::QueryClient
  def to_s(io : IO) : Nil
    io << <<-CR
      require "../core/clients/query"
      require "../core/codecs/http_field"
      require "../core/codecs/query"
      require "../core/codecs/xml_cursor"
      require "../core/errors"
      require "./service_error"

      module AWS::#{@module_name}
        class Client
          include QueryClient

          def initialize(config = Config.default)
            super(#{@endpoint_prefix.to_s.inspect}, #{@service_version.to_s.inspect}, config#{signing_kwarg}#{sdk_kwargs})
          end


      CR

    TraitKwargs.emit_checksum_constants(io, @operations)
    TraitKwargs.emit_retry_constants(io, @operations)

    @operations.each do |operation_name, operation|
      method_args = operation.unit_input? ? "" : "input : #{operation.input_type}"
      Doc.emit_docs_with_deprecation(io, operation.deprecated, operation.documentation, indent: "    ")
      io << "    def " << operation_name.underscore << "(" << method_args << ") : " << operation.return_type << "\n"
      ClientWriterShared.emit_validate_input(io, operation)
      io << "      params = URI::Params.new\n"
      io << "      AWS::Core::QueryEncoder.encode(input, params, %w[])\n" unless operation.unit_input?
      io << "      response = exec(" << operation_name.inspect << ", params"
      ClientWriterShared.emit_traits_args(io, trait_kwargs(operation_name, operation))
      ClientWriterShared.emit_endpoint_params_arg(io, operation, module_name: @module_name)
      ClientWriterShared.emit_host_prefix_arg(io, operation)
      io << ")\n"
      io << "      body = response.body\n\n"
      io << "      unless response.success?\n"
      emit_error_dispatch(io, operation)
      io << "      end\n"
      # A Unit output has no result element to parse.
      if operation.return_type != "Nil"
        # awsQuery wraps output in `<OpResponse>`/`<OpResult>`; ec2Query drops
        # the inner `Result` wrapper.
        result_node = operation_name + (ec2_query? ? "Response" : "Result")
        io << "\n      parse_response(body, " << operation.return_type << ", " << result_node.inspect << ").tap(&.correct_required_defaults!)\n"
      end
      io << "    end\n\n"
      ClientWriterShared.emit_kwargs_overload(io, operation_name, operation, @module_name)
      ClientWriterShared.emit_query_request_parts_helper(io, operation_name, operation, @module_name)
    end

    ClientWriterShared.emit_footer(io, @operations)
  end

  # The two protocols wrap `<Error>` differently, so each has its own parser.
  private def emit_error_dispatch(io : IO, operation) : Nil
    parser = ec2_query? ? "parse_ec2_error_envelope" : "parse_error_envelope"
    io << "        err = AWS::QueryClient." << parser << "(body)\n"
    errors = operation.errors
    if errors.nil? || errors.empty?
      io << "        raise ServiceError.from_envelope(err, response.status_code, body)\n"
      return
    end
    io << "        case err.code\n"
    errors.each do |error|
      io << "        when " << error.wire_codes.map(&.inspect).join(", ") << " then raise " << error.crystal_type << ".from_response(body, err, response.status_code)\n"
    end
    io << "        else raise ServiceError.from_envelope(err, response.status_code, body)\n"
    io << "        end\n"
  end

  private def trait_kwargs(operation_name, operation) : Array(String)
    TraitKwargs.build(operation_name, operation, include_streaming: false)
  end
end
