# Emits the `OPERATIONS` constant on each generated `Client`: the list the
# testing macros walk to emit `stub_<op>` / `<op>_calls` and the presigner
# walks to emit `presign_<op>`. Each element:
#
#   {name: :<op_snake>, input: <InputClass | ::Nil>, output: <OutputClass>,
#    kind: :unit_input | :request | :streaming | :event_stream}
#
# A Tuple, not an Array, so each row keeps its own precise types.
module AWS::Codegen::Render::ClientOperationsManifest
  def self.emit(io : IO, operations : Hash(String, AWS::Codegen::Render::Operation)) : Nil
    # No emittable operations (e.g. SageMakerRuntimeHTTP2, whose only op is
    # bidirectional): `{}` is not a valid empty Tuple, so emit a typed empty
    # Array, which macro `for` loops also accept.
    if operations.empty?
      io << "    OPERATIONS = [] of ::NamedTuple(name: ::Symbol, input: ::Nil.class, output: ::Nil.class, kind: ::Symbol)\n"
      return
    end
    io << "    OPERATIONS = {\n"
    operations.each do |operation_name, operation|
      kind = if operation.event_stream_output
               "event_stream"
             elsif operation.streaming_output?
               "streaming"
             elsif operation.unit_input?
               "unit_input"
             else
               "request"
             end
      input_type = operation.unit_input? ? "::Nil" : operation.input_type
      # The response struct, also for event-stream ops (the stream is a
      # member of the response).
      output_type = operation.return_type
      io << "      {name: :" << operation_name.underscore
      io << ", input: " << input_type
      io << ", output: " << output_type
      io << ", kind: :" << kind
      # Ops whose request must carry a body checksum can't be presigned
      # (a URL has no body to hash); the presigner skips them, as Go does.
      if operation.http_checksum_required? || operation.request_checksum_required?
        io << ", presign_unsafe: true"
      end
      io << "},\n"
    end
    io << "    }\n"
  end
end
