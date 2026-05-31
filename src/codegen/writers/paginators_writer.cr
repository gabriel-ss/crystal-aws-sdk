class AWS::Codegen::Render::Paginators
  getter module_name : String, operations : Hash(String, Operation)

  def initialize(@module_name : String, @operations : Hash(String, Operation))
  end

  # One Paginator class per `@paginated` operation. It loops until the output
  # token is nil or empty, feeding it back into the input token.
  # https://smithy.io/2.0/spec/behavior-traits.html#smithy-api-paginated-trait
  def to_s(io : IO) : Nil
    io << "module AWS::" << @module_name << "::Paginators\n"

    paginated_ops = @operations.select { |_, op| !op.paginated.nil? }
    paginated_ops.each_with_index do |(op_name, operation), index|
      io << "\n" if index > 0
      write_paginator(io, op_name, operation, operation.paginated.not_nil!)
    end

    io << "end\n"

    # Reopen each paginated input struct to add the token setter, once per field.
    emit_input_token_setters(io, paginated_ops)
  end

  private def emit_input_token_setters(io : IO, paginated_ops) : Nil
    seen = Set(String).new
    paginated_ops.each do |_op_name, operation|
      info = operation.paginated.not_nil!
      input_type = operation.input_type
      # Dedupe on the raw ivar name.
      key = "#{input_type}::#{info.input_token_ivar}"
      next if seen.includes?(key)
      seen << key

      # A plain `def <ivar>=`, not `setter`: `setter` re-declares the ivar and
      # masks its `@[JSON::Field]` annotation (wire key, converter). It targets the
      # raw ivar name, since an accessor alias like `hash_v` is not the ivar.
      io << "\nclass AWS::" << @module_name << "::" << input_type << "\n"
      io << "  # Paginator-only setter for the `inputToken` field.\n"
      io << "  def " << info.input_token_ivar << "=(value : " << info.input_token_type << "?)\n"
      io << "    @" << info.input_token_ivar << " = value\n"
      io << "  end\n"
      io << "end\n"
    end
  end

  private def write_paginator(io : IO, op_name : String, operation : Operation, info : PaginatedInfo)
    output_type = operation.return_type

    io << "  class " << op_name << "\n"
    io << "    include ::Iterator(::AWS::" << @module_name << "::" << output_type << ")\n\n"
    # Explicit type: the compiler doesn't reliably infer it from `input.dup`.
    io << "    @input : ::AWS::" << @module_name << "::" << operation.input_type << "\n\n"
    io << "    def initialize(@client : ::AWS::" << @module_name << "::Client, input : ::AWS::" << @module_name << "::" << operation.input_type << ")\n"
    # `dup`: iteration mutates the token field and must not touch the caller's request.
    io << "      @input = input.dup\n"
    io << "      @done = false\n"
    io << "    end\n\n"
    io << "    def next\n"
    io << "      return stop if @done\n"
    # Stop when the service echoes the token we sent (CloudWatch Logs
    # `GetLogEvents` does this at end of stream); otherwise the iterator loops forever.
    io << "      previous_token = @input." << info.input_token_property << "\n"
    io << "      output = @client." << op_name.underscore << "(@input)\n"
    # Nil-safe accessor chain; dotted paths go through `.try(&.…)`.
    io << "      next_token = output." << info.output_token_property << "\n"
    # Some services return a token on the final page (S3 ListParts echoes
    # `NextPartNumberMarker`), so `IsTruncated` wins when the shape has it.
    # `responds_to?` folds away for shapes without the field.
    io << "      if output.responds_to?(:is_truncated) && output.is_truncated == false\n"
    io << "        @done = true\n"
    io << "      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token\n"
    io << "        @done = true\n"
    io << "      else\n"
    # Writes the raw ivar: the accessor form (e.g. `hash_v`) is not the ivar.
    io << "        @input." << info.input_token_ivar << " = next_token\n"
    io << "      end\n"
    io << "      output\n"
    io << "    end\n"
    io << "  end\n"
  end
end
