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

  private def emit_error_dispatch(io, operation, response, body, indent)
    ClientWriterShared.emit_json_error_dispatch(io, operation, response, body, indent)
  end
end
