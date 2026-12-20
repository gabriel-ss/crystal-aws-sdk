# REST JSON and XML share request bindings, streaming overloads and
# presigning. Each protocol supplies its own error dispatch.
abstract class AWS::Codegen::Render::RestClient
  include EventStreamWriter

  private def emit_operations(io : IO, operations) : Nil
    TraitKwargs.emit_checksum_constants(io, operations)
    TraitKwargs.emit_retry_constants(io, operations)

    operations.each do |name, operation|
      Doc.emit_docs_with_deprecation(io, operation.deprecated, operation.documentation, indent: "    ")
      if info = operation.event_stream_output
        emit_streaming_operation(io, name, operation) do
          union = emit_event_decoders(io, info)
          output = Render.qualify_in_module(operation.return_type, @module_name)
          # WebMock may supply only the buffered body.
          io << "          __stream = ::AWS::Core::EventStream::EventStream(" << union << ").from_io((__response.body_io? || ::IO::Memory.new(__response.body || \"\")), __on_event, __on_exception)\n"
          io << "          __user_block.call(" << output << ".from_event_stream_response(__response, __stream))\n"
        end
      elsif operation.streaming_output?
        emit_streaming_operation(io, name, operation) do
          io << "          __user_block.call(" << operation.return_type << ".from_streaming_response(__response))\n"
        end
        emit_streaming_operation(io, name, operation, buffered: true) do
          emit_buffered_payload(io, operation)
        end
      elsif call = rest_operation_call(name, operation)
        # The macro also emits the request parts helper.
        io << call << "\n\n"
        next
      else
        emit_buffered_operation(io, name, operation)
      end
      ClientWriterShared.emit_request_parts_helper(io, name, operation, module_name: @module_name)
    end
    ClientWriterShared.emit_footer(io, operations)
  end

  # Only restJson1 has a macro form.
  private def rest_operation_call(operation_name : String, operation) : String?
    nil
  end

  private def trait_kwargs(name, operation, *, streaming = false) : Array(String)
    TraitKwargs.build(name, operation, include_streaming: true, for_stream_exec: streaming)
  end

  private def emit_method(io, name, operation, *, with_block = false) : Nil
    io << "    def " << name.underscore << "("
    unless operation.unit_input?
      io << "input : " << operation.input_type
      io << ", " if with_block
    end
    if with_block
      output = operation.event_stream_output ? Render.qualify_in_module(operation.return_type, @module_name) : operation.return_type
      io << "&__user_block : " << output << " ->) : Nil\n"
    else
      io << ") : " << operation.return_type << "\n"
    end
    ClientWriterShared.emit_validate_input(io, operation)
    io << "      path = " << operation.path_expression << "\n"
    io << "      headers = " << (operation.unit_input? ? "HTTP::Headers.new" : "input.make_headers") << "\n"
    io << "      body = " << operation.body_expression << "\n"
  end

  private def emit_exec_args(io, name, operation, *, streaming = false) : Nil
    io << operation.http_method.inspect << ", path, " << name.inspect
    io << ", headers, body, " << (operation.unit_input? ? "URI::Params.new" : "input.make_params")
    io << ", content_type: " << operation.content_type.inspect
    ClientWriterShared.emit_traits_args(io, trait_kwargs(name, operation, streaming: streaming))
    ClientWriterShared.emit_endpoint_params_arg(io, operation, module_name: @module_name)
    ClientWriterShared.emit_host_prefix_arg(io, operation)
  end

  private def emit_buffered_operation(io, name, operation) : Nil
    emit_method(io, name, operation)
    io << "      response = exec("
    emit_exec_args(io, name, operation)
    io << ")\n"
    io << "      body = response.body\n"
    io << "      return " << operation.return_expression << " if response.success?\n"
    emit_error_dispatch(io, operation, "response", "body", "      ")
    io << "    end\n\n"
    ClientWriterShared.emit_kwargs_overload(io, name, operation, @module_name)
  end

  # All streaming forms use stream_exec. Only the success path differs.
  private def emit_streaming_operation(io, name, operation, *, buffered = false, &) : Nil
    emit_method(io, name, operation, with_block: !buffered)
    io << "      __captured : " << operation.return_type << "? = nil\n" if buffered
    io << "      stream_exec("
    emit_exec_args(io, name, operation, streaming: true)
    io << ") do |__response|\n"
    io << "        if __response.success?\n"
    yield
    io << "        else\n"
    io << "          __err_body = __response.body_io?.try(&.gets_to_end) || \"\"\n"
    emit_error_dispatch(io, operation, "__response", "__err_body", "          ")
    io << "        end\n"
    io << "      end\n"
    io << "      __captured.not_nil!\n" if buffered
    io << "    end\n\n"
    ClientWriterShared.emit_kwargs_overload(io, name, operation, @module_name, with_block: !buffered)
  end

  # The no-block overload must copy the payload before the connection returns
  # to the pool. The modeled payload name varies (body, audio_stream, ...).
  private def emit_buffered_payload(io, operation) : Nil
    payload = operation.streaming_output_payload || "body"
    io << "          __resp = " << operation.return_type << ".from_streaming_response(__response)\n"
    io << "          if __body = __resp." << payload << "\n"
    io << "            __buf = ::IO::Memory.new\n"
    io << "            ::IO.copy(__body, __buf)\n"
    io << "            __buf.rewind\n"
    io << "            __resp." << payload << " = __buf\n"
    io << "          end\n"
    io << "          __captured = __resp\n"
  end
end
