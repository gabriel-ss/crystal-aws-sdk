class AWS::Codegen::Render::ServiceErrorWriter
  getter module_name : String, protocol : ServiceAPI::Shape::Service::Protocol

  def initialize(@module_name : String, @protocol : ServiceAPI::Shape::Service::Protocol)
  end

  # The catch-all `ServiceError` lives in its own file so modeled error
  # wrappers (`class FooException < ServiceError`) compile regardless of load order.
  def to_s(io : IO) : Nil
    io << "require \"../core/errors\"\n"
    io << "require \"../core/codecs/restxml_error_dispatch\"\n" if @protocol.rest_xml?
    io << "require \"../core/codecs/cbor_errors\"\n" if @protocol.rpc_v2_cbor?
    # Error code: `X-Amzn-Errortype` header, then the body's `__type`/`code`.
    io << "require \"../core/codecs/error_code_extractor\"\n" unless @protocol.aws_query? || @protocol.ec2_query? || @protocol.rest_xml? || @protocol.rpc_v2_cbor?
    # `JsonErrorMessage.extract` backfills modeled message fields from the
    # generic `message` / `Message` / `errorMessage` aliases.
    io << "require \"../core/codecs/json_error_message\"\n" unless @protocol.aws_query? || @protocol.ec2_query? || @protocol.rest_xml? || @protocol.rpc_v2_cbor?
    io << "\n"
    io << "module AWS::" << @module_name << "\n"
    io << "  # Catch-all for any error not explicitly modeled in the Smithy spec\n"
    io << "  # of the calling operation. Subclassed by every modeled error so\n"
    io << "  # callers can rescue at either granularity.\n"
    io << "  class ServiceError < AWS::ServiceError\n"

    if @protocol.aws_query? || @protocol.ec2_query?
      io << "    def self.from_envelope(env : AWS::QueryClient::ErrorEnvelope, status_code : ::Int32, raw_body : ::String? = nil) : self\n"
      io << "      message = env.message || \"HTTP \#{status_code}\"\n"
      io << "      new(message,\n"
      io << "        aws_error_code: env.code,\n"
      io << "        aws_error_type: env.type,\n"
      io << "        aws_request_id: env.request_id,\n"
      io << "        http_status_code: status_code,\n"
      io << "        raw_body: raw_body,\n"
      io << "      )\n"
      io << "    end\n"
    elsif @protocol.rpc_v2_cbor?
      # Code from the body's `__type` (or the query-compatible header);
      # the HTTP status stands in when the body isn't a CBOR map.
      io << "    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self\n"
      io << "      message = ::AWS::Core::CBOR.error_fields(body)[:message]\n"
      io << "      message ||= \"HTTP \#{response.status_code} \#{response.status.description}\"\n"
      io << "      new(message,\n"
      io << "        aws_error_code: ::AWS::Core::CBOR.error_code(response, body),\n"
      io << "        aws_request_id: response.headers[\"x-amzn-requestid\"]? || response.headers[\"x-amz-request-id\"]?,\n"
      io << "        http_status_code: response.status_code,\n"
      io << "        raw_body: body,\n"
      io << "      )\n"
      io << "    end\n"
    elsif @protocol.rest_xml?
      # Reads `<Code>` / `<Message>` from `<Error>` or `<ErrorResponse><Error>`,
      # falling back to the HTTP status when the body isn't an error envelope.
      # `x-amz-id-2` is S3's extended request id.
      io << "    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self\n"
      io << "      code = AWS::Core::RestXmlErrorDispatch.code_from(body)\n"
      io << "      message = AWS::Core::RestXmlErrorDispatch.message_from(body)\n"
      io << "      message ||= \"HTTP \#{response.status_code} \#{response.status.description}\"\n"
      # Some restXml services carry the request id only in the body's `<RequestId>`.
      io << "      new(message,\n"
      io << "        aws_error_code: code,\n"
      io << "        aws_request_id: response.headers[\"x-amz-request-id\"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),\n"
      io << "        aws_extended_request_id: response.headers[\"x-amz-id-2\"]?,\n"
      io << "        http_status_code: response.status_code,\n"
      io << "        raw_body: body,\n"
      io << "      )\n"
      io << "    end\n"
    else
      io << "    def self.from_json(pull : ::JSON::PullParser) : self\n"
      io << "      message = nil\n"
      io << "      pull.read_object do |key|\n"
      io << "        if key.in?({\"message\", \"Message\"})\n"
      io << "          message = String.new(pull)\n"
      io << "        else\n"
      io << "          pull.skip\n"
      io << "        end\n"
      io << "      end\n"
      io << "      new(message)\n"
      io << "    end\n\n"

      # Falls back to the HTTP status when the body isn't a JSON object
      # (proxy HTML, empty 5xx) so a parse error doesn't mask the real failure.
      io << "    def self.from_response(response : ::HTTP::Client::Response, body : String) : self\n"
      # Reads all three message aliases (`message` / `Message` / `errorMessage`);
      # IVSRealTime, for one, sends `errorMessage`.
      io << "      message = ::AWS::Core::JsonErrorMessage.extract(body, modeled_key: \"message\")\n"
      io << "      message ||= \"HTTP \#{response.status_code} \#{response.status.description}\"\n"
      # `X-Amzn-Errortype` header first, then `__type` / `code` in the body.
      io << "      new(message,\n"
      io << "        aws_error_code: AWS::Core::ErrorCodeExtractor.from_response(response, body),\n"
      # Some services send `x-amz-request-id` instead of `x-amzn-requestid`.
      io << "        aws_request_id: response.headers[\"x-amzn-requestid\"]? || response.headers[\"x-amz-request-id\"]?,\n"
      io << "        http_status_code: response.status_code,\n"
      io << "        raw_body: body,\n"
      io << "      )\n"
      io << "    end\n"
    end

    io << "  end\n"
    io << "end\n"
  end
end
