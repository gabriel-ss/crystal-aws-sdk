class AWS::Codegen::Render::RestXMLClient
  def to_s(io : IO) : Nil
    s3_specific_require = s3? ? %(require "../core/middleware/s3_vhost"\nrequire "../core/middleware/s3_http_200_errors"\nrequire "../core/middleware/s3_express"\n) : ""
    route53_specific_require = route53? ? %(require "../customizations/route53/id_prefix_strip"\n) : ""
    io << <<-CR
      require "../core/clients/rest_xml"
      require "../core/codecs/http_field"
      require "../core/codecs/restxml_error_dispatch"
      require "../core/codecs/xml_writer"
      require "../core/codecs/xml_cursor"
      require "../core/errors"
      #{s3_specific_require}#{route53_specific_require}require "./service_error"

      module AWS::#{@module_name}
        class Client
          include RestXMLClient

      CR

    if s3?
      io << <<-CR
        # S3 Express session credentials, shared by all clients; keyed by
        # bucket and source credentials. Exposed so tests can clear it.
        @@s3_express_identity_cache = ::AWS::Auth::S3ExpressIdentityCache.new

        def self.s3_express_identity_cache : ::AWS::Auth::S3ExpressIdentityCache
          @@s3_express_identity_cache
        end

        def initialize(config = Config.default)
          # Service middlewares run before signing, in order: vhost moves
          # the bucket to the host, then S3 Express needs it there.
          # `S3Http200ErrorsMiddleware` runs inside the retry loop so a
          # 200-with-error is retried like a 500, as in Ruby's SDK.
          super(#{@endpoint_prefix.to_s.inspect}, config#{signing_kwarg},
            service_middlewares: [
              AWS::S3VhostMiddleware.new,
              AWS::S3ExpressMiddleware.new(@@s3_express_identity_cache),
            ] of AWS::Middleware::Base,
            retried_service_middlewares: [AWS::S3Http200ErrorsMiddleware.new] of AWS::Middleware::Base#{sdk_kwargs})
        end


        CR
    elsif route53?
      io << <<-CR
        def initialize(config = Config.default)
          # Strips the doubled prefix when a returned ID
          # (`/hostedzone/Z123`) is passed back into a path; runs before
          # signing.
          super(#{@endpoint_prefix.to_s.inspect}, config#{signing_kwarg},
            service_middlewares: [AWS::Route53IdPrefixStripMiddleware.new] of AWS::Middleware::Base#{sdk_kwargs})
        end


        CR
    else
      io << <<-CR
        def initialize(config = Config.default)
          super(#{@endpoint_prefix.to_s.inspect}, config#{signing_kwarg}#{sdk_kwargs})
        end


        CR
    end

    emit_operations(io, @operations)
  end

  private def emit_error_dispatch(io, operation, response, body, indent)
    errors = operation.errors
    fallback = "raise ServiceError.from_response(#{response}, #{body})"
    if errors.nil? || errors.empty?
      io << indent << fallback << "\n"
      return
    end

    # HEAD has no error body. When several errors share a status code,
    # only the first declared error can be distinguished.
    if operation.http_method == "HEAD"
      io << indent << "case " << response << ".status_code\n"
      errors.uniq(&.http_error_status).each do |error|
        io << indent << "when " << error.http_error_status << " then raise " << error.crystal_type << ".from_response(" << response << ", " << body << ")\n"
      end
    else
      io << indent << "case AWS::Core::RestXmlErrorDispatch.code_from(" << body << ")\n"
      errors.each do |error|
        io << indent << "when " << error.wire_codes.map(&.inspect).join(", ") << " then raise " << error.crystal_type << ".from_response(" << response << ", " << body << ")\n"
      end
    end
    io << indent << "else " << fallback << "\n"
    io << indent << "end\n"
  end

  private def s3? : Bool
    @endpoint_prefix == "s3"
  end

  private def route53? : Bool
    @endpoint_prefix == "route53"
  end
end
