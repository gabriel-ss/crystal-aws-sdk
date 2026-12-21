# JSON protocol bindings, response constructors and error wrapper.
class AWS::Codegen::Render::Structure
  private def json_dsl_eligible? : Bool
    return false if error? || has_event_stream_payload? || response_checksum_validating_output? || has_streaming_payload?
    return false if @shape_members.any?(&.event_stream_iterator?)
    @shape_members.all? { |m| !http_binding_kwargs(m).nil? }
  end

  # The `member` keyword describing where `member` travels on a REST
  # wire (`, http: {...}`, or "" when the body carries it), or nil for
  # a binding the shape runtime doesn't cover.
  private def http_binding_kwargs(member : AWS::Codegen::Render::ShapeMember) : String?
    return "" unless @protocol.rest_json1?
    args = [] of String
    if member.http_payload?
      kind = payload_kind(member)
      return if kind.nil?
      args << "location: :payload" << "payload: :#{kind}"
      if member.is_required?
        args << "payload_required: true"
        args << "member_name: #{member.name.inspect}" if {"structure", "union", "document"}.includes?(kind)
      end
      args << "union_module: #{"AWS::#{@module_name}::#{@renderer.canonicalize_name(member.target_name)}".inspect}" if kind == "union"
    elsif member.http_response_code?
      args << "location: :status"
    elsif header = member.http_header
      args << "location: :header" << "wire: #{header.inspect}"
      member.timestamp_format.try { |f| args << "format: #{f.inspect}" }
      if member.list?
        args << "list: true"
        member.list_member_timestamp_format.try { |f| args << "list_format: #{f.inspect}" }
      end
      args << "base64: true" if member.media_type
    elsif prefix = member.http_prefix_headers
      args << "location: :prefix_headers" << "wire: #{prefix.inspect}"
      args << "list_values: true" if member.prefix_headers_list_values?
    elsif query = member.http_query_param
      args << "location: :query" << "wire: #{query.inspect}"
      member.timestamp_format.try { |f| args << "format: #{f.inspect}" }
      if member.list?
        args << "list: true"
        member.list_member_timestamp_format.try { |f| args << "list_format: #{f.inspect}" }
      end
    elsif member.http_query_params?
      args << "location: :query_params"
      args << "list_values: true" if member.http_query_params_list_values?
    elsif member.http_uri_param?
      args << "location: :label" << "wire: #{member.name.inspect}"
      member.timestamp_format.try { |f| args << "format: #{f.inspect}" }
      args << %(label_default: "-") if @module_name == "Glacier" && member.name == "accountId"
    end
    args.empty? ? "" : ", http: {#{args.join(", ")}}"
  end

  private def payload_kind(member : AWS::Codegen::Render::ShapeMember) : String?
    case member.target_shape
    when AWS::Codegen::ServiceAPI::Shape::Blob       then member.streaming? ? "stream" : "blob"
    when AWS::Codegen::ServiceAPI::Shape::StringLike then "string"
    when AWS::Codegen::ServiceAPI::Shape::Enum       then "enum"
    when AWS::Codegen::ServiceAPI::Shape::Structure  then "structure"
    when AWS::Codegen::ServiceAPI::Shape::ShapeUnion then "union"
    when AWS::Codegen::ServiceAPI::Shape::Document   then "document"
    else
      case member.rendered_type
      when "::Bytes"         then "blob"
      when "::IO"            then "stream"
      when "::String"        then "string"
      when "::AWS::Document" then "document"
      end
    end
  end

  private def write_rest_json_methods(io : IO) : Nil
    # Event-stream responses use `from_event_stream_response` instead of
    # `from_response`, which would try to parse the binary stream. Output shapes
    # only: input shapes with an event stream (bidirectional streams) have no caller.
    if has_event_stream_payload? && output_reachable?
      write_from_event_stream_response(io)
    elsif has_response_metadata?
      write_from_response(io)
    end
    # For a `@streaming` `@httpPayload`, so `response.body_io` survives the dispatch.
    write_from_streaming_response(io) if has_streaming_payload?
  end

  # Expanded-form JSON error: payload struct plus exception wrapper.
  private def write_json_error_wrapper(io : IO)
    raise "RPC v2 CBOR error #{@shape_name} (#{@module_name}) needs the expanded form, which has no CBOR coding" if @protocol.rpc_v2_cbor?
    payload_name = "#{@shape_name}Payload"

    io << "module AWS::" << @module_name << "\n"

    write_error_payload(io, payload_name, @shape_members)
    emit_exception_wrapper_open(io, payload_name)

    io << "    def self.from_json(pull : ::JSON::PullParser) : self\n"
    io << "      new(" << payload_name << ".new(pull))\n"
    io << "    end\n\n"

    # Union parsing calls `Type.new(pull)`, and modeled errors can be union
    # members (CloudWatch Logs `SessionTimeoutException` in a live-tail stream).
    io << "    def self.new(pull : ::JSON::PullParser) : self\n"
    io << "      from_json(pull)\n"
    io << "    end\n\n"

    # Used by error dispatch. The error type may arrive in `X-Amzn-Errortype`
    # with an empty (or non-JSON) body, so fall back to an empty payload rather
    # than raise a parse error.
    io << "    def self.from_response(response : ::HTTP::Client::Response, body : String) : self\n"
    io << "      payload = " << payload_name << ".new\n"
    io << "      unless body.empty?\n"
    io << "        begin\n"
    io << "          payload = " << payload_name << ".new(::JSON::PullParser.new(body))\n"
    io << "        rescue ::JSON::ParseException\n"
    io << "        end\n"
    io << "      end\n"
    # Services often send the message under a generic key (`message`,
    # `Message`, `errorMessage`) other than the modeled member's; backfill
    # the modeled member from those when it's unset, as smithy-rs does.
    msg_member_for_backfill = json_error_message_member
    if msg_member_for_backfill
      modeled_key = (msg_member_for_backfill.json_name).inspect
      # `accessor_name` handles pseudo-method renames (`hash_v=`).
      io << "      if payload." << msg_member_for_backfill.accessor_name << ".nil? && !body.empty?\n"
      io << "        payload." << msg_member_for_backfill.accessor_name << " = ::AWS::Core::JsonErrorMessage.extract(body, modeled_key: " << modeled_key << ")\n"
      io << "      end\n"
    end
    # Header / status bindings, as on the success path.
    @shape_members.each do |member|
      next if member.json_serializable?
      io << "      payload." << member.accessor_name << " = " << out_of_body_optional_expression(member) << "\n"
    end
    # Error code and request id resolved as in the catch-all
    # `ServiceError.from_response`, so both paths report the same values.
    io << "      new(payload,\n"
    io << "        aws_error_code: AWS::Core::ErrorCodeExtractor.from_response(response, body),\n"
    io << "        aws_request_id: response.headers[\"x-amzn-requestid\"]? || response.headers[\"x-amz-request-id\"]?,\n"
    io << "        http_status_code: response.status_code,\n"
    io << "        raw_body: body,\n"
    io << "      )\n"
    io << "    end\n\n"

    # Same message member as the backfill.
    emit_exception_wrapper_initialize(io, payload_name, msg_member_for_backfill)

    io << "  end\n"
    io << "end\n\n"
  end
end
