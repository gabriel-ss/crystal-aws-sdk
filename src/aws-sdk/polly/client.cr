require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Polly
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("polly", config, sdk_id: "Polly")
    end

    # Creates a custom voice from recordings of a speaker and returns it in
    # `pending` status. Use `GetVoice` to check the status. When the status
    # is `active`, you can use the voice ID in `SynthesizeSpeech`,
    # `StartSpeechSynthesisTask`, and `StartSpeechSynthesisStream`.
    #
    # The `custom-voice-max-count` service quota limits the number of custom
    # voices in your account in each Region. If you reach the quota, the
    # request fails with `ServiceQuotaExceededException`.
    #
    # This operation requires permissions to perform the `polly:CreateVoice`
    # action. You also need `s3:GetObject` permission on each recording that
    # you specify by `S3Url`. If you specify a customer managed key, you
    # also need `kms:DescribeKey`, `kms:GenerateDataKey`, and `kms:Decrypt`
    # permissions on the key. If you specify `Tags`, you also need the
    # `polly:TagResource` permission.
    rest_operation create_voice, "CreateVoice", ::AWS::Polly::CreateVoiceRequest, ::AWS::Polly::CreateVoiceResponse, "POST", "/v1/voices",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InvalidTagParameterException, ServiceFailureException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes the specified pronunciation lexicon stored in an Amazon Web
    # Services Region. A lexicon which has been deleted is not available for
    # speech synthesis, nor is it possible to retrieve it using either the
    # `GetLexicon` or `ListLexicon` APIs.
    #
    # For more information, see [Managing
    # Lexicons](https://docs.aws.amazon.com/polly/latest/dg/managing-lexicons.html).
    rest_operation delete_lexicon, "DeleteLexicon", ::AWS::Polly::DeleteLexiconRequest, ::AWS::Polly::DeleteLexiconResponse, "DELETE", "/v1/lexicons/{Name}", path_shape: "DeleteLexiconInput",
      errors: [LexiconNotFoundException, ServiceFailureException]

    # Deletes a custom voice. `DescribeVoices` and `GetVoice` stop returning
    # the voice immediately. You can't restore a deleted voice.
    #
    # You can delete a voice in `active` or `failed` status. If the voice is
    # in `pending` status, the request fails with `ConflictException`. If no
    # custom voice with the specified ID exists in your account and Region,
    # the request fails with `ResourceNotFoundException`. You can delete the
    # voice even if you disabled its Amazon Web Services KMS key or
    # scheduled it for deletion.
    #
    # This operation requires permissions to perform the `polly:DeleteVoice`
    # action.
    rest_operation delete_voice, "DeleteVoice", ::AWS::Polly::DeleteVoiceRequest, ::AWS::Polly::DeleteVoiceResponse, "DELETE", "/v1/voices/{VoiceId}", path_shape: "DeleteVoiceInput",
      errors: [ConflictException, ResourceNotFoundException, ServiceFailureException, ThrottlingException, ValidationException]

    # Returns the list of voices: the voices that Amazon Polly provides and
    # the custom voices in your account. Each voice speaks a specified
    # language and is identified by an ID. A voice that Amazon Polly
    # provides is either male or female, and its ID is the ASCII version of
    # the voice name.
    #
    # When synthesizing speech (`SynthesizeSpeech`), you provide the voice
    # ID for the voice you want from the list of voices returned by
    # `DescribeVoices`.
    #
    # For example, your news reader application reads news in a specific
    # language, and you want to give users the option to choose the voice.
    # With the `DescribeVoices` operation, you can provide a list of
    # available voices for users to choose from.
    #
    # You can optionally specify a language code to filter the available
    # voices. For example, if you specify `en-US`, the operation returns a
    # list of all available US English voices.
    #
    # The list includes custom voices in every status. For each voice,
    # `Origin` indicates whether Amazon Polly provides the voice or you
    # created it. You can use a custom voice for synthesis only when its
    # status is `active`. A voice in `failed` status stays in the list until
    # you delete it.
    #
    # For a custom voice, `DescribeVoices` returns `Origin`, `Id`, `Name`,
    # `Status`, `LanguageCode`, `LanguageName`, `SupportedEngines`, and
    # `CreationTime`. To get `Arn`, `StatusReason`, `VoiceCreationData`, and
    # `CustomerManagedEncryption`, use `GetVoice`.
    #
    # The `LanguageCode` and `Engine` filters apply to custom voices in the
    # same way as to voices that Amazon Polly provides.
    #
    # This operation requires permissions to perform the
    # `polly:DescribeVoices` action.
    rest_operation describe_voices, "DescribeVoices", ::AWS::Polly::DescribeVoicesRequest, ::AWS::Polly::DescribeVoicesResponse, "GET", "/v1/voices",
      errors: [InvalidNextTokenException, ServiceFailureException],
      traits: {response_contains_sensitive: true}

    # Returns the content of the specified pronunciation lexicon stored in
    # an Amazon Web Services Region. For more information, see [Managing
    # Lexicons](https://docs.aws.amazon.com/polly/latest/dg/managing-lexicons.html).
    rest_operation get_lexicon, "GetLexicon", ::AWS::Polly::GetLexiconRequest, ::AWS::Polly::GetLexiconResponse, "GET", "/v1/lexicons/{Name}", path_shape: "GetLexiconInput",
      errors: [LexiconNotFoundException, ServiceFailureException],
      traits: {response_contains_sensitive: true}

    # Retrieves a specific SpeechSynthesisTask object based on its TaskID.
    # This object contains information about the given speech synthesis
    # task, including the status of the task, and a link to the S3 bucket
    # containing the output of the task.
    rest_operation get_speech_synthesis_task, "GetSpeechSynthesisTask", ::AWS::Polly::GetSpeechSynthesisTaskRequest, ::AWS::Polly::GetSpeechSynthesisTaskResponse, "GET", "/v1/synthesisTasks/{TaskId}", path_shape: "GetSpeechSynthesisTaskInput",
      errors: [InvalidTaskIdException, ServiceFailureException, SynthesisTaskNotFoundException]

    # Returns the status and properties of a custom voice. Use this
    # operation after `CreateVoice` to check whether the status of the voice
    # is `active` or `failed`. Unlike `DescribeVoices`, `GetVoice` also
    # returns `Arn`, `VoiceCreationData`, `CustomerManagedEncryption`, and
    # `StatusReason`. If no custom voice with the specified ID exists in
    # your account and Region, the request fails with
    # `ResourceNotFoundException`.
    #
    # This operation requires permissions to perform the `polly:GetVoice`
    # action.
    rest_operation get_voice, "GetVoice", ::AWS::Polly::GetVoiceRequest, ::AWS::Polly::GetVoiceResponse, "GET", "/v1/voices/{VoiceId}", path_shape: "GetVoiceInput",
      errors: [ResourceNotFoundException, ServiceFailureException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns a list of pronunciation lexicons stored in an Amazon Web
    # Services Region. For more information, see [Managing
    # Lexicons](https://docs.aws.amazon.com/polly/latest/dg/managing-lexicons.html).
    rest_operation list_lexicons, "ListLexicons", ::AWS::Polly::ListLexiconsRequest, ::AWS::Polly::ListLexiconsResponse, "GET", "/v1/lexicons",
      errors: [InvalidNextTokenException, ServiceFailureException]

    # Returns a list of SpeechSynthesisTask objects ordered by their
    # creation date. This operation can filter the tasks by their status,
    # for example, allowing users to list only tasks that are completed.
    rest_operation list_speech_synthesis_tasks, "ListSpeechSynthesisTasks", ::AWS::Polly::ListSpeechSynthesisTasksRequest, ::AWS::Polly::ListSpeechSynthesisTasksResponse, "GET", "/v1/synthesisTasks",
      errors: [InvalidNextTokenException, ServiceFailureException]

    # Lists the tags for an Amazon Polly resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Polly::ListTagsForResourceRequest, ::AWS::Polly::ListTagsForResourceResponse, "GET", "/v1/listTagsForResource",
      errors: [InvalidTagParameterException, ResourceNotFoundException, ServiceFailureException, ThrottlingException, ValidationException]

    # Stores a pronunciation lexicon in an Amazon Web Services Region. If a
    # lexicon with the same name already exists in the region, it is
    # overwritten by the new lexicon. Lexicon operations have eventual
    # consistency, therefore, it might take some time before the lexicon is
    # available to the SynthesizeSpeech operation.
    #
    # Overwriting a lexicon keeps its existing tags. You can specify tags
    # only when you create a lexicon. If you specify tags for a lexicon that
    # already exists, the request fails with a `ValidationException`. To
    # change the tags of an existing lexicon, use `TagResource` and
    # `UntagResource`.
    #
    # For more information, see [Managing
    # Lexicons](https://docs.aws.amazon.com/polly/latest/dg/managing-lexicons.html).
    rest_operation put_lexicon, "PutLexicon", ::AWS::Polly::PutLexiconRequest, ::AWS::Polly::PutLexiconResponse, "PUT", "/v1/lexicons/{Name}", path_shape: "PutLexiconInput",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidLexiconException, InvalidTagParameterException, LexiconSizeExceededException, MaxLexemeLengthExceededException, MaxLexiconsNumberExceededException, ServiceFailureException, TooManyTagsException, UnsupportedPlsAlphabetException, UnsupportedPlsLanguageException, ValidationException]

    # Starts an asynchronous synthesis task by creating a new
    # `SpeechSynthesisTask`. This operation requires all the standard
    # information needed for speech synthesis, plus the name of an Amazon S3
    # bucket for the service to store the output of the synthesis task and
    # two optional parameters (`OutputS3KeyPrefix` and `SnsTopicArn`). After
    # Amazon Polly creates the synthesis task, the operation returns a
    # `SpeechSynthesisTask` object that includes an identifier for the task
    # and its current status. The `SpeechSynthesisTask` object is available
    # for 72 hours after you start the asynchronous synthesis task.
    #
    # To use a custom voice, specify its ID in `VoiceId`. The voice must be
    # in `active` status. If the voice is in `pending` or `failed` status,
    # the request fails with `ConflictException`. If no custom voice with
    # the specified ID exists in your account and Region, the request fails
    # with `ResourceNotFoundException`. If the custom voice uses a customer
    # managed key, you need `kms:Decrypt` permission on the key. If you
    # disable the key or schedule it for deletion before the task runs, the
    # task fails and `TaskStatusReason` describes the cause.
    rest_operation start_speech_synthesis_task, "StartSpeechSynthesisTask", ::AWS::Polly::StartSpeechSynthesisTaskRequest, ::AWS::Polly::StartSpeechSynthesisTaskResponse, "POST", "/v1/synthesisTasks",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, EngineNotSupportedException, InvalidS3BucketException, InvalidS3KeyException, InvalidSampleRateException, InvalidSnsTopicArnException, InvalidSsmlException, LanguageNotSupportedException, LexiconNotFoundException, MarksNotSupportedForFormatException, ResourceNotFoundException, ServiceFailureException, SsmlMarksNotSupportedForTextTypeException, TextLengthExceededException]

    # Synthesizes UTF-8 input, plain text or SSML, to a stream of bytes.
    # SSML input must be valid, well-formed SSML. Some alphabets might not
    # be available with all the voices (for example, Cyrillic might not be
    # read at all by English voices) unless phoneme mapping is used. For
    # more information, see [How it
    # Works](https://docs.aws.amazon.com/polly/latest/dg/how-text-to-speech-works.html).
    #
    # To use a custom voice, specify its ID in `VoiceId`. The voice must be
    # in `active` status. If the voice is in `pending` or `failed` status,
    # the request fails with `ConflictException`. If no custom voice with
    # the specified ID exists in your account and Region, the request fails
    # with `ResourceNotFoundException`.
    #
    # If the custom voice uses a customer managed key, you need
    # `kms:Decrypt` permission on the key. If you disabled the key or
    # scheduled it for deletion, the request fails with
    # `ValidationException`. If you don't have permission to use the key,
    # the request fails with `AccessDeniedException`. If Amazon Web Services
    # KMS throttles Amazon Polly's request to use the key, the request fails
    # with `ThrottlingException`.
    def synthesize_speech(input : SynthesizeSpeechRequest, &__user_block : SynthesizeSpeechResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = "/v1/speech"
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "SynthesizeSpeech", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::Polly::Client::EndpointParams.new, static_endpoint_params: ::AWS::Polly::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(SynthesizeSpeechResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "ConflictException"                         then raise ConflictException.from_response(__response, __err_body)
          when "EngineNotSupportedException"               then raise EngineNotSupportedException.from_response(__response, __err_body)
          when "InvalidSampleRateException"                then raise InvalidSampleRateException.from_response(__response, __err_body)
          when "InvalidSsmlException"                      then raise InvalidSsmlException.from_response(__response, __err_body)
          when "LanguageNotSupportedException"             then raise LanguageNotSupportedException.from_response(__response, __err_body)
          when "LexiconNotFoundException"                  then raise LexiconNotFoundException.from_response(__response, __err_body)
          when "MarksNotSupportedForFormatException"       then raise MarksNotSupportedForFormatException.from_response(__response, __err_body)
          when "ResourceNotFoundException"                 then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceFailureException"                   then raise ServiceFailureException.from_response(__response, __err_body)
          when "SsmlMarksNotSupportedForTextTypeException" then raise SsmlMarksNotSupportedForTextTypeException.from_response(__response, __err_body)
          when "TextLengthExceededException"               then raise TextLengthExceededException.from_response(__response, __err_body)
          else                                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:synthesize_speech, ::AWS::Polly::SynthesizeSpeechRequest, ::AWS::Polly::SynthesizeSpeechResponse)

    def synthesize_speech(input : SynthesizeSpeechRequest) : SynthesizeSpeechResponse
      input.validate! if @config.validate_input?
      path = "/v1/speech"
      headers = input.make_headers
      body = input.to_json
      __captured : SynthesizeSpeechResponse? = nil
      stream_exec("POST", path, "SynthesizeSpeech", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::Polly::Client::EndpointParams.new, static_endpoint_params: ::AWS::Polly::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = SynthesizeSpeechResponse.from_streaming_response(__response)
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
          when "ConflictException"                         then raise ConflictException.from_response(__response, __err_body)
          when "EngineNotSupportedException"               then raise EngineNotSupportedException.from_response(__response, __err_body)
          when "InvalidSampleRateException"                then raise InvalidSampleRateException.from_response(__response, __err_body)
          when "InvalidSsmlException"                      then raise InvalidSsmlException.from_response(__response, __err_body)
          when "LanguageNotSupportedException"             then raise LanguageNotSupportedException.from_response(__response, __err_body)
          when "LexiconNotFoundException"                  then raise LexiconNotFoundException.from_response(__response, __err_body)
          when "MarksNotSupportedForFormatException"       then raise MarksNotSupportedForFormatException.from_response(__response, __err_body)
          when "ResourceNotFoundException"                 then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceFailureException"                   then raise ServiceFailureException.from_response(__response, __err_body)
          when "SsmlMarksNotSupportedForTextTypeException" then raise SsmlMarksNotSupportedForTextTypeException.from_response(__response, __err_body)
          when "TextLengthExceededException"               then raise TextLengthExceededException.from_response(__response, __err_body)
          else                                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:synthesize_speech, ::AWS::Polly::SynthesizeSpeechRequest, ::AWS::Polly::SynthesizeSpeechResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _synthesize_speech_request_parts(input : SynthesizeSpeechRequest) : ::AWS::PreparedRequest(::AWS::Polly::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v1/speech"
      ::AWS::PreparedRequest(::AWS::Polly::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "SynthesizeSpeech",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Polly::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Adds specified tags to a resource with the specified ARN. Existing
    # tags on a resource are not changed if they are not specified in the
    # request parameters. If you specify a tag key that already exists on
    # the resource, the value in the request replaces the existing value.
    rest_operation tag_resource, "TagResource", ::AWS::Polly::TagResourceRequest, ::AWS::Polly::TagResourceResponse, "POST", "/v1/tagResource",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidTagParameterException, ResourceNotFoundException, ServiceFailureException, ThrottlingException, TooManyTagsException, ValidationException]

    # Deletes specified tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Polly::UntagResourceRequest, ::AWS::Polly::UntagResourceResponse, "POST", "/v1/untagResource",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidTagParameterException, ResourceNotFoundException, ServiceFailureException, ThrottlingException, ValidationException]

    def list_speech_synthesis_tasks_pages(input : ListSpeechSynthesisTasksRequest) : ::Iterator(ListSpeechSynthesisTasksResponse)
      Paginators::ListSpeechSynthesisTasks.new(self, input)
    end

    define_kwargs_overload(:list_speech_synthesis_tasks_pages, ListSpeechSynthesisTasksRequest, ::Iterator(ListSpeechSynthesisTasksResponse))

    def list_speech_synthesis_tasks_each_item(input : ListSpeechSynthesisTasksRequest) : ::Iterator(SynthesisTask)
      list_speech_synthesis_tasks_pages(input).flat_map do |page|
        page.synthesis_tasks || ::Array(SynthesisTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_speech_synthesis_tasks_each_item, ListSpeechSynthesisTasksRequest, ::Iterator(SynthesisTask))

    # Wait until a custom voice is active and can be used for speech
    # synthesis.
    def wait_until_voice_active(input : GetVoiceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetVoiceResponse
      AWS::Waiters.poll(
        waiter_name: "VoiceActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetVoiceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_voice(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.voice).try(&.status).try { |__v| __v.to_s == "active" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.voice).try(&.status).try { |__v| __v.to_s == "failed" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetVoiceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_voice_active, GetVoiceRequest, GetVoiceResponse)
    OPERATIONS = {
      {name: :create_voice, input: CreateVoiceRequest, output: CreateVoiceResponse, kind: :request},
      {name: :delete_lexicon, input: DeleteLexiconRequest, output: DeleteLexiconResponse, kind: :request},
      {name: :delete_voice, input: DeleteVoiceRequest, output: DeleteVoiceResponse, kind: :request},
      {name: :describe_voices, input: DescribeVoicesRequest, output: DescribeVoicesResponse, kind: :request},
      {name: :get_lexicon, input: GetLexiconRequest, output: GetLexiconResponse, kind: :request},
      {name: :get_speech_synthesis_task, input: GetSpeechSynthesisTaskRequest, output: GetSpeechSynthesisTaskResponse, kind: :request},
      {name: :get_voice, input: GetVoiceRequest, output: GetVoiceResponse, kind: :request},
      {name: :list_lexicons, input: ListLexiconsRequest, output: ListLexiconsResponse, kind: :request},
      {name: :list_speech_synthesis_tasks, input: ListSpeechSynthesisTasksRequest, output: ListSpeechSynthesisTasksResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_lexicon, input: PutLexiconRequest, output: PutLexiconResponse, kind: :request},
      {name: :start_speech_synthesis_task, input: StartSpeechSynthesisTaskRequest, output: StartSpeechSynthesisTaskResponse, kind: :request},
      {name: :synthesize_speech, input: SynthesizeSpeechRequest, output: SynthesizeSpeechResponse, kind: :streaming},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
