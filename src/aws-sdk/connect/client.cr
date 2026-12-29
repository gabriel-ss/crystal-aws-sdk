require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Connect
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("connect", config, sdk_id: "Connect")
    end

    # Activates an evaluation form in the specified Connect Customer
    # instance. After the evaluation form is activated, it is available to
    # start new evaluations based on the form.
    rest_operation activate_evaluation_form, "ActivateEvaluationForm", ::AWS::Connect::ActivateEvaluationFormRequest, ::AWS::Connect::ActivateEvaluationFormResponse, "POST", "/evaluation-forms/{InstanceId}/{EvaluationFormId}/activate", path_shape: "ActivateEvaluationFormRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Associates the specified dataset for a Connect Customer instance with
    # the target account. You can associate only one dataset in a single
    # call.
    rest_operation associate_analytics_data_set, "AssociateAnalyticsDataSet", ::AWS::Connect::AssociateAnalyticsDataSetRequest, ::AWS::Connect::AssociateAnalyticsDataSetResponse, "PUT", "/analytics-data/instance/{InstanceId}/association", path_shape: "AssociateAnalyticsDataSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Associates an approved origin to a Connect Customer instance.
    rest_operation associate_approved_origin, "AssociateApprovedOrigin", ::AWS::Connect::AssociateApprovedOriginRequest, nil, "PUT", "/instance/{InstanceId}/approved-origin", return_type: Nil, path_shape: "AssociateApprovedOriginRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Allows the specified Connect Customer instance to access the specified
    # Amazon Lex or Amazon Lex V2 bot.
    rest_operation associate_bot, "AssociateBot", ::AWS::Connect::AssociateBotRequest, nil, "PUT", "/instance/{InstanceId}/bot", return_type: Nil, path_shape: "AssociateBotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidRequestException, LimitExceededException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Associates a queued contact with an agent.
    #
    # **Use cases**
    #
    # Following are common uses cases for this API:
    #
    # - Programmatically assign queued contacts to available users.
    # - Leverage the IAM context key `connect:PreferredUserArn` to restrict
    #   contact association to specific preferred user.
    #
    # **Important things to know**
    #
    # - Use this API with chat, email, task, and voice contacts. For voice
    #   callbacks, this API does not support customer-first mode.
    # - This API can be used to offer a contact to an agent even if the
    #   agent is currently at maximum concurrency for the channel.
    # - Use it to associate contacts with users regardless of their current
    #   state, including custom states. Ensure your application logic
    #   accounts for user availability before making associations.
    # - It honors the IAM context key `connect:PreferredUserArn` to prevent
    #   unauthorized contact associations.
    # - It respects the IAM context key `connect:PreferredUserArn` to
    #   enforce authorization controls and prevent unauthorized contact
    #   associations. Verify that your IAM policies are properly configured
    #   to support your intended use cases.
    # - The service quota *Queues per routing profile per instance* applies
    #   to manually assigned queues, too. For more information about this
    #   quota, see [Connect Customer
    #   quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#connect-quotas)
    #   in the *Connect Customer Administrator Guide*.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation associate_contact_with_user, "AssociateContactWithUser", ::AWS::Connect::AssociateContactWithUserRequest, ::AWS::Connect::AssociateContactWithUserResponse, "POST", "/contacts/{InstanceId}/{ContactId}/associate-user", path_shape: "AssociateContactWithUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Associates an existing vocabulary as the default. Contact Lens for
    # Connect Customer uses the vocabulary in post-call and real-time
    # analysis sessions for the given language.
    rest_operation associate_default_vocabulary, "AssociateDefaultVocabulary", ::AWS::Connect::AssociateDefaultVocabularyRequest, ::AWS::Connect::AssociateDefaultVocabularyResponse, "PUT", "/default-vocabulary/{InstanceId}/{LanguageCode}", path_shape: "AssociateDefaultVocabularyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Associates an email address alias with an existing email address in a
    # Connect Customer instance. This creates a forwarding relationship
    # where emails sent to the alias email address are automatically
    # forwarded to the primary email address.
    #
    # **Use cases**
    #
    # Following are common uses cases for this API:
    #
    # - **Unified customer support**: Create multiple entry points (for
    #   example, support@example.com, help@example.com,
    #   customercare@example.com) that all forward to a single agent queue
    #   for streamlined management.
    # - **Department consolidation**: Forward emails from legacy department
    #   addresses (for example, sales@example.com, info@example.com) to a
    #   centralized customer service email during organizational
    #   restructuring.
    # - **Brand management**: Enable you to use familiar brand-specific
    #   email addresses that forward to the appropriate Connect Customer
    #   instance email address.
    #
    # **Important things to know**
    #
    # - Each email address can have a maximum of one alias. You cannot
    #   create multiple aliases for the same email address.
    # - If the alias email address already receives direct emails, it
    #   continues to receive direct emails plus forwarded emails.
    # - You cannot chain email aliases together (that is, create an alias of
    #   an alias).
    #
    # `AssociateEmailAddressAlias` does not return the following
    # information:
    #
    # - A confirmation of the alias relationship details (you must call
    #   [DescribeEmailAddress](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeEmailAddress.html)
    #   to verify).
    # - The timestamp of when the association occurred.
    # - The status of the forwarding configuration.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    #
    # **Related operations**
    #
    # - [DisassociateEmailAddressAlias](https://docs.aws.amazon.com/connect/latest/APIReference/API_DisassociateEmailAddressAlias.html):
    #   Removes the alias association between two email addresses in a
    #   Connect Customer instance.
    # - [DescribeEmailAddress](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeEmailAddress.html):
    #   View current alias configurations for an email address.
    # - [SearchEmailAddresses](https://docs.aws.amazon.com/connect/latest/APIReference/API_SearchEmailAddresses.html):
    #   Find email addresses and their alias relationships across an
    #   instance.
    # - [CreateEmailAddress](https://docs.aws.amazon.com/connect/latest/APIReference/API_CreateEmailAddress.html):
    #   Create new email addresses that can participate in alias
    #   relationships.
    # - [DeleteEmailAddress](https://docs.aws.amazon.com/connect/latest/APIReference/API_DeleteEmailAddress.html):
    #   Remove email addresses (automatically removes any alias
    #   relationships).
    # - [UpdateEmailAddressMetadata](https://docs.aws.amazon.com/connect/latest/APIReference/API_UpdateEmailAddressMetadata.html):
    #   Modify email address properties (does not affect alias
    #   relationships).
    rest_operation associate_email_address_alias, "AssociateEmailAddressAlias", ::AWS::Connect::AssociateEmailAddressAliasRequest, ::AWS::Connect::AssociateEmailAddressAliasResponse, "POST", "/email-addresses/{InstanceId}/{EmailAddressId}/associate-alias", path_shape: "AssociateEmailAddressAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Associates a connect resource to a flow.
    rest_operation associate_flow, "AssociateFlow", ::AWS::Connect::AssociateFlowRequest, ::AWS::Connect::AssociateFlowResponse, "PUT", "/flow-associations/{InstanceId}", path_shape: "AssociateFlowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Associates a set of hours of operations with another hours of
    # operation. For more information about inheriting overrides from parent
    # hours of operation, see [Hours of operation
    # overrides](https://docs.aws.amazon.com/connect/latest/adminguide/hours-of-operation-overrides.html)
    # in the Administrator Guide.
    rest_operation associate_hours_of_operations, "AssociateHoursOfOperations", ::AWS::Connect::AssociateHoursOfOperationsRequest, nil, "POST", "/hours-of-operations/{InstanceId}/{HoursOfOperationId}/associate-hours", return_type: Nil, path_shape: "AssociateHoursOfOperationsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConditionalOperationFailedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Associates a storage resource type for the first time. You can only
    # associate one type of storage configuration in a single call. This
    # means, for example, that you can't define an instance with multiple S3
    # buckets for storing chat transcripts.
    #
    # This API does not create a resource that doesn't exist. It only
    # associates it to the instance. Ensure that the resource being
    # specified in the storage configuration, like an S3 bucket, exists when
    # being used for association.
    rest_operation associate_instance_storage_config, "AssociateInstanceStorageConfig", ::AWS::Connect::AssociateInstanceStorageConfigRequest, ::AWS::Connect::AssociateInstanceStorageConfigResponse, "PUT", "/instance/{InstanceId}/storage-config", path_shape: "AssociateInstanceStorageConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Allows the specified Connect Customer instance to access the specified
    # Lambda function.
    rest_operation associate_lambda_function, "AssociateLambdaFunction", ::AWS::Connect::AssociateLambdaFunctionRequest, nil, "PUT", "/instance/{InstanceId}/lambda-function", return_type: Nil, path_shape: "AssociateLambdaFunctionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Allows the specified Connect Customer instance to access the specified
    # Amazon Lex V1 bot. This API only supports the association of Amazon
    # Lex V1 bots.
    rest_operation associate_lex_bot, "AssociateLexBot", ::AWS::Connect::AssociateLexBotRequest, nil, "PUT", "/instance/{InstanceId}/lex-bot", return_type: Nil, path_shape: "AssociateLexBotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Associates a flow with a phone number claimed to your Connect Customer
    # instance.
    #
    # **Important:**
    #
    # If the number is claimed to a traffic distribution group, and you are
    # calling this API using an instance in the Amazon Web Services Region
    # where the traffic distribution group was created, you can use either a
    # full phone number ARN or UUID value for the `PhoneNumberId` URI
    # request parameter. However, if the number is claimed to a traffic
    # distribution group and you are calling this API using an instance in
    # the alternate Amazon Web Services Region associated with the traffic
    # distribution group, you must provide a full phone number ARN. If a
    # UUID is provided in this scenario, you will receive a
    # `ResourceNotFoundException`.
    rest_operation associate_phone_number_contact_flow, "AssociatePhoneNumberContactFlow", ::AWS::Connect::AssociatePhoneNumberContactFlowRequest, nil, "PUT", "/phone-number/{PhoneNumberId}/contact-flow", return_type: Nil, path_shape: "AssociatePhoneNumberContactFlowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Associates a set of email addresses with a queue to enable agents to
    # select different "From" (system) email addresses when replying to
    # inbound email contacts or initiating outbound email contacts. This
    # allows agents to handle email contacts across different brands and
    # business units within the same queue.
    #
    # **Important things to know**
    #
    # - You can associate up to 49 additional email addresses with a single
    #   queue, plus 1 default outbound email address, for a total of 50.
    # - The email addresses must already exist in the Connect Customer
    #   instance before they can be associated with a queue.
    # - Agents will be able to select from these associated email addresses
    #   when handling email contacts in the queue.
    # - For inbound email contacts, agents can select from email addresses
    #   associated with the queue where the contact was accepted.
    # - For outbound email contacts, agents can select from email addresses
    #   associated with their default outbound queue configured in their
    #   routing profile.
    rest_operation associate_queue_email_addresses, "AssociateQueueEmailAddresses", ::AWS::Connect::AssociateQueueEmailAddressesRequest, nil, "POST", "/queues/{InstanceId}/{QueueId}/associate-email-addresses", return_type: Nil, path_shape: "AssociateQueueEmailAddressesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Associates a set of quick connects with a queue.
    rest_operation associate_queue_quick_connects, "AssociateQueueQuickConnects", ::AWS::Connect::AssociateQueueQuickConnectsRequest, nil, "POST", "/queues/{InstanceId}/{QueueId}/associate-quick-connects", return_type: Nil, path_shape: "AssociateQueueQuickConnectsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Associates a set of queues with a routing profile.
    rest_operation associate_routing_profile_queues, "AssociateRoutingProfileQueues", ::AWS::Connect::AssociateRoutingProfileQueuesRequest, nil, "POST", "/routing-profiles/{InstanceId}/{RoutingProfileId}/associate-queues", return_type: Nil, path_shape: "AssociateRoutingProfileQueuesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Associates a security key to the instance.
    rest_operation associate_security_key, "AssociateSecurityKey", ::AWS::Connect::AssociateSecurityKeyRequest, ::AWS::Connect::AssociateSecurityKeyResponse, "PUT", "/instance/{InstanceId}/security-key", path_shape: "AssociateSecurityKeyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Associate security profiles with an Entity in an Amazon Connect
    # instance.
    rest_operation associate_security_profiles, "AssociateSecurityProfiles", ::AWS::Connect::AssociateSecurityProfilesRequest, nil, "POST", "/associate-security-profiles/{InstanceId}", return_type: Nil, path_shape: "AssociateSecurityProfilesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConditionalOperationFailedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException]

    # Associates an agent with a traffic distribution group. This API can be
    # called only in the Region where the traffic distribution group is
    # created.
    rest_operation associate_traffic_distribution_group_user, "AssociateTrafficDistributionGroupUser", ::AWS::Connect::AssociateTrafficDistributionGroupUserRequest, ::AWS::Connect::AssociateTrafficDistributionGroupUserResponse, "PUT", "/traffic-distribution-group/{TrafficDistributionGroupId}/user", path_shape: "AssociateTrafficDistributionGroupUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Associates a set of proficiencies with a user.
    rest_operation associate_user_proficiencies, "AssociateUserProficiencies", ::AWS::Connect::AssociateUserProficienciesRequest, nil, "POST", "/users/{InstanceId}/{UserId}/associate-proficiencies", return_type: Nil, path_shape: "AssociateUserProficienciesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Associates a workspace with one or more users or routing profiles,
    # allowing them to access the workspace's configured views and pages.
    rest_operation associate_workspace, "AssociateWorkspace", ::AWS::Connect::AssociateWorkspaceRequest, ::AWS::Connect::AssociateWorkspaceResponse, "POST", "/workspaces/{InstanceId}/{WorkspaceId}/associate", path_shape: "AssociateWorkspaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Associates a list of analytics datasets for a given Connect Customer
    # instance to a target account. You can associate multiple datasets in a
    # single call.
    rest_operation batch_associate_analytics_data_set, "BatchAssociateAnalyticsDataSet", ::AWS::Connect::BatchAssociateAnalyticsDataSetRequest, ::AWS::Connect::BatchAssociateAnalyticsDataSetResponse, "PUT", "/analytics-data/instance/{InstanceId}/associations", path_shape: "BatchAssociateAnalyticsDataSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Creates values for attributes in a data table. The value may be a
    # default or it may be associated with a primary value. The value must
    # pass all customer defined validation as well as the default validation
    # for the value type. The operation must conform to Batch Operation API
    # Standards. Although the standard specifies that successful and failed
    # entities are listed separately in the response, authorization fails if
    # any primary values or attributes are unauthorized. The combination of
    # primary values and the attribute name serve as the identifier for the
    # individual item request.
    rest_operation batch_create_data_table_value, "BatchCreateDataTableValue", ::AWS::Connect::BatchCreateDataTableValueRequest, ::AWS::Connect::BatchCreateDataTableValueResponse, "POST", "/data-tables/{InstanceId}/{DataTableId}/values/create", path_shape: "BatchCreateDataTableValueRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Deletes multiple values from a data table. API users may delete values
    # at any time. When deletion is requested from the admin website, a
    # warning is shown alerting the user of the most recent time the
    # attribute and its values were accessed. System managed values are not
    # deletable by customers.
    rest_operation batch_delete_data_table_value, "BatchDeleteDataTableValue", ::AWS::Connect::BatchDeleteDataTableValueRequest, ::AWS::Connect::BatchDeleteDataTableValueResponse, "POST", "/data-tables/{InstanceId}/{DataTableId}/values/delete", path_shape: "BatchDeleteDataTableValueRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves multiple values from a data table without evaluating
    # expressions. Returns the raw stored values along with metadata such as
    # lock versions and modification timestamps. "Describe" is a deprecated
    # term but is allowed to maintain consistency with existing operations.
    rest_operation batch_describe_data_table_value, "BatchDescribeDataTableValue", ::AWS::Connect::BatchDescribeDataTableValueRequest, ::AWS::Connect::BatchDescribeDataTableValueResponse, "POST", "/data-tables/{InstanceId}/{DataTableId}/values/describe", path_shape: "BatchDescribeDataTableValueRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Removes a list of analytics datasets associated with a given Connect
    # Customer instance. You can disassociate multiple datasets in a single
    # call.
    rest_operation batch_disassociate_analytics_data_set, "BatchDisassociateAnalyticsDataSet", ::AWS::Connect::BatchDisassociateAnalyticsDataSetRequest, ::AWS::Connect::BatchDisassociateAnalyticsDataSetResponse, "POST", "/analytics-data/instance/{InstanceId}/associations", path_shape: "BatchDisassociateAnalyticsDataSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Allows you to retrieve metadata about multiple attached files on an
    # associated resource. Each attached file provided in the input list
    # must be associated with the input AssociatedResourceArn.
    rest_operation batch_get_attached_file_metadata, "BatchGetAttachedFileMetadata", ::AWS::Connect::BatchGetAttachedFileMetadataRequest, ::AWS::Connect::BatchGetAttachedFileMetadataResponse, "POST", "/attached-files/{InstanceId}", path_shape: "BatchGetAttachedFileMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieve the flow associations for the given resources.
    rest_operation batch_get_flow_association, "BatchGetFlowAssociation", ::AWS::Connect::BatchGetFlowAssociationRequest, ::AWS::Connect::BatchGetFlowAssociationResponse, "POST", "/flow-associations-batch/{InstanceId}", path_shape: "BatchGetFlowAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Note:**
    #
    # Only the Connect Customer outbound campaigns service principal is
    # allowed to assume a role in your account and call this API.
    #
    # Allows you to create a batch of contacts in Connect Customer. The
    # outbound campaigns capability ingests dial requests via the
    # [PutDialRequestBatch](https://docs.aws.amazon.com/connect-outbound/latest/APIReference/API_PutDialRequestBatch.html)
    # API. It then uses BatchPutContact to create contacts corresponding to
    # those dial requests. If agents are available, the dial requests are
    # dialed out, which results in a voice call. The resulting voice call
    # uses the same contactId that was created by BatchPutContact.
    rest_operation batch_put_contact, "BatchPutContact", ::AWS::Connect::BatchPutContactRequest, ::AWS::Connect::BatchPutContactResponse, "PUT", "/contact/batch/{InstanceId}", path_shape: "BatchPutContactRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidRequestException, LimitExceededException, ResourceNotFoundException],
      idempotency_token: true

    # Updates multiple data table values using all properties from
    # BatchCreateDataTableValue. System managed values are not modifiable by
    # customers. The operation requires proper lock versions to prevent
    # concurrent modification conflicts.
    rest_operation batch_update_data_table_value, "BatchUpdateDataTableValue", ::AWS::Connect::BatchUpdateDataTableValueRequest, ::AWS::Connect::BatchUpdateDataTableValueResponse, "POST", "/data-tables/{InstanceId}/{DataTableId}/values/update", path_shape: "BatchUpdateDataTableValueRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Claims an available phone number to your Connect Customer instance or
    # traffic distribution group. You can call this API only in the same
    # Amazon Web Services Region where the Connect Customer instance or
    # traffic distribution group was created.
    #
    # For more information about how to use this operation, see [Claim a
    # phone number in your
    # country](https://docs.aws.amazon.com/connect/latest/adminguide/claim-phone-number.html)
    # and [Claim phone numbers to traffic distribution
    # groups](https://docs.aws.amazon.com/connect/latest/adminguide/claim-phone-numbers-traffic-distribution-groups.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # **Important:**
    #
    # You can call the
    # [SearchAvailablePhoneNumbers](https://docs.aws.amazon.com/connect/latest/APIReference/API_SearchAvailablePhoneNumbers.html)
    # API for available phone numbers that you can claim. Call the
    # [DescribePhoneNumber](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribePhoneNumber.html)
    # API to verify the status of a previous
    # [ClaimPhoneNumber](https://docs.aws.amazon.com/connect/latest/APIReference/API_ClaimPhoneNumber.html)
    # operation.
    #
    # If you plan to claim and release numbers frequently, contact us for a
    # service quota exception. Otherwise, it is possible you will be blocked
    # from claiming and releasing any more numbers until up to 180 days past
    # the oldest number released has expired.
    #
    # By default you can claim and release up to 200% of your maximum number
    # of active phone numbers. If you claim and release phone numbers using
    # the UI or API during a rolling 180 day cycle that exceeds 200% of your
    # phone number service level quota, you will be blocked from claiming
    # any more numbers until 180 days past the oldest number released has
    # expired.
    #
    # For example, if you already have 99 claimed numbers and a service
    # level quota of 99 phone numbers, and in any 180 day period you release
    # 99, claim 99, and then release 99, you will have exceeded the 200%
    # limit. At that point you are blocked from claiming any more numbers
    # until you open an Amazon Web Services support ticket.
    rest_operation claim_phone_number, "ClaimPhoneNumber", ::AWS::Connect::ClaimPhoneNumberRequest, ::AWS::Connect::ClaimPhoneNumberResponse, "POST", "/phone-number/claim",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Allows you to confirm that the attached file has been uploaded using
    # the pre-signed URL provided in the StartAttachedFileUpload API.
    rest_operation complete_attached_file_upload, "CompleteAttachedFileUpload", ::AWS::Connect::CompleteAttachedFileUploadRequest, ::AWS::Connect::CompleteAttachedFileUploadResponse, "POST", "/attached-files/{InstanceId}/{FileId}", path_shape: "CompleteAttachedFileUploadRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Creates an agent status for the specified Connect Customer instance.
    rest_operation create_agent_status, "CreateAgentStatus", ::AWS::Connect::CreateAgentStatusRequest, ::AWS::Connect::CreateAgentStatusResponse, "PUT", "/agent-status/{InstanceId}", path_shape: "CreateAgentStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates an analytics dashboard for the specified Connect Customer
    # instance. A dashboard contains data segments, optional filters and
    # filter options, and a list of widgets. Each widget is either a link to
    # a saved analytics widget or an inline widget that is defined in the
    # dashboard itself.
    rest_operation create_analytics_dashboard, "CreateAnalyticsDashboard", ::AWS::Connect::CreateAnalyticsDashboardRequest, ::AWS::Connect::CreateAnalyticsDashboardResponse, "PUT", "/analytics-dashboards/{InstanceId}", path_shape: "CreateAnalyticsDashboardRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceConflictException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Creates an analytics widget for the specified Connect Customer
    # instance. A widget defines the metrics, groupings, data segments,
    # filters, and presentation of a visualization. You can link a saved
    # widget from one or more dashboards.
    rest_operation create_analytics_widget, "CreateAnalyticsWidget", ::AWS::Connect::CreateAnalyticsWidgetRequest, ::AWS::Connect::CreateAnalyticsWidgetResponse, "PUT", "/analytics-widgets/{InstanceId}", path_shape: "CreateAnalyticsWidgetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, LimitExceededException, ResourceConflictException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Creates an attached file for a completed voice contact by copying a
    # recording from a source S3 URI into Connect Customer managed storage.
    # Use this API to attach voice recordings to contacts for downstream
    # processing such as conversational analytics.
    #
    # **Important:**
    #
    # The `AssociatedResourceArn` must be the ARN of a completed voice
    # contact, `FileUseCaseType` must be set to `VOICE_RECORDING`, and
    # `FileSourceUri` must be a valid S3 URI.
    #
    # **Note:**
    #
    # For example, you can call `CreateContact`, then `CreateAttachedFile`,
    # then `StartContactConversationalAnalyticsJob` to create a contact,
    # attach a recording, and run post-call analytics.
    rest_operation create_attached_file, "CreateAttachedFile", ::AWS::Connect::CreateAttachedFileRequest, ::AWS::Connect::CreateAttachedFileResponse, "PUT", "/attached-files/{InstanceId}/files", path_shape: "CreateAttachedFileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Creates an authorization code for the specified Connect Customer
    # instance. The authorization code can be used to establish a session
    # with scoped permissions defined by the specified scope parameters.
    rest_operation create_auth_code, "CreateAuthCode", ::AWS::Connect::CreateAuthCodeRequest, ::AWS::Connect::CreateAuthCodeResponse, "POST", "/auth/code/{InstanceId}", path_shape: "CreateAuthCodeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # **Important:**
    #
    # Only the VOICE, EMAIL, and TASK channels are supported.
    #
    # - For VOICE: The supported initiation method is `TRANSFER`. The
    #   contacts created with this initiation method have a subtype
    #   `connect:ExternalAudio`.
    # - For EMAIL: The supported initiation methods are `OUTBOUND`,
    #   `AGENT_REPLY`, and `FLOW`.
    # - For TASK: The supported initiation method is `API`. Contacts created
    #   with this API have a sub-type of `connect:ExternalTask`.
    #
    # Creates a new VOICE, EMAIL, or TASK contact.
    #
    # After a contact is created, you can move it to the desired state by
    # using the `InitiateAs` parameter. While you can use API to create task
    # contacts that are in the `COMPLETED` state, you must contact Amazon
    # Web Services Support before using it for bulk import use cases. Bulk
    # import causes your requests to be throttled or fail if your
    # CreateContact limits aren't high enough.
    rest_operation create_contact, "CreateContact", ::AWS::Connect::CreateContactRequest, ::AWS::Connect::CreateContactResponse, "PUT", "/contact/create-contact",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, IdempotencyException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Creates a flow for the specified Connect Customer instance.
    #
    # You can also create and update flows using the [Connect Customer Flow
    # language](https://docs.aws.amazon.com/connect/latest/APIReference/flow-language.html).
    rest_operation create_contact_flow, "CreateContactFlow", ::AWS::Connect::CreateContactFlowRequest, ::AWS::Connect::CreateContactFlowResponse, "PUT", "/contact-flows/{InstanceId}", path_shape: "CreateContactFlowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidContactFlowException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates a named alias that points to a specific version of a flow.
    rest_operation create_contact_flow_alias, "CreateContactFlowAlias", ::AWS::Connect::CreateContactFlowAliasRequest, ::AWS::Connect::CreateContactFlowAliasResponse, "PUT", "/contact-flows/{InstanceId}/{ContactFlowId}/alias", path_shape: "CreateContactFlowAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates a flow module for the specified Connect Customer instance.
    rest_operation create_contact_flow_module, "CreateContactFlowModule", ::AWS::Connect::CreateContactFlowModuleRequest, ::AWS::Connect::CreateContactFlowModuleResponse, "PUT", "/contact-flow-modules/{InstanceId}", path_shape: "CreateContactFlowModuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, IdempotencyException, InternalServiceException, InvalidContactFlowModuleException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Creates a named alias that points to a specific version of a contact
    # flow module.
    rest_operation create_contact_flow_module_alias, "CreateContactFlowModuleAlias", ::AWS::Connect::CreateContactFlowModuleAliasRequest, ::AWS::Connect::CreateContactFlowModuleAliasResponse, "PUT", "/contact-flow-modules/{InstanceId}/{ContactFlowModuleId}/alias", path_shape: "CreateContactFlowModuleAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates an immutable snapshot of a contact flow module, preserving its
    # content and settings at a specific point in time for version control
    # and rollback capabilities.
    rest_operation create_contact_flow_module_version, "CreateContactFlowModuleVersion", ::AWS::Connect::CreateContactFlowModuleVersionRequest, ::AWS::Connect::CreateContactFlowModuleVersionResponse, "PUT", "/contact-flow-modules/{InstanceId}/{ContactFlowModuleId}/version", path_shape: "CreateContactFlowModuleVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Publishes a new version of the flow provided. Versions are immutable
    # and monotonically increasing. If the `FlowContentSha256` provided is
    # different from the `FlowContentSha256` of the `$LATEST` published flow
    # content, then an error is returned.
    rest_operation create_contact_flow_version, "CreateContactFlowVersion", ::AWS::Connect::CreateContactFlowVersionRequest, ::AWS::Connect::CreateContactFlowVersionResponse, "PUT", "/contact-flows/{InstanceId}/{ContactFlowId}/version", path_shape: "CreateContactFlowVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates a new data table with the specified properties. Supports the
    # creation of all table properties except for attributes and values. A
    # table with no attributes and values is a valid state for a table. The
    # number of tables per instance is limited to 100 per instance.
    # Customers can request an increase by using Amazon Web Services Service
    # Quotas.
    rest_operation create_data_table, "CreateDataTable", ::AWS::Connect::CreateDataTableRequest, ::AWS::Connect::CreateDataTableResponse, "PUT", "/data-tables/{InstanceId}", path_shape: "CreateDataTableRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Adds an attribute to an existing data table. Creating a new primary
    # attribute uses the empty value for the specified value type for all
    # existing records. This should not affect uniqueness of published data
    # tables since the existing primary values will already be unique.
    # Creating attributes does not create any values. System managed tables
    # may not allow customers to create new attributes.
    rest_operation create_data_table_attribute, "CreateDataTableAttribute", ::AWS::Connect::CreateDataTableAttributeRequest, ::AWS::Connect::CreateDataTableAttributeResponse, "PUT", "/data-tables/{InstanceId}/{DataTableId}/attributes", path_shape: "CreateDataTableAttributeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Create new email address in the specified Connect Customer instance.
    # For more information about email addresses, see [Create email
    # addresses](https://docs.aws.amazon.com/connect/latest/adminguide/create-email-address1.html)
    # in the Connect Customer Administrator Guide.
    rest_operation create_email_address, "CreateEmailAddress", ::AWS::Connect::CreateEmailAddressRequest, ::AWS::Connect::CreateEmailAddressResponse, "PUT", "/email-addresses/{InstanceId}", path_shape: "CreateEmailAddressRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, IdempotencyException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Creates an evaluation form in the specified Connect Customer instance.
    # The form can be used to define questions related to agent performance,
    # and create sections to organize such questions. Question and section
    # identifiers cannot be duplicated within the same evaluation form.
    rest_operation create_evaluation_form, "CreateEvaluationForm", ::AWS::Connect::CreateEvaluationFormRequest, ::AWS::Connect::CreateEvaluationFormResponse, "PUT", "/evaluation-forms/{InstanceId}", path_shape: "CreateEvaluationFormRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Creates an extraction definition in the specified Connect Customer
    # instance. An extraction definition specifies how structured data is
    # extracted from customer interactions using generative AI, including
    # the prompt hint that guides extraction and the behavior when a value
    # cannot be found.
    rest_operation create_extraction_definition, "CreateExtractionDefinition", ::AWS::Connect::CreateExtractionDefinitionRequest, ::AWS::Connect::CreateExtractionDefinitionResponse, "POST", "/extraction-definitions/{InstanceId}", path_shape: "CreateExtractionDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Creates hours of operation.
    rest_operation create_hours_of_operation, "CreateHoursOfOperation", ::AWS::Connect::CreateHoursOfOperationRequest, ::AWS::Connect::CreateHoursOfOperationResponse, "PUT", "/hours-of-operations/{InstanceId}", path_shape: "CreateHoursOfOperationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Creates an hours of operation override in a Connect Customer hours of
    # operation resource.
    rest_operation create_hours_of_operation_override, "CreateHoursOfOperationOverride", ::AWS::Connect::CreateHoursOfOperationOverrideRequest, ::AWS::Connect::CreateHoursOfOperationOverrideResponse, "PUT", "/hours-of-operations/{InstanceId}/{HoursOfOperationId}/overrides", path_shape: "CreateHoursOfOperationOverrideRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Initiates a Connect Customer instance with all the supported channels
    # enabled. It does not attach any storage, such as Amazon Simple Storage
    # Service (Amazon S3) or Amazon Kinesis. It also does not allow for any
    # configurations on features, such as Contact Lens for Connect Customer.
    #
    # For more information, see [Create a Connect Customer
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-instances.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # Connect Customer enforces a limit on the total number of instances
    # that you can create or delete in 30 days. If you exceed this limit,
    # you will get an error message indicating there has been an excessive
    # number of attempts at creating or deleting instances. You must wait 30
    # days before you can restart creating and deleting instances in your
    # account.
    rest_operation create_instance, "CreateInstance", ::AWS::Connect::CreateInstanceRequest, ::AWS::Connect::CreateInstanceResponse, "PUT", "/instance",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Creates an Amazon Web Services resource association with a Connect
    # Customer instance.
    rest_operation create_integration_association, "CreateIntegrationAssociation", ::AWS::Connect::CreateIntegrationAssociationRequest, ::AWS::Connect::CreateIntegrationAssociationResponse, "PUT", "/instance/{InstanceId}/integration-associations", path_shape: "CreateIntegrationAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Creates a new metric definition for the specified Connect Customer
    # instance. You can create custom metrics that use formulas referencing
    # existing Amazon Web Services-managed metrics, optionally with filters
    # applied.
    rest_operation create_metric, "CreateMetric", ::AWS::Connect::CreateMetricRequest, ::AWS::Connect::CreateMetricResponse, "PUT", "/metrics/definitions/{InstanceId}", path_shape: "CreateMetricRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Creates a new notification to be delivered to specified recipients.
    # Notifications can include localized content with links, and an
    # optional expiration time. Recipients can be specified as individual
    # user ARNs or instance ARNs to target all users in an instance.
    rest_operation create_notification, "CreateNotification", ::AWS::Connect::CreateNotificationRequest, ::AWS::Connect::CreateNotificationResponse, "PUT", "/notifications/{InstanceId}", path_shape: "CreateNotificationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Adds a new participant into an on-going chat contact or webRTC call.
    # For more information, see [Customize chat flow experiences by
    # integrating custom
    # participants](https://docs.aws.amazon.com/connect/latest/adminguide/chat-customize-flow.html)
    # or [Enable multi-user web, in-app, and video
    # calling](https://docs.aws.amazon.com/connect/latest/adminguide/enable-multiuser-inapp.html).
    rest_operation create_participant, "CreateParticipant", ::AWS::Connect::CreateParticipantRequest, ::AWS::Connect::CreateParticipantResponse, "POST", "/contact/create-participant",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Enables rehydration of chats for the lifespan of a contact. For more
    # information about chat rehydration, see [Enable persistent
    # chat](https://docs.aws.amazon.com/connect/latest/adminguide/chat-persistence.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation create_persistent_contact_association, "CreatePersistentContactAssociation", ::AWS::Connect::CreatePersistentContactAssociationRequest, ::AWS::Connect::CreatePersistentContactAssociationResponse, "POST", "/contact/persistent-contact-association/{InstanceId}/{InitialContactId}", path_shape: "CreatePersistentContactAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Creates a new predefined attribute for the specified Connect Customer
    # instance. A *predefined attribute* is made up of a name and a value.
    #
    # For the predefined attributes per instance quota, see [Connect
    # Customer
    # quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#connect-quotas).
    #
    # **Use cases**
    #
    # Following are common uses cases for this API:
    #
    # - Create an attribute for routing proficiency (for example, agent
    #   certification) that has predefined values (for example, a list of
    #   possible certifications). For more information, see [Create
    #   predefined attributes for routing contacts to
    #   agents](https://docs.aws.amazon.com/connect/latest/adminguide/predefined-attributes.html).
    # - Create an attribute for business unit name that has a list of
    #   predefined business unit names used in your organization. This is a
    #   use case where information for a contact varies between transfers or
    #   conferences. For more information, see [Use contact segment
    #   attributes](https://docs.aws.amazon.com/connect/latest/adminguide/use-contact-segment-attributes.html).
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation create_predefined_attribute, "CreatePredefinedAttribute", ::AWS::Connect::CreatePredefinedAttributeRequest, nil, "PUT", "/predefined-attributes/{InstanceId}", return_type: Nil, path_shape: "CreatePredefinedAttributeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates a prompt. For more information about prompts, such as
    # supported file types and maximum length, see [Create
    # prompts](https://docs.aws.amazon.com/connect/latest/adminguide/prompts.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation create_prompt, "CreatePrompt", ::AWS::Connect::CreatePromptRequest, ::AWS::Connect::CreatePromptResponse, "PUT", "/prompts/{InstanceId}", path_shape: "CreatePromptRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ThrottlingException]

    # Creates registration for a device token and a chat contact to receive
    # real-time push notifications. For more information about push
    # notifications, see [Set up push notifications in Connect Customer for
    # mobile
    # chat](https://docs.aws.amazon.com/connect/latest/adminguide/enable-push-notifications-for-mobile-chat.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation create_push_notification_registration, "CreatePushNotificationRegistration", ::AWS::Connect::CreatePushNotificationRegistrationRequest, ::AWS::Connect::CreatePushNotificationRegistrationResponse, "PUT", "/push-notification/{InstanceId}/registrations", path_shape: "CreatePushNotificationRegistrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Creates a new queue for the specified Connect Customer instance.
    #
    # **Important:**
    #
    # - If the phone number is claimed to a traffic distribution group that
    #   was created in the same Region as the Connect Customer instance
    #   where you are calling this API, then you can use a full phone number
    #   ARN or a UUID for `OutboundCallerIdNumberId`. However, if the phone
    #   number is claimed to a traffic distribution group that is in one
    #   Region, and you are calling this API from an instance in another
    #   Amazon Web Services Region that is associated with the traffic
    #   distribution group, you must provide a full phone number ARN. If a
    #   UUID is provided in this scenario, you will receive a
    #   `ResourceNotFoundException`.
    # - Only use the phone number ARN format that doesn't contain `instance`
    #   in the path, for example,
    #   `arn:aws:connect:us-east-1:1234567890:phone-number/uuid`. This is
    #   the same ARN format that is returned when you call the
    #   [ListPhoneNumbersV2](https://docs.aws.amazon.com/connect/latest/APIReference/API_ListPhoneNumbersV2.html)
    #   API.
    # - If you plan to use IAM policies to allow/deny access to this API for
    #   phone number resources claimed to a traffic distribution group, see
    #   [Allow or Deny queue API actions for phone numbers in a replica
    #   Region](https://docs.aws.amazon.com/connect/latest/adminguide/security_iam_resource-level-policy-examples.html#allow-deny-queue-actions-replica-region).
    rest_operation create_queue, "CreateQueue", ::AWS::Connect::CreateQueueRequest, ::AWS::Connect::CreateQueueResponse, "PUT", "/queues/{InstanceId}", path_shape: "CreateQueueRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates a quick connect for the specified Connect Customer instance.
    rest_operation create_quick_connect, "CreateQuickConnect", ::AWS::Connect::CreateQuickConnectRequest, ::AWS::Connect::CreateQuickConnectResponse, "PUT", "/quick-connects/{InstanceId}", path_shape: "CreateQuickConnectRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates a new routing profile.
    rest_operation create_routing_profile, "CreateRoutingProfile", ::AWS::Connect::CreateRoutingProfileRequest, ::AWS::Connect::CreateRoutingProfileResponse, "PUT", "/routing-profiles/{InstanceId}", path_shape: "CreateRoutingProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates a rule for the specified Connect Customer instance.
    #
    # Use the [Rules Function
    # language](https://docs.aws.amazon.com/connect/latest/APIReference/connect-rules-language.html)
    # to code conditions for the rule.
    rest_operation create_rule, "CreateRule", ::AWS::Connect::CreateRuleRequest, ::AWS::Connect::CreateRuleResponse, "POST", "/rules/{InstanceId}", path_shape: "CreateRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Creates a security profile.
    #
    # For information about security profiles, see [Security
    # Profiles](https://docs.aws.amazon.com/connect/latest/adminguide/connect-security-profiles.html)
    # in the *Connect Customer Administrator Guide*. For a mapping of the
    # API name and user interface name of the security profile permissions,
    # see [List of security profile
    # permissions](https://docs.aws.amazon.com/connect/latest/adminguide/security-profile-list.html).
    rest_operation create_security_profile, "CreateSecurityProfile", ::AWS::Connect::CreateSecurityProfileRequest, ::AWS::Connect::CreateSecurityProfileResponse, "PUT", "/security-profiles/{InstanceId}", path_shape: "CreateSecurityProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates a new task template in the specified Connect Customer
    # instance.
    rest_operation create_task_template, "CreateTaskTemplate", ::AWS::Connect::CreateTaskTemplateRequest, ::AWS::Connect::CreateTaskTemplateResponse, "PUT", "/instance/{InstanceId}/task/template", path_shape: "CreateTaskTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, PropertyValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Creates a test case with its content and metadata for the specified
    # Amazon Connect instance.
    rest_operation create_test_case, "CreateTestCase", ::AWS::Connect::CreateTestCaseRequest, ::AWS::Connect::CreateTestCaseResponse, "PUT", "/test-cases/{InstanceId}", path_shape: "CreateTestCaseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, IdempotencyException, InternalServiceException, InvalidParameterException, InvalidRequestException, InvalidTestCaseException, LimitExceededException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Creates a traffic distribution group given a Connect Customer instance
    # that has been replicated.
    #
    # **Note:**
    #
    # The `SignInConfig` distribution is available only on a default
    # `TrafficDistributionGroup` (see the `IsDefault` parameter in the
    # [TrafficDistributionGroup](https://docs.aws.amazon.com/connect/latest/APIReference/API_TrafficDistributionGroup.html)
    # data type). If you call `UpdateTrafficDistribution` with a modified
    # `SignInConfig` and a non-default `TrafficDistributionGroup`, an
    # `InvalidRequestException` is returned.
    #
    # For more information about creating traffic distribution groups, see
    # [Set up traffic distribution
    # groups](https://docs.aws.amazon.com/connect/latest/adminguide/setup-traffic-distribution-groups.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation create_traffic_distribution_group, "CreateTrafficDistributionGroup", ::AWS::Connect::CreateTrafficDistributionGroupRequest, ::AWS::Connect::CreateTrafficDistributionGroupResponse, "PUT", "/traffic-distribution-group",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ResourceNotReadyException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Creates a use case for an integration association.
    rest_operation create_use_case, "CreateUseCase", ::AWS::Connect::CreateUseCaseRequest, ::AWS::Connect::CreateUseCaseResponse, "PUT", "/instance/{InstanceId}/integration-associations/{IntegrationAssociationId}/use-cases", path_shape: "CreateUseCaseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Creates a user account for the specified Connect Customer instance.
    #
    # **Important:**
    #
    # Certain
    # [UserIdentityInfo](https://docs.aws.amazon.com/connect/latest/APIReference/API_UserIdentityInfo.html)
    # parameters are required in some situations. For example, `Email`,
    # `FirstName` and `LastName` are required if you are using Connect
    # Customer or SAML for identity management.
    #
    # **Note:**
    #
    # Fields in `PhoneConfig` cannot be set simultaneously with their
    # corresponding channel-specific configuration parameters. Specifically:
    #
    # - `PhoneConfig.AutoAccept` conflicts with `AutoAcceptConfigs`
    # - `PhoneConfig.AfterContactWorkTimeLimit` conflicts with
    #   `AfterContactWorkConfigs`
    # - `PhoneConfig.PhoneType` and `PhoneConfig.PhoneNumber` conflict with
    #   `PhoneNumberConfigs`
    # - `PhoneConfig.PersistentConnection` conflicts with
    #   `PersistentConnectionConfigs`
    #
    # We recommend using channel-specific parameters such as
    # `AutoAcceptConfigs`, `AfterContactWorkConfigs`, `PhoneNumberConfigs`,
    # `PersistentConnectionConfigs`, and `VoiceEnhancementConfigs` for
    # per-channel configuration.
    #
    # For information about how to create users using the Connect Customer
    # admin website, see [Add
    # Users](https://docs.aws.amazon.com/connect/latest/adminguide/user-management.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation create_user, "CreateUser", ::AWS::Connect::CreateUserRequest, ::AWS::Connect::CreateUserResponse, "PUT", "/users/{InstanceId}", path_shape: "CreateUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates a new user hierarchy group.
    rest_operation create_user_hierarchy_group, "CreateUserHierarchyGroup", ::AWS::Connect::CreateUserHierarchyGroupRequest, ::AWS::Connect::CreateUserHierarchyGroupResponse, "PUT", "/user-hierarchy-groups/{InstanceId}", path_shape: "CreateUserHierarchyGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates a new view with the possible status of `SAVED` or `PUBLISHED`.
    #
    # The views will have a unique name for each connect instance.
    #
    # It performs basic content validation if the status is `SAVED` or full
    # content validation if the status is set to `PUBLISHED`. An error is
    # returned if validation fails. It associates either the `$SAVED`
    # qualifier or both of the `$SAVED` and `$LATEST` qualifiers with the
    # provided view content based on the status. The view is idempotent if
    # ClientToken is provided.
    rest_operation create_view, "CreateView", ::AWS::Connect::CreateViewRequest, ::AWS::Connect::CreateViewResponse, "PUT", "/views/{InstanceId}", path_shape: "CreateViewRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Publishes a new version of the view identifier.
    #
    # Versions are immutable and monotonically increasing.
    #
    # It returns the highest version if there is no change in content
    # compared to that version. An error is displayed if the supplied
    # ViewContentSha256 is different from the ViewContentSha256 of the
    # `$LATEST` alias.
    rest_operation create_view_version, "CreateViewVersion", ::AWS::Connect::CreateViewVersionRequest, ::AWS::Connect::CreateViewVersionResponse, "PUT", "/views/{InstanceId}/{ViewId}/versions", path_shape: "CreateViewVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Creates a custom vocabulary associated with your Connect Customer
    # instance. You can set a custom vocabulary to be your default
    # vocabulary for a given language. Contact Lens for Connect Customer
    # uses the default vocabulary in post-call and real-time contact
    # analysis sessions for that language.
    rest_operation create_vocabulary, "CreateVocabulary", ::AWS::Connect::CreateVocabularyRequest, ::AWS::Connect::CreateVocabularyResponse, "POST", "/vocabulary/{InstanceId}", path_shape: "CreateVocabularyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Creates a workspace that defines the user experience by mapping views
    # to pages. Workspaces can be assigned to users or routing profiles.
    rest_operation create_workspace, "CreateWorkspace", ::AWS::Connect::CreateWorkspaceRequest, ::AWS::Connect::CreateWorkspaceResponse, "PUT", "/workspaces/{InstanceId}", path_shape: "CreateWorkspaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Associates a view with a page in a workspace, defining what users see
    # when they navigate to that page.
    rest_operation create_workspace_page, "CreateWorkspacePage", ::AWS::Connect::CreateWorkspacePageRequest, ::AWS::Connect::CreateWorkspacePageResponse, "PUT", "/workspaces/{InstanceId}/{WorkspaceId}/pages", path_shape: "CreateWorkspacePageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Deactivates an evaluation form in the specified Connect Customer
    # instance. After a form is deactivated, it is no longer available for
    # users to start new evaluations based on the form.
    rest_operation deactivate_evaluation_form, "DeactivateEvaluationForm", ::AWS::Connect::DeactivateEvaluationFormRequest, ::AWS::Connect::DeactivateEvaluationFormResponse, "POST", "/evaluation-forms/{InstanceId}/{EvaluationFormId}/deactivate", path_shape: "DeactivateEvaluationFormRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Deletes all active sessions for the specified entity in the specified
    # Connect Customer instance. The operation supports only the `USER`
    # entity type, so you can use it to sign out all of a user's active
    # sessions. Use it when you need to end a user's access right away, for
    # example when they leave your organization or you suspect that their
    # credentials are compromised.
    rest_operation delete_all_entity_sessions, "DeleteAllEntitySessions", ::AWS::Connect::DeleteAllEntitySessionsRequest, ::AWS::Connect::DeleteAllEntitySessionsResponse, "POST", "/auth/sessions/delete-all-entity-sessions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes an analytics dashboard from the specified Connect Customer
    # instance.
    rest_operation delete_analytics_dashboard, "DeleteAnalyticsDashboard", ::AWS::Connect::DeleteAnalyticsDashboardRequest, ::AWS::Connect::DeleteAnalyticsDashboardResponse, "DELETE", "/analytics-dashboards/{InstanceId}/{DashboardId}", path_shape: "DeleteAnalyticsDashboardRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Deletes an analytics widget from the specified Connect Customer
    # instance. This operation fails with `ResourceInUseException` if the
    # widget is linked from a dashboard.
    rest_operation delete_analytics_widget, "DeleteAnalyticsWidget", ::AWS::Connect::DeleteAnalyticsWidgetRequest, ::AWS::Connect::DeleteAnalyticsWidgetResponse, "DELETE", "/analytics-widgets/{InstanceId}/{WidgetId}", path_shape: "DeleteAnalyticsWidgetRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException]

    # Deletes an attached file along with the underlying S3 Object.
    #
    # **Important:**
    #
    # The attached file is **permanently deleted** if S3 bucket versioning
    # is not enabled.
    rest_operation delete_attached_file, "DeleteAttachedFile", ::AWS::Connect::DeleteAttachedFileRequest, ::AWS::Connect::DeleteAttachedFileResponse, "DELETE", "/attached-files/{InstanceId}/{FileId}", path_shape: "DeleteAttachedFileRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the specified fields containing personally identifiable
    # information (PII) from a contact in the specified Connect Customer
    # instance. We redact PII (such as customer endpoints, additional email
    # recipients, and the email subject) from the contact and its associated
    # contact trace record (CTR). The contact must be in a terminated state.
    #
    # **Important:**
    #
    # **This deletion is permanent and cannot be undone.** Performing this
    # operation permanently deletes the specified PII. There is no retention
    # period; you cannot recover the data after deletion. We remove only the
    # fields that Connect Customer identifies and stores as PII. Any PII
    # that you place in fields outside the scope of this operation remains
    # your responsibility to remove.
    rest_operation delete_contact_data, "DeleteContactData", ::AWS::Connect::DeleteContactDataRequest, ::AWS::Connect::DeleteContactDataResponse, "POST", "/contact/delete/{InstanceId}/{ContactId}", path_shape: "DeleteContactDataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ContactNotTerminatedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a contact evaluation in the specified Connect Customer
    # instance.
    rest_operation delete_contact_evaluation, "DeleteContactEvaluation", ::AWS::Connect::DeleteContactEvaluationRequest, nil, "DELETE", "/contact-evaluations/{InstanceId}/{EvaluationId}", return_type: Nil, path_shape: "DeleteContactEvaluationRequest",
      errors: [InternalServiceException, InvalidParameterException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Deletes a flow for the specified Connect Customer instance.
    rest_operation delete_contact_flow, "DeleteContactFlow", ::AWS::Connect::DeleteContactFlowRequest, ::AWS::Connect::DeleteContactFlowResponse, "DELETE", "/contact-flows/{InstanceId}/{ContactFlowId}", path_shape: "DeleteContactFlowRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes an alias from a flow without deleting the version that the
    # alias points to.
    rest_operation delete_contact_flow_alias, "DeleteContactFlowAlias", ::AWS::Connect::DeleteContactFlowAliasRequest, ::AWS::Connect::DeleteContactFlowAliasResponse, "DELETE", "/contact-flows/{InstanceId}/{ContactFlowId}/alias/{AliasId}", path_shape: "DeleteContactFlowAliasRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the specified flow module.
    rest_operation delete_contact_flow_module, "DeleteContactFlowModule", ::AWS::Connect::DeleteContactFlowModuleRequest, ::AWS::Connect::DeleteContactFlowModuleResponse, "DELETE", "/contact-flow-modules/{InstanceId}/{ContactFlowModuleId}", path_shape: "DeleteContactFlowModuleRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Removes an alias reference, breaking the named connection to the
    # underlying module version without affecting the version itself.
    rest_operation delete_contact_flow_module_alias, "DeleteContactFlowModuleAlias", ::AWS::Connect::DeleteContactFlowModuleAliasRequest, ::AWS::Connect::DeleteContactFlowModuleAliasResponse, "DELETE", "/contact-flow-modules/{InstanceId}/{ContactFlowModuleId}/alias/{AliasId}", path_shape: "DeleteContactFlowModuleAliasRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Removes a specific version of a contact flow module.
    rest_operation delete_contact_flow_module_version, "DeleteContactFlowModuleVersion", ::AWS::Connect::DeleteContactFlowModuleVersionRequest, ::AWS::Connect::DeleteContactFlowModuleVersionResponse, "DELETE", "/contact-flow-modules/{InstanceId}/{ContactFlowModuleId}/version/{ContactFlowModuleVersion}", path_shape: "DeleteContactFlowModuleVersionRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the particular version specified in flow version identifier.
    rest_operation delete_contact_flow_version, "DeleteContactFlowVersion", ::AWS::Connect::DeleteContactFlowVersionRequest, ::AWS::Connect::DeleteContactFlowVersionResponse, "DELETE", "/contact-flows/{InstanceId}/{ContactFlowId}/version/{ContactFlowVersion}", path_shape: "DeleteContactFlowVersionRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a data table and all associated attributes, versions, audits,
    # and values. Does not update any references to the data table, even
    # from other data tables. This includes dynamic values and conditional
    # validations. System managed data tables are not deletable by
    # customers. API users may delete the table at any time. When deletion
    # is requested from the admin website, a warning is shown alerting the
    # user of the most recent time the table and its values were accessed.
    rest_operation delete_data_table, "DeleteDataTable", ::AWS::Connect::DeleteDataTableRequest, ::AWS::Connect::DeleteDataTableResponse, "DELETE", "/data-tables/{InstanceId}/{DataTableId}", path_shape: "DeleteDataTableRequest",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes an attribute and all its values from a data table.
    rest_operation delete_data_table_attribute, "DeleteDataTableAttribute", ::AWS::Connect::DeleteDataTableAttributeRequest, ::AWS::Connect::DeleteDataTableAttributeResponse, "DELETE", "/data-tables/{InstanceId}/{DataTableId}/attributes/{AttributeName}", path_shape: "DeleteDataTableAttributeRequest",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes email address from the specified Connect Customer instance.
    rest_operation delete_email_address, "DeleteEmailAddress", ::AWS::Connect::DeleteEmailAddressRequest, ::AWS::Connect::DeleteEmailAddressResponse, "DELETE", "/email-addresses/{InstanceId}/{EmailAddressId}", path_shape: "DeleteEmailAddressRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Deletes an evaluation form in the specified Connect Customer instance.
    #
    # - If the version property is provided, only the specified version of
    #   the evaluation form is deleted.
    # - If no version is provided, then the full form (all versions) is
    #   deleted.
    rest_operation delete_evaluation_form, "DeleteEvaluationForm", ::AWS::Connect::DeleteEvaluationFormRequest, nil, "DELETE", "/evaluation-forms/{InstanceId}/{EvaluationFormId}", return_type: Nil, path_shape: "DeleteEvaluationFormRequest",
      errors: [InternalServiceException, InvalidParameterException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Deletes an extraction definition from the specified Connect Customer
    # instance.
    rest_operation delete_extraction_definition, "DeleteExtractionDefinition", ::AWS::Connect::DeleteExtractionDefinitionRequest, ::AWS::Connect::DeleteExtractionDefinitionResponse, "DELETE", "/extraction-definitions/{InstanceId}/{ExtractionDefinitionId}", path_shape: "DeleteExtractionDefinitionRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes an hours of operation.
    rest_operation delete_hours_of_operation, "DeleteHoursOfOperation", ::AWS::Connect::DeleteHoursOfOperationRequest, nil, "DELETE", "/hours-of-operations/{InstanceId}/{HoursOfOperationId}", return_type: Nil, path_shape: "DeleteHoursOfOperationRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes an hours of operation override in a Connect Customer hours of
    # operation resource.
    rest_operation delete_hours_of_operation_override, "DeleteHoursOfOperationOverride", ::AWS::Connect::DeleteHoursOfOperationOverrideRequest, nil, "DELETE", "/hours-of-operations/{InstanceId}/{HoursOfOperationId}/overrides/{HoursOfOperationOverrideId}", return_type: Nil, path_shape: "DeleteHoursOfOperationOverrideRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Deletes the Connect Customer instance. For more information, see
    # [Delete your Connect Customer
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/delete-connect-instance.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # Connect Customer enforces a limit on the total number of instances
    # that you can create or delete in 30 days. If you exceed this limit,
    # you will get an error message indicating there has been an excessive
    # number of attempts at creating or deleting instances. You must wait 30
    # days before you can restart creating and deleting instances in your
    # account.
    rest_operation delete_instance, "DeleteInstance", ::AWS::Connect::DeleteInstanceRequest, nil, "DELETE", "/instance/{InstanceId}", return_type: Nil, path_shape: "DeleteInstanceRequest",
      errors: [InternalServiceException, InvalidRequestException, ResourceNotFoundException],
      idempotency_token: true

    # Deletes an Amazon Web Services resource association from a Connect
    # Customer instance. The association must not have any use cases
    # associated with it.
    rest_operation delete_integration_association, "DeleteIntegrationAssociation", ::AWS::Connect::DeleteIntegrationAssociationRequest, nil, "DELETE", "/instance/{InstanceId}/integration-associations/{IntegrationAssociationId}", return_type: Nil, path_shape: "DeleteIntegrationAssociationRequest",
      errors: [InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes an existing metric from the specified Connect Customer
    # instance. This operation fails with `ResourceConflictException` if the
    # metric is currently in use in a dashboard.
    rest_operation delete_metric, "DeleteMetric", ::AWS::Connect::DeleteMetricRequest, ::AWS::Connect::DeleteMetricResponse, "DELETE", "/metrics/definitions/{InstanceId}/{MetricId}", path_shape: "DeleteMetricRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException]

    # Deletes a notification. Once deleted, the notification is no longer
    # visible to all users and cannot be managed through the Admin Website
    # or APIs.
    rest_operation delete_notification, "DeleteNotification", ::AWS::Connect::DeleteNotificationRequest, ::AWS::Connect::DeleteNotificationResponse, "DELETE", "/notifications/{InstanceId}/{NotificationId}", path_shape: "DeleteNotificationRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a predefined attribute from the specified Connect Customer
    # instance.
    rest_operation delete_predefined_attribute, "DeletePredefinedAttribute", ::AWS::Connect::DeletePredefinedAttributeRequest, nil, "DELETE", "/predefined-attributes/{InstanceId}/{Name}", return_type: Nil, path_shape: "DeletePredefinedAttributeRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException]

    # Deletes a prompt.
    rest_operation delete_prompt, "DeletePrompt", ::AWS::Connect::DeletePromptRequest, nil, "DELETE", "/prompts/{InstanceId}/{PromptId}", return_type: Nil, path_shape: "DeletePromptRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes registration for a device token and a chat contact.
    rest_operation delete_push_notification_registration, "DeletePushNotificationRegistration", ::AWS::Connect::DeletePushNotificationRegistrationRequest, ::AWS::Connect::DeletePushNotificationRegistrationResponse, "DELETE", "/push-notification/{InstanceId}/registrations/{RegistrationId}", path_shape: "DeletePushNotificationRegistrationRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Deletes a queue.
    rest_operation delete_queue, "DeleteQueue", ::AWS::Connect::DeleteQueueRequest, nil, "DELETE", "/queues/{InstanceId}/{QueueId}", return_type: Nil, path_shape: "DeleteQueueRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException]

    # Deletes a quick connect.
    #
    # **Important:**
    #
    # After calling
    # [DeleteUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DeleteUser.html),
    # it's important to call `DeleteQuickConnect` to delete any records
    # related to the deleted users. This will help you:
    #
    # - Avoid dangling resources that impact your service quotas.
    # - Remove deleted users so they don't appear to agents as transfer
    #   options.
    # - Avoid the disruption of other Connect Customer processes, such as
    #   instance replication and syncing if you're using [Connect Customer
    #   Global
    #   Resiliency](https://docs.aws.amazon.com/connect/latest/adminguide/setup-connect-global-resiliency.html).
    rest_operation delete_quick_connect, "DeleteQuickConnect", ::AWS::Connect::DeleteQuickConnectRequest, nil, "DELETE", "/quick-connects/{InstanceId}/{QuickConnectId}", return_type: Nil, path_shape: "DeleteQuickConnectRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a routing profile.
    rest_operation delete_routing_profile, "DeleteRoutingProfile", ::AWS::Connect::DeleteRoutingProfileRequest, nil, "DELETE", "/routing-profiles/{InstanceId}/{RoutingProfileId}", return_type: Nil, path_shape: "DeleteRoutingProfileRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException]

    # Deletes a rule for the specified Connect Customer instance.
    rest_operation delete_rule, "DeleteRule", ::AWS::Connect::DeleteRuleRequest, nil, "DELETE", "/rules/{InstanceId}/{RuleId}", return_type: Nil, path_shape: "DeleteRuleRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a security profile.
    rest_operation delete_security_profile, "DeleteSecurityProfile", ::AWS::Connect::DeleteSecurityProfileRequest, nil, "DELETE", "/security-profiles/{InstanceId}/{SecurityProfileId}", return_type: Nil, path_shape: "DeleteSecurityProfileRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException]

    # Deletes a session for the specified Connect Customer instance.
    rest_operation delete_session, "DeleteSession", ::AWS::Connect::DeleteSessionRequest, ::AWS::Connect::DeleteSessionResponse, "DELETE", "/auth/sessions/{InstanceId}/{SessionId}", path_shape: "DeleteSessionRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the task template.
    rest_operation delete_task_template, "DeleteTaskTemplate", ::AWS::Connect::DeleteTaskTemplateRequest, ::AWS::Connect::DeleteTaskTemplateResponse, "DELETE", "/instance/{InstanceId}/task/template/{TaskTemplateId}", path_shape: "DeleteTaskTemplateRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the test case that has already been created for the specified
    # Amazon Connect instance.
    rest_operation delete_test_case, "DeleteTestCase", ::AWS::Connect::DeleteTestCaseRequest, ::AWS::Connect::DeleteTestCaseResponse, "DELETE", "/test-cases/{InstanceId}/{TestCaseId}", path_shape: "DeleteTestCaseRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a traffic distribution group. This API can be called only in
    # the Region where the traffic distribution group is created.
    #
    # For more information about deleting traffic distribution groups, see
    # [Delete traffic distribution
    # groups](https://docs.aws.amazon.com/connect/latest/adminguide/delete-traffic-distribution-groups.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation delete_traffic_distribution_group, "DeleteTrafficDistributionGroup", ::AWS::Connect::DeleteTrafficDistributionGroupRequest, ::AWS::Connect::DeleteTrafficDistributionGroupResponse, "DELETE", "/traffic-distribution-group/{TrafficDistributionGroupId}", path_shape: "DeleteTrafficDistributionGroupRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceInUseException, ThrottlingException]

    # Deletes a use case from an integration association.
    rest_operation delete_use_case, "DeleteUseCase", ::AWS::Connect::DeleteUseCaseRequest, nil, "DELETE", "/instance/{InstanceId}/integration-associations/{IntegrationAssociationId}/use-cases/{UseCaseId}", return_type: Nil, path_shape: "DeleteUseCaseRequest",
      errors: [InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a user account from the specified Connect Customer instance.
    #
    # For information about what happens to a user's data when their account
    # is deleted, see [Delete Users from Your Connect Customer
    # Instance](https://docs.aws.amazon.com/connect/latest/adminguide/delete-users.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # **Important:**
    #
    # After calling DeleteUser, call
    # [DeleteQuickConnect](https://docs.aws.amazon.com/connect/latest/APIReference/API_DeleteQuickConnect.html)
    # to delete any records related to the deleted users. This will help
    # you:
    #
    # - Avoid dangling resources that impact your service quotas.
    # - Remove deleted users so they don't appear to agents as transfer
    #   options.
    # - Avoid the disruption of other Connect Customer processes, such as
    #   instance replication and syncing if you're using [Connect Customer
    #   Global
    #   Resiliency](https://docs.aws.amazon.com/connect/latest/adminguide/setup-connect-global-resiliency.html).
    rest_operation delete_user, "DeleteUser", ::AWS::Connect::DeleteUserRequest, nil, "DELETE", "/users/{InstanceId}/{UserId}", return_type: Nil, path_shape: "DeleteUserRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes an existing user hierarchy group. It must not be associated
    # with any agents or have any active child groups.
    rest_operation delete_user_hierarchy_group, "DeleteUserHierarchyGroup", ::AWS::Connect::DeleteUserHierarchyGroupRequest, nil, "DELETE", "/user-hierarchy-groups/{InstanceId}/{HierarchyGroupId}", return_type: Nil, path_shape: "DeleteUserHierarchyGroupRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException]

    # Deletes the view entirely. It deletes the view and all associated
    # qualifiers (versions and aliases).
    rest_operation delete_view, "DeleteView", ::AWS::Connect::DeleteViewRequest, ::AWS::Connect::DeleteViewResponse, "DELETE", "/views/{InstanceId}/{ViewId}", path_shape: "DeleteViewRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, TooManyRequestsException]

    # Deletes the particular version specified in `ViewVersion` identifier.
    rest_operation delete_view_version, "DeleteViewVersion", ::AWS::Connect::DeleteViewVersionRequest, ::AWS::Connect::DeleteViewVersionResponse, "DELETE", "/views/{InstanceId}/{ViewId}/versions/{ViewVersion}", path_shape: "DeleteViewVersionRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, TooManyRequestsException]

    # Deletes the vocabulary that has the given identifier.
    rest_operation delete_vocabulary, "DeleteVocabulary", ::AWS::Connect::DeleteVocabularyRequest, ::AWS::Connect::DeleteVocabularyResponse, "POST", "/vocabulary-remove/{InstanceId}/{VocabularyId}", path_shape: "DeleteVocabularyRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException]

    # Deletes a workspace and removes all associated view and resource
    # assignments.
    rest_operation delete_workspace, "DeleteWorkspace", ::AWS::Connect::DeleteWorkspaceRequest, ::AWS::Connect::DeleteWorkspaceResponse, "DELETE", "/workspaces/{InstanceId}/{WorkspaceId}", path_shape: "DeleteWorkspaceRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a media asset (such as a logo) from a workspace.
    rest_operation delete_workspace_media, "DeleteWorkspaceMedia", ::AWS::Connect::DeleteWorkspaceMediaRequest, ::AWS::Connect::DeleteWorkspaceMediaResponse, "DELETE", "/workspaces/{InstanceId}/{WorkspaceId}/media", path_shape: "DeleteWorkspaceMediaRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Removes the association between a view and a page in a workspace. The
    # page will display the default view after deletion.
    rest_operation delete_workspace_page, "DeleteWorkspacePage", ::AWS::Connect::DeleteWorkspacePageRequest, ::AWS::Connect::DeleteWorkspacePageResponse, "DELETE", "/workspaces/{InstanceId}/{WorkspaceId}/pages/{Page}", path_shape: "DeleteWorkspacePageRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Describes an agent status.
    rest_operation describe_agent_status, "DescribeAgentStatus", ::AWS::Connect::DescribeAgentStatusRequest, ::AWS::Connect::DescribeAgentStatusResponse, "GET", "/agent-status/{InstanceId}/{AgentStatusId}", path_shape: "DescribeAgentStatusRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the full definition of an analytics dashboard in the
    # specified Connect Customer instance.
    rest_operation describe_analytics_dashboard, "DescribeAnalyticsDashboard", ::AWS::Connect::DescribeAnalyticsDashboardRequest, ::AWS::Connect::DescribeAnalyticsDashboardResponse, "GET", "/analytics-dashboards/{InstanceId}/{DashboardId}", path_shape: "DescribeAnalyticsDashboardRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the full definition of an analytics widget in the specified
    # Connect Customer instance.
    rest_operation describe_analytics_widget, "DescribeAnalyticsWidget", ::AWS::Connect::DescribeAnalyticsWidgetRequest, ::AWS::Connect::DescribeAnalyticsWidgetResponse, "GET", "/analytics-widgets/{InstanceId}/{WidgetId}", path_shape: "DescribeAnalyticsWidgetRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the attached files configuration for the specified Connect
    # Customer instance and attachment scope.
    #
    # If a custom configuration exists for the specified attachment scope,
    # the custom configuration is returned. If no custom configuration
    # exists, the default configuration values for that attachment scope are
    # returned.
    rest_operation describe_attached_files_configuration, "DescribeAttachedFilesConfiguration", ::AWS::Connect::DescribeAttachedFilesConfigurationRequest, ::AWS::Connect::DescribeAttachedFilesConfigurationResponse, "GET", "/attached-files-configurations/{InstanceId}/{AttachmentScope}", path_shape: "DescribeAttachedFilesConfigurationRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change. To request access to this API, contact Amazon Web Services
    # Support.
    #
    # Describes the target authentication profile.
    rest_operation describe_authentication_profile, "DescribeAuthenticationProfile", ::AWS::Connect::DescribeAuthenticationProfileRequest, ::AWS::Connect::DescribeAuthenticationProfileResponse, "GET", "/authentication-profiles/{InstanceId}/{AuthenticationProfileId}", path_shape: "DescribeAuthenticationProfileRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Describes the specified contact.
    #
    # **Use cases**
    #
    # Following are common uses cases for this API:
    #
    # - Retrieve contact information such as the caller's phone number and
    #   the specific number the caller dialed to integrate into custom
    #   monitoring or custom agent experience solutions.
    # - Detect when a customer chat session disconnects due to a network
    #   issue on the agent's end. Use the DisconnectReason field in the
    #   [ContactTraceRecord](https://docs.aws.amazon.com/connect/latest/adminguide/ctr-data-model.html#ctr-ContactTraceRecord)
    #   to detect this event and then re-queue the chat for followup.
    # - Identify after contact work (ACW) duration and call recordings
    #   information when a COMPLETED event is received by using the [contact
    #   event
    #   stream](https://docs.aws.amazon.com/connect/latest/adminguide/contact-events.html).
    #
    # **Important things to know**
    #
    # - `SystemEndpoint` is not populated for contacts with initiation
    #   method of MONITOR, QUEUE_TRANSFER, or CALLBACK
    # - Contact information remains available in Connect Customer for 24
    #   months from the `InitiationTimestamp`, and then it is deleted. Only
    #   contact information that is available in Connect Customer is
    #   returned by this API.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation describe_contact, "DescribeContact", ::AWS::Connect::DescribeContactRequest, ::AWS::Connect::DescribeContactResponse, "GET", "/contacts/{InstanceId}/{ContactId}", path_shape: "DescribeContactRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes a contact evaluation in the specified Connect Customer
    # instance.
    rest_operation describe_contact_evaluation, "DescribeContactEvaluation", ::AWS::Connect::DescribeContactEvaluationRequest, ::AWS::Connect::DescribeContactEvaluationResponse, "GET", "/contact-evaluations/{InstanceId}/{EvaluationId}", path_shape: "DescribeContactEvaluationRequest",
      errors: [InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Describes the specified flow.
    #
    # You can also create and update flows using the [Connect Customer Flow
    # language](https://docs.aws.amazon.com/connect/latest/APIReference/flow-language.html).
    #
    # Use the `$SAVED` alias in the request to describe the `SAVED` content
    # of a Flow. For example, `arn:aws:.../contact-flow/{id}:$SAVED`. After
    # a flow is published, `$SAVED` needs to be supplied to view saved
    # content that has not been published.
    #
    # Use `arn:aws:.../contact-flow/{id}:{version}` to retrieve the content
    # of a specific flow version.
    #
    # In the response, **Status** indicates the flow status as either
    # `SAVED` or `PUBLISHED`. The `PUBLISHED` status will initiate
    # validation on the content. `SAVED` does not initiate validation of the
    # content. `SAVED` | `PUBLISHED`
    rest_operation describe_contact_flow, "DescribeContactFlow", ::AWS::Connect::DescribeContactFlowRequest, ::AWS::Connect::DescribeContactFlowResponse, "GET", "/contact-flows/{InstanceId}/{ContactFlowId}", path_shape: "DescribeContactFlowRequest",
      errors: [ContactFlowNotPublishedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns information about a specific flow alias, including the version
    # that it points to.
    rest_operation describe_contact_flow_alias, "DescribeContactFlowAlias", ::AWS::Connect::DescribeContactFlowAliasRequest, ::AWS::Connect::DescribeContactFlowAliasResponse, "GET", "/contact-flows/{InstanceId}/{ContactFlowId}/alias/{AliasId}", path_shape: "DescribeContactFlowAliasRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the specified flow module.
    #
    # Use the `$SAVED` alias in the request to describe the `SAVED` content
    # of a Flow. For example, `arn:aws:.../contact-flow/{id}:$SAVED`. After
    # a flow is published, `$SAVED` needs to be supplied to view saved
    # content that has not been published.
    rest_operation describe_contact_flow_module, "DescribeContactFlowModule", ::AWS::Connect::DescribeContactFlowModuleRequest, ::AWS::Connect::DescribeContactFlowModuleResponse, "GET", "/contact-flow-modules/{InstanceId}/{ContactFlowModuleId}", path_shape: "DescribeContactFlowModuleRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves detailed information about a specific alias, including which
    # version it currently points to and its metadata.
    rest_operation describe_contact_flow_module_alias, "DescribeContactFlowModuleAlias", ::AWS::Connect::DescribeContactFlowModuleAliasRequest, ::AWS::Connect::DescribeContactFlowModuleAliasResponse, "GET", "/contact-flow-modules/{InstanceId}/{ContactFlowModuleId}/alias/{AliasId}", path_shape: "DescribeContactFlowModuleAliasRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns all properties for a data table except for attributes and
    # values. All properties from CreateDataTable are returned as well as
    # properties for region replication, versioning, and system tables.
    # "Describe" is a deprecated term but is allowed to maintain consistency
    # with existing operations.
    rest_operation describe_data_table, "DescribeDataTable", ::AWS::Connect::DescribeDataTableRequest, ::AWS::Connect::DescribeDataTableResponse, "GET", "/data-tables/{InstanceId}/{DataTableId}", path_shape: "DescribeDataTableRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns detailed information for a specific data table attribute
    # including its configuration, validation rules, and metadata.
    # "Describe" is a deprecated term but is allowed to maintain consistency
    # with existing operations.
    rest_operation describe_data_table_attribute, "DescribeDataTableAttribute", ::AWS::Connect::DescribeDataTableAttributeRequest, ::AWS::Connect::DescribeDataTableAttributeResponse, "GET", "/data-tables/{InstanceId}/{DataTableId}/attributes/{AttributeName}", path_shape: "DescribeDataTableAttributeRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describe email address form the specified Connect Customer instance.
    rest_operation describe_email_address, "DescribeEmailAddress", ::AWS::Connect::DescribeEmailAddressRequest, ::AWS::Connect::DescribeEmailAddressResponse, "GET", "/email-addresses/{InstanceId}/{EmailAddressId}", path_shape: "DescribeEmailAddressRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes an evaluation form in the specified Connect Customer
    # instance. If the version property is not provided, the latest version
    # of the evaluation form is described.
    rest_operation describe_evaluation_form, "DescribeEvaluationForm", ::AWS::Connect::DescribeEvaluationFormRequest, ::AWS::Connect::DescribeEvaluationFormResponse, "GET", "/evaluation-forms/{InstanceId}/{EvaluationFormId}", path_shape: "DescribeEvaluationFormRequest",
      errors: [InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Describes an extraction definition in the specified Connect Customer
    # instance.
    rest_operation describe_extraction_definition, "DescribeExtractionDefinition", ::AWS::Connect::DescribeExtractionDefinitionRequest, ::AWS::Connect::DescribeExtractionDefinitionResponse, "GET", "/extraction-definitions/{InstanceId}/{ExtractionDefinitionId}", path_shape: "DescribeExtractionDefinitionRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the hours of operation.
    rest_operation describe_hours_of_operation, "DescribeHoursOfOperation", ::AWS::Connect::DescribeHoursOfOperationRequest, ::AWS::Connect::DescribeHoursOfOperationResponse, "GET", "/hours-of-operations/{InstanceId}/{HoursOfOperationId}", path_shape: "DescribeHoursOfOperationRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the hours of operation override.
    rest_operation describe_hours_of_operation_override, "DescribeHoursOfOperationOverride", ::AWS::Connect::DescribeHoursOfOperationOverrideRequest, ::AWS::Connect::DescribeHoursOfOperationOverrideResponse, "GET", "/hours-of-operations/{InstanceId}/{HoursOfOperationId}/overrides/{HoursOfOperationOverrideId}", path_shape: "DescribeHoursOfOperationOverrideRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Returns the current state of the specified instance identifier. It
    # tracks the instance while it is being created and returns an error
    # status, if applicable.
    #
    # If an instance is not created successfully, the instance status reason
    # field returns details relevant to the reason. The instance in a failed
    # state is returned only for 24 hours after the CreateInstance API was
    # invoked.
    rest_operation describe_instance, "DescribeInstance", ::AWS::Connect::DescribeInstanceRequest, ::AWS::Connect::DescribeInstanceResponse, "GET", "/instance/{InstanceId}", path_shape: "DescribeInstanceRequest",
      errors: [InternalServiceException, InvalidRequestException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Describes the specified instance attribute.
    rest_operation describe_instance_attribute, "DescribeInstanceAttribute", ::AWS::Connect::DescribeInstanceAttributeRequest, ::AWS::Connect::DescribeInstanceAttributeResponse, "GET", "/instance/{InstanceId}/attribute/{AttributeType}", path_shape: "DescribeInstanceAttributeRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Retrieves the current storage configurations for the specified
    # resource type, association ID, and instance ID.
    rest_operation describe_instance_storage_config, "DescribeInstanceStorageConfig", ::AWS::Connect::DescribeInstanceStorageConfigRequest, ::AWS::Connect::DescribeInstanceStorageConfigResponse, "GET", "/instance/{InstanceId}/storage-config/{AssociationId}", path_shape: "DescribeInstanceStorageConfigRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the full definition of an existing metric from the specified
    # Connect Customer instance.
    rest_operation describe_metric, "DescribeMetric", ::AWS::Connect::DescribeMetricRequest, ::AWS::Connect::DescribeMetricResponse, "GET", "/metrics/definitions/{InstanceId}/{MetricId}", path_shape: "DescribeMetricRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves detailed information about a specific notification,
    # including its content, priority, recipients, and metadata.
    rest_operation describe_notification, "DescribeNotification", ::AWS::Connect::DescribeNotificationRequest, ::AWS::Connect::DescribeNotificationResponse, "GET", "/notifications/{InstanceId}/{NotificationId}", path_shape: "DescribeNotificationRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets details and status of a phone number that’s claimed to your
    # Connect Customer instance or traffic distribution group.
    #
    # **Important:**
    #
    # If the number is claimed to a traffic distribution group, and you are
    # calling in the Amazon Web Services Region where the traffic
    # distribution group was created, you can use either a phone number ARN
    # or UUID value for the `PhoneNumberId` URI request parameter. However,
    # if the number is claimed to a traffic distribution group and you are
    # calling this API in the alternate Amazon Web Services Region
    # associated with the traffic distribution group, you must provide a
    # full phone number ARN. If a UUID is provided in this scenario, you
    # receive a `ResourceNotFoundException`.
    rest_operation describe_phone_number, "DescribePhoneNumber", ::AWS::Connect::DescribePhoneNumberRequest, ::AWS::Connect::DescribePhoneNumberResponse, "GET", "/phone-number/{PhoneNumberId}", path_shape: "DescribePhoneNumberRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Describes a predefined attribute for the specified Connect Customer
    # instance. A *predefined attribute* is made up of a name and a value.
    # You can use predefined attributes for:
    #
    # - Routing proficiency (for example, agent certification) that has
    #   predefined values (for example, a list of possible certifications).
    #   For more information, see [Create predefined attributes for routing
    #   contacts to
    #   agents](https://docs.aws.amazon.com/connect/latest/adminguide/predefined-attributes.html).
    # - Contact information that varies between transfers or conferences,
    #   such as the name of the business unit handling the contact. For more
    #   information, see [Use contact segment
    #   attributes](https://docs.aws.amazon.com/connect/latest/adminguide/use-contact-segment-attributes.html).
    #
    # For the predefined attributes per instance quota, see [Connect
    # Customer
    # quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#connect-quotas).
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation describe_predefined_attribute, "DescribePredefinedAttribute", ::AWS::Connect::DescribePredefinedAttributeRequest, ::AWS::Connect::DescribePredefinedAttributeResponse, "GET", "/predefined-attributes/{InstanceId}/{Name}", path_shape: "DescribePredefinedAttributeRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the prompt.
    rest_operation describe_prompt, "DescribePrompt", ::AWS::Connect::DescribePromptRequest, ::AWS::Connect::DescribePromptResponse, "GET", "/prompts/{InstanceId}/{PromptId}", path_shape: "DescribePromptRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the specified queue.
    rest_operation describe_queue, "DescribeQueue", ::AWS::Connect::DescribeQueueRequest, ::AWS::Connect::DescribeQueueResponse, "GET", "/queues/{InstanceId}/{QueueId}", path_shape: "DescribeQueueRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the quick connect.
    rest_operation describe_quick_connect, "DescribeQuickConnect", ::AWS::Connect::DescribeQuickConnectRequest, ::AWS::Connect::DescribeQuickConnectResponse, "GET", "/quick-connects/{InstanceId}/{QuickConnectId}", path_shape: "DescribeQuickConnectRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the specified routing profile.
    #
    # **Note:**
    #
    # `DescribeRoutingProfile` does not populate AssociatedQueueIds in its
    # response. The example Response Syntax shown on this page is incorrect;
    # we are working to update it.
    # [SearchRoutingProfiles](https://docs.aws.amazon.com/connect/latest/APIReference/API_SearchRoutingProfiles.html)
    # does include AssociatedQueueIds.
    rest_operation describe_routing_profile, "DescribeRoutingProfile", ::AWS::Connect::DescribeRoutingProfileRequest, ::AWS::Connect::DescribeRoutingProfileResponse, "GET", "/routing-profiles/{InstanceId}/{RoutingProfileId}", path_shape: "DescribeRoutingProfileRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes a rule for the specified Connect Customer instance.
    rest_operation describe_rule, "DescribeRule", ::AWS::Connect::DescribeRuleRequest, ::AWS::Connect::DescribeRuleResponse, "GET", "/rules/{InstanceId}/{RuleId}", path_shape: "DescribeRuleRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets basic information about the security profile.
    #
    # For information about security profiles, see [Security
    # Profiles](https://docs.aws.amazon.com/connect/latest/adminguide/connect-security-profiles.html)
    # in the *Connect Customer Administrator Guide*. For a mapping of the
    # API name and user interface name of the security profile permissions,
    # see [List of security profile
    # permissions](https://docs.aws.amazon.com/connect/latest/adminguide/security-profile-list.html).
    rest_operation describe_security_profile, "DescribeSecurityProfile", ::AWS::Connect::DescribeSecurityProfileRequest, ::AWS::Connect::DescribeSecurityProfileResponse, "GET", "/security-profiles/{InstanceId}/{SecurityProfileId}", path_shape: "DescribeSecurityProfileRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the specified test case and allows you to get the content
    # and metadata of the test case for the specified Amazon Connect
    # instance.
    rest_operation describe_test_case, "DescribeTestCase", ::AWS::Connect::DescribeTestCaseRequest, ::AWS::Connect::DescribeTestCaseResponse, "GET", "/test-cases/{InstanceId}/{TestCaseId}", path_shape: "DescribeTestCaseRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Gets details and status of a traffic distribution group.
    rest_operation describe_traffic_distribution_group, "DescribeTrafficDistributionGroup", ::AWS::Connect::DescribeTrafficDistributionGroupRequest, ::AWS::Connect::DescribeTrafficDistributionGroupResponse, "GET", "/traffic-distribution-group/{TrafficDistributionGroupId}", path_shape: "DescribeTrafficDistributionGroupRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the specified user. You can [find the instance ID in the
    # Connect Customer
    # console](https://docs.aws.amazon.com/connect/latest/adminguide/find-instance-arn.html)
    # (it’s the final part of the ARN). The console does not display the
    # user IDs. Instead, list the users and note the IDs provided in the
    # output.
    rest_operation describe_user, "DescribeUser", ::AWS::Connect::DescribeUserRequest, ::AWS::Connect::DescribeUserResponse, "GET", "/users/{InstanceId}/{UserId}", path_shape: "DescribeUserRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes the specified hierarchy group.
    rest_operation describe_user_hierarchy_group, "DescribeUserHierarchyGroup", ::AWS::Connect::DescribeUserHierarchyGroupRequest, ::AWS::Connect::DescribeUserHierarchyGroupResponse, "GET", "/user-hierarchy-groups/{InstanceId}/{HierarchyGroupId}", path_shape: "DescribeUserHierarchyGroupRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the hierarchy structure of the specified Connect Customer
    # instance.
    rest_operation describe_user_hierarchy_structure, "DescribeUserHierarchyStructure", ::AWS::Connect::DescribeUserHierarchyStructureRequest, ::AWS::Connect::DescribeUserHierarchyStructureResponse, "GET", "/user-hierarchy-structure/{InstanceId}", path_shape: "DescribeUserHierarchyStructureRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the view for the specified Connect Customer instance and
    # view identifier.
    #
    # The view identifier can be supplied as a ViewId or ARN.
    #
    # `$SAVED` needs to be supplied if a view is unpublished.
    #
    # The view identifier can contain an optional qualifier, for example,
    # `:$SAVED`, which is either an actual version number or a Connect
    # Customer managed qualifier `$SAVED | $LATEST`. If it is not supplied,
    # then `$LATEST` is assumed for customer managed views and an error is
    # returned if there is no published content available. Version 1 is
    # assumed for Amazon Web Services managed views.
    rest_operation describe_view, "DescribeView", ::AWS::Connect::DescribeViewRequest, ::AWS::Connect::DescribeViewResponse, "GET", "/views/{InstanceId}/{ViewId}", path_shape: "DescribeViewRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Describes the specified vocabulary.
    rest_operation describe_vocabulary, "DescribeVocabulary", ::AWS::Connect::DescribeVocabularyRequest, ::AWS::Connect::DescribeVocabularyResponse, "GET", "/vocabulary/{InstanceId}/{VocabularyId}", path_shape: "DescribeVocabularyRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves details about a workspace, including its configuration and
    # metadata.
    rest_operation describe_workspace, "DescribeWorkspace", ::AWS::Connect::DescribeWorkspaceRequest, ::AWS::Connect::DescribeWorkspaceResponse, "GET", "/workspaces/{InstanceId}/{WorkspaceId}", path_shape: "DescribeWorkspaceRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Removes the dataset ID associated with a given Connect Customer
    # instance.
    rest_operation disassociate_analytics_data_set, "DisassociateAnalyticsDataSet", ::AWS::Connect::DisassociateAnalyticsDataSetRequest, nil, "POST", "/analytics-data/instance/{InstanceId}/association", return_type: Nil, path_shape: "DisassociateAnalyticsDataSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Revokes access to integrated applications from Connect Customer.
    rest_operation disassociate_approved_origin, "DisassociateApprovedOrigin", ::AWS::Connect::DisassociateApprovedOriginRequest, nil, "DELETE", "/instance/{InstanceId}/approved-origin", return_type: Nil, path_shape: "DisassociateApprovedOriginRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Revokes authorization from the specified instance to access the
    # specified Amazon Lex or Amazon Lex V2 bot.
    rest_operation disassociate_bot, "DisassociateBot", ::AWS::Connect::DisassociateBotRequest, nil, "POST", "/instance/{InstanceId}/bot", return_type: Nil, path_shape: "DisassociateBotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Removes the alias association between two email addresses in a Connect
    # Customer instance. After disassociation, emails sent to the former
    # alias email address are no longer forwarded to the primary email
    # address. Both email addresses continue to exist independently and can
    # receive emails directly.
    #
    # **Use cases**
    #
    # Following are common uses cases for this API:
    #
    # - **Department separation**: Remove alias relationships when splitting
    #   a consolidated support queue back into separate department-specific
    #   queues.
    # - **Email address retirement**: Cleanly remove forwarding
    #   relationships before decommissioning old email addresses.
    # - **Organizational restructuring**: Reconfigure email routing when
    #   business processes change and aliases are no longer needed.
    #
    # **Important things to know**
    #
    # - Concurrent operations: This API uses distributed locking, so
    #   concurrent operations on the same email addresses may be temporarily
    #   blocked.
    # - Emails sent to the former alias address are still delivered directly
    #   to that address if it exists.
    # - You do not need to delete the email addresses after disassociation.
    #   Both addresses remain active independently.
    # - After a successful disassociation, you can immediately create a new
    #   alias relationship with the same addresses.
    # - 200 status means alias was successfully disassociated.
    #
    # `DisassociateEmailAddressAlias` does not return the following
    # information:
    #
    # - Details in the response about the email that was disassociated. The
    #   response returns an empty body.
    # - The timestamp of when the disassociation occurred.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    #
    # **Related operations**
    #
    # - [AssociateEmailAddressAlias](https://docs.aws.amazon.com/connect/latest/APIReference/API_AssociateEmailAddressAlias.html):
    #   Associates an email address alias with an existing email address in
    #   a Connect Customer instance.
    # - [DescribeEmailAddress](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeEmailAddress.html):
    #   View current alias configurations for an email address.
    # - [SearchEmailAddresses](https://docs.aws.amazon.com/connect/latest/APIReference/API_SearchEmailAddresses.html):
    #   Find email addresses and their alias relationships across an
    #   instance.
    # - [CreateEmailAddress](https://docs.aws.amazon.com/connect/latest/APIReference/API_CreateEmailAddress.html):
    #   Create new email addresses that can participate in alias
    #   relationships.
    # - [DeleteEmailAddress](https://docs.aws.amazon.com/connect/latest/APIReference/API_DeleteEmailAddress.html):
    #   Remove email addresses (automatically removes any alias
    #   relationships).
    # - [UpdateEmailAddressMetadata](https://docs.aws.amazon.com/connect/latest/APIReference/API_UpdateEmailAddressMetadata.html):
    #   Modify email address properties (does not affect alias
    #   relationships).
    rest_operation disassociate_email_address_alias, "DisassociateEmailAddressAlias", ::AWS::Connect::DisassociateEmailAddressAliasRequest, ::AWS::Connect::DisassociateEmailAddressAliasResponse, "POST", "/email-addresses/{InstanceId}/{EmailAddressId}/disassociate-alias", path_shape: "DisassociateEmailAddressAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Disassociates a connect resource from a flow.
    rest_operation disassociate_flow, "DisassociateFlow", ::AWS::Connect::DisassociateFlowRequest, ::AWS::Connect::DisassociateFlowResponse, "DELETE", "/flow-associations/{InstanceId}/{ResourceId}/{ResourceType}", path_shape: "DisassociateFlowRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Disassociates a set of hours of operations with another hours of
    # operation. For more information about inheriting overrides from parent
    # hours of operation, see [Hours of operation
    # overrides](https://docs.aws.amazon.com/connect/latest/adminguide/hours-of-operation-overrides.html)
    # in the Administrator Guide.
    rest_operation disassociate_hours_of_operations, "DisassociateHoursOfOperations", ::AWS::Connect::DisassociateHoursOfOperationsRequest, nil, "POST", "/hours-of-operations/{InstanceId}/{HoursOfOperationId}/disassociate-hours", return_type: Nil, path_shape: "DisassociateHoursOfOperationsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConditionalOperationFailedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Removes the storage type configurations for the specified resource
    # type and association ID.
    rest_operation disassociate_instance_storage_config, "DisassociateInstanceStorageConfig", ::AWS::Connect::DisassociateInstanceStorageConfigRequest, nil, "DELETE", "/instance/{InstanceId}/storage-config/{AssociationId}", return_type: Nil, path_shape: "DisassociateInstanceStorageConfigRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Remove the Lambda function from the dropdown options available in the
    # relevant flow blocks.
    rest_operation disassociate_lambda_function, "DisassociateLambdaFunction", ::AWS::Connect::DisassociateLambdaFunctionRequest, nil, "DELETE", "/instance/{InstanceId}/lambda-function", return_type: Nil, path_shape: "DisassociateLambdaFunctionRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Revokes authorization from the specified instance to access the
    # specified Amazon Lex bot.
    rest_operation disassociate_lex_bot, "DisassociateLexBot", ::AWS::Connect::DisassociateLexBotRequest, nil, "DELETE", "/instance/{InstanceId}/lex-bot", return_type: Nil, path_shape: "DisassociateLexBotRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Removes the flow association from a phone number claimed to your
    # Connect Customer instance.
    #
    # **Important:**
    #
    # If the number is claimed to a traffic distribution group, and you are
    # calling this API using an instance in the Amazon Web Services Region
    # where the traffic distribution group was created, you can use either a
    # full phone number ARN or UUID value for the `PhoneNumberId` URI
    # request parameter. However, if the number is claimed to a traffic
    # distribution group and you are calling this API using an instance in
    # the alternate Amazon Web Services Region associated with the traffic
    # distribution group, you must provide a full phone number ARN. If a
    # UUID is provided in this scenario, you will receive a
    # `ResourceNotFoundException`.
    rest_operation disassociate_phone_number_contact_flow, "DisassociatePhoneNumberContactFlow", ::AWS::Connect::DisassociatePhoneNumberContactFlowRequest, nil, "DELETE", "/phone-number/{PhoneNumberId}/contact-flow", return_type: Nil, path_shape: "DisassociatePhoneNumberContactFlowRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Removes the association between a set of email addresses and a queue.
    # After disassociation, agents will no longer be able to select these
    # email addresses as "From" addresses when replying to inbound email
    # contacts or initiating outbound email contacts in this queue.
    #
    # **Important things to know**
    #
    # - Agents will no longer see these email addresses in their "From"
    #   address selection options for this queue.
    # - The email addresses themselves are not deleted from the instance,
    #   only their availability for agent selection in this queue is
    #   removed.
    # - Changes take effect immediately and will affect the agent experience
    #   in the Contact Control Panel (CCP).
    rest_operation disassociate_queue_email_addresses, "DisassociateQueueEmailAddresses", ::AWS::Connect::DisassociateQueueEmailAddressesRequest, nil, "POST", "/queues/{InstanceId}/{QueueId}/disassociate-email-addresses", return_type: Nil, path_shape: "DisassociateQueueEmailAddressesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Disassociates a set of quick connects from a queue.
    rest_operation disassociate_queue_quick_connects, "DisassociateQueueQuickConnects", ::AWS::Connect::DisassociateQueueQuickConnectsRequest, nil, "POST", "/queues/{InstanceId}/{QueueId}/disassociate-quick-connects", return_type: Nil, path_shape: "DisassociateQueueQuickConnectsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Disassociates a set of queues from a routing profile.
    #
    # Up to 10 queue references can be disassociated in a single API call.
    # More than 10 queue references results in a single call results in an
    # InvalidParameterException.
    rest_operation disassociate_routing_profile_queues, "DisassociateRoutingProfileQueues", ::AWS::Connect::DisassociateRoutingProfileQueuesRequest, nil, "POST", "/routing-profiles/{InstanceId}/{RoutingProfileId}/disassociate-queues", return_type: Nil, path_shape: "DisassociateRoutingProfileQueuesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Deletes the specified security key.
    rest_operation disassociate_security_key, "DisassociateSecurityKey", ::AWS::Connect::DisassociateSecurityKeyRequest, nil, "DELETE", "/instance/{InstanceId}/security-key/{AssociationId}", return_type: Nil, path_shape: "DisassociateSecurityKeyRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Disassociates a security profile attached to a Q in Connect AI Agent
    # Entity in an Amazon Connect instance.
    rest_operation disassociate_security_profiles, "DisassociateSecurityProfiles", ::AWS::Connect::DisassociateSecurityProfilesRequest, nil, "POST", "/disassociate-security-profiles/{InstanceId}", return_type: Nil, path_shape: "DisassociateSecurityProfilesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConditionalOperationFailedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException]

    # Disassociates an agent from a traffic distribution group. This API can
    # be called only in the Region where the traffic distribution group is
    # created.
    rest_operation disassociate_traffic_distribution_group_user, "DisassociateTrafficDistributionGroupUser", ::AWS::Connect::DisassociateTrafficDistributionGroupUserRequest, ::AWS::Connect::DisassociateTrafficDistributionGroupUserResponse, "DELETE", "/traffic-distribution-group/{TrafficDistributionGroupId}/user", path_shape: "DisassociateTrafficDistributionGroupUserRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Disassociates a set of proficiencies from a user.
    rest_operation disassociate_user_proficiencies, "DisassociateUserProficiencies", ::AWS::Connect::DisassociateUserProficienciesRequest, nil, "POST", "/users/{InstanceId}/{UserId}/disassociate-proficiencies", return_type: Nil, path_shape: "DisassociateUserProficienciesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Removes the association between a workspace and one or more users or
    # routing profiles.
    rest_operation disassociate_workspace, "DisassociateWorkspace", ::AWS::Connect::DisassociateWorkspaceRequest, ::AWS::Connect::DisassociateWorkspaceResponse, "POST", "/workspaces/{InstanceId}/{WorkspaceId}/disassociate", path_shape: "DisassociateWorkspaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Dismisses contacts from an agent’s CCP and returns the agent to an
    # available state, which allows the agent to receive a new routed
    # contact. Contacts can only be dismissed if they are in a `MISSED`,
    # `ERROR`, `ENDED`, or `REJECTED` state in the [Agent Event
    # Stream](https://docs.aws.amazon.com/connect/latest/adminguide/about-contact-states.html).
    rest_operation dismiss_user_contact, "DismissUserContact", ::AWS::Connect::DismissUserContactRequest, ::AWS::Connect::DismissUserContactResponse, "POST", "/users/{InstanceId}/{UserId}/contact", path_shape: "DismissUserContactRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Evaluates values at the time of the request and returns them. It
    # considers the request's timezone or the table's timezone, in that
    # order, when accessing time based tables. When a value is accessed, the
    # accessor's identity and the time of access are saved alongside the
    # value to help identify values that are actively in use. The term
    # "Batch" is not included in the operation name since it does not meet
    # all the criteria for a batch operation as specified in Batch
    # Operations: Amazon Web Services API Standards.
    rest_operation evaluate_data_table_values, "EvaluateDataTableValues", ::AWS::Connect::EvaluateDataTableValuesRequest, ::AWS::Connect::EvaluateDataTableValuesResponse, "POST", "/data-tables/{InstanceId}/{DataTableId}/values/evaluate", path_shape: "EvaluateDataTableValuesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides a pre-signed URL for download of an approved attached file.
    # This API also returns metadata about the attached file. It will only
    # return a downloadURL if the status of the attached file is `APPROVED`.
    rest_operation get_attached_file, "GetAttachedFile", ::AWS::Connect::GetAttachedFileRequest, ::AWS::Connect::GetAttachedFileResponse, "GET", "/attached-files/{InstanceId}/{FileId}", path_shape: "GetAttachedFileRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the contact attributes for the specified contact.
    rest_operation get_contact_attributes, "GetContactAttributes", ::AWS::Connect::GetContactAttributesRequest, ::AWS::Connect::GetContactAttributesResponse, "GET", "/contact/attributes/{InstanceId}/{InitialContactId}", path_shape: "GetContactAttributesRequest",
      errors: [InternalServiceException, InvalidRequestException, ResourceNotFoundException]

    # Retrieves contact metric data for a specified contact.
    #
    # **Use cases**
    #
    # Following are common use cases for position in queue and estimated
    # wait time:
    #
    # - Customer-Facing Wait Time Announcements - Display or announce the
    #   estimated wait time and position in queue to customers before or
    #   during their queue experience.
    # - Callback Offerings - Offer customers a callback option when the
    #   estimated wait time or position in queue exceeds a defined
    #   threshold.
    # - Queue Routing Decisions - Route incoming contacts to less congested
    #   queues by comparing estimated wait time and position in queue across
    #   multiple queues.
    # - Self-Service Deflection - Redirect customers to self-service options
    #   like chatbots or FAQs when estimated wait time is high or position
    #   in queue is unfavorable.
    #
    # **Important things to know**
    #
    # - Metrics are only available while the contact is actively in queue.
    # - For more information, see the [Position in
    #   queue](https://docs.aws.amazon.com/connect/latest/adminguide/metrics-definitions.html)
    #   metric in the *Connect Customer Administrator Guide*.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation get_contact_metrics, "GetContactMetrics", ::AWS::Connect::GetContactMetricsRequest, ::AWS::Connect::GetContactMetricsResponse, "POST", "/metrics/contact",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the current cross-region routing configuration for an Amazon
    # Connect Global Resiliency instance enabled for global routing. This
    # operation returns whether cross-region routing is currently enabled or
    # disabled (isolated) for the instance.
    #
    # **Note:**
    #
    # This operation is available only for Amazon Connect Global Resiliency
    # instances enabled for global routing.
    rest_operation get_cross_region_routing, "GetCrossRegionRouting", ::AWS::Connect::GetCrossRegionRoutingRequest, ::AWS::Connect::GetCrossRegionRoutingResponse, "GET", "/cross-region-routing/{InstanceId}", path_shape: "GetCrossRegionRoutingRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets the real-time metric data from the specified Connect Customer
    # instance.
    #
    # For a description of each metric, see [Metrics
    # definitions](https://docs.aws.amazon.com/connect/latest/adminguide/metrics-definitions.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # **Note:**
    #
    # When you make a successful API request, you can expect the following
    # metric values in the response:
    #
    # - **Metric value is null**: The calculation cannot be performed due to
    #   divide by zero or insufficient data
    # - **Metric value is a number (including 0) of defined type**: The
    #   number provided is the calculation result
    # - **MetricResult list is empty**: The request cannot find any data in
    #   the system
    #
    # The following guidelines can help you work with the API:
    #
    # - Each dimension in the metric response must contain a value
    # - Each item in MetricResult must include all requested metrics
    # - If the response is slow due to large result sets, try these
    #   approaches: Add filters to reduce the amount of data returned
    rest_operation get_current_metric_data, "GetCurrentMetricData", ::AWS::Connect::GetCurrentMetricDataRequest, ::AWS::Connect::GetCurrentMetricDataResponse, "POST", "/metrics/current/{InstanceId}", path_shape: "GetCurrentMetricDataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets the real-time active user data from the specified Connect
    # Customer instance.
    rest_operation get_current_user_data, "GetCurrentUserData", ::AWS::Connect::GetCurrentUserDataRequest, ::AWS::Connect::GetCurrentUserDataResponse, "POST", "/metrics/userdata/{InstanceId}", path_shape: "GetCurrentUserDataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Get the hours of operations with the effective override applied.
    rest_operation get_effective_hours_of_operations, "GetEffectiveHoursOfOperations", ::AWS::Connect::GetEffectiveHoursOfOperationsRequest, ::AWS::Connect::GetEffectiveHoursOfOperationsResponse, "GET", "/effective-hours-of-operations/{InstanceId}/{HoursOfOperationId}", path_shape: "GetEffectiveHoursOfOperationsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the status and results of a validation process started by
    # [StartEvaluationFormValidation](https://docs.aws.amazon.com/connect/latest/APIReference/API_StartEvaluationFormValidation.html).
    # Returns the current execution status (`IN_PROGRESS`, `COMPLETED`, or
    # `FAILED`), the validated form version, and when completed, a list of
    # findings that identify structural issues and quality improvements for
    # the evaluation form, and may include suggested fixes. If the
    # validation failed, a reason is provided indicating the cause of the
    # failure.
    rest_operation get_evaluation_form_validation, "GetEvaluationFormValidation", ::AWS::Connect::GetEvaluationFormValidationRequest, ::AWS::Connect::GetEvaluationFormValidationResponse, "GET", "/evaluation-forms/{InstanceId}/{EvaluationFormId}/validation-results", path_shape: "GetEvaluationFormValidationRequest",
      errors: [InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Supports SAML sign-in for Connect Customer. Retrieves a token for
    # federation. The token is for the Connect Customer user which
    # corresponds to the IAM credentials that were used to invoke this
    # action.
    #
    # For more information about how SAML sign-in works in Connect Customer,
    # see [Configure SAML with IAM for Connect Customer in the Connect
    # Customer Administrator
    # Guide.](https://docs.aws.amazon.com/connect/latest/adminguide/configure-saml.html
    # )
    #
    # **Note:**
    #
    # This API doesn't support root users. If you try to invoke
    # GetFederationToken with root credentials, an error message similar to
    # the following one appears:
    #
    # `Provided identity: Principal: .... User: .... cannot be used for
    # federation with Connect Customer`
    rest_operation get_federation_token, "GetFederationToken", ::AWS::Connect::GetFederationTokenRequest, ::AWS::Connect::GetFederationTokenResponse, "GET", "/user/federate/{InstanceId}", path_shape: "GetFederationTokenRequest",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UserNotFoundException],
      traits: {response_contains_sensitive: true}

    # Retrieves the flow associated for a given resource.
    rest_operation get_flow_association, "GetFlowAssociation", ::AWS::Connect::GetFlowAssociationRequest, ::AWS::Connect::GetFlowAssociationResponse, "GET", "/flow-associations/{InstanceId}/{ResourceId}/{ResourceType}", path_shape: "GetFlowAssociationRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets historical metric data from the specified Connect Customer
    # instance.
    #
    # For a description of each historical metric, see [Metrics
    # definitions](https://docs.aws.amazon.com/connect/latest/adminguide/metrics-definitions.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # **Note:**
    #
    # We recommend using the
    # [GetMetricDataV2](https://docs.aws.amazon.com/connect/latest/APIReference/API_GetMetricDataV2.html)
    # API. It provides more flexibility, features, and the ability to query
    # longer time ranges than `GetMetricData`. Use it to retrieve historical
    # agent and contact metrics for the last 3 months, at varying intervals.
    # You can also use it to build custom dashboards to measure historical
    # queue and agent performance. For example, you can track the number of
    # incoming contacts for the last 7 days, with data split by day, to see
    # how contact volume changed per day of the week.
    rest_operation get_metric_data, "GetMetricData", ::AWS::Connect::GetMetricDataRequest, ::AWS::Connect::GetMetricDataResponse, "POST", "/metrics/historical/{InstanceId}", path_shape: "GetMetricDataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets metric data from the specified Connect Customer instance.
    #
    # `GetMetricDataV2` offers more features than
    # [GetMetricData](https://docs.aws.amazon.com/connect/latest/APIReference/API_GetMetricData.html),
    # the previous version of this API. It has new metrics, offers filtering
    # at a metric level, and offers the ability to filter and group data by
    # channels, queues, routing profiles, agents, and agent hierarchy
    # levels. It can retrieve historical data for the last 3 months, at
    # varying intervals. It does not support agent queues.
    #
    # For a description of the historical metrics that are supported by
    # `GetMetricDataV2` and `GetMetricData`, see [Metrics
    # definitions](https://docs.aws.amazon.com/connect/latest/adminguide/metrics-definitions.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # **Note:**
    #
    # When you make a successful API request, you can expect the following
    # metric values in the response:
    #
    # - **Metric value is null**: The calculation cannot be performed due to
    #   divide by zero or insufficient data
    # - **Metric value is a number (including 0) of defined type**: The
    #   number provided is the calculation result
    # - **MetricResult list is empty**: The request cannot find any data in
    #   the system
    #
    # The following guidelines can help you work with the API:
    #
    # - Each dimension in the metric response must contain a value
    # - Each item in MetricResult must include all requested metrics
    # - If the response is slow due to large result sets, try these
    #   approaches: Narrow the time range of your request
    # - Add filters to reduce the amount of data returned
    rest_operation get_metric_data_v2, "GetMetricDataV2", ::AWS::Connect::GetMetricDataV2Request, ::AWS::Connect::GetMetricDataV2Response, "POST", "/metrics/data",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets the prompt file.
    rest_operation get_prompt_file, "GetPromptFile", ::AWS::Connect::GetPromptFileRequest, ::AWS::Connect::GetPromptFileResponse, "GET", "/prompts/{InstanceId}/{PromptId}/file", path_shape: "GetPromptFileRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets details about a specific task template in the specified Connect
    # Customer instance.
    rest_operation get_task_template, "GetTaskTemplate", ::AWS::Connect::GetTaskTemplateRequest, ::AWS::Connect::GetTaskTemplateResponse, "GET", "/instance/{InstanceId}/task/template/{TaskTemplateId}", path_shape: "GetTaskTemplateRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves an overview of a test execution that includes the status of
    # the execution, start and end time, and observation summary.
    rest_operation get_test_case_execution_summary, "GetTestCaseExecutionSummary", ::AWS::Connect::GetTestCaseExecutionSummaryRequest, ::AWS::Connect::GetTestCaseExecutionSummaryResponse, "GET", "/test-cases/{InstanceId}/{TestCaseId}/{TestCaseExecutionId}/summary", path_shape: "GetTestCaseExecutionSummaryRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the current traffic distribution for a given traffic
    # distribution group.
    rest_operation get_traffic_distribution, "GetTrafficDistribution", ::AWS::Connect::GetTrafficDistributionRequest, ::AWS::Connect::GetTrafficDistributionResponse, "GET", "/traffic-distribution/{Id}", path_shape: "GetTrafficDistributionRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Imports a claimed phone number from an external service, such as
    # Amazon Web Services End User Messaging, into a Connect Customer
    # instance. You can call this API only in the same Amazon Web Services
    # Region where the Connect Customer instance was created.
    #
    # **Important:**
    #
    # Call the
    # [DescribePhoneNumber](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribePhoneNumber.html)
    # API to verify the status of a previous `ImportPhoneNumber` operation.
    #
    # If you plan to claim or import numbers and then release numbers
    # frequently, contact us for a service quota exception. Otherwise, it is
    # possible you will be blocked from claiming and releasing any more
    # numbers until up to 180 days past the oldest number released has
    # expired.
    #
    # By default you can claim or import and then release up to 200% of your
    # maximum number of active phone numbers. If you claim or import and
    # then release phone numbers using the UI or API during a rolling 180
    # day cycle that exceeds 200% of your phone number service level quota,
    # you will be blocked from claiming or importing any more numbers until
    # 180 days past the oldest number released has expired.
    #
    # For example, if you already have 99 claimed or imported numbers and a
    # service level quota of 99 phone numbers, and in any 180 day period you
    # release 99, claim 99, and then release 99, you will have exceeded the
    # 200% limit. At that point you are blocked from claiming any more
    # numbers until you open an Amazon Web Services Support ticket.
    rest_operation import_phone_number, "ImportPhoneNumber", ::AWS::Connect::ImportPhoneNumberRequest, ::AWS::Connect::ImportPhoneNumberResponse, "POST", "/phone-number/import",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Imports a media asset (such as a logo) for use in a workspace.
    rest_operation import_workspace_media, "ImportWorkspaceMedia", ::AWS::Connect::ImportWorkspaceMediaRequest, ::AWS::Connect::ImportWorkspaceMediaResponse, "POST", "/workspaces/{InstanceId}/{WorkspaceId}/media", path_shape: "ImportWorkspaceMediaRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists agent statuses.
    rest_operation list_agent_statuses, "ListAgentStatuses", ::AWS::Connect::ListAgentStatusRequest, ::AWS::Connect::ListAgentStatusResponse, "GET", "/agent-status/{InstanceId}", path_shape: "ListAgentStatusRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves a paginated list of analytics dashboard summaries for the
    # specified Connect Customer instance. Use pagination to ensure that the
    # operation returns quickly and successfully.
    rest_operation list_analytics_dashboards, "ListAnalyticsDashboards", ::AWS::Connect::ListAnalyticsDashboardsRequest, ::AWS::Connect::ListAnalyticsDashboardsResponse, "GET", "/analytics-dashboards/{InstanceId}", path_shape: "ListAnalyticsDashboardsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the association status of requested dataset ID for a given
    # Connect Customer instance.
    rest_operation list_analytics_data_associations, "ListAnalyticsDataAssociations", ::AWS::Connect::ListAnalyticsDataAssociationsRequest, ::AWS::Connect::ListAnalyticsDataAssociationsResponse, "GET", "/analytics-data/instance/{InstanceId}/association", path_shape: "ListAnalyticsDataAssociationsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the data lake datasets available to associate with for a given
    # Connect Customer instance.
    rest_operation list_analytics_data_lake_data_sets, "ListAnalyticsDataLakeDataSets", ::AWS::Connect::ListAnalyticsDataLakeDataSetsRequest, ::AWS::Connect::ListAnalyticsDataLakeDataSetsResponse, "GET", "/analytics-data/instance/{InstanceId}/datasets", path_shape: "ListAnalyticsDataLakeDataSetsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves a paginated list of analytics widget summaries for the
    # specified Connect Customer instance. Use pagination to ensure that the
    # operation returns quickly and successfully.
    rest_operation list_analytics_widgets, "ListAnalyticsWidgets", ::AWS::Connect::ListAnalyticsWidgetsRequest, ::AWS::Connect::ListAnalyticsWidgetsResponse, "GET", "/analytics-widgets/{InstanceId}", path_shape: "ListAnalyticsWidgetsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Returns a paginated list of all approved origins associated with the
    # instance.
    rest_operation list_approved_origins, "ListApprovedOrigins", ::AWS::Connect::ListApprovedOriginsRequest, ::AWS::Connect::ListApprovedOriginsResponse, "GET", "/instance/{InstanceId}/approved-origins", path_shape: "ListApprovedOriginsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides information about contact tree, a list of associated contacts
    # with a unique identifier.
    rest_operation list_associated_contacts, "ListAssociatedContacts", ::AWS::Connect::ListAssociatedContactsRequest, ::AWS::Connect::ListAssociatedContactsResponse, "GET", "/contact/associated/{InstanceId}", path_shape: "ListAssociatedContactsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides summary information about the attached files configurations
    # for the specified Connect Customer instance.
    #
    # This API returns effective configurations (custom overrides or
    # defaults) for each attachment scope. If no custom configuration exists
    # for a scope, the default configuration values are returned.
    rest_operation list_attached_files_configurations, "ListAttachedFilesConfigurations", ::AWS::Connect::ListAttachedFilesConfigurationsRequest, ::AWS::Connect::ListAttachedFilesConfigurationsResponse, "GET", "/attached-files-configurations/{InstanceId}", path_shape: "ListAttachedFilesConfigurationsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change. To request access to this API, contact Amazon Web Services
    # Support.
    #
    # Provides summary information about the authentication profiles in a
    # specified Connect Customer instance.
    rest_operation list_authentication_profiles, "ListAuthenticationProfiles", ::AWS::Connect::ListAuthenticationProfilesRequest, ::AWS::Connect::ListAuthenticationProfilesResponse, "GET", "/authentication-profiles-summary/{InstanceId}", path_shape: "ListAuthenticationProfilesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # For the specified version of Amazon Lex, returns a paginated list of
    # all the Amazon Lex bots currently associated with the instance. Use
    # this API to return both Amazon Lex V1 and V2 bots.
    rest_operation list_bots, "ListBots", ::AWS::Connect::ListBotsRequest, ::AWS::Connect::ListBotsResponse, "GET", "/instance/{InstanceId}/bots", path_shape: "ListBotsRequest",
      errors: [InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides information about the child hours of operations for the
    # specified parent hours of operation.
    #
    # For more information about child hours of operations, see [Link
    # overrides from different hours of
    # operation](https://docs.aws.amazon.com/connect/latest/adminguide/hours-of-operation-overrides.html)
    # in the *Administrator Guide*.
    rest_operation list_child_hours_of_operations, "ListChildHoursOfOperations", ::AWS::Connect::ListChildHoursOfOperationsRequest, ::AWS::Connect::ListChildHoursOfOperationsResponse, "GET", "/hours-of-operations/{InstanceId}/{HoursOfOperationId}/hours", path_shape: "ListChildHoursOfOperationsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists contact evaluations in the specified Connect Customer instance.
    rest_operation list_contact_evaluations, "ListContactEvaluations", ::AWS::Connect::ListContactEvaluationsRequest, ::AWS::Connect::ListContactEvaluationsResponse, "GET", "/contact-evaluations/{InstanceId}", path_shape: "ListContactEvaluationsRequest",
      errors: [InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Lists the aliases associated with a flow, including the version that
    # each alias points to.
    rest_operation list_contact_flow_aliases, "ListContactFlowAliases", ::AWS::Connect::ListContactFlowAliasesRequest, ::AWS::Connect::ListContactFlowAliasesResponse, "GET", "/contact-flows/{InstanceId}/{ContactFlowId}/aliases", path_shape: "ListContactFlowAliasesRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists all aliases associated with a contact flow module, showing their
    # current version mappings and metadata.
    rest_operation list_contact_flow_module_aliases, "ListContactFlowModuleAliases", ::AWS::Connect::ListContactFlowModuleAliasesRequest, ::AWS::Connect::ListContactFlowModuleAliasesResponse, "GET", "/contact-flow-modules/{InstanceId}/{ContactFlowModuleId}/aliases", path_shape: "ListContactFlowModuleAliasesRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides information about the flow modules for the specified Connect
    # Customer instance.
    rest_operation list_contact_flow_modules, "ListContactFlowModules", ::AWS::Connect::ListContactFlowModulesRequest, ::AWS::Connect::ListContactFlowModulesResponse, "GET", "/contact-flow-modules-summary/{InstanceId}", path_shape: "ListContactFlowModulesRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves a paginated list of all versions for a specific contact flow
    # module.
    rest_operation list_contact_flow_module_versions, "ListContactFlowModuleVersions", ::AWS::Connect::ListContactFlowModuleVersionsRequest, ::AWS::Connect::ListContactFlowModuleVersionsResponse, "GET", "/contact-flow-modules/{InstanceId}/{ContactFlowModuleId}/versions", path_shape: "ListContactFlowModuleVersionsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides information about the flows for the specified Connect
    # Customer instance.
    #
    # You can also create and update flows using the [Connect Customer Flow
    # language](https://docs.aws.amazon.com/connect/latest/APIReference/flow-language.html).
    #
    # For more information about flows, see
    # [Flows](https://docs.aws.amazon.com/connect/latest/adminguide/concepts-contact-flows.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation list_contact_flows, "ListContactFlows", ::AWS::Connect::ListContactFlowsRequest, ::AWS::Connect::ListContactFlowsResponse, "GET", "/contact-flows-summary/{InstanceId}", path_shape: "ListContactFlowsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns all the available versions for the specified Connect Customer
    # instance and flow identifier.
    rest_operation list_contact_flow_versions, "ListContactFlowVersions", ::AWS::Connect::ListContactFlowVersionsRequest, ::AWS::Connect::ListContactFlowVersionsResponse, "GET", "/contact-flows/{InstanceId}/{ContactFlowId}/versions", path_shape: "ListContactFlowVersionsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # For the specified `referenceTypes`, returns a list of references
    # associated with the contact. *References* are links to documents that
    # are related to a contact, such as emails, attachments, or URLs.
    rest_operation list_contact_references, "ListContactReferences", ::AWS::Connect::ListContactReferencesRequest, ::AWS::Connect::ListContactReferencesResponse, "GET", "/contact/references/{InstanceId}/{ContactId}", path_shape: "ListContactReferencesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns all attributes for a specified data table. A maximum of 100
    # attributes per data table is allowed. Customers can request an
    # increase by using Amazon Web Services Service Quotas. The response can
    # be filtered by specific attribute IDs for CloudFormation integration.
    rest_operation list_data_table_attributes, "ListDataTableAttributes", ::AWS::Connect::ListDataTableAttributesRequest, ::AWS::Connect::ListDataTableAttributesResponse, "POST", "/data-tables/{InstanceId}/{DataTableId}/attributes", path_shape: "ListDataTableAttributesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists all primary value combinations for a given data table. Returns
    # the unique combinations of primary attribute values that identify
    # records in the table. Up to 100 records are returned per request.
    rest_operation list_data_table_primary_values, "ListDataTablePrimaryValues", ::AWS::Connect::ListDataTablePrimaryValuesRequest, ::AWS::Connect::ListDataTablePrimaryValuesResponse, "POST", "/data-tables/{InstanceId}/{DataTableId}/values/list-primary", path_shape: "ListDataTablePrimaryValuesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists all data tables for the specified Amazon Connect instance.
    # Returns summary information for each table including basic metadata
    # and modification details.
    rest_operation list_data_tables, "ListDataTables", ::AWS::Connect::ListDataTablesRequest, ::AWS::Connect::ListDataTablesResponse, "GET", "/data-tables/{InstanceId}", path_shape: "ListDataTablesRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists values stored in a data table with optional filtering by record
    # IDs or primary attribute values. Returns the raw stored values along
    # with metadata such as lock versions and modification timestamps.
    rest_operation list_data_table_values, "ListDataTableValues", ::AWS::Connect::ListDataTableValuesRequest, ::AWS::Connect::ListDataTableValuesResponse, "POST", "/data-tables/{InstanceId}/{DataTableId}/values/list", path_shape: "ListDataTableValuesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the default vocabularies for the specified Connect Customer
    # instance.
    rest_operation list_default_vocabularies, "ListDefaultVocabularies", ::AWS::Connect::ListDefaultVocabulariesRequest, ::AWS::Connect::ListDefaultVocabulariesResponse, "POST", "/default-vocabulary-summary/{InstanceId}", path_shape: "ListDefaultVocabulariesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ThrottlingException]

    # Lists all security profiles attached to a Q in Connect AIAgent Entity
    # in an Amazon Connect instance.
    rest_operation list_entity_security_profiles, "ListEntitySecurityProfiles", ::AWS::Connect::ListEntitySecurityProfilesRequest, ::AWS::Connect::ListEntitySecurityProfilesResponse, "POST", "/entity-security-profiles-summary/{InstanceId}", path_shape: "ListEntitySecurityProfilesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the available AI versions for evaluation forms in the specified
    # Connect Customer instance.
    rest_operation list_evaluation_form_ai_versions, "ListEvaluationFormAIVersions", ::AWS::Connect::ListEvaluationFormAIVersionsRequest, ::AWS::Connect::ListEvaluationFormAIVersionsResponse, "GET", "/instances/{InstanceId}/evaluation-form-ai-versions", path_shape: "ListEvaluationFormAIVersionsRequest",
      errors: [InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Lists evaluation forms in the specified Connect Customer instance.
    rest_operation list_evaluation_forms, "ListEvaluationForms", ::AWS::Connect::ListEvaluationFormsRequest, ::AWS::Connect::ListEvaluationFormsResponse, "GET", "/evaluation-forms/{InstanceId}", path_shape: "ListEvaluationFormsRequest",
      errors: [InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Lists versions of an evaluation form in the specified Connect Customer
    # instance.
    rest_operation list_evaluation_form_versions, "ListEvaluationFormVersions", ::AWS::Connect::ListEvaluationFormVersionsRequest, ::AWS::Connect::ListEvaluationFormVersionsResponse, "GET", "/evaluation-forms/{InstanceId}/{EvaluationFormId}/versions", path_shape: "ListEvaluationFormVersionsRequest",
      errors: [InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Lists extraction definitions in the specified Connect Customer
    # instance.
    rest_operation list_extraction_definitions, "ListExtractionDefinitions", ::AWS::Connect::ListExtractionDefinitionsRequest, ::AWS::Connect::ListExtractionDefinitionsResponse, "GET", "/extraction-definitions/{InstanceId}", path_shape: "ListExtractionDefinitionsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # List the flow association based on the filters.
    rest_operation list_flow_associations, "ListFlowAssociations", ::AWS::Connect::ListFlowAssociationsRequest, ::AWS::Connect::ListFlowAssociationsResponse, "GET", "/flow-associations-summary/{InstanceId}", path_shape: "ListFlowAssociationsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # List the hours of operation overrides.
    rest_operation list_hours_of_operation_overrides, "ListHoursOfOperationOverrides", ::AWS::Connect::ListHoursOfOperationOverridesRequest, ::AWS::Connect::ListHoursOfOperationOverridesResponse, "GET", "/hours-of-operations/{InstanceId}/{HoursOfOperationId}/overrides", path_shape: "ListHoursOfOperationOverridesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides information about the hours of operation for the specified
    # Connect Customer instance.
    #
    # For more information about hours of operation, see [Set the Hours of
    # Operation for a
    # Queue](https://docs.aws.amazon.com/connect/latest/adminguide/set-hours-operation.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation list_hours_of_operations, "ListHoursOfOperations", ::AWS::Connect::ListHoursOfOperationsRequest, ::AWS::Connect::ListHoursOfOperationsResponse, "GET", "/hours-of-operations-summary/{InstanceId}", path_shape: "ListHoursOfOperationsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Returns a paginated list of all attribute types for the given
    # instance.
    rest_operation list_instance_attributes, "ListInstanceAttributes", ::AWS::Connect::ListInstanceAttributesRequest, ::AWS::Connect::ListInstanceAttributesResponse, "GET", "/instance/{InstanceId}/attributes", path_shape: "ListInstanceAttributesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Return a list of instances which are in active state,
    # creation-in-progress state, and failed state. Instances that aren't
    # successfully created (they are in a failed state) are returned only
    # for 24 hours after the CreateInstance API was invoked.
    rest_operation list_instances, "ListInstances", ::AWS::Connect::ListInstancesRequest, ::AWS::Connect::ListInstancesResponse, "GET", "/instance",
      errors: [InternalServiceException, InvalidRequestException],
      traits: {response_contains_sensitive: true}

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Returns a paginated list of storage configs for the identified
    # instance and resource type.
    rest_operation list_instance_storage_configs, "ListInstanceStorageConfigs", ::AWS::Connect::ListInstanceStorageConfigsRequest, ::AWS::Connect::ListInstanceStorageConfigsResponse, "GET", "/instance/{InstanceId}/storage-configs", path_shape: "ListInstanceStorageConfigsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides summary information about the Amazon Web Services resource
    # associations for the specified Connect Customer instance.
    rest_operation list_integration_associations, "ListIntegrationAssociations", ::AWS::Connect::ListIntegrationAssociationsRequest, ::AWS::Connect::ListIntegrationAssociationsResponse, "GET", "/instance/{InstanceId}/integration-associations", path_shape: "ListIntegrationAssociationsRequest",
      errors: [InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Returns a paginated list of all Lambda functions that display in the
    # dropdown options in the relevant flow blocks.
    rest_operation list_lambda_functions, "ListLambdaFunctions", ::AWS::Connect::ListLambdaFunctionsRequest, ::AWS::Connect::ListLambdaFunctionsResponse, "GET", "/instance/{InstanceId}/lambda-functions", path_shape: "ListLambdaFunctionsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Returns a paginated list of all the Amazon Lex V1 bots currently
    # associated with the instance. To return both Amazon Lex V1 and V2
    # bots, use the
    # [ListBots](https://docs.aws.amazon.com/connect/latest/APIReference/API_ListBots.html)
    # API.
    rest_operation list_lex_bots, "ListLexBots", ::AWS::Connect::ListLexBotsRequest, ::AWS::Connect::ListLexBotsResponse, "GET", "/instance/{InstanceId}/lex-bots", path_shape: "ListLexBotsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves a paginated list of metric summaries for the specified
    # Connect Customer instance. Use pagination to ensure that the operation
    # returns quickly and successfully.
    rest_operation list_metrics, "ListMetrics", ::AWS::Connect::ListMetricsRequest, ::AWS::Connect::ListMetricsResponse, "GET", "/metrics/definitions/{InstanceId}", path_shape: "ListMetricsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves a paginated list of all notifications in the Amazon Connect
    # instance.
    rest_operation list_notifications, "ListNotifications", ::AWS::Connect::ListNotificationsRequest, ::AWS::Connect::ListNotificationsResponse, "GET", "/notifications/{InstanceId}", path_shape: "ListNotificationsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides information about the phone numbers for the specified Connect
    # Customer instance.
    #
    # For more information about phone numbers, see [Set Up Phone Numbers
    # for Your Contact
    # Center](https://docs.aws.amazon.com/connect/latest/adminguide/contact-center-phone-number.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # **Important:**
    #
    # - We recommend using
    #   [ListPhoneNumbersV2](https://docs.aws.amazon.com/connect/latest/APIReference/API_ListPhoneNumbersV2.html)
    #   to return phone number types. ListPhoneNumbers doesn't support
    #   number types `UIFN`, `SHARED`, `THIRD_PARTY_TF`, and
    #   `THIRD_PARTY_DID`. While it returns numbers of those types, it
    #   incorrectly lists them as `TOLL_FREE` or `DID`.
    # - The phone number `Arn` value that is returned from each of the items
    #   in the
    #   [PhoneNumberSummaryList](https://docs.aws.amazon.com/connect/latest/APIReference/API_ListPhoneNumbers.html#connect-ListPhoneNumbers-response-PhoneNumberSummaryList)
    #   cannot be used to tag phone number resources. It will fail with a
    #   `ResourceNotFoundException`. Instead, use the
    #   [ListPhoneNumbersV2](https://docs.aws.amazon.com/connect/latest/APIReference/API_ListPhoneNumbersV2.html)
    #   API. It returns the new phone number ARN that can be used to tag
    #   phone number resources.
    rest_operation list_phone_numbers, "ListPhoneNumbers", ::AWS::Connect::ListPhoneNumbersRequest, ::AWS::Connect::ListPhoneNumbersResponse, "GET", "/phone-numbers-summary/{InstanceId}", path_shape: "ListPhoneNumbersRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists phone numbers claimed to your Connect Customer instance or
    # traffic distribution group. If the provided `TargetArn` is a traffic
    # distribution group, you can call this API in both Amazon Web Services
    # Regions associated with traffic distribution group.
    #
    # For more information about phone numbers, see [Set Up Phone Numbers
    # for Your Contact
    # Center](https://docs.aws.amazon.com/connect/latest/adminguide/contact-center-phone-number.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # **Note:**
    #
    # - When given an instance ARN, `ListPhoneNumbersV2` returns only the
    #   phone numbers claimed to the instance.
    # - When given a traffic distribution group ARN `ListPhoneNumbersV2`
    #   returns only the phone numbers claimed to the traffic distribution
    #   group.
    rest_operation list_phone_numbers_v2, "ListPhoneNumbersV2", ::AWS::Connect::ListPhoneNumbersV2Request, ::AWS::Connect::ListPhoneNumbersV2Response, "POST", "/phone-number/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Lists predefined attributes for the specified Connect Customer
    # instance. A *predefined attribute* is made up of a name and a value.
    # You can use predefined attributes for:
    #
    # - Routing proficiency (for example, agent certification) that has
    #   predefined values (for example, a list of possible certifications).
    #   For more information, see [Create predefined attributes for routing
    #   contacts to
    #   agents](https://docs.aws.amazon.com/connect/latest/adminguide/predefined-attributes.html).
    # - Contact information that varies between transfers or conferences,
    #   such as the name of the business unit handling the contact. For more
    #   information, see [Use contact segment
    #   attributes](https://docs.aws.amazon.com/connect/latest/adminguide/use-contact-segment-attributes.html).
    #
    # For the predefined attributes per instance quota, see [Connect
    # Customer
    # quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#connect-quotas).
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation list_predefined_attributes, "ListPredefinedAttributes", ::AWS::Connect::ListPredefinedAttributesRequest, ::AWS::Connect::ListPredefinedAttributesResponse, "GET", "/predefined-attributes/{InstanceId}", path_shape: "ListPredefinedAttributesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides information about the prompts for the specified Connect
    # Customer instance.
    rest_operation list_prompts, "ListPrompts", ::AWS::Connect::ListPromptsRequest, ::AWS::Connect::ListPromptsResponse, "GET", "/prompts-summary/{InstanceId}", path_shape: "ListPromptsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists all email addresses that are currently associated with a
    # specific queue, providing details about which "From" email addresses
    # agents can select when handling email contacts. This helps
    # administrators manage agent email address options and understand the
    # available choices for different brands and business units.
    #
    # **Important things to know**
    #
    # - The response includes metadata about each email address available
    #   for agent selection, including whether it's configured as the
    #   default outbound email.
    # - Agents can select from these email addresses when replying to
    #   inbound contacts or initiating outbound contacts in this queue.
    # - The list includes both explicitly associated email addresses and any
    #   default outbound email address configured for the queue.
    # - Results are paginated to handle queues with many associated email
    #   addresses (up to 50 per queue).
    rest_operation list_queue_email_addresses, "ListQueueEmailAddresses", ::AWS::Connect::ListQueueEmailAddressesRequest, ::AWS::Connect::ListQueueEmailAddressesResponse, "GET", "/queues/{InstanceId}/{QueueId}/email-addresses", path_shape: "ListQueueEmailAddressesRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the quick connects associated with a queue.
    rest_operation list_queue_quick_connects, "ListQueueQuickConnects", ::AWS::Connect::ListQueueQuickConnectsRequest, ::AWS::Connect::ListQueueQuickConnectsResponse, "GET", "/queues/{InstanceId}/{QueueId}/quick-connects", path_shape: "ListQueueQuickConnectsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides information about the queues for the specified Connect
    # Customer instance.
    #
    # If you do not specify a `QueueTypes` parameter, both standard and
    # agent queues are returned. This might cause an unexpected truncation
    # of results if you have more than 1000 agents and you limit the number
    # of results of the API call in code.
    #
    # For more information about queues, see [Queues: Standard and
    # Agent](https://docs.aws.amazon.com/connect/latest/adminguide/concepts-queues-standard-and-agent.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation list_queues, "ListQueues", ::AWS::Connect::ListQueuesRequest, ::AWS::Connect::ListQueuesResponse, "GET", "/queues-summary/{InstanceId}", path_shape: "ListQueuesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides information about the quick connects for the specified
    # Connect Customer instance.
    rest_operation list_quick_connects, "ListQuickConnects", ::AWS::Connect::ListQuickConnectsRequest, ::AWS::Connect::ListQuickConnectsResponse, "GET", "/quick-connects/{InstanceId}", path_shape: "ListQuickConnectsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides a list of analysis segments for a real-time chat analysis
    # session. This API supports CHAT channels only.
    #
    # **Important:**
    #
    # This API does not support VOICE. If you attempt to use it for VOICE,
    # an `InvalidRequestException` occurs.
    rest_operation list_realtime_contact_analysis_segments_v2, "ListRealtimeContactAnalysisSegmentsV2", ::AWS::Connect::ListRealtimeContactAnalysisSegmentsV2Request, ::AWS::Connect::ListRealtimeContactAnalysisSegmentsV2Response, "POST", "/contact/list-real-time-analysis-segments-v2/{InstanceId}/{ContactId}", path_shape: "ListRealtimeContactAnalysisSegmentsV2Request",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, OutputTypeNotFoundException, ResourceNotFoundException, ThrottlingException]

    # Lists replication findings for resources of a specified resource type
    # in a specified Connect Customer instance. A replication finding
    # describes a single resource whose replication to one or more Regions
    # is incomplete or has encountered an error. Results are returned in
    # pages. This operation is available only for instances that are set up
    # for Global Resiliency.
    rest_operation list_replication_findings, "ListReplicationFindings", ::AWS::Connect::ListReplicationFindingsRequest, ::AWS::Connect::ListReplicationFindingsResponse, "GET", "/replication-findings/{InstanceId}", path_shape: "ListReplicationFindingsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the manual assignment queues associated with a routing profile.
    #
    # **Use cases**
    #
    # Following are common uses cases for this API:
    #
    # - This API returns list of queues where contacts can be manually
    #   assigned or picked by an agent who has access to the Worklist app.
    #   The user can additionally filter on queues, if they have access to
    #   those queues (otherwise a invalid request exception will be thrown).
    #   For information about how manual contact assignment works in the
    #   agent workspace, see the [Access the Worklist app in the Connect
    #   Customer agent
    #   workspace](https://docs.aws.amazon.com/connect/latest/adminguide/worklist-app.html)
    #   in the *Connect Customer Administrator Guide*.
    #
    # **Important things to know**
    #
    # - This API only returns the manual assignment queues associated with a
    #   routing profile. Use the ListRoutingProfileQueues API to list the
    #   auto assignment queues for the routing profile.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation list_routing_profile_manual_assignment_queues, "ListRoutingProfileManualAssignmentQueues", ::AWS::Connect::ListRoutingProfileManualAssignmentQueuesRequest, ::AWS::Connect::ListRoutingProfileManualAssignmentQueuesResponse, "GET", "/routing-profiles/{InstanceId}/{RoutingProfileId}/manual-assignment-queues", path_shape: "ListRoutingProfileManualAssignmentQueuesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the queues associated with a routing profile.
    rest_operation list_routing_profile_queues, "ListRoutingProfileQueues", ::AWS::Connect::ListRoutingProfileQueuesRequest, ::AWS::Connect::ListRoutingProfileQueuesResponse, "GET", "/routing-profiles/{InstanceId}/{RoutingProfileId}/queues", path_shape: "ListRoutingProfileQueuesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides summary information about the routing profiles for the
    # specified Connect Customer instance.
    #
    # For more information about routing profiles, see [Routing
    # Profiles](https://docs.aws.amazon.com/connect/latest/adminguide/concepts-routing.html)
    # and [Create a Routing
    # Profile](https://docs.aws.amazon.com/connect/latest/adminguide/routing-profiles.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation list_routing_profiles, "ListRoutingProfiles", ::AWS::Connect::ListRoutingProfilesRequest, ::AWS::Connect::ListRoutingProfilesResponse, "GET", "/routing-profiles-summary/{InstanceId}", path_shape: "ListRoutingProfilesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # List all rules for the specified Connect Customer instance.
    rest_operation list_rules, "ListRules", ::AWS::Connect::ListRulesRequest, ::AWS::Connect::ListRulesResponse, "GET", "/rules/{InstanceId}", path_shape: "ListRulesRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Returns a paginated list of all security keys associated with the
    # instance.
    rest_operation list_security_keys, "ListSecurityKeys", ::AWS::Connect::ListSecurityKeysRequest, ::AWS::Connect::ListSecurityKeysResponse, "GET", "/instance/{InstanceId}/security-keys", path_shape: "ListSecurityKeysRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of the allowed AI agents in a specific security
    # profile.
    rest_operation list_security_profile_ai_agents, "ListSecurityProfileAIAgents", ::AWS::Connect::ListSecurityProfileAIAgentsRequest, ::AWS::Connect::ListSecurityProfileAIAgentsResponse, "GET", "/security-profiles-ai-agents/{InstanceId}/{SecurityProfileId}", path_shape: "ListSecurityProfileAIAgentsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of third-party applications or MCP Servers in a
    # specific security profile.
    rest_operation list_security_profile_applications, "ListSecurityProfileApplications", ::AWS::Connect::ListSecurityProfileApplicationsRequest, ::AWS::Connect::ListSecurityProfileApplicationsResponse, "GET", "/security-profiles-applications/{InstanceId}/{SecurityProfileId}", path_shape: "ListSecurityProfileApplicationsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # A list of Flow Modules an AI Agent can invoke as a tool
    rest_operation list_security_profile_flow_modules, "ListSecurityProfileFlowModules", ::AWS::Connect::ListSecurityProfileFlowModulesRequest, ::AWS::Connect::ListSecurityProfileFlowModulesResponse, "GET", "/security-profiles-flow-modules/{InstanceId}/{SecurityProfileId}", path_shape: "ListSecurityProfileFlowModulesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the permissions granted to a security profile.
    #
    # For information about security profiles, see [Security
    # Profiles](https://docs.aws.amazon.com/connect/latest/adminguide/connect-security-profiles.html)
    # in the *Connect Customer Administrator Guide*. For a mapping of the
    # API name and user interface name of the security profile permissions,
    # see [List of security profile
    # permissions](https://docs.aws.amazon.com/connect/latest/adminguide/security-profile-list.html).
    rest_operation list_security_profile_permissions, "ListSecurityProfilePermissions", ::AWS::Connect::ListSecurityProfilePermissionsRequest, ::AWS::Connect::ListSecurityProfilePermissionsResponse, "GET", "/security-profiles-permissions/{InstanceId}/{SecurityProfileId}", path_shape: "ListSecurityProfilePermissionsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides summary information about the security profiles for the
    # specified Connect Customer instance.
    #
    # For more information about security profiles, see [Security
    # Profiles](https://docs.aws.amazon.com/connect/latest/adminguide/connect-security-profiles.html)
    # in the *Connect Customer Administrator Guide*. For a mapping of the
    # API name and user interface name of the security profile permissions,
    # see [List of security profile
    # permissions](https://docs.aws.amazon.com/connect/latest/adminguide/security-profile-list.html).
    rest_operation list_security_profiles, "ListSecurityProfiles", ::AWS::Connect::ListSecurityProfilesRequest, ::AWS::Connect::ListSecurityProfilesResponse, "GET", "/security-profiles-summary/{InstanceId}", path_shape: "ListSecurityProfilesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the tags for the specified resource.
    #
    # For sample policies that use tags, see [Connect Customer
    # Identity-Based Policy
    # Examples](https://docs.aws.amazon.com/connect/latest/adminguide/security_iam_id-based-policy-examples.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Connect::ListTagsForResourceRequest, ::AWS::Connect::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists task templates for the specified Connect Customer instance.
    rest_operation list_task_templates, "ListTaskTemplates", ::AWS::Connect::ListTaskTemplatesRequest, ::AWS::Connect::ListTaskTemplatesResponse, "GET", "/instance/{InstanceId}/task/template", path_shape: "ListTaskTemplatesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists detailed steps of test case execution that includes all
    # observations along with actions taken and data associated in the
    # specified Amazon Connect instance.
    rest_operation list_test_case_execution_records, "ListTestCaseExecutionRecords", ::AWS::Connect::ListTestCaseExecutionRecordsRequest, ::AWS::Connect::ListTestCaseExecutionRecordsResponse, "GET", "/test-cases/{InstanceId}/{TestCaseId}/{TestCaseExecutionId}/records", path_shape: "ListTestCaseExecutionRecordsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists all test case executions and allows filtering by test case id,
    # test case name, start time, end time or status of the execution for
    # the specified Amazon Connect instance.
    rest_operation list_test_case_executions, "ListTestCaseExecutions", ::AWS::Connect::ListTestCaseExecutionsRequest, ::AWS::Connect::ListTestCaseExecutionsResponse, "GET", "/test-case-executions/{InstanceId}", path_shape: "ListTestCaseExecutionsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the test cases present in the specific Amazon Connect instance.
    rest_operation list_test_cases, "ListTestCases", ::AWS::Connect::ListTestCasesRequest, ::AWS::Connect::ListTestCasesResponse, "GET", "/test-cases-summary/{InstanceId}", path_shape: "ListTestCasesRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists traffic distribution groups.
    rest_operation list_traffic_distribution_groups, "ListTrafficDistributionGroups", ::AWS::Connect::ListTrafficDistributionGroupsRequest, ::AWS::Connect::ListTrafficDistributionGroupsResponse, "GET", "/traffic-distribution-groups",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ThrottlingException]

    # Lists traffic distribution group users.
    rest_operation list_traffic_distribution_group_users, "ListTrafficDistributionGroupUsers", ::AWS::Connect::ListTrafficDistributionGroupUsersRequest, ::AWS::Connect::ListTrafficDistributionGroupUsersResponse, "GET", "/traffic-distribution-group/{TrafficDistributionGroupId}/user", path_shape: "ListTrafficDistributionGroupUsersRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the use cases for the integration association.
    rest_operation list_use_cases, "ListUseCases", ::AWS::Connect::ListUseCasesRequest, ::AWS::Connect::ListUseCasesResponse, "GET", "/instance/{InstanceId}/integration-associations/{IntegrationAssociationId}/use-cases", path_shape: "ListUseCasesRequest",
      errors: [InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides summary information about the hierarchy groups for the
    # specified Connect Customer instance.
    #
    # For more information about agent hierarchies, see [Set Up Agent
    # Hierarchies](https://docs.aws.amazon.com/connect/latest/adminguide/agent-hierarchy.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation list_user_hierarchy_groups, "ListUserHierarchyGroups", ::AWS::Connect::ListUserHierarchyGroupsRequest, ::AWS::Connect::ListUserHierarchyGroupsResponse, "GET", "/user-hierarchy-groups-summary/{InstanceId}", path_shape: "ListUserHierarchyGroupsRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves a paginated list of notifications for a specific user,
    # including the notification status for that user.
    rest_operation list_user_notifications, "ListUserNotifications", ::AWS::Connect::ListUserNotificationsRequest, ::AWS::Connect::ListUserNotificationsResponse, "GET", "/users/{InstanceId}/{UserId}/notifications", path_shape: "ListUserNotificationsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists proficiencies associated with a user.
    rest_operation list_user_proficiencies, "ListUserProficiencies", ::AWS::Connect::ListUserProficienciesRequest, ::AWS::Connect::ListUserProficienciesResponse, "GET", "/users/{InstanceId}/{UserId}/proficiencies", path_shape: "ListUserProficienciesRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Provides summary information about the users for the specified Connect
    # Customer instance.
    rest_operation list_users, "ListUsers", ::AWS::Connect::ListUsersRequest, ::AWS::Connect::ListUsersResponse, "GET", "/users-summary/{InstanceId}", path_shape: "ListUsersRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns views in the given instance.
    #
    # Results are sorted primarily by type, and secondarily by name.
    rest_operation list_views, "ListViews", ::AWS::Connect::ListViewsRequest, ::AWS::Connect::ListViewsResponse, "GET", "/views/{InstanceId}", path_shape: "ListViewsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Returns all the available versions for the specified Connect Customer
    # instance and view identifier.
    #
    # Results will be sorted from highest to lowest.
    rest_operation list_view_versions, "ListViewVersions", ::AWS::Connect::ListViewVersionsRequest, ::AWS::Connect::ListViewVersionsResponse, "GET", "/views/{InstanceId}/{ViewId}/versions", path_shape: "ListViewVersionsRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Lists media assets (such as logos) associated with a workspace.
    rest_operation list_workspace_media, "ListWorkspaceMedia", ::AWS::Connect::ListWorkspaceMediaRequest, ::AWS::Connect::ListWorkspaceMediaResponse, "GET", "/workspaces/{InstanceId}/{WorkspaceId}/media", path_shape: "ListWorkspaceMediaRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the page configurations in a workspace, including the views
    # assigned to each page.
    rest_operation list_workspace_pages, "ListWorkspacePages", ::AWS::Connect::ListWorkspacePagesRequest, ::AWS::Connect::ListWorkspacePagesResponse, "GET", "/workspaces/{InstanceId}/{WorkspaceId}/pages", path_shape: "ListWorkspacePagesRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists the workspaces in an Amazon Connect instance.
    rest_operation list_workspaces, "ListWorkspaces", ::AWS::Connect::ListWorkspacesRequest, ::AWS::Connect::ListWorkspacesResponse, "GET", "/workspaces/{InstanceId}", path_shape: "ListWorkspacesRequest",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Initiates silent monitoring of a contact. The Contact Control Panel
    # (CCP) of the user specified by *userId* will be set to silent
    # monitoring mode on the contact.
    rest_operation monitor_contact, "MonitorContact", ::AWS::Connect::MonitorContactRequest, ::AWS::Connect::MonitorContactResponse, "POST", "/contact/monitor",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Pauses an ongoing task or email contact.
    rest_operation pause_contact, "PauseContact", ::AWS::Connect::PauseContactRequest, ::AWS::Connect::PauseContactResponse, "POST", "/contact/pause",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Changes the current status of a user or agent in Connect Customer. If
    # the agent is currently handling a contact, this sets the agent's next
    # status.
    #
    # For more information, see [Agent
    # status](https://docs.aws.amazon.com/connect/latest/adminguide/metrics-agent-status.html)
    # and [Set your next
    # status](https://docs.aws.amazon.com/connect/latest/adminguide/set-next-status.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation put_user_status, "PutUserStatus", ::AWS::Connect::PutUserStatusRequest, ::AWS::Connect::PutUserStatusResponse, "PUT", "/users/{InstanceId}/{UserId}/status", path_shape: "PutUserStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Releases a phone number previously claimed to a Connect Customer
    # instance or traffic distribution group. You can call this API only in
    # the Amazon Web Services Region where the number was claimed.
    #
    # **Important:**
    #
    # To release phone numbers from a traffic distribution group, use the
    # `ReleasePhoneNumber` API, not the Connect Customer admin website.
    #
    # After releasing a phone number, the phone number enters into a
    # cooldown period for up to 180 days. It cannot be searched for or
    # claimed again until the period has ended. If you accidentally release
    # a phone number, contact Amazon Web Services Support.
    #
    # If you plan to claim and release numbers frequently, contact us for a
    # service quota exception. Otherwise, it is possible you will be blocked
    # from claiming and releasing any more numbers until up to 180 days past
    # the oldest number released has expired.
    #
    # By default you can claim and release up to 200% of your maximum number
    # of active phone numbers. If you claim and release phone numbers using
    # the UI or API during a rolling 180 day cycle that exceeds 200% of your
    # phone number service level quota, you will be blocked from claiming
    # any more numbers until 180 days past the oldest number released has
    # expired.
    #
    # For example, if you already have 99 claimed numbers and a service
    # level quota of 99 phone numbers, and in any 180 day period you release
    # 99, claim 99, and then release 99, you will have exceeded the 200%
    # limit. At that point you are blocked from claiming any more numbers
    # until you open an Amazon Web Services support ticket.
    rest_operation release_phone_number, "ReleasePhoneNumber", ::AWS::Connect::ReleasePhoneNumberRequest, nil, "DELETE", "/phone-number/{PhoneNumberId}", return_type: Nil, path_shape: "ReleasePhoneNumberRequest",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidParameterException, ResourceInUseException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Replicates a Connect Customer instance in the specified Amazon Web
    # Services Region and copies configuration information for Connect
    # Customer resources across Amazon Web Services Regions.
    #
    # For more information about replicating a Connect Customer instance,
    # see [Create a replica of your existing Connect Customer
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/create-replica-connect-instance.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation replicate_instance, "ReplicateInstance", ::AWS::Connect::ReplicateInstanceRequest, ::AWS::Connect::ReplicateInstanceResponse, "POST", "/instance/{InstanceId}/replicate", path_shape: "ReplicateInstanceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ResourceNotReadyException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Resumes a task or email contact in a paused state.
    rest_operation resume_contact, "ResumeContact", ::AWS::Connect::ResumeContactRequest, ::AWS::Connect::ResumeContactResponse, "POST", "/contact/resume",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # When a contact is being recorded, and the recording has been suspended
    # using SuspendContactRecording, this API resumes recording whatever
    # recording is selected in the flow configuration: call, screen, or
    # both. If only call recording or only screen recording is enabled, then
    # it would resume.
    #
    # Voice and screen recordings are supported.
    rest_operation resume_contact_recording, "ResumeContactRecording", ::AWS::Connect::ResumeContactRecordingRequest, ::AWS::Connect::ResumeContactRecordingResponse, "POST", "/contact/resume-recording",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidActiveRegionException, InvalidRequestException, ResourceNotFoundException]

    # Searches AgentStatuses in a Connect Customer instance, with optional
    # filtering.
    rest_operation search_agent_statuses, "SearchAgentStatuses", ::AWS::Connect::SearchAgentStatusesRequest, ::AWS::Connect::SearchAgentStatusesResponse, "POST", "/search-agent-statuses",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches for analytics dashboards in the specified Connect Customer
    # instance using search criteria and optional tag-based filters. Use
    # pagination to ensure that the operation returns quickly and
    # successfully.
    rest_operation search_analytics_dashboards, "SearchAnalyticsDashboards", ::AWS::Connect::SearchAnalyticsDashboardsRequest, ::AWS::Connect::SearchAnalyticsDashboardsResponse, "POST", "/search-analytics-dashboards",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches for analytics widgets in the specified Connect Customer
    # instance using search criteria and optional tag-based filters. Use
    # pagination to ensure that the operation returns quickly and
    # successfully.
    rest_operation search_analytics_widgets, "SearchAnalyticsWidgets", ::AWS::Connect::SearchAnalyticsWidgetsRequest, ::AWS::Connect::SearchAnalyticsWidgetsResponse, "POST", "/search-analytics-widgets",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches for available phone numbers that you can claim to your
    # Connect Customer instance or traffic distribution group. If the
    # provided `TargetArn` is a traffic distribution group, you can call
    # this API in both Amazon Web Services Regions associated with the
    # traffic distribution group.
    rest_operation search_available_phone_numbers, "SearchAvailablePhoneNumbers", ::AWS::Connect::SearchAvailablePhoneNumbersRequest, ::AWS::Connect::SearchAvailablePhoneNumbersResponse, "POST", "/phone-number/search-available",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, ThrottlingException]

    # Searches contact evaluations in a Connect Customer instance, with
    # optional filtering.
    #
    # **Use cases**
    #
    # Following are common uses cases for this API:
    #
    # - Find contact evaluations by using specific search criteria.
    # - Find contact evaluations that are tagged with a specific set of
    #   tags.
    #
    # **Important things to know**
    #
    # - A Search operation, unlike a List operation, takes time to index
    #   changes to resource (create, update or delete). If you don't see
    #   updated information for recently changed contact evaluations, try
    #   calling the API again in a few seconds.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation search_contact_evaluations, "SearchContactEvaluations", ::AWS::Connect::SearchContactEvaluationsRequest, ::AWS::Connect::SearchContactEvaluationsResponse, "POST", "/search-contact-evaluations",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches the flow modules in a Connect Customer instance, with
    # optional filtering.
    rest_operation search_contact_flow_modules, "SearchContactFlowModules", ::AWS::Connect::SearchContactFlowModulesRequest, ::AWS::Connect::SearchContactFlowModulesResponse, "POST", "/search-contact-flow-modules",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches the flows in a Connect Customer instance, with optional
    # filtering.
    rest_operation search_contact_flows, "SearchContactFlows", ::AWS::Connect::SearchContactFlowsRequest, ::AWS::Connect::SearchContactFlowsResponse, "POST", "/search-contact-flows",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches contacts in a Connect Customer instance.
    rest_operation search_contacts, "SearchContacts", ::AWS::Connect::SearchContactsRequest, ::AWS::Connect::SearchContactsResponse, "POST", "/search-contacts",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Searches for data tables based on the table's ID, name, and
    # description. In the future, this operation can support searching on
    # attribute names and possibly primary values. Follows other search
    # operations closely and supports both search criteria and filters.
    rest_operation search_data_tables, "SearchDataTables", ::AWS::Connect::SearchDataTablesRequest, ::AWS::Connect::SearchDataTablesResponse, "POST", "/search-data-tables",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches email address in an instance, with optional filtering.
    rest_operation search_email_addresses, "SearchEmailAddresses", ::AWS::Connect::SearchEmailAddressesRequest, ::AWS::Connect::SearchEmailAddressesResponse, "POST", "/search-email-addresses",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Searches evaluation forms in a Connect Customer instance, with
    # optional filtering.
    #
    # **Use cases**
    #
    # Following are common uses cases for this API:
    #
    # - List all evaluation forms in an instance.
    # - Find all evaluation forms that meet specific criteria, such as
    #   Title, Description, Status, and more.
    # - Find all evaluation forms that are tagged with a specific set of
    #   tags.
    #
    # **Important things to know**
    #
    # - A Search operation, unlike a List operation, takes time to index
    #   changes to resource (create, update or delete). If you don't see
    #   updated information for recently changed contact evaluations, try
    #   calling the API again in a few seconds.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation search_evaluation_forms, "SearchEvaluationForms", ::AWS::Connect::SearchEvaluationFormsRequest, ::AWS::Connect::SearchEvaluationFormsResponse, "POST", "/search-evaluation-forms",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches the hours of operation overrides.
    rest_operation search_hours_of_operation_overrides, "SearchHoursOfOperationOverrides", ::AWS::Connect::SearchHoursOfOperationOverridesRequest, ::AWS::Connect::SearchHoursOfOperationOverridesResponse, "POST", "/search-hours-of-operation-overrides",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches the hours of operation in a Connect Customer instance, with
    # optional filtering.
    rest_operation search_hours_of_operations, "SearchHoursOfOperations", ::AWS::Connect::SearchHoursOfOperationsRequest, ::AWS::Connect::SearchHoursOfOperationsResponse, "POST", "/search-hours-of-operations",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches for metrics in the specified Connect Customer instance using
    # search criteria and optional tag-based filters. Use pagination to
    # ensure that the operation returns quickly and successfully.
    rest_operation search_metrics, "SearchMetrics", ::AWS::Connect::SearchMetricsRequest, ::AWS::Connect::SearchMetricsResponse, "POST", "/search-metrics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches for notifications based on specified criteria and filters.
    # Returns a paginated list of notifications matching the search
    # parameters, ordered by descending creation time. Supports filtering by
    # content and tags.
    rest_operation search_notifications, "SearchNotifications", ::AWS::Connect::SearchNotificationsRequest, ::AWS::Connect::SearchNotificationsResponse, "POST", "/search-notifications",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches predefined attributes that meet certain criteria. A
    # *predefined attribute* is made up of a name and a value. You can use
    # predefined attributes for:
    #
    # - Routing proficiency (for example, agent certification) that has
    #   predefined values (for example, a list of possible certifications).
    #   For more information, see [Create predefined attributes for routing
    #   contacts to
    #   agents](https://docs.aws.amazon.com/connect/latest/adminguide/predefined-attributes.html).
    # - Contact information that varies between transfers or conferences,
    #   such as the name of the business unit handling the contact. For more
    #   information, see [Use contact segment
    #   attributes](https://docs.aws.amazon.com/connect/latest/adminguide/use-contact-segment-attributes.html).
    #
    # For the predefined attributes per instance quota, see [Connect
    # Customer
    # quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#connect-quotas).
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation search_predefined_attributes, "SearchPredefinedAttributes", ::AWS::Connect::SearchPredefinedAttributesRequest, ::AWS::Connect::SearchPredefinedAttributesResponse, "POST", "/search-predefined-attributes",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches prompts in a Connect Customer instance, with optional
    # filtering.
    rest_operation search_prompts, "SearchPrompts", ::AWS::Connect::SearchPromptsRequest, ::AWS::Connect::SearchPromptsResponse, "POST", "/search-prompts",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches queues in a Connect Customer instance, with optional
    # filtering.
    rest_operation search_queues, "SearchQueues", ::AWS::Connect::SearchQueuesRequest, ::AWS::Connect::SearchQueuesResponse, "POST", "/search-queues",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches quick connects in a Connect Customer instance, with optional
    # filtering.
    rest_operation search_quick_connects, "SearchQuickConnects", ::AWS::Connect::SearchQuickConnectsRequest, ::AWS::Connect::SearchQuickConnectsResponse, "POST", "/search-quick-connects",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches tags used in a Connect Customer instance using optional
    # search criteria.
    rest_operation search_resource_tags, "SearchResourceTags", ::AWS::Connect::SearchResourceTagsRequest, ::AWS::Connect::SearchResourceTagsResponse, "POST", "/search-resource-tags",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, MaximumResultReturnedException, ResourceNotFoundException, ThrottlingException]

    # Searches routing profiles in a Connect Customer instance, with
    # optional filtering.
    #
    # **Note:**
    #
    # `SearchRoutingProfiles` does not populate LastModifiedRegion,
    # LastModifiedTime, MediaConcurrencies.CrossChannelBehavior, and
    # AgentAvailabilityTimer in its response, but
    # [DescribeRoutingProfile](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeRoutingProfile.html)
    # does.
    rest_operation search_routing_profiles, "SearchRoutingProfiles", ::AWS::Connect::SearchRoutingProfilesRequest, ::AWS::Connect::SearchRoutingProfilesResponse, "POST", "/search-routing-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches rules in a Connect Customer instance, with optional
    # filtering.
    rest_operation search_rules, "SearchRules", ::AWS::Connect::SearchRulesRequest, ::AWS::Connect::SearchRulesResponse, "POST", "/search-rules",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches security profiles in a Connect Customer instance, with
    # optional filtering.
    #
    # For information about security profiles, see [Security
    # Profiles](https://docs.aws.amazon.com/connect/latest/adminguide/connect-security-profiles.html)
    # in the *Connect Customer Administrator Guide*. For a mapping of the
    # API name and user interface name of the security profile permissions,
    # see [List of security profile
    # permissions](https://docs.aws.amazon.com/connect/latest/adminguide/security-profile-list.html).
    rest_operation search_security_profiles, "SearchSecurityProfiles", ::AWS::Connect::SearchSecurityProfilesRequest, ::AWS::Connect::SearchSecurityProfilesResponse, "POST", "/search-security-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches for test cases in the specified Amazon Connect instance, with
    # optional filtering.
    rest_operation search_test_cases, "SearchTestCases", ::AWS::Connect::SearchTestCasesRequest, ::AWS::Connect::SearchTestCasesResponse, "POST", "/search-test-cases",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Searches UserHierarchyGroups in a Connect Customer instance, with
    # optional filtering.
    #
    # **Important:**
    #
    # The UserHierarchyGroup with `"LevelId": "0"` is the foundation for
    # building levels on top of an instance. It is not user-definable, nor
    # is it visible in the UI.
    rest_operation search_user_hierarchy_groups, "SearchUserHierarchyGroups", ::AWS::Connect::SearchUserHierarchyGroupsRequest, ::AWS::Connect::SearchUserHierarchyGroupsResponse, "POST", "/search-user-hierarchy-groups",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches users in a Connect Customer instance, with optional
    # filtering.
    #
    # **Note:**
    #
    # `AfterContactWorkTimeLimit` is returned in milliseconds.
    rest_operation search_users, "SearchUsers", ::AWS::Connect::SearchUsersRequest, ::AWS::Connect::SearchUsersResponse, "POST", "/search-users",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Searches views based on name, description, or tags.
    rest_operation search_views, "SearchViews", ::AWS::Connect::SearchViewsRequest, ::AWS::Connect::SearchViewsResponse, "POST", "/search-views",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Searches for vocabularies within a specific Connect Customer instance
    # using `State`, `NameStartsWith`, and `LanguageCode`.
    rest_operation search_vocabularies, "SearchVocabularies", ::AWS::Connect::SearchVocabulariesRequest, ::AWS::Connect::SearchVocabulariesResponse, "POST", "/vocabulary-summary/{InstanceId}", path_shape: "SearchVocabulariesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ThrottlingException]

    # Searches for workspace associations with users or routing profiles
    # based on various criteria.
    rest_operation search_workspace_associations, "SearchWorkspaceAssociations", ::AWS::Connect::SearchWorkspaceAssociationsRequest, ::AWS::Connect::SearchWorkspaceAssociationsResponse, "POST", "/search-workspace-associations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Searches workspaces based on name, description, visibility, or tags.
    rest_operation search_workspaces, "SearchWorkspaces", ::AWS::Connect::SearchWorkspacesRequest, ::AWS::Connect::SearchWorkspacesResponse, "POST", "/search-workspaces",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Processes chat integration events from Amazon Web Services or external
    # integrations to Connect Customer. A chat integration event includes:
    #
    # - SourceId, DestinationId, and Subtype: a set of identifiers, uniquely
    #   representing a chat
    # - ChatEvent: details of the chat action to perform such as sending a
    #   message, event, or disconnecting from a chat
    #
    # When a chat integration event is sent with chat identifiers that do
    # not map to an active chat contact, a new chat contact is also created
    # before handling chat action.
    #
    # Access to this API is currently restricted to Amazon Web Services End
    # User Messaging for supporting SMS integration.
    rest_operation send_chat_integration_event, "SendChatIntegrationEvent", ::AWS::Connect::SendChatIntegrationEventRequest, ::AWS::Connect::SendChatIntegrationEventResponse, "POST", "/chat-integration-event",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Send outbound email for outbound campaigns. For more information about
    # outbound campaigns, see [Set up Connect Customer outbound
    # campaigns](https://docs.aws.amazon.com/connect/latest/adminguide/enable-outbound-campaigns.html).
    #
    # **Note:**
    #
    # Only the Connect Customer outbound campaigns service principal is
    # allowed to assume a role in your account and call this API.
    rest_operation send_outbound_email, "SendOutboundEmail", ::AWS::Connect::SendOutboundEmailRequest, ::AWS::Connect::SendOutboundEmailResponse, "PUT", "/instance/{InstanceId}/outbound-email", path_shape: "SendOutboundEmailRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Sends an outbound web notification to a customer's web browser for
    # outbound campaigns. For more information about outbound campaigns, see
    # [Set up Connect Customer outbound
    # campaigns](https://docs.aws.amazon.com/connect/latest/adminguide/enable-outbound-campaigns.html).
    #
    # **Note:**
    #
    # Only the Connect Customer outbound campaigns service principal is
    # allowed to assume a role in your account and call this API.
    rest_operation send_outbound_web_notification, "SendOutboundWebNotification", ::AWS::Connect::SendOutboundWebNotificationRequest, ::AWS::Connect::SendOutboundWebNotificationResponse, "POST", "/instance/{InstanceId}/outbound-web-notification", path_shape: "SendOutboundWebNotificationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Starts a chat contact with an AI agent.
    #
    # Use the returned `ParticipantToken` with the
    # [CreateParticipantConnection](https://docs.aws.amazon.com/connect-participant/latest/APIReference/API_CreateParticipantConnection.html)
    # operation.
    #
    # For more information about chat, see the following topics in the
    # *Connect Customer Administrator Guide*:
    #
    # - [Concepts: Web and mobile messaging capabilities in Connect
    #   Customer](https://docs.aws.amazon.com/connect/latest/adminguide/web-and-mobile-chat.html)
    # - [Connect Customer Chat security best
    #   practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat)
    rest_operation start_assistant_contact, "StartAssistantContact", ::AWS::Connect::StartAssistantContactRequest, ::AWS::Connect::StartAssistantContactResponse, "PUT", "/contact/assistant",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Provides a pre-signed Amazon S3 URL in response for uploading your
    # content.
    #
    # **Important:**
    #
    # You may only use this API to upload attachments to a [Connect Customer
    # Case](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_CreateCase.html),
    # [Connect Customer
    # Email](https://docs.aws.amazon.com/connect/latest/adminguide/setup-email-channel.html),
    # or [Connect Customer
    # Task](https://docs.aws.amazon.com/connect/latest/adminguide/concepts-getting-started-tasks.html).
    rest_operation start_attached_file_upload, "StartAttachedFileUpload", ::AWS::Connect::StartAttachedFileUploadRequest, ::AWS::Connect::StartAttachedFileUploadResponse, "PUT", "/attached-files/{InstanceId}", path_shape: "StartAttachedFileUploadRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Initiates a flow to start a new chat for the customer. Response of
    # this API provides a token required to obtain credentials from the
    # [CreateParticipantConnection](https://docs.aws.amazon.com/connect-participant/latest/APIReference/API_CreateParticipantConnection.html)
    # API in the Connect Customer Participant Service.
    #
    # When a new chat contact is successfully created, clients must
    # subscribe to the participant’s connection for the created chat
    # within 5 minutes. This is achieved by invoking
    # [CreateParticipantConnection](https://docs.aws.amazon.com/connect-participant/latest/APIReference/API_CreateParticipantConnection.html)
    # with WEBSOCKET and CONNECTION_CREDENTIALS.
    #
    # To receive connection information directly in the response, set
    # `ConnectionTypes` on the request. To initiate real-time message
    # streaming when the chat is created, set `ChatStreamingConfiguration`
    # on the request. Both parameters are optional.
    #
    # A 429 error occurs in the following situations:
    #
    # - API rate limit is exceeded. API TPS throttling returns a
    #   `TooManyRequests` exception.
    # - The [quota for concurrent active
    #   chats](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html)
    #   is exceeded. Active chat throttling returns a
    #   `LimitExceededException`.
    #
    # If you use the `ChatDurationInMinutes` parameter and receive a 400
    # error, your account may not support the ability to configure custom
    # chat durations. For more information, contact Amazon Web Services
    # Support.
    #
    # For more information about chat, see the following topics in the
    # *Connect Customer Administrator Guide*:
    #
    # - [Concepts: Web and mobile messaging capabilities in Connect
    #   Customer](https://docs.aws.amazon.com/connect/latest/adminguide/web-and-mobile-chat.html)
    # - [Connect Customer Chat security best
    #   practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat)
    rest_operation start_chat_contact, "StartChatContact", ::AWS::Connect::StartChatContactRequest, ::AWS::Connect::StartChatContactResponse, "PUT", "/contact/chat",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException],
      idempotency_token: true

    # Starts a Contact Lens post-call analytics job for the specified
    # contact. This API runs Conversational Analytics post-contact analysis
    # on a voice recording that is already attached to the contact,
    # generating transcription, sentiment analysis, redaction, and
    # summarization results based on the provided configuration.
    #
    # **Important:**
    #
    # A voice recording must already be attached to the contact before
    # calling this API. Use `CreateAttachedFile` to attach a recording from
    # an S3 source URI.
    #
    # **Note:**
    #
    # For example, you can call `CreateContact`, then `CreateAttachedFile`,
    # then `StartContactConversationalAnalyticsJob` to create a contact,
    # attach a recording, and run post-call analytics.
    rest_operation start_contact_conversational_analytics_job, "StartContactConversationalAnalyticsJob", ::AWS::Connect::StartContactConversationalAnalyticsJobRequest, ::AWS::Connect::StartContactConversationalAnalyticsJobResponse, "POST", "/contact/start-conversational-analytics-job/{InstanceId}/{ContactId}", path_shape: "StartContactConversationalAnalyticsJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Starts an empty evaluation in the specified Connect Customer instance,
    # using the given evaluation form for the particular contact. The
    # evaluation form version used for the contact evaluation corresponds to
    # the currently activated version. If no version is activated for the
    # evaluation form, the contact evaluation cannot be started.
    rest_operation start_contact_evaluation, "StartContactEvaluation", ::AWS::Connect::StartContactEvaluationRequest, ::AWS::Connect::StartContactEvaluationResponse, "PUT", "/contact-evaluations/{InstanceId}", path_shape: "StartContactEvaluationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Enables in-flight message processing for an ongoing chat session.
    # Message processing will stay active for the rest of the chat, even if
    # an individual contact segment ends.
    rest_operation start_contact_media_processing, "StartContactMediaProcessing", ::AWS::Connect::StartContactMediaProcessingRequest, ::AWS::Connect::StartContactMediaProcessingResponse, "POST", "/contact/start-contact-media-processing",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceQuotaExceededException]

    # Starts recording the contact:
    #
    # - If the API is called *before* the agent joins the call, recording
    #   starts when the agent joins the call.
    # - If the API is called *after* the agent joins the call, recording
    #   starts at the time of the API call.
    #
    # StartContactRecording is a one-time action. For example, if you use
    # StopContactRecording to stop recording an ongoing call, you can't use
    # StartContactRecording to restart it. For scenarios where the recording
    # has started and you want to suspend and resume it, such as when
    # collecting sensitive information (for example, a credit card number),
    # use SuspendContactRecording and ResumeContactRecording.
    #
    # You can use this API to override the recording behavior configured in
    # the [Set recording
    # behavior](https://docs.aws.amazon.com/connect/latest/adminguide/set-recording-behavior.html)
    # block.
    #
    # Only voice recordings are supported at this time.
    rest_operation start_contact_recording, "StartContactRecording", ::AWS::Connect::StartContactRecordingRequest, ::AWS::Connect::StartContactRecordingResponse, "POST", "/contact/start-recording",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidActiveRegionException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException]

    # Initiates real-time message streaming for a new chat contact.
    #
    # For more information about message streaming, see [Enable real-time
    # chat message
    # streaming](https://docs.aws.amazon.com/connect/latest/adminguide/chat-message-streaming.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # For more information about chat, see the following topics in the
    # *Connect Customer Administrator Guide*:
    #
    # - [Concepts: Web and mobile messaging capabilities in Connect
    #   Customer](https://docs.aws.amazon.com/connect/latest/adminguide/web-and-mobile-chat.html)
    # - [Connect Customer Chat security best
    #   practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat)
    rest_operation start_contact_streaming, "StartContactStreaming", ::AWS::Connect::StartContactStreamingRequest, ::AWS::Connect::StartContactStreamingResponse, "POST", "/contact/start-streaming",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException],
      idempotency_token: true

    # Creates an inbound email contact and initiates a flow to start the
    # email contact for the customer. Response of this API provides the
    # ContactId of the email contact created.
    rest_operation start_email_contact, "StartEmailContact", ::AWS::Connect::StartEmailContactRequest, ::AWS::Connect::StartEmailContactResponse, "PUT", "/contact/email",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Starts an asynchronous validation process for an evaluation form
    # version in the specified Connect Customer instance. The validation
    # first performs structural checks on the form content (such as
    # verifying required fields, valid scoring configuration, and correct
    # conditional logic), then asynchronously analyzes questions configured
    # for generative AI evaluation against a set of best practices. Use
    # [GetEvaluationFormValidation](https://docs.aws.amazon.com/connect/latest/APIReference/API_GetEvaluationFormValidation.html)
    # to retrieve the status and results once the validation completes.
    rest_operation start_evaluation_form_validation, "StartEvaluationFormValidation", ::AWS::Connect::StartEvaluationFormValidationRequest, ::AWS::Connect::StartEvaluationFormValidationResponse, "POST", "/evaluation-forms/{InstanceId}/{EvaluationFormId}/validate", path_shape: "StartEvaluationFormValidationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Initiates a new outbound SMS or WhatsApp contact to a customer.
    # Response of this API provides the `ContactId` of the outbound SMS or
    # WhatsApp contact created.
    #
    # **SourceEndpoint** only supports Endpoints with
    # `CONNECT_PHONENUMBER_ARN` as Type and **DestinationEndpoint** only
    # supports Endpoints with `TELEPHONE_NUMBER` as Type. **ContactFlowId**
    # initiates the flow to manage the new contact created.
    #
    # This API can be used to initiate outbound SMS or WhatsApp contacts for
    # an agent, or it can also deflect an ongoing contact to an outbound SMS
    # or WhatsApp contact by using the
    # [StartOutboundChatContact](https://docs.aws.amazon.com/connect/latest/APIReference/API_StartOutboundChatContact.html)
    # Flow Action.
    #
    # For more information about using SMS or WhatsApp in Connect Customer,
    # see the following topics in the *Connect Customer Administrator
    # Guide*:
    #
    # - [Set up SMS
    #   messaging](https://docs.aws.amazon.com/connect/latest/adminguide/setup-sms-messaging.html)
    # - [Request an SMS-enabled phone number through Amazon Web Services End
    #   User Messaging
    #   SMS](https://docs.aws.amazon.com/connect/latest/adminguide/sms-number.html)
    # - [Set up WhatsApp Business
    #   messaging](https://docs.aws.amazon.com/connect/latest/adminguide/whatsapp-integration.html)
    rest_operation start_outbound_chat_contact, "StartOutboundChatContact", ::AWS::Connect::StartOutboundChatContactRequest, ::AWS::Connect::StartOutboundChatContactResponse, "PUT", "/contact/outbound-chat",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Initiates a flow to send an agent reply or outbound email contact
    # (created from the CreateContact API) to a customer.
    rest_operation start_outbound_email_contact, "StartOutboundEmailContact", ::AWS::Connect::StartOutboundEmailContactRequest, ::AWS::Connect::StartOutboundEmailContactResponse, "PUT", "/contact/outbound-email",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Places an outbound call to a contact, and then initiates the flow. It
    # performs the actions in the flow that's specified (in
    # `ContactFlowId`).
    #
    # Agents do not initiate the outbound API, which means that they do not
    # dial the contact. If the flow places an outbound call to a contact,
    # and then puts the contact in queue, the call is then routed to the
    # agent, like any other inbound case.
    #
    # Dialing timeout for this operation can be configured with the
    # “RingTimeoutInSeconds” parameter. If not specified, the default
    # dialing timeout will be 60 seconds which means if the call is not
    # connected within 60 seconds, it fails.
    #
    # **Note:**
    #
    # UK numbers with a 447 prefix are not allowed by default. Before you
    # can dial these UK mobile numbers, you must submit a service quota
    # increase request. For more information, see [Connect Customer Service
    # Quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # **Note:**
    #
    # Campaign calls are not allowed by default. Before you can make a call
    # with `TrafficType` = `CAMPAIGN`, you must submit a service quota
    # increase request to the quota [Connect Customer
    # campaigns](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#outbound-communications-quotas).
    #
    # **Note:**
    #
    # For Preview dialing mode, only the Amazon Connect outbound campaigns
    # service principal is allowed to assume a role in your account and call
    # this API with OutboundStrategy.
    rest_operation start_outbound_voice_contact, "StartOutboundVoiceContact", ::AWS::Connect::StartOutboundVoiceContactRequest, ::AWS::Connect::StartOutboundVoiceContactResponse, "PUT", "/contact/outbound-voice",
      body: input.to_json, content_type: "application/json",
      errors: [DestinationNotAllowedException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, OutboundContactNotPermittedException, ResourceNotFoundException],
      idempotency_token: true

    # Starts screen sharing for a contact. For more information about screen
    # sharing, see [Set up in-app, web, video calling, and screen sharing
    # capabilities](https://docs.aws.amazon.com/connect/latest/adminguide/inapp-calling.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation start_screen_sharing, "StartScreenSharing", ::AWS::Connect::StartScreenSharingRequest, ::AWS::Connect::StartScreenSharingResponse, "PUT", "/contact/screen-sharing",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Initiates a flow to start a new task contact. For more information
    # about task contacts, see [Concepts: Tasks in Connect
    # Customer](https://docs.aws.amazon.com/connect/latest/adminguide/tasks.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # When using `PreviousContactId` and `RelatedContactId` input
    # parameters, note the following:
    #
    # - `PreviousContactId` Any updates to user-defined task contact
    #   attributes on any contact linked through the same
    #   `PreviousContactId` will affect every contact in the chain.
    # - There can be a maximum of 12 linked task contacts in a chain. That
    #   is, 12 task contacts can be created that share the same
    #   `PreviousContactId`.
    #
    # `RelatedContactId`
    #
    # - Copies contact attributes from the related task contact to the new
    #   contact.
    # - Any update on attributes in a new task contact does not update
    #   attributes on previous contact.
    # - There’s no limit on the number of task contacts that can be
    #   created that use the same `RelatedContactId`.
    #
    # In addition, when calling StartTaskContact include only one of these
    # parameters: `ContactFlowID`, `QuickConnectID`, or `TaskTemplateID`.
    # Only one parameter is required as long as the task template has a flow
    # configured to run it. If more than one parameter is specified, or only
    # the `TaskTemplateID` is specified but it does not have a flow
    # configured, the request returns an error because Connect Customer
    # cannot identify the unique flow to run when the task is created.
    #
    # A `ServiceQuotaExceededException` occurs when the number of open tasks
    # exceeds the active tasks quota or there are already 12 tasks
    # referencing the same `PreviousContactId`. For more information about
    # service quotas for task contacts, see [Connect Customer service
    # quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation start_task_contact, "StartTaskContact", ::AWS::Connect::StartTaskContactRequest, ::AWS::Connect::StartTaskContactResponse, "PUT", "/contact/task",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Starts executing a published test case.
    rest_operation start_test_case_execution, "StartTestCaseExecution", ::AWS::Connect::StartTestCaseExecutionRequest, ::AWS::Connect::StartTestCaseExecutionResponse, "PUT", "/test-cases/{InstanceId}/{TestCaseId}/start-execution", path_shape: "StartTestCaseExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Places an inbound in-app, web, or video call to a contact, and then
    # initiates the flow. It performs the actions in the flow that are
    # specified (in ContactFlowId) and present in the Connect Customer
    # instance (specified as InstanceId).
    rest_operation start_web_rtc_contact, "StartWebRTCContact", ::AWS::Connect::StartWebRTCContactRequest, ::AWS::Connect::StartWebRTCContactResponse, "PUT", "/contact/webrtc",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Ends the specified contact. Use this API to stop queued callbacks. It
    # does not work for voice contacts that use the following initiation
    # methods:
    #
    # - DISCONNECT
    # - TRANSFER
    # - QUEUE_TRANSFER
    # - EXTERNAL_OUTBOUND
    # - MONITOR
    #
    # For voice contacts that use these initiation methods, `StopContact`
    # returns `InvalidRequestException`. If the contact has already
    # disconnected, `StopContact` may result in receiving its contact record
    # more than once. For more information, see *Important things to know*
    # in [Data model for contact
    # records](https://docs.aws.amazon.com/connect/latest/adminguide/ctr-data-model.html).
    #
    # You can end chat and task contacts in any state, regardless of
    # initiation method.
    rest_operation stop_contact, "StopContact", ::AWS::Connect::StopContactRequest, ::AWS::Connect::StopContactResponse, "POST", "/contact/stop",
      body: input.to_json, content_type: "application/json",
      errors: [ContactNotFoundException, InternalServiceException, InvalidActiveRegionException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException]

    # Stops in-flight message processing for an ongoing chat session.
    rest_operation stop_contact_media_processing, "StopContactMediaProcessing", ::AWS::Connect::StopContactMediaProcessingRequest, ::AWS::Connect::StopContactMediaProcessingResponse, "POST", "/contact/stop-contact-media-processing",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException]

    # Stops recording a call when a contact is being recorded.
    # StopContactRecording is a one-time action. If you use
    # StopContactRecording to stop recording an ongoing call, you can't use
    # StartContactRecording to restart it. For scenarios where the recording
    # has started and you want to suspend it for sensitive information (for
    # example, to collect a credit card number), and then restart it, use
    # SuspendContactRecording and ResumeContactRecording.
    #
    # Only voice recordings are supported at this time.
    rest_operation stop_contact_recording, "StopContactRecording", ::AWS::Connect::StopContactRecordingRequest, ::AWS::Connect::StopContactRecordingResponse, "POST", "/contact/stop-recording",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidActiveRegionException, InvalidRequestException, ResourceNotFoundException]

    # Ends message streaming on a specified contact. To restart message
    # streaming on that contact, call the
    # [StartContactStreaming](https://docs.aws.amazon.com/connect/latest/APIReference/API_StartContactStreaming.html)
    # API.
    rest_operation stop_contact_streaming, "StopContactStreaming", ::AWS::Connect::StopContactStreamingRequest, ::AWS::Connect::StopContactStreamingResponse, "POST", "/contact/stop-streaming",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException]

    # Stops a running test execution.
    rest_operation stop_test_case_execution, "StopTestCaseExecution", ::AWS::Connect::StopTestCaseExecutionRequest, ::AWS::Connect::StopTestCaseExecutionResponse, "POST", "/test-cases/{InstanceId}/{TestCaseId}/{TestCaseExecutionId}/stop-execution", path_shape: "StopTestCaseExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Submits a contact evaluation in the specified Connect Customer
    # instance. Answers included in the request are merged with existing
    # answers for the given evaluation. If no answers or notes are passed,
    # the evaluation is submitted with the existing answers and notes. You
    # can delete an answer or note by passing an empty object (`{}`) to the
    # question identifier.
    #
    # If a contact evaluation is already in submitted state, this operation
    # will trigger a resubmission.
    rest_operation submit_contact_evaluation, "SubmitContactEvaluation", ::AWS::Connect::SubmitContactEvaluationRequest, ::AWS::Connect::SubmitContactEvaluationResponse, "POST", "/contact-evaluations/{InstanceId}/{EvaluationId}/submit", path_shape: "SubmitContactEvaluationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # When a contact is being recorded, this API suspends recording whatever
    # is selected in the flow configuration: call (IVR or agent), screen, or
    # both. If only call recording or only screen recording is enabled, then
    # it would be suspended. For example, you might suspend the screen
    # recording while collecting sensitive information, such as a credit
    # card number. Then use
    # [ResumeContactRecording](https://docs.aws.amazon.com/connect/latest/APIReference/API_ResumeContactRecording.html)
    # to restart recording the screen.
    #
    # The period of time that the recording is suspended is filled with
    # silence in the final recording.
    #
    # Voice (IVR, agent) and screen recordings are supported.
    rest_operation suspend_contact_recording, "SuspendContactRecording", ::AWS::Connect::SuspendContactRecordingRequest, ::AWS::Connect::SuspendContactRecordingResponse, "POST", "/contact/suspend-recording",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidActiveRegionException, InvalidRequestException, ResourceNotFoundException]

    # Adds the specified tags to the contact resource. For more information
    # about this API is used, see [Set up granular billing for a detailed
    # view of your Connect Customer
    # usage](https://docs.aws.amazon.com/connect/latest/adminguide/granular-billing.html).
    rest_operation tag_contact, "TagContact", ::AWS::Connect::TagContactRequest, ::AWS::Connect::TagContactResponse, "POST", "/contact/tags",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidActiveRegionException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Adds the specified tags to the specified resource.
    #
    # Some of the supported resource types are agents, routing profiles,
    # queues, quick connects, flows, agent statuses, hours of operation,
    # phone numbers, security profiles, task templates, and custom metrics.
    # For a complete list, see [Tagging resources in Connect
    # Customer](https://docs.aws.amazon.com/connect/latest/adminguide/tagging.html).
    #
    # For sample policies that use tags, see [Connect Customer
    # Identity-Based Policy
    # Examples](https://docs.aws.amazon.com/connect/latest/adminguide/security_iam_id-based-policy-examples.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation tag_resource, "TagResource", ::AWS::Connect::TagResourceRequest, nil, "POST", "/tags/{resourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Transfers `TASK` or `EMAIL` contacts from one agent or queue to
    # another agent or queue at any point after a contact is created. You
    # can transfer a contact to another queue by providing the flow which
    # orchestrates the contact to the destination queue. This gives you more
    # control over contact handling and helps you adhere to the service
    # level agreement (SLA) guaranteed to your customers.
    #
    # Note the following requirements:
    #
    # - Transfer is only supported for `TASK` and `EMAIL` contacts.
    # - Do not use both `QueueId` and `UserId` in the same call.
    # - The following flow types are supported: Inbound flow, Transfer to
    #   agent flow, and Transfer to queue flow.
    # - The `TransferContact` API can be called only on active contacts.
    # - A contact cannot be transferred more than 11 times.
    rest_operation transfer_contact, "TransferContact", ::AWS::Connect::TransferContactRequest, ::AWS::Connect::TransferContactResponse, "POST", "/contact/transfer",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Removes the specified tags from the contact resource. For more
    # information about this API is used, see [Set up granular billing for a
    # detailed view of your Connect Customer
    # usage](https://docs.aws.amazon.com/connect/latest/adminguide/granular-billing.html).
    rest_operation untag_contact, "UntagContact", ::AWS::Connect::UntagContactRequest, ::AWS::Connect::UntagContactResponse, "DELETE", "/contact/tags/{InstanceId}/{ContactId}", path_shape: "UntagContactRequest",
      errors: [InternalServiceException, InvalidActiveRegionException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Removes the specified tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Connect::UntagResourceRequest, nil, "DELETE", "/tags/{resourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates agent status.
    rest_operation update_agent_status, "UpdateAgentStatus", ::AWS::Connect::UpdateAgentStatusRequest, nil, "POST", "/agent-status/{InstanceId}/{AgentStatusId}", return_type: Nil, path_shape: "UpdateAgentStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Updates the content of an analytics dashboard in the specified Connect
    # Customer instance: its data segments, filters, filter options,
    # template, and widgets. To update the name, description, status, or
    # owner, use `UpdateAnalyticsDashboardMetadata`.
    rest_operation update_analytics_dashboard_content, "UpdateAnalyticsDashboardContent", ::AWS::Connect::UpdateAnalyticsDashboardContentRequest, ::AWS::Connect::UpdateAnalyticsDashboardContentResponse, "POST", "/analytics-dashboards/{InstanceId}/{DashboardId}/content", path_shape: "UpdateAnalyticsDashboardContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Updates the name, description, status, and owner of an analytics
    # dashboard in the specified Connect Customer instance. To update the
    # widgets, filters, or data segments, use
    # `UpdateAnalyticsDashboardContent`.
    rest_operation update_analytics_dashboard_metadata, "UpdateAnalyticsDashboardMetadata", ::AWS::Connect::UpdateAnalyticsDashboardMetadataRequest, ::AWS::Connect::UpdateAnalyticsDashboardMetadataResponse, "POST", "/analytics-dashboards/{InstanceId}/{DashboardId}/metadata", path_shape: "UpdateAnalyticsDashboardMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the presentation and metric configuration of an analytics
    # widget in the specified Connect Customer instance. To update the name,
    # description, or status, use `UpdateAnalyticsWidgetMetadata`.
    rest_operation update_analytics_widget_content, "UpdateAnalyticsWidgetContent", ::AWS::Connect::UpdateAnalyticsWidgetContentRequest, ::AWS::Connect::UpdateAnalyticsWidgetContentResponse, "POST", "/analytics-widgets/{InstanceId}/{WidgetId}/content", path_shape: "UpdateAnalyticsWidgetContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Updates the name, description, and status of an analytics widget in
    # the specified Connect Customer instance. To update the presentation or
    # the metrics, use `UpdateAnalyticsWidgetContent`.
    rest_operation update_analytics_widget_metadata, "UpdateAnalyticsWidgetMetadata", ::AWS::Connect::UpdateAnalyticsWidgetMetadataRequest, ::AWS::Connect::UpdateAnalyticsWidgetMetadataResponse, "POST", "/analytics-widgets/{InstanceId}/{WidgetId}/metadata", path_shape: "UpdateAnalyticsWidgetMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the attached files configuration for the specified Connect
    # Customer instance and attachment scope.
    #
    # If no instance-specific configuration exists, this operation creates
    # one. Partial updates are supported—only specified fields are
    # updated, while unspecified fields retain their current values.
    rest_operation update_attached_files_configuration, "UpdateAttachedFilesConfiguration", ::AWS::Connect::UpdateAttachedFilesConfigurationRequest, ::AWS::Connect::UpdateAttachedFilesConfigurationResponse, "POST", "/attached-files-configurations/{InstanceId}/{AttachmentScope}", path_shape: "UpdateAttachedFilesConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change. To request access to this API, contact Amazon Web Services
    # Support.
    #
    # Updates the selected authentication profile.
    rest_operation update_authentication_profile, "UpdateAuthenticationProfile", ::AWS::Connect::UpdateAuthenticationProfileRequest, nil, "POST", "/authentication-profiles/{InstanceId}/{AuthenticationProfileId}", return_type: Nil, path_shape: "UpdateAuthenticationProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Adds or updates user-defined contact information associated with the
    # specified contact. At least one field to be updated must be present in
    # the request.
    #
    # **Important:**
    #
    # You can add or update user-defined contact information for both
    # ongoing and completed contacts.
    rest_operation update_contact, "UpdateContact", ::AWS::Connect::UpdateContactRequest, ::AWS::Connect::UpdateContactResponse, "POST", "/contacts/{InstanceId}/{ContactId}", path_shape: "UpdateContactRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidActiveRegionException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Creates or updates user-defined contact attributes associated with the
    # specified contact.
    #
    # You can create or update user-defined attributes for both ongoing and
    # completed contacts. For example, while the call is active, you can
    # update the customer's name or the reason the customer called. You can
    # add notes about steps that the agent took during the call that display
    # to the next agent that takes the call. You can also update attributes
    # for a contact using data from your CRM application and save the data
    # with the contact in Connect Customer. You could also flag calls for
    # additional analysis, such as legal review or to identify abusive
    # callers.
    #
    # Contact attributes are available in Connect Customer for 24 months,
    # and are then deleted. For information about contact record retention
    # and the maximum size of the contact record attributes section, see
    # [Feature
    # specifications](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#feature-limits)
    # in the *Connect Customer Administrator Guide*.
    rest_operation update_contact_attributes, "UpdateContactAttributes", ::AWS::Connect::UpdateContactAttributesRequest, ::AWS::Connect::UpdateContactAttributesResponse, "POST", "/contact/attributes",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidActiveRegionException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException]

    # Updates details about a contact evaluation in the specified Connect
    # Customer instance. A contact evaluation must be in draft state.
    # Answers included in the request are merged with existing answers for
    # the given evaluation. An answer or note can be deleted by passing an
    # empty object (`{}`) to the question identifier.
    rest_operation update_contact_evaluation, "UpdateContactEvaluation", ::AWS::Connect::UpdateContactEvaluationRequest, ::AWS::Connect::UpdateContactEvaluationResponse, "POST", "/contact-evaluations/{InstanceId}/{EvaluationId}", path_shape: "UpdateContactEvaluationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Updates the name, description, or flow version associated with an
    # alias.
    rest_operation update_contact_flow_alias, "UpdateContactFlowAlias", ::AWS::Connect::UpdateContactFlowAliasRequest, ::AWS::Connect::UpdateContactFlowAliasResponse, "POST", "/contact-flows/{InstanceId}/{ContactFlowId}/alias/{AliasId}", path_shape: "UpdateContactFlowAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConditionalOperationFailedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the specified flow.
    #
    # You can also create and update flows using the [Connect Customer Flow
    # language](https://docs.aws.amazon.com/connect/latest/APIReference/flow-language.html).
    #
    # Use the `$SAVED` alias in the request to describe the `SAVED` content
    # of a Flow. For example, `arn:aws:.../contact-flow/{id}:$SAVED`. After
    # a flow is published, `$SAVED` needs to be supplied to view saved
    # content that has not been published.
    rest_operation update_contact_flow_content, "UpdateContactFlowContent", ::AWS::Connect::UpdateContactFlowContentRequest, ::AWS::Connect::UpdateContactFlowContentResponse, "POST", "/contact-flows/{InstanceId}/{ContactFlowId}/content", path_shape: "UpdateContactFlowContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidContactFlowException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates metadata about specified flow.
    rest_operation update_contact_flow_metadata, "UpdateContactFlowMetadata", ::AWS::Connect::UpdateContactFlowMetadataRequest, ::AWS::Connect::UpdateContactFlowMetadataResponse, "POST", "/contact-flows/{InstanceId}/{ContactFlowId}/metadata", path_shape: "UpdateContactFlowMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates a specific Aliases metadata, including the version it’s tied
    # to, it’s name, and description.
    rest_operation update_contact_flow_module_alias, "UpdateContactFlowModuleAlias", ::AWS::Connect::UpdateContactFlowModuleAliasRequest, ::AWS::Connect::UpdateContactFlowModuleAliasResponse, "POST", "/contact-flow-modules/{InstanceId}/{ContactFlowModuleId}/alias/{AliasId}", path_shape: "UpdateContactFlowModuleAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConditionalOperationFailedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates specified flow module for the specified Connect Customer
    # instance.
    #
    # Use the `$SAVED` alias in the request to describe the `SAVED` content
    # of a Flow. For example, `arn:aws:.../contact-flow/{id}:$SAVED`. After
    # a flow is published, `$SAVED` needs to be supplied to view saved
    # content that has not been published.
    rest_operation update_contact_flow_module_content, "UpdateContactFlowModuleContent", ::AWS::Connect::UpdateContactFlowModuleContentRequest, ::AWS::Connect::UpdateContactFlowModuleContentResponse, "POST", "/contact-flow-modules/{InstanceId}/{ContactFlowModuleId}/content", path_shape: "UpdateContactFlowModuleContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidContactFlowModuleException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates metadata about specified flow module.
    rest_operation update_contact_flow_module_metadata, "UpdateContactFlowModuleMetadata", ::AWS::Connect::UpdateContactFlowModuleMetadataRequest, ::AWS::Connect::UpdateContactFlowModuleMetadataResponse, "POST", "/contact-flow-modules/{InstanceId}/{ContactFlowModuleId}/metadata", path_shape: "UpdateContactFlowModuleMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # The name of the flow.
    #
    # You can also create and update flows using the [Connect Customer Flow
    # language](https://docs.aws.amazon.com/connect/latest/APIReference/flow-language.html).
    rest_operation update_contact_flow_name, "UpdateContactFlowName", ::AWS::Connect::UpdateContactFlowNameRequest, ::AWS::Connect::UpdateContactFlowNameResponse, "POST", "/contact-flows/{InstanceId}/{ContactFlowId}/name", path_shape: "UpdateContactFlowNameRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates routing priority and age on the contact (**QueuePriority** and
    # **QueueTimeAdjustmentInSeconds**). These properties can be used to
    # change a customer's position in the queue. For example, you can move a
    # contact to the back of the queue by setting a lower routing priority
    # relative to other contacts in queue; or you can move a contact to the
    # front of the queue by increasing the routing age which will make the
    # contact look artificially older and therefore higher up in the
    # first-in-first-out routing order. Note that adjusting the routing age
    # of a contact affects only its position in queue, and not its actual
    # queue wait time as reported through metrics. These properties can also
    # be updated by using [the Set routing priority / age flow
    # block](https://docs.aws.amazon.com/connect/latest/adminguide/change-routing-priority.html).
    #
    # **Note:**
    #
    # Either **QueuePriority** or **QueueTimeAdjustmentInSeconds** should be
    # provided within the request body, but not both.
    rest_operation update_contact_routing_data, "UpdateContactRoutingData", ::AWS::Connect::UpdateContactRoutingDataRequest, ::AWS::Connect::UpdateContactRoutingDataResponse, "POST", "/contacts/{InstanceId}/{ContactId}/routing-data", path_shape: "UpdateContactRoutingDataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidActiveRegionException, InvalidParameterException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Updates the scheduled time of a task contact that is already
    # scheduled.
    rest_operation update_contact_schedule, "UpdateContactSchedule", ::AWS::Connect::UpdateContactScheduleRequest, ::AWS::Connect::UpdateContactScheduleResponse, "POST", "/contact/schedule",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Updates the task template association on an existing task contact. You
    # can update the task template on a contact before assignment to support
    # tasks that are created without a template (for example
    # [Rules](https://docs.aws.amazon.com/connect/latest/adminguide/connect-rules.html)
    # or [disconnect
    # flows](https://docs.aws.amazon.com/connect/latest/adminguide/set-disconnect-flow.html))
    # or change the agent interaction form to represent the latest task data
    # (for example an initial request that was submitted as a refund gets
    # updated to an account cancellation and requires a new template).
    #
    # This operation can only be used with task contacts that are in
    # progress and not connected to an agent. A task template can be updated
    # a maximum of 5 times per contact.
    #
    # The task's references must be compatible with the fields of the target
    # task template. If the target template has a required field, the task
    # must have a corresponding reference with a matching name and
    # compatible type. The following task template field types map to
    # reference types:
    #
    # - `TEXT`, `TEXT_AREA`, `BOOLEAN`, and `SINGLE_SELECT` map to
    #   references of type `STRING`.
    # - `NUMBER` maps to references of type `NUMBER`.
    # - `DATE_TIME` maps to references of type `DATE`.
    # - `URL` maps to references of type `URL`.
    # - `EMAIL` maps to references of type `EMAIL`.
    #
    # References corresponding to `TEXT` fields must be fewer than 512
    # characters. `TEXT_AREA` fields must be fewer than 4,096 characters.
    # `BOOLEAN` fields must have a value of `true` or `false`.
    #
    # An `InvalidRequestException` occurs when `UpdateContactTaskTemplate`
    # is called on a connected or terminated task, when it is called on
    # non-task contacts, and when the task contact already uses the provided
    # task template. A `PropertyValidationException` occurs when the task's
    # references conflict with the task template's fields, for example if
    # the task is missing a reference that matches a required field, or if
    # the task has a reference that matches a required field's name but not
    # its datatype.
    rest_operation update_contact_task_template, "UpdateContactTaskTemplate", ::AWS::Connect::UpdateContactTaskTemplateRequest, ::AWS::Connect::UpdateContactTaskTemplateResponse, "POST", "/contact/task-template",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, LimitExceededException, PropertyValidationException, ResourceNotFoundException, ServiceQuotaExceededException]

    # Updates the cross-region routing configuration for an Amazon Connect
    # Global Resiliency instance enabled for global routing. When invoked
    # with `IsolatedAll` set to `true`, this operation disables cross-region
    # routing, meaning contacts originating in one Region will no longer be
    # routed to agents in another Region.
    #
    # **Note:**
    #
    # This operation is available only for Amazon Connect Global Resiliency
    # instances enabled for global routing. Reporting and contact search
    # continue to operate globally after you use this operation.
    rest_operation update_cross_region_routing, "UpdateCrossRegionRouting", ::AWS::Connect::UpdateCrossRegionRoutingRequest, ::AWS::Connect::UpdateCrossRegionRoutingResponse, "PUT", "/cross-region-routing/{InstanceId}", path_shape: "UpdateCrossRegionRoutingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Updates all properties for an attribute using all properties from
    # CreateDataTableAttribute. There are no other granular update
    # endpoints. It does not act as a patch operation - all properties must
    # be provided. System managed attributes are not mutable by customers.
    # Changing an attribute's validation does not invalidate existing values
    # since validation only runs when values are created or updated.
    rest_operation update_data_table_attribute, "UpdateDataTableAttribute", ::AWS::Connect::UpdateDataTableAttributeRequest, ::AWS::Connect::UpdateDataTableAttributeResponse, "POST", "/data-tables/{InstanceId}/{DataTableId}/attributes/{AttributeName}", path_shape: "UpdateDataTableAttributeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Updates the metadata properties of a data table. Accepts all fields
    # similar to CreateDataTable, except for fields and tags. There are no
    # other granular update endpoints. It does not act as a patch operation
    # - all properties must be provided or defaults will be used. Fields
    # follow the same requirements as CreateDataTable.
    rest_operation update_data_table_metadata, "UpdateDataTableMetadata", ::AWS::Connect::UpdateDataTableMetadataRequest, ::AWS::Connect::UpdateDataTableMetadataResponse, "POST", "/data-tables/{InstanceId}/{DataTableId}", path_shape: "UpdateDataTableMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the primary values for a record. This operation affects all
    # existing values that are currently associated to the record and its
    # primary values. Users that have restrictions on attributes and/or
    # primary values are not authorized to use this endpoint. The
    # combination of new primary values must be unique within the table.
    rest_operation update_data_table_primary_values, "UpdateDataTablePrimaryValues", ::AWS::Connect::UpdateDataTablePrimaryValuesRequest, ::AWS::Connect::UpdateDataTablePrimaryValuesResponse, "POST", "/data-tables/{InstanceId}/{DataTableId}/values/update-primary", path_shape: "UpdateDataTablePrimaryValuesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates an email address metadata. For more information about email
    # addresses, see [Create email
    # addresses](https://docs.aws.amazon.com/connect/latest/adminguide/create-email-address1.html)
    # in the Connect Customer Administrator Guide.
    rest_operation update_email_address_metadata, "UpdateEmailAddressMetadata", ::AWS::Connect::UpdateEmailAddressMetadataRequest, ::AWS::Connect::UpdateEmailAddressMetadataResponse, "POST", "/email-addresses/{InstanceId}/{EmailAddressId}", path_shape: "UpdateEmailAddressMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates details about a specific evaluation form version in the
    # specified Connect Customer instance. Question and section identifiers
    # cannot be duplicated within the same evaluation form.
    #
    # This operation does not support partial updates. Instead it does a
    # full update of evaluation form content.
    rest_operation update_evaluation_form, "UpdateEvaluationForm", ::AWS::Connect::UpdateEvaluationFormRequest, ::AWS::Connect::UpdateEvaluationFormResponse, "PUT", "/evaluation-forms/{InstanceId}/{EvaluationFormId}", path_shape: "UpdateEvaluationFormRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, ResourceConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Updates an extraction definition in the specified Connect Customer
    # instance.
    rest_operation update_extraction_definition, "UpdateExtractionDefinition", ::AWS::Connect::UpdateExtractionDefinitionRequest, ::AWS::Connect::UpdateExtractionDefinitionResponse, "PUT", "/extraction-definitions/{InstanceId}/{ExtractionDefinitionId}", path_shape: "UpdateExtractionDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Updates the hours of operation.
    rest_operation update_hours_of_operation, "UpdateHoursOfOperation", ::AWS::Connect::UpdateHoursOfOperationRequest, nil, "POST", "/hours-of-operations/{InstanceId}/{HoursOfOperationId}", return_type: Nil, path_shape: "UpdateHoursOfOperationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Update the hours of operation override.
    rest_operation update_hours_of_operation_override, "UpdateHoursOfOperationOverride", ::AWS::Connect::UpdateHoursOfOperationOverrideRequest, nil, "POST", "/hours-of-operations/{InstanceId}/{HoursOfOperationId}/overrides/{HoursOfOperationOverrideId}", return_type: Nil, path_shape: "UpdateHoursOfOperationOverrideRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConditionalOperationFailedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Updates the value for the specified attribute type.
    rest_operation update_instance_attribute, "UpdateInstanceAttribute", ::AWS::Connect::UpdateInstanceAttributeRequest, nil, "POST", "/instance/{InstanceId}/attribute/{AttributeType}", return_type: Nil, path_shape: "UpdateInstanceAttributeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # This API is in preview release for Connect Customer and is subject to
    # change.
    #
    # Updates an existing configuration for a resource type. This API is
    # idempotent.
    rest_operation update_instance_storage_config, "UpdateInstanceStorageConfig", ::AWS::Connect::UpdateInstanceStorageConfigRequest, nil, "POST", "/instance/{InstanceId}/storage-config/{AssociationId}", return_type: Nil, path_shape: "UpdateInstanceStorageConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Updates the calculation, unit, and/or trend indicator of an existing
    # metric in the specified Connect Customer instance.
    rest_operation update_metric_content, "UpdateMetricContent", ::AWS::Connect::UpdateMetricContentRequest, ::AWS::Connect::UpdateMetricContentResponse, "POST", "/metrics/definitions/{InstanceId}/{MetricId}/content", path_shape: "UpdateMetricContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the name and/or description of an existing metric in the
    # specified Connect Customer instance.
    rest_operation update_metric_metadata, "UpdateMetricMetadata", ::AWS::Connect::UpdateMetricMetadataRequest, ::AWS::Connect::UpdateMetricMetadataResponse, "POST", "/metrics/definitions/{InstanceId}/{MetricId}/metadata", path_shape: "UpdateMetricMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the localized content of an existing notification. This
    # operation applies to all users for whom the notification was sent.
    rest_operation update_notification_content, "UpdateNotificationContent", ::AWS::Connect::UpdateNotificationContentRequest, ::AWS::Connect::UpdateNotificationContentResponse, "POST", "/notifications/{InstanceId}/{NotificationId}", path_shape: "UpdateNotificationContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the draft outbound email message for a contact. Use this
    # operation to save changes to an in-progress outbound email reply
    # before you send it. This operation applies only to contacts with an
    # `OUTBOUND` or `AGENT_REPLY` initiation method; it isn't supported for
    # flow-initiated emails.
    rest_operation update_outbound_email_contact_message, "UpdateOutboundEmailContactMessage", ::AWS::Connect::UpdateOutboundEmailContactMessageRequest, ::AWS::Connect::UpdateOutboundEmailContactMessageResponse, "PUT", "/instances/{InstanceId}/contacts/{ContactId}/outbound-email-message", path_shape: "UpdateOutboundEmailContactMessageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Instructs Connect Customer to resume the authentication process. The
    # subsequent actions depend on the request body contents:
    #
    # - **If a code is provided**: Connect retrieves the identity
    #   information from Amazon Cognito and imports it into Connect Customer
    #   Profiles.
    # - **If an error is provided**: The error branch of the Authenticate
    #   Customer block is executed.
    #
    # **Note:**
    #
    # The API returns a success response to acknowledge the request.
    # However, the interaction and exchange of identity information occur
    # asynchronously after the response is returned.
    rest_operation update_participant_authentication, "UpdateParticipantAuthentication", ::AWS::Connect::UpdateParticipantAuthenticationRequest, ::AWS::Connect::UpdateParticipantAuthenticationResponse, "POST", "/contact/update-participant-authentication",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidParameterException, InvalidRequestException, ThrottlingException]

    # Updates timeouts for when human chat participants are to be considered
    # idle, and when agents are automatically disconnected from a chat due
    # to idleness. You can set four timers:
    #
    # - Customer idle timeout
    # - Customer auto-disconnect timeout
    # - Agent idle timeout
    # - Agent auto-disconnect timeout
    #
    # For more information about how chat timeouts work, see [Set up chat
    # timeouts for human
    # participants](https://docs.aws.amazon.com/connect/latest/adminguide/setup-chat-timeouts.html).
    rest_operation update_participant_role_config, "UpdateParticipantRoleConfig", ::AWS::Connect::UpdateParticipantRoleConfigRequest, ::AWS::Connect::UpdateParticipantRoleConfigResponse, "PUT", "/contact/participant-role-config/{InstanceId}/{ContactId}", path_shape: "UpdateParticipantRoleConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates your claimed phone number from its current Connect Customer
    # instance or traffic distribution group to another Connect Customer
    # instance or traffic distribution group in the same Amazon Web Services
    # Region.
    #
    # **Important:**
    #
    # After using this API, you must verify that the phone number is
    # attached to the correct flow in the target instance or traffic
    # distribution group. You need to do this because the API switches only
    # the phone number to a new instance or traffic distribution group. It
    # doesn't migrate the flow configuration of the phone number, too.
    #
    # You can call
    # [DescribePhoneNumber](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribePhoneNumber.html)
    # API to verify the status of a previous
    # [UpdatePhoneNumber](https://docs.aws.amazon.com/connect/latest/APIReference/API_UpdatePhoneNumber.html)
    # operation.
    rest_operation update_phone_number, "UpdatePhoneNumber", ::AWS::Connect::UpdatePhoneNumberRequest, ::AWS::Connect::UpdatePhoneNumberResponse, "PUT", "/phone-number/{PhoneNumberId}", path_shape: "UpdatePhoneNumberRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidParameterException, ResourceInUseException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Updates a phone number’s metadata.
    #
    # **Important:**
    #
    # To verify the status of a previous UpdatePhoneNumberMetadata
    # operation, call the
    # [DescribePhoneNumber](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribePhoneNumber.html)
    # API.
    rest_operation update_phone_number_metadata, "UpdatePhoneNumberMetadata", ::AWS::Connect::UpdatePhoneNumberMetadataRequest, nil, "PUT", "/phone-number/{PhoneNumberId}/metadata", return_type: Nil, path_shape: "UpdatePhoneNumberMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IdempotencyException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Updates a predefined attribute for the specified Connect Customer
    # instance. A *predefined attribute* is made up of a name and a value.
    #
    # For the predefined attributes per instance quota, see [Connect
    # Customer
    # quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#connect-quotas).
    #
    # **Use cases**
    #
    # Following are common uses cases for this API:
    #
    # - Update routing proficiency (for example, agent certification) that
    #   has predefined values (for example, a list of possible
    #   certifications). For more information, see [Create predefined
    #   attributes for routing contacts to
    #   agents](https://docs.aws.amazon.com/connect/latest/adminguide/predefined-attributes.html).
    # - Update an attribute for business unit name that has a list of
    #   predefined business unit names used in your organization. This is a
    #   use case where information for a contact varies between transfers or
    #   conferences. For more information, see [Use contact segment
    #   attributes](https://docs.aws.amazon.com/connect/latest/adminguide/use-contact-segment-attributes.html).
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation update_predefined_attribute, "UpdatePredefinedAttribute", ::AWS::Connect::UpdatePredefinedAttributeRequest, nil, "POST", "/predefined-attributes/{InstanceId}/{Name}", return_type: Nil, path_shape: "UpdatePredefinedAttributeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates a prompt.
    rest_operation update_prompt, "UpdatePrompt", ::AWS::Connect::UpdatePromptRequest, ::AWS::Connect::UpdatePromptResponse, "POST", "/prompts/{InstanceId}/{PromptId}", path_shape: "UpdatePromptRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the hours of operation for the specified queue.
    rest_operation update_queue_hours_of_operation, "UpdateQueueHoursOfOperation", ::AWS::Connect::UpdateQueueHoursOfOperationRequest, nil, "POST", "/queues/{InstanceId}/{QueueId}/hours-of-operation", return_type: Nil, path_shape: "UpdateQueueHoursOfOperationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the maximum number of contacts allowed in a queue before it is
    # considered full.
    rest_operation update_queue_max_contacts, "UpdateQueueMaxContacts", ::AWS::Connect::UpdateQueueMaxContactsRequest, nil, "POST", "/queues/{InstanceId}/{QueueId}/max-contacts", return_type: Nil, path_shape: "UpdateQueueMaxContactsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the name and description of a queue. At least `Name` or
    # `Description` must be provided.
    rest_operation update_queue_name, "UpdateQueueName", ::AWS::Connect::UpdateQueueNameRequest, nil, "POST", "/queues/{InstanceId}/{QueueId}/name", return_type: Nil, path_shape: "UpdateQueueNameRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the outbound caller ID name, number, and outbound whisper flow
    # for a specified queue.
    #
    # **Important:**
    #
    # - If the phone number is claimed to a traffic distribution group that
    #   was created in the same Region as the Connect Customer instance
    #   where you are calling this API, then you can use a full phone number
    #   ARN or a UUID for `OutboundCallerIdNumberId`. However, if the phone
    #   number is claimed to a traffic distribution group that is in one
    #   Region, and you are calling this API from an instance in another
    #   Amazon Web Services Region that is associated with the traffic
    #   distribution group, you must provide a full phone number ARN. If a
    #   UUID is provided in this scenario, you will receive a
    #   `ResourceNotFoundException`.
    # - Only use the phone number ARN format that doesn't contain `instance`
    #   in the path, for example,
    #   `arn:aws:connect:us-east-1:1234567890:phone-number/uuid`. This is
    #   the same ARN format that is returned when you call the
    #   [ListPhoneNumbersV2](https://docs.aws.amazon.com/connect/latest/APIReference/API_ListPhoneNumbersV2.html)
    #   API.
    # - If you plan to use IAM policies to allow/deny access to this API for
    #   phone number resources claimed to a traffic distribution group, see
    #   [Allow or Deny queue API actions for phone numbers in a replica
    #   Region](https://docs.aws.amazon.com/connect/latest/adminguide/security_iam_resource-level-policy-examples.html#allow-deny-queue-actions-replica-region).
    rest_operation update_queue_outbound_caller_config, "UpdateQueueOutboundCallerConfig", ::AWS::Connect::UpdateQueueOutboundCallerConfigRequest, nil, "POST", "/queues/{InstanceId}/{QueueId}/outbound-caller-config", return_type: Nil, path_shape: "UpdateQueueOutboundCallerConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the outbound email address Id for a specified queue.
    rest_operation update_queue_outbound_email_config, "UpdateQueueOutboundEmailConfig", ::AWS::Connect::UpdateQueueOutboundEmailConfigRequest, nil, "POST", "/queues/{InstanceId}/{QueueId}/outbound-email-config", return_type: Nil, path_shape: "UpdateQueueOutboundEmailConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConditionalOperationFailedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the status of the queue.
    rest_operation update_queue_status, "UpdateQueueStatus", ::AWS::Connect::UpdateQueueStatusRequest, nil, "POST", "/queues/{InstanceId}/{QueueId}/status", return_type: Nil, path_shape: "UpdateQueueStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the configuration settings for the specified quick connect.
    rest_operation update_quick_connect_config, "UpdateQuickConnectConfig", ::AWS::Connect::UpdateQuickConnectConfigRequest, nil, "POST", "/quick-connects/{InstanceId}/{QuickConnectId}/config", return_type: Nil, path_shape: "UpdateQuickConnectConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the name and description of a quick connect. The request
    # accepts the following data in JSON format. At least `Name` or
    # `Description` must be provided.
    rest_operation update_quick_connect_name, "UpdateQuickConnectName", ::AWS::Connect::UpdateQuickConnectNameRequest, nil, "POST", "/quick-connects/{InstanceId}/{QuickConnectId}/name", return_type: Nil, path_shape: "UpdateQuickConnectNameRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Whether agents with this routing profile will have their routing order
    # calculated based on *time since their last inbound contact* or
    # *longest idle time*.
    rest_operation update_routing_profile_agent_availability_timer, "UpdateRoutingProfileAgentAvailabilityTimer", ::AWS::Connect::UpdateRoutingProfileAgentAvailabilityTimerRequest, nil, "POST", "/routing-profiles/{InstanceId}/{RoutingProfileId}/agent-availability-timer", return_type: Nil, path_shape: "UpdateRoutingProfileAgentAvailabilityTimerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the channels that agents can handle in the Contact Control
    # Panel (CCP) for a routing profile.
    rest_operation update_routing_profile_concurrency, "UpdateRoutingProfileConcurrency", ::AWS::Connect::UpdateRoutingProfileConcurrencyRequest, nil, "POST", "/routing-profiles/{InstanceId}/{RoutingProfileId}/concurrency", return_type: Nil, path_shape: "UpdateRoutingProfileConcurrencyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the default outbound queue of a routing profile.
    rest_operation update_routing_profile_default_outbound_queue, "UpdateRoutingProfileDefaultOutboundQueue", ::AWS::Connect::UpdateRoutingProfileDefaultOutboundQueueRequest, nil, "POST", "/routing-profiles/{InstanceId}/{RoutingProfileId}/default-outbound-queue", return_type: Nil, path_shape: "UpdateRoutingProfileDefaultOutboundQueueRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the name and description of a routing profile. The request
    # accepts the following data in JSON format. At least `Name` or
    # `Description` must be provided.
    rest_operation update_routing_profile_name, "UpdateRoutingProfileName", ::AWS::Connect::UpdateRoutingProfileNameRequest, nil, "POST", "/routing-profiles/{InstanceId}/{RoutingProfileId}/name", return_type: Nil, path_shape: "UpdateRoutingProfileNameRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the properties associated with a set of queues for a routing
    # profile.
    rest_operation update_routing_profile_queues, "UpdateRoutingProfileQueues", ::AWS::Connect::UpdateRoutingProfileQueuesRequest, nil, "POST", "/routing-profiles/{InstanceId}/{RoutingProfileId}/queues", return_type: Nil, path_shape: "UpdateRoutingProfileQueuesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates a rule for the specified Connect Customer instance.
    #
    # Use the [Rules Function
    # language](https://docs.aws.amazon.com/connect/latest/APIReference/connect-rules-language.html)
    # to code conditions for the rule.
    rest_operation update_rule, "UpdateRule", ::AWS::Connect::UpdateRuleRequest, nil, "PUT", "/rules/{InstanceId}/{RuleId}", return_type: Nil, path_shape: "UpdateRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Updates a security profile.
    #
    # For information about security profiles, see [Security
    # Profiles](https://docs.aws.amazon.com/connect/latest/adminguide/connect-security-profiles.html)
    # in the *Connect Customer Administrator Guide*. For a mapping of the
    # API name and user interface name of the security profile permissions,
    # see [List of security profile
    # permissions](https://docs.aws.amazon.com/connect/latest/adminguide/security-profile-list.html).
    rest_operation update_security_profile, "UpdateSecurityProfile", ::AWS::Connect::UpdateSecurityProfileRequest, nil, "POST", "/security-profiles/{InstanceId}/{SecurityProfileId}", return_type: Nil, path_shape: "UpdateSecurityProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates details about a specific task template in the specified
    # Connect Customer instance. This operation does not support partial
    # updates. Instead it does a full update of template content.
    rest_operation update_task_template, "UpdateTaskTemplate", ::AWS::Connect::UpdateTaskTemplateRequest, ::AWS::Connect::UpdateTaskTemplateResponse, "POST", "/instance/{InstanceId}/task/template/{TaskTemplateId}", path_shape: "UpdateTaskTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, PropertyValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Updates any of the metadata for a test case, such as the name,
    # description, and status or content of an existing test case. This API
    # doesn't allow customers to update the tags of the test case resource
    # for the specified Amazon Connect instance.
    rest_operation update_test_case, "UpdateTestCase", ::AWS::Connect::UpdateTestCaseRequest, ::AWS::Connect::UpdateTestCaseResponse, "POST", "/test-cases/{InstanceId}/{TestCaseId}", path_shape: "UpdateTestCaseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, InvalidTestCaseException, ResourceNotFoundException, ThrottlingException]

    # Updates the traffic distribution for a given traffic distribution
    # group.
    #
    # **Important:**
    #
    # When you shift telephony traffic, also shift agents and/or agent
    # sign-ins to ensure they can handle the calls in the other Region. If
    # you don't shift the agents, voice calls will go to the shifted Region
    # but there won't be any agents available to receive the calls.
    #
    # **Note:**
    #
    # The `SignInConfig` distribution is available only on a default
    # `TrafficDistributionGroup` (see the `IsDefault` parameter in the
    # [TrafficDistributionGroup](https://docs.aws.amazon.com/connect/latest/APIReference/API_TrafficDistributionGroup.html)
    # data type). If you call `UpdateTrafficDistribution` with a modified
    # `SignInConfig` and a non-default `TrafficDistributionGroup`, an
    # `InvalidRequestException` is returned.
    #
    # For more information about updating a traffic distribution group, see
    # [Update telephony traffic distribution across Amazon Web Services
    # Regions](https://docs.aws.amazon.com/connect/latest/adminguide/update-telephony-traffic-distribution.html)
    # in the *Connect Customer Administrator Guide*.
    #
    # **Important things to know**
    #
    # - Invoke the UpdateTrafficDistribution API in the region that should
    #   handle traffic.
    rest_operation update_traffic_distribution, "UpdateTrafficDistribution", ::AWS::Connect::UpdateTrafficDistributionRequest, ::AWS::Connect::UpdateTrafficDistributionResponse, "PUT", "/traffic-distribution/{Id}", path_shape: "UpdateTrafficDistributionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Updates the configuration settings for the specified user, including
    # per-channel auto-accept and after contact work (ACW) timeout settings.
    #
    # **Note:**
    #
    # This operation replaces the UpdateUserPhoneConfig API. While
    # UpdateUserPhoneConfig applies the same ACW timeout to all channels,
    # UpdateUserConfig allows you to set different auto-accept and ACW
    # timeout values for each channel type.
    rest_operation update_user_config, "UpdateUserConfig", ::AWS::Connect::UpdateUserConfigRequest, nil, "POST", "/users/{InstanceId}/{UserId}/config", return_type: Nil, path_shape: "UpdateUserConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConditionalOperationFailedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Assigns the specified hierarchy group to the specified user.
    rest_operation update_user_hierarchy, "UpdateUserHierarchy", ::AWS::Connect::UpdateUserHierarchyRequest, nil, "POST", "/users/{InstanceId}/{UserId}/hierarchy", return_type: Nil, path_shape: "UpdateUserHierarchyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the name of the user hierarchy group.
    rest_operation update_user_hierarchy_group_name, "UpdateUserHierarchyGroupName", ::AWS::Connect::UpdateUserHierarchyGroupNameRequest, nil, "POST", "/user-hierarchy-groups/{InstanceId}/{HierarchyGroupId}/name", return_type: Nil, path_shape: "UpdateUserHierarchyGroupNameRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the user hierarchy structure: add, remove, and rename user
    # hierarchy levels.
    rest_operation update_user_hierarchy_structure, "UpdateUserHierarchyStructure", ::AWS::Connect::UpdateUserHierarchyStructureRequest, nil, "POST", "/user-hierarchy-structure/{InstanceId}", return_type: Nil, path_shape: "UpdateUserHierarchyStructureRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException]

    # Updates the identity information for the specified user.
    #
    # **Important:**
    #
    # We strongly recommend limiting who has the ability to invoke
    # `UpdateUserIdentityInfo`. Someone with that ability can change the
    # login credentials of other users by changing their email address. This
    # poses a security risk to your organization. They can change the email
    # address of a user to the attacker's email address, and then reset the
    # password through email. For more information, see [Best Practices for
    # Security
    # Profiles](https://docs.aws.amazon.com/connect/latest/adminguide/security-profile-best-practices.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation update_user_identity_info, "UpdateUserIdentityInfo", ::AWS::Connect::UpdateUserIdentityInfoRequest, nil, "POST", "/users/{InstanceId}/{UserId}/identity-info", return_type: Nil, path_shape: "UpdateUserIdentityInfoRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the status of a notification for a specific user, such as
    # marking it as read or hidden. Users can only update notification
    # status for notifications that have been sent to them. READ status
    # deprioritizes the notification and greys it out, while HIDDEN status
    # removes it from the notification widget.
    rest_operation update_user_notification_status, "UpdateUserNotificationStatus", ::AWS::Connect::UpdateUserNotificationStatusRequest, ::AWS::Connect::UpdateUserNotificationStatusResponse, "POST", "/users/{InstanceId}/{UserId}/notifications/{NotificationId}", path_shape: "UpdateUserNotificationStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the phone configuration settings for the specified user.
    #
    # **Note:**
    #
    # We recommend using the
    # [UpdateUserConfig](https://docs.aws.amazon.com/connect/latest/APIReference/API_UpdateUserConfig.html)
    # API, which supports additional functionality that is not available in
    # the UpdateUserPhoneConfig API, such as voice enhancement settings and
    # per-channel configuration for auto-accept and After Contact Work (ACW)
    # timeouts. In comparison, the UpdateUserPhoneConfig API will always set
    # the same ACW timeouts to all channels the user handles.
    rest_operation update_user_phone_config, "UpdateUserPhoneConfig", ::AWS::Connect::UpdateUserPhoneConfigRequest, nil, "POST", "/users/{InstanceId}/{UserId}/phone-config", return_type: Nil, path_shape: "UpdateUserPhoneConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the properties associated with the proficiencies of a user.
    rest_operation update_user_proficiencies, "UpdateUserProficiencies", ::AWS::Connect::UpdateUserProficienciesRequest, nil, "POST", "/users/{InstanceId}/{UserId}/proficiencies", return_type: Nil, path_shape: "UpdateUserProficienciesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Assigns the specified routing profile to the specified user.
    rest_operation update_user_routing_profile, "UpdateUserRoutingProfile", ::AWS::Connect::UpdateUserRoutingProfileRequest, nil, "POST", "/users/{InstanceId}/{UserId}/routing-profile", return_type: Nil, path_shape: "UpdateUserRoutingProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Assigns the specified security profiles to the specified user.
    rest_operation update_user_security_profiles, "UpdateUserSecurityProfiles", ::AWS::Connect::UpdateUserSecurityProfilesRequest, nil, "POST", "/users/{InstanceId}/{UserId}/security-profiles", return_type: Nil, path_shape: "UpdateUserSecurityProfilesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the view content of the given view identifier in the specified
    # Connect Customer instance.
    #
    # It performs content validation if `Status` is set to `SAVED` and
    # performs full content validation if `Status` is `PUBLISHED`. Note that
    # the `$SAVED` alias' content will always be updated, but the `$LATEST`
    # alias' content will only be updated if `Status` is `PUBLISHED`.
    rest_operation update_view_content, "UpdateViewContent", ::AWS::Connect::UpdateViewContentRequest, ::AWS::Connect::UpdateViewContentResponse, "POST", "/views/{InstanceId}/{ViewId}", path_shape: "UpdateViewContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Updates the view metadata. Note that either `Name` or `Description`
    # must be provided.
    rest_operation update_view_metadata, "UpdateViewMetadata", ::AWS::Connect::UpdateViewMetadataRequest, ::AWS::Connect::UpdateViewMetadataResponse, "POST", "/views/{InstanceId}/{ViewId}/metadata", path_shape: "UpdateViewMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, TooManyRequestsException]

    # Updates the metadata of a workspace, such as its name and description.
    rest_operation update_workspace_metadata, "UpdateWorkspaceMetadata", ::AWS::Connect::UpdateWorkspaceMetadataRequest, ::AWS::Connect::UpdateWorkspaceMetadataResponse, "POST", "/workspaces/{InstanceId}/{WorkspaceId}/metadata", path_shape: "UpdateWorkspaceMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the configuration of a page in a workspace, including the
    # associated view and input data.
    rest_operation update_workspace_page, "UpdateWorkspacePage", ::AWS::Connect::UpdateWorkspacePageRequest, ::AWS::Connect::UpdateWorkspacePageResponse, "POST", "/workspaces/{InstanceId}/{WorkspaceId}/pages/{Page}", path_shape: "UpdateWorkspacePageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceConflictException, ResourceNotFoundException, ThrottlingException]

    # Updates the theme configuration for a workspace, including colors and
    # styling.
    rest_operation update_workspace_theme, "UpdateWorkspaceTheme", ::AWS::Connect::UpdateWorkspaceThemeRequest, ::AWS::Connect::UpdateWorkspaceThemeResponse, "POST", "/workspaces/{InstanceId}/{WorkspaceId}/theme", path_shape: "UpdateWorkspaceThemeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the visibility setting of a workspace. The setting controls
    # whether the workspace is available to all users, only to assigned
    # users and routing profiles, to end customers who sign in with a
    # customer profile, or to no one.
    rest_operation update_workspace_visibility, "UpdateWorkspaceVisibility", ::AWS::Connect::UpdateWorkspaceVisibilityRequest, ::AWS::Connect::UpdateWorkspaceVisibilityResponse, "POST", "/workspaces/{InstanceId}/{WorkspaceId}/visibility", path_shape: "UpdateWorkspaceVisibilityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    def evaluate_data_table_values_pages(input : EvaluateDataTableValuesRequest) : ::Iterator(EvaluateDataTableValuesResponse)
      Paginators::EvaluateDataTableValues.new(self, input)
    end

    define_kwargs_overload(:evaluate_data_table_values_pages, EvaluateDataTableValuesRequest, ::Iterator(EvaluateDataTableValuesResponse))

    def evaluate_data_table_values_each_item(input : EvaluateDataTableValuesRequest) : ::Iterator(DataTableEvaluatedValue)
      evaluate_data_table_values_pages(input).flat_map do |page|
        page.values || ::Array(DataTableEvaluatedValue?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:evaluate_data_table_values_each_item, EvaluateDataTableValuesRequest, ::Iterator(DataTableEvaluatedValue))

    def get_current_metric_data_pages(input : GetCurrentMetricDataRequest) : ::Iterator(GetCurrentMetricDataResponse)
      Paginators::GetCurrentMetricData.new(self, input)
    end

    define_kwargs_overload(:get_current_metric_data_pages, GetCurrentMetricDataRequest, ::Iterator(GetCurrentMetricDataResponse))

    def get_current_metric_data_each_item(input : GetCurrentMetricDataRequest) : ::Iterator(CurrentMetricResult)
      get_current_metric_data_pages(input).flat_map do |page|
        page.metric_results || ::Array(CurrentMetricResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_current_metric_data_each_item, GetCurrentMetricDataRequest, ::Iterator(CurrentMetricResult))

    def get_current_user_data_pages(input : GetCurrentUserDataRequest) : ::Iterator(GetCurrentUserDataResponse)
      Paginators::GetCurrentUserData.new(self, input)
    end

    define_kwargs_overload(:get_current_user_data_pages, GetCurrentUserDataRequest, ::Iterator(GetCurrentUserDataResponse))

    def get_current_user_data_each_item(input : GetCurrentUserDataRequest) : ::Iterator(UserData)
      get_current_user_data_pages(input).flat_map do |page|
        page.user_data_list || ::Array(UserData?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_current_user_data_each_item, GetCurrentUserDataRequest, ::Iterator(UserData))

    def get_metric_data_pages(input : GetMetricDataRequest) : ::Iterator(GetMetricDataResponse)
      Paginators::GetMetricData.new(self, input)
    end

    define_kwargs_overload(:get_metric_data_pages, GetMetricDataRequest, ::Iterator(GetMetricDataResponse))

    def get_metric_data_each_item(input : GetMetricDataRequest) : ::Iterator(HistoricalMetricResult)
      get_metric_data_pages(input).flat_map do |page|
        page.metric_results || ::Array(HistoricalMetricResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_metric_data_each_item, GetMetricDataRequest, ::Iterator(HistoricalMetricResult))

    def get_metric_data_v2_pages(input : GetMetricDataV2Request) : ::Iterator(GetMetricDataV2Response)
      Paginators::GetMetricDataV2.new(self, input)
    end

    define_kwargs_overload(:get_metric_data_v2_pages, GetMetricDataV2Request, ::Iterator(GetMetricDataV2Response))

    def get_metric_data_v2_each_item(input : GetMetricDataV2Request) : ::Iterator(MetricResultV2)
      get_metric_data_v2_pages(input).flat_map do |page|
        page.metric_results || ::Array(MetricResultV2?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_metric_data_v2_each_item, GetMetricDataV2Request, ::Iterator(MetricResultV2))

    def list_agent_statuses_pages(input : ListAgentStatusRequest) : ::Iterator(ListAgentStatusResponse)
      Paginators::ListAgentStatuses.new(self, input)
    end

    define_kwargs_overload(:list_agent_statuses_pages, ListAgentStatusRequest, ::Iterator(ListAgentStatusResponse))

    def list_agent_statuses_each_item(input : ListAgentStatusRequest) : ::Iterator(AgentStatusSummary)
      list_agent_statuses_pages(input).flat_map do |page|
        page.agent_status_summary_list || ::Array(AgentStatusSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_statuses_each_item, ListAgentStatusRequest, ::Iterator(AgentStatusSummary))

    def list_analytics_dashboards_pages(input : ListAnalyticsDashboardsRequest) : ::Iterator(ListAnalyticsDashboardsResponse)
      Paginators::ListAnalyticsDashboards.new(self, input)
    end

    define_kwargs_overload(:list_analytics_dashboards_pages, ListAnalyticsDashboardsRequest, ::Iterator(ListAnalyticsDashboardsResponse))

    def list_analytics_dashboards_each_item(input : ListAnalyticsDashboardsRequest) : ::Iterator(AnalyticsDashboardSummary)
      list_analytics_dashboards_pages(input).flat_map do |page|
        page.dashboard_summary_list || ::Array(AnalyticsDashboardSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_analytics_dashboards_each_item, ListAnalyticsDashboardsRequest, ::Iterator(AnalyticsDashboardSummary))

    def list_analytics_widgets_pages(input : ListAnalyticsWidgetsRequest) : ::Iterator(ListAnalyticsWidgetsResponse)
      Paginators::ListAnalyticsWidgets.new(self, input)
    end

    define_kwargs_overload(:list_analytics_widgets_pages, ListAnalyticsWidgetsRequest, ::Iterator(ListAnalyticsWidgetsResponse))

    def list_analytics_widgets_each_item(input : ListAnalyticsWidgetsRequest) : ::Iterator(AnalyticsWidgetSummary)
      list_analytics_widgets_pages(input).flat_map do |page|
        page.widget_summary_list || ::Array(AnalyticsWidgetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_analytics_widgets_each_item, ListAnalyticsWidgetsRequest, ::Iterator(AnalyticsWidgetSummary))

    def list_approved_origins_pages(input : ListApprovedOriginsRequest) : ::Iterator(ListApprovedOriginsResponse)
      Paginators::ListApprovedOrigins.new(self, input)
    end

    define_kwargs_overload(:list_approved_origins_pages, ListApprovedOriginsRequest, ::Iterator(ListApprovedOriginsResponse))

    def list_approved_origins_each_item(input : ListApprovedOriginsRequest) : ::Iterator(::String)
      list_approved_origins_pages(input).flat_map do |page|
        page.origins || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_approved_origins_each_item, ListApprovedOriginsRequest, ::Iterator(::String))

    def list_attached_files_configurations_pages(input : ListAttachedFilesConfigurationsRequest) : ::Iterator(ListAttachedFilesConfigurationsResponse)
      Paginators::ListAttachedFilesConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_attached_files_configurations_pages, ListAttachedFilesConfigurationsRequest, ::Iterator(ListAttachedFilesConfigurationsResponse))

    def list_attached_files_configurations_each_item(input : ListAttachedFilesConfigurationsRequest) : ::Iterator(AttachedFilesConfigurationSummary)
      list_attached_files_configurations_pages(input).flat_map do |page|
        page.attached_files_configurations || ::Array(AttachedFilesConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attached_files_configurations_each_item, ListAttachedFilesConfigurationsRequest, ::Iterator(AttachedFilesConfigurationSummary))

    def list_authentication_profiles_pages(input : ListAuthenticationProfilesRequest) : ::Iterator(ListAuthenticationProfilesResponse)
      Paginators::ListAuthenticationProfiles.new(self, input)
    end

    define_kwargs_overload(:list_authentication_profiles_pages, ListAuthenticationProfilesRequest, ::Iterator(ListAuthenticationProfilesResponse))

    def list_authentication_profiles_each_item(input : ListAuthenticationProfilesRequest) : ::Iterator(AuthenticationProfileSummary)
      list_authentication_profiles_pages(input).flat_map do |page|
        page.authentication_profile_summary_list || ::Array(AuthenticationProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_authentication_profiles_each_item, ListAuthenticationProfilesRequest, ::Iterator(AuthenticationProfileSummary))

    def list_bots_pages(input : ListBotsRequest) : ::Iterator(ListBotsResponse)
      Paginators::ListBots.new(self, input)
    end

    define_kwargs_overload(:list_bots_pages, ListBotsRequest, ::Iterator(ListBotsResponse))

    def list_bots_each_item(input : ListBotsRequest) : ::Iterator(LexBotConfig)
      list_bots_pages(input).flat_map do |page|
        page.lex_bots || ::Array(LexBotConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bots_each_item, ListBotsRequest, ::Iterator(LexBotConfig))

    def list_child_hours_of_operations_pages(input : ListChildHoursOfOperationsRequest) : ::Iterator(ListChildHoursOfOperationsResponse)
      Paginators::ListChildHoursOfOperations.new(self, input)
    end

    define_kwargs_overload(:list_child_hours_of_operations_pages, ListChildHoursOfOperationsRequest, ::Iterator(ListChildHoursOfOperationsResponse))

    def list_child_hours_of_operations_each_item(input : ListChildHoursOfOperationsRequest) : ::Iterator(HoursOfOperationsIdentifier)
      list_child_hours_of_operations_pages(input).flat_map do |page|
        page.child_hours_of_operations_summary_list || ::Array(HoursOfOperationsIdentifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_child_hours_of_operations_each_item, ListChildHoursOfOperationsRequest, ::Iterator(HoursOfOperationsIdentifier))

    def list_contact_evaluations_pages(input : ListContactEvaluationsRequest) : ::Iterator(ListContactEvaluationsResponse)
      Paginators::ListContactEvaluations.new(self, input)
    end

    define_kwargs_overload(:list_contact_evaluations_pages, ListContactEvaluationsRequest, ::Iterator(ListContactEvaluationsResponse))

    def list_contact_evaluations_each_item(input : ListContactEvaluationsRequest) : ::Iterator(EvaluationSummary)
      list_contact_evaluations_pages(input).flat_map do |page|
        page.evaluation_summary_list || ::Array(EvaluationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contact_evaluations_each_item, ListContactEvaluationsRequest, ::Iterator(EvaluationSummary))

    def list_contact_flow_aliases_pages(input : ListContactFlowAliasesRequest) : ::Iterator(ListContactFlowAliasesResponse)
      Paginators::ListContactFlowAliases.new(self, input)
    end

    define_kwargs_overload(:list_contact_flow_aliases_pages, ListContactFlowAliasesRequest, ::Iterator(ListContactFlowAliasesResponse))

    def list_contact_flow_aliases_each_item(input : ListContactFlowAliasesRequest) : ::Iterator(ContactFlowAliasSummary)
      list_contact_flow_aliases_pages(input).flat_map do |page|
        page.contact_flow_alias_summary_list || ::Array(ContactFlowAliasSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contact_flow_aliases_each_item, ListContactFlowAliasesRequest, ::Iterator(ContactFlowAliasSummary))

    def list_contact_flow_module_aliases_pages(input : ListContactFlowModuleAliasesRequest) : ::Iterator(ListContactFlowModuleAliasesResponse)
      Paginators::ListContactFlowModuleAliases.new(self, input)
    end

    define_kwargs_overload(:list_contact_flow_module_aliases_pages, ListContactFlowModuleAliasesRequest, ::Iterator(ListContactFlowModuleAliasesResponse))

    def list_contact_flow_module_aliases_each_item(input : ListContactFlowModuleAliasesRequest) : ::Iterator(ContactFlowModuleAliasSummary)
      list_contact_flow_module_aliases_pages(input).flat_map do |page|
        page.contact_flow_module_alias_summary_list || ::Array(ContactFlowModuleAliasSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contact_flow_module_aliases_each_item, ListContactFlowModuleAliasesRequest, ::Iterator(ContactFlowModuleAliasSummary))

    def list_contact_flow_modules_pages(input : ListContactFlowModulesRequest) : ::Iterator(ListContactFlowModulesResponse)
      Paginators::ListContactFlowModules.new(self, input)
    end

    define_kwargs_overload(:list_contact_flow_modules_pages, ListContactFlowModulesRequest, ::Iterator(ListContactFlowModulesResponse))

    def list_contact_flow_modules_each_item(input : ListContactFlowModulesRequest) : ::Iterator(ContactFlowModuleSummary)
      list_contact_flow_modules_pages(input).flat_map do |page|
        page.contact_flow_modules_summary_list || ::Array(ContactFlowModuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contact_flow_modules_each_item, ListContactFlowModulesRequest, ::Iterator(ContactFlowModuleSummary))

    def list_contact_flow_module_versions_pages(input : ListContactFlowModuleVersionsRequest) : ::Iterator(ListContactFlowModuleVersionsResponse)
      Paginators::ListContactFlowModuleVersions.new(self, input)
    end

    define_kwargs_overload(:list_contact_flow_module_versions_pages, ListContactFlowModuleVersionsRequest, ::Iterator(ListContactFlowModuleVersionsResponse))

    def list_contact_flow_module_versions_each_item(input : ListContactFlowModuleVersionsRequest) : ::Iterator(ContactFlowModuleVersionSummary)
      list_contact_flow_module_versions_pages(input).flat_map do |page|
        page.contact_flow_module_version_summary_list || ::Array(ContactFlowModuleVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contact_flow_module_versions_each_item, ListContactFlowModuleVersionsRequest, ::Iterator(ContactFlowModuleVersionSummary))

    def list_contact_flows_pages(input : ListContactFlowsRequest) : ::Iterator(ListContactFlowsResponse)
      Paginators::ListContactFlows.new(self, input)
    end

    define_kwargs_overload(:list_contact_flows_pages, ListContactFlowsRequest, ::Iterator(ListContactFlowsResponse))

    def list_contact_flows_each_item(input : ListContactFlowsRequest) : ::Iterator(ContactFlowSummary)
      list_contact_flows_pages(input).flat_map do |page|
        page.contact_flow_summary_list || ::Array(ContactFlowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contact_flows_each_item, ListContactFlowsRequest, ::Iterator(ContactFlowSummary))

    def list_contact_flow_versions_pages(input : ListContactFlowVersionsRequest) : ::Iterator(ListContactFlowVersionsResponse)
      Paginators::ListContactFlowVersions.new(self, input)
    end

    define_kwargs_overload(:list_contact_flow_versions_pages, ListContactFlowVersionsRequest, ::Iterator(ListContactFlowVersionsResponse))

    def list_contact_flow_versions_each_item(input : ListContactFlowVersionsRequest) : ::Iterator(ContactFlowVersionSummary)
      list_contact_flow_versions_pages(input).flat_map do |page|
        page.contact_flow_version_summary_list || ::Array(ContactFlowVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contact_flow_versions_each_item, ListContactFlowVersionsRequest, ::Iterator(ContactFlowVersionSummary))

    def list_contact_references_pages(input : ListContactReferencesRequest) : ::Iterator(ListContactReferencesResponse)
      Paginators::ListContactReferences.new(self, input)
    end

    define_kwargs_overload(:list_contact_references_pages, ListContactReferencesRequest, ::Iterator(ListContactReferencesResponse))

    def list_contact_references_each_item(input : ListContactReferencesRequest) : ::Iterator(ReferenceSummary::Type)
      list_contact_references_pages(input).flat_map do |page|
        page.reference_summary_list || ::Array(ReferenceSummary::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contact_references_each_item, ListContactReferencesRequest, ::Iterator(ReferenceSummary::Type))

    def list_data_table_attributes_pages(input : ListDataTableAttributesRequest) : ::Iterator(ListDataTableAttributesResponse)
      Paginators::ListDataTableAttributes.new(self, input)
    end

    define_kwargs_overload(:list_data_table_attributes_pages, ListDataTableAttributesRequest, ::Iterator(ListDataTableAttributesResponse))

    def list_data_table_attributes_each_item(input : ListDataTableAttributesRequest) : ::Iterator(DataTableAttribute)
      list_data_table_attributes_pages(input).flat_map do |page|
        page.attributes || ::Array(DataTableAttribute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_table_attributes_each_item, ListDataTableAttributesRequest, ::Iterator(DataTableAttribute))

    def list_data_table_primary_values_pages(input : ListDataTablePrimaryValuesRequest) : ::Iterator(ListDataTablePrimaryValuesResponse)
      Paginators::ListDataTablePrimaryValues.new(self, input)
    end

    define_kwargs_overload(:list_data_table_primary_values_pages, ListDataTablePrimaryValuesRequest, ::Iterator(ListDataTablePrimaryValuesResponse))

    def list_data_table_primary_values_each_item(input : ListDataTablePrimaryValuesRequest) : ::Iterator(RecordPrimaryValue)
      list_data_table_primary_values_pages(input).flat_map do |page|
        page.primary_values_list || ::Array(RecordPrimaryValue?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_table_primary_values_each_item, ListDataTablePrimaryValuesRequest, ::Iterator(RecordPrimaryValue))

    def list_data_tables_pages(input : ListDataTablesRequest) : ::Iterator(ListDataTablesResponse)
      Paginators::ListDataTables.new(self, input)
    end

    define_kwargs_overload(:list_data_tables_pages, ListDataTablesRequest, ::Iterator(ListDataTablesResponse))

    def list_data_tables_each_item(input : ListDataTablesRequest) : ::Iterator(DataTableSummary)
      list_data_tables_pages(input).flat_map do |page|
        page.data_table_summary_list || ::Array(DataTableSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_tables_each_item, ListDataTablesRequest, ::Iterator(DataTableSummary))

    def list_data_table_values_pages(input : ListDataTableValuesRequest) : ::Iterator(ListDataTableValuesResponse)
      Paginators::ListDataTableValues.new(self, input)
    end

    define_kwargs_overload(:list_data_table_values_pages, ListDataTableValuesRequest, ::Iterator(ListDataTableValuesResponse))

    def list_data_table_values_each_item(input : ListDataTableValuesRequest) : ::Iterator(DataTableValueSummary)
      list_data_table_values_pages(input).flat_map do |page|
        page.values || ::Array(DataTableValueSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_table_values_each_item, ListDataTableValuesRequest, ::Iterator(DataTableValueSummary))

    def list_default_vocabularies_pages(input : ListDefaultVocabulariesRequest) : ::Iterator(ListDefaultVocabulariesResponse)
      Paginators::ListDefaultVocabularies.new(self, input)
    end

    define_kwargs_overload(:list_default_vocabularies_pages, ListDefaultVocabulariesRequest, ::Iterator(ListDefaultVocabulariesResponse))

    def list_default_vocabularies_each_item(input : ListDefaultVocabulariesRequest) : ::Iterator(DefaultVocabulary)
      list_default_vocabularies_pages(input).flat_map do |page|
        page.default_vocabulary_list || ::Array(DefaultVocabulary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_default_vocabularies_each_item, ListDefaultVocabulariesRequest, ::Iterator(DefaultVocabulary))

    def list_entity_security_profiles_pages(input : ListEntitySecurityProfilesRequest) : ::Iterator(ListEntitySecurityProfilesResponse)
      Paginators::ListEntitySecurityProfiles.new(self, input)
    end

    define_kwargs_overload(:list_entity_security_profiles_pages, ListEntitySecurityProfilesRequest, ::Iterator(ListEntitySecurityProfilesResponse))

    def list_entity_security_profiles_each_item(input : ListEntitySecurityProfilesRequest) : ::Iterator(SecurityProfileItem)
      list_entity_security_profiles_pages(input).flat_map do |page|
        page.security_profiles || ::Array(SecurityProfileItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entity_security_profiles_each_item, ListEntitySecurityProfilesRequest, ::Iterator(SecurityProfileItem))

    def list_evaluation_form_ai_versions_pages(input : ListEvaluationFormAIVersionsRequest) : ::Iterator(ListEvaluationFormAIVersionsResponse)
      Paginators::ListEvaluationFormAIVersions.new(self, input)
    end

    define_kwargs_overload(:list_evaluation_form_ai_versions_pages, ListEvaluationFormAIVersionsRequest, ::Iterator(ListEvaluationFormAIVersionsResponse))

    def list_evaluation_form_ai_versions_each_item(input : ListEvaluationFormAIVersionsRequest) : ::Iterator(EvaluationFormAIVersionSummary)
      list_evaluation_form_ai_versions_pages(input).flat_map do |page|
        page.ai_version_summaries || ::Array(EvaluationFormAIVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_evaluation_form_ai_versions_each_item, ListEvaluationFormAIVersionsRequest, ::Iterator(EvaluationFormAIVersionSummary))

    def list_evaluation_forms_pages(input : ListEvaluationFormsRequest) : ::Iterator(ListEvaluationFormsResponse)
      Paginators::ListEvaluationForms.new(self, input)
    end

    define_kwargs_overload(:list_evaluation_forms_pages, ListEvaluationFormsRequest, ::Iterator(ListEvaluationFormsResponse))

    def list_evaluation_forms_each_item(input : ListEvaluationFormsRequest) : ::Iterator(EvaluationFormSummary)
      list_evaluation_forms_pages(input).flat_map do |page|
        page.evaluation_form_summary_list || ::Array(EvaluationFormSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_evaluation_forms_each_item, ListEvaluationFormsRequest, ::Iterator(EvaluationFormSummary))

    def list_evaluation_form_versions_pages(input : ListEvaluationFormVersionsRequest) : ::Iterator(ListEvaluationFormVersionsResponse)
      Paginators::ListEvaluationFormVersions.new(self, input)
    end

    define_kwargs_overload(:list_evaluation_form_versions_pages, ListEvaluationFormVersionsRequest, ::Iterator(ListEvaluationFormVersionsResponse))

    def list_evaluation_form_versions_each_item(input : ListEvaluationFormVersionsRequest) : ::Iterator(EvaluationFormVersionSummary)
      list_evaluation_form_versions_pages(input).flat_map do |page|
        page.evaluation_form_version_summary_list || ::Array(EvaluationFormVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_evaluation_form_versions_each_item, ListEvaluationFormVersionsRequest, ::Iterator(EvaluationFormVersionSummary))

    def list_extraction_definitions_pages(input : ListExtractionDefinitionsRequest) : ::Iterator(ListExtractionDefinitionsResponse)
      Paginators::ListExtractionDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_extraction_definitions_pages, ListExtractionDefinitionsRequest, ::Iterator(ListExtractionDefinitionsResponse))

    def list_extraction_definitions_each_item(input : ListExtractionDefinitionsRequest) : ::Iterator(ExtractionDefinitionSummary)
      list_extraction_definitions_pages(input).flat_map do |page|
        page.extraction_definition_summary_list || ::Array(ExtractionDefinitionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_extraction_definitions_each_item, ListExtractionDefinitionsRequest, ::Iterator(ExtractionDefinitionSummary))

    def list_flow_associations_pages(input : ListFlowAssociationsRequest) : ::Iterator(ListFlowAssociationsResponse)
      Paginators::ListFlowAssociations.new(self, input)
    end

    define_kwargs_overload(:list_flow_associations_pages, ListFlowAssociationsRequest, ::Iterator(ListFlowAssociationsResponse))

    def list_flow_associations_each_item(input : ListFlowAssociationsRequest) : ::Iterator(FlowAssociationSummary)
      list_flow_associations_pages(input).flat_map do |page|
        page.flow_association_summary_list || ::Array(FlowAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flow_associations_each_item, ListFlowAssociationsRequest, ::Iterator(FlowAssociationSummary))

    def list_hours_of_operation_overrides_pages(input : ListHoursOfOperationOverridesRequest) : ::Iterator(ListHoursOfOperationOverridesResponse)
      Paginators::ListHoursOfOperationOverrides.new(self, input)
    end

    define_kwargs_overload(:list_hours_of_operation_overrides_pages, ListHoursOfOperationOverridesRequest, ::Iterator(ListHoursOfOperationOverridesResponse))

    def list_hours_of_operation_overrides_each_item(input : ListHoursOfOperationOverridesRequest) : ::Iterator(HoursOfOperationOverride)
      list_hours_of_operation_overrides_pages(input).flat_map do |page|
        page.hours_of_operation_override_list || ::Array(HoursOfOperationOverride?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_hours_of_operation_overrides_each_item, ListHoursOfOperationOverridesRequest, ::Iterator(HoursOfOperationOverride))

    def list_hours_of_operations_pages(input : ListHoursOfOperationsRequest) : ::Iterator(ListHoursOfOperationsResponse)
      Paginators::ListHoursOfOperations.new(self, input)
    end

    define_kwargs_overload(:list_hours_of_operations_pages, ListHoursOfOperationsRequest, ::Iterator(ListHoursOfOperationsResponse))

    def list_hours_of_operations_each_item(input : ListHoursOfOperationsRequest) : ::Iterator(HoursOfOperationSummary)
      list_hours_of_operations_pages(input).flat_map do |page|
        page.hours_of_operation_summary_list || ::Array(HoursOfOperationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_hours_of_operations_each_item, ListHoursOfOperationsRequest, ::Iterator(HoursOfOperationSummary))

    def list_instance_attributes_pages(input : ListInstanceAttributesRequest) : ::Iterator(ListInstanceAttributesResponse)
      Paginators::ListInstanceAttributes.new(self, input)
    end

    define_kwargs_overload(:list_instance_attributes_pages, ListInstanceAttributesRequest, ::Iterator(ListInstanceAttributesResponse))

    def list_instance_attributes_each_item(input : ListInstanceAttributesRequest) : ::Iterator(Attribute)
      list_instance_attributes_pages(input).flat_map do |page|
        page.attributes || ::Array(Attribute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instance_attributes_each_item, ListInstanceAttributesRequest, ::Iterator(Attribute))

    def list_instances_pages(input : ListInstancesRequest) : ::Iterator(ListInstancesResponse)
      Paginators::ListInstances.new(self, input)
    end

    define_kwargs_overload(:list_instances_pages, ListInstancesRequest, ::Iterator(ListInstancesResponse))

    def list_instances_each_item(input : ListInstancesRequest) : ::Iterator(InstanceSummary)
      list_instances_pages(input).flat_map do |page|
        page.instance_summary_list || ::Array(InstanceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instances_each_item, ListInstancesRequest, ::Iterator(InstanceSummary))

    def list_instance_storage_configs_pages(input : ListInstanceStorageConfigsRequest) : ::Iterator(ListInstanceStorageConfigsResponse)
      Paginators::ListInstanceStorageConfigs.new(self, input)
    end

    define_kwargs_overload(:list_instance_storage_configs_pages, ListInstanceStorageConfigsRequest, ::Iterator(ListInstanceStorageConfigsResponse))

    def list_instance_storage_configs_each_item(input : ListInstanceStorageConfigsRequest) : ::Iterator(InstanceStorageConfig)
      list_instance_storage_configs_pages(input).flat_map do |page|
        page.storage_configs || ::Array(InstanceStorageConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instance_storage_configs_each_item, ListInstanceStorageConfigsRequest, ::Iterator(InstanceStorageConfig))

    def list_integration_associations_pages(input : ListIntegrationAssociationsRequest) : ::Iterator(ListIntegrationAssociationsResponse)
      Paginators::ListIntegrationAssociations.new(self, input)
    end

    define_kwargs_overload(:list_integration_associations_pages, ListIntegrationAssociationsRequest, ::Iterator(ListIntegrationAssociationsResponse))

    def list_integration_associations_each_item(input : ListIntegrationAssociationsRequest) : ::Iterator(IntegrationAssociationSummary)
      list_integration_associations_pages(input).flat_map do |page|
        page.integration_association_summary_list || ::Array(IntegrationAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_integration_associations_each_item, ListIntegrationAssociationsRequest, ::Iterator(IntegrationAssociationSummary))

    def list_lambda_functions_pages(input : ListLambdaFunctionsRequest) : ::Iterator(ListLambdaFunctionsResponse)
      Paginators::ListLambdaFunctions.new(self, input)
    end

    define_kwargs_overload(:list_lambda_functions_pages, ListLambdaFunctionsRequest, ::Iterator(ListLambdaFunctionsResponse))

    def list_lambda_functions_each_item(input : ListLambdaFunctionsRequest) : ::Iterator(::String)
      list_lambda_functions_pages(input).flat_map do |page|
        page.lambda_functions || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lambda_functions_each_item, ListLambdaFunctionsRequest, ::Iterator(::String))

    def list_lex_bots_pages(input : ListLexBotsRequest) : ::Iterator(ListLexBotsResponse)
      Paginators::ListLexBots.new(self, input)
    end

    define_kwargs_overload(:list_lex_bots_pages, ListLexBotsRequest, ::Iterator(ListLexBotsResponse))

    def list_lex_bots_each_item(input : ListLexBotsRequest) : ::Iterator(LexBot)
      list_lex_bots_pages(input).flat_map do |page|
        page.lex_bots || ::Array(LexBot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lex_bots_each_item, ListLexBotsRequest, ::Iterator(LexBot))

    def list_metrics_pages(input : ListMetricsRequest) : ::Iterator(ListMetricsResponse)
      Paginators::ListMetrics.new(self, input)
    end

    define_kwargs_overload(:list_metrics_pages, ListMetricsRequest, ::Iterator(ListMetricsResponse))

    def list_metrics_each_item(input : ListMetricsRequest) : ::Iterator(MetricSummary)
      list_metrics_pages(input).flat_map do |page|
        page.metric_summary_list || ::Array(MetricSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_metrics_each_item, ListMetricsRequest, ::Iterator(MetricSummary))

    def list_phone_numbers_pages(input : ListPhoneNumbersRequest) : ::Iterator(ListPhoneNumbersResponse)
      Paginators::ListPhoneNumbers.new(self, input)
    end

    define_kwargs_overload(:list_phone_numbers_pages, ListPhoneNumbersRequest, ::Iterator(ListPhoneNumbersResponse))

    def list_phone_numbers_each_item(input : ListPhoneNumbersRequest) : ::Iterator(PhoneNumberSummary)
      list_phone_numbers_pages(input).flat_map do |page|
        page.phone_number_summary_list || ::Array(PhoneNumberSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_phone_numbers_each_item, ListPhoneNumbersRequest, ::Iterator(PhoneNumberSummary))

    def list_phone_numbers_v2_pages(input : ListPhoneNumbersV2Request) : ::Iterator(ListPhoneNumbersV2Response)
      Paginators::ListPhoneNumbersV2.new(self, input)
    end

    define_kwargs_overload(:list_phone_numbers_v2_pages, ListPhoneNumbersV2Request, ::Iterator(ListPhoneNumbersV2Response))

    def list_phone_numbers_v2_each_item(input : ListPhoneNumbersV2Request) : ::Iterator(ListPhoneNumbersSummary)
      list_phone_numbers_v2_pages(input).flat_map do |page|
        page.list_phone_numbers_summary_list || ::Array(ListPhoneNumbersSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_phone_numbers_v2_each_item, ListPhoneNumbersV2Request, ::Iterator(ListPhoneNumbersSummary))

    def list_predefined_attributes_pages(input : ListPredefinedAttributesRequest) : ::Iterator(ListPredefinedAttributesResponse)
      Paginators::ListPredefinedAttributes.new(self, input)
    end

    define_kwargs_overload(:list_predefined_attributes_pages, ListPredefinedAttributesRequest, ::Iterator(ListPredefinedAttributesResponse))

    def list_predefined_attributes_each_item(input : ListPredefinedAttributesRequest) : ::Iterator(PredefinedAttributeSummary)
      list_predefined_attributes_pages(input).flat_map do |page|
        page.predefined_attribute_summary_list || ::Array(PredefinedAttributeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_predefined_attributes_each_item, ListPredefinedAttributesRequest, ::Iterator(PredefinedAttributeSummary))

    def list_prompts_pages(input : ListPromptsRequest) : ::Iterator(ListPromptsResponse)
      Paginators::ListPrompts.new(self, input)
    end

    define_kwargs_overload(:list_prompts_pages, ListPromptsRequest, ::Iterator(ListPromptsResponse))

    def list_prompts_each_item(input : ListPromptsRequest) : ::Iterator(PromptSummary)
      list_prompts_pages(input).flat_map do |page|
        page.prompt_summary_list || ::Array(PromptSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_prompts_each_item, ListPromptsRequest, ::Iterator(PromptSummary))

    def list_queue_quick_connects_pages(input : ListQueueQuickConnectsRequest) : ::Iterator(ListQueueQuickConnectsResponse)
      Paginators::ListQueueQuickConnects.new(self, input)
    end

    define_kwargs_overload(:list_queue_quick_connects_pages, ListQueueQuickConnectsRequest, ::Iterator(ListQueueQuickConnectsResponse))

    def list_queue_quick_connects_each_item(input : ListQueueQuickConnectsRequest) : ::Iterator(QuickConnectSummary)
      list_queue_quick_connects_pages(input).flat_map do |page|
        page.quick_connect_summary_list || ::Array(QuickConnectSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queue_quick_connects_each_item, ListQueueQuickConnectsRequest, ::Iterator(QuickConnectSummary))

    def list_queues_pages(input : ListQueuesRequest) : ::Iterator(ListQueuesResponse)
      Paginators::ListQueues.new(self, input)
    end

    define_kwargs_overload(:list_queues_pages, ListQueuesRequest, ::Iterator(ListQueuesResponse))

    def list_queues_each_item(input : ListQueuesRequest) : ::Iterator(QueueSummary)
      list_queues_pages(input).flat_map do |page|
        page.queue_summary_list || ::Array(QueueSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queues_each_item, ListQueuesRequest, ::Iterator(QueueSummary))

    def list_quick_connects_pages(input : ListQuickConnectsRequest) : ::Iterator(ListQuickConnectsResponse)
      Paginators::ListQuickConnects.new(self, input)
    end

    define_kwargs_overload(:list_quick_connects_pages, ListQuickConnectsRequest, ::Iterator(ListQuickConnectsResponse))

    def list_quick_connects_each_item(input : ListQuickConnectsRequest) : ::Iterator(QuickConnectSummary)
      list_quick_connects_pages(input).flat_map do |page|
        page.quick_connect_summary_list || ::Array(QuickConnectSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_quick_connects_each_item, ListQuickConnectsRequest, ::Iterator(QuickConnectSummary))

    def list_realtime_contact_analysis_segments_v2_pages(input : ListRealtimeContactAnalysisSegmentsV2Request) : ::Iterator(ListRealtimeContactAnalysisSegmentsV2Response)
      Paginators::ListRealtimeContactAnalysisSegmentsV2.new(self, input)
    end

    define_kwargs_overload(:list_realtime_contact_analysis_segments_v2_pages, ListRealtimeContactAnalysisSegmentsV2Request, ::Iterator(ListRealtimeContactAnalysisSegmentsV2Response))

    def list_realtime_contact_analysis_segments_v2_each_item(input : ListRealtimeContactAnalysisSegmentsV2Request) : ::Iterator(RealtimeContactAnalysisSegment::Type)
      list_realtime_contact_analysis_segments_v2_pages(input).flat_map do |page|
        page.segments || ::Array(RealtimeContactAnalysisSegment::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_realtime_contact_analysis_segments_v2_each_item, ListRealtimeContactAnalysisSegmentsV2Request, ::Iterator(RealtimeContactAnalysisSegment::Type))

    def list_replication_findings_pages(input : ListReplicationFindingsRequest) : ::Iterator(ListReplicationFindingsResponse)
      Paginators::ListReplicationFindings.new(self, input)
    end

    define_kwargs_overload(:list_replication_findings_pages, ListReplicationFindingsRequest, ::Iterator(ListReplicationFindingsResponse))

    def list_replication_findings_each_item(input : ListReplicationFindingsRequest) : ::Iterator(ReplicationFinding)
      list_replication_findings_pages(input).flat_map do |page|
        page.replication_findings_list || ::Array(ReplicationFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_replication_findings_each_item, ListReplicationFindingsRequest, ::Iterator(ReplicationFinding))

    def list_routing_profile_manual_assignment_queues_pages(input : ListRoutingProfileManualAssignmentQueuesRequest) : ::Iterator(ListRoutingProfileManualAssignmentQueuesResponse)
      Paginators::ListRoutingProfileManualAssignmentQueues.new(self, input)
    end

    define_kwargs_overload(:list_routing_profile_manual_assignment_queues_pages, ListRoutingProfileManualAssignmentQueuesRequest, ::Iterator(ListRoutingProfileManualAssignmentQueuesResponse))

    def list_routing_profile_manual_assignment_queues_each_item(input : ListRoutingProfileManualAssignmentQueuesRequest) : ::Iterator(RoutingProfileManualAssignmentQueueConfigSummary)
      list_routing_profile_manual_assignment_queues_pages(input).flat_map do |page|
        page.routing_profile_manual_assignment_queue_config_summary_list || ::Array(RoutingProfileManualAssignmentQueueConfigSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_routing_profile_manual_assignment_queues_each_item, ListRoutingProfileManualAssignmentQueuesRequest, ::Iterator(RoutingProfileManualAssignmentQueueConfigSummary))

    def list_routing_profile_queues_pages(input : ListRoutingProfileQueuesRequest) : ::Iterator(ListRoutingProfileQueuesResponse)
      Paginators::ListRoutingProfileQueues.new(self, input)
    end

    define_kwargs_overload(:list_routing_profile_queues_pages, ListRoutingProfileQueuesRequest, ::Iterator(ListRoutingProfileQueuesResponse))

    def list_routing_profile_queues_each_item(input : ListRoutingProfileQueuesRequest) : ::Iterator(RoutingProfileQueueConfigSummary)
      list_routing_profile_queues_pages(input).flat_map do |page|
        page.routing_profile_queue_config_summary_list || ::Array(RoutingProfileQueueConfigSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_routing_profile_queues_each_item, ListRoutingProfileQueuesRequest, ::Iterator(RoutingProfileQueueConfigSummary))

    def list_routing_profiles_pages(input : ListRoutingProfilesRequest) : ::Iterator(ListRoutingProfilesResponse)
      Paginators::ListRoutingProfiles.new(self, input)
    end

    define_kwargs_overload(:list_routing_profiles_pages, ListRoutingProfilesRequest, ::Iterator(ListRoutingProfilesResponse))

    def list_routing_profiles_each_item(input : ListRoutingProfilesRequest) : ::Iterator(RoutingProfileSummary)
      list_routing_profiles_pages(input).flat_map do |page|
        page.routing_profile_summary_list || ::Array(RoutingProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_routing_profiles_each_item, ListRoutingProfilesRequest, ::Iterator(RoutingProfileSummary))

    def list_rules_pages(input : ListRulesRequest) : ::Iterator(ListRulesResponse)
      Paginators::ListRules.new(self, input)
    end

    define_kwargs_overload(:list_rules_pages, ListRulesRequest, ::Iterator(ListRulesResponse))

    def list_rules_each_item(input : ListRulesRequest) : ::Iterator(RuleSummary)
      list_rules_pages(input).flat_map do |page|
        page.rule_summary_list || ::Array(RuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rules_each_item, ListRulesRequest, ::Iterator(RuleSummary))

    def list_security_keys_pages(input : ListSecurityKeysRequest) : ::Iterator(ListSecurityKeysResponse)
      Paginators::ListSecurityKeys.new(self, input)
    end

    define_kwargs_overload(:list_security_keys_pages, ListSecurityKeysRequest, ::Iterator(ListSecurityKeysResponse))

    def list_security_keys_each_item(input : ListSecurityKeysRequest) : ::Iterator(SecurityKey)
      list_security_keys_pages(input).flat_map do |page|
        page.security_keys || ::Array(SecurityKey?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_keys_each_item, ListSecurityKeysRequest, ::Iterator(SecurityKey))

    def list_security_profile_ai_agents_pages(input : ListSecurityProfileAIAgentsRequest) : ::Iterator(ListSecurityProfileAIAgentsResponse)
      Paginators::ListSecurityProfileAIAgents.new(self, input)
    end

    define_kwargs_overload(:list_security_profile_ai_agents_pages, ListSecurityProfileAIAgentsRequest, ::Iterator(ListSecurityProfileAIAgentsResponse))

    def list_security_profile_ai_agents_each_item(input : ListSecurityProfileAIAgentsRequest) : ::Iterator(AIAgent)
      list_security_profile_ai_agents_pages(input).flat_map do |page|
        page.allowed_ai_agents || ::Array(AIAgent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_profile_ai_agents_each_item, ListSecurityProfileAIAgentsRequest, ::Iterator(AIAgent))

    def list_security_profile_applications_pages(input : ListSecurityProfileApplicationsRequest) : ::Iterator(ListSecurityProfileApplicationsResponse)
      Paginators::ListSecurityProfileApplications.new(self, input)
    end

    define_kwargs_overload(:list_security_profile_applications_pages, ListSecurityProfileApplicationsRequest, ::Iterator(ListSecurityProfileApplicationsResponse))

    def list_security_profile_applications_each_item(input : ListSecurityProfileApplicationsRequest) : ::Iterator(Application)
      list_security_profile_applications_pages(input).flat_map do |page|
        page.applications || ::Array(Application?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_profile_applications_each_item, ListSecurityProfileApplicationsRequest, ::Iterator(Application))

    def list_security_profile_flow_modules_pages(input : ListSecurityProfileFlowModulesRequest) : ::Iterator(ListSecurityProfileFlowModulesResponse)
      Paginators::ListSecurityProfileFlowModules.new(self, input)
    end

    define_kwargs_overload(:list_security_profile_flow_modules_pages, ListSecurityProfileFlowModulesRequest, ::Iterator(ListSecurityProfileFlowModulesResponse))

    def list_security_profile_flow_modules_each_item(input : ListSecurityProfileFlowModulesRequest) : ::Iterator(FlowModule)
      list_security_profile_flow_modules_pages(input).flat_map do |page|
        page.allowed_flow_modules || ::Array(FlowModule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_profile_flow_modules_each_item, ListSecurityProfileFlowModulesRequest, ::Iterator(FlowModule))

    def list_security_profile_permissions_pages(input : ListSecurityProfilePermissionsRequest) : ::Iterator(ListSecurityProfilePermissionsResponse)
      Paginators::ListSecurityProfilePermissions.new(self, input)
    end

    define_kwargs_overload(:list_security_profile_permissions_pages, ListSecurityProfilePermissionsRequest, ::Iterator(ListSecurityProfilePermissionsResponse))

    def list_security_profile_permissions_each_item(input : ListSecurityProfilePermissionsRequest) : ::Iterator(::String)
      list_security_profile_permissions_pages(input).flat_map do |page|
        page.permissions || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_profile_permissions_each_item, ListSecurityProfilePermissionsRequest, ::Iterator(::String))

    def list_security_profiles_pages(input : ListSecurityProfilesRequest) : ::Iterator(ListSecurityProfilesResponse)
      Paginators::ListSecurityProfiles.new(self, input)
    end

    define_kwargs_overload(:list_security_profiles_pages, ListSecurityProfilesRequest, ::Iterator(ListSecurityProfilesResponse))

    def list_security_profiles_each_item(input : ListSecurityProfilesRequest) : ::Iterator(SecurityProfileSummary)
      list_security_profiles_pages(input).flat_map do |page|
        page.security_profile_summary_list || ::Array(SecurityProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_profiles_each_item, ListSecurityProfilesRequest, ::Iterator(SecurityProfileSummary))

    def list_task_templates_pages(input : ListTaskTemplatesRequest) : ::Iterator(ListTaskTemplatesResponse)
      Paginators::ListTaskTemplates.new(self, input)
    end

    define_kwargs_overload(:list_task_templates_pages, ListTaskTemplatesRequest, ::Iterator(ListTaskTemplatesResponse))

    def list_task_templates_each_item(input : ListTaskTemplatesRequest) : ::Iterator(TaskTemplateMetadata)
      list_task_templates_pages(input).flat_map do |page|
        page.task_templates || ::Array(TaskTemplateMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_task_templates_each_item, ListTaskTemplatesRequest, ::Iterator(TaskTemplateMetadata))

    def list_test_cases_pages(input : ListTestCasesRequest) : ::Iterator(ListTestCasesResponse)
      Paginators::ListTestCases.new(self, input)
    end

    define_kwargs_overload(:list_test_cases_pages, ListTestCasesRequest, ::Iterator(ListTestCasesResponse))

    def list_test_cases_each_item(input : ListTestCasesRequest) : ::Iterator(TestCaseSummary)
      list_test_cases_pages(input).flat_map do |page|
        page.test_case_summary_list || ::Array(TestCaseSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_cases_each_item, ListTestCasesRequest, ::Iterator(TestCaseSummary))

    def list_traffic_distribution_groups_pages(input : ListTrafficDistributionGroupsRequest) : ::Iterator(ListTrafficDistributionGroupsResponse)
      Paginators::ListTrafficDistributionGroups.new(self, input)
    end

    define_kwargs_overload(:list_traffic_distribution_groups_pages, ListTrafficDistributionGroupsRequest, ::Iterator(ListTrafficDistributionGroupsResponse))

    def list_traffic_distribution_groups_each_item(input : ListTrafficDistributionGroupsRequest) : ::Iterator(TrafficDistributionGroupSummary)
      list_traffic_distribution_groups_pages(input).flat_map do |page|
        page.traffic_distribution_group_summary_list || ::Array(TrafficDistributionGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_traffic_distribution_groups_each_item, ListTrafficDistributionGroupsRequest, ::Iterator(TrafficDistributionGroupSummary))

    def list_traffic_distribution_group_users_pages(input : ListTrafficDistributionGroupUsersRequest) : ::Iterator(ListTrafficDistributionGroupUsersResponse)
      Paginators::ListTrafficDistributionGroupUsers.new(self, input)
    end

    define_kwargs_overload(:list_traffic_distribution_group_users_pages, ListTrafficDistributionGroupUsersRequest, ::Iterator(ListTrafficDistributionGroupUsersResponse))

    def list_traffic_distribution_group_users_each_item(input : ListTrafficDistributionGroupUsersRequest) : ::Iterator(TrafficDistributionGroupUserSummary)
      list_traffic_distribution_group_users_pages(input).flat_map do |page|
        page.traffic_distribution_group_user_summary_list || ::Array(TrafficDistributionGroupUserSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_traffic_distribution_group_users_each_item, ListTrafficDistributionGroupUsersRequest, ::Iterator(TrafficDistributionGroupUserSummary))

    def list_use_cases_pages(input : ListUseCasesRequest) : ::Iterator(ListUseCasesResponse)
      Paginators::ListUseCases.new(self, input)
    end

    define_kwargs_overload(:list_use_cases_pages, ListUseCasesRequest, ::Iterator(ListUseCasesResponse))

    def list_use_cases_each_item(input : ListUseCasesRequest) : ::Iterator(UseCase)
      list_use_cases_pages(input).flat_map do |page|
        page.use_case_summary_list || ::Array(UseCase?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_use_cases_each_item, ListUseCasesRequest, ::Iterator(UseCase))

    def list_user_hierarchy_groups_pages(input : ListUserHierarchyGroupsRequest) : ::Iterator(ListUserHierarchyGroupsResponse)
      Paginators::ListUserHierarchyGroups.new(self, input)
    end

    define_kwargs_overload(:list_user_hierarchy_groups_pages, ListUserHierarchyGroupsRequest, ::Iterator(ListUserHierarchyGroupsResponse))

    def list_user_hierarchy_groups_each_item(input : ListUserHierarchyGroupsRequest) : ::Iterator(HierarchyGroupSummary)
      list_user_hierarchy_groups_pages(input).flat_map do |page|
        page.user_hierarchy_group_summary_list || ::Array(HierarchyGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_user_hierarchy_groups_each_item, ListUserHierarchyGroupsRequest, ::Iterator(HierarchyGroupSummary))

    def list_user_proficiencies_pages(input : ListUserProficienciesRequest) : ::Iterator(ListUserProficienciesResponse)
      Paginators::ListUserProficiencies.new(self, input)
    end

    define_kwargs_overload(:list_user_proficiencies_pages, ListUserProficienciesRequest, ::Iterator(ListUserProficienciesResponse))

    def list_user_proficiencies_each_item(input : ListUserProficienciesRequest) : ::Iterator(UserProficiency)
      list_user_proficiencies_pages(input).flat_map do |page|
        page.user_proficiency_list || ::Array(UserProficiency?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_user_proficiencies_each_item, ListUserProficienciesRequest, ::Iterator(UserProficiency))

    def list_users_pages(input : ListUsersRequest) : ::Iterator(ListUsersResponse)
      Paginators::ListUsers.new(self, input)
    end

    define_kwargs_overload(:list_users_pages, ListUsersRequest, ::Iterator(ListUsersResponse))

    def list_users_each_item(input : ListUsersRequest) : ::Iterator(UserSummary)
      list_users_pages(input).flat_map do |page|
        page.user_summary_list || ::Array(UserSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_users_each_item, ListUsersRequest, ::Iterator(UserSummary))

    def list_views_pages(input : ListViewsRequest) : ::Iterator(ListViewsResponse)
      Paginators::ListViews.new(self, input)
    end

    define_kwargs_overload(:list_views_pages, ListViewsRequest, ::Iterator(ListViewsResponse))

    def list_views_each_item(input : ListViewsRequest) : ::Iterator(ViewSummary)
      list_views_pages(input).flat_map do |page|
        page.views_summary_list || ::Array(ViewSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_views_each_item, ListViewsRequest, ::Iterator(ViewSummary))

    def list_view_versions_pages(input : ListViewVersionsRequest) : ::Iterator(ListViewVersionsResponse)
      Paginators::ListViewVersions.new(self, input)
    end

    define_kwargs_overload(:list_view_versions_pages, ListViewVersionsRequest, ::Iterator(ListViewVersionsResponse))

    def list_view_versions_each_item(input : ListViewVersionsRequest) : ::Iterator(ViewVersionSummary)
      list_view_versions_pages(input).flat_map do |page|
        page.view_version_summary_list || ::Array(ViewVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_view_versions_each_item, ListViewVersionsRequest, ::Iterator(ViewVersionSummary))

    def list_workspace_pages_pages(input : ListWorkspacePagesRequest) : ::Iterator(ListWorkspacePagesResponse)
      Paginators::ListWorkspacePages.new(self, input)
    end

    define_kwargs_overload(:list_workspace_pages_pages, ListWorkspacePagesRequest, ::Iterator(ListWorkspacePagesResponse))

    def list_workspace_pages_each_item(input : ListWorkspacePagesRequest) : ::Iterator(WorkspacePage)
      list_workspace_pages_pages(input).flat_map do |page|
        page.workspace_page_list || ::Array(WorkspacePage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workspace_pages_each_item, ListWorkspacePagesRequest, ::Iterator(WorkspacePage))

    def list_workspaces_pages(input : ListWorkspacesRequest) : ::Iterator(ListWorkspacesResponse)
      Paginators::ListWorkspaces.new(self, input)
    end

    define_kwargs_overload(:list_workspaces_pages, ListWorkspacesRequest, ::Iterator(ListWorkspacesResponse))

    def list_workspaces_each_item(input : ListWorkspacesRequest) : ::Iterator(WorkspaceSummary)
      list_workspaces_pages(input).flat_map do |page|
        page.workspace_summary_list || ::Array(WorkspaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workspaces_each_item, ListWorkspacesRequest, ::Iterator(WorkspaceSummary))

    def search_agent_statuses_pages(input : SearchAgentStatusesRequest) : ::Iterator(SearchAgentStatusesResponse)
      Paginators::SearchAgentStatuses.new(self, input)
    end

    define_kwargs_overload(:search_agent_statuses_pages, SearchAgentStatusesRequest, ::Iterator(SearchAgentStatusesResponse))

    def search_agent_statuses_each_item(input : SearchAgentStatusesRequest) : ::Iterator(AgentStatus)
      search_agent_statuses_pages(input).flat_map do |page|
        page.agent_statuses || ::Array(AgentStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_agent_statuses_each_item, SearchAgentStatusesRequest, ::Iterator(AgentStatus))

    def search_analytics_dashboards_pages(input : SearchAnalyticsDashboardsRequest) : ::Iterator(SearchAnalyticsDashboardsResponse)
      Paginators::SearchAnalyticsDashboards.new(self, input)
    end

    define_kwargs_overload(:search_analytics_dashboards_pages, SearchAnalyticsDashboardsRequest, ::Iterator(SearchAnalyticsDashboardsResponse))

    def search_analytics_dashboards_each_item(input : SearchAnalyticsDashboardsRequest) : ::Iterator(AnalyticsDashboardDefinition)
      search_analytics_dashboards_pages(input).flat_map do |page|
        page.dashboards || ::Array(AnalyticsDashboardDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_analytics_dashboards_each_item, SearchAnalyticsDashboardsRequest, ::Iterator(AnalyticsDashboardDefinition))

    def search_analytics_widgets_pages(input : SearchAnalyticsWidgetsRequest) : ::Iterator(SearchAnalyticsWidgetsResponse)
      Paginators::SearchAnalyticsWidgets.new(self, input)
    end

    define_kwargs_overload(:search_analytics_widgets_pages, SearchAnalyticsWidgetsRequest, ::Iterator(SearchAnalyticsWidgetsResponse))

    def search_analytics_widgets_each_item(input : SearchAnalyticsWidgetsRequest) : ::Iterator(AnalyticsWidgetDefinition)
      search_analytics_widgets_pages(input).flat_map do |page|
        page.widgets || ::Array(AnalyticsWidgetDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_analytics_widgets_each_item, SearchAnalyticsWidgetsRequest, ::Iterator(AnalyticsWidgetDefinition))

    def search_available_phone_numbers_pages(input : SearchAvailablePhoneNumbersRequest) : ::Iterator(SearchAvailablePhoneNumbersResponse)
      Paginators::SearchAvailablePhoneNumbers.new(self, input)
    end

    define_kwargs_overload(:search_available_phone_numbers_pages, SearchAvailablePhoneNumbersRequest, ::Iterator(SearchAvailablePhoneNumbersResponse))

    def search_available_phone_numbers_each_item(input : SearchAvailablePhoneNumbersRequest) : ::Iterator(AvailableNumberSummary)
      search_available_phone_numbers_pages(input).flat_map do |page|
        page.available_numbers_list || ::Array(AvailableNumberSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_available_phone_numbers_each_item, SearchAvailablePhoneNumbersRequest, ::Iterator(AvailableNumberSummary))

    def search_contact_flow_modules_pages(input : SearchContactFlowModulesRequest) : ::Iterator(SearchContactFlowModulesResponse)
      Paginators::SearchContactFlowModules.new(self, input)
    end

    define_kwargs_overload(:search_contact_flow_modules_pages, SearchContactFlowModulesRequest, ::Iterator(SearchContactFlowModulesResponse))

    def search_contact_flow_modules_each_item(input : SearchContactFlowModulesRequest) : ::Iterator(ContactFlowModule)
      search_contact_flow_modules_pages(input).flat_map do |page|
        page.contact_flow_modules || ::Array(ContactFlowModule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_contact_flow_modules_each_item, SearchContactFlowModulesRequest, ::Iterator(ContactFlowModule))

    def search_contact_flows_pages(input : SearchContactFlowsRequest) : ::Iterator(SearchContactFlowsResponse)
      Paginators::SearchContactFlows.new(self, input)
    end

    define_kwargs_overload(:search_contact_flows_pages, SearchContactFlowsRequest, ::Iterator(SearchContactFlowsResponse))

    def search_contact_flows_each_item(input : SearchContactFlowsRequest) : ::Iterator(ContactFlow)
      search_contact_flows_pages(input).flat_map do |page|
        page.contact_flows || ::Array(ContactFlow?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_contact_flows_each_item, SearchContactFlowsRequest, ::Iterator(ContactFlow))

    def search_contacts_pages(input : SearchContactsRequest) : ::Iterator(SearchContactsResponse)
      Paginators::SearchContacts.new(self, input)
    end

    define_kwargs_overload(:search_contacts_pages, SearchContactsRequest, ::Iterator(SearchContactsResponse))

    def search_contacts_each_item(input : SearchContactsRequest) : ::Iterator(ContactSearchSummary)
      search_contacts_pages(input).flat_map do |page|
        page.contacts || ::Array(ContactSearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_contacts_each_item, SearchContactsRequest, ::Iterator(ContactSearchSummary))

    def search_data_tables_pages(input : SearchDataTablesRequest) : ::Iterator(SearchDataTablesResponse)
      Paginators::SearchDataTables.new(self, input)
    end

    define_kwargs_overload(:search_data_tables_pages, SearchDataTablesRequest, ::Iterator(SearchDataTablesResponse))

    def search_data_tables_each_item(input : SearchDataTablesRequest) : ::Iterator(DataTable)
      search_data_tables_pages(input).flat_map do |page|
        page.data_tables || ::Array(DataTable?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_data_tables_each_item, SearchDataTablesRequest, ::Iterator(DataTable))

    def search_hours_of_operation_overrides_pages(input : SearchHoursOfOperationOverridesRequest) : ::Iterator(SearchHoursOfOperationOverridesResponse)
      Paginators::SearchHoursOfOperationOverrides.new(self, input)
    end

    define_kwargs_overload(:search_hours_of_operation_overrides_pages, SearchHoursOfOperationOverridesRequest, ::Iterator(SearchHoursOfOperationOverridesResponse))

    def search_hours_of_operation_overrides_each_item(input : SearchHoursOfOperationOverridesRequest) : ::Iterator(HoursOfOperationOverride)
      search_hours_of_operation_overrides_pages(input).flat_map do |page|
        page.hours_of_operation_overrides || ::Array(HoursOfOperationOverride?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_hours_of_operation_overrides_each_item, SearchHoursOfOperationOverridesRequest, ::Iterator(HoursOfOperationOverride))

    def search_hours_of_operations_pages(input : SearchHoursOfOperationsRequest) : ::Iterator(SearchHoursOfOperationsResponse)
      Paginators::SearchHoursOfOperations.new(self, input)
    end

    define_kwargs_overload(:search_hours_of_operations_pages, SearchHoursOfOperationsRequest, ::Iterator(SearchHoursOfOperationsResponse))

    def search_hours_of_operations_each_item(input : SearchHoursOfOperationsRequest) : ::Iterator(HoursOfOperation)
      search_hours_of_operations_pages(input).flat_map do |page|
        page.hours_of_operations || ::Array(HoursOfOperation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_hours_of_operations_each_item, SearchHoursOfOperationsRequest, ::Iterator(HoursOfOperation))

    def search_metrics_pages(input : SearchMetricsRequest) : ::Iterator(SearchMetricsResponse)
      Paginators::SearchMetrics.new(self, input)
    end

    define_kwargs_overload(:search_metrics_pages, SearchMetricsRequest, ::Iterator(SearchMetricsResponse))

    def search_metrics_each_item(input : SearchMetricsRequest) : ::Iterator(MetricDefinition)
      search_metrics_pages(input).flat_map do |page|
        page.metrics || ::Array(MetricDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_metrics_each_item, SearchMetricsRequest, ::Iterator(MetricDefinition))

    def search_predefined_attributes_pages(input : SearchPredefinedAttributesRequest) : ::Iterator(SearchPredefinedAttributesResponse)
      Paginators::SearchPredefinedAttributes.new(self, input)
    end

    define_kwargs_overload(:search_predefined_attributes_pages, SearchPredefinedAttributesRequest, ::Iterator(SearchPredefinedAttributesResponse))

    def search_predefined_attributes_each_item(input : SearchPredefinedAttributesRequest) : ::Iterator(PredefinedAttribute)
      search_predefined_attributes_pages(input).flat_map do |page|
        page.predefined_attributes || ::Array(PredefinedAttribute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_predefined_attributes_each_item, SearchPredefinedAttributesRequest, ::Iterator(PredefinedAttribute))

    def search_prompts_pages(input : SearchPromptsRequest) : ::Iterator(SearchPromptsResponse)
      Paginators::SearchPrompts.new(self, input)
    end

    define_kwargs_overload(:search_prompts_pages, SearchPromptsRequest, ::Iterator(SearchPromptsResponse))

    def search_prompts_each_item(input : SearchPromptsRequest) : ::Iterator(Prompt)
      search_prompts_pages(input).flat_map do |page|
        page.prompts || ::Array(Prompt?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_prompts_each_item, SearchPromptsRequest, ::Iterator(Prompt))

    def search_queues_pages(input : SearchQueuesRequest) : ::Iterator(SearchQueuesResponse)
      Paginators::SearchQueues.new(self, input)
    end

    define_kwargs_overload(:search_queues_pages, SearchQueuesRequest, ::Iterator(SearchQueuesResponse))

    def search_queues_each_item(input : SearchQueuesRequest) : ::Iterator(Queue)
      search_queues_pages(input).flat_map do |page|
        page.queues || ::Array(Queue?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_queues_each_item, SearchQueuesRequest, ::Iterator(Queue))

    def search_quick_connects_pages(input : SearchQuickConnectsRequest) : ::Iterator(SearchQuickConnectsResponse)
      Paginators::SearchQuickConnects.new(self, input)
    end

    define_kwargs_overload(:search_quick_connects_pages, SearchQuickConnectsRequest, ::Iterator(SearchQuickConnectsResponse))

    def search_quick_connects_each_item(input : SearchQuickConnectsRequest) : ::Iterator(QuickConnect)
      search_quick_connects_pages(input).flat_map do |page|
        page.quick_connects || ::Array(QuickConnect?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_quick_connects_each_item, SearchQuickConnectsRequest, ::Iterator(QuickConnect))

    def search_resource_tags_pages(input : SearchResourceTagsRequest) : ::Iterator(SearchResourceTagsResponse)
      Paginators::SearchResourceTags.new(self, input)
    end

    define_kwargs_overload(:search_resource_tags_pages, SearchResourceTagsRequest, ::Iterator(SearchResourceTagsResponse))

    def search_resource_tags_each_item(input : SearchResourceTagsRequest) : ::Iterator(TagSet)
      search_resource_tags_pages(input).flat_map do |page|
        page.tags || ::Array(TagSet?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_resource_tags_each_item, SearchResourceTagsRequest, ::Iterator(TagSet))

    def search_routing_profiles_pages(input : SearchRoutingProfilesRequest) : ::Iterator(SearchRoutingProfilesResponse)
      Paginators::SearchRoutingProfiles.new(self, input)
    end

    define_kwargs_overload(:search_routing_profiles_pages, SearchRoutingProfilesRequest, ::Iterator(SearchRoutingProfilesResponse))

    def search_routing_profiles_each_item(input : SearchRoutingProfilesRequest) : ::Iterator(RoutingProfile)
      search_routing_profiles_pages(input).flat_map do |page|
        page.routing_profiles || ::Array(RoutingProfile?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_routing_profiles_each_item, SearchRoutingProfilesRequest, ::Iterator(RoutingProfile))

    def search_rules_pages(input : SearchRulesRequest) : ::Iterator(SearchRulesResponse)
      Paginators::SearchRules.new(self, input)
    end

    define_kwargs_overload(:search_rules_pages, SearchRulesRequest, ::Iterator(SearchRulesResponse))

    def search_rules_each_item(input : SearchRulesRequest) : ::Iterator(RuleSearchSummary)
      search_rules_pages(input).flat_map do |page|
        page.rules || ::Array(RuleSearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_rules_each_item, SearchRulesRequest, ::Iterator(RuleSearchSummary))

    def search_security_profiles_pages(input : SearchSecurityProfilesRequest) : ::Iterator(SearchSecurityProfilesResponse)
      Paginators::SearchSecurityProfiles.new(self, input)
    end

    define_kwargs_overload(:search_security_profiles_pages, SearchSecurityProfilesRequest, ::Iterator(SearchSecurityProfilesResponse))

    def search_security_profiles_each_item(input : SearchSecurityProfilesRequest) : ::Iterator(SecurityProfileSearchSummary)
      search_security_profiles_pages(input).flat_map do |page|
        page.security_profiles || ::Array(SecurityProfileSearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_security_profiles_each_item, SearchSecurityProfilesRequest, ::Iterator(SecurityProfileSearchSummary))

    def search_test_cases_pages(input : SearchTestCasesRequest) : ::Iterator(SearchTestCasesResponse)
      Paginators::SearchTestCases.new(self, input)
    end

    define_kwargs_overload(:search_test_cases_pages, SearchTestCasesRequest, ::Iterator(SearchTestCasesResponse))

    def search_test_cases_each_item(input : SearchTestCasesRequest) : ::Iterator(TestCase)
      search_test_cases_pages(input).flat_map do |page|
        page.test_cases || ::Array(TestCase?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_test_cases_each_item, SearchTestCasesRequest, ::Iterator(TestCase))

    def search_user_hierarchy_groups_pages(input : SearchUserHierarchyGroupsRequest) : ::Iterator(SearchUserHierarchyGroupsResponse)
      Paginators::SearchUserHierarchyGroups.new(self, input)
    end

    define_kwargs_overload(:search_user_hierarchy_groups_pages, SearchUserHierarchyGroupsRequest, ::Iterator(SearchUserHierarchyGroupsResponse))

    def search_user_hierarchy_groups_each_item(input : SearchUserHierarchyGroupsRequest) : ::Iterator(HierarchyGroup)
      search_user_hierarchy_groups_pages(input).flat_map do |page|
        page.user_hierarchy_groups || ::Array(HierarchyGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_user_hierarchy_groups_each_item, SearchUserHierarchyGroupsRequest, ::Iterator(HierarchyGroup))

    def search_users_pages(input : SearchUsersRequest) : ::Iterator(SearchUsersResponse)
      Paginators::SearchUsers.new(self, input)
    end

    define_kwargs_overload(:search_users_pages, SearchUsersRequest, ::Iterator(SearchUsersResponse))

    def search_users_each_item(input : SearchUsersRequest) : ::Iterator(UserSearchSummary)
      search_users_pages(input).flat_map do |page|
        page.users || ::Array(UserSearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_users_each_item, SearchUsersRequest, ::Iterator(UserSearchSummary))

    def search_views_pages(input : SearchViewsRequest) : ::Iterator(SearchViewsResponse)
      Paginators::SearchViews.new(self, input)
    end

    define_kwargs_overload(:search_views_pages, SearchViewsRequest, ::Iterator(SearchViewsResponse))

    def search_views_each_item(input : SearchViewsRequest) : ::Iterator(View)
      search_views_pages(input).flat_map do |page|
        page.views || ::Array(View?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_views_each_item, SearchViewsRequest, ::Iterator(View))

    def search_vocabularies_pages(input : SearchVocabulariesRequest) : ::Iterator(SearchVocabulariesResponse)
      Paginators::SearchVocabularies.new(self, input)
    end

    define_kwargs_overload(:search_vocabularies_pages, SearchVocabulariesRequest, ::Iterator(SearchVocabulariesResponse))

    def search_vocabularies_each_item(input : SearchVocabulariesRequest) : ::Iterator(VocabularySummary)
      search_vocabularies_pages(input).flat_map do |page|
        page.vocabulary_summary_list || ::Array(VocabularySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_vocabularies_each_item, SearchVocabulariesRequest, ::Iterator(VocabularySummary))

    def search_workspace_associations_pages(input : SearchWorkspaceAssociationsRequest) : ::Iterator(SearchWorkspaceAssociationsResponse)
      Paginators::SearchWorkspaceAssociations.new(self, input)
    end

    define_kwargs_overload(:search_workspace_associations_pages, SearchWorkspaceAssociationsRequest, ::Iterator(SearchWorkspaceAssociationsResponse))

    def search_workspace_associations_each_item(input : SearchWorkspaceAssociationsRequest) : ::Iterator(WorkspaceAssociationSearchSummary)
      search_workspace_associations_pages(input).flat_map do |page|
        page.workspace_associations || ::Array(WorkspaceAssociationSearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_workspace_associations_each_item, SearchWorkspaceAssociationsRequest, ::Iterator(WorkspaceAssociationSearchSummary))

    def search_workspaces_pages(input : SearchWorkspacesRequest) : ::Iterator(SearchWorkspacesResponse)
      Paginators::SearchWorkspaces.new(self, input)
    end

    define_kwargs_overload(:search_workspaces_pages, SearchWorkspacesRequest, ::Iterator(SearchWorkspacesResponse))

    def search_workspaces_each_item(input : SearchWorkspacesRequest) : ::Iterator(WorkspaceSearchSummary)
      search_workspaces_pages(input).flat_map do |page|
        page.workspaces || ::Array(WorkspaceSearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_workspaces_each_item, SearchWorkspacesRequest, ::Iterator(WorkspaceSearchSummary))
    OPERATIONS = {
      {name: :activate_evaluation_form, input: ActivateEvaluationFormRequest, output: ActivateEvaluationFormResponse, kind: :request},
      {name: :associate_analytics_data_set, input: AssociateAnalyticsDataSetRequest, output: AssociateAnalyticsDataSetResponse, kind: :request},
      {name: :associate_approved_origin, input: AssociateApprovedOriginRequest, output: Nil, kind: :request},
      {name: :associate_bot, input: AssociateBotRequest, output: Nil, kind: :request},
      {name: :associate_contact_with_user, input: AssociateContactWithUserRequest, output: AssociateContactWithUserResponse, kind: :request},
      {name: :associate_default_vocabulary, input: AssociateDefaultVocabularyRequest, output: AssociateDefaultVocabularyResponse, kind: :request},
      {name: :associate_email_address_alias, input: AssociateEmailAddressAliasRequest, output: AssociateEmailAddressAliasResponse, kind: :request},
      {name: :associate_flow, input: AssociateFlowRequest, output: AssociateFlowResponse, kind: :request},
      {name: :associate_hours_of_operations, input: AssociateHoursOfOperationsRequest, output: Nil, kind: :request},
      {name: :associate_instance_storage_config, input: AssociateInstanceStorageConfigRequest, output: AssociateInstanceStorageConfigResponse, kind: :request},
      {name: :associate_lambda_function, input: AssociateLambdaFunctionRequest, output: Nil, kind: :request},
      {name: :associate_lex_bot, input: AssociateLexBotRequest, output: Nil, kind: :request},
      {name: :associate_phone_number_contact_flow, input: AssociatePhoneNumberContactFlowRequest, output: Nil, kind: :request},
      {name: :associate_queue_email_addresses, input: AssociateQueueEmailAddressesRequest, output: Nil, kind: :request},
      {name: :associate_queue_quick_connects, input: AssociateQueueQuickConnectsRequest, output: Nil, kind: :request},
      {name: :associate_routing_profile_queues, input: AssociateRoutingProfileQueuesRequest, output: Nil, kind: :request},
      {name: :associate_security_key, input: AssociateSecurityKeyRequest, output: AssociateSecurityKeyResponse, kind: :request},
      {name: :associate_security_profiles, input: AssociateSecurityProfilesRequest, output: Nil, kind: :request},
      {name: :associate_traffic_distribution_group_user, input: AssociateTrafficDistributionGroupUserRequest, output: AssociateTrafficDistributionGroupUserResponse, kind: :request},
      {name: :associate_user_proficiencies, input: AssociateUserProficienciesRequest, output: Nil, kind: :request},
      {name: :associate_workspace, input: AssociateWorkspaceRequest, output: AssociateWorkspaceResponse, kind: :request},
      {name: :batch_associate_analytics_data_set, input: BatchAssociateAnalyticsDataSetRequest, output: BatchAssociateAnalyticsDataSetResponse, kind: :request},
      {name: :batch_create_data_table_value, input: BatchCreateDataTableValueRequest, output: BatchCreateDataTableValueResponse, kind: :request},
      {name: :batch_delete_data_table_value, input: BatchDeleteDataTableValueRequest, output: BatchDeleteDataTableValueResponse, kind: :request},
      {name: :batch_describe_data_table_value, input: BatchDescribeDataTableValueRequest, output: BatchDescribeDataTableValueResponse, kind: :request},
      {name: :batch_disassociate_analytics_data_set, input: BatchDisassociateAnalyticsDataSetRequest, output: BatchDisassociateAnalyticsDataSetResponse, kind: :request},
      {name: :batch_get_attached_file_metadata, input: BatchGetAttachedFileMetadataRequest, output: BatchGetAttachedFileMetadataResponse, kind: :request},
      {name: :batch_get_flow_association, input: BatchGetFlowAssociationRequest, output: BatchGetFlowAssociationResponse, kind: :request},
      {name: :batch_put_contact, input: BatchPutContactRequest, output: BatchPutContactResponse, kind: :request},
      {name: :batch_update_data_table_value, input: BatchUpdateDataTableValueRequest, output: BatchUpdateDataTableValueResponse, kind: :request},
      {name: :claim_phone_number, input: ClaimPhoneNumberRequest, output: ClaimPhoneNumberResponse, kind: :request},
      {name: :complete_attached_file_upload, input: CompleteAttachedFileUploadRequest, output: CompleteAttachedFileUploadResponse, kind: :request},
      {name: :create_agent_status, input: CreateAgentStatusRequest, output: CreateAgentStatusResponse, kind: :request},
      {name: :create_analytics_dashboard, input: CreateAnalyticsDashboardRequest, output: CreateAnalyticsDashboardResponse, kind: :request},
      {name: :create_analytics_widget, input: CreateAnalyticsWidgetRequest, output: CreateAnalyticsWidgetResponse, kind: :request},
      {name: :create_attached_file, input: CreateAttachedFileRequest, output: CreateAttachedFileResponse, kind: :request},
      {name: :create_auth_code, input: CreateAuthCodeRequest, output: CreateAuthCodeResponse, kind: :request},
      {name: :create_contact, input: CreateContactRequest, output: CreateContactResponse, kind: :request},
      {name: :create_contact_flow, input: CreateContactFlowRequest, output: CreateContactFlowResponse, kind: :request},
      {name: :create_contact_flow_alias, input: CreateContactFlowAliasRequest, output: CreateContactFlowAliasResponse, kind: :request},
      {name: :create_contact_flow_module, input: CreateContactFlowModuleRequest, output: CreateContactFlowModuleResponse, kind: :request},
      {name: :create_contact_flow_module_alias, input: CreateContactFlowModuleAliasRequest, output: CreateContactFlowModuleAliasResponse, kind: :request},
      {name: :create_contact_flow_module_version, input: CreateContactFlowModuleVersionRequest, output: CreateContactFlowModuleVersionResponse, kind: :request},
      {name: :create_contact_flow_version, input: CreateContactFlowVersionRequest, output: CreateContactFlowVersionResponse, kind: :request},
      {name: :create_data_table, input: CreateDataTableRequest, output: CreateDataTableResponse, kind: :request},
      {name: :create_data_table_attribute, input: CreateDataTableAttributeRequest, output: CreateDataTableAttributeResponse, kind: :request},
      {name: :create_email_address, input: CreateEmailAddressRequest, output: CreateEmailAddressResponse, kind: :request},
      {name: :create_evaluation_form, input: CreateEvaluationFormRequest, output: CreateEvaluationFormResponse, kind: :request},
      {name: :create_extraction_definition, input: CreateExtractionDefinitionRequest, output: CreateExtractionDefinitionResponse, kind: :request},
      {name: :create_hours_of_operation, input: CreateHoursOfOperationRequest, output: CreateHoursOfOperationResponse, kind: :request},
      {name: :create_hours_of_operation_override, input: CreateHoursOfOperationOverrideRequest, output: CreateHoursOfOperationOverrideResponse, kind: :request},
      {name: :create_instance, input: CreateInstanceRequest, output: CreateInstanceResponse, kind: :request},
      {name: :create_integration_association, input: CreateIntegrationAssociationRequest, output: CreateIntegrationAssociationResponse, kind: :request},
      {name: :create_metric, input: CreateMetricRequest, output: CreateMetricResponse, kind: :request},
      {name: :create_notification, input: CreateNotificationRequest, output: CreateNotificationResponse, kind: :request},
      {name: :create_participant, input: CreateParticipantRequest, output: CreateParticipantResponse, kind: :request},
      {name: :create_persistent_contact_association, input: CreatePersistentContactAssociationRequest, output: CreatePersistentContactAssociationResponse, kind: :request},
      {name: :create_predefined_attribute, input: CreatePredefinedAttributeRequest, output: Nil, kind: :request},
      {name: :create_prompt, input: CreatePromptRequest, output: CreatePromptResponse, kind: :request},
      {name: :create_push_notification_registration, input: CreatePushNotificationRegistrationRequest, output: CreatePushNotificationRegistrationResponse, kind: :request},
      {name: :create_queue, input: CreateQueueRequest, output: CreateQueueResponse, kind: :request},
      {name: :create_quick_connect, input: CreateQuickConnectRequest, output: CreateQuickConnectResponse, kind: :request},
      {name: :create_routing_profile, input: CreateRoutingProfileRequest, output: CreateRoutingProfileResponse, kind: :request},
      {name: :create_rule, input: CreateRuleRequest, output: CreateRuleResponse, kind: :request},
      {name: :create_security_profile, input: CreateSecurityProfileRequest, output: CreateSecurityProfileResponse, kind: :request},
      {name: :create_task_template, input: CreateTaskTemplateRequest, output: CreateTaskTemplateResponse, kind: :request},
      {name: :create_test_case, input: CreateTestCaseRequest, output: CreateTestCaseResponse, kind: :request},
      {name: :create_traffic_distribution_group, input: CreateTrafficDistributionGroupRequest, output: CreateTrafficDistributionGroupResponse, kind: :request},
      {name: :create_use_case, input: CreateUseCaseRequest, output: CreateUseCaseResponse, kind: :request},
      {name: :create_user, input: CreateUserRequest, output: CreateUserResponse, kind: :request},
      {name: :create_user_hierarchy_group, input: CreateUserHierarchyGroupRequest, output: CreateUserHierarchyGroupResponse, kind: :request},
      {name: :create_view, input: CreateViewRequest, output: CreateViewResponse, kind: :request},
      {name: :create_view_version, input: CreateViewVersionRequest, output: CreateViewVersionResponse, kind: :request},
      {name: :create_vocabulary, input: CreateVocabularyRequest, output: CreateVocabularyResponse, kind: :request},
      {name: :create_workspace, input: CreateWorkspaceRequest, output: CreateWorkspaceResponse, kind: :request},
      {name: :create_workspace_page, input: CreateWorkspacePageRequest, output: CreateWorkspacePageResponse, kind: :request},
      {name: :deactivate_evaluation_form, input: DeactivateEvaluationFormRequest, output: DeactivateEvaluationFormResponse, kind: :request},
      {name: :delete_all_entity_sessions, input: DeleteAllEntitySessionsRequest, output: DeleteAllEntitySessionsResponse, kind: :request},
      {name: :delete_analytics_dashboard, input: DeleteAnalyticsDashboardRequest, output: DeleteAnalyticsDashboardResponse, kind: :request},
      {name: :delete_analytics_widget, input: DeleteAnalyticsWidgetRequest, output: DeleteAnalyticsWidgetResponse, kind: :request},
      {name: :delete_attached_file, input: DeleteAttachedFileRequest, output: DeleteAttachedFileResponse, kind: :request},
      {name: :delete_contact_data, input: DeleteContactDataRequest, output: DeleteContactDataResponse, kind: :request},
      {name: :delete_contact_evaluation, input: DeleteContactEvaluationRequest, output: Nil, kind: :request},
      {name: :delete_contact_flow, input: DeleteContactFlowRequest, output: DeleteContactFlowResponse, kind: :request},
      {name: :delete_contact_flow_alias, input: DeleteContactFlowAliasRequest, output: DeleteContactFlowAliasResponse, kind: :request},
      {name: :delete_contact_flow_module, input: DeleteContactFlowModuleRequest, output: DeleteContactFlowModuleResponse, kind: :request},
      {name: :delete_contact_flow_module_alias, input: DeleteContactFlowModuleAliasRequest, output: DeleteContactFlowModuleAliasResponse, kind: :request},
      {name: :delete_contact_flow_module_version, input: DeleteContactFlowModuleVersionRequest, output: DeleteContactFlowModuleVersionResponse, kind: :request},
      {name: :delete_contact_flow_version, input: DeleteContactFlowVersionRequest, output: DeleteContactFlowVersionResponse, kind: :request},
      {name: :delete_data_table, input: DeleteDataTableRequest, output: DeleteDataTableResponse, kind: :request},
      {name: :delete_data_table_attribute, input: DeleteDataTableAttributeRequest, output: DeleteDataTableAttributeResponse, kind: :request},
      {name: :delete_email_address, input: DeleteEmailAddressRequest, output: DeleteEmailAddressResponse, kind: :request},
      {name: :delete_evaluation_form, input: DeleteEvaluationFormRequest, output: Nil, kind: :request},
      {name: :delete_extraction_definition, input: DeleteExtractionDefinitionRequest, output: DeleteExtractionDefinitionResponse, kind: :request},
      {name: :delete_hours_of_operation, input: DeleteHoursOfOperationRequest, output: Nil, kind: :request},
      {name: :delete_hours_of_operation_override, input: DeleteHoursOfOperationOverrideRequest, output: Nil, kind: :request},
      {name: :delete_instance, input: DeleteInstanceRequest, output: Nil, kind: :request},
      {name: :delete_integration_association, input: DeleteIntegrationAssociationRequest, output: Nil, kind: :request},
      {name: :delete_metric, input: DeleteMetricRequest, output: DeleteMetricResponse, kind: :request},
      {name: :delete_notification, input: DeleteNotificationRequest, output: DeleteNotificationResponse, kind: :request},
      {name: :delete_predefined_attribute, input: DeletePredefinedAttributeRequest, output: Nil, kind: :request},
      {name: :delete_prompt, input: DeletePromptRequest, output: Nil, kind: :request},
      {name: :delete_push_notification_registration, input: DeletePushNotificationRegistrationRequest, output: DeletePushNotificationRegistrationResponse, kind: :request},
      {name: :delete_queue, input: DeleteQueueRequest, output: Nil, kind: :request},
      {name: :delete_quick_connect, input: DeleteQuickConnectRequest, output: Nil, kind: :request},
      {name: :delete_routing_profile, input: DeleteRoutingProfileRequest, output: Nil, kind: :request},
      {name: :delete_rule, input: DeleteRuleRequest, output: Nil, kind: :request},
      {name: :delete_security_profile, input: DeleteSecurityProfileRequest, output: Nil, kind: :request},
      {name: :delete_session, input: DeleteSessionRequest, output: DeleteSessionResponse, kind: :request},
      {name: :delete_task_template, input: DeleteTaskTemplateRequest, output: DeleteTaskTemplateResponse, kind: :request},
      {name: :delete_test_case, input: DeleteTestCaseRequest, output: DeleteTestCaseResponse, kind: :request},
      {name: :delete_traffic_distribution_group, input: DeleteTrafficDistributionGroupRequest, output: DeleteTrafficDistributionGroupResponse, kind: :request},
      {name: :delete_use_case, input: DeleteUseCaseRequest, output: Nil, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: Nil, kind: :request},
      {name: :delete_user_hierarchy_group, input: DeleteUserHierarchyGroupRequest, output: Nil, kind: :request},
      {name: :delete_view, input: DeleteViewRequest, output: DeleteViewResponse, kind: :request},
      {name: :delete_view_version, input: DeleteViewVersionRequest, output: DeleteViewVersionResponse, kind: :request},
      {name: :delete_vocabulary, input: DeleteVocabularyRequest, output: DeleteVocabularyResponse, kind: :request},
      {name: :delete_workspace, input: DeleteWorkspaceRequest, output: DeleteWorkspaceResponse, kind: :request},
      {name: :delete_workspace_media, input: DeleteWorkspaceMediaRequest, output: DeleteWorkspaceMediaResponse, kind: :request},
      {name: :delete_workspace_page, input: DeleteWorkspacePageRequest, output: DeleteWorkspacePageResponse, kind: :request},
      {name: :describe_agent_status, input: DescribeAgentStatusRequest, output: DescribeAgentStatusResponse, kind: :request},
      {name: :describe_analytics_dashboard, input: DescribeAnalyticsDashboardRequest, output: DescribeAnalyticsDashboardResponse, kind: :request},
      {name: :describe_analytics_widget, input: DescribeAnalyticsWidgetRequest, output: DescribeAnalyticsWidgetResponse, kind: :request},
      {name: :describe_attached_files_configuration, input: DescribeAttachedFilesConfigurationRequest, output: DescribeAttachedFilesConfigurationResponse, kind: :request},
      {name: :describe_authentication_profile, input: DescribeAuthenticationProfileRequest, output: DescribeAuthenticationProfileResponse, kind: :request},
      {name: :describe_contact, input: DescribeContactRequest, output: DescribeContactResponse, kind: :request},
      {name: :describe_contact_evaluation, input: DescribeContactEvaluationRequest, output: DescribeContactEvaluationResponse, kind: :request},
      {name: :describe_contact_flow, input: DescribeContactFlowRequest, output: DescribeContactFlowResponse, kind: :request},
      {name: :describe_contact_flow_alias, input: DescribeContactFlowAliasRequest, output: DescribeContactFlowAliasResponse, kind: :request},
      {name: :describe_contact_flow_module, input: DescribeContactFlowModuleRequest, output: DescribeContactFlowModuleResponse, kind: :request},
      {name: :describe_contact_flow_module_alias, input: DescribeContactFlowModuleAliasRequest, output: DescribeContactFlowModuleAliasResponse, kind: :request},
      {name: :describe_data_table, input: DescribeDataTableRequest, output: DescribeDataTableResponse, kind: :request},
      {name: :describe_data_table_attribute, input: DescribeDataTableAttributeRequest, output: DescribeDataTableAttributeResponse, kind: :request},
      {name: :describe_email_address, input: DescribeEmailAddressRequest, output: DescribeEmailAddressResponse, kind: :request},
      {name: :describe_evaluation_form, input: DescribeEvaluationFormRequest, output: DescribeEvaluationFormResponse, kind: :request},
      {name: :describe_extraction_definition, input: DescribeExtractionDefinitionRequest, output: DescribeExtractionDefinitionResponse, kind: :request},
      {name: :describe_hours_of_operation, input: DescribeHoursOfOperationRequest, output: DescribeHoursOfOperationResponse, kind: :request},
      {name: :describe_hours_of_operation_override, input: DescribeHoursOfOperationOverrideRequest, output: DescribeHoursOfOperationOverrideResponse, kind: :request},
      {name: :describe_instance, input: DescribeInstanceRequest, output: DescribeInstanceResponse, kind: :request},
      {name: :describe_instance_attribute, input: DescribeInstanceAttributeRequest, output: DescribeInstanceAttributeResponse, kind: :request},
      {name: :describe_instance_storage_config, input: DescribeInstanceStorageConfigRequest, output: DescribeInstanceStorageConfigResponse, kind: :request},
      {name: :describe_metric, input: DescribeMetricRequest, output: DescribeMetricResponse, kind: :request},
      {name: :describe_notification, input: DescribeNotificationRequest, output: DescribeNotificationResponse, kind: :request},
      {name: :describe_phone_number, input: DescribePhoneNumberRequest, output: DescribePhoneNumberResponse, kind: :request},
      {name: :describe_predefined_attribute, input: DescribePredefinedAttributeRequest, output: DescribePredefinedAttributeResponse, kind: :request},
      {name: :describe_prompt, input: DescribePromptRequest, output: DescribePromptResponse, kind: :request},
      {name: :describe_queue, input: DescribeQueueRequest, output: DescribeQueueResponse, kind: :request},
      {name: :describe_quick_connect, input: DescribeQuickConnectRequest, output: DescribeQuickConnectResponse, kind: :request},
      {name: :describe_routing_profile, input: DescribeRoutingProfileRequest, output: DescribeRoutingProfileResponse, kind: :request},
      {name: :describe_rule, input: DescribeRuleRequest, output: DescribeRuleResponse, kind: :request},
      {name: :describe_security_profile, input: DescribeSecurityProfileRequest, output: DescribeSecurityProfileResponse, kind: :request},
      {name: :describe_test_case, input: DescribeTestCaseRequest, output: DescribeTestCaseResponse, kind: :request},
      {name: :describe_traffic_distribution_group, input: DescribeTrafficDistributionGroupRequest, output: DescribeTrafficDistributionGroupResponse, kind: :request},
      {name: :describe_user, input: DescribeUserRequest, output: DescribeUserResponse, kind: :request},
      {name: :describe_user_hierarchy_group, input: DescribeUserHierarchyGroupRequest, output: DescribeUserHierarchyGroupResponse, kind: :request},
      {name: :describe_user_hierarchy_structure, input: DescribeUserHierarchyStructureRequest, output: DescribeUserHierarchyStructureResponse, kind: :request},
      {name: :describe_view, input: DescribeViewRequest, output: DescribeViewResponse, kind: :request},
      {name: :describe_vocabulary, input: DescribeVocabularyRequest, output: DescribeVocabularyResponse, kind: :request},
      {name: :describe_workspace, input: DescribeWorkspaceRequest, output: DescribeWorkspaceResponse, kind: :request},
      {name: :disassociate_analytics_data_set, input: DisassociateAnalyticsDataSetRequest, output: Nil, kind: :request},
      {name: :disassociate_approved_origin, input: DisassociateApprovedOriginRequest, output: Nil, kind: :request},
      {name: :disassociate_bot, input: DisassociateBotRequest, output: Nil, kind: :request},
      {name: :disassociate_email_address_alias, input: DisassociateEmailAddressAliasRequest, output: DisassociateEmailAddressAliasResponse, kind: :request},
      {name: :disassociate_flow, input: DisassociateFlowRequest, output: DisassociateFlowResponse, kind: :request},
      {name: :disassociate_hours_of_operations, input: DisassociateHoursOfOperationsRequest, output: Nil, kind: :request},
      {name: :disassociate_instance_storage_config, input: DisassociateInstanceStorageConfigRequest, output: Nil, kind: :request},
      {name: :disassociate_lambda_function, input: DisassociateLambdaFunctionRequest, output: Nil, kind: :request},
      {name: :disassociate_lex_bot, input: DisassociateLexBotRequest, output: Nil, kind: :request},
      {name: :disassociate_phone_number_contact_flow, input: DisassociatePhoneNumberContactFlowRequest, output: Nil, kind: :request},
      {name: :disassociate_queue_email_addresses, input: DisassociateQueueEmailAddressesRequest, output: Nil, kind: :request},
      {name: :disassociate_queue_quick_connects, input: DisassociateQueueQuickConnectsRequest, output: Nil, kind: :request},
      {name: :disassociate_routing_profile_queues, input: DisassociateRoutingProfileQueuesRequest, output: Nil, kind: :request},
      {name: :disassociate_security_key, input: DisassociateSecurityKeyRequest, output: Nil, kind: :request},
      {name: :disassociate_security_profiles, input: DisassociateSecurityProfilesRequest, output: Nil, kind: :request},
      {name: :disassociate_traffic_distribution_group_user, input: DisassociateTrafficDistributionGroupUserRequest, output: DisassociateTrafficDistributionGroupUserResponse, kind: :request},
      {name: :disassociate_user_proficiencies, input: DisassociateUserProficienciesRequest, output: Nil, kind: :request},
      {name: :disassociate_workspace, input: DisassociateWorkspaceRequest, output: DisassociateWorkspaceResponse, kind: :request},
      {name: :dismiss_user_contact, input: DismissUserContactRequest, output: DismissUserContactResponse, kind: :request},
      {name: :evaluate_data_table_values, input: EvaluateDataTableValuesRequest, output: EvaluateDataTableValuesResponse, kind: :request},
      {name: :get_attached_file, input: GetAttachedFileRequest, output: GetAttachedFileResponse, kind: :request},
      {name: :get_contact_attributes, input: GetContactAttributesRequest, output: GetContactAttributesResponse, kind: :request},
      {name: :get_contact_metrics, input: GetContactMetricsRequest, output: GetContactMetricsResponse, kind: :request},
      {name: :get_cross_region_routing, input: GetCrossRegionRoutingRequest, output: GetCrossRegionRoutingResponse, kind: :request},
      {name: :get_current_metric_data, input: GetCurrentMetricDataRequest, output: GetCurrentMetricDataResponse, kind: :request},
      {name: :get_current_user_data, input: GetCurrentUserDataRequest, output: GetCurrentUserDataResponse, kind: :request},
      {name: :get_effective_hours_of_operations, input: GetEffectiveHoursOfOperationsRequest, output: GetEffectiveHoursOfOperationsResponse, kind: :request},
      {name: :get_evaluation_form_validation, input: GetEvaluationFormValidationRequest, output: GetEvaluationFormValidationResponse, kind: :request},
      {name: :get_federation_token, input: GetFederationTokenRequest, output: GetFederationTokenResponse, kind: :request},
      {name: :get_flow_association, input: GetFlowAssociationRequest, output: GetFlowAssociationResponse, kind: :request},
      {name: :get_metric_data, input: GetMetricDataRequest, output: GetMetricDataResponse, kind: :request},
      {name: :get_metric_data_v2, input: GetMetricDataV2Request, output: GetMetricDataV2Response, kind: :request},
      {name: :get_prompt_file, input: GetPromptFileRequest, output: GetPromptFileResponse, kind: :request},
      {name: :get_task_template, input: GetTaskTemplateRequest, output: GetTaskTemplateResponse, kind: :request},
      {name: :get_test_case_execution_summary, input: GetTestCaseExecutionSummaryRequest, output: GetTestCaseExecutionSummaryResponse, kind: :request},
      {name: :get_traffic_distribution, input: GetTrafficDistributionRequest, output: GetTrafficDistributionResponse, kind: :request},
      {name: :import_phone_number, input: ImportPhoneNumberRequest, output: ImportPhoneNumberResponse, kind: :request},
      {name: :import_workspace_media, input: ImportWorkspaceMediaRequest, output: ImportWorkspaceMediaResponse, kind: :request},
      {name: :list_agent_statuses, input: ListAgentStatusRequest, output: ListAgentStatusResponse, kind: :request},
      {name: :list_analytics_dashboards, input: ListAnalyticsDashboardsRequest, output: ListAnalyticsDashboardsResponse, kind: :request},
      {name: :list_analytics_data_associations, input: ListAnalyticsDataAssociationsRequest, output: ListAnalyticsDataAssociationsResponse, kind: :request},
      {name: :list_analytics_data_lake_data_sets, input: ListAnalyticsDataLakeDataSetsRequest, output: ListAnalyticsDataLakeDataSetsResponse, kind: :request},
      {name: :list_analytics_widgets, input: ListAnalyticsWidgetsRequest, output: ListAnalyticsWidgetsResponse, kind: :request},
      {name: :list_approved_origins, input: ListApprovedOriginsRequest, output: ListApprovedOriginsResponse, kind: :request},
      {name: :list_associated_contacts, input: ListAssociatedContactsRequest, output: ListAssociatedContactsResponse, kind: :request},
      {name: :list_attached_files_configurations, input: ListAttachedFilesConfigurationsRequest, output: ListAttachedFilesConfigurationsResponse, kind: :request},
      {name: :list_authentication_profiles, input: ListAuthenticationProfilesRequest, output: ListAuthenticationProfilesResponse, kind: :request},
      {name: :list_bots, input: ListBotsRequest, output: ListBotsResponse, kind: :request},
      {name: :list_child_hours_of_operations, input: ListChildHoursOfOperationsRequest, output: ListChildHoursOfOperationsResponse, kind: :request},
      {name: :list_contact_evaluations, input: ListContactEvaluationsRequest, output: ListContactEvaluationsResponse, kind: :request},
      {name: :list_contact_flow_aliases, input: ListContactFlowAliasesRequest, output: ListContactFlowAliasesResponse, kind: :request},
      {name: :list_contact_flow_module_aliases, input: ListContactFlowModuleAliasesRequest, output: ListContactFlowModuleAliasesResponse, kind: :request},
      {name: :list_contact_flow_modules, input: ListContactFlowModulesRequest, output: ListContactFlowModulesResponse, kind: :request},
      {name: :list_contact_flow_module_versions, input: ListContactFlowModuleVersionsRequest, output: ListContactFlowModuleVersionsResponse, kind: :request},
      {name: :list_contact_flows, input: ListContactFlowsRequest, output: ListContactFlowsResponse, kind: :request},
      {name: :list_contact_flow_versions, input: ListContactFlowVersionsRequest, output: ListContactFlowVersionsResponse, kind: :request},
      {name: :list_contact_references, input: ListContactReferencesRequest, output: ListContactReferencesResponse, kind: :request},
      {name: :list_data_table_attributes, input: ListDataTableAttributesRequest, output: ListDataTableAttributesResponse, kind: :request},
      {name: :list_data_table_primary_values, input: ListDataTablePrimaryValuesRequest, output: ListDataTablePrimaryValuesResponse, kind: :request},
      {name: :list_data_tables, input: ListDataTablesRequest, output: ListDataTablesResponse, kind: :request},
      {name: :list_data_table_values, input: ListDataTableValuesRequest, output: ListDataTableValuesResponse, kind: :request},
      {name: :list_default_vocabularies, input: ListDefaultVocabulariesRequest, output: ListDefaultVocabulariesResponse, kind: :request},
      {name: :list_entity_security_profiles, input: ListEntitySecurityProfilesRequest, output: ListEntitySecurityProfilesResponse, kind: :request},
      {name: :list_evaluation_form_ai_versions, input: ListEvaluationFormAIVersionsRequest, output: ListEvaluationFormAIVersionsResponse, kind: :request},
      {name: :list_evaluation_forms, input: ListEvaluationFormsRequest, output: ListEvaluationFormsResponse, kind: :request},
      {name: :list_evaluation_form_versions, input: ListEvaluationFormVersionsRequest, output: ListEvaluationFormVersionsResponse, kind: :request},
      {name: :list_extraction_definitions, input: ListExtractionDefinitionsRequest, output: ListExtractionDefinitionsResponse, kind: :request},
      {name: :list_flow_associations, input: ListFlowAssociationsRequest, output: ListFlowAssociationsResponse, kind: :request},
      {name: :list_hours_of_operation_overrides, input: ListHoursOfOperationOverridesRequest, output: ListHoursOfOperationOverridesResponse, kind: :request},
      {name: :list_hours_of_operations, input: ListHoursOfOperationsRequest, output: ListHoursOfOperationsResponse, kind: :request},
      {name: :list_instance_attributes, input: ListInstanceAttributesRequest, output: ListInstanceAttributesResponse, kind: :request},
      {name: :list_instances, input: ListInstancesRequest, output: ListInstancesResponse, kind: :request},
      {name: :list_instance_storage_configs, input: ListInstanceStorageConfigsRequest, output: ListInstanceStorageConfigsResponse, kind: :request},
      {name: :list_integration_associations, input: ListIntegrationAssociationsRequest, output: ListIntegrationAssociationsResponse, kind: :request},
      {name: :list_lambda_functions, input: ListLambdaFunctionsRequest, output: ListLambdaFunctionsResponse, kind: :request},
      {name: :list_lex_bots, input: ListLexBotsRequest, output: ListLexBotsResponse, kind: :request},
      {name: :list_metrics, input: ListMetricsRequest, output: ListMetricsResponse, kind: :request},
      {name: :list_notifications, input: ListNotificationsRequest, output: ListNotificationsResponse, kind: :request},
      {name: :list_phone_numbers, input: ListPhoneNumbersRequest, output: ListPhoneNumbersResponse, kind: :request},
      {name: :list_phone_numbers_v2, input: ListPhoneNumbersV2Request, output: ListPhoneNumbersV2Response, kind: :request},
      {name: :list_predefined_attributes, input: ListPredefinedAttributesRequest, output: ListPredefinedAttributesResponse, kind: :request},
      {name: :list_prompts, input: ListPromptsRequest, output: ListPromptsResponse, kind: :request},
      {name: :list_queue_email_addresses, input: ListQueueEmailAddressesRequest, output: ListQueueEmailAddressesResponse, kind: :request},
      {name: :list_queue_quick_connects, input: ListQueueQuickConnectsRequest, output: ListQueueQuickConnectsResponse, kind: :request},
      {name: :list_queues, input: ListQueuesRequest, output: ListQueuesResponse, kind: :request},
      {name: :list_quick_connects, input: ListQuickConnectsRequest, output: ListQuickConnectsResponse, kind: :request},
      {name: :list_realtime_contact_analysis_segments_v2, input: ListRealtimeContactAnalysisSegmentsV2Request, output: ListRealtimeContactAnalysisSegmentsV2Response, kind: :request},
      {name: :list_replication_findings, input: ListReplicationFindingsRequest, output: ListReplicationFindingsResponse, kind: :request},
      {name: :list_routing_profile_manual_assignment_queues, input: ListRoutingProfileManualAssignmentQueuesRequest, output: ListRoutingProfileManualAssignmentQueuesResponse, kind: :request},
      {name: :list_routing_profile_queues, input: ListRoutingProfileQueuesRequest, output: ListRoutingProfileQueuesResponse, kind: :request},
      {name: :list_routing_profiles, input: ListRoutingProfilesRequest, output: ListRoutingProfilesResponse, kind: :request},
      {name: :list_rules, input: ListRulesRequest, output: ListRulesResponse, kind: :request},
      {name: :list_security_keys, input: ListSecurityKeysRequest, output: ListSecurityKeysResponse, kind: :request},
      {name: :list_security_profile_ai_agents, input: ListSecurityProfileAIAgentsRequest, output: ListSecurityProfileAIAgentsResponse, kind: :request},
      {name: :list_security_profile_applications, input: ListSecurityProfileApplicationsRequest, output: ListSecurityProfileApplicationsResponse, kind: :request},
      {name: :list_security_profile_flow_modules, input: ListSecurityProfileFlowModulesRequest, output: ListSecurityProfileFlowModulesResponse, kind: :request},
      {name: :list_security_profile_permissions, input: ListSecurityProfilePermissionsRequest, output: ListSecurityProfilePermissionsResponse, kind: :request},
      {name: :list_security_profiles, input: ListSecurityProfilesRequest, output: ListSecurityProfilesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_task_templates, input: ListTaskTemplatesRequest, output: ListTaskTemplatesResponse, kind: :request},
      {name: :list_test_case_execution_records, input: ListTestCaseExecutionRecordsRequest, output: ListTestCaseExecutionRecordsResponse, kind: :request},
      {name: :list_test_case_executions, input: ListTestCaseExecutionsRequest, output: ListTestCaseExecutionsResponse, kind: :request},
      {name: :list_test_cases, input: ListTestCasesRequest, output: ListTestCasesResponse, kind: :request},
      {name: :list_traffic_distribution_groups, input: ListTrafficDistributionGroupsRequest, output: ListTrafficDistributionGroupsResponse, kind: :request},
      {name: :list_traffic_distribution_group_users, input: ListTrafficDistributionGroupUsersRequest, output: ListTrafficDistributionGroupUsersResponse, kind: :request},
      {name: :list_use_cases, input: ListUseCasesRequest, output: ListUseCasesResponse, kind: :request},
      {name: :list_user_hierarchy_groups, input: ListUserHierarchyGroupsRequest, output: ListUserHierarchyGroupsResponse, kind: :request},
      {name: :list_user_notifications, input: ListUserNotificationsRequest, output: ListUserNotificationsResponse, kind: :request},
      {name: :list_user_proficiencies, input: ListUserProficienciesRequest, output: ListUserProficienciesResponse, kind: :request},
      {name: :list_users, input: ListUsersRequest, output: ListUsersResponse, kind: :request},
      {name: :list_views, input: ListViewsRequest, output: ListViewsResponse, kind: :request},
      {name: :list_view_versions, input: ListViewVersionsRequest, output: ListViewVersionsResponse, kind: :request},
      {name: :list_workspace_media, input: ListWorkspaceMediaRequest, output: ListWorkspaceMediaResponse, kind: :request},
      {name: :list_workspace_pages, input: ListWorkspacePagesRequest, output: ListWorkspacePagesResponse, kind: :request},
      {name: :list_workspaces, input: ListWorkspacesRequest, output: ListWorkspacesResponse, kind: :request},
      {name: :monitor_contact, input: MonitorContactRequest, output: MonitorContactResponse, kind: :request},
      {name: :pause_contact, input: PauseContactRequest, output: PauseContactResponse, kind: :request},
      {name: :put_user_status, input: PutUserStatusRequest, output: PutUserStatusResponse, kind: :request},
      {name: :release_phone_number, input: ReleasePhoneNumberRequest, output: Nil, kind: :request},
      {name: :replicate_instance, input: ReplicateInstanceRequest, output: ReplicateInstanceResponse, kind: :request},
      {name: :resume_contact, input: ResumeContactRequest, output: ResumeContactResponse, kind: :request},
      {name: :resume_contact_recording, input: ResumeContactRecordingRequest, output: ResumeContactRecordingResponse, kind: :request},
      {name: :search_agent_statuses, input: SearchAgentStatusesRequest, output: SearchAgentStatusesResponse, kind: :request},
      {name: :search_analytics_dashboards, input: SearchAnalyticsDashboardsRequest, output: SearchAnalyticsDashboardsResponse, kind: :request},
      {name: :search_analytics_widgets, input: SearchAnalyticsWidgetsRequest, output: SearchAnalyticsWidgetsResponse, kind: :request},
      {name: :search_available_phone_numbers, input: SearchAvailablePhoneNumbersRequest, output: SearchAvailablePhoneNumbersResponse, kind: :request},
      {name: :search_contact_evaluations, input: SearchContactEvaluationsRequest, output: SearchContactEvaluationsResponse, kind: :request},
      {name: :search_contact_flow_modules, input: SearchContactFlowModulesRequest, output: SearchContactFlowModulesResponse, kind: :request},
      {name: :search_contact_flows, input: SearchContactFlowsRequest, output: SearchContactFlowsResponse, kind: :request},
      {name: :search_contacts, input: SearchContactsRequest, output: SearchContactsResponse, kind: :request},
      {name: :search_data_tables, input: SearchDataTablesRequest, output: SearchDataTablesResponse, kind: :request},
      {name: :search_email_addresses, input: SearchEmailAddressesRequest, output: SearchEmailAddressesResponse, kind: :request},
      {name: :search_evaluation_forms, input: SearchEvaluationFormsRequest, output: SearchEvaluationFormsResponse, kind: :request},
      {name: :search_hours_of_operation_overrides, input: SearchHoursOfOperationOverridesRequest, output: SearchHoursOfOperationOverridesResponse, kind: :request},
      {name: :search_hours_of_operations, input: SearchHoursOfOperationsRequest, output: SearchHoursOfOperationsResponse, kind: :request},
      {name: :search_metrics, input: SearchMetricsRequest, output: SearchMetricsResponse, kind: :request},
      {name: :search_notifications, input: SearchNotificationsRequest, output: SearchNotificationsResponse, kind: :request},
      {name: :search_predefined_attributes, input: SearchPredefinedAttributesRequest, output: SearchPredefinedAttributesResponse, kind: :request},
      {name: :search_prompts, input: SearchPromptsRequest, output: SearchPromptsResponse, kind: :request},
      {name: :search_queues, input: SearchQueuesRequest, output: SearchQueuesResponse, kind: :request},
      {name: :search_quick_connects, input: SearchQuickConnectsRequest, output: SearchQuickConnectsResponse, kind: :request},
      {name: :search_resource_tags, input: SearchResourceTagsRequest, output: SearchResourceTagsResponse, kind: :request},
      {name: :search_routing_profiles, input: SearchRoutingProfilesRequest, output: SearchRoutingProfilesResponse, kind: :request},
      {name: :search_rules, input: SearchRulesRequest, output: SearchRulesResponse, kind: :request},
      {name: :search_security_profiles, input: SearchSecurityProfilesRequest, output: SearchSecurityProfilesResponse, kind: :request},
      {name: :search_test_cases, input: SearchTestCasesRequest, output: SearchTestCasesResponse, kind: :request},
      {name: :search_user_hierarchy_groups, input: SearchUserHierarchyGroupsRequest, output: SearchUserHierarchyGroupsResponse, kind: :request},
      {name: :search_users, input: SearchUsersRequest, output: SearchUsersResponse, kind: :request},
      {name: :search_views, input: SearchViewsRequest, output: SearchViewsResponse, kind: :request},
      {name: :search_vocabularies, input: SearchVocabulariesRequest, output: SearchVocabulariesResponse, kind: :request},
      {name: :search_workspace_associations, input: SearchWorkspaceAssociationsRequest, output: SearchWorkspaceAssociationsResponse, kind: :request},
      {name: :search_workspaces, input: SearchWorkspacesRequest, output: SearchWorkspacesResponse, kind: :request},
      {name: :send_chat_integration_event, input: SendChatIntegrationEventRequest, output: SendChatIntegrationEventResponse, kind: :request},
      {name: :send_outbound_email, input: SendOutboundEmailRequest, output: SendOutboundEmailResponse, kind: :request},
      {name: :send_outbound_web_notification, input: SendOutboundWebNotificationRequest, output: SendOutboundWebNotificationResponse, kind: :request},
      {name: :start_assistant_contact, input: StartAssistantContactRequest, output: StartAssistantContactResponse, kind: :request},
      {name: :start_attached_file_upload, input: StartAttachedFileUploadRequest, output: StartAttachedFileUploadResponse, kind: :request},
      {name: :start_chat_contact, input: StartChatContactRequest, output: StartChatContactResponse, kind: :request},
      {name: :start_contact_conversational_analytics_job, input: StartContactConversationalAnalyticsJobRequest, output: StartContactConversationalAnalyticsJobResponse, kind: :request},
      {name: :start_contact_evaluation, input: StartContactEvaluationRequest, output: StartContactEvaluationResponse, kind: :request},
      {name: :start_contact_media_processing, input: StartContactMediaProcessingRequest, output: StartContactMediaProcessingResponse, kind: :request},
      {name: :start_contact_recording, input: StartContactRecordingRequest, output: StartContactRecordingResponse, kind: :request},
      {name: :start_contact_streaming, input: StartContactStreamingRequest, output: StartContactStreamingResponse, kind: :request},
      {name: :start_email_contact, input: StartEmailContactRequest, output: StartEmailContactResponse, kind: :request},
      {name: :start_evaluation_form_validation, input: StartEvaluationFormValidationRequest, output: StartEvaluationFormValidationResponse, kind: :request},
      {name: :start_outbound_chat_contact, input: StartOutboundChatContactRequest, output: StartOutboundChatContactResponse, kind: :request},
      {name: :start_outbound_email_contact, input: StartOutboundEmailContactRequest, output: StartOutboundEmailContactResponse, kind: :request},
      {name: :start_outbound_voice_contact, input: StartOutboundVoiceContactRequest, output: StartOutboundVoiceContactResponse, kind: :request},
      {name: :start_screen_sharing, input: StartScreenSharingRequest, output: StartScreenSharingResponse, kind: :request},
      {name: :start_task_contact, input: StartTaskContactRequest, output: StartTaskContactResponse, kind: :request},
      {name: :start_test_case_execution, input: StartTestCaseExecutionRequest, output: StartTestCaseExecutionResponse, kind: :request},
      {name: :start_web_rtc_contact, input: StartWebRTCContactRequest, output: StartWebRTCContactResponse, kind: :request},
      {name: :stop_contact, input: StopContactRequest, output: StopContactResponse, kind: :request},
      {name: :stop_contact_media_processing, input: StopContactMediaProcessingRequest, output: StopContactMediaProcessingResponse, kind: :request},
      {name: :stop_contact_recording, input: StopContactRecordingRequest, output: StopContactRecordingResponse, kind: :request},
      {name: :stop_contact_streaming, input: StopContactStreamingRequest, output: StopContactStreamingResponse, kind: :request},
      {name: :stop_test_case_execution, input: StopTestCaseExecutionRequest, output: StopTestCaseExecutionResponse, kind: :request},
      {name: :submit_contact_evaluation, input: SubmitContactEvaluationRequest, output: SubmitContactEvaluationResponse, kind: :request},
      {name: :suspend_contact_recording, input: SuspendContactRecordingRequest, output: SuspendContactRecordingResponse, kind: :request},
      {name: :tag_contact, input: TagContactRequest, output: TagContactResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :transfer_contact, input: TransferContactRequest, output: TransferContactResponse, kind: :request},
      {name: :untag_contact, input: UntagContactRequest, output: UntagContactResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_agent_status, input: UpdateAgentStatusRequest, output: Nil, kind: :request},
      {name: :update_analytics_dashboard_content, input: UpdateAnalyticsDashboardContentRequest, output: UpdateAnalyticsDashboardContentResponse, kind: :request},
      {name: :update_analytics_dashboard_metadata, input: UpdateAnalyticsDashboardMetadataRequest, output: UpdateAnalyticsDashboardMetadataResponse, kind: :request},
      {name: :update_analytics_widget_content, input: UpdateAnalyticsWidgetContentRequest, output: UpdateAnalyticsWidgetContentResponse, kind: :request},
      {name: :update_analytics_widget_metadata, input: UpdateAnalyticsWidgetMetadataRequest, output: UpdateAnalyticsWidgetMetadataResponse, kind: :request},
      {name: :update_attached_files_configuration, input: UpdateAttachedFilesConfigurationRequest, output: UpdateAttachedFilesConfigurationResponse, kind: :request},
      {name: :update_authentication_profile, input: UpdateAuthenticationProfileRequest, output: Nil, kind: :request},
      {name: :update_contact, input: UpdateContactRequest, output: UpdateContactResponse, kind: :request},
      {name: :update_contact_attributes, input: UpdateContactAttributesRequest, output: UpdateContactAttributesResponse, kind: :request},
      {name: :update_contact_evaluation, input: UpdateContactEvaluationRequest, output: UpdateContactEvaluationResponse, kind: :request},
      {name: :update_contact_flow_alias, input: UpdateContactFlowAliasRequest, output: UpdateContactFlowAliasResponse, kind: :request},
      {name: :update_contact_flow_content, input: UpdateContactFlowContentRequest, output: UpdateContactFlowContentResponse, kind: :request},
      {name: :update_contact_flow_metadata, input: UpdateContactFlowMetadataRequest, output: UpdateContactFlowMetadataResponse, kind: :request},
      {name: :update_contact_flow_module_alias, input: UpdateContactFlowModuleAliasRequest, output: UpdateContactFlowModuleAliasResponse, kind: :request},
      {name: :update_contact_flow_module_content, input: UpdateContactFlowModuleContentRequest, output: UpdateContactFlowModuleContentResponse, kind: :request},
      {name: :update_contact_flow_module_metadata, input: UpdateContactFlowModuleMetadataRequest, output: UpdateContactFlowModuleMetadataResponse, kind: :request},
      {name: :update_contact_flow_name, input: UpdateContactFlowNameRequest, output: UpdateContactFlowNameResponse, kind: :request},
      {name: :update_contact_routing_data, input: UpdateContactRoutingDataRequest, output: UpdateContactRoutingDataResponse, kind: :request},
      {name: :update_contact_schedule, input: UpdateContactScheduleRequest, output: UpdateContactScheduleResponse, kind: :request},
      {name: :update_contact_task_template, input: UpdateContactTaskTemplateRequest, output: UpdateContactTaskTemplateResponse, kind: :request},
      {name: :update_cross_region_routing, input: UpdateCrossRegionRoutingRequest, output: UpdateCrossRegionRoutingResponse, kind: :request},
      {name: :update_data_table_attribute, input: UpdateDataTableAttributeRequest, output: UpdateDataTableAttributeResponse, kind: :request},
      {name: :update_data_table_metadata, input: UpdateDataTableMetadataRequest, output: UpdateDataTableMetadataResponse, kind: :request},
      {name: :update_data_table_primary_values, input: UpdateDataTablePrimaryValuesRequest, output: UpdateDataTablePrimaryValuesResponse, kind: :request},
      {name: :update_email_address_metadata, input: UpdateEmailAddressMetadataRequest, output: UpdateEmailAddressMetadataResponse, kind: :request},
      {name: :update_evaluation_form, input: UpdateEvaluationFormRequest, output: UpdateEvaluationFormResponse, kind: :request},
      {name: :update_extraction_definition, input: UpdateExtractionDefinitionRequest, output: UpdateExtractionDefinitionResponse, kind: :request},
      {name: :update_hours_of_operation, input: UpdateHoursOfOperationRequest, output: Nil, kind: :request},
      {name: :update_hours_of_operation_override, input: UpdateHoursOfOperationOverrideRequest, output: Nil, kind: :request},
      {name: :update_instance_attribute, input: UpdateInstanceAttributeRequest, output: Nil, kind: :request},
      {name: :update_instance_storage_config, input: UpdateInstanceStorageConfigRequest, output: Nil, kind: :request},
      {name: :update_metric_content, input: UpdateMetricContentRequest, output: UpdateMetricContentResponse, kind: :request},
      {name: :update_metric_metadata, input: UpdateMetricMetadataRequest, output: UpdateMetricMetadataResponse, kind: :request},
      {name: :update_notification_content, input: UpdateNotificationContentRequest, output: UpdateNotificationContentResponse, kind: :request},
      {name: :update_outbound_email_contact_message, input: UpdateOutboundEmailContactMessageRequest, output: UpdateOutboundEmailContactMessageResponse, kind: :request},
      {name: :update_participant_authentication, input: UpdateParticipantAuthenticationRequest, output: UpdateParticipantAuthenticationResponse, kind: :request},
      {name: :update_participant_role_config, input: UpdateParticipantRoleConfigRequest, output: UpdateParticipantRoleConfigResponse, kind: :request},
      {name: :update_phone_number, input: UpdatePhoneNumberRequest, output: UpdatePhoneNumberResponse, kind: :request},
      {name: :update_phone_number_metadata, input: UpdatePhoneNumberMetadataRequest, output: Nil, kind: :request},
      {name: :update_predefined_attribute, input: UpdatePredefinedAttributeRequest, output: Nil, kind: :request},
      {name: :update_prompt, input: UpdatePromptRequest, output: UpdatePromptResponse, kind: :request},
      {name: :update_queue_hours_of_operation, input: UpdateQueueHoursOfOperationRequest, output: Nil, kind: :request},
      {name: :update_queue_max_contacts, input: UpdateQueueMaxContactsRequest, output: Nil, kind: :request},
      {name: :update_queue_name, input: UpdateQueueNameRequest, output: Nil, kind: :request},
      {name: :update_queue_outbound_caller_config, input: UpdateQueueOutboundCallerConfigRequest, output: Nil, kind: :request},
      {name: :update_queue_outbound_email_config, input: UpdateQueueOutboundEmailConfigRequest, output: Nil, kind: :request},
      {name: :update_queue_status, input: UpdateQueueStatusRequest, output: Nil, kind: :request},
      {name: :update_quick_connect_config, input: UpdateQuickConnectConfigRequest, output: Nil, kind: :request},
      {name: :update_quick_connect_name, input: UpdateQuickConnectNameRequest, output: Nil, kind: :request},
      {name: :update_routing_profile_agent_availability_timer, input: UpdateRoutingProfileAgentAvailabilityTimerRequest, output: Nil, kind: :request},
      {name: :update_routing_profile_concurrency, input: UpdateRoutingProfileConcurrencyRequest, output: Nil, kind: :request},
      {name: :update_routing_profile_default_outbound_queue, input: UpdateRoutingProfileDefaultOutboundQueueRequest, output: Nil, kind: :request},
      {name: :update_routing_profile_name, input: UpdateRoutingProfileNameRequest, output: Nil, kind: :request},
      {name: :update_routing_profile_queues, input: UpdateRoutingProfileQueuesRequest, output: Nil, kind: :request},
      {name: :update_rule, input: UpdateRuleRequest, output: Nil, kind: :request},
      {name: :update_security_profile, input: UpdateSecurityProfileRequest, output: Nil, kind: :request},
      {name: :update_task_template, input: UpdateTaskTemplateRequest, output: UpdateTaskTemplateResponse, kind: :request},
      {name: :update_test_case, input: UpdateTestCaseRequest, output: UpdateTestCaseResponse, kind: :request},
      {name: :update_traffic_distribution, input: UpdateTrafficDistributionRequest, output: UpdateTrafficDistributionResponse, kind: :request},
      {name: :update_user_config, input: UpdateUserConfigRequest, output: Nil, kind: :request},
      {name: :update_user_hierarchy, input: UpdateUserHierarchyRequest, output: Nil, kind: :request},
      {name: :update_user_hierarchy_group_name, input: UpdateUserHierarchyGroupNameRequest, output: Nil, kind: :request},
      {name: :update_user_hierarchy_structure, input: UpdateUserHierarchyStructureRequest, output: Nil, kind: :request},
      {name: :update_user_identity_info, input: UpdateUserIdentityInfoRequest, output: Nil, kind: :request},
      {name: :update_user_notification_status, input: UpdateUserNotificationStatusRequest, output: UpdateUserNotificationStatusResponse, kind: :request},
      {name: :update_user_phone_config, input: UpdateUserPhoneConfigRequest, output: Nil, kind: :request},
      {name: :update_user_proficiencies, input: UpdateUserProficienciesRequest, output: Nil, kind: :request},
      {name: :update_user_routing_profile, input: UpdateUserRoutingProfileRequest, output: Nil, kind: :request},
      {name: :update_user_security_profiles, input: UpdateUserSecurityProfilesRequest, output: Nil, kind: :request},
      {name: :update_view_content, input: UpdateViewContentRequest, output: UpdateViewContentResponse, kind: :request},
      {name: :update_view_metadata, input: UpdateViewMetadataRequest, output: UpdateViewMetadataResponse, kind: :request},
      {name: :update_workspace_metadata, input: UpdateWorkspaceMetadataRequest, output: UpdateWorkspaceMetadataResponse, kind: :request},
      {name: :update_workspace_page, input: UpdateWorkspacePageRequest, output: UpdateWorkspacePageResponse, kind: :request},
      {name: :update_workspace_theme, input: UpdateWorkspaceThemeRequest, output: UpdateWorkspaceThemeResponse, kind: :request},
      {name: :update_workspace_visibility, input: UpdateWorkspaceVisibilityRequest, output: UpdateWorkspaceVisibilityResponse, kind: :request},
    }
  end
end
