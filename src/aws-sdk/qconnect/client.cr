require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::QConnect
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "wisdom", sdk_id: "QConnect")
    end

    private RETRYABLE_ERRORS_LISTMODELS                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_QUERYASSISTANT                  = ::Set(::String){"RequestTimeoutException"}
    private RETRYABLE_ERRORS_REGISTERASSISTANTREPLICAKEY     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REMOVEASSISTANTAIAGENT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RETRIEVE                        = ::Set(::String){"RequestTimeoutException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEASSISTANTAIAGENT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAIAGENT                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAIAGENT                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAIAGENT                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAIAGENT                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAIAGENTS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAIAGENTVERSION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAIAGENTVERSION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAIAGENTVERSIONS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAIGUARDRAIL               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAIGUARDRAIL                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAIGUARDRAIL               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAIGUARDRAIL               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAIGUARDRAILS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAIGUARDRAILVERSION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAIGUARDRAILVERSION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAIGUARDRAILVERSIONS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAIPROMPT                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAIPROMPT                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAIPROMPT                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAIPROMPT                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAIPROMPTS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAIPROMPTVERSION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAIPROMPTVERSION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAIPROMPTVERSIONS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDMESSAGE                     = ::Set(::String){"RequestTimeoutException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REGISTERKNOWLEDGEBASEREPLICAKEY = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHMESSAGETEMPLATES          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHQUICKRESPONSES            = ::Set(::String){"RequestTimeoutException"}
    private RETRYABLE_ERRORS_CREATECONTENTASSOCIATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMESSAGETEMPLATE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMESSAGETEMPLATE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMESSAGETEMPLATE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEMESSAGETEMPLATE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMESSAGETEMPLATES            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ACTIVATEMESSAGETEMPLATE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMESSAGETEMPLATEATTACHMENT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMESSAGETEMPLATEVERSION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DEACTIVATEMESSAGETEMPLATE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEMESSAGETEMPLATEATTACHMENT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMESSAGETEMPLATEVERSIONS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RENDERMESSAGETEMPLATE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMESSAGETEMPLATEMETADATA   = ::Set(::String){"ThrottlingException"}
    # Lists the tags for the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::QConnect::ListTagsForResourceRequest, ::AWS::QConnect::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [ResourceNotFoundException]

    # Adds the specified tags to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::QConnect::TagResourceRequest, ::AWS::QConnect::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, TooManyTagsException]

    # Removes the specified tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::QConnect::UntagResourceRequest, ::AWS::QConnect::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [ResourceNotFoundException]

    # Creates an Amazon Q in Connect assistant.
    rest_operation create_assistant, "CreateAssistant", ::AWS::QConnect::CreateAssistantRequest, ::AWS::QConnect::CreateAssistantResponse, "POST", "/assistants",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ServiceQuotaExceededException, UnauthorizedException, ValidationException],
      idempotency_token: true

    # Retrieves information about an assistant.
    rest_operation get_assistant, "GetAssistant", ::AWS::QConnect::GetAssistantRequest, ::AWS::QConnect::GetAssistantResponse, "GET", "/assistants/{assistantId}", path_shape: "GetAssistantRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Deletes an assistant.
    rest_operation delete_assistant, "DeleteAssistant", ::AWS::QConnect::DeleteAssistantRequest, ::AWS::QConnect::DeleteAssistantResponse, "DELETE", "/assistants/{assistantId}", path_shape: "DeleteAssistantRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Lists information about assistants.
    rest_operation list_assistants, "ListAssistants", ::AWS::QConnect::ListAssistantsRequest, ::AWS::QConnect::ListAssistantsResponse, "GET", "/assistants",
      errors: [AccessDeniedException, UnauthorizedException, ValidationException]

    # **Deprecated.** GetRecommendations API will be discontinued starting
    # June 1, 2024. To receive generative responses after March 1, 2024 you
    # will need to create a new Assistant in the Connect console and
    # integrate the Amazon Q in Connect JavaScript library
    # (amazon-q-connectjs) into your applications.
    #
    # **Important:**
    #
    # This API will be discontinued starting June 1, 2024. To receive
    # generative responses after March 1, 2024, you will need to create a
    # new Assistant in the Connect Customer console and integrate the Amazon
    # Q in Connect JavaScript library (amazon-q-connectjs) into your
    # applications.
    #
    # Retrieves recommendations for the specified session. To avoid
    # retrieving the same recommendations in subsequent calls, use
    # [NotifyRecommendationsReceived](https://docs.aws.amazon.com/amazon-q-connect/latest/APIReference/API_NotifyRecommendationsReceived.html).
    # This API supports long-polling behavior with the `waitTimeSeconds`
    # parameter. Short poll is the default behavior and only returns
    # recommendations already available. To perform a manual query against
    # an assistant, use
    # [QueryAssistant](https://docs.aws.amazon.com/amazon-q-connect/latest/APIReference/API_QueryAssistant.html).
    @[Deprecated("GetRecommendations API will be discontinued starting June 1, 2024. To receive generative responses after March 1, 2024 you will need to create a new Assistant in the Connect console and integrate the Amazon Q in Connect JavaScript library (amazon-q-connectjs) into your applications.")]
    rest_operation get_recommendations, "GetRecommendations", ::AWS::QConnect::GetRecommendationsRequest, ::AWS::QConnect::GetRecommendationsResponse, "GET", "/assistants/{assistantId}/sessions/{sessionId}/recommendations", path_shape: "GetRecommendationsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the models available to an Amazon Q in Connect assistant in the
    # assistant's Amazon Web Services Region. The available models are
    # determined by the region of the specified assistant.
    rest_operation list_models, "ListModels", ::AWS::QConnect::ListModelsRequest, ::AWS::QConnect::ListModelsResponse, "GET", "/assistants/{assistantId}/models", path_shape: "ListModelsRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMODELS}

    # Removes the specified recommendations from the specified assistant's
    # queue of newly available recommendations. You can use this API in
    # conjunction with
    # [GetRecommendations](https://docs.aws.amazon.com/amazon-q-connect/latest/APIReference/API_GetRecommendations.html)
    # and a `waitTimeSeconds` input for long-polling behavior and avoiding
    # duplicate recommendations.
    rest_operation notify_recommendations_received, "NotifyRecommendationsReceived", ::AWS::QConnect::NotifyRecommendationsReceivedRequest, ::AWS::QConnect::NotifyRecommendationsReceivedResponse, "POST", "/assistants/{assistantId}/sessions/{sessionId}/recommendations/notify", path_shape: "NotifyRecommendationsReceivedRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Provides feedback against the specified assistant for the specified
    # target. This API only supports generative targets.
    rest_operation put_feedback, "PutFeedback", ::AWS::QConnect::PutFeedbackRequest, ::AWS::QConnect::PutFeedbackResponse, "PUT", "/assistants/{assistantId}/feedback", path_shape: "PutFeedbackRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # **Deprecated.** QueryAssistant API will be discontinued starting June
    # 1, 2024. To receive generative responses after March 1, 2024 you will
    # need to create a new Assistant in the Connect console and integrate
    # the Amazon Q in Connect JavaScript library (amazon-q-connectjs) into
    # your applications.
    #
    # **Important:**
    #
    # This API will be discontinued starting June 1, 2024. To receive
    # generative responses after March 1, 2024, you will need to create a
    # new Assistant in the Connect Customer console and integrate the Amazon
    # Q in Connect JavaScript library (amazon-q-connectjs) into your
    # applications.
    #
    # Performs a manual search against the specified assistant. To retrieve
    # recommendations for an assistant, use
    # [GetRecommendations](https://docs.aws.amazon.com/amazon-q-connect/latest/APIReference/API_GetRecommendations.html).
    @[Deprecated("QueryAssistant API will be discontinued starting June 1, 2024. To receive generative responses after March 1, 2024 you will need to create a new Assistant in the Connect console and integrate the Amazon Q in Connect JavaScript library (amazon-q-connectjs) into your applications.")]
    rest_operation query_assistant, "QueryAssistant", ::AWS::QConnect::QueryAssistantRequest, ::AWS::QConnect::QueryAssistantResponse, "POST", "/assistants/{assistantId}/query", path_shape: "QueryAssistantRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, RequestTimeoutException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_QUERYASSISTANT}

    # Registers a replica Region KMS key for an Amazon Q in Connect
    # assistant. To use this operation, you must have `kms:GenerateDataKey`
    # permission on the replica key.
    rest_operation register_assistant_replica_key, "RegisterAssistantReplicaKey", ::AWS::QConnect::RegisterAssistantReplicaKeyRequest, ::AWS::QConnect::RegisterAssistantReplicaKeyResponse, "PUT", "/assistants/{assistantId}/replicaKey", path_shape: "RegisterAssistantReplicaKeyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REGISTERASSISTANTREPLICAKEY},
      idempotency_token: true

    # Removes the AI Agent that is set for use by default on an Amazon Q in
    # Connect Assistant.
    rest_operation remove_assistant_ai_agent, "RemoveAssistantAIAgent", ::AWS::QConnect::RemoveAssistantAIAgentRequest, ::AWS::QConnect::RemoveAssistantAIAgentResponse, "DELETE", "/assistants/{assistantId}/aiagentConfiguration", path_shape: "RemoveAssistantAIAgentRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVEASSISTANTAIAGENT}

    # Retrieves content from knowledge sources based on a query.
    rest_operation retrieve, "Retrieve", ::AWS::QConnect::RetrieveRequest, ::AWS::QConnect::RetrieveResponse, "POST", "/assistants/{assistantId}/retrieve", path_shape: "RetrieveRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DependencyFailedException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_RETRIEVE}

    # Searches for sessions.
    rest_operation search_sessions, "SearchSessions", ::AWS::QConnect::SearchSessionsRequest, ::AWS::QConnect::SearchSessionsResponse, "POST", "/assistants/{assistantId}/searchSessions", path_shape: "SearchSessionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Updates the AI Agent that is set for use by default on an Amazon Q in
    # Connect Assistant.
    rest_operation update_assistant_ai_agent, "UpdateAssistantAIAgent", ::AWS::QConnect::UpdateAssistantAIAgentRequest, ::AWS::QConnect::UpdateAssistantAIAgentResponse, "POST", "/assistants/{assistantId}/aiagentConfiguration", path_shape: "UpdateAssistantAIAgentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEASSISTANTAIAGENT}

    # Creates an Amazon Q in Connect AI Agent.
    rest_operation create_ai_agent, "CreateAIAgent", ::AWS::QConnect::CreateAIAgentRequest, ::AWS::QConnect::CreateAIAgentResponse, "POST", "/assistants/{assistantId}/aiagents", path_shape: "CreateAIAgentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEAIAGENT},
      idempotency_token: true

    # Gets an Amazon Q in Connect AI Agent.
    rest_operation get_ai_agent, "GetAIAgent", ::AWS::QConnect::GetAIAgentRequest, ::AWS::QConnect::GetAIAgentResponse, "GET", "/assistants/{assistantId}/aiagents/{aiAgentId}", path_shape: "GetAIAgentRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETAIAGENT}

    # Updates an AI Agent.
    rest_operation update_ai_agent, "UpdateAIAgent", ::AWS::QConnect::UpdateAIAgentRequest, ::AWS::QConnect::UpdateAIAgentResponse, "POST", "/assistants/{assistantId}/aiagents/{aiAgentId}", path_shape: "UpdateAIAgentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEAIAGENT},
      idempotency_token: true

    # Deletes an Amazon Q in Connect AI Agent.
    rest_operation delete_ai_agent, "DeleteAIAgent", ::AWS::QConnect::DeleteAIAgentRequest, ::AWS::QConnect::DeleteAIAgentResponse, "DELETE", "/assistants/{assistantId}/aiagents/{aiAgentId}", path_shape: "DeleteAIAgentRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAIAGENT}

    # Lists AI Agents.
    rest_operation list_ai_agents, "ListAIAgents", ::AWS::QConnect::ListAIAgentsRequest, ::AWS::QConnect::ListAIAgentsResponse, "GET", "/assistants/{assistantId}/aiagents", path_shape: "ListAIAgentsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTAIAGENTS}

    # Creates and Amazon Q in Connect AI Agent version.
    rest_operation create_ai_agent_version, "CreateAIAgentVersion", ::AWS::QConnect::CreateAIAgentVersionRequest, ::AWS::QConnect::CreateAIAgentVersionResponse, "POST", "/assistants/{assistantId}/aiagents/{aiAgentId}/versions", path_shape: "CreateAIAgentVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEAIAGENTVERSION},
      idempotency_token: true

    # Deletes an Amazon Q in Connect AI Agent Version.
    rest_operation delete_ai_agent_version, "DeleteAIAgentVersion", ::AWS::QConnect::DeleteAIAgentVersionRequest, ::AWS::QConnect::DeleteAIAgentVersionResponse, "DELETE", "/assistants/{assistantId}/aiagents/{aiAgentId}/versions/{versionNumber}", path_shape: "DeleteAIAgentVersionRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAIAGENTVERSION}

    # List AI Agent versions.
    rest_operation list_ai_agent_versions, "ListAIAgentVersions", ::AWS::QConnect::ListAIAgentVersionsRequest, ::AWS::QConnect::ListAIAgentVersionsResponse, "GET", "/assistants/{assistantId}/aiagents/{aiAgentId}/versions", path_shape: "ListAIAgentVersionsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTAIAGENTVERSIONS}

    # Creates an Amazon Q in Connect AI Guardrail.
    rest_operation create_ai_guardrail, "CreateAIGuardrail", ::AWS::QConnect::CreateAIGuardrailRequest, ::AWS::QConnect::CreateAIGuardrailResponse, "POST", "/assistants/{assistantId}/aiguardrails", path_shape: "CreateAIGuardrailRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEAIGUARDRAIL},
      idempotency_token: true

    # Gets the Amazon Q in Connect AI Guardrail.
    rest_operation get_ai_guardrail, "GetAIGuardrail", ::AWS::QConnect::GetAIGuardrailRequest, ::AWS::QConnect::GetAIGuardrailResponse, "GET", "/assistants/{assistantId}/aiguardrails/{aiGuardrailId}", path_shape: "GetAIGuardrailRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETAIGUARDRAIL}

    # Updates an AI Guardrail.
    rest_operation update_ai_guardrail, "UpdateAIGuardrail", ::AWS::QConnect::UpdateAIGuardrailRequest, ::AWS::QConnect::UpdateAIGuardrailResponse, "POST", "/assistants/{assistantId}/aiguardrails/{aiGuardrailId}", path_shape: "UpdateAIGuardrailRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEAIGUARDRAIL},
      idempotency_token: true

    # Deletes an Amazon Q in Connect AI Guardrail.
    rest_operation delete_ai_guardrail, "DeleteAIGuardrail", ::AWS::QConnect::DeleteAIGuardrailRequest, ::AWS::QConnect::DeleteAIGuardrailResponse, "DELETE", "/assistants/{assistantId}/aiguardrails/{aiGuardrailId}", path_shape: "DeleteAIGuardrailRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAIGUARDRAIL}

    # Lists the AI Guardrails available on the Amazon Q in Connect
    # assistant.
    rest_operation list_ai_guardrails, "ListAIGuardrails", ::AWS::QConnect::ListAIGuardrailsRequest, ::AWS::QConnect::ListAIGuardrailsResponse, "GET", "/assistants/{assistantId}/aiguardrails", path_shape: "ListAIGuardrailsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTAIGUARDRAILS}

    # Creates an Amazon Q in Connect AI Guardrail version.
    rest_operation create_ai_guardrail_version, "CreateAIGuardrailVersion", ::AWS::QConnect::CreateAIGuardrailVersionRequest, ::AWS::QConnect::CreateAIGuardrailVersionResponse, "POST", "/assistants/{assistantId}/aiguardrails/{aiGuardrailId}/versions", path_shape: "CreateAIGuardrailVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEAIGUARDRAILVERSION},
      idempotency_token: true

    # Delete and Amazon Q in Connect AI Guardrail version.
    rest_operation delete_ai_guardrail_version, "DeleteAIGuardrailVersion", ::AWS::QConnect::DeleteAIGuardrailVersionRequest, ::AWS::QConnect::DeleteAIGuardrailVersionResponse, "DELETE", "/assistants/{assistantId}/aiguardrails/{aiGuardrailId}/versions/{versionNumber}", path_shape: "DeleteAIGuardrailVersionRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAIGUARDRAILVERSION}

    # Lists AI Guardrail versions.
    rest_operation list_ai_guardrail_versions, "ListAIGuardrailVersions", ::AWS::QConnect::ListAIGuardrailVersionsRequest, ::AWS::QConnect::ListAIGuardrailVersionsResponse, "GET", "/assistants/{assistantId}/aiguardrails/{aiGuardrailId}/versions", path_shape: "ListAIGuardrailVersionsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTAIGUARDRAILVERSIONS}

    # Creates an Amazon Q in Connect AI Prompt.
    rest_operation create_ai_prompt, "CreateAIPrompt", ::AWS::QConnect::CreateAIPromptRequest, ::AWS::QConnect::CreateAIPromptResponse, "POST", "/assistants/{assistantId}/aiprompts", path_shape: "CreateAIPromptRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEAIPROMPT},
      idempotency_token: true

    # Gets and Amazon Q in Connect AI Prompt.
    rest_operation get_ai_prompt, "GetAIPrompt", ::AWS::QConnect::GetAIPromptRequest, ::AWS::QConnect::GetAIPromptResponse, "GET", "/assistants/{assistantId}/aiprompts/{aiPromptId}", path_shape: "GetAIPromptRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETAIPROMPT}

    # Updates an AI Prompt.
    rest_operation update_ai_prompt, "UpdateAIPrompt", ::AWS::QConnect::UpdateAIPromptRequest, ::AWS::QConnect::UpdateAIPromptResponse, "POST", "/assistants/{assistantId}/aiprompts/{aiPromptId}", path_shape: "UpdateAIPromptRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEAIPROMPT},
      idempotency_token: true

    # Deletes an Amazon Q in Connect AI Prompt.
    rest_operation delete_ai_prompt, "DeleteAIPrompt", ::AWS::QConnect::DeleteAIPromptRequest, ::AWS::QConnect::DeleteAIPromptResponse, "DELETE", "/assistants/{assistantId}/aiprompts/{aiPromptId}", path_shape: "DeleteAIPromptRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAIPROMPT}

    # Lists the AI Prompts available on the Amazon Q in Connect assistant.
    rest_operation list_ai_prompts, "ListAIPrompts", ::AWS::QConnect::ListAIPromptsRequest, ::AWS::QConnect::ListAIPromptsResponse, "GET", "/assistants/{assistantId}/aiprompts", path_shape: "ListAIPromptsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAIPROMPTS}

    # Creates an Amazon Q in Connect AI Prompt version.
    rest_operation create_ai_prompt_version, "CreateAIPromptVersion", ::AWS::QConnect::CreateAIPromptVersionRequest, ::AWS::QConnect::CreateAIPromptVersionResponse, "POST", "/assistants/{assistantId}/aiprompts/{aiPromptId}/versions", path_shape: "CreateAIPromptVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEAIPROMPTVERSION},
      idempotency_token: true

    # Delete and Amazon Q in Connect AI Prompt version.
    rest_operation delete_ai_prompt_version, "DeleteAIPromptVersion", ::AWS::QConnect::DeleteAIPromptVersionRequest, ::AWS::QConnect::DeleteAIPromptVersionResponse, "DELETE", "/assistants/{assistantId}/aiprompts/{aiPromptId}/versions/{versionNumber}", path_shape: "DeleteAIPromptVersionRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAIPROMPTVERSION}

    # Lists AI Prompt versions.
    rest_operation list_ai_prompt_versions, "ListAIPromptVersions", ::AWS::QConnect::ListAIPromptVersionsRequest, ::AWS::QConnect::ListAIPromptVersionsResponse, "GET", "/assistants/{assistantId}/aiprompts/{aiPromptId}/versions", path_shape: "ListAIPromptVersionsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAIPROMPTVERSIONS}

    # Creates an association between an Amazon Q in Connect assistant and
    # another resource. Currently, the only supported association is with a
    # knowledge base. An assistant can have only a single association.
    rest_operation create_assistant_association, "CreateAssistantAssociation", ::AWS::QConnect::CreateAssistantAssociationRequest, ::AWS::QConnect::CreateAssistantAssociationResponse, "POST", "/assistants/{assistantId}/associations", path_shape: "CreateAssistantAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Retrieves information about an assistant association.
    rest_operation get_assistant_association, "GetAssistantAssociation", ::AWS::QConnect::GetAssistantAssociationRequest, ::AWS::QConnect::GetAssistantAssociationResponse, "GET", "/assistants/{assistantId}/associations/{assistantAssociationId}", path_shape: "GetAssistantAssociationRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Deletes an assistant association.
    rest_operation delete_assistant_association, "DeleteAssistantAssociation", ::AWS::QConnect::DeleteAssistantAssociationRequest, ::AWS::QConnect::DeleteAssistantAssociationResponse, "DELETE", "/assistants/{assistantId}/associations/{assistantAssociationId}", path_shape: "DeleteAssistantAssociationRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Lists information about assistant associations.
    rest_operation list_assistant_associations, "ListAssistantAssociations", ::AWS::QConnect::ListAssistantAssociationsRequest, ::AWS::QConnect::ListAssistantAssociationsResponse, "GET", "/assistants/{assistantId}/associations", path_shape: "ListAssistantAssociationsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Creates a session. A session is a contextual container used for
    # generating recommendations. Connect Customer creates a new Amazon Q in
    # Connect session for each contact on which Amazon Q in Connect is
    # enabled.
    rest_operation create_session, "CreateSession", ::AWS::QConnect::CreateSessionRequest, ::AWS::QConnect::CreateSessionResponse, "POST", "/assistants/{assistantId}/sessions", path_shape: "CreateSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DependencyFailedException, ResourceNotFoundException, UnauthorizedException, ValidationException],
      idempotency_token: true

    # Retrieves information for a specified session.
    rest_operation get_session, "GetSession", ::AWS::QConnect::GetSessionRequest, ::AWS::QConnect::GetSessionResponse, "GET", "/assistants/{assistantId}/sessions/{sessionId}", path_shape: "GetSessionRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Updates a session. A session is a contextual container used for
    # generating recommendations. Connect Customer updates the existing
    # Amazon Q in Connect session for each contact on which Amazon Q in
    # Connect is enabled.
    rest_operation update_session, "UpdateSession", ::AWS::QConnect::UpdateSessionRequest, ::AWS::QConnect::UpdateSessionResponse, "POST", "/assistants/{assistantId}/sessions/{sessionId}", path_shape: "UpdateSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Retrieves next message on an Amazon Q in Connect session.
    rest_operation get_next_message, "GetNextMessage", ::AWS::QConnect::GetNextMessageRequest, ::AWS::QConnect::GetNextMessageResponse, "GET", "/assistants/{assistantId}/sessions/{sessionId}/messages/next", path_shape: "GetNextMessageRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnprocessableContentException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists messages on an Amazon Q in Connect session.
    rest_operation list_messages, "ListMessages", ::AWS::QConnect::ListMessagesRequest, ::AWS::QConnect::ListMessagesResponse, "GET", "/assistants/{assistantId}/sessions/{sessionId}/messages", path_shape: "ListMessagesRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves AI agent execution traces for a session, providing granular
    # visibility into agent orchestration flows, LLM interactions, and tool
    # invocations.
    rest_operation list_spans, "ListSpans", ::AWS::QConnect::ListSpansRequest, ::AWS::QConnect::ListSpansResponse, "GET", "/assistants/{assistantId}/sessions/{sessionId}/spans", path_shape: "ListSpansRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Submits a message to the Amazon Q in Connect session.
    rest_operation send_message, "SendMessage", ::AWS::QConnect::SendMessageRequest, ::AWS::QConnect::SendMessageResponse, "POST", "/assistants/{assistantId}/sessions/{sessionId}/message", path_shape: "SendMessageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DependencyFailedException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDMESSAGE},
      idempotency_token: true

    # Updates the data stored on an Amazon Q in Connect Session.
    rest_operation update_session_data, "UpdateSessionData", ::AWS::QConnect::UpdateSessionDataRequest, ::AWS::QConnect::UpdateSessionDataResponse, "PATCH", "/assistants/{assistantId}/sessions/{sessionId}/data", path_shape: "UpdateSessionDataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a knowledge base.
    #
    # **Note:**
    #
    # When using this API, you cannot reuse [Amazon
    # AppIntegrations](https://docs.aws.amazon.com/appintegrations/latest/APIReference/Welcome.html)
    # DataIntegrations with external knowledge bases such as Salesforce and
    # ServiceNow. If you do, you'll get an `InvalidRequestException` error.
    #
    # For example, you're programmatically managing your external knowledge
    # base, and you want to add or remove one of the fields that is being
    # ingested from Salesforce. Do the following:
    #
    # - Call
    #   [DeleteKnowledgeBase](https://docs.aws.amazon.com/amazon-q-connect/latest/APIReference/API_DeleteKnowledgeBase.html).
    # - Call
    #   [DeleteDataIntegration](https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_DeleteDataIntegration.html).
    # - Call
    #   [CreateDataIntegration](https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html)
    #   to recreate the DataIntegration or a create different one.
    # - Call CreateKnowledgeBase.
    rest_operation create_knowledge_base, "CreateKnowledgeBase", ::AWS::QConnect::CreateKnowledgeBaseRequest, ::AWS::QConnect::CreateKnowledgeBaseResponse, "POST", "/knowledgeBases",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ServiceQuotaExceededException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves information about the knowledge base.
    rest_operation get_knowledge_base, "GetKnowledgeBase", ::AWS::QConnect::GetKnowledgeBaseRequest, ::AWS::QConnect::GetKnowledgeBaseResponse, "GET", "/knowledgeBases/{knowledgeBaseId}", path_shape: "GetKnowledgeBaseRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes the knowledge base.
    #
    # **Note:**
    #
    # When you use this API to delete an external knowledge base such as
    # Salesforce or ServiceNow, you must also delete the [Amazon
    # AppIntegrations](https://docs.aws.amazon.com/appintegrations/latest/APIReference/Welcome.html)
    # DataIntegration. This is because you can't reuse the DataIntegration
    # after it's been associated with an external knowledge base. However,
    # you can delete and recreate it. See
    # [DeleteDataIntegration](https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_DeleteDataIntegration.html)
    # and
    # [CreateDataIntegration](https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html)
    # in the *Amazon AppIntegrations API Reference*.
    rest_operation delete_knowledge_base, "DeleteKnowledgeBase", ::AWS::QConnect::DeleteKnowledgeBaseRequest, ::AWS::QConnect::DeleteKnowledgeBaseResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}", path_shape: "DeleteKnowledgeBaseRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Lists the knowledge bases.
    rest_operation list_knowledge_bases, "ListKnowledgeBases", ::AWS::QConnect::ListKnowledgeBasesRequest, ::AWS::QConnect::ListKnowledgeBasesResponse, "GET", "/knowledgeBases",
      errors: [AccessDeniedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes the quick response import job.
    rest_operation delete_import_job, "DeleteImportJob", ::AWS::QConnect::DeleteImportJobRequest, ::AWS::QConnect::DeleteImportJobResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}/importJobs/{importJobId}", path_shape: "DeleteImportJobRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Retrieves the started import job.
    rest_operation get_import_job, "GetImportJob", ::AWS::QConnect::GetImportJobRequest, ::AWS::QConnect::GetImportJobResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/importJobs/{importJobId}", path_shape: "GetImportJobRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists information about import jobs.
    rest_operation list_import_jobs, "ListImportJobs", ::AWS::QConnect::ListImportJobsRequest, ::AWS::QConnect::ListImportJobsResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/importJobs", path_shape: "ListImportJobsRequest",
      errors: [AccessDeniedException, ValidationException]

    # Registers a replica Region KMS key for an Amazon Q in Connect
    # knowledge base. To use this operation, you must have
    # `kms:GenerateDataKey` permission on the replica key. You must also
    # have `kms:CreateGrant` permission on the primary key.
    rest_operation register_knowledge_base_replica_key, "RegisterKnowledgeBaseReplicaKey", ::AWS::QConnect::RegisterKnowledgeBaseReplicaKeyRequest, ::AWS::QConnect::RegisterKnowledgeBaseReplicaKeyResponse, "PUT", "/knowledgeBases/{knowledgeBaseId}/replicaKey", path_shape: "RegisterKnowledgeBaseReplicaKeyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_REGISTERKNOWLEDGEBASEREPLICAKEY},
      idempotency_token: true

    # Removes a URI template from a knowledge base.
    rest_operation remove_knowledge_base_template_uri, "RemoveKnowledgeBaseTemplateUri", ::AWS::QConnect::RemoveKnowledgeBaseTemplateUriRequest, ::AWS::QConnect::RemoveKnowledgeBaseTemplateUriResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}/templateUri", path_shape: "RemoveKnowledgeBaseTemplateUriRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Searches for content in a specified knowledge base. Can be used to get
    # a specific content resource by its name.
    rest_operation search_content, "SearchContent", ::AWS::QConnect::SearchContentRequest, ::AWS::QConnect::SearchContentResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/search", path_shape: "SearchContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Searches for Amazon Q in Connect message templates in the specified
    # knowledge base.
    rest_operation search_message_templates, "SearchMessageTemplates", ::AWS::QConnect::SearchMessageTemplatesRequest, ::AWS::QConnect::SearchMessageTemplatesResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/search/messageTemplates", path_shape: "SearchMessageTemplatesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHMESSAGETEMPLATES}

    # Searches existing Amazon Q in Connect quick responses in an Amazon Q
    # in Connect knowledge base.
    rest_operation search_quick_responses, "SearchQuickResponses", ::AWS::QConnect::SearchQuickResponsesRequest, ::AWS::QConnect::SearchQuickResponsesResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/search/quickResponses", path_shape: "SearchQuickResponsesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, RequestTimeoutException, ResourceNotFoundException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHQUICKRESPONSES}

    # Get a URL to upload content to a knowledge base. To upload content,
    # first make a PUT request to the returned URL with your file, making
    # sure to include the required headers. Then use
    # [CreateContent](https://docs.aws.amazon.com/amazon-q-connect/latest/APIReference/API_CreateContent.html)
    # to finalize the content creation process or
    # [UpdateContent](https://docs.aws.amazon.com/amazon-q-connect/latest/APIReference/API_UpdateContent.html)
    # to modify an existing resource. You can only upload content to a
    # knowledge base of type CUSTOM.
    rest_operation start_content_upload, "StartContentUpload", ::AWS::QConnect::StartContentUploadRequest, ::AWS::QConnect::StartContentUploadResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/upload", path_shape: "StartContentUploadRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Start an asynchronous job to import Amazon Q in Connect resources from
    # an uploaded source file. Before calling this API, use
    # [StartContentUpload](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_StartContentUpload.html)
    # to upload an asset that contains the resource data.
    #
    # - For importing Amazon Q in Connect quick responses, you need to
    #   upload a csv file including the quick responses. For information
    #   about how to format the csv file for importing quick responses, see
    #   [Import quick
    #   responses](https://docs.aws.amazon.com/console/connect/quick-responses/add-data).
    rest_operation start_import_job, "StartImportJob", ::AWS::QConnect::StartImportJobRequest, ::AWS::QConnect::StartImportJobResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/importJobs", path_shape: "StartImportJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Updates the template URI of a knowledge base. This is only supported
    # for knowledge bases of type EXTERNAL. Include a single variable in
    # `${variable}` format; this interpolated by Amazon Q in Connect using
    # ingested content. For example, if you ingest a Salesforce article, it
    # has an `Id` value, and you can set the template URI to
    # `https://myInstanceName.lightning.force.com/lightning/r/Knowledge__kav/*${Id}*/view`.
    rest_operation update_knowledge_base_template_uri, "UpdateKnowledgeBaseTemplateUri", ::AWS::QConnect::UpdateKnowledgeBaseTemplateUriRequest, ::AWS::QConnect::UpdateKnowledgeBaseTemplateUriResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/templateUri", path_shape: "UpdateKnowledgeBaseTemplateUriRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates Amazon Q in Connect content. Before to calling this API, use
    # [StartContentUpload](https://docs.aws.amazon.com/amazon-q-connect/latest/APIReference/API_StartContentUpload.html)
    # to upload an asset.
    rest_operation create_content, "CreateContent", ::AWS::QConnect::CreateContentRequest, ::AWS::QConnect::CreateContentResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/contents", path_shape: "CreateContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves content, including a pre-signed URL to download the content.
    rest_operation get_content, "GetContent", ::AWS::QConnect::GetContentRequest, ::AWS::QConnect::GetContentResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/contents/{contentId}", path_shape: "GetContentRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates information about the content.
    rest_operation update_content, "UpdateContent", ::AWS::QConnect::UpdateContentRequest, ::AWS::QConnect::UpdateContentResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/contents/{contentId}", path_shape: "UpdateContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PreconditionFailedException, ResourceNotFoundException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes the content.
    rest_operation delete_content, "DeleteContent", ::AWS::QConnect::DeleteContentRequest, ::AWS::QConnect::DeleteContentResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}/contents/{contentId}", path_shape: "DeleteContentRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Lists the content.
    rest_operation list_contents, "ListContents", ::AWS::QConnect::ListContentsRequest, ::AWS::QConnect::ListContentsResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/contents", path_shape: "ListContentsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Retrieves summary information about the content.
    rest_operation get_content_summary, "GetContentSummary", ::AWS::QConnect::GetContentSummaryRequest, ::AWS::QConnect::GetContentSummaryResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/contents/{contentId}/summary", path_shape: "GetContentSummaryRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Creates an association between a content resource in a knowledge base
    # and [step-by-step
    # guides](https://docs.aws.amazon.com/connect/latest/adminguide/step-by-step-guided-experiences.html).
    # Step-by-step guides offer instructions to agents for resolving common
    # customer issues. You create a content association to integrate Amazon
    # Q in Connect and step-by-step guides.
    #
    # After you integrate Amazon Q and step-by-step guides, when Amazon Q
    # provides a recommendation to an agent based on the intent that it's
    # detected, it also provides them with the option to start the
    # step-by-step guide that you have associated with the content.
    #
    # Note the following limitations:
    #
    # - You can create only one content association for each content
    #   resource in a knowledge base.
    # - You can associate a step-by-step guide with multiple content
    #   resources.
    #
    # For more information, see [Integrate Amazon Q in Connect with
    # step-by-step
    # guides](https://docs.aws.amazon.com/connect/latest/adminguide/integrate-q-with-guides.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation create_content_association, "CreateContentAssociation", ::AWS::QConnect::CreateContentAssociationRequest, ::AWS::QConnect::CreateContentAssociationResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/contents/{contentId}/associations", path_shape: "CreateContentAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECONTENTASSOCIATION},
      idempotency_token: true

    # Returns the content association.
    #
    # For more information about content associations--what they are and
    # when they are used--see [Integrate Amazon Q in Connect with
    # step-by-step
    # guides](https://docs.aws.amazon.com/connect/latest/adminguide/integrate-q-with-guides.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation get_content_association, "GetContentAssociation", ::AWS::QConnect::GetContentAssociationRequest, ::AWS::QConnect::GetContentAssociationResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/contents/{contentId}/associations/{contentAssociationId}", path_shape: "GetContentAssociationRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Deletes the content association.
    #
    # For more information about content associations--what they are and
    # when they are used--see [Integrate Amazon Q in Connect with
    # step-by-step
    # guides](https://docs.aws.amazon.com/connect/latest/adminguide/integrate-q-with-guides.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation delete_content_association, "DeleteContentAssociation", ::AWS::QConnect::DeleteContentAssociationRequest, ::AWS::QConnect::DeleteContentAssociationResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}/contents/{contentId}/associations/{contentAssociationId}", path_shape: "DeleteContentAssociationRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Lists the content associations.
    #
    # For more information about content associations--what they are and
    # when they are used--see [Integrate Amazon Q in Connect with
    # step-by-step
    # guides](https://docs.aws.amazon.com/connect/latest/adminguide/integrate-q-with-guides.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation list_content_associations, "ListContentAssociations", ::AWS::QConnect::ListContentAssociationsRequest, ::AWS::QConnect::ListContentAssociationsResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/contents/{contentId}/associations", path_shape: "ListContentAssociationsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Creates an Amazon Q in Connect message template. The name of the
    # message template has to be unique for each knowledge base. The channel
    # subtype of the message template is immutable and cannot be modified
    # after creation. After the message template is created, you can use the
    # `$LATEST` qualifier to reference the created message template.
    rest_operation create_message_template, "CreateMessageTemplate", ::AWS::QConnect::CreateMessageTemplateRequest, ::AWS::QConnect::CreateMessageTemplateResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/messageTemplates", path_shape: "CreateMessageTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEMESSAGETEMPLATE},
      idempotency_token: true

    # Retrieves the Amazon Q in Connect message template. The message
    # template identifier can contain an optional qualifier, for example,
    # `:`, which is either an actual version number or an Amazon Q Connect
    # managed qualifier `$ACTIVE_VERSION` | `$LATEST`. If it is not
    # supplied, then `$LATEST` is assumed implicitly.
    rest_operation get_message_template, "GetMessageTemplate", ::AWS::QConnect::GetMessageTemplateRequest, ::AWS::QConnect::GetMessageTemplateResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/messageTemplates/{messageTemplateId}", path_shape: "GetMessageTemplateRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETMESSAGETEMPLATE}

    # Updates the Amazon Q in Connect message template. Partial update is
    # supported. If any field is not supplied, it will remain unchanged for
    # the message template that is referenced by the `$LATEST` qualifier.
    # Any modification will only apply to the message template that is
    # referenced by the `$LATEST` qualifier. The fields for all available
    # versions will remain unchanged.
    rest_operation update_message_template, "UpdateMessageTemplate", ::AWS::QConnect::UpdateMessageTemplateRequest, ::AWS::QConnect::UpdateMessageTemplateResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/messageTemplates/{messageTemplateId}", path_shape: "UpdateMessageTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEMESSAGETEMPLATE}

    # Deletes an Amazon Q in Connect message template entirely or a specific
    # version of the message template if version is supplied in the request.
    # You can provide the message template identifier as `:` to delete a
    # specific version of the message template. If it is not supplied, the
    # message template and all available versions will be deleted.
    rest_operation delete_message_template, "DeleteMessageTemplate", ::AWS::QConnect::DeleteMessageTemplateRequest, ::AWS::QConnect::DeleteMessageTemplateResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}/messageTemplates/{messageTemplateId}", path_shape: "DeleteMessageTemplateRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMESSAGETEMPLATE}

    # Lists all the available Amazon Q in Connect message templates for the
    # specified knowledge base.
    rest_operation list_message_templates, "ListMessageTemplates", ::AWS::QConnect::ListMessageTemplatesRequest, ::AWS::QConnect::ListMessageTemplatesResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/messageTemplates", path_shape: "ListMessageTemplatesRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTMESSAGETEMPLATES}

    # Activates a specific version of the Amazon Q in Connect message
    # template. After the version is activated, the previous active version
    # will be deactivated automatically. You can use the `$ACTIVE_VERSION`
    # qualifier later to reference the version that is in active status.
    rest_operation activate_message_template, "ActivateMessageTemplate", ::AWS::QConnect::ActivateMessageTemplateRequest, ::AWS::QConnect::ActivateMessageTemplateResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/messageTemplates/{messageTemplateId}/activate", path_shape: "ActivateMessageTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ACTIVATEMESSAGETEMPLATE}

    # Uploads an attachment file to the specified Amazon Q in Connect
    # message template. The name of the message template attachment has to
    # be unique for each message template referenced by the `$LATEST`
    # qualifier. The body of the attachment file should be encoded using
    # base64 encoding. After the file is uploaded, you can use the
    # pre-signed Amazon S3 URL returned in response to download the uploaded
    # file.
    rest_operation create_message_template_attachment, "CreateMessageTemplateAttachment", ::AWS::QConnect::CreateMessageTemplateAttachmentRequest, ::AWS::QConnect::CreateMessageTemplateAttachmentResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/messageTemplates/{messageTemplateId}/attachments", path_shape: "CreateMessageTemplateAttachmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEMESSAGETEMPLATEATTACHMENT}

    # Creates a new Amazon Q in Connect message template version from the
    # current content and configuration of a message template. Versions are
    # immutable and monotonically increasing. Once a version is created, you
    # can reference a specific version of the message template by passing in
    # `:` as the message template identifier. An error is displayed if the
    # supplied `messageTemplateContentSha256` is different from the
    # `messageTemplateContentSha256` of the message template with `$LATEST`
    # qualifier. If multiple `CreateMessageTemplateVersion` requests are
    # made while the message template remains the same, only the first
    # invocation creates a new version and the succeeding requests will
    # return the same response as the first invocation.
    rest_operation create_message_template_version, "CreateMessageTemplateVersion", ::AWS::QConnect::CreateMessageTemplateVersionRequest, ::AWS::QConnect::CreateMessageTemplateVersionResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/messageTemplates/{messageTemplateId}/versions", path_shape: "CreateMessageTemplateVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEMESSAGETEMPLATEVERSION}

    # Deactivates a specific version of the Amazon Q in Connect message
    # template . After the version is deactivated, you can no longer use the
    # `$ACTIVE_VERSION` qualifier to reference the version in active status.
    rest_operation deactivate_message_template, "DeactivateMessageTemplate", ::AWS::QConnect::DeactivateMessageTemplateRequest, ::AWS::QConnect::DeactivateMessageTemplateResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/messageTemplates/{messageTemplateId}/deactivate", path_shape: "DeactivateMessageTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DEACTIVATEMESSAGETEMPLATE}

    # Deletes the attachment file from the Amazon Q in Connect message
    # template that is referenced by `$LATEST` qualifier. Attachments on
    # available message template versions will remain unchanged.
    rest_operation delete_message_template_attachment, "DeleteMessageTemplateAttachment", ::AWS::QConnect::DeleteMessageTemplateAttachmentRequest, ::AWS::QConnect::DeleteMessageTemplateAttachmentResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}/messageTemplates/{messageTemplateId}/attachments/{attachmentId}", path_shape: "DeleteMessageTemplateAttachmentRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMESSAGETEMPLATEATTACHMENT}

    # Lists all the available versions for the specified Amazon Q in Connect
    # message template.
    rest_operation list_message_template_versions, "ListMessageTemplateVersions", ::AWS::QConnect::ListMessageTemplateVersionsRequest, ::AWS::QConnect::ListMessageTemplateVersionsResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/messageTemplates/{messageTemplateId}/versions", path_shape: "ListMessageTemplateVersionsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTMESSAGETEMPLATEVERSIONS}

    # Renders the Amazon Q in Connect message template based on the
    # attribute values provided and generates the message content. For any
    # variable present in the message template, if the attribute value is
    # neither provided in the attribute request parameter nor the default
    # attribute of the message template, the rendered message content will
    # keep the variable placeholder as it is and return the attribute keys
    # that are missing.
    rest_operation render_message_template, "RenderMessageTemplate", ::AWS::QConnect::RenderMessageTemplateRequest, ::AWS::QConnect::RenderMessageTemplateResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/messageTemplates/{messageTemplateId}/render", path_shape: "RenderMessageTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_RENDERMESSAGETEMPLATE}

    # Updates the Amazon Q in Connect message template metadata. Note that
    # any modification to the message template’s name, description and
    # grouping configuration will applied to the message template pointed by
    # the `$LATEST` qualifier and all available versions. Partial update is
    # supported. If any field is not supplied, it will remain unchanged for
    # the message template.
    rest_operation update_message_template_metadata, "UpdateMessageTemplateMetadata", ::AWS::QConnect::UpdateMessageTemplateMetadataRequest, ::AWS::QConnect::UpdateMessageTemplateMetadataResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/messageTemplates/{messageTemplateId}/metadata", path_shape: "UpdateMessageTemplateMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEMESSAGETEMPLATEMETADATA}

    # Creates an Amazon Q in Connect quick response.
    rest_operation create_quick_response, "CreateQuickResponse", ::AWS::QConnect::CreateQuickResponseRequest, ::AWS::QConnect::CreateQuickResponseResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/quickResponses", path_shape: "CreateQuickResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves the quick response.
    rest_operation get_quick_response, "GetQuickResponse", ::AWS::QConnect::GetQuickResponseRequest, ::AWS::QConnect::GetQuickResponseResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/quickResponses/{quickResponseId}", path_shape: "GetQuickResponseRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing Amazon Q in Connect quick response.
    rest_operation update_quick_response, "UpdateQuickResponse", ::AWS::QConnect::UpdateQuickResponseRequest, ::AWS::QConnect::UpdateQuickResponseResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/quickResponses/{quickResponseId}", path_shape: "UpdateQuickResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PreconditionFailedException, ResourceNotFoundException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a quick response.
    rest_operation delete_quick_response, "DeleteQuickResponse", ::AWS::QConnect::DeleteQuickResponseRequest, ::AWS::QConnect::DeleteQuickResponseResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}/quickResponses/{quickResponseId}", path_shape: "DeleteQuickResponseRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Lists information about quick response.
    rest_operation list_quick_responses, "ListQuickResponses", ::AWS::QConnect::ListQuickResponsesRequest, ::AWS::QConnect::ListQuickResponsesResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/quickResponses", path_shape: "ListQuickResponsesRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    def list_assistants_pages(input : ListAssistantsRequest) : ::Iterator(ListAssistantsResponse)
      Paginators::ListAssistants.new(self, input)
    end

    define_kwargs_overload(:list_assistants_pages, ListAssistantsRequest, ::Iterator(ListAssistantsResponse))

    def list_assistants_each_item(input : ListAssistantsRequest) : ::Iterator(AssistantSummary)
      list_assistants_pages(input).flat_map do |page|
        page.assistant_summaries || ::Array(AssistantSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assistants_each_item, ListAssistantsRequest, ::Iterator(AssistantSummary))

    def list_models_pages(input : ListModelsRequest) : ::Iterator(ListModelsResponse)
      Paginators::ListModels.new(self, input)
    end

    define_kwargs_overload(:list_models_pages, ListModelsRequest, ::Iterator(ListModelsResponse))

    def list_models_each_item(input : ListModelsRequest) : ::Iterator(ModelSummary)
      list_models_pages(input).flat_map do |page|
        page.model_summaries || ::Array(ModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_models_each_item, ListModelsRequest, ::Iterator(ModelSummary))

    def query_assistant_pages(input : QueryAssistantRequest) : ::Iterator(QueryAssistantResponse)
      Paginators::QueryAssistant.new(self, input)
    end

    define_kwargs_overload(:query_assistant_pages, QueryAssistantRequest, ::Iterator(QueryAssistantResponse))

    def query_assistant_each_item(input : QueryAssistantRequest) : ::Iterator(ResultData)
      query_assistant_pages(input).flat_map do |page|
        page.results || ::Array(ResultData?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:query_assistant_each_item, QueryAssistantRequest, ::Iterator(ResultData))

    def search_sessions_pages(input : SearchSessionsRequest) : ::Iterator(SearchSessionsResponse)
      Paginators::SearchSessions.new(self, input)
    end

    define_kwargs_overload(:search_sessions_pages, SearchSessionsRequest, ::Iterator(SearchSessionsResponse))

    def search_sessions_each_item(input : SearchSessionsRequest) : ::Iterator(SessionSummary)
      search_sessions_pages(input).flat_map do |page|
        page.session_summaries || ::Array(SessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_sessions_each_item, SearchSessionsRequest, ::Iterator(SessionSummary))

    def list_ai_agents_pages(input : ListAIAgentsRequest) : ::Iterator(ListAIAgentsResponse)
      Paginators::ListAIAgents.new(self, input)
    end

    define_kwargs_overload(:list_ai_agents_pages, ListAIAgentsRequest, ::Iterator(ListAIAgentsResponse))

    def list_ai_agents_each_item(input : ListAIAgentsRequest) : ::Iterator(AIAgentSummary)
      list_ai_agents_pages(input).flat_map do |page|
        page.ai_agent_summaries || ::Array(AIAgentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ai_agents_each_item, ListAIAgentsRequest, ::Iterator(AIAgentSummary))

    def list_ai_agent_versions_pages(input : ListAIAgentVersionsRequest) : ::Iterator(ListAIAgentVersionsResponse)
      Paginators::ListAIAgentVersions.new(self, input)
    end

    define_kwargs_overload(:list_ai_agent_versions_pages, ListAIAgentVersionsRequest, ::Iterator(ListAIAgentVersionsResponse))

    def list_ai_agent_versions_each_item(input : ListAIAgentVersionsRequest) : ::Iterator(AIAgentVersionSummary)
      list_ai_agent_versions_pages(input).flat_map do |page|
        page.ai_agent_version_summaries || ::Array(AIAgentVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ai_agent_versions_each_item, ListAIAgentVersionsRequest, ::Iterator(AIAgentVersionSummary))

    def list_ai_guardrails_pages(input : ListAIGuardrailsRequest) : ::Iterator(ListAIGuardrailsResponse)
      Paginators::ListAIGuardrails.new(self, input)
    end

    define_kwargs_overload(:list_ai_guardrails_pages, ListAIGuardrailsRequest, ::Iterator(ListAIGuardrailsResponse))

    def list_ai_guardrails_each_item(input : ListAIGuardrailsRequest) : ::Iterator(AIGuardrailSummary)
      list_ai_guardrails_pages(input).flat_map do |page|
        page.ai_guardrail_summaries || ::Array(AIGuardrailSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ai_guardrails_each_item, ListAIGuardrailsRequest, ::Iterator(AIGuardrailSummary))

    def list_ai_guardrail_versions_pages(input : ListAIGuardrailVersionsRequest) : ::Iterator(ListAIGuardrailVersionsResponse)
      Paginators::ListAIGuardrailVersions.new(self, input)
    end

    define_kwargs_overload(:list_ai_guardrail_versions_pages, ListAIGuardrailVersionsRequest, ::Iterator(ListAIGuardrailVersionsResponse))

    def list_ai_guardrail_versions_each_item(input : ListAIGuardrailVersionsRequest) : ::Iterator(AIGuardrailVersionSummary)
      list_ai_guardrail_versions_pages(input).flat_map do |page|
        page.ai_guardrail_version_summaries || ::Array(AIGuardrailVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ai_guardrail_versions_each_item, ListAIGuardrailVersionsRequest, ::Iterator(AIGuardrailVersionSummary))

    def list_ai_prompts_pages(input : ListAIPromptsRequest) : ::Iterator(ListAIPromptsResponse)
      Paginators::ListAIPrompts.new(self, input)
    end

    define_kwargs_overload(:list_ai_prompts_pages, ListAIPromptsRequest, ::Iterator(ListAIPromptsResponse))

    def list_ai_prompts_each_item(input : ListAIPromptsRequest) : ::Iterator(AIPromptSummary)
      list_ai_prompts_pages(input).flat_map do |page|
        page.ai_prompt_summaries || ::Array(AIPromptSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ai_prompts_each_item, ListAIPromptsRequest, ::Iterator(AIPromptSummary))

    def list_ai_prompt_versions_pages(input : ListAIPromptVersionsRequest) : ::Iterator(ListAIPromptVersionsResponse)
      Paginators::ListAIPromptVersions.new(self, input)
    end

    define_kwargs_overload(:list_ai_prompt_versions_pages, ListAIPromptVersionsRequest, ::Iterator(ListAIPromptVersionsResponse))

    def list_ai_prompt_versions_each_item(input : ListAIPromptVersionsRequest) : ::Iterator(AIPromptVersionSummary)
      list_ai_prompt_versions_pages(input).flat_map do |page|
        page.ai_prompt_version_summaries || ::Array(AIPromptVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ai_prompt_versions_each_item, ListAIPromptVersionsRequest, ::Iterator(AIPromptVersionSummary))

    def list_assistant_associations_pages(input : ListAssistantAssociationsRequest) : ::Iterator(ListAssistantAssociationsResponse)
      Paginators::ListAssistantAssociations.new(self, input)
    end

    define_kwargs_overload(:list_assistant_associations_pages, ListAssistantAssociationsRequest, ::Iterator(ListAssistantAssociationsResponse))

    def list_assistant_associations_each_item(input : ListAssistantAssociationsRequest) : ::Iterator(AssistantAssociationSummary)
      list_assistant_associations_pages(input).flat_map do |page|
        page.assistant_association_summaries || ::Array(AssistantAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assistant_associations_each_item, ListAssistantAssociationsRequest, ::Iterator(AssistantAssociationSummary))

    def list_messages_pages(input : ListMessagesRequest) : ::Iterator(ListMessagesResponse)
      Paginators::ListMessages.new(self, input)
    end

    define_kwargs_overload(:list_messages_pages, ListMessagesRequest, ::Iterator(ListMessagesResponse))

    def list_messages_each_item(input : ListMessagesRequest) : ::Iterator(MessageOutput)
      list_messages_pages(input).flat_map do |page|
        page.messages || ::Array(MessageOutput?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_messages_each_item, ListMessagesRequest, ::Iterator(MessageOutput))

    def list_spans_pages(input : ListSpansRequest) : ::Iterator(ListSpansResponse)
      Paginators::ListSpans.new(self, input)
    end

    define_kwargs_overload(:list_spans_pages, ListSpansRequest, ::Iterator(ListSpansResponse))

    def list_spans_each_item(input : ListSpansRequest) : ::Iterator(Span)
      list_spans_pages(input).flat_map do |page|
        page.spans || ::Array(Span?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_spans_each_item, ListSpansRequest, ::Iterator(Span))

    def list_knowledge_bases_pages(input : ListKnowledgeBasesRequest) : ::Iterator(ListKnowledgeBasesResponse)
      Paginators::ListKnowledgeBases.new(self, input)
    end

    define_kwargs_overload(:list_knowledge_bases_pages, ListKnowledgeBasesRequest, ::Iterator(ListKnowledgeBasesResponse))

    def list_knowledge_bases_each_item(input : ListKnowledgeBasesRequest) : ::Iterator(KnowledgeBaseSummary)
      list_knowledge_bases_pages(input).flat_map do |page|
        page.knowledge_base_summaries || ::Array(KnowledgeBaseSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_knowledge_bases_each_item, ListKnowledgeBasesRequest, ::Iterator(KnowledgeBaseSummary))

    def list_import_jobs_pages(input : ListImportJobsRequest) : ::Iterator(ListImportJobsResponse)
      Paginators::ListImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_import_jobs_pages, ListImportJobsRequest, ::Iterator(ListImportJobsResponse))

    def list_import_jobs_each_item(input : ListImportJobsRequest) : ::Iterator(ImportJobSummary)
      list_import_jobs_pages(input).flat_map do |page|
        page.import_job_summaries || ::Array(ImportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_import_jobs_each_item, ListImportJobsRequest, ::Iterator(ImportJobSummary))

    def search_content_pages(input : SearchContentRequest) : ::Iterator(SearchContentResponse)
      Paginators::SearchContent.new(self, input)
    end

    define_kwargs_overload(:search_content_pages, SearchContentRequest, ::Iterator(SearchContentResponse))

    def search_content_each_item(input : SearchContentRequest) : ::Iterator(ContentSummary)
      search_content_pages(input).flat_map do |page|
        page.content_summaries || ::Array(ContentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_content_each_item, SearchContentRequest, ::Iterator(ContentSummary))

    def search_message_templates_pages(input : SearchMessageTemplatesRequest) : ::Iterator(SearchMessageTemplatesResponse)
      Paginators::SearchMessageTemplates.new(self, input)
    end

    define_kwargs_overload(:search_message_templates_pages, SearchMessageTemplatesRequest, ::Iterator(SearchMessageTemplatesResponse))

    def search_message_templates_each_item(input : SearchMessageTemplatesRequest) : ::Iterator(MessageTemplateSearchResultData)
      search_message_templates_pages(input).flat_map do |page|
        page.results || ::Array(MessageTemplateSearchResultData?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_message_templates_each_item, SearchMessageTemplatesRequest, ::Iterator(MessageTemplateSearchResultData))

    def search_quick_responses_pages(input : SearchQuickResponsesRequest) : ::Iterator(SearchQuickResponsesResponse)
      Paginators::SearchQuickResponses.new(self, input)
    end

    define_kwargs_overload(:search_quick_responses_pages, SearchQuickResponsesRequest, ::Iterator(SearchQuickResponsesResponse))

    def search_quick_responses_each_item(input : SearchQuickResponsesRequest) : ::Iterator(QuickResponseSearchResultData)
      search_quick_responses_pages(input).flat_map do |page|
        page.results || ::Array(QuickResponseSearchResultData?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_quick_responses_each_item, SearchQuickResponsesRequest, ::Iterator(QuickResponseSearchResultData))

    def list_contents_pages(input : ListContentsRequest) : ::Iterator(ListContentsResponse)
      Paginators::ListContents.new(self, input)
    end

    define_kwargs_overload(:list_contents_pages, ListContentsRequest, ::Iterator(ListContentsResponse))

    def list_contents_each_item(input : ListContentsRequest) : ::Iterator(ContentSummary)
      list_contents_pages(input).flat_map do |page|
        page.content_summaries || ::Array(ContentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contents_each_item, ListContentsRequest, ::Iterator(ContentSummary))

    def list_content_associations_pages(input : ListContentAssociationsRequest) : ::Iterator(ListContentAssociationsResponse)
      Paginators::ListContentAssociations.new(self, input)
    end

    define_kwargs_overload(:list_content_associations_pages, ListContentAssociationsRequest, ::Iterator(ListContentAssociationsResponse))

    def list_content_associations_each_item(input : ListContentAssociationsRequest) : ::Iterator(ContentAssociationSummary)
      list_content_associations_pages(input).flat_map do |page|
        page.content_association_summaries || ::Array(ContentAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_content_associations_each_item, ListContentAssociationsRequest, ::Iterator(ContentAssociationSummary))

    def list_message_templates_pages(input : ListMessageTemplatesRequest) : ::Iterator(ListMessageTemplatesResponse)
      Paginators::ListMessageTemplates.new(self, input)
    end

    define_kwargs_overload(:list_message_templates_pages, ListMessageTemplatesRequest, ::Iterator(ListMessageTemplatesResponse))

    def list_message_templates_each_item(input : ListMessageTemplatesRequest) : ::Iterator(MessageTemplateSummary)
      list_message_templates_pages(input).flat_map do |page|
        page.message_template_summaries || ::Array(MessageTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_message_templates_each_item, ListMessageTemplatesRequest, ::Iterator(MessageTemplateSummary))

    def list_message_template_versions_pages(input : ListMessageTemplateVersionsRequest) : ::Iterator(ListMessageTemplateVersionsResponse)
      Paginators::ListMessageTemplateVersions.new(self, input)
    end

    define_kwargs_overload(:list_message_template_versions_pages, ListMessageTemplateVersionsRequest, ::Iterator(ListMessageTemplateVersionsResponse))

    def list_message_template_versions_each_item(input : ListMessageTemplateVersionsRequest) : ::Iterator(MessageTemplateVersionSummary)
      list_message_template_versions_pages(input).flat_map do |page|
        page.message_template_version_summaries || ::Array(MessageTemplateVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_message_template_versions_each_item, ListMessageTemplateVersionsRequest, ::Iterator(MessageTemplateVersionSummary))

    def list_quick_responses_pages(input : ListQuickResponsesRequest) : ::Iterator(ListQuickResponsesResponse)
      Paginators::ListQuickResponses.new(self, input)
    end

    define_kwargs_overload(:list_quick_responses_pages, ListQuickResponsesRequest, ::Iterator(ListQuickResponsesResponse))

    def list_quick_responses_each_item(input : ListQuickResponsesRequest) : ::Iterator(QuickResponseSummary)
      list_quick_responses_pages(input).flat_map do |page|
        page.quick_response_summaries || ::Array(QuickResponseSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_quick_responses_each_item, ListQuickResponsesRequest, ::Iterator(QuickResponseSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_assistant, input: CreateAssistantRequest, output: CreateAssistantResponse, kind: :request},
      {name: :get_assistant, input: GetAssistantRequest, output: GetAssistantResponse, kind: :request},
      {name: :delete_assistant, input: DeleteAssistantRequest, output: DeleteAssistantResponse, kind: :request},
      {name: :list_assistants, input: ListAssistantsRequest, output: ListAssistantsResponse, kind: :request},
      {name: :get_recommendations, input: GetRecommendationsRequest, output: GetRecommendationsResponse, kind: :request},
      {name: :list_models, input: ListModelsRequest, output: ListModelsResponse, kind: :request},
      {name: :notify_recommendations_received, input: NotifyRecommendationsReceivedRequest, output: NotifyRecommendationsReceivedResponse, kind: :request},
      {name: :put_feedback, input: PutFeedbackRequest, output: PutFeedbackResponse, kind: :request},
      {name: :query_assistant, input: QueryAssistantRequest, output: QueryAssistantResponse, kind: :request},
      {name: :register_assistant_replica_key, input: RegisterAssistantReplicaKeyRequest, output: RegisterAssistantReplicaKeyResponse, kind: :request},
      {name: :remove_assistant_ai_agent, input: RemoveAssistantAIAgentRequest, output: RemoveAssistantAIAgentResponse, kind: :request},
      {name: :retrieve, input: RetrieveRequest, output: RetrieveResponse, kind: :request},
      {name: :search_sessions, input: SearchSessionsRequest, output: SearchSessionsResponse, kind: :request},
      {name: :update_assistant_ai_agent, input: UpdateAssistantAIAgentRequest, output: UpdateAssistantAIAgentResponse, kind: :request},
      {name: :create_ai_agent, input: CreateAIAgentRequest, output: CreateAIAgentResponse, kind: :request},
      {name: :get_ai_agent, input: GetAIAgentRequest, output: GetAIAgentResponse, kind: :request},
      {name: :update_ai_agent, input: UpdateAIAgentRequest, output: UpdateAIAgentResponse, kind: :request},
      {name: :delete_ai_agent, input: DeleteAIAgentRequest, output: DeleteAIAgentResponse, kind: :request},
      {name: :list_ai_agents, input: ListAIAgentsRequest, output: ListAIAgentsResponse, kind: :request},
      {name: :create_ai_agent_version, input: CreateAIAgentVersionRequest, output: CreateAIAgentVersionResponse, kind: :request},
      {name: :delete_ai_agent_version, input: DeleteAIAgentVersionRequest, output: DeleteAIAgentVersionResponse, kind: :request},
      {name: :list_ai_agent_versions, input: ListAIAgentVersionsRequest, output: ListAIAgentVersionsResponse, kind: :request},
      {name: :create_ai_guardrail, input: CreateAIGuardrailRequest, output: CreateAIGuardrailResponse, kind: :request},
      {name: :get_ai_guardrail, input: GetAIGuardrailRequest, output: GetAIGuardrailResponse, kind: :request},
      {name: :update_ai_guardrail, input: UpdateAIGuardrailRequest, output: UpdateAIGuardrailResponse, kind: :request},
      {name: :delete_ai_guardrail, input: DeleteAIGuardrailRequest, output: DeleteAIGuardrailResponse, kind: :request},
      {name: :list_ai_guardrails, input: ListAIGuardrailsRequest, output: ListAIGuardrailsResponse, kind: :request},
      {name: :create_ai_guardrail_version, input: CreateAIGuardrailVersionRequest, output: CreateAIGuardrailVersionResponse, kind: :request},
      {name: :delete_ai_guardrail_version, input: DeleteAIGuardrailVersionRequest, output: DeleteAIGuardrailVersionResponse, kind: :request},
      {name: :list_ai_guardrail_versions, input: ListAIGuardrailVersionsRequest, output: ListAIGuardrailVersionsResponse, kind: :request},
      {name: :create_ai_prompt, input: CreateAIPromptRequest, output: CreateAIPromptResponse, kind: :request},
      {name: :get_ai_prompt, input: GetAIPromptRequest, output: GetAIPromptResponse, kind: :request},
      {name: :update_ai_prompt, input: UpdateAIPromptRequest, output: UpdateAIPromptResponse, kind: :request},
      {name: :delete_ai_prompt, input: DeleteAIPromptRequest, output: DeleteAIPromptResponse, kind: :request},
      {name: :list_ai_prompts, input: ListAIPromptsRequest, output: ListAIPromptsResponse, kind: :request},
      {name: :create_ai_prompt_version, input: CreateAIPromptVersionRequest, output: CreateAIPromptVersionResponse, kind: :request},
      {name: :delete_ai_prompt_version, input: DeleteAIPromptVersionRequest, output: DeleteAIPromptVersionResponse, kind: :request},
      {name: :list_ai_prompt_versions, input: ListAIPromptVersionsRequest, output: ListAIPromptVersionsResponse, kind: :request},
      {name: :create_assistant_association, input: CreateAssistantAssociationRequest, output: CreateAssistantAssociationResponse, kind: :request},
      {name: :get_assistant_association, input: GetAssistantAssociationRequest, output: GetAssistantAssociationResponse, kind: :request},
      {name: :delete_assistant_association, input: DeleteAssistantAssociationRequest, output: DeleteAssistantAssociationResponse, kind: :request},
      {name: :list_assistant_associations, input: ListAssistantAssociationsRequest, output: ListAssistantAssociationsResponse, kind: :request},
      {name: :create_session, input: CreateSessionRequest, output: CreateSessionResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :update_session, input: UpdateSessionRequest, output: UpdateSessionResponse, kind: :request},
      {name: :get_next_message, input: GetNextMessageRequest, output: GetNextMessageResponse, kind: :request},
      {name: :list_messages, input: ListMessagesRequest, output: ListMessagesResponse, kind: :request},
      {name: :list_spans, input: ListSpansRequest, output: ListSpansResponse, kind: :request},
      {name: :send_message, input: SendMessageRequest, output: SendMessageResponse, kind: :request},
      {name: :update_session_data, input: UpdateSessionDataRequest, output: UpdateSessionDataResponse, kind: :request},
      {name: :create_knowledge_base, input: CreateKnowledgeBaseRequest, output: CreateKnowledgeBaseResponse, kind: :request},
      {name: :get_knowledge_base, input: GetKnowledgeBaseRequest, output: GetKnowledgeBaseResponse, kind: :request},
      {name: :delete_knowledge_base, input: DeleteKnowledgeBaseRequest, output: DeleteKnowledgeBaseResponse, kind: :request},
      {name: :list_knowledge_bases, input: ListKnowledgeBasesRequest, output: ListKnowledgeBasesResponse, kind: :request},
      {name: :delete_import_job, input: DeleteImportJobRequest, output: DeleteImportJobResponse, kind: :request},
      {name: :get_import_job, input: GetImportJobRequest, output: GetImportJobResponse, kind: :request},
      {name: :list_import_jobs, input: ListImportJobsRequest, output: ListImportJobsResponse, kind: :request},
      {name: :register_knowledge_base_replica_key, input: RegisterKnowledgeBaseReplicaKeyRequest, output: RegisterKnowledgeBaseReplicaKeyResponse, kind: :request},
      {name: :remove_knowledge_base_template_uri, input: RemoveKnowledgeBaseTemplateUriRequest, output: RemoveKnowledgeBaseTemplateUriResponse, kind: :request},
      {name: :search_content, input: SearchContentRequest, output: SearchContentResponse, kind: :request},
      {name: :search_message_templates, input: SearchMessageTemplatesRequest, output: SearchMessageTemplatesResponse, kind: :request},
      {name: :search_quick_responses, input: SearchQuickResponsesRequest, output: SearchQuickResponsesResponse, kind: :request},
      {name: :start_content_upload, input: StartContentUploadRequest, output: StartContentUploadResponse, kind: :request},
      {name: :start_import_job, input: StartImportJobRequest, output: StartImportJobResponse, kind: :request},
      {name: :update_knowledge_base_template_uri, input: UpdateKnowledgeBaseTemplateUriRequest, output: UpdateKnowledgeBaseTemplateUriResponse, kind: :request},
      {name: :create_content, input: CreateContentRequest, output: CreateContentResponse, kind: :request},
      {name: :get_content, input: GetContentRequest, output: GetContentResponse, kind: :request},
      {name: :update_content, input: UpdateContentRequest, output: UpdateContentResponse, kind: :request},
      {name: :delete_content, input: DeleteContentRequest, output: DeleteContentResponse, kind: :request},
      {name: :list_contents, input: ListContentsRequest, output: ListContentsResponse, kind: :request},
      {name: :get_content_summary, input: GetContentSummaryRequest, output: GetContentSummaryResponse, kind: :request},
      {name: :create_content_association, input: CreateContentAssociationRequest, output: CreateContentAssociationResponse, kind: :request},
      {name: :get_content_association, input: GetContentAssociationRequest, output: GetContentAssociationResponse, kind: :request},
      {name: :delete_content_association, input: DeleteContentAssociationRequest, output: DeleteContentAssociationResponse, kind: :request},
      {name: :list_content_associations, input: ListContentAssociationsRequest, output: ListContentAssociationsResponse, kind: :request},
      {name: :create_message_template, input: CreateMessageTemplateRequest, output: CreateMessageTemplateResponse, kind: :request},
      {name: :get_message_template, input: GetMessageTemplateRequest, output: GetMessageTemplateResponse, kind: :request},
      {name: :update_message_template, input: UpdateMessageTemplateRequest, output: UpdateMessageTemplateResponse, kind: :request},
      {name: :delete_message_template, input: DeleteMessageTemplateRequest, output: DeleteMessageTemplateResponse, kind: :request},
      {name: :list_message_templates, input: ListMessageTemplatesRequest, output: ListMessageTemplatesResponse, kind: :request},
      {name: :activate_message_template, input: ActivateMessageTemplateRequest, output: ActivateMessageTemplateResponse, kind: :request},
      {name: :create_message_template_attachment, input: CreateMessageTemplateAttachmentRequest, output: CreateMessageTemplateAttachmentResponse, kind: :request},
      {name: :create_message_template_version, input: CreateMessageTemplateVersionRequest, output: CreateMessageTemplateVersionResponse, kind: :request},
      {name: :deactivate_message_template, input: DeactivateMessageTemplateRequest, output: DeactivateMessageTemplateResponse, kind: :request},
      {name: :delete_message_template_attachment, input: DeleteMessageTemplateAttachmentRequest, output: DeleteMessageTemplateAttachmentResponse, kind: :request},
      {name: :list_message_template_versions, input: ListMessageTemplateVersionsRequest, output: ListMessageTemplateVersionsResponse, kind: :request},
      {name: :render_message_template, input: RenderMessageTemplateRequest, output: RenderMessageTemplateResponse, kind: :request},
      {name: :update_message_template_metadata, input: UpdateMessageTemplateMetadataRequest, output: UpdateMessageTemplateMetadataResponse, kind: :request},
      {name: :create_quick_response, input: CreateQuickResponseRequest, output: CreateQuickResponseResponse, kind: :request},
      {name: :get_quick_response, input: GetQuickResponseRequest, output: GetQuickResponseResponse, kind: :request},
      {name: :update_quick_response, input: UpdateQuickResponseRequest, output: UpdateQuickResponseResponse, kind: :request},
      {name: :delete_quick_response, input: DeleteQuickResponseRequest, output: DeleteQuickResponseResponse, kind: :request},
      {name: :list_quick_responses, input: ListQuickResponsesRequest, output: ListQuickResponsesResponse, kind: :request},
    }
  end
end
