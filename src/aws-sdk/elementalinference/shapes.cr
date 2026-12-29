require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ElementalInference
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The width and height of the output video. Used in SubtitlingConfig to
  # determine subtitle layout.
  class AspectRatio
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The width component of the aspect ratio (for example, 16 in a 16:9
    # ratio).
    member width : ::Int32, "width", required: true

    # **Required.**
    # The height component of the aspect ratio (for example, 9 in a 16:9
    # ratio).
    member height : ::Int32, "height", required: true

    define_shape_methods
  end

  class AssociateFeedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the feed.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # An identifier for the resource. This name must not resemble an ARN.
    #
    # The resource is the source media that the feed will process. The name
    # you assign should help you to later identify the source media that
    # belongs to the feed. In this way, you will know which source media to
    # push to the feed (using PutMedia).
    member associated_resource_name : ::String, "associatedResourceName", required: true

    # **Required.**
    # An array of one or more outputs that you want to add to this feed now,
    # to supplement any outputs that you specified when you created or
    # updated the feed.
    member outputs : ::Array(AWS::ElementalInference::CreateOutput), "outputs", required: true

    # Set to true if you want to do a dry run of the associate action.
    #
    # Elemental Inference will validate that the real request would succeed
    # without actually making any changes. A dry run catches errors such as
    # missing IAM permissions, quota limits exceeded, conflicting outputs,
    # and so on. If the dry run fails, the action returns a 4xx error code.
    # After you've fixed the errors, resubmit the request.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @associated_resource_name ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateFeedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the feed.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the feed.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::BedrockApi, BedrockApi,
    {InvokeModel, "INVOKE_MODEL", ""},
  )

  # An Amazon Bedrock model to invoke. Elemental Inference invokes the model
  # in your account by assuming the feed's access role, so a feed that runs
  # this function must specify an accessRoleArn. The invocation is subject
  # to your Amazon Bedrock quotas and appears on your bill.
  class BedrockFunctionTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Bedrock API to call. The only valid value is INVOKE_MODEL.
    member api : (AWS::ElementalInference::BedrockApi | ::String), "api", converter: AWS::ElementalInference::Converters::BedrockApi, required: true

    # **Required.**
    # The model to invoke. Specify one of the following:
    #
    # - A model ID.
    # - An inference profile ID.
    # - The ARN of a custom model.
    # - The ARN of a provisioned model.
    #
    # Elemental Inference invokes the model in the Region of the feed. To
    # use a model in other Regions, specify a cross-Region inference profile
    # ID. A custom or provisioned model must be in the Region of the feed.
    #
    # The request expression must produce a request body that this model
    # accepts, and the model must accept the kind of media that the request
    # expression references. For example, a text-only model can't accept a
    # request that references media.frames.
    member model : ::String, "model", required: true

    define_shape_methods
  end

  # A question that you ask Elemental Inference, which answers by choosing
  # one of its options. You specify it in the chooseOne array of a question
  # set.
  class ChooseOneQuestion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the question. The name must be unique among all the
    # questions in the version, across all question types. The name can be
    # up to 64 characters. It must start with a letter or an underscore, and
    # can contain only the letters A-Z and a-z, the digits 0-9, and
    # underscores.
    member name : ::String, "name", required: true

    # **Required.**
    # The text of the question. The text can be up to 256 bytes, encoded in
    # UTF-8. It can contain letters in any language, combining marks,
    # digits, spaces, and the following characters: `. , ? ! ' " ( ) - : ; /
    # & %`, plus the curly apostrophe and quotation marks (U+2019, U+201C,
    # and U+201D).
    member question : ::String, "question", required: true

    # **Required.**
    # The options that Elemental Inference chooses from. You can specify
    # from 2 to 26 options. The question counts as one item toward the limit
    # of 100 scored items in a version, regardless of how many options it
    # has.
    member options : ::Array(AWS::ElementalInference::QuestionOption), "options", required: true

    define_shape_methods
  end

  # The perClip trigger, which runs the function each time an event clipping
  # output reports events. Events that the output reports together share one
  # run, and media.clip.events contains all of them. To choose this trigger,
  # set perClip to an empty object.
  #
  # Specify clippingSettings to name the event clipping output that reports
  # the events. You can't use this trigger with a function that references
  # media.transcript or media.contextual.
  class ClipTrigger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # A type of OutputConfig, used when the output in a feed is for the clip
  # feature.
  class ClippingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string that you want Elemental Inference to always include in the
    # event clipping metadata for this output. The string might identify the
    # sports event in the source media, for example.
    member callback_metadata : ::String, "callbackMetadata"

    # The data source to map onto this clipping output. This parameter is
    # optional. When you include this parameter, Elemental Inference reads
    # the event data for the fixture that you specify, and includes that
    # data in the event clipping metadata for this output.
    #
    # If you omit this parameter, Elemental Inference doesn't map a data
    # source onto this output.
    member data_source_configuration : AWS::ElementalInference::DataSourceConfiguration, "dataSourceConfiguration"

    define_shape_methods
  end

  # The event clipping output on this feed that provides events for a
  # perClip trigger and media.clip for a function. Specify this structure
  # for a perClip trigger, and for a function that references media.clip on
  # a fixedInterval trigger.
  #
  # If the function output is ENABLED, the output that you name must also be
  # ENABLED.
  class ClippingSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an ENABLED event clipping output on this feed.
    member output_name : ::String, "outputName", required: true

    define_shape_methods
  end

  # Contains information about one competitor in a fixture. It is used in
  # the FixtureSummary that is in the SearchFixtures response.
  class Competitor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the competitor, as provided by the data source.
    member name : ::String, "name"

    # Specifies whether this competitor is the home side in the fixture. If
    # true, this competitor is the home side. If false, this competitor is
    # the away side.
    member is_home : ::Bool, "isHome"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be completed due to a conflict.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # One kind of media context that a function reads. Elemental Inference
  # derives this value from the media paths that the request expression
  # references:
  #
  # - FRAMES – Derived from media.frames.
  # - SUBTITLES – Derived from media.transcript.
  # - CONTEXTUAL_METADATA – Derived from media.contextual.
  # - CLIP_METADATA – Derived from media.clip.
  #
  # A request expression can reference at most one of SUBTITLES,
  # CONTEXTUAL_METADATA, and CLIP_METADATA, in addition to FRAMES.
  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::ContextType, ContextType,
    {Frames, "FRAMES", ""},
    {Subtitles, "SUBTITLES", ""},
    {ContextualMetadata, "CONTEXTUAL_METADATA", ""},
    {ClipMetadata, "CLIP_METADATA", ""},
  )

  # The output configuration settings for the contextual metadata feature.
  # Use this structure when the feed output generates metadata that
  # describes the media content.
  class ContextualMetadataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether Elemental Inference generates a descriptive summary
    # of the media content for this output, along with the objects and
    # actions that it detects. This setting is independent of
    # `extendedAnalysis`.
    #
    # Valid values:
    #
    # - ENABLED (default) – Elemental Inference populates the summary,
    #   objects, and actions fields, along with the IAB taxonomy and GARM
    #   suitability classifications.
    # - DISABLED – Elemental Inference doesn't populate the summary,
    #   objects, and actions fields.
    member summary_generation : (AWS::ElementalInference::SummaryGenerationMode | ::String), "summaryGeneration", converter: AWS::ElementalInference::Converters::SummaryGenerationMode

    # Specifies whether Elemental Inference generates extended analysis of
    # the media content for this output. Extended analysis identifies the
    # people, environments, brands, and on-screen text in the media content.
    # This setting is independent of `summaryGeneration`.
    #
    # Valid values:
    #
    # - ENABLED (default) – Elemental Inference populates the people,
    #   environments, brands, and on-screen text fields.
    # - DISABLED – Elemental Inference doesn't populate the people,
    #   environments, brands, and on-screen text fields.
    #
    # If you specify `customQuestions`, you must set this property to
    # DISABLED.
    member extended_analysis : (AWS::ElementalInference::ExtendedAnalysisMode | ::String), "extendedAnalysis", converter: AWS::ElementalInference::Converters::ExtendedAnalysisMode

    # The question sets that you ask Elemental Inference about each shot,
    # each scene, or both, in this output.
    #
    # If you specify customQuestions, you must also set extendedAnalysis to
    # DISABLED. If you omit extendedAnalysis, it defaults to ENABLED, and
    # the request fails.
    #
    # While a feed references a version of a question set, you can't delete
    # that version or the question set.
    member custom_questions : AWS::ElementalInference::CustomQuestionsConfig, "customQuestions"

    define_shape_methods
  end

  # The contextual metadata output on this feed that provides scenes for a
  # perScene trigger and media.contextual for a function. Specify this
  # structure for a perScene trigger, and for a function that references
  # media.contextual on a perShot trigger.
  #
  # If the function output is ENABLED, the output that you name must also be
  # ENABLED.
  class ContextualMetadataSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an ENABLED contextual metadata output on this feed.
    member output_name : ::String, "outputName", required: true

    define_shape_methods
  end

  class CreateDictionaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A user-friendly name for this dictionary.
    member name : ::String, "name", required: true

    # **Required.**
    # The language of the dictionary entries. Specify the language using an
    # ISO 639-2/T three-letter code. Supported values:
    #
    # - eng – English
    # - fra – French
    # - ita – Italian
    # - deu – German
    # - spa – Spanish
    # - por – Portuguese
    # - ara – Arabic
    member language : (AWS::ElementalInference::DictionaryLanguage | ::String), "language", converter: AWS::ElementalInference::Converters::DictionaryLanguage, required: true

    # The dictionary entries payload. Contains the custom words and phrases
    # for the dictionary. Maximum size is 40,960 characters.
    member entries : ::String, "entries"

    # Optional tags to associate with the dictionary.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateDictionaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that you specified in the request.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the dictionary.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A unique ID that Elemental Inference assigns to the dictionary.
    member id : ::String, "id", required: true

    # **Required.**
    # The language of the dictionary.
    member language : (AWS::ElementalInference::DictionaryLanguage | ::String), "language", converter: AWS::ElementalInference::Converters::DictionaryLanguage, required: true

    # **Required.**
    # The current status of the dictionary. After creation succeeds, the
    # status will be AVAILABLE.
    member status : (AWS::ElementalInference::DictionaryStatus | ::String), "status", converter: AWS::ElementalInference::Converters::DictionaryStatus, required: true

    # A list of feed IDs that reference this dictionary.
    member references : ::Array(::String), "references"

    # Any tags that you included when you created the dictionary.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateFeedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A user-friendly name for this feed.
    member name : ::String, "name", required: true

    # The ARN of an IAM role that Elemental Inference assumes to access
    # resources in your account on your behalf. For example, the smart crop
    # feature uses this role to read graphics-compositing templates from
    # your Amazon S3 bucket. You specify one access role for each feed.
    member access_role_arn : ::String, "accessRoleArn"

    # **Required.**
    # An array of outputs for this feed. Each output represents a specific
    # Elemental Inference feature. For example, there is one output type for
    # the smart crop feature. You must specify at least one output, but you
    # can later add outputs using AssociateFeed, or add, modify, and delete
    # outputs using UpdateFeed.
    member outputs : ::Array(AWS::ElementalInference::CreateOutput), "outputs", required: true

    # Optional tags. You can also add tags later, using TagResource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateFeedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique ARN that Elemental Inference assigns to the feed.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name that you specified in the request.
    member name : ::String, "name", required: true

    # **Required.**
    # A unique ID that Elemental Inference assigns to the feed.
    member id : ::String, "id", required: true

    # **Required.**
    # An array of endpoints for the feed. Typically, there is only one
    # endpoint. The feed receives source media at this endpoint (when the
    # calling application calls PutMedia) and returns the resulting metadata
    # to this endpoint (when the calling application calls GetMetadata).
    member data_endpoints : ::Array(::String), "dataEndpoints", required: true

    # **Required.**
    # Repeats the outputs that you specified in the request.
    member outputs : ::Array(AWS::ElementalInference::GetOutput), "outputs", required: true

    # **Required.**
    # The current status of the feed. After creation of the feed has
    # succeeded, the status will be AVAILABLE.
    member status : (AWS::ElementalInference::FeedStatus | ::String), "status", converter: AWS::ElementalInference::Converters::FeedStatus, required: true

    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that you specified in the request. This property
    # is absent if you didn't specify an IAM role.
    member access_role_arn : ::String, "accessRoleArn"

    # The association for this feed. When you create the feed, this property
    # is empty. You must associate a resource with the feed using
    # AssociateFeed or UpdateFeed.
    member association : AWS::ElementalInference::FeedAssociation, "association"

    # Any tags that you included when you created the feed.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for this function.
    member name : ::String, "name", required: true

    # **Required.**
    # The destination for the request that the function builds.
    member target : AWS::ElementalInference::FunctionTarget::Type, "target", converter: AWS::ElementalInference::FunctionTarget, required: true

    # **Required.**
    # The JSONata expression that builds the request. Elemental Inference
    # evaluates it against the media object of the feed, which holds the
    # media and metadata that the function asked for. Maximum length: 5,120
    # characters.
    #
    # When you save the function, Elemental Inference evaluates the
    # expression against sample media and rejects it if the evaluation
    # fails. For a Bedrock target, the result must be a JSON object;
    # Elemental Inference doesn't check that the object is a valid request
    # body for the model. The expression can reference at most one of
    # media.transcript, media.contextual, and media.clip. For a passthrough
    # target, it can't reference media.frames.
    member request_expression : ::String, "requestExpression", required: true

    # The JSONata expression that selects what to store. Elemental Inference
    # evaluates it against the result as its root: the model response for a
    # Bedrock target, or the output of the request expression for a
    # passthrough target. If a function has no response expression,
    # Elemental Inference stores the entire result. Maximum length: 5,120
    # characters.
    #
    # When you save the function, Elemental Inference checks that the
    # expression is valid JSONata. For a passthrough target, it also
    # evaluates the request and response expressions together against sample
    # media, and rejects them if they produce no value.
    member response_expression : ::String, "responseExpression"

    # The description of the function. Maximum length: 1,024 characters.
    member description : ::String, "description"

    # Specifies whether Elemental Inference also sends this function's
    # results to Amazon EventBridge. Elemental Inference sends a result only
    # when the result is a JSON object with a top-level `eventBridge` field
    # set to `true`. It sends the result, unchanged, as a Function Metadata
    # Generated event to the default event bus in your account, after the
    # result is available from GetMetadata. If the result is larger than 64
    # KB, the event has `resultOmitted` set to `true` in place of the
    # result.
    #
    # Valid values:
    #
    # - ENABLED – Elemental Inference sends each marked result as an
    #   event.
    # - DISABLED (default) – Elemental Inference doesn't send events.
    #
    # For a Bedrock target, ENABLED requires a response expression, because
    # the model response itself never has a top-level `eventBridge` field. A
    # feed output that runs a function with ENABLED can't use a
    # fixedInterval trigger shorter than 4 seconds.
    member event_bridge_delivery : (AWS::ElementalInference::EventBridgeDeliveryMode | ::String), "eventBridgeDelivery", converter: AWS::ElementalInference::Converters::EventBridgeDeliveryMode

    # The tags to associate with this function.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", target="
      @target.inspect(io)
      io << ", request_expression="
      io << "[REDACTED]"
      io << ", response_expression="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", event_bridge_delivery="
      @event_bridge_delivery.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the function.
    member name : ::String, "name", required: true

    # **Required.**
    # The destination for the request that the function builds.
    member target : AWS::ElementalInference::FunctionTarget::Type, "target", converter: AWS::ElementalInference::FunctionTarget, required: true

    # **Required.**
    # The JSONata expression that builds the request. Elemental Inference
    # evaluates it against the media object of the feed, which holds the
    # media and metadata that the function asked for.
    member request_expression : ::String, "requestExpression", required: true

    # **Required.**
    # The ARN of the function.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the function.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of the function. A successful request returns CREATING. The
    # function is ready to use as soon as the request succeeds.
    member status : (AWS::ElementalInference::FunctionStatus | ::String), "status", converter: AWS::ElementalInference::Converters::FunctionStatus, required: true

    # The JSONata expression that selects what to store. Elemental Inference
    # evaluates it against the result as its root: the model response for a
    # Bedrock target, or the output of the request expression for a
    # passthrough target. If a function has no response expression,
    # Elemental Inference stores the entire result.
    member response_expression : ::String, "responseExpression"

    # The description of the function.
    member description : ::String, "description"

    # Indicates whether Elemental Inference also sends this function's
    # results to Amazon EventBridge. With ENABLED, each result that is a
    # JSON object with a top-level `eventBridge` field set to `true` is also
    # sent as a Function Metadata Generated event to the default event bus
    # in your account.
    member event_bridge_delivery : (AWS::ElementalInference::EventBridgeDeliveryMode | ::String), "eventBridgeDelivery", default: AWS::ElementalInference::EventBridgeDeliveryMode::Disabled, converter: AWS::ElementalInference::Converters::EventBridgeDeliveryMode

    # The IDs of the feeds that have a function output, enabled or disabled,
    # that references this function. While this list isn't empty, the
    # function can't be deleted, and its name and target can't be changed.
    member references : ::Array(::String), "references"

    # The kinds of media context that this function uses. Elemental
    # Inference derives this field from the media paths that the request
    # expression references; you can't set it. An empty list means that the
    # expression references no media, so Elemental Inference supplies none
    # at run time.
    member context_types : ::Array((AWS::ElementalInference::ContextType | ::String)), "contextTypes", converter: ::JSON::ArrayConverter(AWS::ElementalInference::Converters::ContextType)

    # The tags associated with the function.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", target="
      @target.inspect(io)
      io << ", request_expression="
      io << "[REDACTED]"
      io << ", arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", response_expression="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", event_bridge_delivery="
      @event_bridge_delivery.inspect(io)
      io << ", references="
      @references.inspect(io)
      io << ", context_types="
      @context_types.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Contains configuration information about one output in a feed. It is
  # used in the AssociateFeed and the CreateFeed actions.
  class CreateOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the output.
    member name : ::String, "name", required: true

    # **Required.**
    # A typed property for an output in a feed. It identifies the action for
    # Elemental Inference to perform. It also provides a repository for the
    # results of that action. For example, CroppingConfig output will
    # contain the metadata for the crop feature.
    member output_config : AWS::ElementalInference::OutputConfig::Type, "outputConfig", converter: AWS::ElementalInference::OutputConfig, required: true

    # **Required.**
    # The status to assign to the output.
    member status : (AWS::ElementalInference::OutputStatus | ::String), "status", converter: AWS::ElementalInference::Converters::OutputStatus, required: true

    # A description for the output.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateQuestionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of questions that Elemental Inference answers with yes or no.
    # You can specify up to 50 yesNo questions. An empty array is the same
    # as omitting this property.
    member yes_no : ::Array(AWS::ElementalInference::YesNoQuestion), "yesNo"

    # An array of questions that you ask about each of their options.
    # Elemental Inference answers yes or no for each option. You can specify
    # up to 10 yesNoPerOption questions. An empty array is the same as
    # omitting this property.
    member yes_no_per_option : ::Array(AWS::ElementalInference::YesNoPerOptionQuestion), "yesNoPerOption"

    # An array of questions that Elemental Inference answers by choosing one
    # of their options. You can specify up to 10 chooseOne questions. An
    # empty array is the same as omitting this property.
    member choose_one : ::Array(AWS::ElementalInference::ChooseOneQuestion), "chooseOne"

    # **Required.**
    # A user-friendly name for this question set.
    member name : ::String, "name", required: true

    # Optional tags to associate with the question set. You can also add
    # tags later, using TagResource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateQuestionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the question set.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A unique ID that Elemental Inference assigns to the question set.
    member id : ::String, "id", required: true

    # **Required.**
    # The name that you specified in the request.
    member name : ::String, "name", required: true

    # **Required.**
    # The version that this response describes. For CreateQuestionSet, the
    # version is always DRAFT.
    member version : ::String, "version", required: true

    # **Required.**
    # The SHA-256 hash of the DRAFT version, as 64 lowercase hexadecimal
    # characters. The hash covers the name of the question set and its
    # questions. You can specify this value in a CreateQuestionSetVersion
    # request, so that Elemental Inference publishes DRAFT only if it hasn't
    # changed.
    member sha256 : ::String, "sha256", required: true

    # The yesNo questions that you specified in the request, in the order
    # that you specified them. Elemental Inference doesn't return this
    # property if the request didn't include any yesNo questions.
    member yes_no : ::Array(AWS::ElementalInference::YesNoQuestion), "yesNo"

    # The yesNoPerOption questions that you specified in the request, in the
    # order that you specified them. Elemental Inference doesn't return this
    # property if the request didn't include any yesNoPerOption questions.
    member yes_no_per_option : ::Array(AWS::ElementalInference::YesNoPerOptionQuestion), "yesNoPerOption"

    # The chooseOne questions that you specified in the request, in the
    # order that you specified them. Elemental Inference doesn't return this
    # property if the request didn't include any chooseOne questions.
    member choose_one : ::Array(AWS::ElementalInference::ChooseOneQuestion), "chooseOne"

    # The description of the version. Elemental Inference doesn't return
    # this property for CreateQuestionSet, because the DRAFT version has no
    # description.
    member description : ::String, "description"

    # The number of the highest version that you have published for this
    # question set. Elemental Inference doesn't return this property for
    # CreateQuestionSet, because a new question set has no published
    # versions.
    member latest_version : ::String, "latestVersion"

    # A list of feed IDs that reference this version of the question set.
    # For a new question set, the list is empty.
    member references : ::Array(::String), "references"

    # Any tags that you included when you created the question set.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateQuestionSetVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the question set whose DRAFT version you want to publish.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The SHA-256 hash of the DRAFT version that you want to publish, as
    # returned by GetQuestionSet or UpdateQuestionSet. If you specify this
    # value, Elemental Inference publishes DRAFT only if its current hash
    # matches. If it doesn't match, because DRAFT changed after you
    # retrieved it, the request fails with ConflictException.
    #
    # If you don't specify this value, Elemental Inference publishes DRAFT
    # as it is when it receives the request.
    member sha256 : ::String, "sha256"

    # A description of the new version. You can't change the description
    # after Elemental Inference publishes the version. If DRAFT hasn't
    # changed since the latest version, Elemental Inference ignores this
    # value and returns the latest version with its existing description.
    #
    # The description can be up to 256 characters. It can contain the
    # letters A-Z and a-z, the digits 0-9, underscores, spaces, and the
    # following characters: `- . ' , @ : ;`.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateQuestionSetVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the question set.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the question set.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the question set at this version.
    member name : ::String, "name", required: true

    # **Required.**
    # The number of the version that Elemental Inference published. If DRAFT
    # hadn't changed since the latest version, this is the number of that
    # existing version.
    member version : ::String, "version", required: true

    # **Required.**
    # The SHA-256 hash of the version, as 64 lowercase hexadecimal
    # characters. It's the same as the hash of the DRAFT version that
    # Elemental Inference published.
    member sha256 : ::String, "sha256", required: true

    # The yesNo questions in this version. Elemental Inference doesn't
    # return this property if the version has no yesNo questions.
    member yes_no : ::Array(AWS::ElementalInference::YesNoQuestion), "yesNo"

    # The yesNoPerOption questions in this version. Elemental Inference
    # doesn't return this property if the version has no yesNoPerOption
    # questions.
    member yes_no_per_option : ::Array(AWS::ElementalInference::YesNoPerOptionQuestion), "yesNoPerOption"

    # The chooseOne questions in this version. Elemental Inference doesn't
    # return this property if the version has no chooseOne questions.
    member choose_one : ::Array(AWS::ElementalInference::ChooseOneQuestion), "chooseOne"

    # The description of the version. For a new version, this is the
    # description that you specified in the request. If DRAFT hadn't changed
    # since the latest version, this is the description of that existing
    # version. Elemental Inference doesn't return this property if the
    # version has no description.
    member description : ::String, "description"

    # The number of the highest version that you have published for this
    # question set. It's the same as version.
    member latest_version : ::String, "latestVersion"

    # A list of feed IDs that reference this version of the question set.
    # For a new version, the list is empty.
    member references : ::Array(::String), "references"

    # Any tags associated with the question set.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateScheduleActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ID of the feed that you want to add the schedule action
    # to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # A name for the schedule action. The name must be unique within the
    # feed. You can reuse the name of an action that you deleted.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # Specifies when the action runs.
    member start_configuration : AWS::ElementalInference::ScheduleActionStartConfiguration::Type, "startConfiguration", converter: AWS::ElementalInference::ScheduleActionStartConfiguration, required: true

    # **Required.**
    # Specifies the list of configuration changes that you want to make to
    # the feed. Elemental Inference applies all the operations in an action
    # together, in the order that you specify them. If any operation fails,
    # Elemental Inference doesn't apply any of them.
    member operations : ::Array(AWS::ElementalInference::ScheduleActionOperation::Type), "operations", converter: AWS::ElementalInference::ScheduleActionOperation::JSONArrayConverter, required: true

    define_shape_methods
  end

  class CreateScheduleActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that you specified.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # Specifies when the action runs.
    member start_configuration : AWS::ElementalInference::ScheduleActionStartConfiguration::Type, "startConfiguration", converter: AWS::ElementalInference::ScheduleActionStartConfiguration, required: true

    # **Required.**
    # The configuration changes that the action makes to the feed.
    member operations : ::Array(AWS::ElementalInference::ScheduleActionOperation::Type), "operations", converter: AWS::ElementalInference::ScheduleActionOperation::JSONArrayConverter, required: true

    # **Required.**
    # The status of the action. After you create the action successfully,
    # Elemental Inference sets the status to PENDING.
    member status : (AWS::ElementalInference::ScheduleActionStatus | ::String), "status", converter: AWS::ElementalInference::Converters::ScheduleActionStatus, required: true

    # A description of why the action failed. Elemental Inference returns
    # this property only when the status is FAILED.
    member error : AWS::ElementalInference::ScheduleActionError, "error"

    define_shape_methods
  end

  # A type of OutputConfig, used when the output in a feed is for the crop
  # feature.
  class CroppingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of template groups for the crop output. Each template group
    # provides the graphics-compositing templates that Elemental Inference
    # applies to the cropped video. You can specify from 1 to 4 template
    # groups.
    member template_groups : ::Array(AWS::ElementalInference::TemplateGroup), "templateGroups"

    define_shape_methods
  end

  # The question sets that you ask Elemental Inference about the media in a
  # contextual metadata output. You must specify at least one of shot or
  # scene. They can reference the same version of the same question set.
  class CustomQuestionsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The version of a question set to ask Elemental Inference about each
    # shot.
    member shot : AWS::ElementalInference::QuestionSetReference, "shot"

    # The version of a question set to ask Elemental Inference about each
    # scene.
    member scene : AWS::ElementalInference::QuestionSetReference, "scene"

    define_shape_methods
  end

  # Contains the data source configuration for a clipping output. It
  # identifies the fixture whose event data Elemental Inference maps onto
  # the clipping metadata. It is used in the dataSourceConfiguration
  # property of a ClippingConfig.
  class DataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the fixture whose event data you want Elemental Inference to
    # map onto this clipping output. The fixture should be the sports event
    # in the source media that the feed is processing.
    #
    # To obtain this ID, use the SearchFixtures operation to find the
    # fixture, then use the fixtureId from the matching FixtureSummary.
    member fixture_id : ::String, "fixtureId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::DataSourceSport, DataSourceSport,
    {Basketball, "basketball", ""},
    {AmericanFootball, "american-football", ""},
    {IceHockey, "ice-hockey", ""},
    {Soccer, "soccer", ""},
  )

  class DeleteDictionaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the dictionary to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteDictionaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the deleted dictionary.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the deleted dictionary.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of the dictionary after deletion.
    member status : (AWS::ElementalInference::DictionaryStatus | ::String), "status", converter: AWS::ElementalInference::Converters::DictionaryStatus, required: true

    define_shape_methods
  end

  class DeleteFeedPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the feed whose policy you want to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteFeedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the feed.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteFeedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the deleted feed.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the deleted feed.
    member id : ::String, "id", required: true

    # **Required.**
    # The current status of the feed. When deletion of the feed has
    # succeeded, the status will be DELETED.
    member status : (AWS::ElementalInference::FeedStatus | ::String), "status", converter: AWS::ElementalInference::Converters::FeedStatus, required: true

    define_shape_methods
  end

  class DeleteFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the function.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the function.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the function.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of the function. A successful request returns DELETING.
    # Elemental Inference removes the function before it returns the
    # response.
    member status : (AWS::ElementalInference::FunctionStatus | ::String), "status", converter: AWS::ElementalInference::Converters::FunctionStatus, required: true

    define_shape_methods
  end

  class DeleteQuestionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the question set to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteQuestionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the deleted question set.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the deleted question set.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DeleteQuestionSetVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the question set that contains the version.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The number of the published version to delete. You can't specify
    # DRAFT.
    member question_set_version : ::String, "questionSetVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "questionSetVersion"}

    define_shape_methods
  end

  class DeleteQuestionSetVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteScheduleActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the feed that holds the schedule action.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The name of the schedule action that you want to delete.
    member action_name : ::String, "actionName", ignore_serialize: true, required: true, http: {location: :query, wire: "actionName"}

    define_shape_methods
  end

  class DeleteScheduleActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schedule action that Elemental Inference deleted.
    member action_name : ::String, "actionName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::DictionaryLanguage, DictionaryLanguage,
    {Eng, "eng", ""},
    {Fra, "fra", ""},
    {Ita, "ita", ""},
    {Deu, "deu", ""},
    {Spa, "spa", ""},
    {Por, "por", ""},
    {Ara, "ara", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::DictionaryStatus, DictionaryStatus,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Referenced, "REFERENCED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Contains summary information about a dictionary. Used in the
  # ListDictionaries response.
  class DictionarySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the dictionary.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the dictionary.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the dictionary.
    member name : ::String, "name", required: true

    # **Required.**
    # The language of the dictionary.
    member language : (AWS::ElementalInference::DictionaryLanguage | ::String), "language", converter: AWS::ElementalInference::Converters::DictionaryLanguage, required: true

    # **Required.**
    # The status of the dictionary.
    member status : (AWS::ElementalInference::DictionaryStatus | ::String), "status", converter: AWS::ElementalInference::Converters::DictionaryStatus, required: true

    define_shape_methods
  end

  class DisassociateFeedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the feed where you want to release the resource.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The name of the resource currently associated with the feed.
    member associated_resource_name : ::String, "associatedResourceName", required: true

    # Set to true if you want to do a dry run of the disassociate action.
    #
    # Elemental Inference will validate that the real request would succeed
    # without actually making any changes. A dry run catches errors such as
    # missing IAM permissions. If the dry run fails, the action returns a
    # 4xx error code.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @associated_resource_name ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisassociateFeedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the feed.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the feed.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # Whether Elemental Inference sends a function's marked results to Amazon
  # EventBridge.
  #
  # - ENABLED – Elemental Inference sends each result that is a JSON
  #   object with a top-level `eventBridge` field set to `true` as an event.
  # - DISABLED – Elemental Inference doesn't send events.
  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::EventBridgeDeliveryMode, EventBridgeDeliveryMode,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class ExportDictionaryEntriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the dictionary whose entries you want to export.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class ExportDictionaryEntriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The dictionary entries payload.
    member entries : ::String, "entries"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::ExtendedAnalysisMode, ExtendedAnalysisMode,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains information about the resource that is associated with a feed.
  # It is used in the FeedSummary that is used in the response of a
  # ListFeeds action.
  class FeedAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the associated resource.
    member associated_resource_name : ::String, "associatedResourceName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::FeedStatus, FeedStatus,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Archived, "ARCHIVED", ""},
  )

  # Contains configuration information about a feed. It is used in the
  # ListFeeds response.
  class FeedSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the feed.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the feed.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the feed
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the feed.
    member status : (AWS::ElementalInference::FeedStatus | ::String), "status", converter: AWS::ElementalInference::Converters::FeedStatus, required: true

    # The resource, if any, associated with the feed.
    member association : AWS::ElementalInference::FeedAssociation, "association"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::FilterName, FilterName,
    {Competitor, "COMPETITOR", ""},
  )

  # The settings of the fixedInterval trigger, which runs the function once
  # for every intervalSeconds of content. A function that references
  # media.transcript must use this trigger. You can't use this trigger with
  # a function that references media.contextual.
  #
  # If the function references media.transcript, specify subtitlingSettings.
  # If the function references media.clip, specify clippingSettings. Each
  # run then receives the events that the event clipping output reported
  # during the interval, in media.clip.events.
  class FixedIntervalTrigger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The amount of content, in seconds, between runs of the function. Valid
    # range: 1 to 60. For a function with eventBridgeDelivery set to
    # ENABLED, the minimum is 4.
    member interval_seconds : ::Int32, "intervalSeconds", required: true

    define_shape_methods
  end

  # Sets the time at which a schedule action runs once. This is a type of
  # ScheduleActionStartConfiguration.
  class FixedModeScheduleActionStartSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The UTC time at which the action runs. Specify the time in whole
    # seconds. For the range of times that you can specify, see the AWS
    # Elemental Inference User Guide.
    #
    # This time is approximate. The change can take a few minutes to take
    # effect on the media that the feed is processing.
    member scheduled_at : ::Time, "scheduledAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Contains information about one fixture. It is used in the SearchFixtures
  # response.
  #
  # Elemental Inference relays the information in this structure from the
  # data source, so that you can identify the fixture that matches your
  # source media.
  class FixtureSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the fixture. Specify this ID in the clipping output of a
    # feed, to identify the fixture whose event data you want Elemental
    # Inference to map onto the clipping metadata.
    member fixture_id : ::String, "fixtureId", required: true

    # **Required.**
    # The name of the fixture, as provided by the data source. For example,
    # the names of the two competing teams.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the fixture in its lifecycle, as provided by the data
    # source. For example, Scheduled or Completed.
    member status : ::String, "status", required: true

    # **Required.**
    # An array of the competitors (the teams or individuals) in the fixture.
    member competitors : ::Array(AWS::ElementalInference::Competitor), "competitors", required: true

    # The group that the fixture belongs to, such as the competition,
    # league, or tournament. The data source doesn't provide this
    # information for every fixture.
    member fixture_group : ::String, "fixtureGroup"

    # The scheduled start time of the fixture, as provided by the data
    # source. The actual start time might differ.
    member scheduled_start : ::Time, "scheduledStart", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::FrameSamplingMode, FrameSamplingMode,
    {First, "FIRST", ""},
    {Uniform, "UNIFORM", ""},
    {Last, "LAST", ""},
  )

  # Specifies how Elemental Inference chooses frames from the media of each
  # run, and how many frames it chooses. The media of a run is the interval,
  # shot, scene, or clips that the run covers.
  class FrameSamplingStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Which frames of the window to send: FIRST (the first frames), UNIFORM
    # (frames spread evenly across the window), or LAST (the last frames).
    member mode : (AWS::ElementalInference::FrameSamplingMode | ::String), "mode", converter: AWS::ElementalInference::Converters::FrameSamplingMode, required: true

    # The number of frames to send on each run. Valid range: 1 to 64. The
    # default is 1. Each frame adds to the size of the model request and to
    # what the model charges for it.
    member count : ::Int32, "count"

    define_shape_methods
  end

  # The frames that a function receives in media.frames on each run: which
  # frames, how many, and at what size. Elemental Inference applies these
  # settings only to a function that references media.frames.
  #
  # When you add or change the function output, Elemental Inference
  # estimates the size of the frames and rejects settings whose frames won't
  # fit in one model request. To send more frames in each request, specify a
  # smaller frameSize.
  class FrameSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The method for choosing which frames to send.
    member frame_sampling : AWS::ElementalInference::FrameSamplingStrategy, "frameSampling", required: true

    # The size to resize each frame to. If you omit this structure, frames
    # keep their source size. Smaller frames reduce the size of the model
    # request.
    member frame_size : AWS::ElementalInference::FrameSize, "frameSize"

    define_shape_methods
  end

  # The dimensions, in pixels, of each frame that a function sends.
  # Elemental Inference resizes each frame to exactly this width and height.
  class FrameSize
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The width of each frame, in pixels. Valid range: 1 to 1280.
    member width_pixels : ::Int32, "widthPixels", required: true

    # **Required.**
    # The height of each frame, in pixels. Valid range: 1 to 720.
    member height_pixels : ::Int32, "heightPixels", required: true

    define_shape_methods
  end

  # The output configuration settings for a function. Use this structure to
  # run a function on this feed. The name of the output is the name that you
  # pass to GetMetadata to read the results.
  #
  # Include the settings that the function's media context and trigger
  # require. Elemental Inference ignores settings that neither uses. It also
  # rejects settings whose frames are estimated to exceed the size of a
  # single model request.
  #
  # A feed that has an enabled function output must also have an enabled
  # cropping, clipping, subtitling, or contextual metadata output. A feed
  # that runs a function with a Bedrock target must specify an
  # accessRoleArn.
  class FunctionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the function to run. The function must exist in the same
    # account and the same Region as the feed.
    member function_arn : ::String, "functionArn", required: true

    # **Required.**
    # Determines when the function runs.
    member trigger : AWS::ElementalInference::Trigger::Type, "trigger", converter: AWS::ElementalInference::Trigger, required: true

    # The frames to send on each run: how many, which ones, and at what
    # size. Applies to a function that references media.frames. If you omit
    # this structure, Elemental Inference sends the first frame of the
    # window, at its source size.
    member frame_settings : AWS::ElementalInference::FrameSettings, "frameSettings"

    # The smart subtitles output on this feed to read the transcript from.
    # Required for a function that references media.transcript.
    member subtitling_settings : AWS::ElementalInference::SubtitlingSettings, "subtitlingSettings"

    # The contextual metadata output on this feed to read scenes and
    # classifications from. Required for a perScene trigger, and for a
    # function that references media.contextual on a perShot trigger.
    member contextual_metadata_settings : AWS::ElementalInference::ContextualMetadataSettings, "contextualMetadataSettings"

    # The event clipping output on this feed to read clips from. Required
    # for a perClip trigger, and for a function that references media.clip.
    member clipping_settings : AWS::ElementalInference::ClippingSettings, "clippingSettings"

    define_shape_methods
  end

  # The status of a function.
  #
  # - CREATING – CreateFunction returns this status. The function is ready
  #   to use as soon as the request succeeds.
  # - AVAILABLE – No feed references the function. Every property can be
  #   changed, and the function can be deleted.
  # - REFERENCED – At least one feed references the function, so the
  #   function can't be deleted. Only the expressions and the description
  #   can be changed, and eventBridgeDelivery can be set to DISABLED but not
  #   to ENABLED. The request expression must keep referencing the same
  #   media context.
  # - DELETING – DeleteFunction returns this status. The function is
  #   removed as soon as the request succeeds.
  # - DELETED – Not currently returned.
  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::FunctionStatus, FunctionStatus,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Referenced, "REFERENCED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Contains identifying and configuration details for a function, including
  # its name, target, status, and derived media context.
  class FunctionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the function.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the function.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the function.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the function.
    member status : (AWS::ElementalInference::FunctionStatus | ::String), "status", converter: AWS::ElementalInference::Converters::FunctionStatus, required: true

    # The description of the function.
    member description : ::String, "description"

    # The destination for the request that the function builds.
    member target : AWS::ElementalInference::FunctionTarget::Type, "target", converter: AWS::ElementalInference::FunctionTarget

    # The kinds of media context that this function uses. Elemental
    # Inference derives this field from the media paths that the request
    # expression references; you can't set it. An empty list means that the
    # expression references no media, so Elemental Inference supplies none
    # at run time.
    member context_types : ::Array((AWS::ElementalInference::ContextType | ::String)), "contextTypes", converter: ::JSON::ArrayConverter(AWS::ElementalInference::Converters::ContextType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", target="
      @target.inspect(io)
      io << ", context_types="
      @context_types.inspect(io)
      io << ">"
    end
  end

  # The destination for the request that a function builds. Specify exactly
  # one member.
  module FunctionTarget
    module Readers
      define_variant_readers(
        {as_bedrock, Variants::Bedrock, AWS::ElementalInference::BedrockFunctionTarget},
        {as_passthrough, Variants::Passthrough, AWS::ElementalInference::PassthroughFunctionTarget},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Send the request to an Amazon Bedrock model.
      class Bedrock
        getter value : AWS::ElementalInference::BedrockFunctionTarget

        def initialize(@value : AWS::ElementalInference::BedrockFunctionTarget)
        end

        include Readers
        override_variant_reader(as_bedrock, AWS::ElementalInference::BedrockFunctionTarget)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::BedrockFunctionTarget.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Send the request nowhere. Use this target to reshape the metadata that
      # Elemental Inference already produces, with no model invocation and no
      # model charges.
      class Passthrough
        getter value : AWS::ElementalInference::PassthroughFunctionTarget

        def initialize(@value : AWS::ElementalInference::PassthroughFunctionTarget)
        end

        include Readers
        override_variant_reader(as_passthrough, AWS::ElementalInference::PassthroughFunctionTarget)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::PassthroughFunctionTarget.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Bedrock | Variants::Passthrough | Unknown

    define_variant_factories(
      {bedrock, Bedrock, AWS::ElementalInference::BedrockFunctionTarget},
      {passthrough, Passthrough, AWS::ElementalInference::PassthroughFunctionTarget},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "bedrock"     then Variants::Bedrock.new(pull)
                 when "passthrough" then Variants::Passthrough.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FunctionTarget",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FunctionTarget",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Bedrock     then "bedrock"
              in Variants::Passthrough then "passthrough"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ElementalInference::FunctionTarget::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ElementalInference::FunctionTarget.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ElementalInference::FunctionTarget.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ElementalInference::FunctionTarget.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ElementalInference::FunctionTarget.to_json(__v, json) } }
        end
      end
    end
  end

  struct GatewayTimedOutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request timed out before the service returned a response. This is a
  # temporary condition. Retry the request. If the problem persists, contact
  # AWS Support.
  class GatewayTimedOutException < ServiceError
    json_error GatewayTimedOutExceptionPayload, message: message, message_key: "message"
  end

  class GetDictionaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the dictionary to retrieve.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetDictionaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dictionary.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the dictionary.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the dictionary.
    member id : ::String, "id", required: true

    # **Required.**
    # The language of the dictionary.
    member language : (AWS::ElementalInference::DictionaryLanguage | ::String), "language", converter: AWS::ElementalInference::Converters::DictionaryLanguage, required: true

    # **Required.**
    # The current status of the dictionary.
    member status : (AWS::ElementalInference::DictionaryStatus | ::String), "status", converter: AWS::ElementalInference::Converters::DictionaryStatus, required: true

    # A list of feed IDs that reference this dictionary.
    member references : ::Array(::String), "references"

    # The tags associated with the dictionary.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetFeedPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the feed whose policy you want to retrieve.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetFeedPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource-based policy document attached to the feed.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class GetFeedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the feed to query.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetFeedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the feed.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the feed.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the feed.
    member id : ::String, "id", required: true

    # **Required.**
    # The dataEndpoints of the feed.
    member data_endpoints : ::Array(::String), "dataEndpoints", required: true

    # **Required.**
    # An array of the outputs in the feed.
    member outputs : ::Array(AWS::ElementalInference::GetOutput), "outputs", required: true

    # **Required.**
    # The status of the feed.
    member status : (AWS::ElementalInference::FeedStatus | ::String), "status", converter: AWS::ElementalInference::Converters::FeedStatus, required: true

    # The Amazon Resource Name (ARN) of an AWS Identity and Access
    # Management (IAM) role that Elemental Inference assumes. Elemental
    # Inference uses this role to access resources in your account on your
    # behalf. This property is absent if the feed doesn't have an IAM role.
    member access_role_arn : ::String, "accessRoleArn"

    # Information about the resource that is associated with the feed. It's
    # possible that there is no associated resource. This is not an error.
    member association : AWS::ElementalInference::FeedAssociation, "association"

    # A list of the tags, if any, for the feed.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetFixtureRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the fixture to retrieve, as returned by SearchFixtures.
    member fixture_id : ::String, "fixtureId", ignore_serialize: true, required: true, http: {location: :label, wire: "fixtureId"}

    define_shape_methods
  end

  class GetFixtureResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID that you specified in the request.
    member fixture_id : ::String, "fixtureId", required: true

    # **Required.**
    # The name of the fixture, as provided by the data source. For example,
    # the names of the two competing teams.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the fixture in its lifecycle, as provided by the data
    # source. For example, Scheduled or Completed.
    member status : ::String, "status", required: true

    # **Required.**
    # An array of the competitors (the teams or individuals) in the fixture.
    member competitors : ::Array(AWS::ElementalInference::Competitor), "competitors", required: true

    # The group that the fixture belongs to, such as the competition,
    # league, or tournament. The data source doesn't provide this
    # information for every fixture.
    member fixture_group : ::String, "fixtureGroup"

    # The scheduled start time of the fixture, as provided by the data
    # source. The actual start time might differ.
    member scheduled_start : ::Time, "scheduledStart", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the function.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the function.
    member name : ::String, "name", required: true

    # **Required.**
    # The destination for the request that the function builds.
    member target : AWS::ElementalInference::FunctionTarget::Type, "target", converter: AWS::ElementalInference::FunctionTarget, required: true

    # **Required.**
    # The JSONata expression that builds the request. Elemental Inference
    # evaluates it against the media object of the feed, which holds the
    # media and metadata that the function asked for.
    member request_expression : ::String, "requestExpression", required: true

    # **Required.**
    # The ARN of the function.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the function.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of the function.
    member status : (AWS::ElementalInference::FunctionStatus | ::String), "status", converter: AWS::ElementalInference::Converters::FunctionStatus, required: true

    # The JSONata expression that selects what to store. Elemental Inference
    # evaluates it against the result as its root: the model response for a
    # Bedrock target, or the output of the request expression for a
    # passthrough target. If a function has no response expression,
    # Elemental Inference stores the entire result.
    member response_expression : ::String, "responseExpression"

    # The description of the function.
    member description : ::String, "description"

    # Indicates whether Elemental Inference also sends this function's
    # results to Amazon EventBridge. With ENABLED, each result that is a
    # JSON object with a top-level `eventBridge` field set to `true` is also
    # sent as a Function Metadata Generated event to the default event bus
    # in your account.
    member event_bridge_delivery : (AWS::ElementalInference::EventBridgeDeliveryMode | ::String), "eventBridgeDelivery", default: AWS::ElementalInference::EventBridgeDeliveryMode::Disabled, converter: AWS::ElementalInference::Converters::EventBridgeDeliveryMode

    # The IDs of the feeds that have a function output, enabled or disabled,
    # that references this function. While this list isn't empty, the
    # function can't be deleted, and its name and target can't be changed.
    member references : ::Array(::String), "references"

    # The kinds of media context that this function uses. Elemental
    # Inference derives this field from the media paths that the request
    # expression references; you can't set it. An empty list means that the
    # expression references no media, so Elemental Inference supplies none
    # at run time.
    member context_types : ::Array((AWS::ElementalInference::ContextType | ::String)), "contextTypes", converter: ::JSON::ArrayConverter(AWS::ElementalInference::Converters::ContextType)

    # The tags associated with the function.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", target="
      @target.inspect(io)
      io << ", request_expression="
      io << "[REDACTED]"
      io << ", arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", response_expression="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", event_bridge_delivery="
      @event_bridge_delivery.inspect(io)
      io << ", references="
      @references.inspect(io)
      io << ", context_types="
      @context_types.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Contains configuration information about one output in a feed. It is
  # used in the GetFeed response.
  class GetOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the output.
    member name : ::String, "name", required: true

    # **Required.**
    # A typed property for an output in a feed. It identifies the action for
    # Elemental Inference to perform. It also provides a repository for the
    # results of that action. For example, CroppingConfig output will
    # contain the metadata for the crop feature.
    member output_config : AWS::ElementalInference::OutputConfig::Type, "outputConfig", converter: AWS::ElementalInference::OutputConfig, required: true

    # **Required.**
    # The status of the output.
    member status : (AWS::ElementalInference::OutputStatus | ::String), "status", converter: AWS::ElementalInference::Converters::OutputStatus, required: true

    # The description of the output.
    member description : ::String, "description"

    # True means that the output was originally created in the feed using
    # AssociateFeed. False means it was created using CreateFeed or
    # UpdateFeed.
    #
    # You will need this value if you use UpdateFeed to modify the list of
    # outputs in the feed.
    member from_association : ::Bool, "fromAssociation"

    define_shape_methods
  end

  class GetQuestionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the question set to retrieve.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The version of the question set to retrieve: DRAFT or the number of a
    # published version. If you don't specify a version, Elemental Inference
    # returns DRAFT.
    member question_set_version : ::String, "questionSetVersion", ignore_serialize: true, http: {location: :query, wire: "questionSetVersion"}

    define_shape_methods
  end

  class GetQuestionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the question set.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the question set.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the question set at this version. For a published version,
    # this is the name that the question set had when the version was
    # published.
    member name : ::String, "name", required: true

    # **Required.**
    # The version that this response describes: DRAFT or the number of a
    # published version.
    member version : ::String, "version", required: true

    # **Required.**
    # The SHA-256 hash of this version, as 64 lowercase hexadecimal
    # characters. The hash covers the name of the question set and its
    # questions at this version. For DRAFT, you can specify this value in a
    # CreateQuestionSetVersion request, so that Elemental Inference
    # publishes DRAFT only if it hasn't changed.
    member sha256 : ::String, "sha256", required: true

    # The yesNo questions in this version. Elemental Inference doesn't
    # return this property if the version has no yesNo questions.
    member yes_no : ::Array(AWS::ElementalInference::YesNoQuestion), "yesNo"

    # The yesNoPerOption questions in this version. Elemental Inference
    # doesn't return this property if the version has no yesNoPerOption
    # questions.
    member yes_no_per_option : ::Array(AWS::ElementalInference::YesNoPerOptionQuestion), "yesNoPerOption"

    # The chooseOne questions in this version. Elemental Inference doesn't
    # return this property if the version has no chooseOne questions.
    member choose_one : ::Array(AWS::ElementalInference::ChooseOneQuestion), "chooseOne"

    # The description that you specified when you published this version.
    # Elemental Inference doesn't return this property for DRAFT, or for a
    # version that you published without a description.
    member description : ::String, "description"

    # The number of the highest version that you have published for this
    # question set, even if you have since deleted that version. Elemental
    # Inference doesn't return this property if you haven't published a
    # version.
    member latest_version : ::String, "latestVersion"

    # A list of feed IDs that reference this version of the question set.
    # The list doesn't include feeds that reference other versions.
    member references : ::Array(::String), "references"

    # The tags associated with the question set.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred. This is a temporary condition and the
  # request can be retried. If the problem persists, contact AWS Support.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  class ListDictionariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return per API request. Valid range:
    # 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the next batch of results to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDictionariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of DictionarySummary objects.
    member dictionaries : ::Array(AWS::ElementalInference::DictionarySummary), "dictionaries", required: true

    # The token to use to retrieve the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFeedsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return per API request.
    #
    # For example, you submit a list request with MaxResults set at 5.
    # Although 20 items match your request, the service returns no more than
    # the first 5 items. (The service also returns a NextToken value that
    # you can use to fetch the next batch of results.)
    #
    # The service might return fewer results than the MaxResults value. If
    # MaxResults is not included in the request, the service defaults to
    # pagination with a maximum of 10 results per page.
    #
    # Valid Range: Minimum value of 1. Maximum value of 1000.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a ListFeeds request with MaxResults set at 5.
    # The service returns the first batch of results (up to 5) and a
    # NextToken value. To see the next batch of results, you can submit the
    # ListFeeds request a second time and specify the NextToken value.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListFeedsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of FeedSummary objects.
    member feeds : ::Array(AWS::ElementalInference::FeedSummary), "feeds", required: true

    # The token that identifies the batch of results that you want to see.
    # For example, you submit a list request with MaxResults set at 5. The
    # service returns the first batch of results (up to 5) and a NextToken
    # value. To see the next batch of results, you can submit the list
    # request a second time and specify the NextToken value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFunctionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of functions to return in one response. Valid
    # range: 1 to 100. The default is 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the page of results to return. Use the
    # nextToken value from a previous response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListFunctionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of function summaries.
    member functions : ::Array(AWS::ElementalInference::FunctionSummary), "functions", required: true

    # The token to use in a subsequent request to get the next page of
    # results. This field is absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " functions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListQuestionSetVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the question set whose versions you want to list.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The maximum number of results to return per API request. Valid range:
    # 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the next batch of results to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListQuestionSetVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of QuestionSetVersionSummary objects.
    member versions : ::Array(AWS::ElementalInference::QuestionSetVersionSummary), "versions", required: true

    # The token to use to retrieve the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQuestionSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return per API request. Valid range:
    # 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the next batch of results to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListQuestionSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of QuestionSetSummary objects.
    member question_sets : ::Array(AWS::ElementalInference::QuestionSetSummary), "questionSets", required: true

    # The token to use to retrieve the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListScheduleActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the feed that you want to query.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The maximum number of results to return for each API request. If you
    # don't specify MaxResults, Elemental Inference returns a maximum of 10
    # results for each page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token that identifies the batch of results that you want to see.
    # To see the next batch, submit the request a second time and specify
    # the NextToken value that Elemental Inference returned.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListScheduleActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the schedule actions on the feed.
    member schedule_actions : ::Array(AWS::ElementalInference::ScheduleAction), "scheduleActions", required: true

    # The token that identifies the next batch of results. Elemental
    # Inference returns it only when more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource whose tags you want to query.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the tags that belong to this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Contains one typed output. It is used in the CreateOutput, GetOutput, and
  # Update Output structures.
  module OutputConfig
    module Readers
      define_variant_readers(
        {as_cropping, Variants::Cropping, AWS::ElementalInference::CroppingConfig},
        {as_clipping, Variants::Clipping, AWS::ElementalInference::ClippingConfig},
        {as_subtitling, Variants::Subtitling, AWS::ElementalInference::SubtitlingConfig},
        {as_contextual_metadata, Variants::ContextualMetadata, AWS::ElementalInference::ContextualMetadataConfig},
        {as_function, Variants::Function, AWS::ElementalInference::FunctionConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The output config type that applies to the cropping feature.
      class Cropping
        getter value : AWS::ElementalInference::CroppingConfig

        def initialize(@value : AWS::ElementalInference::CroppingConfig)
        end

        include Readers
        override_variant_reader(as_cropping, AWS::ElementalInference::CroppingConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::CroppingConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The output config type that applies to the clipping feature.
      class Clipping
        getter value : AWS::ElementalInference::ClippingConfig

        def initialize(@value : AWS::ElementalInference::ClippingConfig)
        end

        include Readers
        override_variant_reader(as_clipping, AWS::ElementalInference::ClippingConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::ClippingConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The output config type that applies to the smart subtitling feature.
      class Subtitling
        getter value : AWS::ElementalInference::SubtitlingConfig

        def initialize(@value : AWS::ElementalInference::SubtitlingConfig)
        end

        include Readers
        override_variant_reader(as_subtitling, AWS::ElementalInference::SubtitlingConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::SubtitlingConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The output config type that applies to the contextual metadata
      # feature.
      class ContextualMetadata
        getter value : AWS::ElementalInference::ContextualMetadataConfig

        def initialize(@value : AWS::ElementalInference::ContextualMetadataConfig)
        end

        include Readers
        override_variant_reader(as_contextual_metadata, AWS::ElementalInference::ContextualMetadataConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::ContextualMetadataConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The output config type that applies to a function.
      class Function
        getter value : AWS::ElementalInference::FunctionConfig

        def initialize(@value : AWS::ElementalInference::FunctionConfig)
        end

        include Readers
        override_variant_reader(as_function, AWS::ElementalInference::FunctionConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::FunctionConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Cropping | Variants::Clipping | Variants::Subtitling | Variants::ContextualMetadata | Variants::Function | Unknown

    define_variant_factories(
      {cropping, Cropping, AWS::ElementalInference::CroppingConfig},
      {clipping, Clipping, AWS::ElementalInference::ClippingConfig},
      {subtitling, Subtitling, AWS::ElementalInference::SubtitlingConfig},
      {contextual_metadata, ContextualMetadata, AWS::ElementalInference::ContextualMetadataConfig},
      {function, Function, AWS::ElementalInference::FunctionConfig},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "cropping"           then Variants::Cropping.new(pull)
                 when "clipping"           then Variants::Clipping.new(pull)
                 when "subtitling"         then Variants::Subtitling.new(pull)
                 when "contextualMetadata" then Variants::ContextualMetadata.new(pull)
                 when "function"           then Variants::Function.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OutputConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OutputConfig",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Cropping           then "cropping"
              in Variants::Clipping           then "clipping"
              in Variants::Subtitling         then "subtitling"
              in Variants::ContextualMetadata then "contextualMetadata"
              in Variants::Function           then "function"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ElementalInference::OutputConfig::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ElementalInference::OutputConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ElementalInference::OutputConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ElementalInference::OutputConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ElementalInference::OutputConfig.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::OutputStatus, OutputStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # A target that invokes nothing. Elemental Inference evaluates your
  # request expression, then evaluates your response expression against that
  # result. If the function has no response expression, Elemental Inference
  # stores the result of the request expression.
  #
  # A passthrough function can't reference media.frames. It also needs no
  # access role on the feed.
  class PassthroughFunctionTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::ProfanityFilterMode, ProfanityFilterMode,
    {Disabled, "DISABLED", ""},
    {Censor, "CENSOR", ""},
    {Drop, "DROP", ""},
  )

  class PutFeedPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the feed to attach the policy to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The resource-based policy document to attach to the feed.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutFeedPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An option in a yesNoPerOption question or a chooseOne question.
  class QuestionOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the option. The name must be unique among the options of
    # the question. The name can be up to 64 characters. It must start with
    # a letter or an underscore, and can contain only the letters A-Z and
    # a-z, the digits 0-9, and underscores.
    member name : ::String, "name", required: true

    # **Required.**
    # The text of the option. The text must be unique among the options of
    # the question, ignoring case. The text can be up to 16 bytes, encoded
    # in UTF-8. It can contain the same characters as the text of a
    # question.
    member text : ::String, "text", required: true

    define_shape_methods
  end

  # Identifies one version of a question set. You specify it in
  # CustomQuestionsConfig.
  class QuestionSetReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the question set. The question set must be in your account.
    member question_set_id : ::String, "questionSetId", required: true

    # **Required.**
    # The version of the question set: DRAFT or the number of a published
    # version. The version must exist.
    #
    # If you specify DRAFT, the output uses the current DRAFT questions and
    # picks up changes that you make later by using UpdateQuestionSet. To
    # keep the questions for the output fixed, specify a published version.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  # Contains summary information about a question set. Used in the
  # ListQuestionSets response.
  class QuestionSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the question set.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the question set.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the question set.
    member name : ::String, "name", required: true

    # The number of the highest version that you have published for this
    # question set, even if you have since deleted that version. Elemental
    # Inference doesn't return this property if you haven't published a
    # version.
    member latest_version : ::String, "latestVersion"

    define_shape_methods
  end

  # Contains summary information about one version of a question set. Used
  # in the ListQuestionSetVersions response.
  class QuestionSetVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version: DRAFT or the number of a published version.
    member version : ::String, "version", required: true

    # **Required.**
    # The SHA-256 hash of this version, as 64 lowercase hexadecimal
    # characters. The hash covers the name of the question set and its
    # questions at this version.
    member sha256 : ::String, "sha256", required: true

    # **Required.**
    # For DRAFT, the time when you created the question set or last updated
    # DRAFT. For a published version, the time when you published it.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description that you specified when you published this version.
    # Elemental Inference doesn't return this property for DRAFT, or for a
    # version that you published without a description.
    member description : ::String, "description"

    define_shape_methods
  end

  # Removes the game from an event clipping output at the action's scheduled
  # time. This is a type of ScheduleActionOperation, and the output must be
  # an event clipping output.
  class RemoveClippingDataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the output that you want to remove the game from.
    member output_name : ::String, "outputName", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource specified in the action doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The perScene trigger, which runs the function once for each scene that a
  # contextual metadata output reports. The function runs after the scene
  # ends, with the media of that scene. To choose this trigger, set perScene
  # to an empty object.
  #
  # Specify contextualMetadataSettings to name the contextual metadata
  # output that reports the scenes. You can't use this trigger with a
  # function that references media.transcript or media.clip.
  class SceneTrigger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Describes one schedule action on a feed, including the changes it makes
  # and whether it has run yet. Elemental Inference returns this structure
  # in the ListScheduleActions operation.
  class ScheduleAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schedule action. The name is unique within the feed.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # Specifies when the action runs.
    member start_configuration : AWS::ElementalInference::ScheduleActionStartConfiguration::Type, "startConfiguration", converter: AWS::ElementalInference::ScheduleActionStartConfiguration, required: true

    # **Required.**
    # The configuration changes that the action makes to the feed.
    member operations : ::Array(AWS::ElementalInference::ScheduleActionOperation::Type), "operations", converter: AWS::ElementalInference::ScheduleActionOperation::JSONArrayConverter, required: true

    # **Required.**
    # The status of the action. Valid values are the following:
    #
    # PENDING
    #
    # The action is waiting for its scheduled time.
    #
    # COMPLETED
    #
    # Elemental Inference applied all the action's operations to the feed.
    #
    # FAILED
    #
    # Elemental Inference couldn't apply the action.
    member status : (AWS::ElementalInference::ScheduleActionStatus | ::String), "status", converter: AWS::ElementalInference::Converters::ScheduleActionStatus, required: true

    # A description of why the action failed. Elemental Inference returns
    # this property only when the status is FAILED.
    member error : AWS::ElementalInference::ScheduleActionError, "error"

    define_shape_methods
  end

  # Describes the cause of a schedule action failure, including the failure
  # type and a description of what went wrong.
  class ScheduleActionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of failure. Valid values are the following:
    #
    # INVALID_ACTION_TARGET
    #
    # The action referred to something that didn't exist or wasn't valid at
    # the scheduled time, for example an output that you deleted.
    #
    # INTERNAL_ERROR
    #
    # An unexpected error prevented the action from completing.
    member error_code : (AWS::ElementalInference::ScheduleActionErrorCode | ::String), "errorCode", converter: AWS::ElementalInference::Converters::ScheduleActionErrorCode, required: true

    # **Required.**
    # A description of the failure.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::ScheduleActionErrorCode, ScheduleActionErrorCode,
    {InvalidActionTarget, "INVALID_ACTION_TARGET", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # Holds one typed configuration change that a schedule action makes to a
  # feed. Each operation must contain exactly one property.
  module ScheduleActionOperation
    module Readers
      define_variant_readers(
        {as_update_output_status, Variants::UpdateOutputStatus, AWS::ElementalInference::UpdateOutputStatus},
        {as_update_clipping_data_source_configuration, Variants::UpdateClippingDataSourceConfiguration, AWS::ElementalInference::UpdateClippingDataSourceConfiguration},
        {as_remove_clipping_data_source_configuration, Variants::RemoveClippingDataSourceConfiguration, AWS::ElementalInference::RemoveClippingDataSourceConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The operation type that enables or disables an output.
      class UpdateOutputStatus
        getter value : AWS::ElementalInference::UpdateOutputStatus

        def initialize(@value : AWS::ElementalInference::UpdateOutputStatus)
        end

        include Readers
        override_variant_reader(as_update_output_status, AWS::ElementalInference::UpdateOutputStatus)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::UpdateOutputStatus.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The operation type that attaches a game to an event clipping output.
      class UpdateClippingDataSourceConfiguration
        getter value : AWS::ElementalInference::UpdateClippingDataSourceConfiguration

        def initialize(@value : AWS::ElementalInference::UpdateClippingDataSourceConfiguration)
        end

        include Readers
        override_variant_reader(as_update_clipping_data_source_configuration, AWS::ElementalInference::UpdateClippingDataSourceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::UpdateClippingDataSourceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The operation type that removes the game from an event clipping
      # output.
      class RemoveClippingDataSourceConfiguration
        getter value : AWS::ElementalInference::RemoveClippingDataSourceConfiguration

        def initialize(@value : AWS::ElementalInference::RemoveClippingDataSourceConfiguration)
        end

        include Readers
        override_variant_reader(as_remove_clipping_data_source_configuration, AWS::ElementalInference::RemoveClippingDataSourceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::RemoveClippingDataSourceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::UpdateOutputStatus | Variants::UpdateClippingDataSourceConfiguration | Variants::RemoveClippingDataSourceConfiguration | Unknown

    define_variant_factories(
      {update_output_status, UpdateOutputStatus, AWS::ElementalInference::UpdateOutputStatus},
      {update_clipping_data_source_configuration, UpdateClippingDataSourceConfiguration, AWS::ElementalInference::UpdateClippingDataSourceConfiguration},
      {remove_clipping_data_source_configuration, RemoveClippingDataSourceConfiguration, AWS::ElementalInference::RemoveClippingDataSourceConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "updateOutputStatus"                    then Variants::UpdateOutputStatus.new(pull)
                 when "updateClippingDataSourceConfiguration" then Variants::UpdateClippingDataSourceConfiguration.new(pull)
                 when "removeClippingDataSourceConfiguration" then Variants::RemoveClippingDataSourceConfiguration.new(pull)
                 else                                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ScheduleActionOperation",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ScheduleActionOperation",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::UpdateOutputStatus                    then "updateOutputStatus"
              in Variants::UpdateClippingDataSourceConfiguration then "updateClippingDataSourceConfiguration"
              in Variants::RemoveClippingDataSourceConfiguration then "removeClippingDataSourceConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ElementalInference::ScheduleActionOperation::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ElementalInference::ScheduleActionOperation.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ElementalInference::ScheduleActionOperation.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ElementalInference::ScheduleActionOperation.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ElementalInference::ScheduleActionOperation.to_json(__v, json) } }
        end
      end
    end
  end

  # Holds the typed start settings that determine when a schedule action runs.
  # Currently, only fixed mode is supported.
  module ScheduleActionStartConfiguration
    module Readers
      define_variant_readers(
        {as_fixed_mode_schedule_action_start_settings, Variants::FixedModeScheduleActionStartSettings, AWS::ElementalInference::FixedModeScheduleActionStartSettings},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The start settings type for an action that runs once, at a fixed time.
      class FixedModeScheduleActionStartSettings
        getter value : AWS::ElementalInference::FixedModeScheduleActionStartSettings

        def initialize(@value : AWS::ElementalInference::FixedModeScheduleActionStartSettings)
        end

        include Readers
        override_variant_reader(as_fixed_mode_schedule_action_start_settings, AWS::ElementalInference::FixedModeScheduleActionStartSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::FixedModeScheduleActionStartSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FixedModeScheduleActionStartSettings | Unknown

    define_variant_factories(
      {fixed_mode_schedule_action_start_settings, FixedModeScheduleActionStartSettings, AWS::ElementalInference::FixedModeScheduleActionStartSettings},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "fixedModeScheduleActionStartSettings" then Variants::FixedModeScheduleActionStartSettings.new(pull)
                 else                                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ScheduleActionStartConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ScheduleActionStartConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::FixedModeScheduleActionStartSettings then "fixedModeScheduleActionStartSettings"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ElementalInference::ScheduleActionStartConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ElementalInference::ScheduleActionStartConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ElementalInference::ScheduleActionStartConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ElementalInference::ScheduleActionStartConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ElementalInference::ScheduleActionStartConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::ScheduleActionStatus, ScheduleActionStatus,
    {Pending, "PENDING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # A filter for a fixture search. It is used in the filters array of a
  # SearchFixtures request.
  class SearchFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The dimension of the fixture to filter on. Valid values: COMPETITOR.
    member name : (AWS::ElementalInference::FilterName | ::String), "name", converter: AWS::ElementalInference::Converters::FilterName, required: true

    # **Required.**
    # An array of values to match in the dimension that you specified in
    # name. You can specify up to 10 values. A fixture appears in the
    # results if it matches at least one of these values.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  class SearchFixturesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sport to search for fixtures. Valid values:
    #
    # - basketball
    # - american-football
    # - ice-hockey
    # - soccer
    member sport : (AWS::ElementalInference::DataSourceSport | ::String), "sport", converter: AWS::ElementalInference::Converters::DataSourceSport, required: true

    # **Required.**
    # The first day of the search window, in UTC. The search includes
    # fixtures that are scheduled on this day.
    #
    # Specify the date in ISO 8601 format, as `YYYY-MM-DD`. For example,
    # 2026-03-14.
    member start_date : ::String, "startDate", required: true

    # The last day of the search window, in UTC. The search includes
    # fixtures that are scheduled on this day. Specify the date in ISO 8601
    # format, as `YYYY-MM-DD`.
    #
    # If you omit this parameter, Elemental Inference searches only the day
    # that you specified in startDate. The window from startDate through
    # endDate must not exceed seven days.
    member end_date : ::String, "endDate"

    # An array of filters that narrow the results. Each filter applies to
    # one dimension of a fixture, such as the competitor. You can specify up
    # to 10 filters.
    #
    # A fixture must satisfy every filter in the array in order to appear in
    # the results. Within one filter, a fixture must match at least one of
    # the values.
    member filters : ::Array(AWS::ElementalInference::SearchFilter), "filters"

    # The maximum number of fixtures to return for each API request.
    #
    # The service might return fewer fixtures than the maxResults value.
    # When more fixtures match the search, the response also includes a
    # nextToken value that you can use to fetch the next batch of results.
    member max_results : ::Int32, "maxResults"

    # The token that identifies the batch of results that you want to see.
    #
    # For example, you submit a SearchFixtures request with maxResults set
    # at 5. The service returns the first batch of results (up to 5) and a
    # nextToken value. To see the next batch of results, you submit the
    # SearchFixtures request a second time, with the same search criteria,
    # and specify the nextToken value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchFixturesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of FixtureSummary objects, one for each fixture that matches
    # the search. The array is empty if no fixtures match.
    member fixtures : ::Array(AWS::ElementalInference::FixtureSummary), "fixtures", required: true

    # The token that identifies the next batch of results. To see the next
    # batch, submit the SearchFixtures request again, with the same search
    # criteria, and specify this value in nextToken.
    #
    # This parameter is absent when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was rejected because it would exceed one or more service
  # quotas for your account. Review your service quotas and either delete
  # unused resources or request a quota increase.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The service is temporarily unable to handle the request. Retry the
  # request. If the problem persists, contact AWS Support.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # The perShot trigger, which runs the function once for each shot that
  # Elemental Inference detects in the video. The function runs after the
  # shot ends, with the media of that shot. To choose this trigger, set
  # perShot to an empty object. The feed must have a video input.
  #
  # You can't use this trigger with a function that references
  # media.transcript or media.clip. If the function references
  # media.contextual, specify contextualMetadataSettings.
  class ShotTrigger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # A type of OutputConfig, used when the output in a feed is for the smart
  # subtitling feature. Smart subtitling uses automatic speech recognition
  # (ASR) to generate live TTML subtitles from the audio in your source
  # media.
  class SubtitlingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The language of the audio in the source media. Elemental Inference
    # uses this setting to optimize transcription accuracy. Specify the
    # language using an ISO 639-2/T three-letter code, optionally with a
    # region subtag. Supported values:
    #
    # - eng – English
    # - eng-au – English (Australia)
    # - eng-gb – English (United Kingdom)
    # - eng-us – English (United States)
    # - fra – French
    # - ita – Italian
    # - deu – German
    # - spa – Spanish
    # - por – Portuguese
    # - ara – Arabic
    member language : (AWS::ElementalInference::TranscriptionLanguage | ::String), "language", converter: AWS::ElementalInference::Converters::TranscriptionLanguage, required: true

    # The aspect ratio of the output video, specified as width and height
    # integer values. Elemental Inference uses the aspect ratio to determine
    # subtitle layout and line lengths.
    member aspect_ratio : AWS::ElementalInference::AspectRatio, "aspectRatio"

    # The ID of a custom dictionary to improve transcription accuracy for
    # domain-specific terminology. Use the CreateDictionary operation to
    # create a dictionary.
    member dictionary : ::String, "dictionary"

    # Controls how profanity is handled in the generated subtitles. Valid
    # values: DISABLED (no filtering, default), CENSOR (replace profanity
    # with asterisks), DROP (remove profanity from the transcript).
    member profanity_filter : (AWS::ElementalInference::ProfanityFilterMode | ::String), "profanityFilter", converter: AWS::ElementalInference::Converters::ProfanityFilterMode

    define_shape_methods
  end

  # The smart subtitles output on this feed that a function reads
  # media.transcript from. Specify this structure for a function that
  # references media.transcript. That function must use a fixedInterval
  # trigger.
  #
  # If the function output is ENABLED, the output that you name must also be
  # ENABLED.
  class SubtitlingSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an ENABLED smart subtitles output on this feed.
    member output_name : ::String, "outputName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::SummaryGenerationMode, SummaryGenerationMode,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource where you want to add tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of tags to add to the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # A named set of graphics-compositing templates used by the crop feature,
  # specified in the templateGroups array of a CroppingConfig.
  class TemplateGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the template group.
    member name : ::String, "name", required: true

    # **Required.**
    # An array of Amazon S3 URIs that point to the graphics-compositing
    # templates for this group. You can specify 1 or 2 URIs. Each URI must
    # be in the form `s3://bucket-name/key`. Elemental Inference reads these
    # templates using the IAM role that you specify in accessRoleArn.
    member template_uris : ::Array(::String), "templateUris", required: true

    define_shape_methods
  end

  struct TooManyRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling. Too many requests have
  # been made within a given time period. Reduce the frequency of requests
  # and use exponential backoff when retrying.
  class TooManyRequestException < ServiceError
    json_error TooManyRequestExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ElementalInference::TranscriptionLanguage, TranscriptionLanguage,
    {Eng, "eng", ""},
    {EngAu, "eng-au", ""},
    {EngGb, "eng-gb", ""},
    {EngUs, "eng-us", ""},
    {Fra, "fra", ""},
    {Ita, "ita", ""},
    {Deu, "deu", ""},
    {Spa, "spa", ""},
    {Por, "por", ""},
    {Ara, "ara", ""},
  )

  # Determines when a function runs. Specify exactly one member.
  module Trigger
    module Readers
      define_variant_readers(
        {as_fixed_interval, Variants::FixedInterval, AWS::ElementalInference::FixedIntervalTrigger},
        {as_per_shot, Variants::PerShot, AWS::ElementalInference::ShotTrigger},
        {as_per_scene, Variants::PerScene, AWS::ElementalInference::SceneTrigger},
        {as_per_clip, Variants::PerClip, AWS::ElementalInference::ClipTrigger},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Run the function at a fixed interval of content. This is the only
      # trigger for a function that references media.transcript. Can't be used
      # with a function that references media.contextual.
      class FixedInterval
        getter value : AWS::ElementalInference::FixedIntervalTrigger

        def initialize(@value : AWS::ElementalInference::FixedIntervalTrigger)
        end

        include Readers
        override_variant_reader(as_fixed_interval, AWS::ElementalInference::FixedIntervalTrigger)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::FixedIntervalTrigger.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Run the function once for each shot that Elemental Inference detects.
      # Can't be used with a function that references media.transcript or
      # media.clip.
      class PerShot
        getter value : AWS::ElementalInference::ShotTrigger

        def initialize(@value : AWS::ElementalInference::ShotTrigger)
        end

        include Readers
        override_variant_reader(as_per_shot, AWS::ElementalInference::ShotTrigger)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::ShotTrigger.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Run the function once for each scene boundary that a contextual
      # metadata output reports. Requires contextualMetadataSettings. Can't be
      # used with a function that references media.transcript or media.clip.
      class PerScene
        getter value : AWS::ElementalInference::SceneTrigger

        def initialize(@value : AWS::ElementalInference::SceneTrigger)
        end

        include Readers
        override_variant_reader(as_per_scene, AWS::ElementalInference::SceneTrigger)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::SceneTrigger.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Run the function once for each clip that an event clipping output
      # detects. Requires clippingSettings. Can't be used with a function that
      # references media.transcript or media.contextual.
      class PerClip
        getter value : AWS::ElementalInference::ClipTrigger

        def initialize(@value : AWS::ElementalInference::ClipTrigger)
        end

        include Readers
        override_variant_reader(as_per_clip, AWS::ElementalInference::ClipTrigger)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElementalInference::ClipTrigger.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FixedInterval | Variants::PerShot | Variants::PerScene | Variants::PerClip | Unknown

    define_variant_factories(
      {fixed_interval, FixedInterval, AWS::ElementalInference::FixedIntervalTrigger},
      {per_shot, PerShot, AWS::ElementalInference::ShotTrigger},
      {per_scene, PerScene, AWS::ElementalInference::SceneTrigger},
      {per_clip, PerClip, AWS::ElementalInference::ClipTrigger},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "fixedInterval" then Variants::FixedInterval.new(pull)
                 when "perShot"       then Variants::PerShot.new(pull)
                 when "perScene"      then Variants::PerScene.new(pull)
                 when "perClip"       then Variants::PerClip.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Trigger",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Trigger",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::FixedInterval then "fixedInterval"
              in Variants::PerShot       then "perShot"
              in Variants::PerScene      then "perScene"
              in Variants::PerClip       then "perClip"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ElementalInference::Trigger::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::ElementalInference::Trigger.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ElementalInference::Trigger.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ElementalInference::Trigger.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ElementalInference::Trigger.to_json(__v, json) } }
        end
      end
    end
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource where you want to delete one or more tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags to delete.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # Attaches a game to an event clipping output at the action's scheduled
  # time. This is a type of ScheduleActionOperation, and the output must be
  # an event clipping output.
  class UpdateClippingDataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the output that you want to attach the game to.
    member output_name : ::String, "outputName", required: true

    # **Required.**
    # The game that you want to attach to the output.
    member data_source_configuration : AWS::ElementalInference::DataSourceConfiguration, "dataSourceConfiguration", required: true

    define_shape_methods
  end

  class UpdateDictionaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the dictionary to update.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # A new name for the dictionary. If not specified, the name is not
    # changed.
    member name : ::String, "name"

    # A new language for the dictionary. If not specified, the language is
    # not changed.
    member language : (AWS::ElementalInference::DictionaryLanguage | ::String), "language", converter: AWS::ElementalInference::Converters::DictionaryLanguage

    # New dictionary entries. If not specified, the entries are not changed.
    member entries : ::String, "entries"

    define_shape_methods
  end

  class UpdateDictionaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated or original name of the dictionary.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the dictionary.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the dictionary.
    member id : ::String, "id", required: true

    # **Required.**
    # The updated or original language of the dictionary.
    member language : (AWS::ElementalInference::DictionaryLanguage | ::String), "language", converter: AWS::ElementalInference::Converters::DictionaryLanguage, required: true

    # **Required.**
    # The current status of the dictionary.
    member status : (AWS::ElementalInference::DictionaryStatus | ::String), "status", converter: AWS::ElementalInference::Converters::DictionaryStatus, required: true

    # A list of feed IDs that reference this dictionary.
    member references : ::Array(::String), "references"

    # Any tags associated with the dictionary.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class UpdateFeedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. You can specify the existing name (to leave it unchanged) or
    # a new name.
    member name : ::String, "name", required: true

    # The ARN of an IAM role that Elemental Inference assumes to access
    # resources in your account on your behalf. You can specify the existing
    # role (to leave it unchanged) or a new role. You specify one access
    # role for each feed.
    member access_role_arn : ::String, "accessRoleArn"

    # **Required.**
    # The ID of the feed to update.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # Required. You can specify the existing array of outputs (to leave
    # outputs unchanged) or you can specify a new array.
    member outputs : ::Array(AWS::ElementalInference::UpdateOutput), "outputs", required: true

    define_shape_methods
  end

  class UpdateFeedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the feed.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The updated or original name of the feed.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the feed.
    member id : ::String, "id", required: true

    # **Required.**
    # The data endpoints of the feed.
    member data_endpoints : ::Array(::String), "dataEndpoints", required: true

    # **Required.**
    # The array of outputs in the feed. You might have left this array
    # unchanged, or you might have changed it.
    member outputs : ::Array(AWS::ElementalInference::GetOutput), "outputs", required: true

    # **Required.**
    # The status of the feed.
    member status : (AWS::ElementalInference::FeedStatus | ::String), "status", converter: AWS::ElementalInference::Converters::FeedStatus, required: true

    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role for the feed, after the update. This property is
    # absent if the feed doesn't have an IAM role.
    member access_role_arn : ::String, "accessRoleArn"

    # Information about the resource that is associated with the feed, if
    # any.
    member association : AWS::ElementalInference::FeedAssociation, "association"

    # The tags associated with the feed.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class UpdateFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the function.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # A new name for the function. You can't change the name while the
    # function is referenced by a feed.
    member name : ::String, "name"

    # A new target for the function. You can't change the target while the
    # function is referenced by a feed.
    member target : AWS::ElementalInference::FunctionTarget::Type, "target", converter: AWS::ElementalInference::FunctionTarget

    # A new request expression for the function. Elemental Inference derives
    # contextTypes again from the new expression. While a feed references
    # the function, the new expression must reference the same media context
    # as the current one.
    member request_expression : ::String, "requestExpression"

    # A new response expression for the function. To remove the response
    # expression, specify an empty string. A function with a Bedrock target
    # and eventBridgeDelivery set to ENABLED must keep a response
    # expression.
    member response_expression : ::String, "responseExpression"

    # A new description for the function.
    member description : ::String, "description"

    # Specifies whether Elemental Inference also sends this function's
    # marked results to Amazon EventBridge, as described for CreateFunction.
    # If you omit this parameter, the current value is kept. While a feed
    # references the function, you can change this value to DISABLED, but
    # not to ENABLED.
    member event_bridge_delivery : (AWS::ElementalInference::EventBridgeDeliveryMode | ::String), "eventBridgeDelivery", converter: AWS::ElementalInference::Converters::EventBridgeDeliveryMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", target="
      @target.inspect(io)
      io << ", request_expression="
      io << "[REDACTED]"
      io << ", response_expression="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", event_bridge_delivery="
      @event_bridge_delivery.inspect(io)
      io << ">"
    end
  end

  class UpdateFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the function.
    member name : ::String, "name", required: true

    # **Required.**
    # The destination for the request that the function builds.
    member target : AWS::ElementalInference::FunctionTarget::Type, "target", converter: AWS::ElementalInference::FunctionTarget, required: true

    # **Required.**
    # The JSONata expression that builds the request. Elemental Inference
    # evaluates it against the media object of the feed, which holds the
    # media and metadata that the function asked for.
    member request_expression : ::String, "requestExpression", required: true

    # **Required.**
    # The ARN of the function.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the function.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of the function.
    member status : (AWS::ElementalInference::FunctionStatus | ::String), "status", converter: AWS::ElementalInference::Converters::FunctionStatus, required: true

    # The JSONata expression that selects what to store. Elemental Inference
    # evaluates it against the result as its root: the model response for a
    # Bedrock target, or the output of the request expression for a
    # passthrough target. If a function has no response expression,
    # Elemental Inference stores the entire result.
    member response_expression : ::String, "responseExpression"

    # The description of the function.
    member description : ::String, "description"

    # Indicates whether Elemental Inference also sends this function's
    # results to Amazon EventBridge. With ENABLED, each result that is a
    # JSON object with a top-level `eventBridge` field set to `true` is also
    # sent as a Function Metadata Generated event to the default event bus
    # in your account.
    member event_bridge_delivery : (AWS::ElementalInference::EventBridgeDeliveryMode | ::String), "eventBridgeDelivery", default: AWS::ElementalInference::EventBridgeDeliveryMode::Disabled, converter: AWS::ElementalInference::Converters::EventBridgeDeliveryMode

    # The IDs of the feeds that have a function output, enabled or disabled,
    # that references this function. While this list isn't empty, the
    # function can't be deleted, and its name and target can't be changed.
    member references : ::Array(::String), "references"

    # The kinds of media context that this function uses. Elemental
    # Inference derives this field from the media paths that the request
    # expression references; you can't set it. An empty list means that the
    # expression references no media, so Elemental Inference supplies none
    # at run time.
    member context_types : ::Array((AWS::ElementalInference::ContextType | ::String)), "contextTypes", converter: ::JSON::ArrayConverter(AWS::ElementalInference::Converters::ContextType)

    # The tags associated with the function.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", target="
      @target.inspect(io)
      io << ", request_expression="
      io << "[REDACTED]"
      io << ", arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", response_expression="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", event_bridge_delivery="
      @event_bridge_delivery.inspect(io)
      io << ", references="
      @references.inspect(io)
      io << ", context_types="
      @context_types.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Contains configuration information about one output in a feed. It is
  # used in the UpdateFeed action.
  class UpdateOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the output.
    member name : ::String, "name", required: true

    # **Required.**
    # A typed property for an output in a feed. It identifies the action for
    # Elemental Inference to perform. It also provides a repository for the
    # results of that action. For example, CroppingConfig output will
    # contain the metadata for the crop feature.
    member output_config : AWS::ElementalInference::OutputConfig::Type, "outputConfig", converter: AWS::ElementalInference::OutputConfig, required: true

    # **Required.**
    # The status of the output.
    member status : (AWS::ElementalInference::OutputStatus | ::String), "status", converter: AWS::ElementalInference::Converters::OutputStatus, required: true

    # A description of the output.
    member description : ::String, "description"

    # Elemental Inference originally sets this parameter to True if this
    # output was created by AssociateFeed or to False if this output was
    # created by CreateFeed or UpdateFeed.
    #
    # You must not change this value. Therefore, use GetFeed to determine
    # the current value. Then in the UpdateFeed request, if the current
    # value is True, include this parameter with a value of True. If it's
    # False, omit the parameter.
    member from_association : ::Bool, "fromAssociation"

    define_shape_methods
  end

  # Enables or disables an output at the action's scheduled time. This is a
  # type of ScheduleActionOperation.
  class UpdateOutputStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the output that you want to enable or disable. The output
    # must exist in the feed when you create the action.
    member output_name : ::String, "outputName", required: true

    # **Required.**
    # Specifies whether the output is enabled or disabled after the action
    # runs.
    member status : (AWS::ElementalInference::OutputStatus | ::String), "status", converter: AWS::ElementalInference::Converters::OutputStatus, required: true

    define_shape_methods
  end

  class UpdateQuestionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the question set to update.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # An array of questions that Elemental Inference answers with yes or no,
    # to replace all the yesNo questions in DRAFT. You can specify up to 50
    # yesNo questions. If not specified, the yesNo questions are not
    # changed. To remove all the yesNo questions, specify an empty array.
    member yes_no : ::Array(AWS::ElementalInference::YesNoQuestion), "yesNo"

    # An array of questions that you ask about each of their options, to
    # replace all the yesNoPerOption questions in DRAFT. You can specify up
    # to 10 yesNoPerOption questions. If not specified, the yesNoPerOption
    # questions are not changed. To remove all the yesNoPerOption questions,
    # specify an empty array.
    member yes_no_per_option : ::Array(AWS::ElementalInference::YesNoPerOptionQuestion), "yesNoPerOption"

    # An array of questions that Elemental Inference answers by choosing one
    # of their options, to replace all the chooseOne questions in DRAFT. You
    # can specify up to 10 chooseOne questions. If not specified, the
    # chooseOne questions are not changed. To remove all the chooseOne
    # questions, specify an empty array.
    member choose_one : ::Array(AWS::ElementalInference::ChooseOneQuestion), "chooseOne"

    # A new name for the question set. If not specified, the name is not
    # changed.
    member name : ::String, "name"

    define_shape_methods
  end

  class UpdateQuestionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the question set.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the question set.
    member id : ::String, "id", required: true

    # **Required.**
    # The updated or original name of the question set.
    member name : ::String, "name", required: true

    # **Required.**
    # The version that this response describes. For UpdateQuestionSet, the
    # version is always DRAFT.
    member version : ::String, "version", required: true

    # **Required.**
    # The SHA-256 hash of the DRAFT version after the update, as 64
    # lowercase hexadecimal characters. The hash covers the name of the
    # question set and its questions, so it changes when you rename the
    # question set. You can specify this value in a CreateQuestionSetVersion
    # request, so that Elemental Inference publishes DRAFT only if it hasn't
    # changed since this update.
    member sha256 : ::String, "sha256", required: true

    # The yesNo questions in this version. Elemental Inference doesn't
    # return this property if the version has no yesNo questions.
    member yes_no : ::Array(AWS::ElementalInference::YesNoQuestion), "yesNo"

    # The yesNoPerOption questions in this version. Elemental Inference
    # doesn't return this property if the version has no yesNoPerOption
    # questions.
    member yes_no_per_option : ::Array(AWS::ElementalInference::YesNoPerOptionQuestion), "yesNoPerOption"

    # The chooseOne questions in this version. Elemental Inference doesn't
    # return this property if the version has no chooseOne questions.
    member choose_one : ::Array(AWS::ElementalInference::ChooseOneQuestion), "chooseOne"

    # The description of the version. Elemental Inference doesn't return
    # this property for UpdateQuestionSet, because the DRAFT version has no
    # description.
    member description : ::String, "description"

    # The number of the highest version that you have published for this
    # question set, even if you have since deleted that version. Elemental
    # Inference doesn't return this property if you haven't published a
    # version.
    member latest_version : ::String, "latestVersion"

    # A list of feed IDs that reference the DRAFT version of the question
    # set.
    member references : ::Array(::String), "references"

    # Any tags associated with the question set.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service.
  # Check the error message for details about which parameter or field is
  # invalid and correct the request before retrying.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # A question that you ask Elemental Inference separately about each of its
  # options. Elemental Inference answers yes or no for each option. Word the
  # question so that it fits any of the options. For example, ask Is this
  # overlay visible? with one option for each overlay. You specify it in the
  # yesNoPerOption array of a question set.
  class YesNoPerOptionQuestion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the question. The name must be unique among all the
    # questions in the version, across all question types. The name can be
    # up to 64 characters. It must start with a letter or an underscore, and
    # can contain only the letters A-Z and a-z, the digits 0-9, and
    # underscores.
    member name : ::String, "name", required: true

    # **Required.**
    # The text of the question. The text can be up to 256 bytes, encoded in
    # UTF-8. It can contain letters in any language, combining marks,
    # digits, spaces, and the following characters: `. , ? ! ' " ( ) - : ; /
    # & %`, plus the curly apostrophe and quotation marks (U+2019, U+201C,
    # and U+201D).
    member question : ::String, "question", required: true

    # **Required.**
    # The options that you ask the question about. You can specify from 1 to
    # 50 options. Each option counts as one item toward the limit of 100
    # scored items in a version.
    member options : ::Array(AWS::ElementalInference::QuestionOption), "options", required: true

    define_shape_methods
  end

  # A question that you ask Elemental Inference, which answers with yes or
  # no. You specify it in the yesNo array of a question set.
  class YesNoQuestion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the question. The name must be unique among all the
    # questions in the version, across all question types. The name can be
    # up to 64 characters. It must start with a letter or an underscore, and
    # can contain only the letters A-Z and a-z, the digits 0-9, and
    # underscores.
    member name : ::String, "name", required: true

    # **Required.**
    # The text of the question. The text can be up to 256 bytes, encoded in
    # UTF-8. It can contain letters in any language, combining marks,
    # digits, spaces, and the following characters: `. , ? ! ' " ( ) - : ; /
    # & %`, plus the curly apostrophe and quotation marks (U+2019, U+201C,
    # and U+201D).
    member question : ::String, "question", required: true

    define_shape_methods
  end
end
