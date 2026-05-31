# Emits `<op>_pages` / `<op>_each_item` for `@paginated` operations and
# `wait_until_<name>` for `@waitable` operations into an already-open
# `class Client` (4-space indent).
module AWS::Codegen::Render::ClientHelpers
  def self.emit(io : IO, operations : Hash(String, AWS::Codegen::Render::Operation)) : Nil
    emit_paginators(io, operations)
    emit_waiters(io, operations)
  end

  private def self.emit_paginators(io : IO, operations) : Nil
    operations.each do |operation_name, operation|
      info = operation.paginated
      next if info.nil?
      op_underscore = operation_name.underscore
      pages_return = "::Iterator(#{operation.return_type})"
      io << "\n    def " << op_underscore << "_pages(input : " << operation.input_type << ") : " << pages_return << "\n"
      io << "      Paginators::" << operation_name << ".new(self, input)\n"
      io << "    end\n"
      # Kwargs form: `client.list_objects_v2_pages(bucket: "b")`.
      io << "    define_kwargs_overload(:" << op_underscore << "_pages, " << operation.input_type << ", " << pages_return << ")\n"

      if (items_property = info.items_property) && (items_type = info.items_element_type)
        each_item_return = "::Iterator(#{items_type})"
        io << "\n    def " << op_underscore << "_each_item(input : " << operation.input_type << ") : " << each_item_return << "\n"
        io << "      " << op_underscore << "_pages(input).flat_map do |page|\n"
        # `items_property` is the full accessor chain (`items?` or `a?.try(&.b?)`).
        io << "        page." << items_property << " || ::Array(" << items_type << "?).new\n"
        io << "      end.compact_map(&.itself)\n"
        # `compact_map` drops nils from `@sparse` lists so `Iterator(T)` holds;
        # the fallback Array is `T?` so the `||` types for sparse lists too.
        io << "    end\n"
        io << "    define_kwargs_overload(:" << op_underscore << "_each_item, " << operation.input_type << ", " << each_item_return << ")\n"
      end
    end
  end

  private def self.emit_waiters(io : IO, operations) : Nil
    operations.each do |operation_name, operation|
      next if operation.waiters.empty?
      # Streaming-output ops have no buffered output to inspect.
      next if operation.streaming_output?
      operation.waiters.each do |waiter|
        emit_waiter(io, operation_name, operation, waiter)
      end
    end
  end

  private def self.emit_waiter(io : IO, operation_name : String, operation, waiter) : Nil
    op_method = operation_name.underscore
    input_arg = operation.unit_input? ? "" : "input : #{operation.input_type}"
    op_call = operation.unit_input? ? op_method : "#{op_method}(input)"
    sig_args = [] of String
    sig_args << input_arg unless input_arg.empty?
    sig_args << "max_attempts : ::Int32 = ::Int32::MAX"
    # `max_wait` is a required keyword with no default: waiter durations
    # range from seconds to tens of minutes, so the caller picks the
    # budget (Go's SDK also requires it). `max_attempts` defaults to
    # unbounded so `max_wait` is the only loop bound, as in the Smithy
    # waiter algorithm.
    sig_args << "*"
    sig_args << "max_wait : ::Time::Span"

    # The return type follows how success acceptors match:
    # - all via `errorType` / `success: false` (wait-for-absence): `Nil`.
    # - all via output / `success: true` (wait-for-presence): the response.
    # - mixed (e.g. ELBv2 `TargetDeregistered`): `T?`, since `__output` is
    #   nil when an errorType acceptor fired.
    success_acceptors = waiter.acceptors.select { |a| a.state == "success" }
    success_via_error = success_acceptors.any? do |a|
      a.kind.error_type? || (a.kind.success? && a.success == false)
    end
    success_via_output = success_acceptors.any? do |a|
      a.kind.output? || (a.kind.success? && a.success == true)
    end
    # Unit-output operations always leave `__output` nil, so they never
    # take the `__output.not_nil!` branch.
    unit_output = operation.return_type == "::Nil"

    if success_acceptors.empty?
      # The success branch is unreachable but still needs a value.
      return_type = "::Nil"
      success_branch_value = "nil"
    elsif success_via_error && !success_via_output
      return_type = "::Nil"
      success_branch_value = "nil"
    elsif success_via_output && !success_via_error
      if unit_output
        return_type = "::Nil"
        success_branch_value = "nil"
      else
        return_type = operation.return_type
        success_branch_value = "__output.not_nil!"
      end
    else
      return_type = unit_output ? "::Nil" : "#{operation.return_type}?"
      success_branch_value = "__output"
    end

    io << "\n"
    io << AWS::Codegen::Render::Doc.format(waiter.documentation, indent: "    ")
    io << "    def " << waiter.method_name << "(" << sig_args.join(", ") << ") : " << return_type << "\n"
    # `.as(return_type)` drops the `Waiters::State` arm from `poll`'s type;
    # `poll` only returns the success-branch value.
    io << "      AWS::Waiters.poll(\n"
    io << "        waiter_name: " << waiter.name.inspect << ",\n"
    io << "        max_attempts: max_attempts,\n"
    io << "        max_wait: max_wait,\n"
    io << "        min_delay: " << waiter.min_delay_seconds << ".seconds,\n"
    io << "        max_delay: " << waiter.max_delay_seconds << ".seconds,\n"
    io << "      ) do\n"
    io << "        __output : " << operation.return_type << "? = nil\n"
    io << "        __error_code : ::String? = nil\n"
    # `__error_ex` becomes `WaiterFailed#cause` on failure/unmatched-error paths.
    io << "        __error_ex : ::AWS::ServiceError? = nil\n"
    io << "        __succeeded = false\n"
    io << "        begin\n"
    io << "          __output = " << op_call << "\n"
    io << "          __succeeded = true\n"
    io << "        rescue ex : ::AWS::Waiters::WaiterFailed\n"
    io << "          raise ex\n"
    io << "        rescue ex : ::AWS::ServiceError\n"
    # Code-less errors (S3 HeadBucket 404) fall back to the class name,
    # which matches the Smithy shape name `errorType` acceptors use.
    io << "          __error_code = ex.aws_error_code || ex.class.name.split(\"::\").last\n"
    io << "          __error_ex = ex\n"
    io << "        end\n\n"

    io << "        __matched_state : ::String? = nil\n"
    waiter.acceptors.each do |acceptor|
      predicate = acceptor_predicate(acceptor)
      if predicate.nil?
        # `Unsupported` acceptor (an `inputOutput` matcher or a JMESPath
        # shape `WaiterPath` can't compile): dropped, with a warning, since
        # the waiter can never reach that state.
        AWS::Codegen.warn(
          "Waiter #{waiter.name.inspect} (operation #{operation_name.inspect}, state #{acceptor.state.inspect}): " \
          "acceptor compiled to Unsupported and was dropped — waiter cannot transition to this state. " \
          "Extend `src/codegen/render/waiter_path.cr` with the missing AST branch, or model the matcher differently."
        )
        next
      end
      io << "        if __matched_state.nil? && (" << predicate << ")\n"
      io << "          __matched_state = " << acceptor.state.inspect << "\n"
      io << "        end\n"
    end

    # No acceptor matched: an operation error is terminal (Smithy waiters
    # workflow step 4), raised as `WaiterUnmatchedError` for `poll` to wrap;
    # a successful response retries.
    io << "\n        case __matched_state\n"
    io << "        when \"success\" then " << success_branch_value << "\n"
    # `__error_ex` is nil when an output acceptor matched.
    io << "        when \"failure\" then ::AWS::Waiters::Failure.new(cause: __error_ex)\n"
    io << "        when \"retry\"   then ::AWS::Waiters::State::Retry\n"
    io << "        else\n"
    io << "          if !__succeeded && (__err = __error_ex)\n"
    io << "            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)\n"
    io << "          else\n"
    io << "            ::AWS::Waiters::State::Retry\n"
    io << "          end\n"
    io << "        end\n"
    io << "      end.as(" << return_type << ")\n"
    io << "    end\n"

    # Kwargs form: `wait_until_x(bucket: "b", max_wait: 5.minutes)`.
    unless operation.unit_input?
      io << "    define_kwargs_overload_for_waiter(:" << waiter.method_name << ", " << operation.input_type << ", " << return_type << ")\n"
    end
  end

  # Renders an acceptor's predicate, or nil for an `Unsupported` acceptor
  # (the caller warns and drops it).
  private def self.acceptor_predicate(acceptor) : String?
    case acceptor.kind
    in AWS::Codegen::Render::CompiledAcceptor::Kind::Success
      acceptor.success ? "__succeeded" : "!__succeeded"
    in AWS::Codegen::Render::CompiledAcceptor::Kind::ErrorType
      aliases = acceptor.error_type_aliases.not_nil!
      if aliases.size == 1
        "(!__succeeded && __error_code == #{aliases.first.inspect})"
      else
        code_checks = aliases.map { |c| "__error_code == #{c.inspect}" }.join(" || ")
        "(!__succeeded && (#{code_checks}))"
      end
    in AWS::Codegen::Render::CompiledAcceptor::Kind::Output
      # `output_predicate` was compiled with `receiver: "__o"`.
      "(__succeeded && (__o = __output) && (#{acceptor.output_predicate.not_nil!}))"
    in AWS::Codegen::Render::CompiledAcceptor::Kind::Unsupported
      nil
    end
  end
end
