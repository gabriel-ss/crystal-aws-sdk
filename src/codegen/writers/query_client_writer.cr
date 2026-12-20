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
      # awsQuery wraps output in `<OpResponse>`/`<OpResult>`; ec2Query drops
      # the inner `Result` wrapper, hence `ec2: true`.
      Doc.emit_docs_with_deprecation(io, operation.deprecated, operation.documentation, indent: "    ")
      io << "    query_operation " << operation_name.underscore << ", " << operation_name.inspect << ", "
      io << (operation.unit_input? ? "nil" : Render.qualify_in_module(operation.input_type, @module_name)) << ", "
      if operation.return_type == "Nil"
        io << "nil, return_type: Nil"
      else
        io << Render.qualify_in_module(operation.return_type, @module_name)
      end
      io << ", ec2: true" if ec2_query?
      ClientWriterShared.emit_operation_macro_kwargs(io, operation, trait_kwargs(operation_name, operation), @module_name)
      io << "\n\n"
    end

    ClientWriterShared.emit_footer(io, @operations)
  end

  private def trait_kwargs(operation_name, operation) : Array(String)
    TraitKwargs.build(operation_name, operation, include_streaming: false)
  end
end
