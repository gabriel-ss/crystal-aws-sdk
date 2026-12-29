require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LexModelsV2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("models-v2-lex", config, signing_name: "lex", sdk_id: "Lex Models V2")
    end

    # Create a batch of custom vocabulary items for a given bot locale's
    # custom vocabulary.
    rest_operation batch_create_custom_vocabulary_item, "BatchCreateCustomVocabularyItem", ::AWS::LexModelsV2::BatchCreateCustomVocabularyItemRequest, ::AWS::LexModelsV2::BatchCreateCustomVocabularyItemResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/customvocabulary/DEFAULT/batchcreate", path_shape: "BatchCreateCustomVocabularyItemRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Delete a batch of custom vocabulary items for a given bot locale's
    # custom vocabulary.
    rest_operation batch_delete_custom_vocabulary_item, "BatchDeleteCustomVocabularyItem", ::AWS::LexModelsV2::BatchDeleteCustomVocabularyItemRequest, ::AWS::LexModelsV2::BatchDeleteCustomVocabularyItemResponse, "POST", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/customvocabulary/DEFAULT/batchdelete", path_shape: "BatchDeleteCustomVocabularyItemRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Update a batch of custom vocabulary items for a given bot locale's
    # custom vocabulary.
    rest_operation batch_update_custom_vocabulary_item, "BatchUpdateCustomVocabularyItem", ::AWS::LexModelsV2::BatchUpdateCustomVocabularyItemRequest, ::AWS::LexModelsV2::BatchUpdateCustomVocabularyItemResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/customvocabulary/DEFAULT/batchupdate", path_shape: "BatchUpdateCustomVocabularyItemRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Builds a bot, its intents, and its slot types into a specific locale.
    # A bot can be built into multiple locales. At runtime the locale is
    # used to choose a specific build of the bot.
    rest_operation build_bot_locale, "BuildBotLocale", ::AWS::LexModelsV2::BuildBotLocaleRequest, ::AWS::LexModelsV2::BuildBotLocaleResponse, "POST", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}", path_shape: "BuildBotLocaleRequest",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates an Amazon Lex conversational bot.
    rest_operation create_bot, "CreateBot", ::AWS::LexModelsV2::CreateBotRequest, ::AWS::LexModelsV2::CreateBotResponse, "PUT", "/bots",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates an alias for the specified version of a bot. Use an alias to
    # enable you to change the version of a bot without updating
    # applications that use the bot.
    #
    # For example, you can create an alias called "PROD" that your
    # applications use to call the Amazon Lex bot.
    rest_operation create_bot_alias, "CreateBotAlias", ::AWS::LexModelsV2::CreateBotAliasRequest, ::AWS::LexModelsV2::CreateBotAliasResponse, "PUT", "/bots/{botId}/botaliases", path_shape: "CreateBotAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a locale in the bot. The locale contains the intents and slot
    # types that the bot uses in conversations with users in the specified
    # language and locale. You must add a locale to a bot before you can add
    # intents and slot types to the bot.
    rest_operation create_bot_locale, "CreateBotLocale", ::AWS::LexModelsV2::CreateBotLocaleRequest, ::AWS::LexModelsV2::CreateBotLocaleResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales", path_shape: "CreateBotLocaleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Action to create a replication of the source bot in the secondary
    # region.
    rest_operation create_bot_replica, "CreateBotReplica", ::AWS::LexModelsV2::CreateBotReplicaRequest, ::AWS::LexModelsV2::CreateBotReplicaResponse, "PUT", "/bots/{botId}/replicas", path_shape: "CreateBotReplicaRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates an immutable version of the bot. When you create the first
    # version of a bot, Amazon Lex sets the version number to 1. Subsequent
    # bot versions increase in an increment of 1. The version number will
    # always represent the total number of versions created of the bot, not
    # the current number of versions. If a bot version is deleted, that bot
    # version number will not be reused.
    rest_operation create_bot_version, "CreateBotVersion", ::AWS::LexModelsV2::CreateBotVersionRequest, ::AWS::LexModelsV2::CreateBotVersionResponse, "PUT", "/bots/{botId}/botversions", path_shape: "CreateBotVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a zip archive containing the contents of a bot or a bot
    # locale. The archive contains a directory structure that contains JSON
    # files that define the bot.
    #
    # You can create an archive that contains the complete definition of a
    # bot, or you can specify that the archive contain only the definition
    # of a single bot locale.
    #
    # For more information about exporting bots, and about the structure of
    # the export archive, see [Importing and exporting
    # bots](https://docs.aws.amazon.com/lexv2/latest/dg/importing-exporting.html)
    rest_operation create_export, "CreateExport", ::AWS::LexModelsV2::CreateExportRequest, ::AWS::LexModelsV2::CreateExportResponse, "PUT", "/exports",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates an intent.
    #
    # To define the interaction between the user and your bot, you define
    # one or more intents. For example, for a pizza ordering bot you would
    # create an `OrderPizza` intent.
    #
    # When you create an intent, you must provide a name. You can optionally
    # provide the following:
    #
    # - Sample utterances. For example, "I want to order a pizza" and "Can I
    #   order a pizza." You can't provide utterances for built-in intents.
    # - Information to be gathered. You specify slots for the information
    #   that you bot requests from the user. You can specify standard slot
    #   types, such as date and time, or custom slot types for your
    #   application.
    # - How the intent is fulfilled. You can provide a Lambda function or
    #   configure the intent to return the intent information to your client
    #   application. If you use a Lambda function, Amazon Lex invokes the
    #   function when all of the intent information is available.
    # - A confirmation prompt to send to the user to confirm an intent. For
    #   example, "Shall I order your pizza?"
    # - A conclusion statement to send to the user after the intent is
    #   fulfilled. For example, "I ordered your pizza."
    # - A follow-up prompt that asks the user for additional activity. For
    #   example, "Do you want a drink with your pizza?"
    rest_operation create_intent, "CreateIntent", ::AWS::LexModelsV2::CreateIntentRequest, ::AWS::LexModelsV2::CreateIntentResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/intents", path_shape: "CreateIntentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a new resource policy with the specified policy statements.
    rest_operation create_resource_policy, "CreateResourcePolicy", ::AWS::LexModelsV2::CreateResourcePolicyRequest, ::AWS::LexModelsV2::CreateResourcePolicyResponse, "POST", "/policy/{resourceArn}", path_shape: "CreateResourcePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, PreconditionFailedException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Adds a new resource policy statement to a bot or bot alias. If a
    # resource policy exists, the statement is added to the current resource
    # policy. If a policy doesn't exist, a new policy is created.
    #
    # You can't create a resource policy statement that allows cross-account
    # access.
    #
    # You need to add the `CreateResourcePolicy` or `UpdateResourcePolicy`
    # action to the bot role in order to call the API.
    rest_operation create_resource_policy_statement, "CreateResourcePolicyStatement", ::AWS::LexModelsV2::CreateResourcePolicyStatementRequest, ::AWS::LexModelsV2::CreateResourcePolicyStatementResponse, "POST", "/policy/{resourceArn}/statements", path_shape: "CreateResourcePolicyStatementRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a slot in an intent. A slot is a variable needed to fulfill an
    # intent. For example, an `OrderPizza` intent might need slots for size,
    # crust, and number of pizzas. For each slot, you define one or more
    # utterances that Amazon Lex uses to elicit a response from the user.
    rest_operation create_slot, "CreateSlot", ::AWS::LexModelsV2::CreateSlotRequest, ::AWS::LexModelsV2::CreateSlotResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/intents/{intentId}/slots", path_shape: "CreateSlotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a custom slot type
    #
    # To create a custom slot type, specify a name for the slot type and a
    # set of enumeration values, the values that a slot of this type can
    # assume.
    rest_operation create_slot_type, "CreateSlotType", ::AWS::LexModelsV2::CreateSlotTypeRequest, ::AWS::LexModelsV2::CreateSlotTypeResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/slottypes", path_shape: "CreateSlotTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Create a report that describes the differences between the bot and the
    # test set.
    rest_operation create_test_set_discrepancy_report, "CreateTestSetDiscrepancyReport", ::AWS::LexModelsV2::CreateTestSetDiscrepancyReportRequest, ::AWS::LexModelsV2::CreateTestSetDiscrepancyReportResponse, "POST", "/testsets/{testSetId}/testsetdiscrepancy", path_shape: "CreateTestSetDiscrepancyReportRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets a pre-signed S3 write URL that you use to upload the zip archive
    # when importing a bot or a bot locale.
    rest_operation create_upload_url, "CreateUploadUrl", ::AWS::LexModelsV2::CreateUploadUrlRequest, ::AWS::LexModelsV2::CreateUploadUrlResponse, "POST", "/createuploadurl",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes all versions of a bot, including the `Draft` version. To
    # delete a specific version, use the `DeleteBotVersion` operation.
    #
    # When you delete a bot, all of the resources contained in the bot are
    # also deleted. Deleting a bot removes all locales, intents, slot, and
    # slot types defined for the bot.
    #
    # If a bot has an alias, the `DeleteBot` operation returns a
    # `ResourceInUseException` exception. If you want to delete the bot and
    # the alias, set the `skipResourceInUseCheck` parameter to `true`.
    rest_operation delete_bot, "DeleteBot", ::AWS::LexModelsV2::DeleteBotRequest, ::AWS::LexModelsV2::DeleteBotResponse, "DELETE", "/bots/{botId}", path_shape: "DeleteBotRequest",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes the specified bot alias.
    rest_operation delete_bot_alias, "DeleteBotAlias", ::AWS::LexModelsV2::DeleteBotAliasRequest, ::AWS::LexModelsV2::DeleteBotAliasResponse, "DELETE", "/bots/{botId}/botaliases/{botAliasId}", path_shape: "DeleteBotAliasRequest",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Permanently deletes the recommendations and analysis results for a
    # specific bot analysis request. This operation is provided for GDPR
    # compliance and cannot be undone.
    #
    # After deletion, the analysis results cannot be retrieved. The analysis
    # request ID will still appear in the history list, but attempting to
    # describe the recommendations will return a
    # `ResourceNotFoundException`.
    rest_operation delete_bot_analyzer_recommendation, "DeleteBotAnalyzerRecommendation", ::AWS::LexModelsV2::DeleteBotAnalyzerRecommendationRequest, ::AWS::LexModelsV2::DeleteBotAnalyzerRecommendationResponse, "DELETE", "/bots/{botId}/botanalyzer/{botAnalyzerRequestId}", path_shape: "DeleteBotAnalyzerRecommendationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes a locale from a bot.
    #
    # When you delete a locale, all intents, slots, and slot types defined
    # for the locale are also deleted.
    rest_operation delete_bot_locale, "DeleteBotLocale", ::AWS::LexModelsV2::DeleteBotLocaleRequest, ::AWS::LexModelsV2::DeleteBotLocaleResponse, "DELETE", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}", path_shape: "DeleteBotLocaleRequest",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # The action to delete the replicated bot in the secondary region.
    rest_operation delete_bot_replica, "DeleteBotReplica", ::AWS::LexModelsV2::DeleteBotReplicaRequest, ::AWS::LexModelsV2::DeleteBotReplicaResponse, "DELETE", "/bots/{botId}/replicas/{replicaRegion}", path_shape: "DeleteBotReplicaRequest",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes a specific version of a bot. To delete all versions of a bot,
    # use the
    # [DeleteBot](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_DeleteBot.html)
    # operation.
    rest_operation delete_bot_version, "DeleteBotVersion", ::AWS::LexModelsV2::DeleteBotVersionRequest, ::AWS::LexModelsV2::DeleteBotVersionResponse, "DELETE", "/bots/{botId}/botversions/{botVersion}", path_shape: "DeleteBotVersionRequest",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes a custom vocabulary from the specified locale in the specified
    # bot.
    rest_operation delete_custom_vocabulary, "DeleteCustomVocabulary", ::AWS::LexModelsV2::DeleteCustomVocabularyRequest, ::AWS::LexModelsV2::DeleteCustomVocabularyResponse, "DELETE", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/customvocabulary", path_shape: "DeleteCustomVocabularyRequest",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes a previous export and the associated files stored in an S3
    # bucket.
    rest_operation delete_export, "DeleteExport", ::AWS::LexModelsV2::DeleteExportRequest, ::AWS::LexModelsV2::DeleteExportResponse, "DELETE", "/exports/{exportId}", path_shape: "DeleteExportRequest",
      errors: [InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes a previous import and the associated file stored in an S3
    # bucket.
    rest_operation delete_import, "DeleteImport", ::AWS::LexModelsV2::DeleteImportRequest, ::AWS::LexModelsV2::DeleteImportResponse, "DELETE", "/imports/{importId}", path_shape: "DeleteImportRequest",
      errors: [InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes the specified intent.
    #
    # Deleting an intent also deletes the slots associated with the intent.
    rest_operation delete_intent, "DeleteIntent", ::AWS::LexModelsV2::DeleteIntentRequest, nil, "DELETE", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/intents/{intentId}", return_type: Nil, path_shape: "DeleteIntentRequest",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes an existing policy from a bot or bot alias. If the resource
    # doesn't have a policy attached, Amazon Lex returns an exception.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::LexModelsV2::DeleteResourcePolicyRequest, ::AWS::LexModelsV2::DeleteResourcePolicyResponse, "DELETE", "/policy/{resourceArn}", path_shape: "DeleteResourcePolicyRequest",
      errors: [InternalServerException, PreconditionFailedException, ResourceNotFoundException, ThrottlingException]

    # Deletes a policy statement from a resource policy. If you delete the
    # last statement from a policy, the policy is deleted. If you specify a
    # statement ID that doesn't exist in the policy, or if the bot or bot
    # alias doesn't have a policy attached, Amazon Lex returns an exception.
    #
    # You need to add the `DeleteResourcePolicy` or `UpdateResourcePolicy`
    # action to the bot role in order to call the API.
    rest_operation delete_resource_policy_statement, "DeleteResourcePolicyStatement", ::AWS::LexModelsV2::DeleteResourcePolicyStatementRequest, ::AWS::LexModelsV2::DeleteResourcePolicyStatementResponse, "DELETE", "/policy/{resourceArn}/statements/{statementId}", path_shape: "DeleteResourcePolicyStatementRequest",
      errors: [InternalServerException, PreconditionFailedException, ResourceNotFoundException, ThrottlingException]

    # Deletes the specified slot from an intent.
    rest_operation delete_slot, "DeleteSlot", ::AWS::LexModelsV2::DeleteSlotRequest, nil, "DELETE", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/intents/{intentId}/slots/{slotId}", return_type: Nil, path_shape: "DeleteSlotRequest",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes a slot type from a bot locale.
    #
    # If a slot is using the slot type, Amazon Lex throws a
    # `ResourceInUseException` exception. To avoid the exception, set the
    # `skipResourceInUseCheck` parameter to `true`.
    rest_operation delete_slot_type, "DeleteSlotType", ::AWS::LexModelsV2::DeleteSlotTypeRequest, nil, "DELETE", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/slottypes/{slotTypeId}", return_type: Nil, path_shape: "DeleteSlotTypeRequest",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # The action to delete the selected test set.
    rest_operation delete_test_set, "DeleteTestSet", ::AWS::LexModelsV2::DeleteTestSetRequest, nil, "DELETE", "/testsets/{testSetId}", return_type: Nil, path_shape: "DeleteTestSetRequest",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes stored utterances.
    #
    # Amazon Lex stores the utterances that users send to your bot.
    # Utterances are stored for 15 days for use with the
    # [ListAggregatedUtterances](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListAggregatedUtterances.html)
    # operation, and then stored indefinitely for use in improving the
    # ability of your bot to respond to user input..
    #
    # Use the `DeleteUtterances` operation to manually delete utterances for
    # a specific session. When you use the `DeleteUtterances` operation,
    # utterances stored for improving your bot's ability to respond to user
    # input are deleted immediately. Utterances stored for use with the
    # `ListAggregatedUtterances` operation are deleted after 15 days.
    rest_operation delete_utterances, "DeleteUtterances", ::AWS::LexModelsV2::DeleteUtterancesRequest, ::AWS::LexModelsV2::DeleteUtterancesResponse, "DELETE", "/bots/{botId}/utterances", path_shape: "DeleteUtterancesRequest",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Provides metadata information about a bot.
    rest_operation describe_bot, "DescribeBot", ::AWS::LexModelsV2::DescribeBotRequest, ::AWS::LexModelsV2::DescribeBotResponse, "GET", "/bots/{botId}", path_shape: "DescribeBotRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Get information about a specific bot alias.
    rest_operation describe_bot_alias, "DescribeBotAlias", ::AWS::LexModelsV2::DescribeBotAliasRequest, ::AWS::LexModelsV2::DescribeBotAliasResponse, "GET", "/bots/{botId}/botaliases/{botAliasId}", path_shape: "DescribeBotAliasRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the analysis results and recommendations for bot
    # optimization. The analysis must be in `Available` status before
    # recommendations can be retrieved.
    #
    # Recommendations are returned with pagination support. Each
    # recommendation includes the issue location, priority level, detailed
    # description, and proposed fix.
    rest_operation describe_bot_analyzer_recommendation, "DescribeBotAnalyzerRecommendation", ::AWS::LexModelsV2::DescribeBotAnalyzerRecommendationRequest, ::AWS::LexModelsV2::DescribeBotAnalyzerRecommendationResponse, "POST", "/bots/{botId}/botanalyzer/describe/{botAnalyzerRequestId}", path_shape: "DescribeBotAnalyzerRecommendationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes the settings that a bot has for a specific locale.
    rest_operation describe_bot_locale, "DescribeBotLocale", ::AWS::LexModelsV2::DescribeBotLocaleRequest, ::AWS::LexModelsV2::DescribeBotLocaleResponse, "GET", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}", path_shape: "DescribeBotLocaleRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Provides metadata information about a bot recommendation. This
    # information will enable you to get a description on the request
    # inputs, to download associated transcripts after processing is
    # complete, and to download intents and slot-types generated by the bot
    # recommendation.
    rest_operation describe_bot_recommendation, "DescribeBotRecommendation", ::AWS::LexModelsV2::DescribeBotRecommendationRequest, ::AWS::LexModelsV2::DescribeBotRecommendationResponse, "GET", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/botrecommendations/{botRecommendationId}", path_shape: "DescribeBotRecommendationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Monitors the bot replication status through the UI console.
    rest_operation describe_bot_replica, "DescribeBotReplica", ::AWS::LexModelsV2::DescribeBotReplicaRequest, ::AWS::LexModelsV2::DescribeBotReplicaResponse, "GET", "/bots/{botId}/replicas/{replicaRegion}", path_shape: "DescribeBotReplicaRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns information about a request to generate a bot through natural
    # language description, made through the `StartBotResource` API. Use the
    # `generatedBotLocaleUrl` to retrieve the Amazon S3 object containing
    # the bot locale configuration. You can then modify and import this
    # configuration.
    rest_operation describe_bot_resource_generation, "DescribeBotResourceGeneration", ::AWS::LexModelsV2::DescribeBotResourceGenerationRequest, ::AWS::LexModelsV2::DescribeBotResourceGenerationResponse, "GET", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/generations/{generationId}", path_shape: "DescribeBotResourceGenerationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides metadata about a version of a bot.
    rest_operation describe_bot_version, "DescribeBotVersion", ::AWS::LexModelsV2::DescribeBotVersionRequest, ::AWS::LexModelsV2::DescribeBotVersionResponse, "GET", "/bots/{botId}/botversions/{botVersion}", path_shape: "DescribeBotVersionRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Provides metadata information about a custom vocabulary.
    rest_operation describe_custom_vocabulary_metadata, "DescribeCustomVocabularyMetadata", ::AWS::LexModelsV2::DescribeCustomVocabularyMetadataRequest, ::AWS::LexModelsV2::DescribeCustomVocabularyMetadataResponse, "GET", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/customvocabulary/DEFAULT/metadata", path_shape: "DescribeCustomVocabularyMetadataRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets information about a specific export.
    rest_operation describe_export, "DescribeExport", ::AWS::LexModelsV2::DescribeExportRequest, ::AWS::LexModelsV2::DescribeExportResponse, "GET", "/exports/{exportId}", path_shape: "DescribeExportRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a specific import.
    rest_operation describe_import, "DescribeImport", ::AWS::LexModelsV2::DescribeImportRequest, ::AWS::LexModelsV2::DescribeImportResponse, "GET", "/imports/{importId}", path_shape: "DescribeImportRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns metadata about an intent.
    rest_operation describe_intent, "DescribeIntent", ::AWS::LexModelsV2::DescribeIntentRequest, ::AWS::LexModelsV2::DescribeIntentResponse, "GET", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/intents/{intentId}", path_shape: "DescribeIntentRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets the resource policy and policy revision for a bot or bot alias.
    rest_operation describe_resource_policy, "DescribeResourcePolicy", ::AWS::LexModelsV2::DescribeResourcePolicyRequest, ::AWS::LexModelsV2::DescribeResourcePolicyResponse, "GET", "/policy/{resourceArn}", path_shape: "DescribeResourcePolicyRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Gets metadata information about a slot.
    rest_operation describe_slot, "DescribeSlot", ::AWS::LexModelsV2::DescribeSlotRequest, ::AWS::LexModelsV2::DescribeSlotResponse, "GET", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/intents/{intentId}/slots/{slotId}", path_shape: "DescribeSlotRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets metadata information about a slot type.
    rest_operation describe_slot_type, "DescribeSlotType", ::AWS::LexModelsV2::DescribeSlotTypeRequest, ::AWS::LexModelsV2::DescribeSlotTypeResponse, "GET", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/slottypes/{slotTypeId}", path_shape: "DescribeSlotTypeRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets metadata information about the test execution.
    rest_operation describe_test_execution, "DescribeTestExecution", ::AWS::LexModelsV2::DescribeTestExecutionRequest, ::AWS::LexModelsV2::DescribeTestExecutionResponse, "GET", "/testexecutions/{testExecutionId}", path_shape: "DescribeTestExecutionRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets metadata information about the test set.
    rest_operation describe_test_set, "DescribeTestSet", ::AWS::LexModelsV2::DescribeTestSetRequest, ::AWS::LexModelsV2::DescribeTestSetResponse, "GET", "/testsets/{testSetId}", path_shape: "DescribeTestSetRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets metadata information about the test set discrepancy report.
    rest_operation describe_test_set_discrepancy_report, "DescribeTestSetDiscrepancyReport", ::AWS::LexModelsV2::DescribeTestSetDiscrepancyReportRequest, ::AWS::LexModelsV2::DescribeTestSetDiscrepancyReportResponse, "GET", "/testsetdiscrepancy/{testSetDiscrepancyReportId}", path_shape: "DescribeTestSetDiscrepancyReportRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets metadata information about the test set generation.
    rest_operation describe_test_set_generation, "DescribeTestSetGeneration", ::AWS::LexModelsV2::DescribeTestSetGenerationRequest, ::AWS::LexModelsV2::DescribeTestSetGenerationResponse, "GET", "/testsetgenerations/{testSetGenerationId}", path_shape: "DescribeTestSetGenerationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Generates sample utterances for an intent.
    rest_operation generate_bot_element, "GenerateBotElement", ::AWS::LexModelsV2::GenerateBotElementRequest, ::AWS::LexModelsV2::GenerateBotElementResponse, "POST", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/generate", path_shape: "GenerateBotElementRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # The pre-signed Amazon S3 URL to download the test execution result
    # artifacts.
    rest_operation get_test_execution_artifacts_url, "GetTestExecutionArtifactsUrl", ::AWS::LexModelsV2::GetTestExecutionArtifactsUrlRequest, ::AWS::LexModelsV2::GetTestExecutionArtifactsUrlResponse, "GET", "/testexecutions/{testExecutionId}/artifacturl", path_shape: "GetTestExecutionArtifactsUrlRequest",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Provides a list of utterances that users have sent to the bot.
    #
    # Utterances are aggregated by the text of the utterance. For example,
    # all instances where customers used the phrase "I want to order pizza"
    # are aggregated into the same line in the response.
    #
    # You can see both detected utterances and missed utterances. A detected
    # utterance is where the bot properly recognized the utterance and
    # activated the associated intent. A missed utterance was not recognized
    # by the bot and didn't activate an intent.
    #
    # Utterances can be aggregated for a bot alias or for a bot version, but
    # not both at the same time.
    #
    # Utterances statistics are not generated under the following
    # conditions:
    #
    # - The `childDirected` field was set to true when the bot was created.
    # - You are using slot obfuscation with one or more slots.
    # - You opted out of participating in improving Amazon Lex.
    rest_operation list_aggregated_utterances, "ListAggregatedUtterances", ::AWS::LexModelsV2::ListAggregatedUtterancesRequest, ::AWS::LexModelsV2::ListAggregatedUtterancesResponse, "POST", "/bots/{botId}/aggregatedutterances", path_shape: "ListAggregatedUtterancesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, PreconditionFailedException, ThrottlingException, ValidationException]

    # Gets a list of aliases for the specified bot.
    rest_operation list_bot_aliases, "ListBotAliases", ::AWS::LexModelsV2::ListBotAliasesRequest, ::AWS::LexModelsV2::ListBotAliasesResponse, "POST", "/bots/{botId}/botaliases", path_shape: "ListBotAliasesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # The action to list the replicated bots created from the source bot
    # alias.
    rest_operation list_bot_alias_replicas, "ListBotAliasReplicas", ::AWS::LexModelsV2::ListBotAliasReplicasRequest, ::AWS::LexModelsV2::ListBotAliasReplicasResponse, "POST", "/bots/{botId}/replicas/{replicaRegion}/botaliases", path_shape: "ListBotAliasReplicasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves a list of historical bot analysis executions for a specific
    # bot. You can filter the results by locale and bot version.
    #
    # The history includes all analysis executions regardless of their
    # status, allowing you to track past analyses and their outcomes.
    rest_operation list_bot_analyzer_history, "ListBotAnalyzerHistory", ::AWS::LexModelsV2::ListBotAnalyzerHistoryRequest, ::AWS::LexModelsV2::ListBotAnalyzerHistoryResponse, "POST", "/bots/{botId}/botanalyzer/history", path_shape: "ListBotAnalyzerHistoryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a list of locales for the specified bot.
    rest_operation list_bot_locales, "ListBotLocales", ::AWS::LexModelsV2::ListBotLocalesRequest, ::AWS::LexModelsV2::ListBotLocalesResponse, "POST", "/bots/{botId}/botversions/{botVersion}/botlocales", path_shape: "ListBotLocalesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Get a list of bot recommendations that meet the specified criteria.
    rest_operation list_bot_recommendations, "ListBotRecommendations", ::AWS::LexModelsV2::ListBotRecommendationsRequest, ::AWS::LexModelsV2::ListBotRecommendationsResponse, "POST", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/botrecommendations", path_shape: "ListBotRecommendationsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # The action to list the replicated bots.
    rest_operation list_bot_replicas, "ListBotReplicas", ::AWS::LexModelsV2::ListBotReplicasRequest, ::AWS::LexModelsV2::ListBotReplicasResponse, "POST", "/bots/{botId}/replicas", path_shape: "ListBotReplicasRequest",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Lists the generation requests made for a bot locale.
    rest_operation list_bot_resource_generations, "ListBotResourceGenerations", ::AWS::LexModelsV2::ListBotResourceGenerationsRequest, ::AWS::LexModelsV2::ListBotResourceGenerationsResponse, "POST", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/generations", path_shape: "ListBotResourceGenerationsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a list of available bots.
    rest_operation list_bots, "ListBots", ::AWS::LexModelsV2::ListBotsRequest, ::AWS::LexModelsV2::ListBotsResponse, "POST", "/bots",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Contains information about all the versions replication statuses
    # applicable for Global Resiliency.
    rest_operation list_bot_version_replicas, "ListBotVersionReplicas", ::AWS::LexModelsV2::ListBotVersionReplicasRequest, ::AWS::LexModelsV2::ListBotVersionReplicasResponse, "POST", "/bots/{botId}/replicas/{replicaRegion}/botversions", path_shape: "ListBotVersionReplicasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets information about all of the versions of a bot.
    #
    # The `ListBotVersions` operation returns a summary of each version of a
    # bot. For example, if a bot has three numbered versions, the
    # `ListBotVersions` operation returns for summaries, one for each
    # numbered version and one for the `DRAFT` version.
    #
    # The `ListBotVersions` operation always returns at least one version,
    # the `DRAFT` version.
    rest_operation list_bot_versions, "ListBotVersions", ::AWS::LexModelsV2::ListBotVersionsRequest, ::AWS::LexModelsV2::ListBotVersionsResponse, "POST", "/bots/{botId}/botversions", path_shape: "ListBotVersionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets a list of built-in intents provided by Amazon Lex that you can
    # use in your bot.
    #
    # To use a built-in intent as a the base for your own intent, include
    # the built-in intent signature in the `parentIntentSignature` parameter
    # when you call the `CreateIntent` operation. For more information, see
    # [CreateIntent](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_CreateIntent.html).
    rest_operation list_built_in_intents, "ListBuiltInIntents", ::AWS::LexModelsV2::ListBuiltInIntentsRequest, ::AWS::LexModelsV2::ListBuiltInIntentsResponse, "POST", "/builtins/locales/{localeId}/intents", path_shape: "ListBuiltInIntentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets a list of built-in slot types that meet the specified criteria.
    rest_operation list_built_in_slot_types, "ListBuiltInSlotTypes", ::AWS::LexModelsV2::ListBuiltInSlotTypesRequest, ::AWS::LexModelsV2::ListBuiltInSlotTypesResponse, "POST", "/builtins/locales/{localeId}/slottypes", path_shape: "ListBuiltInSlotTypesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Paginated list of custom vocabulary items for a given bot locale's
    # custom vocabulary.
    rest_operation list_custom_vocabulary_items, "ListCustomVocabularyItems", ::AWS::LexModelsV2::ListCustomVocabularyItemsRequest, ::AWS::LexModelsV2::ListCustomVocabularyItemsResponse, "POST", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/customvocabulary/DEFAULT/list", path_shape: "ListCustomVocabularyItemsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Lists the exports for a bot, bot locale, or custom vocabulary. Exports
    # are kept in the list for 7 days.
    rest_operation list_exports, "ListExports", ::AWS::LexModelsV2::ListExportsRequest, ::AWS::LexModelsV2::ListExportsResponse, "POST", "/exports",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Lists the imports for a bot, bot locale, or custom vocabulary. Imports
    # are kept in the list for 7 days.
    rest_operation list_imports, "ListImports", ::AWS::LexModelsV2::ListImportsRequest, ::AWS::LexModelsV2::ListImportsResponse, "POST", "/imports",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Retrieves summary metrics for the intents in your bot. The following
    # fields are required:
    #
    # - `metrics` – A list of
    #   [AnalyticsIntentMetric](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_AnalyticsIntentMetric.html)
    #   objects. In each object, use the `name` field to specify the metric
    #   to calculate, the `statistic` field to specify whether to calculate
    #   the `Sum`, `Average`, or `Max` number, and the `order` field to
    #   specify whether to sort the results in `Ascending` or `Descending`
    #   order.
    # - `startDateTime` and `endDateTime` – Define a time range for which
    #   you want to retrieve results.
    #
    # Of the optional fields, you can organize the results in the following
    # ways:
    #
    # - Use the `filters` field to filter the results, the `groupBy` field
    #   to specify categories by which to group the results, and the `binBy`
    #   field to specify time intervals by which to group the results.
    # - Use the `maxResults` field to limit the number of results to return
    #   in a single response and the `nextToken` field to return the next
    #   batch of results if the response does not return the full set of
    #   results.
    #
    # Note that an `order` field exists in both `binBy` and `metrics`. You
    # can specify only one `order` in a given request.
    rest_operation list_intent_metrics, "ListIntentMetrics", ::AWS::LexModelsV2::ListIntentMetricsRequest, ::AWS::LexModelsV2::ListIntentMetricsResponse, "POST", "/bots/{botId}/analytics/intentmetrics", path_shape: "ListIntentMetricsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves summary statistics for a path of intents that users take
    # over sessions with your bot. The following fields are required:
    #
    # - `startDateTime` and `endDateTime` – Define a time range for which
    #   you want to retrieve results.
    # - `intentPath` – Define an order of intents for which you want to
    #   retrieve metrics. Separate intents in the path with a forward slash.
    #   For example, populate the `intentPath` field with
    #   `/BookCar/BookHotel` to see details about how many times users
    #   invoked the `BookCar` and `BookHotel` intents in that order.
    #
    # Use the optional `filters` field to filter the results.
    rest_operation list_intent_paths, "ListIntentPaths", ::AWS::LexModelsV2::ListIntentPathsRequest, ::AWS::LexModelsV2::ListIntentPathsResponse, "POST", "/bots/{botId}/analytics/intentpaths", path_shape: "ListIntentPathsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Get a list of intents that meet the specified criteria.
    rest_operation list_intents, "ListIntents", ::AWS::LexModelsV2::ListIntentsRequest, ::AWS::LexModelsV2::ListIntentsResponse, "POST", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/intents", path_shape: "ListIntentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves summary metrics for the stages within intents in your bot.
    # The following fields are required:
    #
    # - `metrics` – A list of
    #   [AnalyticsIntentStageMetric](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_AnalyticsIntentStageMetric.html)
    #   objects. In each object, use the `name` field to specify the metric
    #   to calculate, the `statistic` field to specify whether to calculate
    #   the `Sum`, `Average`, or `Max` number, and the `order` field to
    #   specify whether to sort the results in `Ascending` or `Descending`
    #   order.
    # - `startDateTime` and `endDateTime` – Define a time range for which
    #   you want to retrieve results.
    #
    # Of the optional fields, you can organize the results in the following
    # ways:
    #
    # - Use the `filters` field to filter the results, the `groupBy` field
    #   to specify categories by which to group the results, and the `binBy`
    #   field to specify time intervals by which to group the results.
    # - Use the `maxResults` field to limit the number of results to return
    #   in a single response and the `nextToken` field to return the next
    #   batch of results if the response does not return the full set of
    #   results.
    #
    # Note that an `order` field exists in both `binBy` and `metrics`. You
    # can only specify one `order` in a given request.
    rest_operation list_intent_stage_metrics, "ListIntentStageMetrics", ::AWS::LexModelsV2::ListIntentStageMetricsRequest, ::AWS::LexModelsV2::ListIntentStageMetricsResponse, "POST", "/bots/{botId}/analytics/intentstagemetrics", path_shape: "ListIntentStageMetricsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets a list of recommended intents provided by the bot recommendation
    # that you can use in your bot. Intents in the response are ordered by
    # relevance.
    rest_operation list_recommended_intents, "ListRecommendedIntents", ::AWS::LexModelsV2::ListRecommendedIntentsRequest, ::AWS::LexModelsV2::ListRecommendedIntentsResponse, "POST", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/botrecommendations/{botRecommendationId}/intents", path_shape: "ListRecommendedIntentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves a list of metadata for individual user sessions with your
    # bot. The `startDateTime` and `endDateTime` fields are required. These
    # fields define a time range for which you want to retrieve results. Of
    # the optional fields, you can organize the results in the following
    # ways:
    #
    # - Use the `filters` field to filter the results and the `sortBy` field
    #   to specify the values by which to sort the results.
    # - Use the `maxResults` field to limit the number of results to return
    #   in a single response and the `nextToken` field to return the next
    #   batch of results if the response does not return the full set of
    #   results.
    rest_operation list_session_analytics_data, "ListSessionAnalyticsData", ::AWS::LexModelsV2::ListSessionAnalyticsDataRequest, ::AWS::LexModelsV2::ListSessionAnalyticsDataResponse, "POST", "/bots/{botId}/analytics/sessions", path_shape: "ListSessionAnalyticsDataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves summary metrics for the user sessions with your bot. The
    # following fields are required:
    #
    # - `metrics` – A list of
    #   [AnalyticsSessionMetric](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_AnalyticsSessionMetric.html)
    #   objects. In each object, use the `name` field to specify the metric
    #   to calculate, the `statistic` field to specify whether to calculate
    #   the `Sum`, `Average`, or `Max` number, and the `order` field to
    #   specify whether to sort the results in `Ascending` or `Descending`
    #   order.
    # - `startDateTime` and `endDateTime` – Define a time range for which
    #   you want to retrieve results.
    #
    # Of the optional fields, you can organize the results in the following
    # ways:
    #
    # - Use the `filters` field to filter the results, the `groupBy` field
    #   to specify categories by which to group the results, and the `binBy`
    #   field to specify time intervals by which to group the results.
    # - Use the `maxResults` field to limit the number of results to return
    #   in a single response and the `nextToken` field to return the next
    #   batch of results if the response does not return the full set of
    #   results.
    #
    # Note that an `order` field exists in both `binBy` and `metrics`.
    # Currently, you can specify it in either field, but not in both.
    rest_operation list_session_metrics, "ListSessionMetrics", ::AWS::LexModelsV2::ListSessionMetricsRequest, ::AWS::LexModelsV2::ListSessionMetricsResponse, "POST", "/bots/{botId}/analytics/sessionmetrics", path_shape: "ListSessionMetricsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets a list of slots that match the specified criteria.
    rest_operation list_slots, "ListSlots", ::AWS::LexModelsV2::ListSlotsRequest, ::AWS::LexModelsV2::ListSlotsResponse, "POST", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/intents/{intentId}/slots", path_shape: "ListSlotsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets a list of slot types that match the specified criteria.
    rest_operation list_slot_types, "ListSlotTypes", ::AWS::LexModelsV2::ListSlotTypesRequest, ::AWS::LexModelsV2::ListSlotTypesResponse, "POST", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/slottypes", path_shape: "ListSlotTypesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets a list of tags associated with a resource. Only bots, bot
    # aliases, and bot channels can have tags associated with them.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::LexModelsV2::ListTagsForResourceRequest, ::AWS::LexModelsV2::ListTagsForResourceResponse, "GET", "/tags/{resourceARN}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a list of test execution result items.
    rest_operation list_test_execution_result_items, "ListTestExecutionResultItems", ::AWS::LexModelsV2::ListTestExecutionResultItemsRequest, ::AWS::LexModelsV2::ListTestExecutionResultItemsResponse, "POST", "/testexecutions/{testExecutionId}/results", path_shape: "ListTestExecutionResultItemsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # The list of test set executions.
    rest_operation list_test_executions, "ListTestExecutions", ::AWS::LexModelsV2::ListTestExecutionsRequest, ::AWS::LexModelsV2::ListTestExecutionsResponse, "POST", "/testexecutions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # The list of test set records.
    rest_operation list_test_set_records, "ListTestSetRecords", ::AWS::LexModelsV2::ListTestSetRecordsRequest, ::AWS::LexModelsV2::ListTestSetRecordsResponse, "POST", "/testsets/{testSetId}/records", path_shape: "ListTestSetRecordsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # The list of the test sets
    rest_operation list_test_sets, "ListTestSets", ::AWS::LexModelsV2::ListTestSetsRequest, ::AWS::LexModelsV2::ListTestSetsResponse, "POST", "/testsets",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # **Note:**
    #
    # To use this API operation, your IAM role must have permissions to
    # perform the
    # [ListAggregatedUtterances](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListAggregatedUtterances.html)
    # operation, which provides access to utterance-related analytics. See
    # [Viewing utterance
    # statistics](https://docs.aws.amazon.com/lexv2/latest/dg/monitoring-utterances.html)
    # for the IAM policy to apply to the IAM role.
    #
    # Retrieves a list of metadata for individual user utterances to your
    # bot. The following fields are required:
    #
    # - `startDateTime` and `endDateTime` – Define a time range for which
    #   you want to retrieve results.
    #
    # Of the optional fields, you can organize the results in the following
    # ways:
    #
    # - Use the `filters` field to filter the results and the `sortBy` field
    #   to specify the values by which to sort the results.
    # - Use the `maxResults` field to limit the number of results to return
    #   in a single response and the `nextToken` field to return the next
    #   batch of results if the response does not return the full set of
    #   results.
    rest_operation list_utterance_analytics_data, "ListUtteranceAnalyticsData", ::AWS::LexModelsV2::ListUtteranceAnalyticsDataRequest, ::AWS::LexModelsV2::ListUtteranceAnalyticsDataResponse, "POST", "/bots/{botId}/analytics/utterances", path_shape: "ListUtteranceAnalyticsDataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # **Note:**
    #
    # To use this API operation, your IAM role must have permissions to
    # perform the
    # [ListAggregatedUtterances](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListAggregatedUtterances.html)
    # operation, which provides access to utterance-related analytics. See
    # [Viewing utterance
    # statistics](https://docs.aws.amazon.com/lexv2/latest/dg/monitoring-utterances.html)
    # for the IAM policy to apply to the IAM role.
    #
    # Retrieves summary metrics for the utterances in your bot. The
    # following fields are required:
    #
    # - `metrics` – A list of
    #   [AnalyticsUtteranceMetric](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_AnalyticsUtteranceMetric.html)
    #   objects. In each object, use the `name` field to specify the metric
    #   to calculate, the `statistic` field to specify whether to calculate
    #   the `Sum`, `Average`, or `Max` number, and the `order` field to
    #   specify whether to sort the results in `Ascending` or `Descending`
    #   order.
    # - `startDateTime` and `endDateTime` – Define a time range for which
    #   you want to retrieve results.
    #
    # Of the optional fields, you can organize the results in the following
    # ways:
    #
    # - Use the `filters` field to filter the results, the `groupBy` field
    #   to specify categories by which to group the results, and the `binBy`
    #   field to specify time intervals by which to group the results.
    # - Use the `maxResults` field to limit the number of results to return
    #   in a single response and the `nextToken` field to return the next
    #   batch of results if the response does not return the full set of
    #   results.
    #
    # Note that an `order` field exists in both `binBy` and `metrics`.
    # Currently, you can specify it in either field, but not in both.
    rest_operation list_utterance_metrics, "ListUtteranceMetrics", ::AWS::LexModelsV2::ListUtteranceMetricsRequest, ::AWS::LexModelsV2::ListUtteranceMetricsResponse, "POST", "/bots/{botId}/analytics/utterancemetrics", path_shape: "ListUtteranceMetricsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Search for associated transcripts that meet the specified criteria.
    rest_operation search_associated_transcripts, "SearchAssociatedTranscripts", ::AWS::LexModelsV2::SearchAssociatedTranscriptsRequest, ::AWS::LexModelsV2::SearchAssociatedTranscriptsResponse, "POST", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/botrecommendations/{botRecommendationId}/associatedtranscripts", path_shape: "SearchAssociatedTranscriptsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Initiates an asynchronous analysis of your bot configuration using
    # AI-powered analysis to identify potential issues and recommend
    # improvements based on AWS best practices.
    #
    # The analysis examines your bot's configuration, including intents,
    # utterances, slots, and conversation flows, to provide actionable
    # recommendations for optimization.
    rest_operation start_bot_analyzer, "StartBotAnalyzer", ::AWS::LexModelsV2::StartBotAnalyzerRequest, ::AWS::LexModelsV2::StartBotAnalyzerResponse, "POST", "/bots/{botId}/botanalyzer", path_shape: "StartBotAnalyzerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Use this to provide your transcript data, and to start the bot
    # recommendation process.
    rest_operation start_bot_recommendation, "StartBotRecommendation", ::AWS::LexModelsV2::StartBotRecommendationRequest, ::AWS::LexModelsV2::StartBotRecommendationResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/botrecommendations", path_shape: "StartBotRecommendationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Starts a request for the descriptive bot builder to generate a bot
    # locale configuration based on the prompt you provide it. After you
    # make this call, use the `DescribeBotResourceGeneration` operation to
    # check on the status of the generation and for the
    # `generatedBotLocaleUrl` when the generation is complete. Use that
    # value to retrieve the Amazon S3 object containing the bot locale
    # configuration. You can then modify and import this configuration.
    rest_operation start_bot_resource_generation, "StartBotResourceGeneration", ::AWS::LexModelsV2::StartBotResourceGenerationRequest, ::AWS::LexModelsV2::StartBotResourceGenerationResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/startgeneration", path_shape: "StartBotResourceGenerationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Starts importing a bot, bot locale, or custom vocabulary from a zip
    # archive that you uploaded to an S3 bucket.
    rest_operation start_import, "StartImport", ::AWS::LexModelsV2::StartImportRequest, ::AWS::LexModelsV2::StartImportResponse, "PUT", "/imports",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # The action to start test set execution.
    rest_operation start_test_execution, "StartTestExecution", ::AWS::LexModelsV2::StartTestExecutionRequest, ::AWS::LexModelsV2::StartTestExecutionResponse, "POST", "/testsets/{testSetId}/testexecutions", path_shape: "StartTestExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # The action to start the generation of test set.
    rest_operation start_test_set_generation, "StartTestSetGeneration", ::AWS::LexModelsV2::StartTestSetGenerationRequest, ::AWS::LexModelsV2::StartTestSetGenerationResponse, "PUT", "/testsetgenerations",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Cancels an ongoing bot analysis execution. Once stopped, the analysis
    # cannot be resumed and no recommendations will be generated.
    rest_operation stop_bot_analyzer, "StopBotAnalyzer", ::AWS::LexModelsV2::StopBotAnalyzerRequest, ::AWS::LexModelsV2::StopBotAnalyzerResponse, "PUT", "/bots/{botId}/botanalyzer/{botAnalyzerRequestId}/stop", path_shape: "StopBotAnalyzerRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Stop an already running Bot Recommendation request.
    rest_operation stop_bot_recommendation, "StopBotRecommendation", ::AWS::LexModelsV2::StopBotRecommendationRequest, ::AWS::LexModelsV2::StopBotRecommendationResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/botrecommendations/{botRecommendationId}/stopbotrecommendation", path_shape: "StopBotRecommendationRequest",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Adds the specified tags to the specified resource. If a tag key
    # already exists, the existing value is replaced with the new value.
    rest_operation tag_resource, "TagResource", ::AWS::LexModelsV2::TagResourceRequest, ::AWS::LexModelsV2::TagResourceResponse, "POST", "/tags/{resourceARN}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes tags from a bot, bot alias, or bot channel.
    rest_operation untag_resource, "UntagResource", ::AWS::LexModelsV2::UntagResourceRequest, ::AWS::LexModelsV2::UntagResourceResponse, "DELETE", "/tags/{resourceARN}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the configuration of an existing bot.
    rest_operation update_bot, "UpdateBot", ::AWS::LexModelsV2::UpdateBotRequest, ::AWS::LexModelsV2::UpdateBotResponse, "PUT", "/bots/{botId}", path_shape: "UpdateBotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the configuration of an existing bot alias.
    rest_operation update_bot_alias, "UpdateBotAlias", ::AWS::LexModelsV2::UpdateBotAliasRequest, ::AWS::LexModelsV2::UpdateBotAliasResponse, "PUT", "/bots/{botId}/botaliases/{botAliasId}", path_shape: "UpdateBotAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the settings that a bot has for a specific locale.
    rest_operation update_bot_locale, "UpdateBotLocale", ::AWS::LexModelsV2::UpdateBotLocaleRequest, ::AWS::LexModelsV2::UpdateBotLocaleResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}", path_shape: "UpdateBotLocaleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates an existing bot recommendation request.
    rest_operation update_bot_recommendation, "UpdateBotRecommendation", ::AWS::LexModelsV2::UpdateBotRecommendationRequest, ::AWS::LexModelsV2::UpdateBotRecommendationResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/botrecommendations/{botRecommendationId}", path_shape: "UpdateBotRecommendationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the password used to protect an export zip archive.
    #
    # The password is not required. If you don't supply a password, Amazon
    # Lex generates a zip file that is not protected by a password. This is
    # the archive that is available at the pre-signed S3 URL provided by the
    # [DescribeExport](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_DescribeExport.html)
    # operation.
    rest_operation update_export, "UpdateExport", ::AWS::LexModelsV2::UpdateExportRequest, ::AWS::LexModelsV2::UpdateExportResponse, "PUT", "/exports/{exportId}", path_shape: "UpdateExportRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the settings for an intent.
    rest_operation update_intent, "UpdateIntent", ::AWS::LexModelsV2::UpdateIntentRequest, ::AWS::LexModelsV2::UpdateIntentResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/intents/{intentId}", path_shape: "UpdateIntentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Replaces the existing resource policy for a bot or bot alias with a
    # new one. If the policy doesn't exist, Amazon Lex returns an exception.
    rest_operation update_resource_policy, "UpdateResourcePolicy", ::AWS::LexModelsV2::UpdateResourcePolicyRequest, ::AWS::LexModelsV2::UpdateResourcePolicyResponse, "PUT", "/policy/{resourceArn}", path_shape: "UpdateResourcePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, PreconditionFailedException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the settings for a slot.
    rest_operation update_slot, "UpdateSlot", ::AWS::LexModelsV2::UpdateSlotRequest, ::AWS::LexModelsV2::UpdateSlotResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/intents/{intentId}/slots/{slotId}", path_shape: "UpdateSlotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the configuration of an existing slot type.
    rest_operation update_slot_type, "UpdateSlotType", ::AWS::LexModelsV2::UpdateSlotTypeRequest, ::AWS::LexModelsV2::UpdateSlotTypeResponse, "PUT", "/bots/{botId}/botversions/{botVersion}/botlocales/{localeId}/slottypes/{slotTypeId}", path_shape: "UpdateSlotTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # The action to update the test set.
    rest_operation update_test_set, "UpdateTestSet", ::AWS::LexModelsV2::UpdateTestSetRequest, ::AWS::LexModelsV2::UpdateTestSetResponse, "PUT", "/testsets/{testSetId}", path_shape: "UpdateTestSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, PreconditionFailedException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    def describe_bot_analyzer_recommendation_pages(input : DescribeBotAnalyzerRecommendationRequest) : ::Iterator(DescribeBotAnalyzerRecommendationResponse)
      Paginators::DescribeBotAnalyzerRecommendation.new(self, input)
    end

    define_kwargs_overload(:describe_bot_analyzer_recommendation_pages, DescribeBotAnalyzerRecommendationRequest, ::Iterator(DescribeBotAnalyzerRecommendationResponse))

    def describe_bot_analyzer_recommendation_each_item(input : DescribeBotAnalyzerRecommendationRequest) : ::Iterator(BotAnalyzerRecommendation)
      describe_bot_analyzer_recommendation_pages(input).flat_map do |page|
        page.bot_analyzer_recommendation_list || ::Array(BotAnalyzerRecommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_bot_analyzer_recommendation_each_item, DescribeBotAnalyzerRecommendationRequest, ::Iterator(BotAnalyzerRecommendation))

    def list_aggregated_utterances_pages(input : ListAggregatedUtterancesRequest) : ::Iterator(ListAggregatedUtterancesResponse)
      Paginators::ListAggregatedUtterances.new(self, input)
    end

    define_kwargs_overload(:list_aggregated_utterances_pages, ListAggregatedUtterancesRequest, ::Iterator(ListAggregatedUtterancesResponse))

    def list_aggregated_utterances_each_item(input : ListAggregatedUtterancesRequest) : ::Iterator(AggregatedUtterancesSummary)
      list_aggregated_utterances_pages(input).flat_map do |page|
        page.aggregated_utterances_summaries || ::Array(AggregatedUtterancesSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_aggregated_utterances_each_item, ListAggregatedUtterancesRequest, ::Iterator(AggregatedUtterancesSummary))

    def list_bot_aliases_pages(input : ListBotAliasesRequest) : ::Iterator(ListBotAliasesResponse)
      Paginators::ListBotAliases.new(self, input)
    end

    define_kwargs_overload(:list_bot_aliases_pages, ListBotAliasesRequest, ::Iterator(ListBotAliasesResponse))

    def list_bot_aliases_each_item(input : ListBotAliasesRequest) : ::Iterator(BotAliasSummary)
      list_bot_aliases_pages(input).flat_map do |page|
        page.bot_alias_summaries || ::Array(BotAliasSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bot_aliases_each_item, ListBotAliasesRequest, ::Iterator(BotAliasSummary))

    def list_bot_alias_replicas_pages(input : ListBotAliasReplicasRequest) : ::Iterator(ListBotAliasReplicasResponse)
      Paginators::ListBotAliasReplicas.new(self, input)
    end

    define_kwargs_overload(:list_bot_alias_replicas_pages, ListBotAliasReplicasRequest, ::Iterator(ListBotAliasReplicasResponse))

    def list_bot_alias_replicas_each_item(input : ListBotAliasReplicasRequest) : ::Iterator(BotAliasReplicaSummary)
      list_bot_alias_replicas_pages(input).flat_map do |page|
        page.bot_alias_replica_summaries || ::Array(BotAliasReplicaSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bot_alias_replicas_each_item, ListBotAliasReplicasRequest, ::Iterator(BotAliasReplicaSummary))

    def list_bot_analyzer_history_pages(input : ListBotAnalyzerHistoryRequest) : ::Iterator(ListBotAnalyzerHistoryResponse)
      Paginators::ListBotAnalyzerHistory.new(self, input)
    end

    define_kwargs_overload(:list_bot_analyzer_history_pages, ListBotAnalyzerHistoryRequest, ::Iterator(ListBotAnalyzerHistoryResponse))

    def list_bot_analyzer_history_each_item(input : ListBotAnalyzerHistoryRequest) : ::Iterator(BotAnalyzerHistorySummary)
      list_bot_analyzer_history_pages(input).flat_map do |page|
        page.bot_analyzer_history_list || ::Array(BotAnalyzerHistorySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bot_analyzer_history_each_item, ListBotAnalyzerHistoryRequest, ::Iterator(BotAnalyzerHistorySummary))

    def list_bot_locales_pages(input : ListBotLocalesRequest) : ::Iterator(ListBotLocalesResponse)
      Paginators::ListBotLocales.new(self, input)
    end

    define_kwargs_overload(:list_bot_locales_pages, ListBotLocalesRequest, ::Iterator(ListBotLocalesResponse))

    def list_bot_locales_each_item(input : ListBotLocalesRequest) : ::Iterator(BotLocaleSummary)
      list_bot_locales_pages(input).flat_map do |page|
        page.bot_locale_summaries || ::Array(BotLocaleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bot_locales_each_item, ListBotLocalesRequest, ::Iterator(BotLocaleSummary))

    def list_bot_recommendations_pages(input : ListBotRecommendationsRequest) : ::Iterator(ListBotRecommendationsResponse)
      Paginators::ListBotRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_bot_recommendations_pages, ListBotRecommendationsRequest, ::Iterator(ListBotRecommendationsResponse))

    def list_bot_recommendations_each_item(input : ListBotRecommendationsRequest) : ::Iterator(BotRecommendationSummary)
      list_bot_recommendations_pages(input).flat_map do |page|
        page.bot_recommendation_summaries || ::Array(BotRecommendationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bot_recommendations_each_item, ListBotRecommendationsRequest, ::Iterator(BotRecommendationSummary))

    def list_bot_resource_generations_pages(input : ListBotResourceGenerationsRequest) : ::Iterator(ListBotResourceGenerationsResponse)
      Paginators::ListBotResourceGenerations.new(self, input)
    end

    define_kwargs_overload(:list_bot_resource_generations_pages, ListBotResourceGenerationsRequest, ::Iterator(ListBotResourceGenerationsResponse))

    def list_bot_resource_generations_each_item(input : ListBotResourceGenerationsRequest) : ::Iterator(GenerationSummary)
      list_bot_resource_generations_pages(input).flat_map do |page|
        page.generation_summaries || ::Array(GenerationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bot_resource_generations_each_item, ListBotResourceGenerationsRequest, ::Iterator(GenerationSummary))

    def list_bots_pages(input : ListBotsRequest) : ::Iterator(ListBotsResponse)
      Paginators::ListBots.new(self, input)
    end

    define_kwargs_overload(:list_bots_pages, ListBotsRequest, ::Iterator(ListBotsResponse))

    def list_bots_each_item(input : ListBotsRequest) : ::Iterator(BotSummary)
      list_bots_pages(input).flat_map do |page|
        page.bot_summaries || ::Array(BotSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bots_each_item, ListBotsRequest, ::Iterator(BotSummary))

    def list_bot_version_replicas_pages(input : ListBotVersionReplicasRequest) : ::Iterator(ListBotVersionReplicasResponse)
      Paginators::ListBotVersionReplicas.new(self, input)
    end

    define_kwargs_overload(:list_bot_version_replicas_pages, ListBotVersionReplicasRequest, ::Iterator(ListBotVersionReplicasResponse))

    def list_bot_version_replicas_each_item(input : ListBotVersionReplicasRequest) : ::Iterator(BotVersionReplicaSummary)
      list_bot_version_replicas_pages(input).flat_map do |page|
        page.bot_version_replica_summaries || ::Array(BotVersionReplicaSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bot_version_replicas_each_item, ListBotVersionReplicasRequest, ::Iterator(BotVersionReplicaSummary))

    def list_bot_versions_pages(input : ListBotVersionsRequest) : ::Iterator(ListBotVersionsResponse)
      Paginators::ListBotVersions.new(self, input)
    end

    define_kwargs_overload(:list_bot_versions_pages, ListBotVersionsRequest, ::Iterator(ListBotVersionsResponse))

    def list_bot_versions_each_item(input : ListBotVersionsRequest) : ::Iterator(BotVersionSummary)
      list_bot_versions_pages(input).flat_map do |page|
        page.bot_version_summaries || ::Array(BotVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bot_versions_each_item, ListBotVersionsRequest, ::Iterator(BotVersionSummary))

    def list_built_in_intents_pages(input : ListBuiltInIntentsRequest) : ::Iterator(ListBuiltInIntentsResponse)
      Paginators::ListBuiltInIntents.new(self, input)
    end

    define_kwargs_overload(:list_built_in_intents_pages, ListBuiltInIntentsRequest, ::Iterator(ListBuiltInIntentsResponse))

    def list_built_in_intents_each_item(input : ListBuiltInIntentsRequest) : ::Iterator(BuiltInIntentSummary)
      list_built_in_intents_pages(input).flat_map do |page|
        page.built_in_intent_summaries || ::Array(BuiltInIntentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_built_in_intents_each_item, ListBuiltInIntentsRequest, ::Iterator(BuiltInIntentSummary))

    def list_built_in_slot_types_pages(input : ListBuiltInSlotTypesRequest) : ::Iterator(ListBuiltInSlotTypesResponse)
      Paginators::ListBuiltInSlotTypes.new(self, input)
    end

    define_kwargs_overload(:list_built_in_slot_types_pages, ListBuiltInSlotTypesRequest, ::Iterator(ListBuiltInSlotTypesResponse))

    def list_built_in_slot_types_each_item(input : ListBuiltInSlotTypesRequest) : ::Iterator(BuiltInSlotTypeSummary)
      list_built_in_slot_types_pages(input).flat_map do |page|
        page.built_in_slot_type_summaries || ::Array(BuiltInSlotTypeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_built_in_slot_types_each_item, ListBuiltInSlotTypesRequest, ::Iterator(BuiltInSlotTypeSummary))

    def list_custom_vocabulary_items_pages(input : ListCustomVocabularyItemsRequest) : ::Iterator(ListCustomVocabularyItemsResponse)
      Paginators::ListCustomVocabularyItems.new(self, input)
    end

    define_kwargs_overload(:list_custom_vocabulary_items_pages, ListCustomVocabularyItemsRequest, ::Iterator(ListCustomVocabularyItemsResponse))

    def list_custom_vocabulary_items_each_item(input : ListCustomVocabularyItemsRequest) : ::Iterator(CustomVocabularyItem)
      list_custom_vocabulary_items_pages(input).flat_map do |page|
        page.custom_vocabulary_items || ::Array(CustomVocabularyItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_vocabulary_items_each_item, ListCustomVocabularyItemsRequest, ::Iterator(CustomVocabularyItem))

    def list_exports_pages(input : ListExportsRequest) : ::Iterator(ListExportsResponse)
      Paginators::ListExports.new(self, input)
    end

    define_kwargs_overload(:list_exports_pages, ListExportsRequest, ::Iterator(ListExportsResponse))

    def list_exports_each_item(input : ListExportsRequest) : ::Iterator(ExportSummary)
      list_exports_pages(input).flat_map do |page|
        page.export_summaries || ::Array(ExportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_exports_each_item, ListExportsRequest, ::Iterator(ExportSummary))

    def list_imports_pages(input : ListImportsRequest) : ::Iterator(ListImportsResponse)
      Paginators::ListImports.new(self, input)
    end

    define_kwargs_overload(:list_imports_pages, ListImportsRequest, ::Iterator(ListImportsResponse))

    def list_imports_each_item(input : ListImportsRequest) : ::Iterator(ImportSummary)
      list_imports_pages(input).flat_map do |page|
        page.import_summaries || ::Array(ImportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_imports_each_item, ListImportsRequest, ::Iterator(ImportSummary))

    def list_intent_metrics_pages(input : ListIntentMetricsRequest) : ::Iterator(ListIntentMetricsResponse)
      Paginators::ListIntentMetrics.new(self, input)
    end

    define_kwargs_overload(:list_intent_metrics_pages, ListIntentMetricsRequest, ::Iterator(ListIntentMetricsResponse))

    def list_intent_metrics_each_item(input : ListIntentMetricsRequest) : ::Iterator(AnalyticsIntentResult)
      list_intent_metrics_pages(input).flat_map do |page|
        page.results || ::Array(AnalyticsIntentResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_intent_metrics_each_item, ListIntentMetricsRequest, ::Iterator(AnalyticsIntentResult))

    def list_intents_pages(input : ListIntentsRequest) : ::Iterator(ListIntentsResponse)
      Paginators::ListIntents.new(self, input)
    end

    define_kwargs_overload(:list_intents_pages, ListIntentsRequest, ::Iterator(ListIntentsResponse))

    def list_intents_each_item(input : ListIntentsRequest) : ::Iterator(IntentSummary)
      list_intents_pages(input).flat_map do |page|
        page.intent_summaries || ::Array(IntentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_intents_each_item, ListIntentsRequest, ::Iterator(IntentSummary))

    def list_intent_stage_metrics_pages(input : ListIntentStageMetricsRequest) : ::Iterator(ListIntentStageMetricsResponse)
      Paginators::ListIntentStageMetrics.new(self, input)
    end

    define_kwargs_overload(:list_intent_stage_metrics_pages, ListIntentStageMetricsRequest, ::Iterator(ListIntentStageMetricsResponse))

    def list_intent_stage_metrics_each_item(input : ListIntentStageMetricsRequest) : ::Iterator(AnalyticsIntentStageResult)
      list_intent_stage_metrics_pages(input).flat_map do |page|
        page.results || ::Array(AnalyticsIntentStageResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_intent_stage_metrics_each_item, ListIntentStageMetricsRequest, ::Iterator(AnalyticsIntentStageResult))

    def list_recommended_intents_pages(input : ListRecommendedIntentsRequest) : ::Iterator(ListRecommendedIntentsResponse)
      Paginators::ListRecommendedIntents.new(self, input)
    end

    define_kwargs_overload(:list_recommended_intents_pages, ListRecommendedIntentsRequest, ::Iterator(ListRecommendedIntentsResponse))

    def list_recommended_intents_each_item(input : ListRecommendedIntentsRequest) : ::Iterator(RecommendedIntentSummary)
      list_recommended_intents_pages(input).flat_map do |page|
        page.summary_list || ::Array(RecommendedIntentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommended_intents_each_item, ListRecommendedIntentsRequest, ::Iterator(RecommendedIntentSummary))

    def list_session_analytics_data_pages(input : ListSessionAnalyticsDataRequest) : ::Iterator(ListSessionAnalyticsDataResponse)
      Paginators::ListSessionAnalyticsData.new(self, input)
    end

    define_kwargs_overload(:list_session_analytics_data_pages, ListSessionAnalyticsDataRequest, ::Iterator(ListSessionAnalyticsDataResponse))

    def list_session_analytics_data_each_item(input : ListSessionAnalyticsDataRequest) : ::Iterator(SessionSpecification)
      list_session_analytics_data_pages(input).flat_map do |page|
        page.sessions || ::Array(SessionSpecification?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_session_analytics_data_each_item, ListSessionAnalyticsDataRequest, ::Iterator(SessionSpecification))

    def list_session_metrics_pages(input : ListSessionMetricsRequest) : ::Iterator(ListSessionMetricsResponse)
      Paginators::ListSessionMetrics.new(self, input)
    end

    define_kwargs_overload(:list_session_metrics_pages, ListSessionMetricsRequest, ::Iterator(ListSessionMetricsResponse))

    def list_session_metrics_each_item(input : ListSessionMetricsRequest) : ::Iterator(AnalyticsSessionResult)
      list_session_metrics_pages(input).flat_map do |page|
        page.results || ::Array(AnalyticsSessionResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_session_metrics_each_item, ListSessionMetricsRequest, ::Iterator(AnalyticsSessionResult))

    def list_slots_pages(input : ListSlotsRequest) : ::Iterator(ListSlotsResponse)
      Paginators::ListSlots.new(self, input)
    end

    define_kwargs_overload(:list_slots_pages, ListSlotsRequest, ::Iterator(ListSlotsResponse))

    def list_slots_each_item(input : ListSlotsRequest) : ::Iterator(SlotSummary)
      list_slots_pages(input).flat_map do |page|
        page.slot_summaries || ::Array(SlotSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_slots_each_item, ListSlotsRequest, ::Iterator(SlotSummary))

    def list_slot_types_pages(input : ListSlotTypesRequest) : ::Iterator(ListSlotTypesResponse)
      Paginators::ListSlotTypes.new(self, input)
    end

    define_kwargs_overload(:list_slot_types_pages, ListSlotTypesRequest, ::Iterator(ListSlotTypesResponse))

    def list_slot_types_each_item(input : ListSlotTypesRequest) : ::Iterator(SlotTypeSummary)
      list_slot_types_pages(input).flat_map do |page|
        page.slot_type_summaries || ::Array(SlotTypeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_slot_types_each_item, ListSlotTypesRequest, ::Iterator(SlotTypeSummary))

    def list_test_execution_result_items_pages(input : ListTestExecutionResultItemsRequest) : ::Iterator(ListTestExecutionResultItemsResponse)
      Paginators::ListTestExecutionResultItems.new(self, input)
    end

    define_kwargs_overload(:list_test_execution_result_items_pages, ListTestExecutionResultItemsRequest, ::Iterator(ListTestExecutionResultItemsResponse))

    def list_test_executions_pages(input : ListTestExecutionsRequest) : ::Iterator(ListTestExecutionsResponse)
      Paginators::ListTestExecutions.new(self, input)
    end

    define_kwargs_overload(:list_test_executions_pages, ListTestExecutionsRequest, ::Iterator(ListTestExecutionsResponse))

    def list_test_executions_each_item(input : ListTestExecutionsRequest) : ::Iterator(TestExecutionSummary)
      list_test_executions_pages(input).flat_map do |page|
        page.test_executions || ::Array(TestExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_executions_each_item, ListTestExecutionsRequest, ::Iterator(TestExecutionSummary))

    def list_test_set_records_pages(input : ListTestSetRecordsRequest) : ::Iterator(ListTestSetRecordsResponse)
      Paginators::ListTestSetRecords.new(self, input)
    end

    define_kwargs_overload(:list_test_set_records_pages, ListTestSetRecordsRequest, ::Iterator(ListTestSetRecordsResponse))

    def list_test_set_records_each_item(input : ListTestSetRecordsRequest) : ::Iterator(TestSetTurnRecord)
      list_test_set_records_pages(input).flat_map do |page|
        page.test_set_records || ::Array(TestSetTurnRecord?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_set_records_each_item, ListTestSetRecordsRequest, ::Iterator(TestSetTurnRecord))

    def list_test_sets_pages(input : ListTestSetsRequest) : ::Iterator(ListTestSetsResponse)
      Paginators::ListTestSets.new(self, input)
    end

    define_kwargs_overload(:list_test_sets_pages, ListTestSetsRequest, ::Iterator(ListTestSetsResponse))

    def list_test_sets_each_item(input : ListTestSetsRequest) : ::Iterator(TestSetSummary)
      list_test_sets_pages(input).flat_map do |page|
        page.test_sets || ::Array(TestSetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_sets_each_item, ListTestSetsRequest, ::Iterator(TestSetSummary))

    def list_utterance_analytics_data_pages(input : ListUtteranceAnalyticsDataRequest) : ::Iterator(ListUtteranceAnalyticsDataResponse)
      Paginators::ListUtteranceAnalyticsData.new(self, input)
    end

    define_kwargs_overload(:list_utterance_analytics_data_pages, ListUtteranceAnalyticsDataRequest, ::Iterator(ListUtteranceAnalyticsDataResponse))

    def list_utterance_analytics_data_each_item(input : ListUtteranceAnalyticsDataRequest) : ::Iterator(UtteranceSpecification)
      list_utterance_analytics_data_pages(input).flat_map do |page|
        page.utterances || ::Array(UtteranceSpecification?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_utterance_analytics_data_each_item, ListUtteranceAnalyticsDataRequest, ::Iterator(UtteranceSpecification))

    def list_utterance_metrics_pages(input : ListUtteranceMetricsRequest) : ::Iterator(ListUtteranceMetricsResponse)
      Paginators::ListUtteranceMetrics.new(self, input)
    end

    define_kwargs_overload(:list_utterance_metrics_pages, ListUtteranceMetricsRequest, ::Iterator(ListUtteranceMetricsResponse))

    def list_utterance_metrics_each_item(input : ListUtteranceMetricsRequest) : ::Iterator(AnalyticsUtteranceResult)
      list_utterance_metrics_pages(input).flat_map do |page|
        page.results || ::Array(AnalyticsUtteranceResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_utterance_metrics_each_item, ListUtteranceMetricsRequest, ::Iterator(AnalyticsUtteranceResult))

    # Wait until a bot is available
    def wait_until_bot_available(input : DescribeBotRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeBotResponse
      AWS::Waiters.poll(
        waiter_name: "BotAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeBotResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_bot(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_status).try { |__v| __v.to_s == "Available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_status).try { |__v| __v.to_s == "Deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_status).try { |__v| __v.to_s == "Inactive" }))))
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
      end.as(DescribeBotResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_bot_available, DescribeBotRequest, DescribeBotResponse)

    # Wait until a bot alias is available
    def wait_until_bot_alias_available(input : DescribeBotAliasRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeBotAliasResponse
      AWS::Waiters.poll(
        waiter_name: "BotAliasAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeBotAliasResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_bot_alias(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_alias_status).try { |__v| __v.to_s == "Available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_alias_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_alias_status).try { |__v| __v.to_s == "Deleting" }))))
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
      end.as(DescribeBotAliasResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_bot_alias_available, DescribeBotAliasRequest, DescribeBotAliasResponse)

    # Wait until a bot locale is built
    def wait_until_bot_locale_built(input : DescribeBotLocaleRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeBotLocaleResponse
      AWS::Waiters.poll(
        waiter_name: "BotLocaleBuilt",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeBotLocaleResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_bot_locale(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "Built" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "Deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "NotBuilt" }))))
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
      end.as(DescribeBotLocaleResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_bot_locale_built, DescribeBotLocaleRequest, DescribeBotLocaleResponse)

    # Wait unit a bot locale is created
    def wait_until_bot_locale_created(input : DescribeBotLocaleRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeBotLocaleResponse
      AWS::Waiters.poll(
        waiter_name: "BotLocaleCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeBotLocaleResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_bot_locale(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "Built" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "ReadyExpressTesting" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "NotBuilt" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "Deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "Failed" }))))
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
      end.as(DescribeBotLocaleResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_bot_locale_created, DescribeBotLocaleRequest, DescribeBotLocaleResponse)

    # Wait until a bot locale build is ready for express testing
    def wait_until_bot_locale_express_testing_available(input : DescribeBotLocaleRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeBotLocaleResponse
      AWS::Waiters.poll(
        waiter_name: "BotLocaleExpressTestingAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeBotLocaleResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_bot_locale(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "Built" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "ReadyExpressTesting" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "Deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_locale_status).try { |__v| __v.to_s == "NotBuilt" }))))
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
      end.as(DescribeBotLocaleResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_bot_locale_express_testing_available, DescribeBotLocaleRequest, DescribeBotLocaleResponse)

    # Wait until a bot version is available
    def wait_until_bot_version_available(input : DescribeBotVersionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeBotVersionResponse
      AWS::Waiters.poll(
        waiter_name: "BotVersionAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeBotVersionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_bot_version(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_status).try { |__v| __v.to_s == "Available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_status).try { |__v| __v.to_s == "Deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bot_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "retry"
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
      end.as(DescribeBotVersionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_bot_version_available, DescribeBotVersionRequest, DescribeBotVersionResponse)

    # Wait until a bot has been exported
    def wait_until_bot_export_completed(input : DescribeExportRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeExportResponse
      AWS::Waiters.poll(
        waiter_name: "BotExportCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeExportResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_export(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.export_status).try { |__v| __v.to_s == "Completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.export_status).try { |__v| __v.to_s == "Deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.export_status).try { |__v| __v.to_s == "Failed" }))))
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
      end.as(DescribeExportResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_bot_export_completed, DescribeExportRequest, DescribeExportResponse)

    # Wait until a bot has been imported
    def wait_until_bot_import_completed(input : DescribeImportRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeImportResponse
      AWS::Waiters.poll(
        waiter_name: "BotImportCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeImportResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_import(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.import_status).try { |__v| __v.to_s == "Completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.import_status).try { |__v| __v.to_s == "Deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.import_status).try { |__v| __v.to_s == "Failed" }))))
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
      end.as(DescribeImportResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_bot_import_completed, DescribeImportRequest, DescribeImportResponse)
    OPERATIONS = {
      {name: :batch_create_custom_vocabulary_item, input: BatchCreateCustomVocabularyItemRequest, output: BatchCreateCustomVocabularyItemResponse, kind: :request},
      {name: :batch_delete_custom_vocabulary_item, input: BatchDeleteCustomVocabularyItemRequest, output: BatchDeleteCustomVocabularyItemResponse, kind: :request},
      {name: :batch_update_custom_vocabulary_item, input: BatchUpdateCustomVocabularyItemRequest, output: BatchUpdateCustomVocabularyItemResponse, kind: :request},
      {name: :build_bot_locale, input: BuildBotLocaleRequest, output: BuildBotLocaleResponse, kind: :request},
      {name: :create_bot, input: CreateBotRequest, output: CreateBotResponse, kind: :request},
      {name: :create_bot_alias, input: CreateBotAliasRequest, output: CreateBotAliasResponse, kind: :request},
      {name: :create_bot_locale, input: CreateBotLocaleRequest, output: CreateBotLocaleResponse, kind: :request},
      {name: :create_bot_replica, input: CreateBotReplicaRequest, output: CreateBotReplicaResponse, kind: :request},
      {name: :create_bot_version, input: CreateBotVersionRequest, output: CreateBotVersionResponse, kind: :request},
      {name: :create_export, input: CreateExportRequest, output: CreateExportResponse, kind: :request},
      {name: :create_intent, input: CreateIntentRequest, output: CreateIntentResponse, kind: :request},
      {name: :create_resource_policy, input: CreateResourcePolicyRequest, output: CreateResourcePolicyResponse, kind: :request},
      {name: :create_resource_policy_statement, input: CreateResourcePolicyStatementRequest, output: CreateResourcePolicyStatementResponse, kind: :request},
      {name: :create_slot, input: CreateSlotRequest, output: CreateSlotResponse, kind: :request},
      {name: :create_slot_type, input: CreateSlotTypeRequest, output: CreateSlotTypeResponse, kind: :request},
      {name: :create_test_set_discrepancy_report, input: CreateTestSetDiscrepancyReportRequest, output: CreateTestSetDiscrepancyReportResponse, kind: :request},
      {name: :create_upload_url, input: CreateUploadUrlRequest, output: CreateUploadUrlResponse, kind: :request},
      {name: :delete_bot, input: DeleteBotRequest, output: DeleteBotResponse, kind: :request},
      {name: :delete_bot_alias, input: DeleteBotAliasRequest, output: DeleteBotAliasResponse, kind: :request},
      {name: :delete_bot_analyzer_recommendation, input: DeleteBotAnalyzerRecommendationRequest, output: DeleteBotAnalyzerRecommendationResponse, kind: :request},
      {name: :delete_bot_locale, input: DeleteBotLocaleRequest, output: DeleteBotLocaleResponse, kind: :request},
      {name: :delete_bot_replica, input: DeleteBotReplicaRequest, output: DeleteBotReplicaResponse, kind: :request},
      {name: :delete_bot_version, input: DeleteBotVersionRequest, output: DeleteBotVersionResponse, kind: :request},
      {name: :delete_custom_vocabulary, input: DeleteCustomVocabularyRequest, output: DeleteCustomVocabularyResponse, kind: :request},
      {name: :delete_export, input: DeleteExportRequest, output: DeleteExportResponse, kind: :request},
      {name: :delete_import, input: DeleteImportRequest, output: DeleteImportResponse, kind: :request},
      {name: :delete_intent, input: DeleteIntentRequest, output: Nil, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_resource_policy_statement, input: DeleteResourcePolicyStatementRequest, output: DeleteResourcePolicyStatementResponse, kind: :request},
      {name: :delete_slot, input: DeleteSlotRequest, output: Nil, kind: :request},
      {name: :delete_slot_type, input: DeleteSlotTypeRequest, output: Nil, kind: :request},
      {name: :delete_test_set, input: DeleteTestSetRequest, output: Nil, kind: :request},
      {name: :delete_utterances, input: DeleteUtterancesRequest, output: DeleteUtterancesResponse, kind: :request},
      {name: :describe_bot, input: DescribeBotRequest, output: DescribeBotResponse, kind: :request},
      {name: :describe_bot_alias, input: DescribeBotAliasRequest, output: DescribeBotAliasResponse, kind: :request},
      {name: :describe_bot_analyzer_recommendation, input: DescribeBotAnalyzerRecommendationRequest, output: DescribeBotAnalyzerRecommendationResponse, kind: :request},
      {name: :describe_bot_locale, input: DescribeBotLocaleRequest, output: DescribeBotLocaleResponse, kind: :request},
      {name: :describe_bot_recommendation, input: DescribeBotRecommendationRequest, output: DescribeBotRecommendationResponse, kind: :request},
      {name: :describe_bot_replica, input: DescribeBotReplicaRequest, output: DescribeBotReplicaResponse, kind: :request},
      {name: :describe_bot_resource_generation, input: DescribeBotResourceGenerationRequest, output: DescribeBotResourceGenerationResponse, kind: :request},
      {name: :describe_bot_version, input: DescribeBotVersionRequest, output: DescribeBotVersionResponse, kind: :request},
      {name: :describe_custom_vocabulary_metadata, input: DescribeCustomVocabularyMetadataRequest, output: DescribeCustomVocabularyMetadataResponse, kind: :request},
      {name: :describe_export, input: DescribeExportRequest, output: DescribeExportResponse, kind: :request},
      {name: :describe_import, input: DescribeImportRequest, output: DescribeImportResponse, kind: :request},
      {name: :describe_intent, input: DescribeIntentRequest, output: DescribeIntentResponse, kind: :request},
      {name: :describe_resource_policy, input: DescribeResourcePolicyRequest, output: DescribeResourcePolicyResponse, kind: :request},
      {name: :describe_slot, input: DescribeSlotRequest, output: DescribeSlotResponse, kind: :request},
      {name: :describe_slot_type, input: DescribeSlotTypeRequest, output: DescribeSlotTypeResponse, kind: :request},
      {name: :describe_test_execution, input: DescribeTestExecutionRequest, output: DescribeTestExecutionResponse, kind: :request},
      {name: :describe_test_set, input: DescribeTestSetRequest, output: DescribeTestSetResponse, kind: :request},
      {name: :describe_test_set_discrepancy_report, input: DescribeTestSetDiscrepancyReportRequest, output: DescribeTestSetDiscrepancyReportResponse, kind: :request},
      {name: :describe_test_set_generation, input: DescribeTestSetGenerationRequest, output: DescribeTestSetGenerationResponse, kind: :request},
      {name: :generate_bot_element, input: GenerateBotElementRequest, output: GenerateBotElementResponse, kind: :request},
      {name: :get_test_execution_artifacts_url, input: GetTestExecutionArtifactsUrlRequest, output: GetTestExecutionArtifactsUrlResponse, kind: :request},
      {name: :list_aggregated_utterances, input: ListAggregatedUtterancesRequest, output: ListAggregatedUtterancesResponse, kind: :request},
      {name: :list_bot_aliases, input: ListBotAliasesRequest, output: ListBotAliasesResponse, kind: :request},
      {name: :list_bot_alias_replicas, input: ListBotAliasReplicasRequest, output: ListBotAliasReplicasResponse, kind: :request},
      {name: :list_bot_analyzer_history, input: ListBotAnalyzerHistoryRequest, output: ListBotAnalyzerHistoryResponse, kind: :request},
      {name: :list_bot_locales, input: ListBotLocalesRequest, output: ListBotLocalesResponse, kind: :request},
      {name: :list_bot_recommendations, input: ListBotRecommendationsRequest, output: ListBotRecommendationsResponse, kind: :request},
      {name: :list_bot_replicas, input: ListBotReplicasRequest, output: ListBotReplicasResponse, kind: :request},
      {name: :list_bot_resource_generations, input: ListBotResourceGenerationsRequest, output: ListBotResourceGenerationsResponse, kind: :request},
      {name: :list_bots, input: ListBotsRequest, output: ListBotsResponse, kind: :request},
      {name: :list_bot_version_replicas, input: ListBotVersionReplicasRequest, output: ListBotVersionReplicasResponse, kind: :request},
      {name: :list_bot_versions, input: ListBotVersionsRequest, output: ListBotVersionsResponse, kind: :request},
      {name: :list_built_in_intents, input: ListBuiltInIntentsRequest, output: ListBuiltInIntentsResponse, kind: :request},
      {name: :list_built_in_slot_types, input: ListBuiltInSlotTypesRequest, output: ListBuiltInSlotTypesResponse, kind: :request},
      {name: :list_custom_vocabulary_items, input: ListCustomVocabularyItemsRequest, output: ListCustomVocabularyItemsResponse, kind: :request},
      {name: :list_exports, input: ListExportsRequest, output: ListExportsResponse, kind: :request},
      {name: :list_imports, input: ListImportsRequest, output: ListImportsResponse, kind: :request},
      {name: :list_intent_metrics, input: ListIntentMetricsRequest, output: ListIntentMetricsResponse, kind: :request},
      {name: :list_intent_paths, input: ListIntentPathsRequest, output: ListIntentPathsResponse, kind: :request},
      {name: :list_intents, input: ListIntentsRequest, output: ListIntentsResponse, kind: :request},
      {name: :list_intent_stage_metrics, input: ListIntentStageMetricsRequest, output: ListIntentStageMetricsResponse, kind: :request},
      {name: :list_recommended_intents, input: ListRecommendedIntentsRequest, output: ListRecommendedIntentsResponse, kind: :request},
      {name: :list_session_analytics_data, input: ListSessionAnalyticsDataRequest, output: ListSessionAnalyticsDataResponse, kind: :request},
      {name: :list_session_metrics, input: ListSessionMetricsRequest, output: ListSessionMetricsResponse, kind: :request},
      {name: :list_slots, input: ListSlotsRequest, output: ListSlotsResponse, kind: :request},
      {name: :list_slot_types, input: ListSlotTypesRequest, output: ListSlotTypesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_test_execution_result_items, input: ListTestExecutionResultItemsRequest, output: ListTestExecutionResultItemsResponse, kind: :request},
      {name: :list_test_executions, input: ListTestExecutionsRequest, output: ListTestExecutionsResponse, kind: :request},
      {name: :list_test_set_records, input: ListTestSetRecordsRequest, output: ListTestSetRecordsResponse, kind: :request},
      {name: :list_test_sets, input: ListTestSetsRequest, output: ListTestSetsResponse, kind: :request},
      {name: :list_utterance_analytics_data, input: ListUtteranceAnalyticsDataRequest, output: ListUtteranceAnalyticsDataResponse, kind: :request},
      {name: :list_utterance_metrics, input: ListUtteranceMetricsRequest, output: ListUtteranceMetricsResponse, kind: :request},
      {name: :search_associated_transcripts, input: SearchAssociatedTranscriptsRequest, output: SearchAssociatedTranscriptsResponse, kind: :request},
      {name: :start_bot_analyzer, input: StartBotAnalyzerRequest, output: StartBotAnalyzerResponse, kind: :request},
      {name: :start_bot_recommendation, input: StartBotRecommendationRequest, output: StartBotRecommendationResponse, kind: :request},
      {name: :start_bot_resource_generation, input: StartBotResourceGenerationRequest, output: StartBotResourceGenerationResponse, kind: :request},
      {name: :start_import, input: StartImportRequest, output: StartImportResponse, kind: :request},
      {name: :start_test_execution, input: StartTestExecutionRequest, output: StartTestExecutionResponse, kind: :request},
      {name: :start_test_set_generation, input: StartTestSetGenerationRequest, output: StartTestSetGenerationResponse, kind: :request},
      {name: :stop_bot_analyzer, input: StopBotAnalyzerRequest, output: StopBotAnalyzerResponse, kind: :request},
      {name: :stop_bot_recommendation, input: StopBotRecommendationRequest, output: StopBotRecommendationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_bot, input: UpdateBotRequest, output: UpdateBotResponse, kind: :request},
      {name: :update_bot_alias, input: UpdateBotAliasRequest, output: UpdateBotAliasResponse, kind: :request},
      {name: :update_bot_locale, input: UpdateBotLocaleRequest, output: UpdateBotLocaleResponse, kind: :request},
      {name: :update_bot_recommendation, input: UpdateBotRecommendationRequest, output: UpdateBotRecommendationResponse, kind: :request},
      {name: :update_export, input: UpdateExportRequest, output: UpdateExportResponse, kind: :request},
      {name: :update_intent, input: UpdateIntentRequest, output: UpdateIntentResponse, kind: :request},
      {name: :update_resource_policy, input: UpdateResourcePolicyRequest, output: UpdateResourcePolicyResponse, kind: :request},
      {name: :update_slot, input: UpdateSlotRequest, output: UpdateSlotResponse, kind: :request},
      {name: :update_slot_type, input: UpdateSlotTypeRequest, output: UpdateSlotTypeResponse, kind: :request},
      {name: :update_test_set, input: UpdateTestSetRequest, output: UpdateTestSetResponse, kind: :request},
    }
  end
end
