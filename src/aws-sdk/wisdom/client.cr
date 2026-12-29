require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Wisdom
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "wisdom", sdk_id: "Wisdom")
    end

    private RETRYABLE_ERRORS_QUERYASSISTANT       = ::Set(::String){"RequestTimeoutException"}
    private RETRYABLE_ERRORS_SEARCHQUICKRESPONSES = ::Set(::String){"RequestTimeoutException"}
    # Lists the tags for the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Wisdom::ListTagsForResourceRequest, ::AWS::Wisdom::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [ResourceNotFoundException]

    # Adds the specified tags to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::Wisdom::TagResourceRequest, ::AWS::Wisdom::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, TooManyTagsException]

    # Removes the specified tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Wisdom::UntagResourceRequest, ::AWS::Wisdom::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [ResourceNotFoundException]

    # Creates an Amazon Connect Wisdom assistant.
    rest_operation create_assistant, "CreateAssistant", ::AWS::Wisdom::CreateAssistantRequest, ::AWS::Wisdom::CreateAssistantResponse, "POST", "/assistants",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Retrieves information about an assistant.
    rest_operation get_assistant, "GetAssistant", ::AWS::Wisdom::GetAssistantRequest, ::AWS::Wisdom::GetAssistantResponse, "GET", "/assistants/{assistantId}", path_shape: "GetAssistantRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Deletes an assistant.
    rest_operation delete_assistant, "DeleteAssistant", ::AWS::Wisdom::DeleteAssistantRequest, ::AWS::Wisdom::DeleteAssistantResponse, "DELETE", "/assistants/{assistantId}", path_shape: "DeleteAssistantRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Lists information about assistants.
    rest_operation list_assistants, "ListAssistants", ::AWS::Wisdom::ListAssistantsRequest, ::AWS::Wisdom::ListAssistantsResponse, "GET", "/assistants",
      errors: [AccessDeniedException, ValidationException]

    # **Deprecated.** GetRecommendations API will be discontinued starting
    # June 1, 2024. To receive generative responses after March 1, 2024 you
    # will need to create a new Assistant in the Connect console and
    # integrate the Amazon Q in Connect JavaScript library
    # (amazon-q-connectjs) into your applications.
    #
    # Retrieves recommendations for the specified session. To avoid
    # retrieving the same recommendations in subsequent calls, use
    # [NotifyRecommendationsReceived](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_NotifyRecommendationsReceived.html).
    # This API supports long-polling behavior with the `waitTimeSeconds`
    # parameter. Short poll is the default behavior and only returns
    # recommendations already available. To perform a manual query against
    # an assistant, use
    # [QueryAssistant](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_QueryAssistant.html).
    @[Deprecated("GetRecommendations API will be discontinued starting June 1, 2024. To receive generative responses after March 1, 2024 you will need to create a new Assistant in the Connect console and integrate the Amazon Q in Connect JavaScript library (amazon-q-connectjs) into your applications.")]
    rest_operation get_recommendations, "GetRecommendations", ::AWS::Wisdom::GetRecommendationsRequest, ::AWS::Wisdom::GetRecommendationsResponse, "GET", "/assistants/{assistantId}/sessions/{sessionId}/recommendations", path_shape: "GetRecommendationsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Removes the specified recommendations from the specified assistant's
    # queue of newly available recommendations. You can use this API in
    # conjunction with
    # [GetRecommendations](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_GetRecommendations.html)
    # and a `waitTimeSeconds` input for long-polling behavior and avoiding
    # duplicate recommendations.
    rest_operation notify_recommendations_received, "NotifyRecommendationsReceived", ::AWS::Wisdom::NotifyRecommendationsReceivedRequest, ::AWS::Wisdom::NotifyRecommendationsReceivedResponse, "POST", "/assistants/{assistantId}/sessions/{sessionId}/recommendations/notify", path_shape: "NotifyRecommendationsReceivedRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # **Deprecated.** QueryAssistant API will be discontinued starting June
    # 1, 2024. To receive generative responses after March 1, 2024 you will
    # need to create a new Assistant in the Connect console and integrate
    # the Amazon Q in Connect JavaScript library (amazon-q-connectjs) into
    # your applications.
    #
    # Performs a manual search against the specified assistant. To retrieve
    # recommendations for an assistant, use
    # [GetRecommendations](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_GetRecommendations.html).
    @[Deprecated("QueryAssistant API will be discontinued starting June 1, 2024. To receive generative responses after March 1, 2024 you will need to create a new Assistant in the Connect console and integrate the Amazon Q in Connect JavaScript library (amazon-q-connectjs) into your applications.")]
    rest_operation query_assistant, "QueryAssistant", ::AWS::Wisdom::QueryAssistantRequest, ::AWS::Wisdom::QueryAssistantResponse, "POST", "/assistants/{assistantId}/query", path_shape: "QueryAssistantRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, RequestTimeoutException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_QUERYASSISTANT}

    # Searches for sessions.
    rest_operation search_sessions, "SearchSessions", ::AWS::Wisdom::SearchSessionsRequest, ::AWS::Wisdom::SearchSessionsResponse, "POST", "/assistants/{assistantId}/searchSessions", path_shape: "SearchSessionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Creates an association between an Amazon Connect Wisdom assistant and
    # another resource. Currently, the only supported association is with a
    # knowledge base. An assistant can have only a single association.
    rest_operation create_assistant_association, "CreateAssistantAssociation", ::AWS::Wisdom::CreateAssistantAssociationRequest, ::AWS::Wisdom::CreateAssistantAssociationResponse, "POST", "/assistants/{assistantId}/associations", path_shape: "CreateAssistantAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Retrieves information about an assistant association.
    rest_operation get_assistant_association, "GetAssistantAssociation", ::AWS::Wisdom::GetAssistantAssociationRequest, ::AWS::Wisdom::GetAssistantAssociationResponse, "GET", "/assistants/{assistantId}/associations/{assistantAssociationId}", path_shape: "GetAssistantAssociationRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Deletes an assistant association.
    rest_operation delete_assistant_association, "DeleteAssistantAssociation", ::AWS::Wisdom::DeleteAssistantAssociationRequest, ::AWS::Wisdom::DeleteAssistantAssociationResponse, "DELETE", "/assistants/{assistantId}/associations/{assistantAssociationId}", path_shape: "DeleteAssistantAssociationRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Lists information about assistant associations.
    rest_operation list_assistant_associations, "ListAssistantAssociations", ::AWS::Wisdom::ListAssistantAssociationsRequest, ::AWS::Wisdom::ListAssistantAssociationsResponse, "GET", "/assistants/{assistantId}/associations", path_shape: "ListAssistantAssociationsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Creates a session. A session is a contextual container used for
    # generating recommendations. Amazon Connect creates a new Wisdom
    # session for each contact on which Wisdom is enabled.
    rest_operation create_session, "CreateSession", ::AWS::Wisdom::CreateSessionRequest, ::AWS::Wisdom::CreateSessionResponse, "POST", "/assistants/{assistantId}/sessions", path_shape: "CreateSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Retrieves information for a specified session.
    rest_operation get_session, "GetSession", ::AWS::Wisdom::GetSessionRequest, ::AWS::Wisdom::GetSessionResponse, "GET", "/assistants/{assistantId}/sessions/{sessionId}", path_shape: "GetSessionRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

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
    #   [DeleteKnowledgeBase](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_DeleteKnowledgeBase.html).
    # - Call
    #   [DeleteDataIntegration](https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_DeleteDataIntegration.html).
    # - Call
    #   [CreateDataIntegration](https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html)
    #   to recreate the DataIntegration or a create different one.
    # - Call CreateKnowledgeBase.
    rest_operation create_knowledge_base, "CreateKnowledgeBase", ::AWS::Wisdom::CreateKnowledgeBaseRequest, ::AWS::Wisdom::CreateKnowledgeBaseResponse, "POST", "/knowledgeBases",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Retrieves information about the knowledge base.
    rest_operation get_knowledge_base, "GetKnowledgeBase", ::AWS::Wisdom::GetKnowledgeBaseRequest, ::AWS::Wisdom::GetKnowledgeBaseResponse, "GET", "/knowledgeBases/{knowledgeBaseId}", path_shape: "GetKnowledgeBaseRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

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
    rest_operation delete_knowledge_base, "DeleteKnowledgeBase", ::AWS::Wisdom::DeleteKnowledgeBaseRequest, ::AWS::Wisdom::DeleteKnowledgeBaseResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}", path_shape: "DeleteKnowledgeBaseRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ValidationException]

    # Lists the knowledge bases.
    rest_operation list_knowledge_bases, "ListKnowledgeBases", ::AWS::Wisdom::ListKnowledgeBasesRequest, ::AWS::Wisdom::ListKnowledgeBasesResponse, "GET", "/knowledgeBases",
      errors: [AccessDeniedException, ValidationException]

    # Deletes the quick response import job.
    rest_operation delete_import_job, "DeleteImportJob", ::AWS::Wisdom::DeleteImportJobRequest, ::AWS::Wisdom::DeleteImportJobResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}/importJobs/{importJobId}", path_shape: "DeleteImportJobRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ValidationException]

    # Retrieves the started import job.
    rest_operation get_import_job, "GetImportJob", ::AWS::Wisdom::GetImportJobRequest, ::AWS::Wisdom::GetImportJobResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/importJobs/{importJobId}", path_shape: "GetImportJobRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists information about import jobs.
    rest_operation list_import_jobs, "ListImportJobs", ::AWS::Wisdom::ListImportJobsRequest, ::AWS::Wisdom::ListImportJobsResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/importJobs", path_shape: "ListImportJobsRequest",
      errors: [AccessDeniedException, ValidationException]

    # Removes a URI template from a knowledge base.
    rest_operation remove_knowledge_base_template_uri, "RemoveKnowledgeBaseTemplateUri", ::AWS::Wisdom::RemoveKnowledgeBaseTemplateUriRequest, ::AWS::Wisdom::RemoveKnowledgeBaseTemplateUriResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}/templateUri", path_shape: "RemoveKnowledgeBaseTemplateUriRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Searches for content in a specified knowledge base. Can be used to get
    # a specific content resource by its name.
    rest_operation search_content, "SearchContent", ::AWS::Wisdom::SearchContentRequest, ::AWS::Wisdom::SearchContentResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/search", path_shape: "SearchContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Searches existing Wisdom quick responses in a Wisdom knowledge base.
    rest_operation search_quick_responses, "SearchQuickResponses", ::AWS::Wisdom::SearchQuickResponsesRequest, ::AWS::Wisdom::SearchQuickResponsesResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/search/quickResponses", path_shape: "SearchQuickResponsesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, RequestTimeoutException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHQUICKRESPONSES}

    # Get a URL to upload content to a knowledge base. To upload content,
    # first make a PUT request to the returned URL with your file, making
    # sure to include the required headers. Then use
    # [CreateContent](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_CreateContent.html)
    # to finalize the content creation process or
    # [UpdateContent](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_UpdateContent.html)
    # to modify an existing resource. You can only upload content to a
    # knowledge base of type CUSTOM.
    rest_operation start_content_upload, "StartContentUpload", ::AWS::Wisdom::StartContentUploadRequest, ::AWS::Wisdom::StartContentUploadResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/upload", path_shape: "StartContentUploadRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Start an asynchronous job to import Wisdom resources from an uploaded
    # source file. Before calling this API, use
    # [StartContentUpload](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_StartContentUpload.html)
    # to upload an asset that contains the resource data.
    #
    # - For importing Wisdom quick responses, you need to upload a csv file
    #   including the quick responses. For information about how to format
    #   the csv file for importing quick responses, see [Import quick
    #   responses](https://docs.aws.amazon.com/console/connect/quick-responses/add-data).
    rest_operation start_import_job, "StartImportJob", ::AWS::Wisdom::StartImportJobRequest, ::AWS::Wisdom::StartImportJobResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/importJobs", path_shape: "StartImportJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Updates the template URI of a knowledge base. This is only supported
    # for knowledge bases of type EXTERNAL. Include a single variable in
    # `${variable}` format; this interpolated by Wisdom using ingested
    # content. For example, if you ingest a Salesforce article, it has an
    # `Id` value, and you can set the template URI to
    # `https://myInstanceName.lightning.force.com/lightning/r/Knowledge__kav/*${Id}*/view`.
    rest_operation update_knowledge_base_template_uri, "UpdateKnowledgeBaseTemplateUri", ::AWS::Wisdom::UpdateKnowledgeBaseTemplateUriRequest, ::AWS::Wisdom::UpdateKnowledgeBaseTemplateUriResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/templateUri", path_shape: "UpdateKnowledgeBaseTemplateUriRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Creates Wisdom content. Before to calling this API, use
    # [StartContentUpload](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_StartContentUpload.html)
    # to upload an asset.
    rest_operation create_content, "CreateContent", ::AWS::Wisdom::CreateContentRequest, ::AWS::Wisdom::CreateContentResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/contents", path_shape: "CreateContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves content, including a pre-signed URL to download the content.
    rest_operation get_content, "GetContent", ::AWS::Wisdom::GetContentRequest, ::AWS::Wisdom::GetContentResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/contents/{contentId}", path_shape: "GetContentRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates information about the content.
    rest_operation update_content, "UpdateContent", ::AWS::Wisdom::UpdateContentRequest, ::AWS::Wisdom::UpdateContentResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/contents/{contentId}", path_shape: "UpdateContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PreconditionFailedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes the content.
    rest_operation delete_content, "DeleteContent", ::AWS::Wisdom::DeleteContentRequest, ::AWS::Wisdom::DeleteContentResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}/contents/{contentId}", path_shape: "DeleteContentRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Lists the content.
    rest_operation list_contents, "ListContents", ::AWS::Wisdom::ListContentsRequest, ::AWS::Wisdom::ListContentsResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/contents", path_shape: "ListContentsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Retrieves summary information about the content.
    rest_operation get_content_summary, "GetContentSummary", ::AWS::Wisdom::GetContentSummaryRequest, ::AWS::Wisdom::GetContentSummaryResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/contents/{contentId}/summary", path_shape: "GetContentSummaryRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Creates a Wisdom quick response.
    rest_operation create_quick_response, "CreateQuickResponse", ::AWS::Wisdom::CreateQuickResponseRequest, ::AWS::Wisdom::CreateQuickResponseResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/quickResponses", path_shape: "CreateQuickResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves the quick response.
    rest_operation get_quick_response, "GetQuickResponse", ::AWS::Wisdom::GetQuickResponseRequest, ::AWS::Wisdom::GetQuickResponseResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/quickResponses/{quickResponseId}", path_shape: "GetQuickResponseRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing Wisdom quick response.
    rest_operation update_quick_response, "UpdateQuickResponse", ::AWS::Wisdom::UpdateQuickResponseRequest, ::AWS::Wisdom::UpdateQuickResponseResponse, "POST", "/knowledgeBases/{knowledgeBaseId}/quickResponses/{quickResponseId}", path_shape: "UpdateQuickResponseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PreconditionFailedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a quick response.
    rest_operation delete_quick_response, "DeleteQuickResponse", ::AWS::Wisdom::DeleteQuickResponseRequest, ::AWS::Wisdom::DeleteQuickResponseResponse, "DELETE", "/knowledgeBases/{knowledgeBaseId}/quickResponses/{quickResponseId}", path_shape: "DeleteQuickResponseRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Lists information about quick response.
    rest_operation list_quick_responses, "ListQuickResponses", ::AWS::Wisdom::ListQuickResponsesRequest, ::AWS::Wisdom::ListQuickResponsesResponse, "GET", "/knowledgeBases/{knowledgeBaseId}/quickResponses", path_shape: "ListQuickResponsesRequest",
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
      {name: :notify_recommendations_received, input: NotifyRecommendationsReceivedRequest, output: NotifyRecommendationsReceivedResponse, kind: :request},
      {name: :query_assistant, input: QueryAssistantRequest, output: QueryAssistantResponse, kind: :request},
      {name: :search_sessions, input: SearchSessionsRequest, output: SearchSessionsResponse, kind: :request},
      {name: :create_assistant_association, input: CreateAssistantAssociationRequest, output: CreateAssistantAssociationResponse, kind: :request},
      {name: :get_assistant_association, input: GetAssistantAssociationRequest, output: GetAssistantAssociationResponse, kind: :request},
      {name: :delete_assistant_association, input: DeleteAssistantAssociationRequest, output: DeleteAssistantAssociationResponse, kind: :request},
      {name: :list_assistant_associations, input: ListAssistantAssociationsRequest, output: ListAssistantAssociationsResponse, kind: :request},
      {name: :create_session, input: CreateSessionRequest, output: CreateSessionResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :create_knowledge_base, input: CreateKnowledgeBaseRequest, output: CreateKnowledgeBaseResponse, kind: :request},
      {name: :get_knowledge_base, input: GetKnowledgeBaseRequest, output: GetKnowledgeBaseResponse, kind: :request},
      {name: :delete_knowledge_base, input: DeleteKnowledgeBaseRequest, output: DeleteKnowledgeBaseResponse, kind: :request},
      {name: :list_knowledge_bases, input: ListKnowledgeBasesRequest, output: ListKnowledgeBasesResponse, kind: :request},
      {name: :delete_import_job, input: DeleteImportJobRequest, output: DeleteImportJobResponse, kind: :request},
      {name: :get_import_job, input: GetImportJobRequest, output: GetImportJobResponse, kind: :request},
      {name: :list_import_jobs, input: ListImportJobsRequest, output: ListImportJobsResponse, kind: :request},
      {name: :remove_knowledge_base_template_uri, input: RemoveKnowledgeBaseTemplateUriRequest, output: RemoveKnowledgeBaseTemplateUriResponse, kind: :request},
      {name: :search_content, input: SearchContentRequest, output: SearchContentResponse, kind: :request},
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
      {name: :create_quick_response, input: CreateQuickResponseRequest, output: CreateQuickResponseResponse, kind: :request},
      {name: :get_quick_response, input: GetQuickResponseRequest, output: GetQuickResponseResponse, kind: :request},
      {name: :update_quick_response, input: UpdateQuickResponseRequest, output: UpdateQuickResponseResponse, kind: :request},
      {name: :delete_quick_response, input: DeleteQuickResponseRequest, output: DeleteQuickResponseResponse, kind: :request},
      {name: :list_quick_responses, input: ListQuickResponsesRequest, output: ListQuickResponsesResponse, kind: :request},
    }
  end
end
