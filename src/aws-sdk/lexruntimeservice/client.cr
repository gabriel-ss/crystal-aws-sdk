require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LexRuntimeService
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("runtime.lex", config, signing_name: "lex", sdk_id: "Lex Runtime Service")
    end

    # Removes session information for a specified bot, alias, and user ID.
    rest_operation delete_session, "DeleteSession", ::AWS::LexRuntimeService::DeleteSessionRequest, ::AWS::LexRuntimeService::DeleteSessionResponse, "DELETE", "/bot/{botName}/alias/{botAlias}/user/{userId}/session", path_shape: "DeleteSessionRequest",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException]

    # Returns session information for a specified bot, alias, and user ID.
    rest_operation get_session, "GetSession", ::AWS::LexRuntimeService::GetSessionRequest, ::AWS::LexRuntimeService::GetSessionResponse, "GET", "/bot/{botName}/alias/{botAlias}/user/{userId}/session", path_shape: "GetSessionRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException],
      traits: {response_contains_sensitive: true}

    # Sends user input (text or speech) to Amazon Lex. Clients use this API
    # to send text and audio requests to Amazon Lex at runtime. Amazon Lex
    # interprets the user input using the machine learning model that it
    # built for the bot.
    #
    # The `PostContent` operation supports audio input at 8kHz and 16kHz.
    # You can use 8kHz audio to achieve higher speech recognition accuracy
    # in telephone audio applications.
    #
    # In response, Amazon Lex returns the next message to convey to the
    # user. Consider the following example messages:
    #
    # - For a user input "I would like a pizza," Amazon Lex might return a
    #   response with a message eliciting slot data (for example,
    #   `PizzaSize`): "What size pizza would you like?".
    # - After the user provides all of the pizza order information, Amazon
    #   Lex might return a response with a message to get user confirmation:
    #   "Order the pizza?".
    # - After the user replies "Yes" to the confirmation prompt, Amazon Lex
    #   might return a conclusion statement: "Thank you, your cheese pizza
    #   has been ordered.".
    #
    # Not all Amazon Lex messages require a response from the user. For
    # example, conclusion statements do not require a response. Some
    # messages require only a yes or no response. In addition to the
    # `message`, Amazon Lex provides additional context about the message in
    # the response that you can use to enhance client behavior, such as
    # displaying the appropriate client user interface. Consider the
    # following examples:
    #
    # - If the message is to elicit slot data, Amazon Lex returns the
    #   following context information: `x-amz-lex-dialog-state` header set
    #   to `ElicitSlot`
    # - `x-amz-lex-intent-name` header set to the intent name in the current
    #   context
    # - `x-amz-lex-slot-to-elicit` header set to the slot name for which the
    #   `message` is eliciting information
    # - `x-amz-lex-slots` header set to a map of slots configured for the
    #   intent with their current values
    #
    # If the message is a confirmation prompt, the `x-amz-lex-dialog-state`
    # header is set to `Confirmation` and the `x-amz-lex-slot-to-elicit`
    # header is omitted.
    #
    # If the message is a clarification prompt configured for the intent,
    # indicating that the user intent is not understood, the
    # `x-amz-dialog-state` header is set to `ElicitIntent` and the
    # `x-amz-slot-to-elicit` header is omitted.
    #
    # In addition, Amazon Lex also returns your application-specific
    # `sessionAttributes`. For more information, see [Managing Conversation
    # Context](https://docs.aws.amazon.com/lex/latest/dg/context-mgmt.html).
    def post_content(input : PostContentRequest, &__user_block : PostContentResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/bot/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_name, "PostContentRequest", "bot_name"))), "/alias/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_alias, "PostContentRequest", "bot_alias"))), "/user/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.user_id, "PostContentRequest", "user_id"))), "/content"}.join("")
      headers = input.make_headers
      body = input.input_stream
      stream_exec("POST", path, "PostContent", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(unsigned_payload: true, request_streaming: true, response_contains_sensitive: true, response_streaming: true), endpoint_params: ::AWS::LexRuntimeService::Client::EndpointParams.new, static_endpoint_params: ::AWS::LexRuntimeService::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(PostContentResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "BadGatewayException"           then raise BadGatewayException.from_response(__response, __err_body)
          when "BadRequestException"           then raise BadRequestException.from_response(__response, __err_body)
          when "ConflictException"             then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException"     then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalFailureException"      then raise InternalFailureException.from_response(__response, __err_body)
          when "LimitExceededException"        then raise LimitExceededException.from_response(__response, __err_body)
          when "LoopDetectedException"         then raise LoopDetectedException.from_response(__response, __err_body)
          when "NotAcceptableException"        then raise NotAcceptableException.from_response(__response, __err_body)
          when "NotFoundException"             then raise NotFoundException.from_response(__response, __err_body)
          when "RequestTimeoutException"       then raise RequestTimeoutException.from_response(__response, __err_body)
          when "UnsupportedMediaTypeException" then raise UnsupportedMediaTypeException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:post_content, ::AWS::LexRuntimeService::PostContentRequest, ::AWS::LexRuntimeService::PostContentResponse)

    def post_content(input : PostContentRequest) : PostContentResponse
      input.validate! if @config.validate_input?
      path = {"/bot/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_name, "PostContentRequest", "bot_name"))), "/alias/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_alias, "PostContentRequest", "bot_alias"))), "/user/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.user_id, "PostContentRequest", "user_id"))), "/content"}.join("")
      headers = input.make_headers
      body = input.input_stream
      __captured : PostContentResponse? = nil
      stream_exec("POST", path, "PostContent", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(unsigned_payload: true, request_streaming: true, response_contains_sensitive: true, response_streaming: true), endpoint_params: ::AWS::LexRuntimeService::Client::EndpointParams.new, static_endpoint_params: ::AWS::LexRuntimeService::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = PostContentResponse.from_streaming_response(__response)
          if __body = __resp.audio_stream
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.audio_stream = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "BadGatewayException"           then raise BadGatewayException.from_response(__response, __err_body)
          when "BadRequestException"           then raise BadRequestException.from_response(__response, __err_body)
          when "ConflictException"             then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException"     then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalFailureException"      then raise InternalFailureException.from_response(__response, __err_body)
          when "LimitExceededException"        then raise LimitExceededException.from_response(__response, __err_body)
          when "LoopDetectedException"         then raise LoopDetectedException.from_response(__response, __err_body)
          when "NotAcceptableException"        then raise NotAcceptableException.from_response(__response, __err_body)
          when "NotFoundException"             then raise NotFoundException.from_response(__response, __err_body)
          when "RequestTimeoutException"       then raise RequestTimeoutException.from_response(__response, __err_body)
          when "UnsupportedMediaTypeException" then raise UnsupportedMediaTypeException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:post_content, ::AWS::LexRuntimeService::PostContentRequest, ::AWS::LexRuntimeService::PostContentResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _post_content_request_parts(input : PostContentRequest) : ::AWS::PreparedRequest(::AWS::LexRuntimeService::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/bot/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_name, "PostContentRequest", "bot_name"))), "/alias/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_alias, "PostContentRequest", "bot_alias"))), "/user/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.user_id, "PostContentRequest", "user_id"))), "/content"}.join("")
      ::AWS::PreparedRequest(::AWS::LexRuntimeService::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "PostContent",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::LexRuntimeService::Client::EndpointParams.new,
        body: input.input_stream,
        content_type: "application/octet-stream",
      )
    end

    # Sends user input to Amazon Lex. Client applications can use this API
    # to send requests to Amazon Lex at runtime. Amazon Lex then interprets
    # the user input using the machine learning model it built for the bot.
    #
    # In response, Amazon Lex returns the next `message` to convey to the
    # user an optional `responseCard` to display. Consider the following
    # example messages:
    #
    # - For a user input "I would like a pizza", Amazon Lex might return a
    #   response with a message eliciting slot data (for example,
    #   PizzaSize): "What size pizza would you like?"
    # - After the user provides all of the pizza order information, Amazon
    #   Lex might return a response with a message to obtain user
    #   confirmation "Proceed with the pizza order?".
    # - After the user replies to a confirmation prompt with a "yes", Amazon
    #   Lex might return a conclusion statement: "Thank you, your cheese
    #   pizza has been ordered.".
    #
    # Not all Amazon Lex messages require a user response. For example, a
    # conclusion statement does not require a response. Some messages
    # require only a "yes" or "no" user response. In addition to the
    # `message`, Amazon Lex provides additional context about the message in
    # the response that you might use to enhance client behavior, for
    # example, to display the appropriate client user interface. These are
    # the `slotToElicit`, `dialogState`, `intentName`, and `slots` fields in
    # the response. Consider the following examples:
    #
    # - If the message is to elicit slot data, Amazon Lex returns the
    #   following context information: `dialogState` set to ElicitSlot
    # - `intentName` set to the intent name in the current context
    # - `slotToElicit` set to the slot name for which the `message` is
    #   eliciting information
    # - `slots` set to a map of slots, configured for the intent, with
    #   currently known values
    #
    # If the message is a confirmation prompt, the `dialogState` is set to
    # ConfirmIntent and `SlotToElicit` is set to null.
    #
    # If the message is a clarification prompt (configured for the intent)
    # that indicates that user intent is not understood, the `dialogState`
    # is set to ElicitIntent and `slotToElicit` is set to null.
    #
    # In addition, Amazon Lex also returns your application-specific
    # `sessionAttributes`. For more information, see [Managing Conversation
    # Context](https://docs.aws.amazon.com/lex/latest/dg/context-mgmt.html).
    rest_operation post_text, "PostText", ::AWS::LexRuntimeService::PostTextRequest, ::AWS::LexRuntimeService::PostTextResponse, "POST", "/bot/{botName}/alias/{botAlias}/user/{userId}/text", path_shape: "PostTextRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadGatewayException, BadRequestException, ConflictException, DependencyFailedException, InternalFailureException, LimitExceededException, LoopDetectedException, NotFoundException],
      traits: {response_contains_sensitive: true}

    # Creates a new session or modifies an existing session with an Amazon
    # Lex bot. Use this operation to enable your application to set the
    # state of the bot.
    #
    # For more information, see [Managing
    # Sessions](https://docs.aws.amazon.com/lex/latest/dg/how-session-api.html).
    def put_session(input : PutSessionRequest, &__user_block : PutSessionResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/bot/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_name, "PutSessionRequest", "bot_name"))), "/alias/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_alias, "PutSessionRequest", "bot_alias"))), "/user/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.user_id, "PutSessionRequest", "user_id"))), "/session"}.join("")
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "PutSession", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true), endpoint_params: ::AWS::LexRuntimeService::Client::EndpointParams.new, static_endpoint_params: ::AWS::LexRuntimeService::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(PutSessionResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "BadGatewayException"       then raise BadGatewayException.from_response(__response, __err_body)
          when "BadRequestException"       then raise BadRequestException.from_response(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException" then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalFailureException"  then raise InternalFailureException.from_response(__response, __err_body)
          when "LimitExceededException"    then raise LimitExceededException.from_response(__response, __err_body)
          when "NotAcceptableException"    then raise NotAcceptableException.from_response(__response, __err_body)
          when "NotFoundException"         then raise NotFoundException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:put_session, ::AWS::LexRuntimeService::PutSessionRequest, ::AWS::LexRuntimeService::PutSessionResponse)

    def put_session(input : PutSessionRequest) : PutSessionResponse
      input.validate! if @config.validate_input?
      path = {"/bot/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_name, "PutSessionRequest", "bot_name"))), "/alias/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_alias, "PutSessionRequest", "bot_alias"))), "/user/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.user_id, "PutSessionRequest", "user_id"))), "/session"}.join("")
      headers = input.make_headers
      body = input.to_json
      __captured : PutSessionResponse? = nil
      stream_exec("POST", path, "PutSession", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true), endpoint_params: ::AWS::LexRuntimeService::Client::EndpointParams.new, static_endpoint_params: ::AWS::LexRuntimeService::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = PutSessionResponse.from_streaming_response(__response)
          if __body = __resp.audio_stream
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.audio_stream = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "BadGatewayException"       then raise BadGatewayException.from_response(__response, __err_body)
          when "BadRequestException"       then raise BadRequestException.from_response(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException" then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalFailureException"  then raise InternalFailureException.from_response(__response, __err_body)
          when "LimitExceededException"    then raise LimitExceededException.from_response(__response, __err_body)
          when "NotAcceptableException"    then raise NotAcceptableException.from_response(__response, __err_body)
          when "NotFoundException"         then raise NotFoundException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:put_session, ::AWS::LexRuntimeService::PutSessionRequest, ::AWS::LexRuntimeService::PutSessionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_session_request_parts(input : PutSessionRequest) : ::AWS::PreparedRequest(::AWS::LexRuntimeService::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/bot/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_name, "PutSessionRequest", "bot_name"))), "/alias/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_alias, "PutSessionRequest", "bot_alias"))), "/user/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.user_id, "PutSessionRequest", "user_id"))), "/session"}.join("")
      ::AWS::PreparedRequest(::AWS::LexRuntimeService::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "PutSession",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::LexRuntimeService::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    OPERATIONS = {
      {name: :delete_session, input: DeleteSessionRequest, output: DeleteSessionResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :post_content, input: PostContentRequest, output: PostContentResponse, kind: :streaming},
      {name: :post_text, input: PostTextRequest, output: PostTextResponse, kind: :request},
      {name: :put_session, input: PutSessionRequest, output: PutSessionResponse, kind: :streaming},
    }
  end
end
