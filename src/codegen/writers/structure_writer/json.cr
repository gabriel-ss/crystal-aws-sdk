# JSON protocol bindings, response constructors and error wrapper.
class AWS::Codegen::Render::Structure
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

  # JSON error: payload struct plus exception wrapper.
  private def write_json_error_wrapper(io : IO)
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
