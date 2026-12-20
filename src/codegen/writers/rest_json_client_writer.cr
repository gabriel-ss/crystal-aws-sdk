class AWS::Codegen::Render::RestJSONClient
  def to_s(io : IO) : Nil
    extra_requires = String.build do |reqs|
      reqs << %(require "../core/middleware/glacier"\n) if @module_name == "Glacier"
      reqs << %(require "../core/middleware/apigateway_accept"\n) if @module_name == "APIGateway"
    end
    customization_kwarg = if @module_name == "Glacier"
                            ", service_middlewares: [AWS::GlacierMiddleware.new] of AWS::Middleware::Base"
                          elsif @module_name == "APIGateway"
                            ", service_middlewares: [AWS::ApiGatewayAcceptMiddleware.new] of AWS::Middleware::Base"
                          else
                            ""
                          end
    io << <<-CR
      require "../core/clients/rest_json"
      require "../core/codecs/http_field"
      require "../core/errors"
      #{extra_requires}require "./service_error"

      module AWS::#{@module_name}
        class Client
          include RestJSONClient

          def initialize(config = Config.default)
            super(#{@endpoint_prefix.to_s.inspect}, config#{signing_kwarg}#{customization_kwarg}#{sdk_kwargs})
          end


      CR

    # Bidirectional event-stream ops need HTTP/2, which `HTTP::Client`
    # lacks. They are not generated, so calling one is a compile error.
    emittable_operations = @operations.reject { |_, operation| operation.bidirectional? }

    emit_operations(io, emittable_operations)
  end

  # The `rest_operation` macro call for a buffered operation whose
  # response decoding matches what the macro emits, else nil.
  private def rest_operation_call(operation_name : String, operation) : String?
    output_type = nil
    decode = "json"
    unless operation.return_expression.empty?
      output_type = Render.qualify_in_module(operation.return_type, @module_name)
      case operation.return_expression
      when "#{operation.return_type}.from_json(body.empty? ? \"{}\" : body).tap(&.correct_required_defaults!)"
        decode = "json"
      when "#{operation.return_type}.from_response(response).tap(&.correct_required_defaults!)"
        decode = "response"
      else
        return
      end
    end
    String.build do |io|
      io << "    rest_operation " << operation_name.underscore << ", " << operation_name.inspect << ", "
      io << (operation.unit_input? ? "nil" : Render.qualify_in_module(operation.input_type, @module_name)) << ", "
      io << (output_type || "nil") << ", " << operation.http_method.inspect << ", " << operation.request_uri.inspect
      io << ", return_type: " << operation.return_type if output_type.nil?
      if operation.has_uri_labels?
        if Structure.new(@renderer, operation.input_shape_id).dsl_form?
          io << ", path_shape: " << operation.input_shape_short_name.inspect
        else
          io << ",\n      path: " << operation.path_expression
        end
      end
      io << ", decode: :response" if decode == "response"
      io << ",\n      body: " << operation.body_expression unless operation.body_expression == "nil"
      io << ", content_type: " << operation.content_type.inspect if operation.content_type
      ClientWriterShared.emit_operation_macro_kwargs(io, operation, trait_kwargs(operation_name, operation), @module_name)
    end
  end

  private def emit_error_dispatch(io, operation, response, body, indent)
    ClientWriterShared.emit_json_error_dispatch(io, operation, response, body, indent)
  end
end
