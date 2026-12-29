require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LexRuntimeV2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("runtime-v2-lex", config, signing_name: "lex", sdk_id: "Lex Runtime V2")
    end

    # Removes session information for a specified bot, alias, and user ID.
    #
    # You can use this operation to restart a conversation with a bot. When
    # you remove a session, the entire history of the session is removed so
    # that you can start again.
    #
    # You don't need to delete a session. Sessions have a time limit and
    # will expire. Set the session time limit when you create the bot. The
    # default is 5 minutes, but you can specify anything between 1 minute
    # and 24 hours.
    #
    # If you specify a bot or alias ID that doesn't exist, you receive a
    # `BadRequestException.`
    #
    # If the locale doesn't exist in the bot, or if the locale hasn't been
    # enables for the alias, you receive a `BadRequestException`.
    rest_operation delete_session, "DeleteSession", ::AWS::LexRuntimeV2::DeleteSessionRequest, ::AWS::LexRuntimeV2::DeleteSessionResponse, "DELETE", "/bots/{botId}/botAliases/{botAliasId}/botLocales/{localeId}/sessions/{sessionId}", path_shape: "DeleteSessionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns session information for a specified bot, alias, and user.
    #
    # For example, you can use this operation to retrieve session
    # information for a user that has left a long-running session in use.
    #
    # If the bot, alias, or session identifier doesn't exist, Amazon Lex V2
    # returns a `BadRequestException`. If the locale doesn't exist or is not
    # enabled for the alias, you receive a `BadRequestException`.
    rest_operation get_session, "GetSession", ::AWS::LexRuntimeV2::GetSessionRequest, ::AWS::LexRuntimeV2::GetSessionResponse, "GET", "/bots/{botId}/botAliases/{botAliasId}/botLocales/{localeId}/sessions/{sessionId}", path_shape: "GetSessionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a new session or modifies an existing session with an Amazon
    # Lex V2 bot. Use this operation to enable your application to set the
    # state of the bot.
    def put_session(input : PutSessionRequest, &__user_block : PutSessionResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/bots/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_id, "PutSessionRequest", "bot_id"))), "/botAliases/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_alias_id, "PutSessionRequest", "bot_alias_id"))), "/botLocales/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.locale_id, "PutSessionRequest", "locale_id"))), "/sessions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.session_id, "PutSessionRequest", "session_id")))}.join("")
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "PutSession", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::LexRuntimeV2::Client::EndpointParams.new, static_endpoint_params: ::AWS::LexRuntimeV2::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(PutSessionResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadGatewayException"       then raise BadGatewayException.from_response(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException" then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:put_session, ::AWS::LexRuntimeV2::PutSessionRequest, ::AWS::LexRuntimeV2::PutSessionResponse)

    def put_session(input : PutSessionRequest) : PutSessionResponse
      input.validate! if @config.validate_input?
      path = {"/bots/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_id, "PutSessionRequest", "bot_id"))), "/botAliases/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_alias_id, "PutSessionRequest", "bot_alias_id"))), "/botLocales/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.locale_id, "PutSessionRequest", "locale_id"))), "/sessions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.session_id, "PutSessionRequest", "session_id")))}.join("")
      headers = input.make_headers
      body = input.to_json
      __captured : PutSessionResponse? = nil
      stream_exec("POST", path, "PutSession", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::LexRuntimeV2::Client::EndpointParams.new, static_endpoint_params: ::AWS::LexRuntimeV2::Client::EndpointParams.new) do |__response|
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
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadGatewayException"       then raise BadGatewayException.from_response(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException" then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:put_session, ::AWS::LexRuntimeV2::PutSessionRequest, ::AWS::LexRuntimeV2::PutSessionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_session_request_parts(input : PutSessionRequest) : ::AWS::PreparedRequest(::AWS::LexRuntimeV2::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/bots/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_id, "PutSessionRequest", "bot_id"))), "/botAliases/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_alias_id, "PutSessionRequest", "bot_alias_id"))), "/botLocales/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.locale_id, "PutSessionRequest", "locale_id"))), "/sessions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.session_id, "PutSessionRequest", "session_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::LexRuntimeV2::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "PutSession",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::LexRuntimeV2::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Sends user input to Amazon Lex V2. Client applications use this API to
    # send requests to Amazon Lex V2 at runtime. Amazon Lex V2 then
    # interprets the user input using the machine learning model that it
    # build for the bot.
    #
    # In response, Amazon Lex V2 returns the next message to convey to the
    # user and an optional response card to display.
    #
    # If the optional post-fulfillment response is specified, the messages
    # are returned as follows. For more information, see
    # [PostFulfillmentStatusSpecification](https://docs.aws.amazon.com/lexv2/latest/dg/API_PostFulfillmentStatusSpecification.html).
    #
    # - **Success message** - Returned if the Lambda function completes
    #   successfully and the intent state is fulfilled or ready fulfillment
    #   if the message is present.
    # - **Failed message** - The failed message is returned if the Lambda
    #   function throws an exception or if the Lambda function returns a
    #   failed intent state without a message.
    # - **Timeout message** - If you don't configure a timeout message and a
    #   timeout, and the Lambda function doesn't return within 30 seconds,
    #   the timeout message is returned. If you configure a timeout, the
    #   timeout message is returned when the period times out.
    #
    # For more information, see [Completion
    # message](https://docs.aws.amazon.com/lexv2/latest/dg/streaming-progress.html#progress-complete.html).
    rest_operation recognize_text, "RecognizeText", ::AWS::LexRuntimeV2::RecognizeTextRequest, ::AWS::LexRuntimeV2::RecognizeTextResponse, "POST", "/bots/{botId}/botAliases/{botAliasId}/botLocales/{localeId}/sessions/{sessionId}/text", path_shape: "RecognizeTextRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadGatewayException, ConflictException, DependencyFailedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Sends user input to Amazon Lex V2. You can send text or speech.
    # Clients use this API to send text and audio requests to Amazon Lex V2
    # at runtime. Amazon Lex V2 interprets the user input using the machine
    # learning model built for the bot.
    #
    # The following request fields must be compressed with gzip and then
    # base64 encoded before you send them to Amazon Lex V2.
    #
    # - requestAttributes
    # - sessionState
    #
    # The following response fields are compressed using gzip and then
    # base64 encoded by Amazon Lex V2. Before you can use these fields, you
    # must decode and decompress them.
    #
    # - inputTranscript
    # - interpretations
    # - messages
    # - requestAttributes
    # - sessionState
    #
    # The example contains a Java application that compresses and encodes a
    # Java object to send to Amazon Lex V2, and a second that decodes and
    # decompresses a response from Amazon Lex V2.
    #
    # If the optional post-fulfillment response is specified, the messages
    # are returned as follows. For more information, see
    # [PostFulfillmentStatusSpecification](https://docs.aws.amazon.com/lexv2/latest/dg/API_PostFulfillmentStatusSpecification.html).
    #
    # - **Success message** - Returned if the Lambda function completes
    #   successfully and the intent state is fulfilled or ready fulfillment
    #   if the message is present.
    # - **Failed message** - The failed message is returned if the Lambda
    #   function throws an exception or if the Lambda function returns a
    #   failed intent state without a message.
    # - **Timeout message** - If you don't configure a timeout message and a
    #   timeout, and the Lambda function doesn't return within 30 seconds,
    #   the timeout message is returned. If you configure a timeout, the
    #   timeout message is returned when the period times out.
    #
    # For more information, see [Completion
    # message](https://docs.aws.amazon.com/lexv2/latest/dg/streaming-progress.html#progress-complete.html).
    def recognize_utterance(input : RecognizeUtteranceRequest, &__user_block : RecognizeUtteranceResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/bots/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_id, "RecognizeUtteranceRequest", "bot_id"))), "/botAliases/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_alias_id, "RecognizeUtteranceRequest", "bot_alias_id"))), "/botLocales/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.locale_id, "RecognizeUtteranceRequest", "locale_id"))), "/sessions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.session_id, "RecognizeUtteranceRequest", "session_id"))), "/utterance"}.join("")
      headers = input.make_headers
      body = input.input_stream
      stream_exec("POST", path, "RecognizeUtterance", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(unsigned_payload: true, request_streaming: true, response_streaming: true), endpoint_params: ::AWS::LexRuntimeV2::Client::EndpointParams.new, static_endpoint_params: ::AWS::LexRuntimeV2::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(RecognizeUtteranceResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadGatewayException"       then raise BadGatewayException.from_response(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException" then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:recognize_utterance, ::AWS::LexRuntimeV2::RecognizeUtteranceRequest, ::AWS::LexRuntimeV2::RecognizeUtteranceResponse)

    def recognize_utterance(input : RecognizeUtteranceRequest) : RecognizeUtteranceResponse
      input.validate! if @config.validate_input?
      path = {"/bots/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_id, "RecognizeUtteranceRequest", "bot_id"))), "/botAliases/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_alias_id, "RecognizeUtteranceRequest", "bot_alias_id"))), "/botLocales/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.locale_id, "RecognizeUtteranceRequest", "locale_id"))), "/sessions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.session_id, "RecognizeUtteranceRequest", "session_id"))), "/utterance"}.join("")
      headers = input.make_headers
      body = input.input_stream
      __captured : RecognizeUtteranceResponse? = nil
      stream_exec("POST", path, "RecognizeUtterance", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(unsigned_payload: true, request_streaming: true, response_streaming: true), endpoint_params: ::AWS::LexRuntimeV2::Client::EndpointParams.new, static_endpoint_params: ::AWS::LexRuntimeV2::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = RecognizeUtteranceResponse.from_streaming_response(__response)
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
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadGatewayException"       then raise BadGatewayException.from_response(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException" then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:recognize_utterance, ::AWS::LexRuntimeV2::RecognizeUtteranceRequest, ::AWS::LexRuntimeV2::RecognizeUtteranceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _recognize_utterance_request_parts(input : RecognizeUtteranceRequest) : ::AWS::PreparedRequest(::AWS::LexRuntimeV2::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/bots/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_id, "RecognizeUtteranceRequest", "bot_id"))), "/botAliases/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bot_alias_id, "RecognizeUtteranceRequest", "bot_alias_id"))), "/botLocales/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.locale_id, "RecognizeUtteranceRequest", "locale_id"))), "/sessions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.session_id, "RecognizeUtteranceRequest", "session_id"))), "/utterance"}.join("")
      ::AWS::PreparedRequest(::AWS::LexRuntimeV2::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "RecognizeUtterance",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::LexRuntimeV2::Client::EndpointParams.new,
        body: input.input_stream,
        content_type: "application/octet-stream",
      )
    end

    OPERATIONS = {
      {name: :delete_session, input: DeleteSessionRequest, output: DeleteSessionResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :put_session, input: PutSessionRequest, output: PutSessionResponse, kind: :streaming},
      {name: :recognize_text, input: RecognizeTextRequest, output: RecognizeTextResponse, kind: :request},
      {name: :recognize_utterance, input: RecognizeUtteranceRequest, output: RecognizeUtteranceResponse, kind: :streaming},
    }
  end
end
