require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ElementalInference
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "elemental-inference", sdk_id: "ElementalInference")
    end

    private RETRYABLE_ERRORS_GETFIXTURE               = ::Set(::String){"GatewayTimedOutException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE      = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_SEARCHFIXTURES           = ::Set(::String){"GatewayTimedOutException", "InternalServerErrorException", "ServiceUnavailableException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_TAGRESOURCE              = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE            = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_CREATEDICTIONARY         = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_GETDICTIONARY            = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_UPDATEDICTIONARY         = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_DELETEDICTIONARY         = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_LISTDICTIONARIES         = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_EXPORTDICTIONARYENTRIES  = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_CREATEFEED               = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_GETFEED                  = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_UPDATEFEED               = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_DELETEFEED               = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_LISTFEEDS                = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_ASSOCIATEFEED            = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_CREATESCHEDULEACTION     = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_DELETEFEEDPOLICY         = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_DELETESCHEDULEACTION     = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_DISASSOCIATEFEED         = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_GETFEEDPOLICY            = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_LISTSCHEDULEACTIONS      = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_PUTFEEDPOLICY            = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_CREATEFUNCTION           = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_GETFUNCTION              = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_UPDATEFUNCTION           = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_DELETEFUNCTION           = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_LISTFUNCTIONS            = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_CREATEQUESTIONSET        = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_GETQUESTIONSET           = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_UPDATEQUESTIONSET        = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_DELETEQUESTIONSET        = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_LISTQUESTIONSETS         = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_CREATEQUESTIONSETVERSION = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_DELETEQUESTIONSETVERSION = ::Set(::String){"ConflictException", "InternalServerErrorException", "TooManyRequestException"}
    private RETRYABLE_ERRORS_LISTQUESTIONSETVERSIONS  = ::Set(::String){"InternalServerErrorException", "TooManyRequestException"}
    # Retrieves information about the specified fixture (a sports event,
    # such as a specific basketball game). You obtain a fixtureId from
    # SearchFixtures, or from the clipping output of a feed.
    rest_operation get_fixture, "GetFixture", ::AWS::ElementalInference::GetFixtureRequest, ::AWS::ElementalInference::GetFixtureResponse, "GET", "/v1/fixtures/{fixtureId}", path_shape: "GetFixtureRequest",
      errors: [AccessDeniedException, GatewayTimedOutException, InternalServerErrorException, ResourceNotFoundException, ServiceUnavailableException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFIXTURE}

    # List all tags that are on an Elemental Inference resource in the
    # current region.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ElementalInference::ListTagsForResourceRequest, ::AWS::ElementalInference::ListTagsForResourceResponse, "GET", "/v1/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Searches for the fixtures (sports events, such as a specific
    # basketball game) that are available for a sport in a date window. Each
    # fixture in the response includes a fixtureId that you specify in the
    # clipping output of a feed, so that Elemental Inference maps the event
    # data for that fixture onto the clipping metadata. This operation is
    # paginated: if there are more fixtures than fit in one page, the
    # response includes a nextToken that you pass in a subsequent request.
    rest_operation search_fixtures, "SearchFixtures", ::AWS::ElementalInference::SearchFixturesRequest, ::AWS::ElementalInference::SearchFixturesResponse, "POST", "/v1/fixtures",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, GatewayTimedOutException, InternalServerErrorException, ServiceUnavailableException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SEARCHFIXTURES}

    # Associates the specified tags to the resource identified by the
    # specified resourceArn in the current region. If existing tags on a
    # resource are not specified in the request parameters, they are not
    # changed. When a resource is deleted, the tags associated with that
    # resource are also deleted.
    rest_operation tag_resource, "TagResource", ::AWS::ElementalInference::TagResourceRequest, nil, "POST", "/v1/tags/{resourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Deletes specified tags from the specified resource in the current
    # region.
    rest_operation untag_resource, "UntagResource", ::AWS::ElementalInference::UntagResourceRequest, nil, "DELETE", "/v1/tags/{resourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Creates a custom dictionary for improving transcription accuracy. A
    # dictionary contains custom words and phrases that the ASR engine might
    # not recognize, such as brand names, technical terms, or proper nouns.
    # You can reference a dictionary when configuring a smart subtitles
    # output.
    rest_operation create_dictionary, "CreateDictionary", ::AWS::ElementalInference::CreateDictionaryRequest, ::AWS::ElementalInference::CreateDictionaryResponse, "POST", "/v1/dictionary",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ServiceQuotaExceededException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDICTIONARY}

    # Retrieves information about the specified dictionary.
    rest_operation get_dictionary, "GetDictionary", ::AWS::ElementalInference::GetDictionaryRequest, ::AWS::ElementalInference::GetDictionaryResponse, "GET", "/v1/dictionary/{id}", path_shape: "GetDictionaryRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDICTIONARY}

    # Updates the specified dictionary.
    rest_operation update_dictionary, "UpdateDictionary", ::AWS::ElementalInference::UpdateDictionaryRequest, ::AWS::ElementalInference::UpdateDictionaryResponse, "PATCH", "/v1/dictionary/{id}", path_shape: "UpdateDictionaryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDICTIONARY}

    # Deletes the specified dictionary. You cannot delete a dictionary that
    # is referenced by a feed. You must first remove the dictionary
    # reference from the feed's subtitling configuration.
    rest_operation delete_dictionary, "DeleteDictionary", ::AWS::ElementalInference::DeleteDictionaryRequest, ::AWS::ElementalInference::DeleteDictionaryResponse, "DELETE", "/v1/dictionary/{id}", path_shape: "DeleteDictionaryRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDICTIONARY}

    # Lists the dictionaries in your account.
    rest_operation list_dictionaries, "ListDictionaries", ::AWS::ElementalInference::ListDictionariesRequest, ::AWS::ElementalInference::ListDictionariesResponse, "GET", "/v1/dictionaries",
      errors: [AccessDeniedException, InternalServerErrorException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDICTIONARIES}

    # Exports the entries from the specified dictionary.
    rest_operation export_dictionary_entries, "ExportDictionaryEntries", ::AWS::ElementalInference::ExportDictionaryEntriesRequest, ::AWS::ElementalInference::ExportDictionaryEntriesResponse, "GET", "/v1/dictionary/{id}/entries/export", path_shape: "ExportDictionaryEntriesRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_EXPORTDICTIONARYENTRIES}

    # Creates a feed. The feed is the target for the live media stream that
    # is being sent by the calling application. An example of a calling
    # application is AWS Elemental MediaLive.
    #
    # The key contents of the feed is an array of outputs. Each output
    # represents an Elemental Inference feature. After you create the feed,
    # you must associate a resource with the feed. At that point, you will
    # have a useable feed: resource - feed - output or outputs.
    rest_operation create_feed, "CreateFeed", ::AWS::ElementalInference::CreateFeedRequest, ::AWS::ElementalInference::CreateFeedResponse, "POST", "/v1/feed",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ServiceQuotaExceededException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEFEED}

    # Retrieves information about the specified feed.
    rest_operation get_feed, "GetFeed", ::AWS::ElementalInference::GetFeedRequest, ::AWS::ElementalInference::GetFeedResponse, "GET", "/v1/feed/{id}", path_shape: "GetFeedRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFEED}

    # Updates the name and/or outputs in a feed.
    #
    # UpdateFeed is a PUT operation, which means that the payload that you
    # specify completely overwrites the existing payload.
    #
    # This means that if you want to touch the array of outputs, you must
    # pass in the full new list. So you must omit outputs you want to
    # delete, and include outputs you want to add or modify.
    #
    # If you want to patch the array of outputs to make selective additions,
    # use AssociateFeed.
    rest_operation update_feed, "UpdateFeed", ::AWS::ElementalInference::UpdateFeedRequest, ::AWS::ElementalInference::UpdateFeedResponse, "PUT", "/v1/feed/{id}", path_shape: "UpdateFeedRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFEED}

    # Deletes the specified feed. You can delete the feed at any time.
    # Elemental Inference doesn't block you from deleting a feed when the
    # calling application is calling PutMedia or GetMetadata on that feed,
    # although both these calls will start to fail. For more information
    # about managing inactive feeds, see the Elemental Inference User Guide.
    rest_operation delete_feed, "DeleteFeed", ::AWS::ElementalInference::DeleteFeedRequest, ::AWS::ElementalInference::DeleteFeedResponse, "DELETE", "/v1/feed/{id}", path_shape: "DeleteFeedRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEFEED}

    # Displays a list of feeds that belong to this AWS account.
    rest_operation list_feeds, "ListFeeds", ::AWS::ElementalInference::ListFeedsRequest, ::AWS::ElementalInference::ListFeedsResponse, "GET", "/v1/feeds",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFEEDS}

    # Associates a resource with the feed. The resource provides the input
    # that Elemental Inference needs in order to perform an Elemental
    # Inference feature, such as cropping video. You always provide the
    # resource by associating it with a feed. You can associate only one
    # resource with each feed. With an association, a specific source media
    # is claiming ownership of the feed.
    #
    # AssociateFeed is a PATCH operation, which means that you can include
    # only parameters that you want to change. Parameters that you don't
    # include will not be affected by the operation.
    #
    # Specifically:
    #
    # - You can add more outputs to the existing outputs. New outputs will
    #   be appended.
    # - You can't modify an existing output (for example to change its
    #   name). Instead, use UpdateFeed.
    # - You can't delete an existing output. Instead, use UpdateFeed.
    #
    # Also note that you can't change the feed name with AssociateFeed.
    # Instead, use UpdateFeed.
    rest_operation associate_feed, "AssociateFeed", ::AWS::ElementalInference::AssociateFeedRequest, ::AWS::ElementalInference::AssociateFeedResponse, "POST", "/v1/feed/{id}/associate", path_shape: "AssociateFeedRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEFEED},
      idempotency_token: true

    # Creates a schedule action on a feed. A schedule action applies
    # configuration changes to the feed at a time that you specify, in the
    # same way as an UpdateFeed request.
    #
    # Elemental Inference validates the targets of the action when you
    # create it.
    rest_operation create_schedule_action, "CreateScheduleAction", ::AWS::ElementalInference::CreateScheduleActionRequest, ::AWS::ElementalInference::CreateScheduleActionResponse, "POST", "/v1/feed/{id}/schedule-actions", path_shape: "CreateScheduleActionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESCHEDULEACTION}

    # Deletes the resource-based policy attached to the specified feed.
    # After you delete the policy, the operation revokes the cross-account
    # access that the policy granted.
    rest_operation delete_feed_policy, "DeleteFeedPolicy", ::AWS::ElementalInference::DeleteFeedPolicyRequest, nil, "DELETE", "/v1/feed/{id}/policy", return_type: Nil, path_shape: "DeleteFeedPolicyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEFEEDPOLICY}

    # Deletes a schedule action from a feed. A deleted action never runs.
    #
    # You can delete only an action whose status is PENDING. Deleting an
    # action doesn't reverse changes that the action already made to the
    # feed. When you delete or archive a feed, Elemental Inference deletes
    # all the schedule actions on that feed.
    rest_operation delete_schedule_action, "DeleteScheduleAction", ::AWS::ElementalInference::DeleteScheduleActionRequest, ::AWS::ElementalInference::DeleteScheduleActionResponse, "DELETE", "/v1/feed/{id}/schedule-actions", path_shape: "DeleteScheduleActionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESCHEDULEACTION}

    # Releases the resource (the source media) that is associated with this
    # feed. The outputs in the feed become DISABLED.
    rest_operation disassociate_feed, "DisassociateFeed", ::AWS::ElementalInference::DisassociateFeedRequest, ::AWS::ElementalInference::DisassociateFeedResponse, "POST", "/v1/feed/{id}/disassociate", path_shape: "DisassociateFeedRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEFEED},
      idempotency_token: true

    # Retrieves the resource-based policy attached to the specified feed.
    rest_operation get_feed_policy, "GetFeedPolicy", ::AWS::ElementalInference::GetFeedPolicyRequest, ::AWS::ElementalInference::GetFeedPolicyResponse, "GET", "/v1/feed/{id}/policy", path_shape: "GetFeedPolicyRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFEEDPOLICY}

    # Displays a list of the schedule actions on a feed, including the
    # status of each action and, for a failed action, information about why
    # it failed.
    #
    # Elemental Inference keeps an action whose status is COMPLETED or
    # FAILED for about 48 hours after its scheduled time, and then deletes
    # it automatically.
    rest_operation list_schedule_actions, "ListScheduleActions", ::AWS::ElementalInference::ListScheduleActionsRequest, ::AWS::ElementalInference::ListScheduleActionsResponse, "GET", "/v1/feed/{id}/schedule-actions", path_shape: "ListScheduleActionsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSCHEDULEACTIONS}

    # Attaches or replaces a resource-based policy on the specified feed. A
    # resource-based policy grants cross-account access to the feed.
    rest_operation put_feed_policy, "PutFeedPolicy", ::AWS::ElementalInference::PutFeedPolicyRequest, ::AWS::ElementalInference::PutFeedPolicyResponse, "PUT", "/v1/feed/{id}/policy", path_shape: "PutFeedPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTFEEDPOLICY}

    # Creates a function. A function analyzes a feed by building a request
    # from the feed's media and metadata, optionally sending that request to
    # an Amazon Bedrock model in your account, and publishing the result to
    # the feed's metadata timeline.
    #
    # A function runs only after you attach it to a feed as a function
    # output. For more information, see [Using
    # functions](https://docs.aws.amazon.com/elemental-inference/latest/userguide/functions.html)
    # in the *AWS Elemental Inference User Guide*.
    rest_operation create_function, "CreateFunction", ::AWS::ElementalInference::CreateFunctionRequest, ::AWS::ElementalInference::CreateFunctionResponse, "POST", "/v1/function",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ServiceQuotaExceededException, TooManyRequestException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEFUNCTION}

    # Retrieves the details of a function, including its expressions, the
    # media context that Elemental Inference derived from the request
    # expression, and the feeds that currently reference it.
    rest_operation get_function, "GetFunction", ::AWS::ElementalInference::GetFunctionRequest, ::AWS::ElementalInference::GetFunctionResponse, "GET", "/v1/function/{id}", path_shape: "GetFunctionRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETFUNCTION}

    # Updates a function. Include only the parameters that you want to
    # change; parameters that you don't include aren't affected. Elemental
    # Inference validates the updated expressions in the same way as
    # CreateFunction.
    #
    # While a feed references the function, you can change only its
    # expressions and its description, and you can set eventBridgeDelivery
    # to DISABLED but not to ENABLED. The request expression must keep
    # referencing the same media context, as reported in contextTypes.
    # Changing an expression changes the behavior of every feed that
    # references the function.
    rest_operation update_function, "UpdateFunction", ::AWS::ElementalInference::UpdateFunctionRequest, ::AWS::ElementalInference::UpdateFunctionResponse, "PATCH", "/v1/function/{id}", path_shape: "UpdateFunctionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEFUNCTION}

    # Deletes a function. If any feed still references the function, the
    # operation returns a ConflictException. A disabled function output
    # still references the function. Use GetFunction to find those feeds,
    # then remove the function output from each one with UpdateFeed, or
    # delete the feed, before retrying.
    #
    # Deleting a function doesn't delete the metadata that it has already
    # produced.
    rest_operation delete_function, "DeleteFunction", ::AWS::ElementalInference::DeleteFunctionRequest, ::AWS::ElementalInference::DeleteFunctionResponse, "DELETE", "/v1/function/{id}", path_shape: "DeleteFunctionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEFUNCTION}

    # Lists the functions in this account, in this Region. Each entry is a
    # summary. To get the expressions of a function, use GetFunction.
    rest_operation list_functions, "ListFunctions", ::AWS::ElementalInference::ListFunctionsRequest, ::AWS::ElementalInference::ListFunctionsResponse, "GET", "/v1/functions",
      errors: [AccessDeniedException, InternalServerErrorException, TooManyRequestException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTFUNCTIONS}

    # Creates a question set. Use a question set to get answers about
    # content that's specific to your business, in addition to the built-in
    # contextual metadata classifications. A question set contains your own
    # questions. You ask Elemental Inference these questions about each shot
    # or scene of the media in a contextual metadata output, and Elemental
    # Inference answers each question with scores. To use a question set,
    # reference it in the customQuestions property of the contextual
    # metadata configuration of a feed output.
    #
    # CreateQuestionSet creates the question set with a DRAFT version that
    # contains the questions in the request. To change DRAFT, use
    # UpdateQuestionSet. To publish DRAFT as a numbered version, use
    # CreateQuestionSetVersion. You can't change a published version.
    #
    # A question set can contain the following types of questions. You must
    # specify at least one question.
    #
    # - yesNo – Elemental Inference answers yes or no.
    # - yesNoPerOption – Elemental Inference answers yes or no for each
    #   option.
    # - chooseOne – Elemental Inference chooses one of the options.
    #
    # A version can contain up to 100 scored items, where each yesNo
    # question, each option of a yesNoPerOption question, and each chooseOne
    # question counts as one item. The name of each question must be unique
    # across all three types.
    rest_operation create_question_set, "CreateQuestionSet", ::AWS::ElementalInference::CreateQuestionSetRequest, ::AWS::ElementalInference::CreateQuestionSetResponse, "POST", "/v1/question-set",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ServiceQuotaExceededException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEQUESTIONSET}

    # Retrieves information about the specified question set at one version.
    # By default, GetQuestionSet returns the DRAFT version. To retrieve a
    # published version, specify questionSetVersion.
    rest_operation get_question_set, "GetQuestionSet", ::AWS::ElementalInference::GetQuestionSetRequest, ::AWS::ElementalInference::GetQuestionSetResponse, "GET", "/v1/question-set/{id}", path_shape: "GetQuestionSetRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUESTIONSET}

    # Updates the DRAFT version of the specified question set.
    # UpdateQuestionSet doesn't create a version and doesn't change
    # published versions. To publish the updated DRAFT as a new version, use
    # CreateQuestionSetVersion.
    #
    # UpdateQuestionSet replaces questions one type at a time. For each of
    # yesNo, yesNoPerOption, and chooseOne: if you omit the array, DRAFT
    # keeps its questions of that type. If you include the array, it
    # replaces all the questions of that type in DRAFT. If you include an
    # empty array, DRAFT no longer has questions of that type. The updated
    # DRAFT must follow the same rules as in CreateQuestionSet, and
    # Elemental Inference applies those rules to the questions that DRAFT
    # keeps as well as to the questions in the request.
    #
    # Feeds that reference the DRAFT version use the updated questions. To
    # make sure that the questions for a feed don't change, reference a
    # published version instead.
    rest_operation update_question_set, "UpdateQuestionSet", ::AWS::ElementalInference::UpdateQuestionSetRequest, ::AWS::ElementalInference::UpdateQuestionSetResponse, "PATCH", "/v1/question-set/{id}", path_shape: "UpdateQuestionSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEQUESTIONSET}

    # Deletes the specified question set, including its DRAFT version and
    # all its published versions. You can't delete a question set while any
    # feed references any of its versions, including an archived feed. You
    # must first remove the question set from the customQuestions
    # configuration of each feed output that references it, or delete those
    # feeds.
    rest_operation delete_question_set, "DeleteQuestionSet", ::AWS::ElementalInference::DeleteQuestionSetRequest, ::AWS::ElementalInference::DeleteQuestionSetResponse, "DELETE", "/v1/question-set/{id}", path_shape: "DeleteQuestionSetRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEQUESTIONSET}

    # Lists the question sets in your account. The response doesn't include
    # the questions in each question set. To retrieve them, use
    # GetQuestionSet.
    rest_operation list_question_sets, "ListQuestionSets", ::AWS::ElementalInference::ListQuestionSetsRequest, ::AWS::ElementalInference::ListQuestionSetsResponse, "GET", "/v1/question-sets",
      errors: [AccessDeniedException, InternalServerErrorException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTQUESTIONSETS}

    # Publishes the DRAFT version of the specified question set as a new
    # version. The new version has the same name and questions as DRAFT, and
    # you can't change it. DRAFT doesn't change, so you can continue to
    # update it.
    #
    # Version numbers start at 1, and each new version has the next number.
    # Elemental Inference never reuses a version number, even after you
    # delete that version.
    #
    # If DRAFT hasn't changed since the latest published version, Elemental
    # Inference doesn't create a version. Instead, it returns the latest
    # version. A change to the name of the question set counts as a change
    # to DRAFT.
    #
    # A question set can have a limited number of versions. If the question
    # set already has the maximum number of versions, Elemental Inference
    # returns ServiceQuotaExceededException. To free space for a new
    # version, delete a version that you no longer need, or create a new
    # question set.
    rest_operation create_question_set_version, "CreateQuestionSetVersion", ::AWS::ElementalInference::CreateQuestionSetVersionRequest, ::AWS::ElementalInference::CreateQuestionSetVersionResponse, "POST", "/v1/question-set/{id}/versions", path_shape: "CreateQuestionSetVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEQUESTIONSETVERSION}

    # Deletes a published version of the specified question set. You can't
    # delete a version while a feed references it, including an archived
    # feed. You can't restore a deleted version, and Elemental Inference
    # doesn't reuse its number.
    #
    # You can't delete the DRAFT version on its own. To delete DRAFT, delete
    # the question set by using DeleteQuestionSet.
    #
    # Deleting a version doesn't change the latestVersion of the question
    # set, even if you delete the highest version.
    rest_operation delete_question_set_version, "DeleteQuestionSetVersion", ::AWS::ElementalInference::DeleteQuestionSetVersionRequest, ::AWS::ElementalInference::DeleteQuestionSetVersionResponse, "DELETE", "/v1/question-set/{id}/versions/{questionSetVersion}", path_shape: "DeleteQuestionSetVersionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEQUESTIONSETVERSION}

    # Lists the versions of the specified question set. The list starts with
    # the DRAFT version, followed by the published versions from the highest
    # version number to the lowest. The list doesn't include deleted
    # versions.
    #
    # The response doesn't include the questions in each version. To
    # retrieve them, use GetQuestionSet and specify questionSetVersion.
    rest_operation list_question_set_versions, "ListQuestionSetVersions", ::AWS::ElementalInference::ListQuestionSetVersionsRequest, ::AWS::ElementalInference::ListQuestionSetVersionsResponse, "GET", "/v1/question-set/{id}/versions", path_shape: "ListQuestionSetVersionsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, TooManyRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTQUESTIONSETVERSIONS}

    def search_fixtures_pages(input : SearchFixturesRequest) : ::Iterator(SearchFixturesResponse)
      Paginators::SearchFixtures.new(self, input)
    end

    define_kwargs_overload(:search_fixtures_pages, SearchFixturesRequest, ::Iterator(SearchFixturesResponse))

    def search_fixtures_each_item(input : SearchFixturesRequest) : ::Iterator(FixtureSummary)
      search_fixtures_pages(input).flat_map do |page|
        page.fixtures || ::Array(FixtureSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_fixtures_each_item, SearchFixturesRequest, ::Iterator(FixtureSummary))

    def list_dictionaries_pages(input : ListDictionariesRequest) : ::Iterator(ListDictionariesResponse)
      Paginators::ListDictionaries.new(self, input)
    end

    define_kwargs_overload(:list_dictionaries_pages, ListDictionariesRequest, ::Iterator(ListDictionariesResponse))

    def list_dictionaries_each_item(input : ListDictionariesRequest) : ::Iterator(DictionarySummary)
      list_dictionaries_pages(input).flat_map do |page|
        page.dictionaries || ::Array(DictionarySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dictionaries_each_item, ListDictionariesRequest, ::Iterator(DictionarySummary))

    def list_feeds_pages(input : ListFeedsRequest) : ::Iterator(ListFeedsResponse)
      Paginators::ListFeeds.new(self, input)
    end

    define_kwargs_overload(:list_feeds_pages, ListFeedsRequest, ::Iterator(ListFeedsResponse))

    def list_feeds_each_item(input : ListFeedsRequest) : ::Iterator(FeedSummary)
      list_feeds_pages(input).flat_map do |page|
        page.feeds || ::Array(FeedSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_feeds_each_item, ListFeedsRequest, ::Iterator(FeedSummary))

    def list_schedule_actions_pages(input : ListScheduleActionsRequest) : ::Iterator(ListScheduleActionsResponse)
      Paginators::ListScheduleActions.new(self, input)
    end

    define_kwargs_overload(:list_schedule_actions_pages, ListScheduleActionsRequest, ::Iterator(ListScheduleActionsResponse))

    def list_schedule_actions_each_item(input : ListScheduleActionsRequest) : ::Iterator(ScheduleAction)
      list_schedule_actions_pages(input).flat_map do |page|
        page.schedule_actions || ::Array(ScheduleAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schedule_actions_each_item, ListScheduleActionsRequest, ::Iterator(ScheduleAction))

    def list_functions_pages(input : ListFunctionsRequest) : ::Iterator(ListFunctionsResponse)
      Paginators::ListFunctions.new(self, input)
    end

    define_kwargs_overload(:list_functions_pages, ListFunctionsRequest, ::Iterator(ListFunctionsResponse))

    def list_functions_each_item(input : ListFunctionsRequest) : ::Iterator(FunctionSummary)
      list_functions_pages(input).flat_map do |page|
        page.functions || ::Array(FunctionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_functions_each_item, ListFunctionsRequest, ::Iterator(FunctionSummary))

    def list_question_sets_pages(input : ListQuestionSetsRequest) : ::Iterator(ListQuestionSetsResponse)
      Paginators::ListQuestionSets.new(self, input)
    end

    define_kwargs_overload(:list_question_sets_pages, ListQuestionSetsRequest, ::Iterator(ListQuestionSetsResponse))

    def list_question_sets_each_item(input : ListQuestionSetsRequest) : ::Iterator(QuestionSetSummary)
      list_question_sets_pages(input).flat_map do |page|
        page.question_sets || ::Array(QuestionSetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_question_sets_each_item, ListQuestionSetsRequest, ::Iterator(QuestionSetSummary))

    def list_question_set_versions_pages(input : ListQuestionSetVersionsRequest) : ::Iterator(ListQuestionSetVersionsResponse)
      Paginators::ListQuestionSetVersions.new(self, input)
    end

    define_kwargs_overload(:list_question_set_versions_pages, ListQuestionSetVersionsRequest, ::Iterator(ListQuestionSetVersionsResponse))

    def list_question_set_versions_each_item(input : ListQuestionSetVersionsRequest) : ::Iterator(QuestionSetVersionSummary)
      list_question_set_versions_pages(input).flat_map do |page|
        page.versions || ::Array(QuestionSetVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_question_set_versions_each_item, ListQuestionSetVersionsRequest, ::Iterator(QuestionSetVersionSummary))

    # Wait until a Feed is deleted
    def wait_until_feed_deleted(input : GetFeedRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetFeedResponse?
      AWS::Waiters.poll(
        waiter_name: "FeedDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetFeedResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_feed(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerErrorException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "TooManyRequestException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetFeedResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_feed_deleted, GetFeedRequest, GetFeedResponse?)
    OPERATIONS = {
      {name: :get_fixture, input: GetFixtureRequest, output: GetFixtureResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :search_fixtures, input: SearchFixturesRequest, output: SearchFixturesResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :create_dictionary, input: CreateDictionaryRequest, output: CreateDictionaryResponse, kind: :request},
      {name: :get_dictionary, input: GetDictionaryRequest, output: GetDictionaryResponse, kind: :request},
      {name: :update_dictionary, input: UpdateDictionaryRequest, output: UpdateDictionaryResponse, kind: :request},
      {name: :delete_dictionary, input: DeleteDictionaryRequest, output: DeleteDictionaryResponse, kind: :request},
      {name: :list_dictionaries, input: ListDictionariesRequest, output: ListDictionariesResponse, kind: :request},
      {name: :export_dictionary_entries, input: ExportDictionaryEntriesRequest, output: ExportDictionaryEntriesResponse, kind: :request},
      {name: :create_feed, input: CreateFeedRequest, output: CreateFeedResponse, kind: :request},
      {name: :get_feed, input: GetFeedRequest, output: GetFeedResponse, kind: :request},
      {name: :update_feed, input: UpdateFeedRequest, output: UpdateFeedResponse, kind: :request},
      {name: :delete_feed, input: DeleteFeedRequest, output: DeleteFeedResponse, kind: :request},
      {name: :list_feeds, input: ListFeedsRequest, output: ListFeedsResponse, kind: :request},
      {name: :associate_feed, input: AssociateFeedRequest, output: AssociateFeedResponse, kind: :request},
      {name: :create_schedule_action, input: CreateScheduleActionRequest, output: CreateScheduleActionResponse, kind: :request},
      {name: :delete_feed_policy, input: DeleteFeedPolicyRequest, output: Nil, kind: :request},
      {name: :delete_schedule_action, input: DeleteScheduleActionRequest, output: DeleteScheduleActionResponse, kind: :request},
      {name: :disassociate_feed, input: DisassociateFeedRequest, output: DisassociateFeedResponse, kind: :request},
      {name: :get_feed_policy, input: GetFeedPolicyRequest, output: GetFeedPolicyResponse, kind: :request},
      {name: :list_schedule_actions, input: ListScheduleActionsRequest, output: ListScheduleActionsResponse, kind: :request},
      {name: :put_feed_policy, input: PutFeedPolicyRequest, output: PutFeedPolicyResponse, kind: :request},
      {name: :create_function, input: CreateFunctionRequest, output: CreateFunctionResponse, kind: :request},
      {name: :get_function, input: GetFunctionRequest, output: GetFunctionResponse, kind: :request},
      {name: :update_function, input: UpdateFunctionRequest, output: UpdateFunctionResponse, kind: :request},
      {name: :delete_function, input: DeleteFunctionRequest, output: DeleteFunctionResponse, kind: :request},
      {name: :list_functions, input: ListFunctionsRequest, output: ListFunctionsResponse, kind: :request},
      {name: :create_question_set, input: CreateQuestionSetRequest, output: CreateQuestionSetResponse, kind: :request},
      {name: :get_question_set, input: GetQuestionSetRequest, output: GetQuestionSetResponse, kind: :request},
      {name: :update_question_set, input: UpdateQuestionSetRequest, output: UpdateQuestionSetResponse, kind: :request},
      {name: :delete_question_set, input: DeleteQuestionSetRequest, output: DeleteQuestionSetResponse, kind: :request},
      {name: :list_question_sets, input: ListQuestionSetsRequest, output: ListQuestionSetsResponse, kind: :request},
      {name: :create_question_set_version, input: CreateQuestionSetVersionRequest, output: CreateQuestionSetVersionResponse, kind: :request},
      {name: :delete_question_set_version, input: DeleteQuestionSetVersionRequest, output: DeleteQuestionSetVersionResponse, kind: :request},
      {name: :list_question_set_versions, input: ListQuestionSetVersionsRequest, output: ListQuestionSetVersionsResponse, kind: :request},
    }
  end
end
