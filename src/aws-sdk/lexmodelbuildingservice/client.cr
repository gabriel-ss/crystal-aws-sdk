require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LexModelBuildingService
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("models.lex", config, signing_name: "lex", sdk_id: "Lex Model Building Service")
    end

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Creates a new version of the bot based on the `$LATEST` version. If
    # the `$LATEST` version of this resource hasn't changed since you
    # created the last version, Amazon Lex doesn't create a new version. It
    # returns the last created version.
    #
    # **Note:**
    #
    # You can update only the `$LATEST` version of the bot. You can't update
    # the numbered versions that you create with the `CreateBotVersion`
    # operation.
    #
    # When you create the first version of a bot, Amazon Lex sets the
    # version to 1. Subsequent versions increment by 1. For more
    # information, see versioning-intro.
    #
    # This operation requires permission for the `lex:CreateBotVersion`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation create_bot_version, "CreateBotVersion", ::AWS::LexModelBuildingService::CreateBotVersionRequest, ::AWS::LexModelBuildingService::CreateBotVersionResponse, "POST", "/bots/{name}/versions", path_shape: "CreateBotVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException, PreconditionFailedException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Creates a new version of an intent based on the `$LATEST` version of
    # the intent. If the `$LATEST` version of this intent hasn't changed
    # since you last updated it, Amazon Lex doesn't create a new version. It
    # returns the last version you created.
    #
    # **Note:**
    #
    # You can update only the `$LATEST` version of the intent. You can't
    # update the numbered versions that you create with the
    # `CreateIntentVersion` operation.
    #
    # When you create a version of an intent, Amazon Lex sets the version to
    # 1. Subsequent versions increment by 1. For more information, see
    # versioning-intro.
    #
    # This operation requires permissions to perform the
    # `lex:CreateIntentVersion` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation create_intent_version, "CreateIntentVersion", ::AWS::LexModelBuildingService::CreateIntentVersionRequest, ::AWS::LexModelBuildingService::CreateIntentVersionResponse, "POST", "/intents/{name}/versions", path_shape: "CreateIntentVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException, PreconditionFailedException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Creates a new version of a slot type based on the `$LATEST` version of
    # the specified slot type. If the `$LATEST` version of this resource has
    # not changed since the last version that you created, Amazon Lex
    # doesn't create a new version. It returns the last version that you
    # created.
    #
    # **Note:**
    #
    # You can update only the `$LATEST` version of a slot type. You can't
    # update the numbered versions that you create with the
    # `CreateSlotTypeVersion` operation.
    #
    # When you create a version of a slot type, Amazon Lex sets the version
    # to 1. Subsequent versions increment by 1. For more information, see
    # versioning-intro.
    #
    # This operation requires permissions for the
    # `lex:CreateSlotTypeVersion` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation create_slot_type_version, "CreateSlotTypeVersion", ::AWS::LexModelBuildingService::CreateSlotTypeVersionRequest, ::AWS::LexModelBuildingService::CreateSlotTypeVersionResponse, "POST", "/slottypes/{name}/versions", path_shape: "CreateSlotTypeVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException, PreconditionFailedException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Deletes all versions of the bot, including the `$LATEST` version. To
    # delete a specific version of the bot, use the DeleteBotVersion
    # operation. The `DeleteBot` operation doesn't immediately remove the
    # bot schema. Instead, it is marked for deletion and removed later.
    #
    # Amazon Lex stores utterances indefinitely for improving the ability of
    # your bot to respond to user inputs. These utterances are not removed
    # when the bot is deleted. To remove the utterances, use the
    # DeleteUtterances operation.
    #
    # If a bot has an alias, you can't delete it. Instead, the `DeleteBot`
    # operation returns a `ResourceInUseException` exception that includes a
    # reference to the alias that refers to the bot. To remove the reference
    # to the bot, delete the alias. If you get the same exception again,
    # delete the referring alias until the `DeleteBot` operation is
    # successful.
    #
    # This operation requires permissions for the `lex:DeleteBot` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation delete_bot, "DeleteBot", ::AWS::LexModelBuildingService::DeleteBotRequest, nil, "DELETE", "/bots/{name}", return_type: Nil, path_shape: "DeleteBotRequest",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException, ResourceInUseException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Deletes an alias for the specified bot.
    #
    # You can't delete an alias that is used in the association between a
    # bot and a messaging channel. If an alias is used in a channel
    # association, the `DeleteBot` operation returns a
    # `ResourceInUseException` exception that includes a reference to the
    # channel association that refers to the bot. You can remove the
    # reference to the alias by deleting the channel association. If you get
    # the same exception again, delete the referring association until the
    # `DeleteBotAlias` operation is successful.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation delete_bot_alias, "DeleteBotAlias", ::AWS::LexModelBuildingService::DeleteBotAliasRequest, nil, "DELETE", "/bots/{botName}/aliases/{name}", return_type: Nil, path_shape: "DeleteBotAliasRequest",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException, ResourceInUseException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Deletes the association between an Amazon Lex bot and a messaging
    # platform.
    #
    # This operation requires permission for the
    # `lex:DeleteBotChannelAssociation` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation delete_bot_channel_association, "DeleteBotChannelAssociation", ::AWS::LexModelBuildingService::DeleteBotChannelAssociationRequest, nil, "DELETE", "/bots/{botName}/aliases/{botAlias}/channels/{name}", return_type: Nil, path_shape: "DeleteBotChannelAssociationRequest",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Deletes a specific version of a bot. To delete all versions of a bot,
    # use the DeleteBot operation.
    #
    # This operation requires permissions for the `lex:DeleteBotVersion`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation delete_bot_version, "DeleteBotVersion", ::AWS::LexModelBuildingService::DeleteBotVersionRequest, nil, "DELETE", "/bots/{name}/versions/{version}", return_type: Nil, path_shape: "DeleteBotVersionRequest",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException, ResourceInUseException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Deletes all versions of the intent, including the `$LATEST` version.
    # To delete a specific version of the intent, use the
    # DeleteIntentVersion operation.
    #
    # You can delete a version of an intent only if it is not referenced. To
    # delete an intent that is referred to in one or more bots (see
    # how-it-works), you must remove those references first.
    #
    # **Note:**
    #
    # If you get the `ResourceInUseException` exception, it provides an
    # example reference that shows where the intent is referenced. To remove
    # the reference to the intent, either update the bot or delete it. If
    # you get the same exception when you attempt to delete the intent
    # again, repeat until the intent has no references and the call to
    # `DeleteIntent` is successful.
    #
    # This operation requires permission for the `lex:DeleteIntent` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation delete_intent, "DeleteIntent", ::AWS::LexModelBuildingService::DeleteIntentRequest, nil, "DELETE", "/intents/{name}", return_type: Nil, path_shape: "DeleteIntentRequest",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException, ResourceInUseException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Deletes a specific version of an intent. To delete all versions of a
    # intent, use the DeleteIntent operation.
    #
    # This operation requires permissions for the `lex:DeleteIntentVersion`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation delete_intent_version, "DeleteIntentVersion", ::AWS::LexModelBuildingService::DeleteIntentVersionRequest, nil, "DELETE", "/intents/{name}/versions/{version}", return_type: Nil, path_shape: "DeleteIntentVersionRequest",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException, ResourceInUseException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Deletes all versions of the slot type, including the `$LATEST`
    # version. To delete a specific version of the slot type, use the
    # DeleteSlotTypeVersion operation.
    #
    # You can delete a version of a slot type only if it is not referenced.
    # To delete a slot type that is referred to in one or more intents, you
    # must remove those references first.
    #
    # **Note:**
    #
    # If you get the `ResourceInUseException` exception, the exception
    # provides an example reference that shows the intent where the slot
    # type is referenced. To remove the reference to the slot type, either
    # update the intent or delete it. If you get the same exception when you
    # attempt to delete the slot type again, repeat until the slot type has
    # no references and the `DeleteSlotType` call is successful.
    #
    # This operation requires permission for the `lex:DeleteSlotType`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation delete_slot_type, "DeleteSlotType", ::AWS::LexModelBuildingService::DeleteSlotTypeRequest, nil, "DELETE", "/slottypes/{name}", return_type: Nil, path_shape: "DeleteSlotTypeRequest",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException, ResourceInUseException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Deletes a specific version of a slot type. To delete all versions of a
    # slot type, use the DeleteSlotType operation.
    #
    # This operation requires permissions for the
    # `lex:DeleteSlotTypeVersion` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation delete_slot_type_version, "DeleteSlotTypeVersion", ::AWS::LexModelBuildingService::DeleteSlotTypeVersionRequest, nil, "DELETE", "/slottypes/{name}/version/{version}", return_type: Nil, path_shape: "DeleteSlotTypeVersionRequest",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException, ResourceInUseException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Deletes stored utterances.
    #
    # Amazon Lex stores the utterances that users send to your bot.
    # Utterances are stored for 15 days for use with the GetUtterancesView
    # operation, and then stored indefinitely for use in improving the
    # ability of your bot to respond to user input.
    #
    # Use the `DeleteUtterances` operation to manually delete stored
    # utterances for a specific user. When you use the `DeleteUtterances`
    # operation, utterances stored for improving your bot's ability to
    # respond to user input are deleted immediately. Utterances stored for
    # use with the `GetUtterancesView` operation are deleted after 15 days.
    #
    # This operation requires permissions for the `lex:DeleteUtterances`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation delete_utterances, "DeleteUtterances", ::AWS::LexModelBuildingService::DeleteUtterancesRequest, nil, "DELETE", "/bots/{botName}/utterances/{userId}", return_type: Nil, path_shape: "DeleteUtterancesRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Returns metadata information for a specific bot. You must provide the
    # bot name and the bot version or alias.
    #
    # This operation requires permissions for the `lex:GetBot` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_bot, "GetBot", ::AWS::LexModelBuildingService::GetBotRequest, ::AWS::LexModelBuildingService::GetBotResponse, "GET", "/bots/{name}/versions/{versionOrAlias}", path_shape: "GetBotRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Returns information about an Amazon Lex bot alias. For more
    # information about aliases, see versioning-aliases.
    #
    # This operation requires permissions for the `lex:GetBotAlias` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_bot_alias, "GetBotAlias", ::AWS::LexModelBuildingService::GetBotAliasRequest, ::AWS::LexModelBuildingService::GetBotAliasResponse, "GET", "/bots/{botName}/aliases/{name}", path_shape: "GetBotAliasRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Returns a list of aliases for a specified Amazon Lex bot.
    #
    # This operation requires permissions for the `lex:GetBotAliases`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_bot_aliases, "GetBotAliases", ::AWS::LexModelBuildingService::GetBotAliasesRequest, ::AWS::LexModelBuildingService::GetBotAliasesResponse, "GET", "/bots/{botName}/aliases", path_shape: "GetBotAliasesRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Returns information about the association between an Amazon Lex bot
    # and a messaging platform.
    #
    # This operation requires permissions for the
    # `lex:GetBotChannelAssociation` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_bot_channel_association, "GetBotChannelAssociation", ::AWS::LexModelBuildingService::GetBotChannelAssociationRequest, ::AWS::LexModelBuildingService::GetBotChannelAssociationResponse, "GET", "/bots/{botName}/aliases/{botAlias}/channels/{name}", path_shape: "GetBotChannelAssociationRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException],
      traits: {response_contains_sensitive: true}

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Returns a list of all of the channels associated with the specified
    # bot.
    #
    # The `GetBotChannelAssociations` operation requires permissions for the
    # `lex:GetBotChannelAssociations` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_bot_channel_associations, "GetBotChannelAssociations", ::AWS::LexModelBuildingService::GetBotChannelAssociationsRequest, ::AWS::LexModelBuildingService::GetBotChannelAssociationsResponse, "GET", "/bots/{botName}/aliases/{botAlias}/channels", path_shape: "GetBotChannelAssociationsRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException],
      traits: {response_contains_sensitive: true}

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Returns bot information as follows:
    #
    # - If you provide the `nameContains` field, the response includes
    #   information for the `$LATEST` version of all bots whose name
    #   contains the specified string.
    # - If you don't specify the `nameContains` field, the operation returns
    #   information about the `$LATEST` version of all of your bots.
    #
    # This operation requires permission for the `lex:GetBots` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_bots, "GetBots", ::AWS::LexModelBuildingService::GetBotsRequest, ::AWS::LexModelBuildingService::GetBotsResponse, "GET", "/bots",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Gets information about all of the versions of a bot.
    #
    # The `GetBotVersions` operation returns a `BotMetadata` object for each
    # version of a bot. For example, if a bot has three numbered versions,
    # the `GetBotVersions` operation returns four `BotMetadata` objects in
    # the response, one for each numbered version and one for the `$LATEST`
    # version.
    #
    # The `GetBotVersions` operation always returns at least one version,
    # the `$LATEST` version.
    #
    # This operation requires permissions for the `lex:GetBotVersions`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_bot_versions, "GetBotVersions", ::AWS::LexModelBuildingService::GetBotVersionsRequest, ::AWS::LexModelBuildingService::GetBotVersionsResponse, "GET", "/bots/{name}/versions", path_shape: "GetBotVersionsRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Returns information about a built-in intent.
    #
    # This operation requires permission for the `lex:GetBuiltinIntent`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_builtin_intent, "GetBuiltinIntent", ::AWS::LexModelBuildingService::GetBuiltinIntentRequest, ::AWS::LexModelBuildingService::GetBuiltinIntentResponse, "GET", "/builtins/intents/{signature}", path_shape: "GetBuiltinIntentRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Gets a list of built-in intents that meet the specified criteria.
    #
    # This operation requires permission for the `lex:GetBuiltinIntents`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_builtin_intents, "GetBuiltinIntents", ::AWS::LexModelBuildingService::GetBuiltinIntentsRequest, ::AWS::LexModelBuildingService::GetBuiltinIntentsResponse, "GET", "/builtins/intents",
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Gets a list of built-in slot types that meet the specified criteria.
    #
    # For a list of built-in slot types, see [Slot Type
    # Reference](https://developer.amazon.com/public/solutions/alexa/alexa-skills-kit/docs/built-in-intent-ref/slot-type-reference)
    # in the *Alexa Skills Kit*.
    #
    # This operation requires permission for the `lex:GetBuiltInSlotTypes`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_builtin_slot_types, "GetBuiltinSlotTypes", ::AWS::LexModelBuildingService::GetBuiltinSlotTypesRequest, ::AWS::LexModelBuildingService::GetBuiltinSlotTypesResponse, "GET", "/builtins/slottypes",
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Exports the contents of a Amazon Lex resource in a specified format.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_export, "GetExport", ::AWS::LexModelBuildingService::GetExportRequest, ::AWS::LexModelBuildingService::GetExportResponse, "GET", "/exports",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Gets information about an import job started with the `StartImport`
    # operation.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_import, "GetImport", ::AWS::LexModelBuildingService::GetImportRequest, ::AWS::LexModelBuildingService::GetImportResponse, "GET", "/imports/{importId}", path_shape: "GetImportRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Returns information about an intent. In addition to the intent name,
    # you must specify the intent version.
    #
    # This operation requires permissions to perform the `lex:GetIntent`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_intent, "GetIntent", ::AWS::LexModelBuildingService::GetIntentRequest, ::AWS::LexModelBuildingService::GetIntentResponse, "GET", "/intents/{name}/versions/{version}", path_shape: "GetIntentRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Returns intent information as follows:
    #
    # - If you specify the `nameContains` field, returns the `$LATEST`
    #   version of all intents that contain the specified string.
    # - If you don't specify the `nameContains` field, returns information
    #   about the `$LATEST` version of all intents.
    #
    # The operation requires permission for the `lex:GetIntents` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_intents, "GetIntents", ::AWS::LexModelBuildingService::GetIntentsRequest, ::AWS::LexModelBuildingService::GetIntentsResponse, "GET", "/intents",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Gets information about all of the versions of an intent.
    #
    # The `GetIntentVersions` operation returns an `IntentMetadata` object
    # for each version of an intent. For example, if an intent has three
    # numbered versions, the `GetIntentVersions` operation returns four
    # `IntentMetadata` objects in the response, one for each numbered
    # version and one for the `$LATEST` version.
    #
    # The `GetIntentVersions` operation always returns at least one version,
    # the `$LATEST` version.
    #
    # This operation requires permissions for the `lex:GetIntentVersions`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_intent_versions, "GetIntentVersions", ::AWS::LexModelBuildingService::GetIntentVersionsRequest, ::AWS::LexModelBuildingService::GetIntentVersionsResponse, "GET", "/intents/{name}/versions", path_shape: "GetIntentVersionsRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Provides details about an ongoing or complete migration from an Amazon
    # Lex V1 bot to an Amazon Lex V2 bot. Use this operation to view the
    # migration alerts and warnings related to the migration.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_migration, "GetMigration", ::AWS::LexModelBuildingService::GetMigrationRequest, ::AWS::LexModelBuildingService::GetMigrationResponse, "GET", "/migrations/{migrationId}", path_shape: "GetMigrationRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Gets a list of migrations between Amazon Lex V1 and Amazon Lex V2.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_migrations, "GetMigrations", ::AWS::LexModelBuildingService::GetMigrationsRequest, ::AWS::LexModelBuildingService::GetMigrationsResponse, "GET", "/migrations",
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Returns information about a specific version of a slot type. In
    # addition to specifying the slot type name, you must specify the slot
    # type version.
    #
    # This operation requires permissions for the `lex:GetSlotType` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_slot_type, "GetSlotType", ::AWS::LexModelBuildingService::GetSlotTypeRequest, ::AWS::LexModelBuildingService::GetSlotTypeResponse, "GET", "/slottypes/{name}/versions/{version}", path_shape: "GetSlotTypeRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Returns slot type information as follows:
    #
    # - If you specify the `nameContains` field, returns the `$LATEST`
    #   version of all slot types that contain the specified string.
    # - If you don't specify the `nameContains` field, returns information
    #   about the `$LATEST` version of all slot types.
    #
    # The operation requires permission for the `lex:GetSlotTypes` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_slot_types, "GetSlotTypes", ::AWS::LexModelBuildingService::GetSlotTypesRequest, ::AWS::LexModelBuildingService::GetSlotTypesResponse, "GET", "/slottypes",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Gets information about all versions of a slot type.
    #
    # The `GetSlotTypeVersions` operation returns a `SlotTypeMetadata`
    # object for each version of a slot type. For example, if a slot type
    # has three numbered versions, the `GetSlotTypeVersions` operation
    # returns four `SlotTypeMetadata` objects in the response, one for each
    # numbered version and one for the `$LATEST` version.
    #
    # The `GetSlotTypeVersions` operation always returns at least one
    # version, the `$LATEST` version.
    #
    # This operation requires permissions for the `lex:GetSlotTypeVersions`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_slot_type_versions, "GetSlotTypeVersions", ::AWS::LexModelBuildingService::GetSlotTypeVersionsRequest, ::AWS::LexModelBuildingService::GetSlotTypeVersionsResponse, "GET", "/slottypes/{name}/versions", path_shape: "GetSlotTypeVersionsRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Use the `GetUtterancesView` operation to get information about the
    # utterances that your users have made to your bot. You can use this
    # list to tune the utterances that your bot responds to.
    #
    # For example, say that you have created a bot to order flowers. After
    # your users have used your bot for a while, use the `GetUtterancesView`
    # operation to see the requests that they have made and whether they
    # have been successful. You might find that the utterance "I want
    # flowers" is not being recognized. You could add this utterance to the
    # `OrderFlowers` intent so that your bot recognizes that utterance.
    #
    # After you publish a new version of a bot, you can get information
    # about the old version and the new so that you can compare the
    # performance across the two versions.
    #
    # Utterance statistics are generated once a day. Data is available for
    # the last 15 days. You can request information for up to 5 versions of
    # your bot in each request. Amazon Lex returns the most frequent
    # utterances received by the bot in the last 15 days. The response
    # contains information about a maximum of 100 utterances for each
    # version.
    #
    # If you set `childDirected` field to true when you created your bot, if
    # you are using slot obfuscation with one or more slots, or if you opted
    # out of participating in improving Amazon Lex, utterances are not
    # available.
    #
    # This operation requires permissions for the `lex:GetUtterancesView`
    # action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation get_utterances_view, "GetUtterancesView", ::AWS::LexModelBuildingService::GetUtterancesViewRequest, ::AWS::LexModelBuildingService::GetUtterancesViewResponse, "GET", "/bots/{botName}/utterances?view=aggregation", path_shape: "GetUtterancesViewRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Gets a list of tags associated with the specified resource. Only bots,
    # bot aliases, and bot channels can have tags associated with them.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::LexModelBuildingService::ListTagsForResourceRequest, ::AWS::LexModelBuildingService::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Creates an Amazon Lex conversational bot or replaces an existing bot.
    # When you create or update a bot you are only required to specify a
    # name, a locale, and whether the bot is directed toward children under
    # age 13. You can use this to add intents later, or to remove intents
    # from an existing bot. When you create a bot with the minimum
    # information, the bot is created or updated but Amazon Lex returns the
    # response `FAILED`. You can build the bot after you add one or more
    # intents. For more information about Amazon Lex bots, see how-it-works.
    #
    # If you specify the name of an existing bot, the fields in the request
    # replace the existing values in the `$LATEST` version of the bot.
    # Amazon Lex removes any fields that you don't provide values for in the
    # request, except for the `idleTTLInSeconds` and `privacySettings`
    # fields, which are set to their default values. If you don't specify
    # values for required fields, Amazon Lex throws an exception.
    #
    # This operation requires permissions for the `lex:PutBot` action. For
    # more information, see security-iam.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation put_bot, "PutBot", ::AWS::LexModelBuildingService::PutBotRequest, ::AWS::LexModelBuildingService::PutBotResponse, "PUT", "/bots/{name}/versions/$LATEST", path_shape: "PutBotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, PreconditionFailedException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Creates an alias for the specified version of the bot or replaces an
    # alias for the specified bot. To change the version of the bot that the
    # alias points to, replace the alias. For more information about
    # aliases, see versioning-aliases.
    #
    # This operation requires permissions for the `lex:PutBotAlias` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation put_bot_alias, "PutBotAlias", ::AWS::LexModelBuildingService::PutBotAliasRequest, ::AWS::LexModelBuildingService::PutBotAliasResponse, "PUT", "/bots/{botName}/aliases/{name}", path_shape: "PutBotAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, PreconditionFailedException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Creates an intent or replaces an existing intent.
    #
    # To define the interaction between the user and your bot, you use one
    # or more intents. For a pizza ordering bot, for example, you would
    # create an `OrderPizza` intent.
    #
    # To create an intent or replace an existing intent, you must provide
    # the following:
    #
    # - Intent name. For example, `OrderPizza`.
    # - Sample utterances. For example, "Can I order a pizza, please." and
    #   "I want to order a pizza."
    # - Information to be gathered. You specify slot types for the
    #   information that your bot will request from the user. You can
    #   specify standard slot types, such as a date or a time, or custom
    #   slot types such as the size and crust of a pizza.
    # - How the intent will be fulfilled. You can provide a Lambda function
    #   or configure the intent to return the intent information to the
    #   client application. If you use a Lambda function, when all of the
    #   intent information is available, Amazon Lex invokes your Lambda
    #   function. If you configure your intent to return the intent
    #   information to the client application.
    #
    # You can specify other optional information in the request, such as:
    #
    # - A confirmation prompt to ask the user to confirm an intent. For
    #   example, "Shall I order your pizza?"
    # - A conclusion statement to send to the user after the intent has been
    #   fulfilled. For example, "I placed your pizza order."
    # - A follow-up prompt that asks the user for additional activity. For
    #   example, asking "Do you want to order a drink with your pizza?"
    #
    # If you specify an existing intent name to update the intent, Amazon
    # Lex replaces the values in the `$LATEST` version of the intent with
    # the values in the request. Amazon Lex removes fields that you don't
    # provide in the request. If you don't specify the required fields,
    # Amazon Lex throws an exception. When you update the `$LATEST` version
    # of an intent, the `status` field of any bot that uses the `$LATEST`
    # version of the intent is set to `NOT_BUILT`.
    #
    # For more information, see how-it-works.
    #
    # This operation requires permissions for the `lex:PutIntent` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation put_intent, "PutIntent", ::AWS::LexModelBuildingService::PutIntentRequest, ::AWS::LexModelBuildingService::PutIntentResponse, "PUT", "/intents/{name}/versions/$LATEST", path_shape: "PutIntentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, PreconditionFailedException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Creates a custom slot type or replaces an existing custom slot type.
    #
    # To create a custom slot type, specify a name for the slot type and a
    # set of enumeration values, which are the values that a slot of this
    # type can assume. For more information, see how-it-works.
    #
    # If you specify the name of an existing slot type, the fields in the
    # request replace the existing values in the `$LATEST` version of the
    # slot type. Amazon Lex removes the fields that you don't provide in the
    # request. If you don't specify required fields, Amazon Lex throws an
    # exception. When you update the `$LATEST` version of a slot type, if a
    # bot uses the `$LATEST` version of an intent that contains the slot
    # type, the bot's `status` field is set to `NOT_BUILT`.
    #
    # This operation requires permissions for the `lex:PutSlotType` action.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation put_slot_type, "PutSlotType", ::AWS::LexModelBuildingService::PutSlotTypeRequest, ::AWS::LexModelBuildingService::PutSlotTypeResponse, "PUT", "/slottypes/{name}/versions/$LATEST", path_shape: "PutSlotTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, PreconditionFailedException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Starts a job to import a resource to Amazon Lex.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation start_import, "StartImport", ::AWS::LexModelBuildingService::StartImportRequest, ::AWS::LexModelBuildingService::StartImportResponse, "POST", "/imports",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Starts migrating a bot from Amazon Lex V1 to Amazon Lex V2. Migrate
    # your bot when you want to take advantage of the new features of Amazon
    # Lex V2.
    #
    # For more information, see [Migrating a
    # bot](https://docs.aws.amazon.com/lex/latest/dg/migrate.html) in the
    # *Amazon Lex developer guide*.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation start_migration, "StartMigration", ::AWS::LexModelBuildingService::StartMigrationRequest, ::AWS::LexModelBuildingService::StartMigrationResponse, "POST", "/migrations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Adds the specified tags to the specified resource. If a tag key
    # already exists, the existing value is replaced with the new value.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation tag_resource, "TagResource", ::AWS::LexModelBuildingService::TagResourceRequest, ::AWS::LexModelBuildingService::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException]

    # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use
    # Amazon Lex V2 instead.
    #
    # Removes tags from a bot, bot alias or bot channel.
    @[Deprecated("Amazon Lex V1 is deprecated. Use Amazon Lex V2 instead. (since 2025-09-08)")]
    rest_operation untag_resource, "UntagResource", ::AWS::LexModelBuildingService::UntagResourceRequest, ::AWS::LexModelBuildingService::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException]

    def get_bot_aliases_pages(input : GetBotAliasesRequest) : ::Iterator(GetBotAliasesResponse)
      Paginators::GetBotAliases.new(self, input)
    end

    define_kwargs_overload(:get_bot_aliases_pages, GetBotAliasesRequest, ::Iterator(GetBotAliasesResponse))

    def get_bot_aliases_each_item(input : GetBotAliasesRequest) : ::Iterator(BotAliasMetadata)
      get_bot_aliases_pages(input).flat_map do |page|
        page.bot_aliases || ::Array(BotAliasMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_bot_aliases_each_item, GetBotAliasesRequest, ::Iterator(BotAliasMetadata))

    def get_bot_channel_associations_pages(input : GetBotChannelAssociationsRequest) : ::Iterator(GetBotChannelAssociationsResponse)
      Paginators::GetBotChannelAssociations.new(self, input)
    end

    define_kwargs_overload(:get_bot_channel_associations_pages, GetBotChannelAssociationsRequest, ::Iterator(GetBotChannelAssociationsResponse))

    def get_bot_channel_associations_each_item(input : GetBotChannelAssociationsRequest) : ::Iterator(BotChannelAssociation)
      get_bot_channel_associations_pages(input).flat_map do |page|
        page.bot_channel_associations || ::Array(BotChannelAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_bot_channel_associations_each_item, GetBotChannelAssociationsRequest, ::Iterator(BotChannelAssociation))

    def get_bots_pages(input : GetBotsRequest) : ::Iterator(GetBotsResponse)
      Paginators::GetBots.new(self, input)
    end

    define_kwargs_overload(:get_bots_pages, GetBotsRequest, ::Iterator(GetBotsResponse))

    def get_bots_each_item(input : GetBotsRequest) : ::Iterator(BotMetadata)
      get_bots_pages(input).flat_map do |page|
        page.bots || ::Array(BotMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_bots_each_item, GetBotsRequest, ::Iterator(BotMetadata))

    def get_bot_versions_pages(input : GetBotVersionsRequest) : ::Iterator(GetBotVersionsResponse)
      Paginators::GetBotVersions.new(self, input)
    end

    define_kwargs_overload(:get_bot_versions_pages, GetBotVersionsRequest, ::Iterator(GetBotVersionsResponse))

    def get_bot_versions_each_item(input : GetBotVersionsRequest) : ::Iterator(BotMetadata)
      get_bot_versions_pages(input).flat_map do |page|
        page.bots || ::Array(BotMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_bot_versions_each_item, GetBotVersionsRequest, ::Iterator(BotMetadata))

    def get_builtin_intents_pages(input : GetBuiltinIntentsRequest) : ::Iterator(GetBuiltinIntentsResponse)
      Paginators::GetBuiltinIntents.new(self, input)
    end

    define_kwargs_overload(:get_builtin_intents_pages, GetBuiltinIntentsRequest, ::Iterator(GetBuiltinIntentsResponse))

    def get_builtin_intents_each_item(input : GetBuiltinIntentsRequest) : ::Iterator(BuiltinIntentMetadata)
      get_builtin_intents_pages(input).flat_map do |page|
        page.intents || ::Array(BuiltinIntentMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_builtin_intents_each_item, GetBuiltinIntentsRequest, ::Iterator(BuiltinIntentMetadata))

    def get_builtin_slot_types_pages(input : GetBuiltinSlotTypesRequest) : ::Iterator(GetBuiltinSlotTypesResponse)
      Paginators::GetBuiltinSlotTypes.new(self, input)
    end

    define_kwargs_overload(:get_builtin_slot_types_pages, GetBuiltinSlotTypesRequest, ::Iterator(GetBuiltinSlotTypesResponse))

    def get_builtin_slot_types_each_item(input : GetBuiltinSlotTypesRequest) : ::Iterator(BuiltinSlotTypeMetadata)
      get_builtin_slot_types_pages(input).flat_map do |page|
        page.slot_types || ::Array(BuiltinSlotTypeMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_builtin_slot_types_each_item, GetBuiltinSlotTypesRequest, ::Iterator(BuiltinSlotTypeMetadata))

    def get_intents_pages(input : GetIntentsRequest) : ::Iterator(GetIntentsResponse)
      Paginators::GetIntents.new(self, input)
    end

    define_kwargs_overload(:get_intents_pages, GetIntentsRequest, ::Iterator(GetIntentsResponse))

    def get_intents_each_item(input : GetIntentsRequest) : ::Iterator(IntentMetadata)
      get_intents_pages(input).flat_map do |page|
        page.intents || ::Array(IntentMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_intents_each_item, GetIntentsRequest, ::Iterator(IntentMetadata))

    def get_intent_versions_pages(input : GetIntentVersionsRequest) : ::Iterator(GetIntentVersionsResponse)
      Paginators::GetIntentVersions.new(self, input)
    end

    define_kwargs_overload(:get_intent_versions_pages, GetIntentVersionsRequest, ::Iterator(GetIntentVersionsResponse))

    def get_intent_versions_each_item(input : GetIntentVersionsRequest) : ::Iterator(IntentMetadata)
      get_intent_versions_pages(input).flat_map do |page|
        page.intents || ::Array(IntentMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_intent_versions_each_item, GetIntentVersionsRequest, ::Iterator(IntentMetadata))

    def get_migrations_pages(input : GetMigrationsRequest) : ::Iterator(GetMigrationsResponse)
      Paginators::GetMigrations.new(self, input)
    end

    define_kwargs_overload(:get_migrations_pages, GetMigrationsRequest, ::Iterator(GetMigrationsResponse))

    def get_migrations_each_item(input : GetMigrationsRequest) : ::Iterator(MigrationSummary)
      get_migrations_pages(input).flat_map do |page|
        page.migration_summaries || ::Array(MigrationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_migrations_each_item, GetMigrationsRequest, ::Iterator(MigrationSummary))

    def get_slot_types_pages(input : GetSlotTypesRequest) : ::Iterator(GetSlotTypesResponse)
      Paginators::GetSlotTypes.new(self, input)
    end

    define_kwargs_overload(:get_slot_types_pages, GetSlotTypesRequest, ::Iterator(GetSlotTypesResponse))

    def get_slot_types_each_item(input : GetSlotTypesRequest) : ::Iterator(SlotTypeMetadata)
      get_slot_types_pages(input).flat_map do |page|
        page.slot_types || ::Array(SlotTypeMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_slot_types_each_item, GetSlotTypesRequest, ::Iterator(SlotTypeMetadata))

    def get_slot_type_versions_pages(input : GetSlotTypeVersionsRequest) : ::Iterator(GetSlotTypeVersionsResponse)
      Paginators::GetSlotTypeVersions.new(self, input)
    end

    define_kwargs_overload(:get_slot_type_versions_pages, GetSlotTypeVersionsRequest, ::Iterator(GetSlotTypeVersionsResponse))

    def get_slot_type_versions_each_item(input : GetSlotTypeVersionsRequest) : ::Iterator(SlotTypeMetadata)
      get_slot_type_versions_pages(input).flat_map do |page|
        page.slot_types || ::Array(SlotTypeMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_slot_type_versions_each_item, GetSlotTypeVersionsRequest, ::Iterator(SlotTypeMetadata))
    OPERATIONS = {
      {name: :create_bot_version, input: CreateBotVersionRequest, output: CreateBotVersionResponse, kind: :request},
      {name: :create_intent_version, input: CreateIntentVersionRequest, output: CreateIntentVersionResponse, kind: :request},
      {name: :create_slot_type_version, input: CreateSlotTypeVersionRequest, output: CreateSlotTypeVersionResponse, kind: :request},
      {name: :delete_bot, input: DeleteBotRequest, output: Nil, kind: :request},
      {name: :delete_bot_alias, input: DeleteBotAliasRequest, output: Nil, kind: :request},
      {name: :delete_bot_channel_association, input: DeleteBotChannelAssociationRequest, output: Nil, kind: :request},
      {name: :delete_bot_version, input: DeleteBotVersionRequest, output: Nil, kind: :request},
      {name: :delete_intent, input: DeleteIntentRequest, output: Nil, kind: :request},
      {name: :delete_intent_version, input: DeleteIntentVersionRequest, output: Nil, kind: :request},
      {name: :delete_slot_type, input: DeleteSlotTypeRequest, output: Nil, kind: :request},
      {name: :delete_slot_type_version, input: DeleteSlotTypeVersionRequest, output: Nil, kind: :request},
      {name: :delete_utterances, input: DeleteUtterancesRequest, output: Nil, kind: :request},
      {name: :get_bot, input: GetBotRequest, output: GetBotResponse, kind: :request},
      {name: :get_bot_alias, input: GetBotAliasRequest, output: GetBotAliasResponse, kind: :request},
      {name: :get_bot_aliases, input: GetBotAliasesRequest, output: GetBotAliasesResponse, kind: :request},
      {name: :get_bot_channel_association, input: GetBotChannelAssociationRequest, output: GetBotChannelAssociationResponse, kind: :request},
      {name: :get_bot_channel_associations, input: GetBotChannelAssociationsRequest, output: GetBotChannelAssociationsResponse, kind: :request},
      {name: :get_bots, input: GetBotsRequest, output: GetBotsResponse, kind: :request},
      {name: :get_bot_versions, input: GetBotVersionsRequest, output: GetBotVersionsResponse, kind: :request},
      {name: :get_builtin_intent, input: GetBuiltinIntentRequest, output: GetBuiltinIntentResponse, kind: :request},
      {name: :get_builtin_intents, input: GetBuiltinIntentsRequest, output: GetBuiltinIntentsResponse, kind: :request},
      {name: :get_builtin_slot_types, input: GetBuiltinSlotTypesRequest, output: GetBuiltinSlotTypesResponse, kind: :request},
      {name: :get_export, input: GetExportRequest, output: GetExportResponse, kind: :request},
      {name: :get_import, input: GetImportRequest, output: GetImportResponse, kind: :request},
      {name: :get_intent, input: GetIntentRequest, output: GetIntentResponse, kind: :request},
      {name: :get_intents, input: GetIntentsRequest, output: GetIntentsResponse, kind: :request},
      {name: :get_intent_versions, input: GetIntentVersionsRequest, output: GetIntentVersionsResponse, kind: :request},
      {name: :get_migration, input: GetMigrationRequest, output: GetMigrationResponse, kind: :request},
      {name: :get_migrations, input: GetMigrationsRequest, output: GetMigrationsResponse, kind: :request},
      {name: :get_slot_type, input: GetSlotTypeRequest, output: GetSlotTypeResponse, kind: :request},
      {name: :get_slot_types, input: GetSlotTypesRequest, output: GetSlotTypesResponse, kind: :request},
      {name: :get_slot_type_versions, input: GetSlotTypeVersionsRequest, output: GetSlotTypeVersionsResponse, kind: :request},
      {name: :get_utterances_view, input: GetUtterancesViewRequest, output: GetUtterancesViewResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_bot, input: PutBotRequest, output: PutBotResponse, kind: :request},
      {name: :put_bot_alias, input: PutBotAliasRequest, output: PutBotAliasResponse, kind: :request},
      {name: :put_intent, input: PutIntentRequest, output: PutIntentResponse, kind: :request},
      {name: :put_slot_type, input: PutSlotTypeRequest, output: PutSlotTypeResponse, kind: :request},
      {name: :start_import, input: StartImportRequest, output: StartImportResponse, kind: :request},
      {name: :start_migration, input: StartMigrationRequest, output: StartMigrationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
