require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::QBusiness
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "qbusiness", sdk_id: "QBusiness")
    end

    # Adds or updates a permission policy for a Amazon Q Business
    # application, allowing cross-account access for an ISV. This operation
    # creates a new policy statement for the specified Amazon Q Business
    # application. The policy statement defines the IAM actions that the ISV
    # is allowed to perform on the Amazon Q Business application's
    # resources.
    rest_operation associate_permission, "AssociatePermission", ::AWS::QBusiness::AssociatePermissionRequest, ::AWS::QBusiness::AssociatePermissionResponse, "POST", "/applications/{applicationId}/policy", path_shape: "AssociatePermissionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Asynchronously deletes one or more documents added using the
    # `BatchPutDocument` API from an Amazon Q Business index.
    #
    # You can see the progress of the deletion, and any error messages
    # related to the process, by using CloudWatch.
    rest_operation batch_delete_document, "BatchDeleteDocument", ::AWS::QBusiness::BatchDeleteDocumentRequest, ::AWS::QBusiness::BatchDeleteDocumentResponse, "POST", "/applications/{applicationId}/indices/{indexId}/documents/delete", path_shape: "BatchDeleteDocumentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds one or more documents to an Amazon Q Business index.
    #
    # You use this API to:
    #
    # - ingest your structured and unstructured documents and documents
    #   stored in an Amazon S3 bucket into an Amazon Q Business index.
    # - add custom attributes to documents in an Amazon Q Business index.
    # - attach an access control list to the documents added to an Amazon Q
    #   Business index.
    #
    # You can see the progress of the deletion, and any error messages
    # related to the process, by using CloudWatch.
    rest_operation batch_put_document, "BatchPutDocument", ::AWS::QBusiness::BatchPutDocumentRequest, ::AWS::QBusiness::BatchPutDocumentResponse, "POST", "/applications/{applicationId}/indices/{indexId}/documents", path_shape: "BatchPutDocumentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Unsubscribes a user or a group from their pricing tier in an Amazon Q
    # Business application. An unsubscribed user or group loses all Amazon Q
    # Business feature access at the start of next month.
    rest_operation cancel_subscription, "CancelSubscription", ::AWS::QBusiness::CancelSubscriptionRequest, ::AWS::QBusiness::CancelSubscriptionResponse, "DELETE", "/applications/{applicationId}/subscriptions/{subscriptionId}", path_shape: "CancelSubscriptionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts or continues a non-streaming Amazon Q Business conversation.
    rest_operation chat_sync, "ChatSync", ::AWS::QBusiness::ChatSyncRequest, ::AWS::QBusiness::ChatSyncResponse, "POST", "/applications/{applicationId}/conversations?sync", path_shape: "ChatSyncInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ExternalResourceException, InternalServerException, LicenseNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Verifies if a user has access permissions for a specified document and
    # returns the actual ACL attached to the document. Resolves user access
    # on the document via user aliases and groups when verifying user
    # access.
    rest_operation check_document_access, "CheckDocumentAccess", ::AWS::QBusiness::CheckDocumentAccessRequest, ::AWS::QBusiness::CheckDocumentAccessResponse, "GET", "/applications/{applicationId}/index/{indexId}/users/{userId}/documents/{documentId}/check-document-access", path_shape: "CheckDocumentAccessRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a unique URL for anonymous Amazon Q Business web experience.
    # This URL can only be used once and must be used within 5 minutes after
    # it's generated.
    rest_operation create_anonymous_web_experience_url, "CreateAnonymousWebExperienceUrl", ::AWS::QBusiness::CreateAnonymousWebExperienceUrlRequest, ::AWS::QBusiness::CreateAnonymousWebExperienceUrlResponse, "POST", "/applications/{applicationId}/experiences/{webExperienceId}/anonymous-url", path_shape: "CreateAnonymousWebExperienceUrlRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a new chat response configuration for an Amazon Q Business
    # application. This operation establishes a set of parameters that
    # define how the system generates and formats responses to user queries
    # in chat interactions.
    rest_operation create_chat_response_configuration, "CreateChatResponseConfiguration", ::AWS::QBusiness::CreateChatResponseConfigurationRequest, ::AWS::QBusiness::CreateChatResponseConfigurationResponse, "POST", "/applications/{applicationId}/chatresponseconfigurations", path_shape: "CreateChatResponseConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Subscribes an IAM Identity Center user or a group to a pricing tier
    # for an Amazon Q Business application.
    #
    # Amazon Q Business offers two subscription tiers: `Q_LITE` and
    # `Q_BUSINESS`. Subscription tier determines feature access for the
    # user. For more information on subscriptions and pricing tiers, see
    # [Amazon Q Business
    # pricing](https://aws.amazon.com/q/business/pricing/).
    #
    # **Note:**
    #
    # For an example IAM role policy for assigning subscriptions, see [Set
    # up required
    # permissions](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/setting-up.html#permissions)
    # in the Amazon Q Business User Guide.
    rest_operation create_subscription, "CreateSubscription", ::AWS::QBusiness::CreateSubscriptionRequest, ::AWS::QBusiness::CreateSubscriptionResponse, "POST", "/applications/{applicationId}/subscriptions", path_shape: "CreateSubscriptionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a universally unique identifier (UUID) mapped to a list of
    # local user ids within an application.
    rest_operation create_user, "CreateUser", ::AWS::QBusiness::CreateUserRequest, ::AWS::QBusiness::CreateUserResponse, "POST", "/applications/{applicationId}/users", path_shape: "CreateUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes an attachment associated with a specific Amazon Q Business
    # conversation.
    rest_operation delete_attachment, "DeleteAttachment", ::AWS::QBusiness::DeleteAttachmentRequest, ::AWS::QBusiness::DeleteAttachmentResponse, "DELETE", "/applications/{applicationId}/conversations/{conversationId}/attachments/{attachmentId}", path_shape: "DeleteAttachmentRequest",
      errors: [AccessDeniedException, InternalServerException, LicenseNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes chat controls configured for an existing Amazon Q Business
    # application.
    rest_operation delete_chat_controls_configuration, "DeleteChatControlsConfiguration", ::AWS::QBusiness::DeleteChatControlsConfigurationRequest, ::AWS::QBusiness::DeleteChatControlsConfigurationResponse, "DELETE", "/applications/{applicationId}/chatcontrols", path_shape: "DeleteChatControlsConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a specified chat response configuration from an Amazon Q
    # Business application.
    rest_operation delete_chat_response_configuration, "DeleteChatResponseConfiguration", ::AWS::QBusiness::DeleteChatResponseConfigurationRequest, ::AWS::QBusiness::DeleteChatResponseConfigurationResponse, "DELETE", "/applications/{applicationId}/chatresponseconfigurations/{chatResponseConfigurationId}", path_shape: "DeleteChatResponseConfigurationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an Amazon Q Business web experience conversation.
    rest_operation delete_conversation, "DeleteConversation", ::AWS::QBusiness::DeleteConversationRequest, ::AWS::QBusiness::DeleteConversationResponse, "DELETE", "/applications/{applicationId}/conversations/{conversationId}", path_shape: "DeleteConversationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, LicenseNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a group so that all users and sub groups that belong to the
    # group can no longer access documents only available to that group. For
    # example, after deleting the group "Summer Interns", all interns who
    # belonged to that group no longer see intern-only documents in their
    # chat results.
    #
    # If you want to delete, update, or replace users or sub groups of a
    # group, you need to use the `PutGroup` operation. For example, if a
    # user in the group "Engineering" leaves the engineering team and
    # another user takes their place, you provide an updated list of users
    # or sub groups that belong to the "Engineering" group when calling
    # `PutGroup`.
    rest_operation delete_group, "DeleteGroup", ::AWS::QBusiness::DeleteGroupRequest, ::AWS::QBusiness::DeleteGroupResponse, "DELETE", "/applications/{applicationId}/indices/{indexId}/groups/{groupName}", path_shape: "DeleteGroupRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a user by email id.
    rest_operation delete_user, "DeleteUser", ::AWS::QBusiness::DeleteUserRequest, ::AWS::QBusiness::DeleteUserResponse, "DELETE", "/applications/{applicationId}/users/{userId}", path_shape: "DeleteUserRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes a permission policy from a Amazon Q Business application,
    # revoking the cross-account access that was previously granted to an
    # ISV. This operation deletes the specified policy statement from the
    # application's permission policy.
    rest_operation disassociate_permission, "DisassociatePermission", ::AWS::QBusiness::DisassociatePermissionRequest, ::AWS::QBusiness::DisassociatePermissionResponse, "DELETE", "/applications/{applicationId}/policy/{statementId}", path_shape: "DisassociatePermissionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about chat controls configured for an existing Amazon
    # Q Business application.
    rest_operation get_chat_controls_configuration, "GetChatControlsConfiguration", ::AWS::QBusiness::GetChatControlsConfigurationRequest, ::AWS::QBusiness::GetChatControlsConfigurationResponse, "GET", "/applications/{applicationId}/chatcontrols", path_shape: "GetChatControlsConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves detailed information about a specific chat response
    # configuration from an Amazon Q Business application. This operation
    # returns the complete configuration settings and metadata.
    rest_operation get_chat_response_configuration, "GetChatResponseConfiguration", ::AWS::QBusiness::GetChatResponseConfigurationRequest, ::AWS::QBusiness::GetChatResponseConfigurationResponse, "GET", "/applications/{applicationId}/chatresponseconfigurations/{chatResponseConfigurationId}", path_shape: "GetChatResponseConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the content of a document that was ingested into Amazon Q
    # Business. This API validates user authorization against document ACLs
    # before returning a pre-signed URL for secure document access. You can
    # download or view source documents referenced in chat responses through
    # the URL.
    rest_operation get_document_content, "GetDocumentContent", ::AWS::QBusiness::GetDocumentContentRequest, ::AWS::QBusiness::GetDocumentContentResponse, "GET", "/applications/{applicationId}/index/{indexId}/documents/{documentId}/content", path_shape: "GetDocumentContentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes a group by group name.
    rest_operation get_group, "GetGroup", ::AWS::QBusiness::GetGroupRequest, ::AWS::QBusiness::GetGroupResponse, "GET", "/applications/{applicationId}/indices/{indexId}/groups/{groupName}", path_shape: "GetGroupRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the image bytes corresponding to a media object. If you have
    # implemented your own application with the Chat and ChatSync APIs, and
    # have enabled content extraction from visual data in Amazon Q Business,
    # you use the GetMedia API operation to download the images so you can
    # show them in your UI with responses.
    #
    # For more information, see [Extracting semantic meaning from images and
    # visuals](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/extracting-meaning-from-images.html).
    rest_operation get_media, "GetMedia", ::AWS::QBusiness::GetMediaRequest, ::AWS::QBusiness::GetMediaResponse, "GET", "/applications/{applicationId}/conversations/{conversationId}/messages/{messageId}/media/{mediaId}", path_shape: "GetMediaRequest",
      errors: [AccessDeniedException, InternalServerException, LicenseNotFoundException, MediaTooLargeException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the current permission policy for a Amazon Q Business
    # application. The policy is returned as a JSON-formatted string and
    # defines the IAM actions that are allowed or denied for the
    # application's resources.
    rest_operation get_policy, "GetPolicy", ::AWS::QBusiness::GetPolicyRequest, ::AWS::QBusiness::GetPolicyResponse, "GET", "/applications/{applicationId}/policy", path_shape: "GetPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes the universally unique identifier (UUID) associated with a
    # local user in a data source.
    rest_operation get_user, "GetUser", ::AWS::QBusiness::GetUserRequest, ::AWS::QBusiness::GetUserResponse, "GET", "/applications/{applicationId}/users/{userId}", path_shape: "GetUserRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a list of attachments associated with an Amazon Q Business web
    # experience or a list of attachements associated with a specific Amazon
    # Q Business conversation.
    rest_operation list_attachments, "ListAttachments", ::AWS::QBusiness::ListAttachmentsRequest, ::AWS::QBusiness::ListAttachmentsResponse, "GET", "/applications/{applicationId}/attachments", path_shape: "ListAttachmentsRequest",
      errors: [AccessDeniedException, InternalServerException, LicenseNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of all chat response configurations available in a
    # specified Amazon Q Business application. This operation returns
    # summary information about each configuration to help administrators
    # manage and select appropriate response settings.
    rest_operation list_chat_response_configurations, "ListChatResponseConfigurations", ::AWS::QBusiness::ListChatResponseConfigurationsRequest, ::AWS::QBusiness::ListChatResponseConfigurationsResponse, "GET", "/applications/{applicationId}/chatresponseconfigurations", path_shape: "ListChatResponseConfigurationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists one or more Amazon Q Business conversations.
    rest_operation list_conversations, "ListConversations", ::AWS::QBusiness::ListConversationsRequest, ::AWS::QBusiness::ListConversationsResponse, "GET", "/applications/{applicationId}/conversations", path_shape: "ListConversationsRequest",
      errors: [AccessDeniedException, InternalServerException, LicenseNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get information about an Amazon Q Business data source connector
    # synchronization.
    rest_operation list_data_source_sync_jobs, "ListDataSourceSyncJobs", ::AWS::QBusiness::ListDataSourceSyncJobsRequest, ::AWS::QBusiness::ListDataSourceSyncJobsResponse, "GET", "/applications/{applicationId}/indices/{indexId}/datasources/{dataSourceId}/syncjobs", path_shape: "ListDataSourceSyncJobsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # A list of documents attached to an index.
    rest_operation list_documents, "ListDocuments", ::AWS::QBusiness::ListDocumentsRequest, ::AWS::QBusiness::ListDocumentsResponse, "GET", "/applications/{applicationId}/index/{indexId}/documents", path_shape: "ListDocumentsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides a list of groups that are mapped to users.
    rest_operation list_groups, "ListGroups", ::AWS::QBusiness::ListGroupsRequest, ::AWS::QBusiness::ListGroupsResponse, "GET", "/applications/{applicationId}/indices/{indexId}/groups", path_shape: "ListGroupsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a list of messages associated with an Amazon Q Business web
    # experience.
    rest_operation list_messages, "ListMessages", ::AWS::QBusiness::ListMessagesRequest, ::AWS::QBusiness::ListMessagesResponse, "GET", "/applications/{applicationId}/conversations/{conversationId}", path_shape: "ListMessagesRequest",
      errors: [AccessDeniedException, InternalServerException, LicenseNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists configured Amazon Q Business actions for a specific plugin in an
    # Amazon Q Business application.
    rest_operation list_plugin_actions, "ListPluginActions", ::AWS::QBusiness::ListPluginActionsRequest, ::AWS::QBusiness::ListPluginActionsResponse, "GET", "/applications/{applicationId}/plugins/{pluginId}/actions", path_shape: "ListPluginActionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists configured Amazon Q Business actions for any plugin type—both
    # built-in and custom.
    rest_operation list_plugin_type_actions, "ListPluginTypeActions", ::AWS::QBusiness::ListPluginTypeActionsRequest, ::AWS::QBusiness::ListPluginTypeActionsResponse, "GET", "/pluginTypes/{pluginType}/actions", path_shape: "ListPluginTypeActionsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists metadata for all Amazon Q Business plugin types.
    rest_operation list_plugin_type_metadata, "ListPluginTypeMetadata", ::AWS::QBusiness::ListPluginTypeMetadataRequest, ::AWS::QBusiness::ListPluginTypeMetadataResponse, "GET", "/pluginTypeMetadata",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all subscriptions created in an Amazon Q Business application.
    rest_operation list_subscriptions, "ListSubscriptions", ::AWS::QBusiness::ListSubscriptionsRequest, ::AWS::QBusiness::ListSubscriptionsResponse, "GET", "/applications/{applicationId}/subscriptions", path_shape: "ListSubscriptionsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a list of tags associated with a specified resource. Amazon Q
    # Business applications and data sources can have tags associated with
    # them.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::QBusiness::ListTagsForResourceRequest, ::AWS::QBusiness::ListTagsForResourceResponse, "GET", "/v1/tags/{resourceARN}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Enables your end user to provide feedback on their Amazon Q Business
    # generated chat responses.
    rest_operation put_feedback, "PutFeedback", ::AWS::QBusiness::PutFeedbackRequest, nil, "POST", "/applications/{applicationId}/conversations/{conversationId}/messages/{messageId}/feedback", return_type: Nil, path_shape: "PutFeedbackRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Create, or updates, a mapping of users—who have access to a
    # document—to groups.
    #
    # You can also map sub groups to groups. For example, the group "Company
    # Intellectual Property Teams" includes sub groups "Research" and
    # "Engineering". These sub groups include their own list of users or
    # people who work in these teams. Only users who work in research and
    # engineering, and therefore belong in the intellectual property group,
    # can see top-secret company documents in their Amazon Q Business chat
    # results.
    #
    # There are two options for creating groups, either passing group
    # members inline or using an S3 file via the S3PathForGroupMembers
    # field. For inline groups, there is a limit of 1000 members per group
    # and for provided S3 files there is a limit of 100 thousand members.
    # When creating a group using an S3 file, you provide both an S3 file
    # and a `RoleArn` for Amazon Q Buisness to access the file.
    rest_operation put_group, "PutGroup", ::AWS::QBusiness::PutGroupRequest, ::AWS::QBusiness::PutGroupResponse, "PUT", "/applications/{applicationId}/indices/{indexId}/groups", path_shape: "PutGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Searches for relevant content in a Amazon Q Business application based
    # on a query. This operation takes a search query text, the Amazon Q
    # Business application identifier, and optional filters (such as content
    # source and maximum results) as input. It returns a list of relevant
    # content items, where each item includes the content text, the unique
    # document identifier, the document title, the document URI, any
    # relevant document attributes, and score attributes indicating the
    # confidence level of the relevance.
    rest_operation search_relevant_content, "SearchRelevantContent", ::AWS::QBusiness::SearchRelevantContentRequest, ::AWS::QBusiness::SearchRelevantContentResponse, "POST", "/applications/{applicationId}/relevant-content", path_shape: "SearchRelevantContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, LicenseNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts a data source connector synchronization job. If a
    # synchronization job is already in progress, Amazon Q Business returns
    # a `ConflictException`.
    rest_operation start_data_source_sync_job, "StartDataSourceSyncJob", ::AWS::QBusiness::StartDataSourceSyncJobRequest, ::AWS::QBusiness::StartDataSourceSyncJobResponse, "POST", "/applications/{applicationId}/indices/{indexId}/datasources/{dataSourceId}/startsync", path_shape: "StartDataSourceSyncJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Stops an Amazon Q Business data source connector synchronization job
    # already in progress.
    rest_operation stop_data_source_sync_job, "StopDataSourceSyncJob", ::AWS::QBusiness::StopDataSourceSyncJobRequest, ::AWS::QBusiness::StopDataSourceSyncJobResponse, "POST", "/applications/{applicationId}/indices/{indexId}/datasources/{dataSourceId}/stopsync", path_shape: "StopDataSourceSyncJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds the specified tag to the specified Amazon Q Business application
    # or data source resource. If the tag already exists, the existing value
    # is replaced with the new value.
    rest_operation tag_resource, "TagResource", ::AWS::QBusiness::TagResourceRequest, ::AWS::QBusiness::TagResourceResponse, "POST", "/v1/tags/{resourceARN}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes a tag from an Amazon Q Business application or a data source.
    rest_operation untag_resource, "UntagResource", ::AWS::QBusiness::UntagResourceRequest, ::AWS::QBusiness::UntagResourceResponse, "DELETE", "/v1/tags/{resourceARN}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a set of chat controls configured for an existing Amazon Q
    # Business application.
    rest_operation update_chat_controls_configuration, "UpdateChatControlsConfiguration", ::AWS::QBusiness::UpdateChatControlsConfigurationRequest, ::AWS::QBusiness::UpdateChatControlsConfigurationResponse, "PATCH", "/applications/{applicationId}/chatcontrols", path_shape: "UpdateChatControlsConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates an existing chat response configuration in an Amazon Q
    # Business application. This operation allows administrators to modify
    # configuration settings, display name, and response parameters to
    # refine how the system generates responses.
    rest_operation update_chat_response_configuration, "UpdateChatResponseConfiguration", ::AWS::QBusiness::UpdateChatResponseConfigurationRequest, ::AWS::QBusiness::UpdateChatResponseConfigurationResponse, "PUT", "/applications/{applicationId}/chatresponseconfigurations/{chatResponseConfigurationId}", path_shape: "UpdateChatResponseConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates the pricing tier for an Amazon Q Business subscription.
    # Upgrades are instant. Downgrades apply at the start of the next month.
    # Subscription tier determines feature access for the user. For more
    # information on subscriptions and pricing tiers, see [Amazon Q Business
    # pricing](https://aws.amazon.com/q/business/pricing/).
    rest_operation update_subscription, "UpdateSubscription", ::AWS::QBusiness::UpdateSubscriptionRequest, ::AWS::QBusiness::UpdateSubscriptionResponse, "PUT", "/applications/{applicationId}/subscriptions/{subscriptionId}", path_shape: "UpdateSubscriptionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a information associated with a user id.
    rest_operation update_user, "UpdateUser", ::AWS::QBusiness::UpdateUserRequest, ::AWS::QBusiness::UpdateUserResponse, "PUT", "/applications/{applicationId}/users/{userId}", path_shape: "UpdateUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates an Amazon Q Business application.
    #
    # **Note:**
    #
    # There are new tiers for Amazon Q Business. Not all features in Amazon
    # Q Business Pro are also available in Amazon Q Business Lite. For
    # information on what's included in Amazon Q Business Lite and what's
    # included in Amazon Q Business Pro, see [Amazon Q Business
    # tiers](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/tiers.html#user-sub-tiers).
    # You must use the Amazon Q Business console to assign subscription
    # tiers to users.
    #
    # An Amazon Q Apps service linked role will be created if it's absent in
    # the Amazon Web Services account when `QAppsConfiguration` is enabled
    # in the request. For more information, see [Using service-linked roles
    # for Q
    # Apps](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/using-service-linked-roles-qapps.html).
    #
    # When you create an application, Amazon Q Business may securely
    # transmit data for processing from your selected Amazon Web Services
    # region, but within your geography. For more information, see [Cross
    # region inference in Amazon Q
    # Business](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/cross-region-inference.html).
    rest_operation create_application, "CreateApplication", ::AWS::QBusiness::CreateApplicationRequest, ::AWS::QBusiness::CreateApplicationResponse, "POST", "/applications",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets information about an existing Amazon Q Business application.
    rest_operation get_application, "GetApplication", ::AWS::QBusiness::GetApplicationRequest, ::AWS::QBusiness::GetApplicationResponse, "GET", "/applications/{applicationId}", path_shape: "GetApplicationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing Amazon Q Business application.
    #
    # **Note:**
    #
    # Amazon Q Business applications may securely transmit data for
    # processing across Amazon Web Services Regions within your geography.
    # For more information, see [Cross region inference in Amazon Q
    # Business](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/cross-region-inference.html).
    #
    # **Note:**
    #
    # An Amazon Q Apps service-linked role will be created if it's absent in
    # the Amazon Web Services account when `QAppsConfiguration` is enabled
    # in the request. For more information, see [Using service-linked roles
    # for Q
    # Apps](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/using-service-linked-roles-qapps.html).
    rest_operation update_application, "UpdateApplication", ::AWS::QBusiness::UpdateApplicationRequest, ::AWS::QBusiness::UpdateApplicationResponse, "PUT", "/applications/{applicationId}", path_shape: "UpdateApplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an Amazon Q Business application.
    rest_operation delete_application, "DeleteApplication", ::AWS::QBusiness::DeleteApplicationRequest, ::AWS::QBusiness::DeleteApplicationResponse, "DELETE", "/applications/{applicationId}", path_shape: "DeleteApplicationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists Amazon Q Business applications.
    #
    # **Note:**
    #
    # Amazon Q Business applications may securely transmit data for
    # processing across Amazon Web Services Regions within your geography.
    # For more information, see [Cross region inference in Amazon Q
    # Business](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/cross-region-inference.html).
    rest_operation list_applications, "ListApplications", ::AWS::QBusiness::ListApplicationsRequest, ::AWS::QBusiness::ListApplicationsResponse, "GET", "/applications",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a new data accessor for an ISV to access data from a Amazon Q
    # Business application. The data accessor is an entity that represents
    # the ISV's access to the Amazon Q Business application's data. It
    # includes the IAM role ARN for the ISV, a friendly name, and a set of
    # action configurations that define the specific actions the ISV is
    # allowed to perform and any associated data filters. When the data
    # accessor is created, an IAM Identity Center application is also
    # created to manage the ISV's identity and authentication for accessing
    # the Amazon Q Business application.
    rest_operation create_data_accessor, "CreateDataAccessor", ::AWS::QBusiness::CreateDataAccessorRequest, ::AWS::QBusiness::CreateDataAccessorResponse, "POST", "/applications/{applicationId}/dataaccessors", path_shape: "CreateDataAccessorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves information about a specified data accessor. This operation
    # returns details about the data accessor, including its display name,
    # unique identifier, Amazon Resource Name (ARN), the associated Amazon Q
    # Business application and IAM Identity Center application, the IAM role
    # for the ISV, the action configurations, and the timestamps for when
    # the data accessor was created and last updated.
    rest_operation get_data_accessor, "GetDataAccessor", ::AWS::QBusiness::GetDataAccessorRequest, ::AWS::QBusiness::GetDataAccessorResponse, "GET", "/applications/{applicationId}/dataaccessors/{dataAccessorId}", path_shape: "GetDataAccessorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing data accessor. This operation allows modifying the
    # action configurations (the allowed actions and associated filters) and
    # the display name of the data accessor. It does not allow changing the
    # IAM role associated with the data accessor or other core properties of
    # the data accessor.
    rest_operation update_data_accessor, "UpdateDataAccessor", ::AWS::QBusiness::UpdateDataAccessorRequest, ::AWS::QBusiness::UpdateDataAccessorResponse, "PUT", "/applications/{applicationId}/dataaccessors/{dataAccessorId}", path_shape: "UpdateDataAccessorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a specified data accessor. This operation permanently removes
    # the data accessor and its associated IAM Identity Center application.
    # Any access granted to the ISV through this data accessor will be
    # revoked.
    rest_operation delete_data_accessor, "DeleteDataAccessor", ::AWS::QBusiness::DeleteDataAccessorRequest, ::AWS::QBusiness::DeleteDataAccessorResponse, "DELETE", "/applications/{applicationId}/dataaccessors/{dataAccessorId}", path_shape: "DeleteDataAccessorRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the data accessors for a Amazon Q Business application. This
    # operation returns a paginated list of data accessor summaries,
    # including the friendly name, unique identifier, ARN, associated IAM
    # role, and creation/update timestamps for each data accessor.
    rest_operation list_data_accessors, "ListDataAccessors", ::AWS::QBusiness::ListDataAccessorsRequest, ::AWS::QBusiness::ListDataAccessorsResponse, "GET", "/applications/{applicationId}/dataaccessors", path_shape: "ListDataAccessorsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an Amazon Q Business index.
    #
    # To determine if index creation has completed, check the `Status` field
    # returned from a call to `DescribeIndex`. The `Status` field is set to
    # `ACTIVE` when the index is ready to use.
    #
    # Once the index is active, you can index your documents using the
    # [`BatchPutDocument`](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_BatchPutDocument.html)
    # API or the
    # [`CreateDataSource`](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_CreateDataSource.html)
    # API.
    rest_operation create_index, "CreateIndex", ::AWS::QBusiness::CreateIndexRequest, ::AWS::QBusiness::CreateIndexResponse, "POST", "/applications/{applicationId}/indices", path_shape: "CreateIndexRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets information about an existing Amazon Q Business index.
    rest_operation get_index, "GetIndex", ::AWS::QBusiness::GetIndexRequest, ::AWS::QBusiness::GetIndexResponse, "GET", "/applications/{applicationId}/indices/{indexId}", path_shape: "GetIndexRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an Amazon Q Business index.
    rest_operation update_index, "UpdateIndex", ::AWS::QBusiness::UpdateIndexRequest, ::AWS::QBusiness::UpdateIndexResponse, "PUT", "/applications/{applicationId}/indices/{indexId}", path_shape: "UpdateIndexRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes an Amazon Q Business index.
    rest_operation delete_index, "DeleteIndex", ::AWS::QBusiness::DeleteIndexRequest, ::AWS::QBusiness::DeleteIndexResponse, "DELETE", "/applications/{applicationId}/indices/{indexId}", path_shape: "DeleteIndexRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the Amazon Q Business indices you have created.
    rest_operation list_indices, "ListIndices", ::AWS::QBusiness::ListIndicesRequest, ::AWS::QBusiness::ListIndicesResponse, "GET", "/applications/{applicationId}/indices", path_shape: "ListIndicesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a data source connector for an Amazon Q Business application.
    #
    # `CreateDataSource` is a synchronous operation. The operation returns
    # 200 if the data source was successfully created. Otherwise, an
    # exception is raised.
    rest_operation create_data_source, "CreateDataSource", ::AWS::QBusiness::CreateDataSourceRequest, ::AWS::QBusiness::CreateDataSourceResponse, "POST", "/applications/{applicationId}/indices/{indexId}/datasources", path_shape: "CreateDataSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets information about an existing Amazon Q Business data source
    # connector.
    rest_operation get_data_source, "GetDataSource", ::AWS::QBusiness::GetDataSourceRequest, ::AWS::QBusiness::GetDataSourceResponse, "GET", "/applications/{applicationId}/indices/{indexId}/datasources/{dataSourceId}", path_shape: "GetDataSourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing Amazon Q Business data source connector.
    rest_operation update_data_source, "UpdateDataSource", ::AWS::QBusiness::UpdateDataSourceRequest, ::AWS::QBusiness::UpdateDataSourceResponse, "PUT", "/applications/{applicationId}/indices/{indexId}/datasources/{dataSourceId}", path_shape: "UpdateDataSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an Amazon Q Business data source connector. While the data
    # source is being deleted, the `Status` field returned by a call to the
    # `DescribeDataSource` API is set to `DELETING`.
    rest_operation delete_data_source, "DeleteDataSource", ::AWS::QBusiness::DeleteDataSourceRequest, ::AWS::QBusiness::DeleteDataSourceResponse, "DELETE", "/applications/{applicationId}/indices/{indexId}/datasources/{dataSourceId}", path_shape: "DeleteDataSourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the Amazon Q Business data source connectors that you have
    # created.
    rest_operation list_data_sources, "ListDataSources", ::AWS::QBusiness::ListDataSourcesRequest, ::AWS::QBusiness::ListDataSourcesResponse, "GET", "/applications/{applicationId}/indices/{indexId}/datasources", path_shape: "ListDataSourcesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an Amazon Q Business plugin.
    rest_operation create_plugin, "CreatePlugin", ::AWS::QBusiness::CreatePluginRequest, ::AWS::QBusiness::CreatePluginResponse, "POST", "/applications/{applicationId}/plugins", path_shape: "CreatePluginRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets information about an existing Amazon Q Business plugin.
    rest_operation get_plugin, "GetPlugin", ::AWS::QBusiness::GetPluginRequest, ::AWS::QBusiness::GetPluginResponse, "GET", "/applications/{applicationId}/plugins/{pluginId}", path_shape: "GetPluginRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an Amazon Q Business plugin.
    rest_operation update_plugin, "UpdatePlugin", ::AWS::QBusiness::UpdatePluginRequest, ::AWS::QBusiness::UpdatePluginResponse, "PUT", "/applications/{applicationId}/plugins/{pluginId}", path_shape: "UpdatePluginRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes an Amazon Q Business plugin.
    rest_operation delete_plugin, "DeletePlugin", ::AWS::QBusiness::DeletePluginRequest, ::AWS::QBusiness::DeletePluginResponse, "DELETE", "/applications/{applicationId}/plugins/{pluginId}", path_shape: "DeletePluginRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists configured Amazon Q Business plugins.
    rest_operation list_plugins, "ListPlugins", ::AWS::QBusiness::ListPluginsRequest, ::AWS::QBusiness::ListPluginsResponse, "GET", "/applications/{applicationId}/plugins", path_shape: "ListPluginsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds a retriever to your Amazon Q Business application.
    rest_operation create_retriever, "CreateRetriever", ::AWS::QBusiness::CreateRetrieverRequest, ::AWS::QBusiness::CreateRetrieverResponse, "POST", "/applications/{applicationId}/retrievers", path_shape: "CreateRetrieverRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets information about an existing retriever used by an Amazon Q
    # Business application.
    rest_operation get_retriever, "GetRetriever", ::AWS::QBusiness::GetRetrieverRequest, ::AWS::QBusiness::GetRetrieverResponse, "GET", "/applications/{applicationId}/retrievers/{retrieverId}", path_shape: "GetRetrieverRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the retriever used for your Amazon Q Business application.
    rest_operation update_retriever, "UpdateRetriever", ::AWS::QBusiness::UpdateRetrieverRequest, ::AWS::QBusiness::UpdateRetrieverResponse, "PUT", "/applications/{applicationId}/retrievers/{retrieverId}", path_shape: "UpdateRetrieverRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes the retriever used by an Amazon Q Business application.
    rest_operation delete_retriever, "DeleteRetriever", ::AWS::QBusiness::DeleteRetrieverRequest, ::AWS::QBusiness::DeleteRetrieverResponse, "DELETE", "/applications/{applicationId}/retrievers/{retrieverId}", path_shape: "DeleteRetrieverRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the retriever used by an Amazon Q Business application.
    rest_operation list_retrievers, "ListRetrievers", ::AWS::QBusiness::ListRetrieversRequest, ::AWS::QBusiness::ListRetrieversResponse, "GET", "/applications/{applicationId}/retrievers", path_shape: "ListRetrieversRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an Amazon Q Business web experience.
    rest_operation create_web_experience, "CreateWebExperience", ::AWS::QBusiness::CreateWebExperienceRequest, ::AWS::QBusiness::CreateWebExperienceResponse, "POST", "/applications/{applicationId}/experiences", path_shape: "CreateWebExperienceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets information about an existing Amazon Q Business web experience.
    rest_operation get_web_experience, "GetWebExperience", ::AWS::QBusiness::GetWebExperienceRequest, ::AWS::QBusiness::GetWebExperienceResponse, "GET", "/applications/{applicationId}/experiences/{webExperienceId}", path_shape: "GetWebExperienceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an Amazon Q Business web experience.
    rest_operation update_web_experience, "UpdateWebExperience", ::AWS::QBusiness::UpdateWebExperienceRequest, ::AWS::QBusiness::UpdateWebExperienceResponse, "PUT", "/applications/{applicationId}/experiences/{webExperienceId}", path_shape: "UpdateWebExperienceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an Amazon Q Business web experience.
    rest_operation delete_web_experience, "DeleteWebExperience", ::AWS::QBusiness::DeleteWebExperienceRequest, ::AWS::QBusiness::DeleteWebExperienceResponse, "DELETE", "/applications/{applicationId}/experiences/{webExperienceId}", path_shape: "DeleteWebExperienceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists one or more Amazon Q Business Web Experiences.
    rest_operation list_web_experiences, "ListWebExperiences", ::AWS::QBusiness::ListWebExperiencesRequest, ::AWS::QBusiness::ListWebExperiencesResponse, "GET", "/applications/{applicationId}/experiences", path_shape: "ListWebExperiencesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def get_chat_controls_configuration_pages(input : GetChatControlsConfigurationRequest) : ::Iterator(GetChatControlsConfigurationResponse)
      Paginators::GetChatControlsConfiguration.new(self, input)
    end

    define_kwargs_overload(:get_chat_controls_configuration_pages, GetChatControlsConfigurationRequest, ::Iterator(GetChatControlsConfigurationResponse))

    def get_chat_controls_configuration_each_item(input : GetChatControlsConfigurationRequest) : ::Iterator(TopicConfiguration)
      get_chat_controls_configuration_pages(input).flat_map do |page|
        page.topic_configurations || ::Array(TopicConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_chat_controls_configuration_each_item, GetChatControlsConfigurationRequest, ::Iterator(TopicConfiguration))

    def list_attachments_pages(input : ListAttachmentsRequest) : ::Iterator(ListAttachmentsResponse)
      Paginators::ListAttachments.new(self, input)
    end

    define_kwargs_overload(:list_attachments_pages, ListAttachmentsRequest, ::Iterator(ListAttachmentsResponse))

    def list_attachments_each_item(input : ListAttachmentsRequest) : ::Iterator(Attachment)
      list_attachments_pages(input).flat_map do |page|
        page.attachments || ::Array(Attachment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attachments_each_item, ListAttachmentsRequest, ::Iterator(Attachment))

    def list_chat_response_configurations_pages(input : ListChatResponseConfigurationsRequest) : ::Iterator(ListChatResponseConfigurationsResponse)
      Paginators::ListChatResponseConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_chat_response_configurations_pages, ListChatResponseConfigurationsRequest, ::Iterator(ListChatResponseConfigurationsResponse))

    def list_chat_response_configurations_each_item(input : ListChatResponseConfigurationsRequest) : ::Iterator(ChatResponseConfiguration)
      list_chat_response_configurations_pages(input).flat_map do |page|
        page.chat_response_configurations || ::Array(ChatResponseConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_chat_response_configurations_each_item, ListChatResponseConfigurationsRequest, ::Iterator(ChatResponseConfiguration))

    def list_conversations_pages(input : ListConversationsRequest) : ::Iterator(ListConversationsResponse)
      Paginators::ListConversations.new(self, input)
    end

    define_kwargs_overload(:list_conversations_pages, ListConversationsRequest, ::Iterator(ListConversationsResponse))

    def list_conversations_each_item(input : ListConversationsRequest) : ::Iterator(Conversation)
      list_conversations_pages(input).flat_map do |page|
        page.conversations || ::Array(Conversation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_conversations_each_item, ListConversationsRequest, ::Iterator(Conversation))

    def list_data_source_sync_jobs_pages(input : ListDataSourceSyncJobsRequest) : ::Iterator(ListDataSourceSyncJobsResponse)
      Paginators::ListDataSourceSyncJobs.new(self, input)
    end

    define_kwargs_overload(:list_data_source_sync_jobs_pages, ListDataSourceSyncJobsRequest, ::Iterator(ListDataSourceSyncJobsResponse))

    def list_data_source_sync_jobs_each_item(input : ListDataSourceSyncJobsRequest) : ::Iterator(DataSourceSyncJob)
      list_data_source_sync_jobs_pages(input).flat_map do |page|
        page.history || ::Array(DataSourceSyncJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_source_sync_jobs_each_item, ListDataSourceSyncJobsRequest, ::Iterator(DataSourceSyncJob))

    def list_documents_pages(input : ListDocumentsRequest) : ::Iterator(ListDocumentsResponse)
      Paginators::ListDocuments.new(self, input)
    end

    define_kwargs_overload(:list_documents_pages, ListDocumentsRequest, ::Iterator(ListDocumentsResponse))

    def list_documents_each_item(input : ListDocumentsRequest) : ::Iterator(DocumentDetails)
      list_documents_pages(input).flat_map do |page|
        page.document_detail_list || ::Array(DocumentDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_documents_each_item, ListDocumentsRequest, ::Iterator(DocumentDetails))

    def list_groups_pages(input : ListGroupsRequest) : ::Iterator(ListGroupsResponse)
      Paginators::ListGroups.new(self, input)
    end

    define_kwargs_overload(:list_groups_pages, ListGroupsRequest, ::Iterator(ListGroupsResponse))

    def list_groups_each_item(input : ListGroupsRequest) : ::Iterator(GroupSummary)
      list_groups_pages(input).flat_map do |page|
        page.items || ::Array(GroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_each_item, ListGroupsRequest, ::Iterator(GroupSummary))

    def list_messages_pages(input : ListMessagesRequest) : ::Iterator(ListMessagesResponse)
      Paginators::ListMessages.new(self, input)
    end

    define_kwargs_overload(:list_messages_pages, ListMessagesRequest, ::Iterator(ListMessagesResponse))

    def list_messages_each_item(input : ListMessagesRequest) : ::Iterator(Message)
      list_messages_pages(input).flat_map do |page|
        page.messages || ::Array(Message?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_messages_each_item, ListMessagesRequest, ::Iterator(Message))

    def list_plugin_actions_pages(input : ListPluginActionsRequest) : ::Iterator(ListPluginActionsResponse)
      Paginators::ListPluginActions.new(self, input)
    end

    define_kwargs_overload(:list_plugin_actions_pages, ListPluginActionsRequest, ::Iterator(ListPluginActionsResponse))

    def list_plugin_actions_each_item(input : ListPluginActionsRequest) : ::Iterator(ActionSummary)
      list_plugin_actions_pages(input).flat_map do |page|
        page.items || ::Array(ActionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_plugin_actions_each_item, ListPluginActionsRequest, ::Iterator(ActionSummary))

    def list_plugin_type_actions_pages(input : ListPluginTypeActionsRequest) : ::Iterator(ListPluginTypeActionsResponse)
      Paginators::ListPluginTypeActions.new(self, input)
    end

    define_kwargs_overload(:list_plugin_type_actions_pages, ListPluginTypeActionsRequest, ::Iterator(ListPluginTypeActionsResponse))

    def list_plugin_type_actions_each_item(input : ListPluginTypeActionsRequest) : ::Iterator(ActionSummary)
      list_plugin_type_actions_pages(input).flat_map do |page|
        page.items || ::Array(ActionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_plugin_type_actions_each_item, ListPluginTypeActionsRequest, ::Iterator(ActionSummary))

    def list_plugin_type_metadata_pages(input : ListPluginTypeMetadataRequest) : ::Iterator(ListPluginTypeMetadataResponse)
      Paginators::ListPluginTypeMetadata.new(self, input)
    end

    define_kwargs_overload(:list_plugin_type_metadata_pages, ListPluginTypeMetadataRequest, ::Iterator(ListPluginTypeMetadataResponse))

    def list_plugin_type_metadata_each_item(input : ListPluginTypeMetadataRequest) : ::Iterator(PluginTypeMetadataSummary)
      list_plugin_type_metadata_pages(input).flat_map do |page|
        page.items || ::Array(PluginTypeMetadataSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_plugin_type_metadata_each_item, ListPluginTypeMetadataRequest, ::Iterator(PluginTypeMetadataSummary))

    def list_subscriptions_pages(input : ListSubscriptionsRequest) : ::Iterator(ListSubscriptionsResponse)
      Paginators::ListSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_subscriptions_pages, ListSubscriptionsRequest, ::Iterator(ListSubscriptionsResponse))

    def list_subscriptions_each_item(input : ListSubscriptionsRequest) : ::Iterator(Subscription)
      list_subscriptions_pages(input).flat_map do |page|
        page.subscriptions || ::Array(Subscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscriptions_each_item, ListSubscriptionsRequest, ::Iterator(Subscription))

    def search_relevant_content_pages(input : SearchRelevantContentRequest) : ::Iterator(SearchRelevantContentResponse)
      Paginators::SearchRelevantContent.new(self, input)
    end

    define_kwargs_overload(:search_relevant_content_pages, SearchRelevantContentRequest, ::Iterator(SearchRelevantContentResponse))

    def search_relevant_content_each_item(input : SearchRelevantContentRequest) : ::Iterator(RelevantContent)
      search_relevant_content_pages(input).flat_map do |page|
        page.relevant_content || ::Array(RelevantContent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_relevant_content_each_item, SearchRelevantContentRequest, ::Iterator(RelevantContent))

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(Application)
      list_applications_pages(input).flat_map do |page|
        page.applications || ::Array(Application?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(Application))

    def list_data_accessors_pages(input : ListDataAccessorsRequest) : ::Iterator(ListDataAccessorsResponse)
      Paginators::ListDataAccessors.new(self, input)
    end

    define_kwargs_overload(:list_data_accessors_pages, ListDataAccessorsRequest, ::Iterator(ListDataAccessorsResponse))

    def list_data_accessors_each_item(input : ListDataAccessorsRequest) : ::Iterator(DataAccessor)
      list_data_accessors_pages(input).flat_map do |page|
        page.data_accessors || ::Array(DataAccessor?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_accessors_each_item, ListDataAccessorsRequest, ::Iterator(DataAccessor))

    def list_indices_pages(input : ListIndicesRequest) : ::Iterator(ListIndicesResponse)
      Paginators::ListIndices.new(self, input)
    end

    define_kwargs_overload(:list_indices_pages, ListIndicesRequest, ::Iterator(ListIndicesResponse))

    def list_indices_each_item(input : ListIndicesRequest) : ::Iterator(Index)
      list_indices_pages(input).flat_map do |page|
        page.indices || ::Array(Index?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_indices_each_item, ListIndicesRequest, ::Iterator(Index))

    def list_data_sources_pages(input : ListDataSourcesRequest) : ::Iterator(ListDataSourcesResponse)
      Paginators::ListDataSources.new(self, input)
    end

    define_kwargs_overload(:list_data_sources_pages, ListDataSourcesRequest, ::Iterator(ListDataSourcesResponse))

    def list_data_sources_each_item(input : ListDataSourcesRequest) : ::Iterator(DataSource)
      list_data_sources_pages(input).flat_map do |page|
        page.data_sources || ::Array(DataSource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_sources_each_item, ListDataSourcesRequest, ::Iterator(DataSource))

    def list_plugins_pages(input : ListPluginsRequest) : ::Iterator(ListPluginsResponse)
      Paginators::ListPlugins.new(self, input)
    end

    define_kwargs_overload(:list_plugins_pages, ListPluginsRequest, ::Iterator(ListPluginsResponse))

    def list_plugins_each_item(input : ListPluginsRequest) : ::Iterator(Plugin)
      list_plugins_pages(input).flat_map do |page|
        page.plugins || ::Array(Plugin?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_plugins_each_item, ListPluginsRequest, ::Iterator(Plugin))

    def list_retrievers_pages(input : ListRetrieversRequest) : ::Iterator(ListRetrieversResponse)
      Paginators::ListRetrievers.new(self, input)
    end

    define_kwargs_overload(:list_retrievers_pages, ListRetrieversRequest, ::Iterator(ListRetrieversResponse))

    def list_retrievers_each_item(input : ListRetrieversRequest) : ::Iterator(Retriever)
      list_retrievers_pages(input).flat_map do |page|
        page.retrievers || ::Array(Retriever?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_retrievers_each_item, ListRetrieversRequest, ::Iterator(Retriever))

    def list_web_experiences_pages(input : ListWebExperiencesRequest) : ::Iterator(ListWebExperiencesResponse)
      Paginators::ListWebExperiences.new(self, input)
    end

    define_kwargs_overload(:list_web_experiences_pages, ListWebExperiencesRequest, ::Iterator(ListWebExperiencesResponse))

    def list_web_experiences_each_item(input : ListWebExperiencesRequest) : ::Iterator(WebExperience)
      list_web_experiences_pages(input).flat_map do |page|
        page.web_experiences || ::Array(WebExperience?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_web_experiences_each_item, ListWebExperiencesRequest, ::Iterator(WebExperience))
    OPERATIONS = {
      {name: :associate_permission, input: AssociatePermissionRequest, output: AssociatePermissionResponse, kind: :request},
      {name: :batch_delete_document, input: BatchDeleteDocumentRequest, output: BatchDeleteDocumentResponse, kind: :request},
      {name: :batch_put_document, input: BatchPutDocumentRequest, output: BatchPutDocumentResponse, kind: :request},
      {name: :cancel_subscription, input: CancelSubscriptionRequest, output: CancelSubscriptionResponse, kind: :request},
      {name: :chat_sync, input: ChatSyncRequest, output: ChatSyncResponse, kind: :request},
      {name: :check_document_access, input: CheckDocumentAccessRequest, output: CheckDocumentAccessResponse, kind: :request},
      {name: :create_anonymous_web_experience_url, input: CreateAnonymousWebExperienceUrlRequest, output: CreateAnonymousWebExperienceUrlResponse, kind: :request},
      {name: :create_chat_response_configuration, input: CreateChatResponseConfigurationRequest, output: CreateChatResponseConfigurationResponse, kind: :request},
      {name: :create_subscription, input: CreateSubscriptionRequest, output: CreateSubscriptionResponse, kind: :request},
      {name: :create_user, input: CreateUserRequest, output: CreateUserResponse, kind: :request},
      {name: :delete_attachment, input: DeleteAttachmentRequest, output: DeleteAttachmentResponse, kind: :request},
      {name: :delete_chat_controls_configuration, input: DeleteChatControlsConfigurationRequest, output: DeleteChatControlsConfigurationResponse, kind: :request},
      {name: :delete_chat_response_configuration, input: DeleteChatResponseConfigurationRequest, output: DeleteChatResponseConfigurationResponse, kind: :request},
      {name: :delete_conversation, input: DeleteConversationRequest, output: DeleteConversationResponse, kind: :request},
      {name: :delete_group, input: DeleteGroupRequest, output: DeleteGroupResponse, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: DeleteUserResponse, kind: :request},
      {name: :disassociate_permission, input: DisassociatePermissionRequest, output: DisassociatePermissionResponse, kind: :request},
      {name: :get_chat_controls_configuration, input: GetChatControlsConfigurationRequest, output: GetChatControlsConfigurationResponse, kind: :request},
      {name: :get_chat_response_configuration, input: GetChatResponseConfigurationRequest, output: GetChatResponseConfigurationResponse, kind: :request},
      {name: :get_document_content, input: GetDocumentContentRequest, output: GetDocumentContentResponse, kind: :request},
      {name: :get_group, input: GetGroupRequest, output: GetGroupResponse, kind: :request},
      {name: :get_media, input: GetMediaRequest, output: GetMediaResponse, kind: :request},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :get_user, input: GetUserRequest, output: GetUserResponse, kind: :request},
      {name: :list_attachments, input: ListAttachmentsRequest, output: ListAttachmentsResponse, kind: :request},
      {name: :list_chat_response_configurations, input: ListChatResponseConfigurationsRequest, output: ListChatResponseConfigurationsResponse, kind: :request},
      {name: :list_conversations, input: ListConversationsRequest, output: ListConversationsResponse, kind: :request},
      {name: :list_data_source_sync_jobs, input: ListDataSourceSyncJobsRequest, output: ListDataSourceSyncJobsResponse, kind: :request},
      {name: :list_documents, input: ListDocumentsRequest, output: ListDocumentsResponse, kind: :request},
      {name: :list_groups, input: ListGroupsRequest, output: ListGroupsResponse, kind: :request},
      {name: :list_messages, input: ListMessagesRequest, output: ListMessagesResponse, kind: :request},
      {name: :list_plugin_actions, input: ListPluginActionsRequest, output: ListPluginActionsResponse, kind: :request},
      {name: :list_plugin_type_actions, input: ListPluginTypeActionsRequest, output: ListPluginTypeActionsResponse, kind: :request},
      {name: :list_plugin_type_metadata, input: ListPluginTypeMetadataRequest, output: ListPluginTypeMetadataResponse, kind: :request},
      {name: :list_subscriptions, input: ListSubscriptionsRequest, output: ListSubscriptionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_feedback, input: PutFeedbackRequest, output: Nil, kind: :request},
      {name: :put_group, input: PutGroupRequest, output: PutGroupResponse, kind: :request},
      {name: :search_relevant_content, input: SearchRelevantContentRequest, output: SearchRelevantContentResponse, kind: :request},
      {name: :start_data_source_sync_job, input: StartDataSourceSyncJobRequest, output: StartDataSourceSyncJobResponse, kind: :request},
      {name: :stop_data_source_sync_job, input: StopDataSourceSyncJobRequest, output: StopDataSourceSyncJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_chat_controls_configuration, input: UpdateChatControlsConfigurationRequest, output: UpdateChatControlsConfigurationResponse, kind: :request},
      {name: :update_chat_response_configuration, input: UpdateChatResponseConfigurationRequest, output: UpdateChatResponseConfigurationResponse, kind: :request},
      {name: :update_subscription, input: UpdateSubscriptionRequest, output: UpdateSubscriptionResponse, kind: :request},
      {name: :update_user, input: UpdateUserRequest, output: UpdateUserResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :create_data_accessor, input: CreateDataAccessorRequest, output: CreateDataAccessorResponse, kind: :request},
      {name: :get_data_accessor, input: GetDataAccessorRequest, output: GetDataAccessorResponse, kind: :request},
      {name: :update_data_accessor, input: UpdateDataAccessorRequest, output: UpdateDataAccessorResponse, kind: :request},
      {name: :delete_data_accessor, input: DeleteDataAccessorRequest, output: DeleteDataAccessorResponse, kind: :request},
      {name: :list_data_accessors, input: ListDataAccessorsRequest, output: ListDataAccessorsResponse, kind: :request},
      {name: :create_index, input: CreateIndexRequest, output: CreateIndexResponse, kind: :request},
      {name: :get_index, input: GetIndexRequest, output: GetIndexResponse, kind: :request},
      {name: :update_index, input: UpdateIndexRequest, output: UpdateIndexResponse, kind: :request},
      {name: :delete_index, input: DeleteIndexRequest, output: DeleteIndexResponse, kind: :request},
      {name: :list_indices, input: ListIndicesRequest, output: ListIndicesResponse, kind: :request},
      {name: :create_data_source, input: CreateDataSourceRequest, output: CreateDataSourceResponse, kind: :request},
      {name: :get_data_source, input: GetDataSourceRequest, output: GetDataSourceResponse, kind: :request},
      {name: :update_data_source, input: UpdateDataSourceRequest, output: UpdateDataSourceResponse, kind: :request},
      {name: :delete_data_source, input: DeleteDataSourceRequest, output: DeleteDataSourceResponse, kind: :request},
      {name: :list_data_sources, input: ListDataSourcesRequest, output: ListDataSourcesResponse, kind: :request},
      {name: :create_plugin, input: CreatePluginRequest, output: CreatePluginResponse, kind: :request},
      {name: :get_plugin, input: GetPluginRequest, output: GetPluginResponse, kind: :request},
      {name: :update_plugin, input: UpdatePluginRequest, output: UpdatePluginResponse, kind: :request},
      {name: :delete_plugin, input: DeletePluginRequest, output: DeletePluginResponse, kind: :request},
      {name: :list_plugins, input: ListPluginsRequest, output: ListPluginsResponse, kind: :request},
      {name: :create_retriever, input: CreateRetrieverRequest, output: CreateRetrieverResponse, kind: :request},
      {name: :get_retriever, input: GetRetrieverRequest, output: GetRetrieverResponse, kind: :request},
      {name: :update_retriever, input: UpdateRetrieverRequest, output: UpdateRetrieverResponse, kind: :request},
      {name: :delete_retriever, input: DeleteRetrieverRequest, output: DeleteRetrieverResponse, kind: :request},
      {name: :list_retrievers, input: ListRetrieversRequest, output: ListRetrieversResponse, kind: :request},
      {name: :create_web_experience, input: CreateWebExperienceRequest, output: CreateWebExperienceResponse, kind: :request},
      {name: :get_web_experience, input: GetWebExperienceRequest, output: GetWebExperienceResponse, kind: :request},
      {name: :update_web_experience, input: UpdateWebExperienceRequest, output: UpdateWebExperienceResponse, kind: :request},
      {name: :delete_web_experience, input: DeleteWebExperienceRequest, output: DeleteWebExperienceResponse, kind: :request},
      {name: :list_web_experiences, input: ListWebExperiencesRequest, output: ListWebExperiencesResponse, kind: :request},
    }
  end
end
