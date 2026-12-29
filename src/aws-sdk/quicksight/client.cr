require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::QuickSight
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("quicksight", config, sdk_id: "QuickSight")
    end

    # Creates new reviewed answers for a Q Topic.
    rest_operation batch_create_topic_reviewed_answer, "BatchCreateTopicReviewedAnswer", ::AWS::QuickSight::BatchCreateTopicReviewedAnswerRequest, ::AWS::QuickSight::BatchCreateTopicReviewedAnswerResponse, "POST", "/accounts/{AwsAccountId}/topics/{TopicId}/batch-create-reviewed-answers", path_shape: "BatchCreateTopicReviewedAnswerRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes one or more knowledge bases.
    rest_operation batch_delete_knowledge_base, "BatchDeleteKnowledgeBase", ::AWS::QuickSight::BatchDeleteKnowledgeBaseRequest, ::AWS::QuickSight::BatchDeleteKnowledgeBaseResponse, "POST", "/v1/accounts/{AwsAccountId}/knowledge-bases/batch-delete", path_shape: "BatchDeleteKnowledgeBaseRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, PreconditionNotMetException, ThrottlingException]

    # Removes a governance policy from multiple Amazon Quick Sight
    # principals in a single request. A principal that doesn't have the
    # policy is reported as a success.
    #
    # Each entry succeeds or fails independently. Check the `Errors` list in
    # the response for entries that failed.
    rest_operation batch_delete_policy_assignment_by_policy, "BatchDeletePolicyAssignmentByPolicy", ::AWS::QuickSight::BatchDeletePolicyAssignmentByPolicyRequest, ::AWS::QuickSight::BatchDeletePolicyAssignmentByPolicyResponse, "POST", "/governance-policy-mgmt/accounts/{AccountId}/policy-assignments/batch-delete", path_shape: "BatchDeletePolicyAssignmentByPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes reviewed answers for Q Topic.
    rest_operation batch_delete_topic_reviewed_answer, "BatchDeleteTopicReviewedAnswer", ::AWS::QuickSight::BatchDeleteTopicReviewedAnswerRequest, ::AWS::QuickSight::BatchDeleteTopicReviewedAnswerResponse, "POST", "/accounts/{AwsAccountId}/topics/{TopicId}/batch-delete-reviewed-answers", path_shape: "BatchDeleteTopicReviewedAnswerRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes the effective resource limits for one or more Amazon Quick
    # Sight users, including the limits that apply to each user based on
    # their profile assignments.
    rest_operation batch_describe_user_limits, "BatchDescribeUserLimits", ::AWS::QuickSight::BatchDescribeUserLimitsRequest, ::AWS::QuickSight::BatchDescribeUserLimitsResponse, "POST", "/governance/limits/accounts/{accountId}/user-limits", path_shape: "BatchDescribeUserLimitsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ThrottlingException]

    # Assigns a governance policy to multiple Amazon Quick Sight principals
    # in a single request. If a principal already has a policy of the same
    # type, this operation replaces it.
    #
    # Each entry succeeds or fails independently. Check the `Errors` list in
    # the response for entries that failed.
    rest_operation batch_put_policy_assignment_by_policy, "BatchPutPolicyAssignmentByPolicy", ::AWS::QuickSight::BatchPutPolicyAssignmentByPolicyRequest, ::AWS::QuickSight::BatchPutPolicyAssignmentByPolicyResponse, "POST", "/governance-policy-mgmt/accounts/{AccountId}/policy-assignments/batch-put", path_shape: "BatchPutPolicyAssignmentByPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Cancels an ongoing ingestion of data into SPICE.
    rest_operation cancel_ingestion, "CancelIngestion", ::AWS::QuickSight::CancelIngestionRequest, ::AWS::QuickSight::CancelIngestionResponse, "DELETE", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/ingestions/{IngestionId}", path_shape: "CancelIngestionRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates an access control application in an Amazon Quick Sight
    # account. You use an access control application to define how an
    # external client signs in to Quick Sight with OAuth 2.0.
    #
    # To connect a client to Quick Sight through an inbound connector,
    # associate the access control application with the connector by using
    # the `UpdateInboundConnectorApplicationAssociations` operation.
    rest_operation create_access_control_application, "CreateAccessControlApplication", ::AWS::QuickSight::CreateAccessControlApplicationRequest, ::AWS::QuickSight::CreateAccessControlApplicationResponse, "POST", "/accounts/{AwsAccountId}/access-control-applications", path_shape: "CreateAccessControlApplicationRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates a client secret for an access control application. An access
    # control application can have up to two client secrets, so that you can
    # rotate a secret without downtime.
    #
    # Provide the Amazon Web Services Secrets Manager (Secrets Manager)
    # secret ARN for each Region where the client secret, issued by your
    # identity provider (IdP), is stored.
    rest_operation create_access_control_application_secret, "CreateAccessControlApplicationSecret", ::AWS::QuickSight::CreateAccessControlApplicationSecretRequest, ::AWS::QuickSight::CreateAccessControlApplicationSecretResponse, "POST", "/accounts/{AwsAccountId}/access-control-applications/{ApplicationId}/client-secrets", path_shape: "CreateAccessControlApplicationSecretRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates Amazon Quick Sight customizations. Currently, you can add a
    # custom default theme by using the `CreateAccountCustomization` or
    # `UpdateAccountCustomization` API operation. To further customize
    # Amazon Quick Sight by removing Amazon Quick Sight sample assets and
    # videos for all new users, see [Customizing Quick
    # Sight](https://docs.aws.amazon.com/quicksight/latest/user/customizing-quicksight.html)
    # in the *Amazon Quick Sight User Guide.*
    #
    # You can create customizations for your Amazon Web Services account or,
    # if you specify a namespace, for a Quick Sight namespace instead.
    # Customizations that apply to a namespace always override
    # customizations that apply to an Amazon Web Services account. To find
    # out which customizations apply, use the `DescribeAccountCustomization`
    # API operation.
    #
    # Before you use the `CreateAccountCustomization` API operation to add a
    # theme as the namespace default, make sure that you first share the
    # theme with the namespace. If you don't share it with the namespace,
    # the theme isn't visible to your users even if you make it the default
    # theme. To check if the theme is shared, view the current permissions
    # by using the `DescribeThemePermissions` API operation. To share the
    # theme, grant permissions by using the `UpdateThemePermissions` API
    # operation.
    rest_operation create_account_customization, "CreateAccountCustomization", ::AWS::QuickSight::CreateAccountCustomizationRequest, ::AWS::QuickSight::CreateAccountCustomizationResponse, "POST", "/accounts/{AwsAccountId}/customizations", path_shape: "CreateAccountCustomizationRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Creates an Amazon Quick Sight account, or subscribes to Amazon Quick
    # Sight Q.
    #
    # The Amazon Web Services Region for the account is derived from what is
    # configured in the CLI or SDK.
    #
    # Before you use this operation, make sure that you can connect to an
    # existing Amazon Web Services account. If you don't have an Amazon Web
    # Services account, see [Sign up for Amazon Web
    # Services](https://docs.aws.amazon.com/quicksight/latest/user/setting-up-aws-sign-up.html)
    # in the *Amazon Quick Sight User Guide*. The person who signs up for
    # Amazon Quick Sight needs to have the correct Identity and Access
    # Management (IAM) permissions. For more information, see [IAM Policy
    # Examples for Amazon Quick
    # Sight](https://docs.aws.amazon.com/quicksight/latest/user/iam-policy-examples.html)
    # in the *Amazon Quick Sight User Guide*.
    #
    # If your IAM policy includes both the `Subscribe` and
    # `CreateAccountSubscription` actions, make sure that both actions are
    # set to `Allow`. If either action is set to `Deny`, the `Deny` action
    # prevails and your API call fails.
    #
    # You can't pass an existing IAM role to access other Amazon Web
    # Services services using this API operation. To pass your existing IAM
    # role to Amazon Quick Sight, see [Passing IAM roles to Amazon Quick
    # Sight](https://docs.aws.amazon.com/quicksight/latest/user/security_iam_service-with-iam.html#security-create-iam-role)
    # in the *Amazon Quick Sight User Guide*.
    #
    # You can't set default resource access on the new account from the
    # Amazon Quick Sight API. Instead, add default resource access from the
    # Amazon Quick Sight console. For more information about setting default
    # resource access to Amazon Web Services services, see [Setting default
    # resource access to Amazon Web Services
    # services](https://docs.aws.amazon.com/quicksight/latest/user/scoping-policies-defaults.html)
    # in the *Amazon Quick Sight User Guide*.
    rest_operation create_account_subscription, "CreateAccountSubscription", ::AWS::QuickSight::CreateAccountSubscriptionRequest, ::AWS::QuickSight::CreateAccountSubscriptionResponse, "POST", "/account/{AwsAccountId}", path_shape: "CreateAccountSubscriptionRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceExistsException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Creates an action connector that enables Amazon Quick Sight to connect
    # to external services and perform actions. 	 Action connectors support
    # various authentication methods and can be configured with specific
    # actions from supported connector types 	 like Amazon S3, Salesforce,
    # JIRA.
    rest_operation create_action_connector, "CreateActionConnector", ::AWS::QuickSight::CreateActionConnectorRequest, ::AWS::QuickSight::CreateActionConnectorResponse, "POST", "/accounts/{AwsAccountId}/action-connectors", path_shape: "CreateActionConnectorRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ThrottlingException]

    # Creates an agent in Amazon QuickSight.
    rest_operation create_agent, "CreateAgent", ::AWS::QuickSight::CreateAgentRequest, ::AWS::QuickSight::CreateAgentResponse, "POST", "/accounts/{AwsAccountId}/agents", path_shape: "CreateAgentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceExistsException, ThrottlingException]

    # Creates an analysis in Amazon Quick Sight. Analyses can be created
    # either from a template or from an `AnalysisDefinition`.
    rest_operation create_analysis, "CreateAnalysis", ::AWS::QuickSight::CreateAnalysisRequest, ::AWS::QuickSight::CreateAnalysisResponse, "POST", "/accounts/{AwsAccountId}/analyses/{AnalysisId}", path_shape: "CreateAnalysisRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Creates an approval policy in Quick Sight.
    rest_operation create_approval_policy, "CreateApprovalPolicy", ::AWS::QuickSight::CreateApprovalPolicyRequest, ::AWS::QuickSight::CreateApprovalPolicyResponse, "POST", "/governance/approvalworkflows/policies",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates an Quick Sight brand.
    rest_operation create_brand, "CreateBrand", ::AWS::QuickSight::CreateBrandRequest, ::AWS::QuickSight::CreateBrandResponse, "POST", "/accounts/{AwsAccountId}/brands/{BrandId}", path_shape: "CreateBrandRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidRequestException, LimitExceededException, ThrottlingException]

    # Creates a custom permissions profile.
    rest_operation create_custom_permissions, "CreateCustomPermissions", ::AWS::QuickSight::CreateCustomPermissionsRequest, ::AWS::QuickSight::CreateCustomPermissionsResponse, "POST", "/accounts/{AwsAccountId}/custom-permissions", path_shape: "CreateCustomPermissionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceExistsException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Creates a dashboard from either a template or directly with a
    # `DashboardDefinition`. To first create a template, see the
    # `CreateTemplate` API operation.
    #
    # A dashboard is an entity in Amazon Quick Sight that identifies Amazon
    # Quick Sight reports, created from analyses. You can share Amazon Quick
    # Sight dashboards. With the right permissions, you can create scheduled
    # email reports from them. If you have the correct permissions, you can
    # create a dashboard from a template that exists in a different Amazon
    # Web Services account.
    rest_operation create_dashboard, "CreateDashboard", ::AWS::QuickSight::CreateDashboardRequest, ::AWS::QuickSight::CreateDashboardResponse, "POST", "/accounts/{AwsAccountId}/dashboards/{DashboardId}", path_shape: "CreateDashboardRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Creates a dataset.
    rest_operation create_data_set, "CreateDataSet", ::AWS::QuickSight::CreateDataSetRequest, ::AWS::QuickSight::CreateDataSetResponse, "POST", "/accounts/{AwsAccountId}/data-sets", path_shape: "CreateDataSetRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidDataSetParameterValueException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Creates a data source.
    rest_operation create_data_source, "CreateDataSource", ::AWS::QuickSight::CreateDataSourceRequest, ::AWS::QuickSight::CreateDataSourceResponse, "POST", "/accounts/{AwsAccountId}/data-sources", path_shape: "CreateDataSourceRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, CustomerManagedKeyUnavailableException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates a data loss prevention (DLP) setting configuration for an
    # Amazon Web Services account. A DLP setting defines the DLP provider,
    # the enforcement behavior, and the Quick capabilities that the setting
    # applies to.
    rest_operation create_dlp_setting, "CreateDlpSetting", ::AWS::QuickSight::CreateDlpSettingRequest, ::AWS::QuickSight::CreateDlpSettingResponse, "POST", "/accounts/{AwsAccountId}/data-loss-prevention/settings/{DlpSettingId}", path_shape: "CreateDlpSettingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceExistsException, ThrottlingException]

    # Creates a new flow in the specified Amazon Web Services account.
    # Creates both a DRAFT and PUBLISHED (auto-published) version.
    #
    # This operation is idempotent. Supply a `ClientToken` to safely retry
    # without creating duplicate resources.
    rest_operation create_flow, "CreateFlow", ::AWS::QuickSight::CreateFlowRequest, ::AWS::QuickSight::CreateFlowResponse, "POST", "/accounts/{AwsAccountId}/flows", path_shape: "CreateFlowRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Creates an empty shared folder.
    rest_operation create_folder, "CreateFolder", ::AWS::QuickSight::CreateFolderRequest, ::AWS::QuickSight::CreateFolderResponse, "POST", "/accounts/{AwsAccountId}/folders/{FolderId}", path_shape: "CreateFolderRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Adds an asset, such as a dashboard, analysis, or dataset into a
    # folder.
    rest_operation create_folder_membership, "CreateFolderMembership", ::AWS::QuickSight::CreateFolderMembershipRequest, ::AWS::QuickSight::CreateFolderMembershipResponse, "PUT", "/accounts/{AwsAccountId}/folders/{FolderId}/members/{MemberType}/{MemberId}", path_shape: "CreateFolderMembershipRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Use the `CreateGroup` operation to create a group in Quick Sight. You
    # can create up to 10,000 groups in a namespace. If you want to create
    # more than 10,000 groups in a namespace, contact Amazon Web Services
    # Support.
    #
    # The permissions resource is
    # 					`arn:aws:quicksight:::group/default/`.
    #
    # The response is a group object.
    rest_operation create_group, "CreateGroup", ::AWS::QuickSight::CreateGroupRequest, ::AWS::QuickSight::CreateGroupResponse, "POST", "/accounts/{AwsAccountId}/namespaces/{Namespace}/groups", path_shape: "CreateGroupRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceExistsException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Adds an Amazon Quick Sight user to an Amazon Quick Sight group.
    rest_operation create_group_membership, "CreateGroupMembership", ::AWS::QuickSight::CreateGroupMembershipRequest, ::AWS::QuickSight::CreateGroupMembershipResponse, "PUT", "/accounts/{AwsAccountId}/namespaces/{Namespace}/groups/{GroupName}/members/{MemberName}", path_shape: "CreateGroupMembershipRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Creates an assignment with one specified IAM policy, identified by its
    # 			Amazon Resource Name (ARN). This policy assignment is attached to
    # the specified groups 			or users of Amazon Quick Sight. Assignment
    # names are unique per Amazon Web Services 			account. To avoid
    # overwriting rules in other namespaces, use assignment names that are
    # 			unique.
    rest_operation create_iam_policy_assignment, "CreateIAMPolicyAssignment", ::AWS::QuickSight::CreateIAMPolicyAssignmentRequest, ::AWS::QuickSight::CreateIAMPolicyAssignmentResponse, "POST", "/accounts/{AwsAccountId}/namespaces/{Namespace}/iam-policy-assignments", path_shape: "CreateIAMPolicyAssignmentRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentUpdatingException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates an inbound connector in a Quick Sight account. An inbound
    # connector is the endpoint that an external client, such as the Quick
    # Sight desktop application, uses to reach Quick Sight in your account.
    #
    # Your users authenticate through the access control applications that
    # are associated with the connector. To manage these associations, use
    # `UpdateInboundConnectorApplicationAssociations`.
    #
    # An account can have one `QUICK_DESKTOP` inbound connector in each
    # Region.
    rest_operation create_inbound_connector, "CreateInboundConnector", ::AWS::QuickSight::CreateInboundConnectorRequest, ::AWS::QuickSight::CreateInboundConnectorResponse, "POST", "/accounts/{AwsAccountId}/inbound-connectors", path_shape: "CreateInboundConnectorRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Creates and starts a new SPICE ingestion for a dataset. You can
    # manually refresh datasets in 			an Enterprise edition account 32 times
    # in a 24-hour period. You can manually refresh 			datasets in a
    # Standard edition account 8 times in a 24-hour period. Each 24-hour
    # period 			is measured starting 24 hours before the current date and
    # time.
    #
    # Any ingestions operating on tagged datasets inherit the same tags
    # automatically for use in 			access control. For an example, see [How
    # do I create an IAM policy to control access to Amazon EC2 resources
    # using
    # 				tags?](http://aws.amazon.com/premiumsupport/knowledge-center/iam-ec2-resource-tags/)
    # in the Amazon Web Services Knowledge Center. Tags are visible on the
    # tagged dataset, but not on the ingestion resource.
    rest_operation create_ingestion, "CreateIngestion", ::AWS::QuickSight::CreateIngestionRequest, ::AWS::QuickSight::CreateIngestionResponse, "PUT", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/ingestions/{IngestionId}", path_shape: "CreateIngestionRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates a knowledge base from a specified data source. Supported data
    # source connector types include:
    #
    # - `S3_KNOWLEDGE_BASE` – Uses an Amazon S3 bucket as the data source.
    # - `WEB_CRAWLER` – Uses web pages indexed by the built-in web crawler
    #   as the data source.
    # - `GOOGLE_DRIVE` – Uses Google Drive as the data source. Supports
    #   service account authentication only.
    # - `SHAREPOINT` – Uses SharePoint as the data source. Supports
    #   two-legged OAuth only.
    # - `ONE_DRIVE` – Uses OneDrive as the data source. Supports
    #   two-legged OAuth only.
    rest_operation create_knowledge_base, "CreateKnowledgeBase", ::AWS::QuickSight::CreateKnowledgeBaseRequest, ::AWS::QuickSight::CreateKnowledgeBaseResponse, "POST", "/v1/accounts/{AwsAccountId}/knowledge-bases", path_shape: "CreateKnowledgeBaseRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, PreconditionNotMetException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates a schedule that periodically refreshes an Amazon Quick Sight
    # knowledge base at the frequency that you specify.
    #
    # A knowledge base can have only one refresh schedule. If the knowledge
    # base already has a refresh schedule, the request fails with a
    # `LimitExceededException`.
    rest_operation create_knowledge_base_refresh_schedule, "CreateKnowledgeBaseRefreshSchedule", ::AWS::QuickSight::CreateKnowledgeBaseRefreshScheduleRequest, ::AWS::QuickSight::CreateKnowledgeBaseRefreshScheduleResponse, "POST", "/v1/accounts/{AwsAccountId}/knowledge-bases/{KnowledgeBaseId}/kb-refresh-schedules", path_shape: "CreateKnowledgeBaseRefreshScheduleRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, PreconditionNotMetException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates a limits profile that defines resource usage limits for Amazon
    # Quick Sight users.
    rest_operation create_limits_profile, "CreateLimitsProfile", ::AWS::QuickSight::CreateLimitsProfileRequest, ::AWS::QuickSight::CreateLimitsProfileResponse, "POST", "/governance/limits/accounts/{accountId}/profiles", path_shape: "CreateLimitsProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ThrottlingException]

    # (Enterprise edition only) Creates a new namespace for you to use with
    # Amazon Quick Sight.
    #
    # A namespace allows you to isolate the Quick Sight users and groups
    # that are registered for that namespace. Users that access the
    # namespace can share assets only with other users or groups in the same
    # namespace. They can't see users and groups in other namespaces. You
    # can create a namespace after your Amazon Web Services account is
    # subscribed to Quick Sight. The namespace must be unique within the
    # Amazon Web Services account. By default, there is a limit of 100
    # namespaces per Amazon Web Services account. To increase your limit,
    # create a ticket with Amazon Web Services Support.
    rest_operation create_namespace, "CreateNamespace", ::AWS::QuickSight::CreateNamespaceRequest, ::AWS::QuickSight::CreateNamespaceResponse, "POST", "/accounts/{AwsAccountId}", path_shape: "CreateNamespaceRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceExistsException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Creates an OAuthClientApplication.
    rest_operation create_o_auth_client_application, "CreateOAuthClientApplication", ::AWS::QuickSight::CreateOAuthClientApplicationRequest, ::AWS::QuickSight::CreateOAuthClientApplicationResponse, "POST", "/accounts/{AwsAccountId}/oauth-client-applications", path_shape: "CreateOAuthClientApplicationRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates a refresh schedule for a dataset. You can create up to 5
    # different schedules for a single dataset.
    rest_operation create_refresh_schedule, "CreateRefreshSchedule", ::AWS::QuickSight::CreateRefreshScheduleRequest, ::AWS::QuickSight::CreateRefreshScheduleResponse, "POST", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/refresh-schedules", path_shape: "CreateRefreshScheduleRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Use `CreateRoleMembership` to add an existing Quick Sight group to an
    # existing role.
    rest_operation create_role_membership, "CreateRoleMembership", ::AWS::QuickSight::CreateRoleMembershipRequest, ::AWS::QuickSight::CreateRoleMembershipResponse, "POST", "/accounts/{AwsAccountId}/namespaces/{Namespace}/roles/{Role}/members/{MemberName}", path_shape: "CreateRoleMembershipRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Creates a new Amazon QuickSight space. A space is a collection of
    # resources that can be used to organize and manage QuickSight assets.
    rest_operation create_space, "CreateSpace", ::AWS::QuickSight::CreateSpaceRequest, ::AWS::QuickSight::CreateSpaceResponse, "POST", "/v1/accounts/{AwsAccountId}/spaces", path_shape: "CreateSpaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ThrottlingException]

    # Creates a template either from a `TemplateDefinition` or from an
    # existing Quick Sight analysis or template. You can use the resulting
    # 			template to create additional dashboards, templates, or analyses.
    #
    # A *template* is an entity in Quick Sight that encapsulates the
    # metadata 			required to create an analysis and that you can use to
    # create s dashboard. A template adds 			a layer of abstraction by using
    # placeholders to replace the dataset associated with the 			analysis.
    # You can use templates to create dashboards by replacing dataset
    # placeholders 			with datasets that follow the same schema that was
    # used to create the source analysis 			and template.
    rest_operation create_template, "CreateTemplate", ::AWS::QuickSight::CreateTemplateRequest, ::AWS::QuickSight::CreateTemplateResponse, "POST", "/accounts/{AwsAccountId}/templates/{TemplateId}", path_shape: "CreateTemplateRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Creates a template alias for a template.
    rest_operation create_template_alias, "CreateTemplateAlias", ::AWS::QuickSight::CreateTemplateAliasRequest, ::AWS::QuickSight::CreateTemplateAliasResponse, "POST", "/accounts/{AwsAccountId}/templates/{TemplateId}/aliases/{AliasName}", path_shape: "CreateTemplateAliasRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Creates a theme.
    #
    # A *theme* is set of configuration options for color and layout.
    # 			Themes apply to analyses and dashboards. For more information, see
    # [Using 			Themes in Amazon Quick
    # Sight](https://docs.aws.amazon.com/quicksight/latest/user/themes-in-quicksight.html)
    # in the *Amazon Quick Sight User Guide*.
    rest_operation create_theme, "CreateTheme", ::AWS::QuickSight::CreateThemeRequest, ::AWS::QuickSight::CreateThemeResponse, "POST", "/accounts/{AwsAccountId}/themes/{ThemeId}", path_shape: "CreateThemeRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Creates a theme alias for a theme.
    rest_operation create_theme_alias, "CreateThemeAlias", ::AWS::QuickSight::CreateThemeAliasRequest, ::AWS::QuickSight::CreateThemeAliasResponse, "POST", "/accounts/{AwsAccountId}/themes/{ThemeId}/aliases/{AliasName}", path_shape: "CreateThemeAliasRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Creates a new Q topic.
    rest_operation create_topic, "CreateTopic", ::AWS::QuickSight::CreateTopicRequest, ::AWS::QuickSight::CreateTopicResponse, "POST", "/accounts/{AwsAccountId}/topics", path_shape: "CreateTopicRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates a topic refresh schedule.
    rest_operation create_topic_refresh_schedule, "CreateTopicRefreshSchedule", ::AWS::QuickSight::CreateTopicRefreshScheduleRequest, ::AWS::QuickSight::CreateTopicRefreshScheduleResponse, "POST", "/accounts/{AwsAccountId}/topics/{TopicId}/schedules", path_shape: "CreateTopicRefreshScheduleRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates a new Q topic.
    rest_operation create_topic_v2, "CreateTopicV2", ::AWS::QuickSight::CreateTopicV2Request, ::AWS::QuickSight::CreateTopicV2Response, "POST", "/accounts/{AwsAccountId}/topicsV2", path_shape: "CreateTopicV2Request", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates a new VPC connection.
    rest_operation create_vpc_connection, "CreateVPCConnection", ::AWS::QuickSight::CreateVPCConnectionRequest, ::AWS::QuickSight::CreateVPCConnectionResponse, "POST", "/accounts/{AwsAccountId}/vpc-connections", path_shape: "CreateVPCConnectionRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ThrottlingException, UnsupportedUserEditionException]

    # Deletes an access control application. You can't delete an access
    # control application that is associated with an inbound connector whose
    # status is `ENABLED`.
    #
    # If another update to the same application is in progress, Quick Sight
    # returns a `ConflictException`. Retry the request.
    rest_operation delete_access_control_application, "DeleteAccessControlApplication", ::AWS::QuickSight::DeleteAccessControlApplicationRequest, ::AWS::QuickSight::DeleteAccessControlApplicationResponse, "DELETE", "/accounts/{AwsAccountId}/access-control-applications", path_shape: "DeleteAccessControlApplicationRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes a client secret from an access control application.
    rest_operation delete_access_control_application_secret, "DeleteAccessControlApplicationSecret", ::AWS::QuickSight::DeleteAccessControlApplicationSecretRequest, ::AWS::QuickSight::DeleteAccessControlApplicationSecretResponse, "DELETE", "/accounts/{AwsAccountId}/access-control-applications/{ApplicationId}/client-secrets/{ClientSecretId}", path_shape: "DeleteAccessControlApplicationSecretRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # **Important:**
    #
    # This API permanently deletes all Quick Sight customizations for the
    # specified Amazon Web Services account and namespace. When you delete
    # account customizations:
    #
    # - All customizations are removed including themes, branding, and
    #   visual settings
    # - This action cannot be undone through the API
    # - Users will see default Quick Sight styling after customizations are
    #   deleted
    #
    # **Before proceeding:** Ensure you have backups of any custom themes or
    # branding elements you may want to recreate.
    #
    # Deletes all Amazon Quick Sight customizations for the specified Amazon
    # Web Services account and Quick Sight namespace.
    rest_operation delete_account_customization, "DeleteAccountCustomization", ::AWS::QuickSight::DeleteAccountCustomizationRequest, ::AWS::QuickSight::DeleteAccountCustomizationResponse, "DELETE", "/accounts/{AwsAccountId}/customizations", path_shape: "DeleteAccountCustomizationRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Unapplies a custom permissions profile from an account.
    rest_operation delete_account_custom_permission, "DeleteAccountCustomPermission", ::AWS::QuickSight::DeleteAccountCustomPermissionRequest, ::AWS::QuickSight::DeleteAccountCustomPermissionResponse, "DELETE", "/accounts/{AwsAccountId}/custom-permission", path_shape: "DeleteAccountCustomPermissionRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # **Important:**
    #
    # Deleting your Quick Sight account subscription has permanent,
    # irreversible consequences across all Amazon Web Services regions:
    #
    # - Global deletion – Running this operation from any single region
    #   will delete your Quick Sight account and all data in every Amazon
    #   Web Services region where you have Quick Sight resources.
    # - Complete data loss – All dashboards, analyses, datasets, data
    #   sources, and custom visuals will be permanently deleted across all
    #   regions.
    # - Embedded content failure – All embedded dashboards and visuals in
    #   your applications will immediately stop working and display errors
    #   to end users.
    # - Shared resources removed – All shared dashboards, folders, and
    #   resources will become inaccessible to other users and external
    #   recipients.
    # - User access terminated – All Quick Sight users in your account
    #   will lose access immediately, including authors, readers, and
    #   administrators.
    # - **No recovery possible** – Once deleted, your Quick Sight account
    #   and all associated data cannot be restored.
    #
    # Consider exporting critical dashboards and data before proceeding with
    # account deletion.
    #
    # Use the `DeleteAccountSubscription` operation to delete an Quick Sight
    # account. This operation will result in an error message if you have
    # configured your account termination protection settings to `True`. To
    # change this setting and delete your account, call the
    # `UpdateAccountSettings` API and set the value of the
    # `TerminationProtectionEnabled` parameter to `False`, then make another
    # call to the `DeleteAccountSubscription` API.
    rest_operation delete_account_subscription, "DeleteAccountSubscription", ::AWS::QuickSight::DeleteAccountSubscriptionRequest, ::AWS::QuickSight::DeleteAccountSubscriptionResponse, "DELETE", "/account/{AwsAccountId}", path_shape: "DeleteAccountSubscriptionRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Hard deletes an action connector, making it unrecoverable. This
    # operation removes the connector and all its associated configurations.
    # Any resources currently using this action connector will no longer be
    # able to perform actions through it.
    rest_operation delete_action_connector, "DeleteActionConnector", ::AWS::QuickSight::DeleteActionConnectorRequest, ::AWS::QuickSight::DeleteActionConnectorResponse, "DELETE", "/accounts/{AwsAccountId}/action-connectors/{ActionConnectorId}", path_shape: "DeleteActionConnectorRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes an agent.
    rest_operation delete_agent, "DeleteAgent", ::AWS::QuickSight::DeleteAgentRequest, ::AWS::QuickSight::DeleteAgentResponse, "DELETE", "/accounts/{AwsAccountId}/agents/{AgentId}", path_shape: "DeleteAgentRequest",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes an analysis from Amazon Quick Sight. You can optionally
    # include a recovery window during which you can restore the analysis.
    # If you don't specify a recovery window value, the operation defaults
    # to 30 days. Amazon Quick Sight attaches a `DeletionTime` stamp to the
    # response that specifies the end of the recovery window. At the end of
    # the recovery window, Amazon Quick Sight deletes the analysis
    # permanently.
    #
    # At any time before recovery window ends, you can use the
    # `RestoreAnalysis` API operation to remove the `DeletionTime` stamp and
    # cancel the deletion of the analysis. The analysis remains visible in
    # the API until it's deleted, so you can describe it but you can't make
    # a template from it.
    #
    # An analysis that's scheduled for deletion isn't accessible in the
    # Amazon Quick Sight console. To access it in the console, restore it.
    # Deleting an analysis doesn't delete the dashboards that you publish
    # from it.
    rest_operation delete_analysis, "DeleteAnalysis", ::AWS::QuickSight::DeleteAnalysisRequest, ::AWS::QuickSight::DeleteAnalysisResponse, "DELETE", "/accounts/{AwsAccountId}/analyses/{AnalysisId}", path_shape: "DeleteAnalysisRequest", decode: :response,
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Deletes an app.
    rest_operation delete_app, "DeleteApp", ::AWS::QuickSight::DeleteAppRequest, ::AWS::QuickSight::DeleteAppResponse, "DELETE", "/accounts/{AwsAccountId}/apps/{AppId}", path_shape: "DeleteAppRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Deletes an approval policy in Quick Sight.
    rest_operation delete_approval_policy, "DeleteApprovalPolicy", ::AWS::QuickSight::DeleteApprovalPolicyRequest, ::AWS::QuickSight::DeleteApprovalPolicyResponse, "DELETE", "/governance/approvalworkflows/policies/{PolicyId}", path_shape: "DeleteApprovalPolicyRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # **Important:**
    #
    # This API permanently deletes the specified Quick Sight brand. When you
    # delete a brand:
    #
    # - The brand and all its associated branding elements are permanently
    #   removed
    # - Any applications or dashboards using this brand will revert to
    #   default styling
    # - This action cannot be undone through the API
    #
    # **Before proceeding:** Verify that the brand is no longer needed and
    # consider the impact on any applications currently using this brand.
    #
    # Deletes an Quick Sight brand.
    rest_operation delete_brand, "DeleteBrand", ::AWS::QuickSight::DeleteBrandRequest, ::AWS::QuickSight::DeleteBrandResponse, "DELETE", "/accounts/{AwsAccountId}/brands/{BrandId}", path_shape: "DeleteBrandRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a brand assignment.
    rest_operation delete_brand_assignment, "DeleteBrandAssignment", ::AWS::QuickSight::DeleteBrandAssignmentRequest, ::AWS::QuickSight::DeleteBrandAssignmentResponse, "DELETE", "/accounts/{AwsAccountId}/brandassignments", path_shape: "DeleteBrandAssignmentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a custom permissions profile.
    rest_operation delete_custom_permissions, "DeleteCustomPermissions", ::AWS::QuickSight::DeleteCustomPermissionsRequest, ::AWS::QuickSight::DeleteCustomPermissionsResponse, "DELETE", "/accounts/{AwsAccountId}/custom-permissions/{CustomPermissionsName}", path_shape: "DeleteCustomPermissionsRequest",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceExistsException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Deletes a dashboard.
    rest_operation delete_dashboard, "DeleteDashboard", ::AWS::QuickSight::DeleteDashboardRequest, ::AWS::QuickSight::DeleteDashboardResponse, "DELETE", "/accounts/{AwsAccountId}/dashboards/{DashboardId}", path_shape: "DeleteDashboardRequest", decode: :response,
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Deletes a dataset.
    rest_operation delete_data_set, "DeleteDataSet", ::AWS::QuickSight::DeleteDataSetRequest, ::AWS::QuickSight::DeleteDataSetResponse, "DELETE", "/accounts/{AwsAccountId}/data-sets/{DataSetId}", path_shape: "DeleteDataSetRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes the dataset refresh properties of the dataset.
    rest_operation delete_data_set_refresh_properties, "DeleteDataSetRefreshProperties", ::AWS::QuickSight::DeleteDataSetRefreshPropertiesRequest, ::AWS::QuickSight::DeleteDataSetRefreshPropertiesResponse, "DELETE", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/refresh-properties", path_shape: "DeleteDataSetRefreshPropertiesRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Deletes the data source permanently. This operation breaks all the
    # datasets that 			reference the deleted data source.
    rest_operation delete_data_source, "DeleteDataSource", ::AWS::QuickSight::DeleteDataSourceRequest, ::AWS::QuickSight::DeleteDataSourceResponse, "DELETE", "/accounts/{AwsAccountId}/data-sources/{DataSourceId}", path_shape: "DeleteDataSourceRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes a linked Amazon Q Business application from an Quick Sight
    # account
    rest_operation delete_default_q_business_application, "DeleteDefaultQBusinessApplication", ::AWS::QuickSight::DeleteDefaultQBusinessApplicationRequest, ::AWS::QuickSight::DeleteDefaultQBusinessApplicationResponse, "DELETE", "/accounts/{AwsAccountId}/default-qbusiness-application", path_shape: "DeleteDefaultQBusinessApplicationRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, ResourceNotFoundException, ThrottlingException]

    # Deletes a DLP setting configuration from an Amazon Web Services
    # account.
    rest_operation delete_dlp_setting, "DeleteDlpSetting", ::AWS::QuickSight::DeleteDlpSettingRequest, ::AWS::QuickSight::DeleteDlpSettingResponse, "DELETE", "/accounts/{AwsAccountId}/data-loss-prevention/settings/{DlpSettingId}", path_shape: "DeleteDlpSettingRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Permanently deletes a flow from the specified Amazon Web Services
    # account. This operation cannot be undone.
    rest_operation delete_flow, "DeleteFlow", ::AWS::QuickSight::DeleteFlowRequest, ::AWS::QuickSight::DeleteFlowResponse, "DELETE", "/accounts/{AwsAccountId}/flows/{FlowId}", path_shape: "DeleteFlowRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes an empty folder.
    rest_operation delete_folder, "DeleteFolder", ::AWS::QuickSight::DeleteFolderRequest, ::AWS::QuickSight::DeleteFolderResponse, "DELETE", "/accounts/{AwsAccountId}/folders/{FolderId}", path_shape: "DeleteFolderRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Removes an asset, such as a dashboard, analysis, or dataset, from a
    # folder.
    rest_operation delete_folder_membership, "DeleteFolderMembership", ::AWS::QuickSight::DeleteFolderMembershipRequest, ::AWS::QuickSight::DeleteFolderMembershipResponse, "DELETE", "/accounts/{AwsAccountId}/folders/{FolderId}/members/{MemberType}/{MemberId}", path_shape: "DeleteFolderMembershipRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Removes a user group from Amazon Quick Sight.
    rest_operation delete_group, "DeleteGroup", ::AWS::QuickSight::DeleteGroupRequest, ::AWS::QuickSight::DeleteGroupResponse, "DELETE", "/accounts/{AwsAccountId}/namespaces/{Namespace}/groups/{GroupName}", path_shape: "DeleteGroupRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Removes a user from a group so that the user is no longer a member of
    # the group.
    rest_operation delete_group_membership, "DeleteGroupMembership", ::AWS::QuickSight::DeleteGroupMembershipRequest, ::AWS::QuickSight::DeleteGroupMembershipResponse, "DELETE", "/accounts/{AwsAccountId}/namespaces/{Namespace}/groups/{GroupName}/members/{MemberName}", path_shape: "DeleteGroupMembershipRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Deletes an existing IAM policy assignment.
    rest_operation delete_iam_policy_assignment, "DeleteIAMPolicyAssignment", ::AWS::QuickSight::DeleteIAMPolicyAssignmentRequest, ::AWS::QuickSight::DeleteIAMPolicyAssignmentResponse, "DELETE", "/accounts/{AwsAccountId}/namespace/{Namespace}/iam-policy-assignments/{AssignmentName}", path_shape: "DeleteIAMPolicyAssignmentRequest", decode: :response,
      errors: [AccessDeniedException, ConcurrentUpdatingException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Deletes all access scopes and authorized targets that are associated
    # with a service from the Quick Sight IAM Identity Center application.
    #
    # This operation is only supported for Quick Sight accounts that use IAM
    # Identity Center.
    rest_operation delete_identity_propagation_config, "DeleteIdentityPropagationConfig", ::AWS::QuickSight::DeleteIdentityPropagationConfigRequest, ::AWS::QuickSight::DeleteIdentityPropagationConfigResponse, "DELETE", "/accounts/{AwsAccountId}/identity-propagation-config/{Service}", path_shape: "DeleteIdentityPropagationConfigRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes an inbound connector. You must disable the connector before
    # you can delete it. When you delete a connector, Quick Sight doesn't
    # delete the access control applications that are associated with it.
    rest_operation delete_inbound_connector, "DeleteInboundConnector", ::AWS::QuickSight::DeleteInboundConnectorRequest, ::AWS::QuickSight::DeleteInboundConnectorResponse, "DELETE", "/accounts/{AwsAccountId}/inbound-connectors/{InboundConnectorId}", path_shape: "DeleteInboundConnectorRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes a knowledge base.
    rest_operation delete_knowledge_base, "DeleteKnowledgeBase", ::AWS::QuickSight::DeleteKnowledgeBaseRequest, ::AWS::QuickSight::DeleteKnowledgeBaseResponse, "DELETE", "/v1/accounts/{AwsAccountId}/knowledge-bases/{KnowledgeBaseId}", path_shape: "DeleteKnowledgeBaseRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Deletes the refresh schedule for an Amazon Quick Sight knowledge base.
    # Delete the schedule when you no longer want the knowledge base to
    # refresh automatically.
    rest_operation delete_knowledge_base_refresh_schedule, "DeleteKnowledgeBaseRefreshSchedule", ::AWS::QuickSight::DeleteKnowledgeBaseRefreshScheduleRequest, ::AWS::QuickSight::DeleteKnowledgeBaseRefreshScheduleResponse, "DELETE", "/v1/accounts/{AwsAccountId}/knowledge-bases/{KnowledgeBaseId}/kb-refresh-schedules/{ScheduleId}", path_shape: "DeleteKnowledgeBaseRefreshScheduleRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Deletes a limits profile.
    rest_operation delete_limits_profile, "DeleteLimitsProfile", ::AWS::QuickSight::DeleteLimitsProfileRequest, ::AWS::QuickSight::DeleteLimitsProfileResponse, "DELETE", "/governance/limits/accounts/{accountId}/profiles/{profileId}", path_shape: "DeleteLimitsProfileRequest",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes a namespace and the users and groups that are associated with
    # the namespace. This is an asynchronous process. Assets including
    # dashboards, analyses, datasets and data sources are not deleted. To
    # delete these assets, you use the API operations for the relevant
    # asset.
    rest_operation delete_namespace, "DeleteNamespace", ::AWS::QuickSight::DeleteNamespaceRequest, ::AWS::QuickSight::DeleteNamespaceResponse, "DELETE", "/accounts/{AwsAccountId}/namespaces/{Namespace}", path_shape: "DeleteNamespaceRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Deletes an OAuthClientApplication.
    rest_operation delete_o_auth_client_application, "DeleteOAuthClientApplication", ::AWS::QuickSight::DeleteOAuthClientApplicationRequest, ::AWS::QuickSight::DeleteOAuthClientApplicationResponse, "DELETE", "/accounts/{AwsAccountId}/oauth-client-applications/{OAuthClientApplicationId}", path_shape: "DeleteOAuthClientApplicationRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Removes a governance policy from an Amazon Quick Sight principal. If
    # the principal doesn't have the specified policy, the request succeeds
    # and makes no change. If the principal has a different policy of the
    # same type, the request fails with a `ConflictException`.
    rest_operation delete_policy_assignment, "DeletePolicyAssignment", ::AWS::QuickSight::DeletePolicyAssignmentRequest, ::AWS::QuickSight::DeletePolicyAssignmentResponse, "DELETE", "/governance-policy-mgmt/accounts/{AccountId}/policy-assignments", path_shape: "DeletePolicyAssignmentRequest",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a refresh schedule from a dataset.
    rest_operation delete_refresh_schedule, "DeleteRefreshSchedule", ::AWS::QuickSight::DeleteRefreshScheduleRequest, ::AWS::QuickSight::DeleteRefreshScheduleResponse, "DELETE", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/refresh-schedules/{ScheduleId}", path_shape: "DeleteRefreshScheduleRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Removes custom permissions from the role.
    rest_operation delete_role_custom_permission, "DeleteRoleCustomPermission", ::AWS::QuickSight::DeleteRoleCustomPermissionRequest, ::AWS::QuickSight::DeleteRoleCustomPermissionResponse, "DELETE", "/accounts/{AwsAccountId}/namespaces/{Namespace}/roles/{Role}/custom-permission", path_shape: "DeleteRoleCustomPermissionRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Removes a group from a role.
    rest_operation delete_role_membership, "DeleteRoleMembership", ::AWS::QuickSight::DeleteRoleMembershipRequest, ::AWS::QuickSight::DeleteRoleMembershipResponse, "DELETE", "/accounts/{AwsAccountId}/namespaces/{Namespace}/roles/{Role}/members/{MemberName}", path_shape: "DeleteRoleMembershipRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Deletes an Amazon QuickSight space.
    rest_operation delete_space, "DeleteSpace", ::AWS::QuickSight::DeleteSpaceRequest, ::AWS::QuickSight::DeleteSpaceResponse, "DELETE", "/v1/accounts/{AwsAccountId}/spaces/{SpaceId}", path_shape: "DeleteSpaceRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes a template.
    rest_operation delete_template, "DeleteTemplate", ::AWS::QuickSight::DeleteTemplateRequest, ::AWS::QuickSight::DeleteTemplateResponse, "DELETE", "/accounts/{AwsAccountId}/templates/{TemplateId}", path_shape: "DeleteTemplateRequest", decode: :response,
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Deletes the item that the specified template alias points to. If you
    # provide a specific 			alias, you delete the version of the template
    # that the alias points to.
    rest_operation delete_template_alias, "DeleteTemplateAlias", ::AWS::QuickSight::DeleteTemplateAliasRequest, ::AWS::QuickSight::DeleteTemplateAliasResponse, "DELETE", "/accounts/{AwsAccountId}/templates/{TemplateId}/aliases/{AliasName}", path_shape: "DeleteTemplateAliasRequest", decode: :response,
      errors: [ConflictException, InternalFailureException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Deletes a theme.
    rest_operation delete_theme, "DeleteTheme", ::AWS::QuickSight::DeleteThemeRequest, ::AWS::QuickSight::DeleteThemeResponse, "DELETE", "/accounts/{AwsAccountId}/themes/{ThemeId}", path_shape: "DeleteThemeRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Deletes the version of the theme that the specified theme alias points
    # to. 			If you provide a specific alias, you delete the version of the
    # theme 			that the alias points to.
    rest_operation delete_theme_alias, "DeleteThemeAlias", ::AWS::QuickSight::DeleteThemeAliasRequest, ::AWS::QuickSight::DeleteThemeAliasResponse, "DELETE", "/accounts/{AwsAccountId}/themes/{ThemeId}/aliases/{AliasName}", path_shape: "DeleteThemeAliasRequest", decode: :response,
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Deletes a topic.
    rest_operation delete_topic, "DeleteTopic", ::AWS::QuickSight::DeleteTopicRequest, ::AWS::QuickSight::DeleteTopicResponse, "DELETE", "/accounts/{AwsAccountId}/topics/{TopicId}", path_shape: "DeleteTopicRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes a topic refresh schedule.
    rest_operation delete_topic_refresh_schedule, "DeleteTopicRefreshSchedule", ::AWS::QuickSight::DeleteTopicRefreshScheduleRequest, ::AWS::QuickSight::DeleteTopicRefreshScheduleResponse, "DELETE", "/accounts/{AwsAccountId}/topics/{TopicId}/schedules/{DatasetId}", path_shape: "DeleteTopicRefreshScheduleRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Deletes a Q topic.
    rest_operation delete_topic_v2, "DeleteTopicV2", ::AWS::QuickSight::DeleteTopicV2Request, ::AWS::QuickSight::DeleteTopicV2Response, "DELETE", "/accounts/{AwsAccountId}/topicsV2/{TopicId}", path_shape: "DeleteTopicV2Request", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes the Amazon Quick Sight user that is associated with the
    # identity of the 			IAM user or role that's making the call. The IAM
    # user 			isn't deleted as a result of this call.
    rest_operation delete_user, "DeleteUser", ::AWS::QuickSight::DeleteUserRequest, ::AWS::QuickSight::DeleteUserResponse, "DELETE", "/accounts/{AwsAccountId}/namespaces/{Namespace}/users/{UserName}", path_shape: "DeleteUserRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Deletes a user identified by its principal ID.
    rest_operation delete_user_by_principal_id, "DeleteUserByPrincipalId", ::AWS::QuickSight::DeleteUserByPrincipalIdRequest, ::AWS::QuickSight::DeleteUserByPrincipalIdResponse, "DELETE", "/accounts/{AwsAccountId}/namespaces/{Namespace}/user-principals/{PrincipalId}", path_shape: "DeleteUserByPrincipalIdRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Deletes a custom permissions profile from a user.
    rest_operation delete_user_custom_permission, "DeleteUserCustomPermission", ::AWS::QuickSight::DeleteUserCustomPermissionRequest, ::AWS::QuickSight::DeleteUserCustomPermissionResponse, "DELETE", "/accounts/{AwsAccountId}/namespaces/{Namespace}/users/{UserName}/custom-permission", path_shape: "DeleteUserCustomPermissionRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Deletes a VPC connection.
    rest_operation delete_vpc_connection, "DeleteVPCConnection", ::AWS::QuickSight::DeleteVPCConnectionRequest, ::AWS::QuickSight::DeleteVPCConnectionResponse, "DELETE", "/accounts/{AwsAccountId}/vpc-connections/{VPCConnectionId}", path_shape: "DeleteVPCConnectionRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Describes an access control application. The response includes client
    # secret metadata, but never client secret values.
    rest_operation describe_access_control_application, "DescribeAccessControlApplication", ::AWS::QuickSight::DescribeAccessControlApplicationRequest, ::AWS::QuickSight::DescribeAccessControlApplicationResponse, "GET", "/accounts/{AwsAccountId}/access-control-applications/{ApplicationId}", path_shape: "DescribeAccessControlApplicationRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes the customizations associated with the provided Amazon Web
    # Services account and Amazon Quick Sight namespace. The Quick Sight
    # console evaluates which customizations to apply by running this API
    # operation with the `Resolved` flag included.
    #
    # To determine what customizations display when you run this command, it
    # can help to visualize the relationship of the entities involved.
    #
    # - `Amazon Web Services account` - The Amazon Web Services account
    #   exists at the top of the hierarchy. It has the potential to use all
    #   of the Amazon Web Services Regions and Amazon Web Services Services.
    #   When you subscribe to Quick Sight, you choose one Amazon Web
    #   Services Region to use as your home Region. That's where your free
    #   SPICE capacity is located. You can use Quick Sight in any supported
    #   Amazon Web Services Region.
    # - `Amazon Web Services Region` - You can sign in to Quick Sight in any
    #   Amazon Web Services Region. If you have a user directory, it resides
    #   in us-east-1, which is US East (N. Virginia). Generally speaking,
    #   these users have access to Quick Sight in any Amazon Web Services
    #   Region, unless they are constrained to a namespace. To run the
    #   command in a different Amazon Web Services Region, you change your
    #   Region settings. If you're using the CLI, you can use one of the
    #   following options: Use [command line
    #   options](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-options.html).
    # - Use [named
    #   profiles](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-profiles.html).
    # - Run `aws configure` to change your default Amazon Web Services
    #   Region. Use Enter to key the same settings for your keys. For more
    #   information, see [Configuring the
    #   CLI](https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-configure.html).
    #
    # `Namespace` - A Quick Sight namespace is a partition that contains
    # users and assets (data sources, datasets, dashboards, and so on). To
    # access assets that are in a specific namespace, users and groups must
    # also be part of the same namespace. People who share a namespace are
    # completely isolated from users and assets in other namespaces, even if
    # they are in the same Amazon Web Services account and Amazon Web
    # Services Region.
    #
    # `Applied customizations` - Quick Sight customizations can apply to an
    # Amazon Web Services account or to a namespace. Settings that you apply
    # to a namespace override settings that you apply to an Amazon Web
    # Services account.
    rest_operation describe_account_customization, "DescribeAccountCustomization", ::AWS::QuickSight::DescribeAccountCustomizationRequest, ::AWS::QuickSight::DescribeAccountCustomizationResponse, "GET", "/accounts/{AwsAccountId}/customizations", path_shape: "DescribeAccountCustomizationRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Describes the custom permissions profile that is applied to an
    # account.
    rest_operation describe_account_custom_permission, "DescribeAccountCustomPermission", ::AWS::QuickSight::DescribeAccountCustomPermissionRequest, ::AWS::QuickSight::DescribeAccountCustomPermissionResponse, "GET", "/accounts/{AwsAccountId}/custom-permission", path_shape: "DescribeAccountCustomPermissionRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes the settings that were used when your Quick Sight
    # subscription was first created in this Amazon Web Services account.
    rest_operation describe_account_settings, "DescribeAccountSettings", ::AWS::QuickSight::DescribeAccountSettingsRequest, ::AWS::QuickSight::DescribeAccountSettingsResponse, "GET", "/accounts/{AwsAccountId}/settings", path_shape: "DescribeAccountSettingsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Use the DescribeAccountSubscription operation to receive a description
    # of an Quick Sight account's subscription. A successful API call
    # returns an `AccountInfo` object that includes an account's name,
    # subscription status, authentication type, edition, and notification
    # email address.
    rest_operation describe_account_subscription, "DescribeAccountSubscription", ::AWS::QuickSight::DescribeAccountSubscriptionRequest, ::AWS::QuickSight::DescribeAccountSubscriptionResponse, "GET", "/account/{AwsAccountId}", path_shape: "DescribeAccountSubscriptionRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Retrieves detailed information about an action connector, including
    # its configuration, authentication settings, enabled actions, and
    # current status.
    rest_operation describe_action_connector, "DescribeActionConnector", ::AWS::QuickSight::DescribeActionConnectorRequest, ::AWS::QuickSight::DescribeActionConnectorResponse, "GET", "/accounts/{AwsAccountId}/action-connectors/{ActionConnectorId}", path_shape: "DescribeActionConnectorRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Retrieves the permissions configuration for an action connector,
    # showing which users, groups, and namespaces have access and what
    # operations they can perform.
    rest_operation describe_action_connector_permissions, "DescribeActionConnectorPermissions", ::AWS::QuickSight::DescribeActionConnectorPermissionsRequest, ::AWS::QuickSight::DescribeActionConnectorPermissionsResponse, "GET", "/accounts/{AwsAccountId}/action-connectors/{ActionConnectorId}/permissions", path_shape: "DescribeActionConnectorPermissionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes an agent.
    rest_operation describe_agent, "DescribeAgent", ::AWS::QuickSight::DescribeAgentRequest, ::AWS::QuickSight::DescribeAgentResponse, "GET", "/accounts/{AwsAccountId}/agents/{AgentId}", path_shape: "DescribeAgentRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes the resource permissions for an agent.
    rest_operation describe_agent_permissions, "DescribeAgentPermissions", ::AWS::QuickSight::DescribeAgentPermissionsRequest, ::AWS::QuickSight::DescribeAgentPermissionsResponse, "GET", "/accounts/{AwsAccountId}/agents/{AgentId}/permissions", path_shape: "DescribeAgentPermissionsRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Provides a summary of the metadata for an analysis.
    rest_operation describe_analysis, "DescribeAnalysis", ::AWS::QuickSight::DescribeAnalysisRequest, ::AWS::QuickSight::DescribeAnalysisResponse, "GET", "/accounts/{AwsAccountId}/analyses/{AnalysisId}", path_shape: "DescribeAnalysisRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Provides a detailed description of the definition of an analysis.
    #
    # **Note:**
    #
    # If you do not need to know details about the content of an Analysis,
    # for instance if you are trying to check the status of a recently
    # created or updated Analysis, use the
    # [`DescribeAnalysis`](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_DescribeAnalysis.html)
    # instead.
    rest_operation describe_analysis_definition, "DescribeAnalysisDefinition", ::AWS::QuickSight::DescribeAnalysisDefinitionRequest, ::AWS::QuickSight::DescribeAnalysisDefinitionResponse, "GET", "/accounts/{AwsAccountId}/analyses/{AnalysisId}/definition", path_shape: "DescribeAnalysisDefinitionRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Provides the read and write permissions for an analysis.
    rest_operation describe_analysis_permissions, "DescribeAnalysisPermissions", ::AWS::QuickSight::DescribeAnalysisPermissionsRequest, ::AWS::QuickSight::DescribeAnalysisPermissionsResponse, "GET", "/accounts/{AwsAccountId}/analyses/{AnalysisId}/permissions", path_shape: "DescribeAnalysisPermissionsRequest", decode: :response,
      errors: [InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Describes an app.
    rest_operation describe_app, "DescribeApp", ::AWS::QuickSight::DescribeAppRequest, ::AWS::QuickSight::DescribeAppResponse, "GET", "/accounts/{AwsAccountId}/apps/{AppId}", path_shape: "DescribeAppRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Describes the resource permissions for an app.
    rest_operation describe_app_permissions, "DescribeAppPermissions", ::AWS::QuickSight::DescribeAppPermissionsRequest, ::AWS::QuickSight::DescribeAppPermissionsResponse, "GET", "/accounts/{AwsAccountId}/apps/{AppId}/permissions", path_shape: "DescribeAppPermissionsRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Describes an approval policy in Quick Sight.
    rest_operation describe_approval_policy, "DescribeApprovalPolicy", ::AWS::QuickSight::DescribeApprovalPolicyRequest, ::AWS::QuickSight::DescribeApprovalPolicyResponse, "GET", "/governance/approvalworkflows/policies/{PolicyId}", path_shape: "DescribeApprovalPolicyRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes an existing export job.
    #
    # Poll job descriptions after a job starts to know the status of the
    # job. When a job succeeds, a URL is provided to download the exported
    # assets' data from. Download URLs are valid for five minutes after they
    # are generated. You can call the `DescribeAssetBundleExportJob` API for
    # a new download URL as needed.
    #
    # Job descriptions are available for 14 days after the job starts.
    rest_operation describe_asset_bundle_export_job, "DescribeAssetBundleExportJob", ::AWS::QuickSight::DescribeAssetBundleExportJobRequest, ::AWS::QuickSight::DescribeAssetBundleExportJobResponse, "GET", "/accounts/{AwsAccountId}/asset-bundle-export-jobs/{AssetBundleExportJobId}", path_shape: "DescribeAssetBundleExportJobRequest", decode: :response,
      errors: [ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Describes an existing import job.
    #
    # Poll job descriptions after starting a job to know when it has
    # succeeded or failed. Job descriptions are available for 14 days after
    # job starts.
    rest_operation describe_asset_bundle_import_job, "DescribeAssetBundleImportJob", ::AWS::QuickSight::DescribeAssetBundleImportJobRequest, ::AWS::QuickSight::DescribeAssetBundleImportJobResponse, "GET", "/accounts/{AwsAccountId}/asset-bundle-import-jobs/{AssetBundleImportJobId}", path_shape: "DescribeAssetBundleImportJobRequest", decode: :response,
      errors: [ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Retrieves the status and details of a specified automation job,
    # including its status and outputs.
    rest_operation describe_automation_job, "DescribeAutomationJob", ::AWS::QuickSight::DescribeAutomationJobRequest, ::AWS::QuickSight::DescribeAutomationJobResponse, "GET", "/accounts/{AwsAccountId}/automation-groups/{AutomationGroupId}/automations/{AutomationId}/jobs/{JobId}", path_shape: "DescribeAutomationJobRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes a brand.
    rest_operation describe_brand, "DescribeBrand", ::AWS::QuickSight::DescribeBrandRequest, ::AWS::QuickSight::DescribeBrandResponse, "GET", "/accounts/{AwsAccountId}/brands/{BrandId}", path_shape: "DescribeBrandRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes a brand assignment.
    rest_operation describe_brand_assignment, "DescribeBrandAssignment", ::AWS::QuickSight::DescribeBrandAssignmentRequest, ::AWS::QuickSight::DescribeBrandAssignmentResponse, "GET", "/accounts/{AwsAccountId}/brandassignments", path_shape: "DescribeBrandAssignmentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the published version of the brand.
    rest_operation describe_brand_published_version, "DescribeBrandPublishedVersion", ::AWS::QuickSight::DescribeBrandPublishedVersionRequest, ::AWS::QuickSight::DescribeBrandPublishedVersionResponse, "GET", "/accounts/{AwsAccountId}/brands/{BrandId}/publishedversion", path_shape: "DescribeBrandPublishedVersionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes a custom permissions profile.
    rest_operation describe_custom_permissions, "DescribeCustomPermissions", ::AWS::QuickSight::DescribeCustomPermissionsRequest, ::AWS::QuickSight::DescribeCustomPermissionsResponse, "GET", "/accounts/{AwsAccountId}/custom-permissions/{CustomPermissionsName}", path_shape: "DescribeCustomPermissionsRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Provides a summary for a dashboard.
    rest_operation describe_dashboard, "DescribeDashboard", ::AWS::QuickSight::DescribeDashboardRequest, ::AWS::QuickSight::DescribeDashboardResponse, "GET", "/accounts/{AwsAccountId}/dashboards/{DashboardId}", path_shape: "DescribeDashboardRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Provides a detailed description of the definition of a dashboard.
    #
    # **Note:**
    #
    # If you do not need to know details about the content of a dashboard,
    # for instance if you are trying to check the status of a recently
    # created or updated dashboard, use the
    # [`DescribeDashboard`](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_DescribeDashboard.html)
    # instead.
    rest_operation describe_dashboard_definition, "DescribeDashboardDefinition", ::AWS::QuickSight::DescribeDashboardDefinitionRequest, ::AWS::QuickSight::DescribeDashboardDefinitionResponse, "GET", "/accounts/{AwsAccountId}/dashboards/{DashboardId}/definition", path_shape: "DescribeDashboardDefinitionRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Describes read and write permissions for a dashboard.
    rest_operation describe_dashboard_permissions, "DescribeDashboardPermissions", ::AWS::QuickSight::DescribeDashboardPermissionsRequest, ::AWS::QuickSight::DescribeDashboardPermissionsResponse, "GET", "/accounts/{AwsAccountId}/dashboards/{DashboardId}/permissions", path_shape: "DescribeDashboardPermissionsRequest", decode: :response,
      errors: [InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Describes an existing snapshot job.
    #
    # Poll job descriptions after a job starts to know the status of the
    # job. For information on available status codes, see `JobStatus`.
    #
    # **Registered user support**
    #
    # This API can be called as before to get status of a job started by the
    # same Quick Sight user.
    #
    # **Possible error scenarios**
    #
    # Request will fail with an Access Denied error in the following
    # scenarios:
    #
    # - The credentials have expired.
    # - Job has been started by a different user.
    # - Impersonated Quick Sight user doesn't have access to the specified
    #   dashboard in the job.
    rest_operation describe_dashboard_snapshot_job, "DescribeDashboardSnapshotJob", ::AWS::QuickSight::DescribeDashboardSnapshotJobRequest, ::AWS::QuickSight::DescribeDashboardSnapshotJobResponse, "GET", "/accounts/{AwsAccountId}/dashboards/{DashboardId}/snapshot-jobs/{SnapshotJobId}", path_shape: "DescribeDashboardSnapshotJobRequest",
      errors: [AccessDeniedException, InternalFailureException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Describes the result of an existing snapshot job that has finished
    # running.
    #
    # A finished snapshot job will return a `COMPLETED` or `FAILED` status
    # when you poll the job with a `DescribeDashboardSnapshotJob` API call.
    #
    # If the job has not finished running, this operation returns a message
    # that says `Dashboard Snapshot Job with id has not reached a terminal
    # state.`.
    #
    # **Registered user support**
    #
    # This API can be called as before to get the result of a job started by
    # the same Quick Sight user. The result for the user will be returned in
    # `RegisteredUsers` response attribute. The attribute will contain a
    # list with at most one object in it.
    #
    # **Possible error scenarios**
    #
    # The request fails with an Access Denied error in the following
    # scenarios:
    #
    # - The credentials have expired.
    # - The job was started by a different user.
    # - The registered user doesn't have access to the specified dashboard.
    #
    # The request succeeds but the job fails in the following scenarios:
    #
    # - `DASHBOARD_ACCESS_DENIED` - The registered user lost access to the
    #   dashboard.
    # - `CAPABILITY_RESTRICTED` - The registered user is restricted from
    #   exporting data in **all** selected formats.
    #
    # The request succeeds but the response contains an error code in the
    # following scenarios:
    #
    # - `CAPABILITY_RESTRICTED` - The registered user is restricted from
    #   exporting data in **some** selected formats.
    # - `RLS_CHANGED` - Row-level security settings have changed. Re-run the
    #   job with current settings.
    # - `CLS_CHANGED` - Column-level security settings have changed. Re-run
    #   the job with current settings.
    # - `DATASET_DELETED` - The dataset has been deleted. Verify the dataset
    #   exists before re-running the job.
    rest_operation describe_dashboard_snapshot_job_result, "DescribeDashboardSnapshotJobResult", ::AWS::QuickSight::DescribeDashboardSnapshotJobResultRequest, ::AWS::QuickSight::DescribeDashboardSnapshotJobResultResponse, "GET", "/accounts/{AwsAccountId}/dashboards/{DashboardId}/snapshot-jobs/{SnapshotJobId}/result", path_shape: "DescribeDashboardSnapshotJobResultRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Describes an existing dashboard QA configuration.
    rest_operation describe_dashboards_qa_configuration, "DescribeDashboardsQAConfiguration", ::AWS::QuickSight::DescribeDashboardsQAConfigurationRequest, ::AWS::QuickSight::DescribeDashboardsQAConfigurationResponse, "GET", "/accounts/{AwsAccountId}/dashboards-qa-configuration", path_shape: "DescribeDashboardsQAConfigurationRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes a dataset.
    rest_operation describe_data_set, "DescribeDataSet", ::AWS::QuickSight::DescribeDataSetRequest, ::AWS::QuickSight::DescribeDataSetResponse, "GET", "/accounts/{AwsAccountId}/data-sets/{DataSetId}", path_shape: "DescribeDataSetRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes the permissions on a dataset.
    #
    # The permissions resource is
    # 				`arn:aws:quicksight:region:aws-account-id:dataset/data-set-id`.
    rest_operation describe_data_set_permissions, "DescribeDataSetPermissions", ::AWS::QuickSight::DescribeDataSetPermissionsRequest, ::AWS::QuickSight::DescribeDataSetPermissionsResponse, "GET", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/permissions", path_shape: "DescribeDataSetPermissionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes the refresh properties of a dataset.
    rest_operation describe_data_set_refresh_properties, "DescribeDataSetRefreshProperties", ::AWS::QuickSight::DescribeDataSetRefreshPropertiesRequest, ::AWS::QuickSight::DescribeDataSetRefreshPropertiesResponse, "GET", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/refresh-properties", path_shape: "DescribeDataSetRefreshPropertiesRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Describes a data source.
    rest_operation describe_data_source, "DescribeDataSource", ::AWS::QuickSight::DescribeDataSourceRequest, ::AWS::QuickSight::DescribeDataSourceResponse, "GET", "/accounts/{AwsAccountId}/data-sources/{DataSourceId}", path_shape: "DescribeDataSourceRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes the resource permissions for a data source.
    rest_operation describe_data_source_permissions, "DescribeDataSourcePermissions", ::AWS::QuickSight::DescribeDataSourcePermissionsRequest, ::AWS::QuickSight::DescribeDataSourcePermissionsResponse, "GET", "/accounts/{AwsAccountId}/data-sources/{DataSourceId}/permissions", path_shape: "DescribeDataSourcePermissionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes a Amazon Q Business application that is linked to an Quick
    # Sight account.
    rest_operation describe_default_q_business_application, "DescribeDefaultQBusinessApplication", ::AWS::QuickSight::DescribeDefaultQBusinessApplicationRequest, ::AWS::QuickSight::DescribeDefaultQBusinessApplicationResponse, "GET", "/accounts/{AwsAccountId}/default-qbusiness-application", path_shape: "DescribeDefaultQBusinessApplicationRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes the full configuration of a DLP setting in an Amazon Web
    # Services account.
    rest_operation describe_dlp_setting, "DescribeDlpSetting", ::AWS::QuickSight::DescribeDlpSettingRequest, ::AWS::QuickSight::DescribeDlpSettingResponse, "GET", "/accounts/{AwsAccountId}/data-loss-prevention/settings/{DlpSettingId}", path_shape: "DescribeDlpSettingRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns the full details of a flow for the latest version of the
    # requested publish state.
    rest_operation describe_flow, "DescribeFlow", ::AWS::QuickSight::DescribeFlowRequest, ::AWS::QuickSight::DescribeFlowResponse, "GET", "/accounts/{AwsAccountId}/flows/{FlowId}", path_shape: "DescribeFlowRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes a folder.
    rest_operation describe_folder, "DescribeFolder", ::AWS::QuickSight::DescribeFolderRequest, ::AWS::QuickSight::DescribeFolderResponse, "GET", "/accounts/{AwsAccountId}/folders/{FolderId}", path_shape: "DescribeFolderRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Describes permissions for a folder.
    rest_operation describe_folder_permissions, "DescribeFolderPermissions", ::AWS::QuickSight::DescribeFolderPermissionsRequest, ::AWS::QuickSight::DescribeFolderPermissionsResponse, "GET", "/accounts/{AwsAccountId}/folders/{FolderId}/permissions", path_shape: "DescribeFolderPermissionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Describes the folder resolved permissions. Permissions consists of
    # both folder direct permissions and the inherited permissions from the
    # ancestor folders.
    rest_operation describe_folder_resolved_permissions, "DescribeFolderResolvedPermissions", ::AWS::QuickSight::DescribeFolderResolvedPermissionsRequest, ::AWS::QuickSight::DescribeFolderResolvedPermissionsResponse, "GET", "/accounts/{AwsAccountId}/folders/{FolderId}/resolved-permissions", path_shape: "DescribeFolderResolvedPermissionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Returns an Amazon Quick Sight group's description and Amazon Resource
    # Name (ARN).
    rest_operation describe_group, "DescribeGroup", ::AWS::QuickSight::DescribeGroupRequest, ::AWS::QuickSight::DescribeGroupResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/groups/{GroupName}", path_shape: "DescribeGroupRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Use the `DescribeGroupMembership` operation to determine if a user is
    # a 			member of the specified group. If the user exists and is a member
    # of the specified 			group, an associated `GroupMember` object is
    # returned.
    rest_operation describe_group_membership, "DescribeGroupMembership", ::AWS::QuickSight::DescribeGroupMembershipRequest, ::AWS::QuickSight::DescribeGroupMembershipResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/groups/{GroupName}/members/{MemberName}", path_shape: "DescribeGroupMembershipRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Describes an existing IAM policy assignment, as specified by the
    # 			assignment name.
    rest_operation describe_iam_policy_assignment, "DescribeIAMPolicyAssignment", ::AWS::QuickSight::DescribeIAMPolicyAssignmentRequest, ::AWS::QuickSight::DescribeIAMPolicyAssignmentResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/iam-policy-assignments/{AssignmentName}", path_shape: "DescribeIAMPolicyAssignmentRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes an inbound connector.
    rest_operation describe_inbound_connector, "DescribeInboundConnector", ::AWS::QuickSight::DescribeInboundConnectorRequest, ::AWS::QuickSight::DescribeInboundConnectorResponse, "GET", "/accounts/{AwsAccountId}/inbound-connectors/{InboundConnectorId}", path_shape: "DescribeInboundConnectorRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes a SPICE ingestion.
    rest_operation describe_ingestion, "DescribeIngestion", ::AWS::QuickSight::DescribeIngestionRequest, ::AWS::QuickSight::DescribeIngestionResponse, "GET", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/ingestions/{IngestionId}", path_shape: "DescribeIngestionRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Provides a summary and status of IP rules.
    rest_operation describe_ip_restriction, "DescribeIpRestriction", ::AWS::QuickSight::DescribeIpRestrictionRequest, ::AWS::QuickSight::DescribeIpRestrictionResponse, "GET", "/accounts/{AwsAccountId}/ip-restriction", path_shape: "DescribeIpRestrictionRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes all customer managed key registrations in a Quick Sight
    # account.
    rest_operation describe_key_registration, "DescribeKeyRegistration", ::AWS::QuickSight::DescribeKeyRegistrationRequest, ::AWS::QuickSight::DescribeKeyRegistrationResponse, "GET", "/accounts/{AwsAccountId}/key-registration", path_shape: "DescribeKeyRegistrationRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ThrottlingException]

    # Describes a knowledge base.
    rest_operation describe_knowledge_base, "DescribeKnowledgeBase", ::AWS::QuickSight::DescribeKnowledgeBaseRequest, ::AWS::QuickSight::DescribeKnowledgeBaseResponse, "GET", "/v1/accounts/{AwsAccountId}/knowledge-bases/{KnowledgeBaseId}", path_shape: "DescribeKnowledgeBaseRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes the resource permissions for a knowledge base.
    rest_operation describe_knowledge_base_permissions, "DescribeKnowledgeBasePermissions", ::AWS::QuickSight::DescribeKnowledgeBasePermissionsRequest, ::AWS::QuickSight::DescribeKnowledgeBasePermissionsResponse, "GET", "/v1/accounts/{AwsAccountId}/knowledge-bases/{KnowledgeBaseId}/permissions", path_shape: "DescribeKnowledgeBasePermissionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Describes the refresh schedule for an Amazon Quick Sight knowledge
    # base, including the schedule's frequency, start time, and state.
    rest_operation describe_knowledge_base_refresh_schedule, "DescribeKnowledgeBaseRefreshSchedule", ::AWS::QuickSight::DescribeKnowledgeBaseRefreshScheduleRequest, ::AWS::QuickSight::DescribeKnowledgeBaseRefreshScheduleResponse, "GET", "/v1/accounts/{AwsAccountId}/knowledge-bases/{KnowledgeBaseId}/kb-refresh-schedules/{ScheduleId}", path_shape: "DescribeKnowledgeBaseRefreshScheduleRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Describes the properties of an existing limits profile.
    rest_operation describe_limits_profile, "DescribeLimitsProfile", ::AWS::QuickSight::DescribeLimitsProfileRequest, ::AWS::QuickSight::DescribeLimitsProfileResponse, "GET", "/governance/limits/accounts/{accountId}/profiles/{profileId}", path_shape: "DescribeLimitsProfileRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes the current namespace.
    rest_operation describe_namespace, "DescribeNamespace", ::AWS::QuickSight::DescribeNamespaceRequest, ::AWS::QuickSight::DescribeNamespaceResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}", path_shape: "DescribeNamespaceRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Describes an OAuthClientApplication.
    rest_operation describe_o_auth_client_application, "DescribeOAuthClientApplication", ::AWS::QuickSight::DescribeOAuthClientApplicationRequest, ::AWS::QuickSight::DescribeOAuthClientApplicationResponse, "GET", "/accounts/{AwsAccountId}/oauth-client-applications/{OAuthClientApplicationId}", path_shape: "DescribeOAuthClientApplicationRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes a personalization configuration.
    rest_operation describe_q_personalization_configuration, "DescribeQPersonalizationConfiguration", ::AWS::QuickSight::DescribeQPersonalizationConfigurationRequest, ::AWS::QuickSight::DescribeQPersonalizationConfigurationResponse, "GET", "/accounts/{AwsAccountId}/q-personalization-configuration", path_shape: "DescribeQPersonalizationConfigurationRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes the state of a Quick Sight Q Search configuration.
    rest_operation describe_quick_sight_q_search_configuration, "DescribeQuickSightQSearchConfiguration", ::AWS::QuickSight::DescribeQuickSightQSearchConfigurationRequest, ::AWS::QuickSight::DescribeQuickSightQSearchConfigurationResponse, "GET", "/accounts/{AwsAccountId}/quicksight-q-search-configuration", path_shape: "DescribeQuickSightQSearchConfigurationRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Provides a summary of a refresh schedule.
    rest_operation describe_refresh_schedule, "DescribeRefreshSchedule", ::AWS::QuickSight::DescribeRefreshScheduleRequest, ::AWS::QuickSight::DescribeRefreshScheduleResponse, "GET", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/refresh-schedules/{ScheduleId}", path_shape: "DescribeRefreshScheduleRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Describes the service role configuration for your Amazon Quick Sight
    # account.
    #
    # Call this operation in the Amazon Web Services Region where your
    # Amazon Quick Sight account is registered (the home Region).
    rest_operation describe_resource_permissions, "DescribeResourcePermissions", ::AWS::QuickSight::DescribeResourcePermissionsRequest, ::AWS::QuickSight::DescribeResourcePermissionsResponse, "GET", "/accounts/{AwsAccountId}/account-resource-permissions", path_shape: "DescribeResourcePermissionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes all custom permissions that are mapped to a role.
    rest_operation describe_role_custom_permission, "DescribeRoleCustomPermission", ::AWS::QuickSight::DescribeRoleCustomPermissionRequest, ::AWS::QuickSight::DescribeRoleCustomPermissionResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/roles/{Role}/custom-permission", path_shape: "DescribeRoleCustomPermissionRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Describes the self-upgrade configuration for a Quick account.
    rest_operation describe_self_upgrade_configuration, "DescribeSelfUpgradeConfiguration", ::AWS::QuickSight::DescribeSelfUpgradeConfigurationRequest, ::AWS::QuickSight::DescribeSelfUpgradeConfigurationResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/self-upgrade-configuration", path_shape: "DescribeSelfUpgradeConfigurationRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Describes an Amazon QuickSight space.
    rest_operation describe_space, "DescribeSpace", ::AWS::QuickSight::DescribeSpaceRequest, ::AWS::QuickSight::DescribeSpaceResponse, "GET", "/v1/accounts/{AwsAccountId}/spaces/{SpaceId}", path_shape: "DescribeSpaceRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes the permissions for an Amazon QuickSight space.
    rest_operation describe_space_permissions, "DescribeSpacePermissions", ::AWS::QuickSight::DescribeSpacePermissionsRequest, ::AWS::QuickSight::DescribeSpacePermissionsResponse, "GET", "/v1/accounts/{AwsAccountId}/spaces/{SpaceId}/permissions", path_shape: "DescribeSpacePermissionsRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes a template's metadata.
    rest_operation describe_template, "DescribeTemplate", ::AWS::QuickSight::DescribeTemplateRequest, ::AWS::QuickSight::DescribeTemplateResponse, "GET", "/accounts/{AwsAccountId}/templates/{TemplateId}", path_shape: "DescribeTemplateRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Describes the template alias for a template.
    rest_operation describe_template_alias, "DescribeTemplateAlias", ::AWS::QuickSight::DescribeTemplateAliasRequest, ::AWS::QuickSight::DescribeTemplateAliasResponse, "GET", "/accounts/{AwsAccountId}/templates/{TemplateId}/aliases/{AliasName}", path_shape: "DescribeTemplateAliasRequest", decode: :response,
      errors: [InternalFailureException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Provides a detailed description of the definition of a template.
    #
    # **Note:**
    #
    # If you do not need to know details about the content of a template,
    # for instance if you 				are trying to check the status of a recently
    # created or updated template, use the
    # 				[`DescribeTemplate`](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_DescribeTemplate.html)
    # instead.
    rest_operation describe_template_definition, "DescribeTemplateDefinition", ::AWS::QuickSight::DescribeTemplateDefinitionRequest, ::AWS::QuickSight::DescribeTemplateDefinitionResponse, "GET", "/accounts/{AwsAccountId}/templates/{TemplateId}/definition", path_shape: "DescribeTemplateDefinitionRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Describes read and write permissions on a template.
    rest_operation describe_template_permissions, "DescribeTemplatePermissions", ::AWS::QuickSight::DescribeTemplatePermissionsRequest, ::AWS::QuickSight::DescribeTemplatePermissionsResponse, "GET", "/accounts/{AwsAccountId}/templates/{TemplateId}/permissions", path_shape: "DescribeTemplatePermissionsRequest", decode: :response,
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Describes a theme.
    rest_operation describe_theme, "DescribeTheme", ::AWS::QuickSight::DescribeThemeRequest, ::AWS::QuickSight::DescribeThemeResponse, "GET", "/accounts/{AwsAccountId}/themes/{ThemeId}", path_shape: "DescribeThemeRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Describes the alias for a theme.
    rest_operation describe_theme_alias, "DescribeThemeAlias", ::AWS::QuickSight::DescribeThemeAliasRequest, ::AWS::QuickSight::DescribeThemeAliasResponse, "GET", "/accounts/{AwsAccountId}/themes/{ThemeId}/aliases/{AliasName}", path_shape: "DescribeThemeAliasRequest", decode: :response,
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Describes the read and write permissions for a theme.
    rest_operation describe_theme_permissions, "DescribeThemePermissions", ::AWS::QuickSight::DescribeThemePermissionsRequest, ::AWS::QuickSight::DescribeThemePermissionsResponse, "GET", "/accounts/{AwsAccountId}/themes/{ThemeId}/permissions", path_shape: "DescribeThemePermissionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Describes a topic.
    rest_operation describe_topic, "DescribeTopic", ::AWS::QuickSight::DescribeTopicRequest, ::AWS::QuickSight::DescribeTopicResponse, "GET", "/accounts/{AwsAccountId}/topics/{TopicId}", path_shape: "DescribeTopicRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes the permissions of a topic.
    rest_operation describe_topic_permissions, "DescribeTopicPermissions", ::AWS::QuickSight::DescribeTopicPermissionsRequest, ::AWS::QuickSight::DescribeTopicPermissionsResponse, "GET", "/accounts/{AwsAccountId}/topics/{TopicId}/permissions", path_shape: "DescribeTopicPermissionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes the permissions of a topic.
    rest_operation describe_topic_permissions_v2, "DescribeTopicPermissionsV2", ::AWS::QuickSight::DescribeTopicPermissionsV2Request, ::AWS::QuickSight::DescribeTopicPermissionsV2Response, "GET", "/accounts/{AwsAccountId}/topicsV2/{TopicId}/permissions", path_shape: "DescribeTopicPermissionsV2Request", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Describes the status of a topic refresh.
    rest_operation describe_topic_refresh, "DescribeTopicRefresh", ::AWS::QuickSight::DescribeTopicRefreshRequest, ::AWS::QuickSight::DescribeTopicRefreshResponse, "GET", "/accounts/{AwsAccountId}/topics/{TopicId}/refresh/{RefreshId}", path_shape: "DescribeTopicRefreshRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Deletes a topic refresh schedule.
    rest_operation describe_topic_refresh_schedule, "DescribeTopicRefreshSchedule", ::AWS::QuickSight::DescribeTopicRefreshScheduleRequest, ::AWS::QuickSight::DescribeTopicRefreshScheduleResponse, "GET", "/accounts/{AwsAccountId}/topics/{TopicId}/schedules/{DatasetId}", path_shape: "DescribeTopicRefreshScheduleRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Describes a Q topic.
    rest_operation describe_topic_v2, "DescribeTopicV2", ::AWS::QuickSight::DescribeTopicV2Request, ::AWS::QuickSight::DescribeTopicV2Response, "GET", "/accounts/{AwsAccountId}/topicsV2/{TopicId}", path_shape: "DescribeTopicV2Request", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Returns information about a user, given the user name.
    rest_operation describe_user, "DescribeUser", ::AWS::QuickSight::DescribeUserRequest, ::AWS::QuickSight::DescribeUserResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/users/{UserName}", path_shape: "DescribeUserRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Describes a VPC connection.
    rest_operation describe_vpc_connection, "DescribeVPCConnection", ::AWS::QuickSight::DescribeVPCConnectionRequest, ::AWS::QuickSight::DescribeVPCConnectionResponse, "GET", "/accounts/{AwsAccountId}/vpc-connections/{VPCConnectionId}", path_shape: "DescribeVPCConnectionRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Generates an embed URL that you can use to embed an Quick dashboard or
    # visual in your website, without having to register any reader users.
    # Before you use this action, make sure that you have configured the
    # dashboards and permissions.
    #
    # The following rules apply to the generated URL:
    #
    # - It contains a temporary bearer token. It is valid for 5 minutes
    #   after it is generated. Once redeemed within this period, it cannot
    #   be re-used again.
    # - The URL validity period should not be confused with the actual
    #   session lifetime that can be customized using the
    #   `SessionLifetimeInMinutes` parameter. The resulting user session is
    #   valid for 15 minutes (minimum) to 10 hours (maximum). The default
    #   session duration is 10 hours.
    # - You are charged only when the URL is used or there is interaction
    #   with Quick.
    #
    # For more information, see [Embedded
    # Analytics](https://docs.aws.amazon.com/quicksight/latest/user/embedded-analytics.html)
    # in the *Quick User Guide*.
    #
    # For more information about the high-level steps for embedding and for
    # an interactive demo of the ways you can customize embedding, visit the
    # [Quick Developer
    # Portal](https://docs.aws.amazon.com/quicksight/latest/user/quicksight-dev-portal.html).
    rest_operation generate_embed_url_for_anonymous_user, "GenerateEmbedUrlForAnonymousUser", ::AWS::QuickSight::GenerateEmbedUrlForAnonymousUserRequest, ::AWS::QuickSight::GenerateEmbedUrlForAnonymousUserResponse, "POST", "/accounts/{AwsAccountId}/embed-url/anonymous-user", path_shape: "GenerateEmbedUrlForAnonymousUserRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, SessionLifetimeInMinutesInvalidException, ThrottlingException, UnsupportedPricingPlanException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Generates an embed URL that you can use to embed an Quick experience
    # in your website. This action can be used for any type of user
    # registered in an Quick account. Before you use this action, make sure
    # that you have configured the relevant Quick resource and permissions.
    #
    # The following rules apply to the generated URL:
    #
    # - It contains a temporary bearer token. It is valid for 5 minutes
    #   after it is generated. Once redeemed within this period, it cannot
    #   be re-used again.
    # - The URL validity period should not be confused with the actual
    #   session lifetime that can be customized using the
    #   `SessionLifetimeInMinutes` parameter. The resulting user session is
    #   valid for 15 minutes (minimum) to 10 hours (maximum). The default
    #   session duration is 10 hours.
    # - You are charged only when the URL is used or there is interaction
    #   with Quick.
    #
    # For more information, see [Embedded
    # Analytics](https://docs.aws.amazon.com/quicksight/latest/user/embedded-analytics.html)
    # in the *Quick User Guide*.
    #
    # For more information about the high-level steps for embedding and for
    # an interactive demo of the ways you can customize embedding, visit the
    # [Quick Developer
    # Portal](https://docs.aws.amazon.com/quicksight/latest/user/quicksight-dev-portal.html).
    rest_operation generate_embed_url_for_registered_user, "GenerateEmbedUrlForRegisteredUser", ::AWS::QuickSight::GenerateEmbedUrlForRegisteredUserRequest, ::AWS::QuickSight::GenerateEmbedUrlForRegisteredUserResponse, "POST", "/accounts/{AwsAccountId}/embed-url/registered-user", path_shape: "GenerateEmbedUrlForRegisteredUserRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, QuickSightUserNotFoundException, ResourceNotFoundException, SessionLifetimeInMinutesInvalidException, ThrottlingException, UnsupportedPricingPlanException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Generates an embed URL that you can use to embed an Amazon Quick Sight
    # experience in your website. This action can be used for any type of
    # user that is registered in an Amazon Quick Sight account that uses IAM
    # Identity Center for authentication. This API requires
    # [identity-enhanced IAM Role
    # sessions](https://docs.aws.amazon.com/singlesignon/latest/userguide/trustedidentitypropagation-overview.html#types-identity-enhanced-iam-role-sessions)
    # for the authenticated user that the API call is being made for.
    #
    # This API uses [trusted identity
    # propagation](https://docs.aws.amazon.com/singlesignon/latest/userguide/trustedidentitypropagation.html)
    # to ensure that an end user is authenticated and receives the embed URL
    # that is specific to that user. The IAM Identity Center application
    # that the user has logged into needs to have [trusted Identity
    # Propagation enabled for Amazon Quick
    # Sight](https://docs.aws.amazon.com/singlesignon/latest/userguide/trustedidentitypropagation-using-customermanagedapps-specify-trusted-apps.html)
    # with the scope value set to `quicksight:read`. Before you use this
    # action, make sure that you have configured the relevant Amazon Quick
    # Sight resource and permissions.
    rest_operation generate_embed_url_for_registered_user_with_identity, "GenerateEmbedUrlForRegisteredUserWithIdentity", ::AWS::QuickSight::GenerateEmbedUrlForRegisteredUserWithIdentityRequest, ::AWS::QuickSight::GenerateEmbedUrlForRegisteredUserWithIdentityResponse, "POST", "/accounts/{AwsAccountId}/embed-url/registered-user-with-identity", path_shape: "GenerateEmbedUrlForRegisteredUserWithIdentityRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, QuickSightUserNotFoundException, ResourceNotFoundException, SessionLifetimeInMinutesInvalidException, ThrottlingException, UnsupportedPricingPlanException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Generates a temporary session URL and authorization code(bearer token)
    # that you can use to embed an Amazon Quick Sight read-only dashboard in
    # your website or application. Before you use this command, make sure
    # that you have configured the dashboards and permissions.
    #
    # Currently, you can use `GetDashboardEmbedURL` only from the server,
    # not from the user's browser. The following rules apply to the
    # generated URL:
    #
    # - They must be used together.
    # - They can be used one time only.
    # - They are valid for 5 minutes after you run this command.
    # - You are charged only when the URL is used or there is interaction
    #   with Quick.
    # - The resulting user session is valid for 15 minutes (default) up to
    #   10 hours (maximum). You can use the optional
    #   `SessionLifetimeInMinutes` parameter to customize session duration.
    #
    # For more information, see [Embedding Analytics Using
    # GetDashboardEmbedUrl](https://docs.aws.amazon.com/quicksight/latest/user/embedded-analytics-deprecated.html)
    # in the *Quick User Guide*.
    #
    # For more information about the high-level steps for embedding and for
    # an interactive demo of the ways you can customize embedding, visit the
    # [Quick Developer
    # Portal](https://docs.aws.amazon.com/quicksight/latest/user/quicksight-dev-portal.html).
    rest_operation get_dashboard_embed_url, "GetDashboardEmbedUrl", ::AWS::QuickSight::GetDashboardEmbedUrlRequest, ::AWS::QuickSight::GetDashboardEmbedUrlResponse, "GET", "/accounts/{AwsAccountId}/dashboards/{DashboardId}/embed-url", path_shape: "GetDashboardEmbedUrlRequest", decode: :response,
      errors: [AccessDeniedException, DomainNotWhitelistedException, IdentityTypeNotSupportedException, InternalFailureException, InvalidParameterValueException, QuickSightUserNotFoundException, ResourceExistsException, ResourceNotFoundException, SessionLifetimeInMinutesInvalidException, ThrottlingException, UnsupportedPricingPlanException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Retrieves the metadata of a flow, not including its definition
    # specifying the steps.
    rest_operation get_flow_metadata, "GetFlowMetadata", ::AWS::QuickSight::GetFlowMetadataRequest, ::AWS::QuickSight::GetFlowMetadataResponse, "GET", "/accounts/{AwsAccountId}/flows/{FlowId}/metadata", path_shape: "GetFlowMetadataInput", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ThrottlingException]

    # Get permissions for a flow.
    rest_operation get_flow_permissions, "GetFlowPermissions", ::AWS::QuickSight::GetFlowPermissionsRequest, ::AWS::QuickSight::GetFlowPermissionsResponse, "GET", "/accounts/{AwsAccountId}/flows/{FlowId}/permissions", path_shape: "GetFlowPermissionsInput", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ThrottlingException]

    # Retrieves the identity context for a Quick Sight user in a specified
    # namespace, allowing you to obtain identity tokens that can be used
    # with identity-enhanced IAM role sessions to call identity-aware APIs.
    #
    # Currently, you can call the following APIs with identity-enhanced
    # Credentials
    #
    # - [StartDashboardSnapshotJob](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_StartDashboardSnapshotJob.html)
    # - [DescribeDashboardSnapshotJob](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_DescribeDashboardSnapshotJob.html)
    # - [DescribeDashboardSnapshotJobResult](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_DescribeDashboardSnapshotJobResult.html)
    #
    # **Supported Authentication Methods**
    #
    # This API supports Quick Sight native users, IAM federated users, and
    # Active Directory users. For Quick Sight users authenticated by Amazon
    # Web Services Identity Center, see [Identity Center documentation on
    # identity-enhanced IAM role
    # sessions](https://docs.aws.amazon.com/singlesignon/latest/userguide/trustedidentitypropagation-identity-enhanced-iam-role-sessions.html).
    #
    # **Supported Regions**
    #
    # The GetIdentityContext API works only in regions that support at least
    # one of these identity types:
    #
    # - Amazon Quick Sight native identity
    # - IAM federated identity
    # - Active Directory
    #
    # To use this API successfully, call it in the same region where your
    # user's identity resides. For example, if your user's identity is in
    # us-east-1, make the API call in us-east-1. For more information about
    # managing identities in Amazon Quick Sight, see [Identity and access
    # management in Amazon Quick
    # Sight](https://docs.aws.amazon.com/quicksight/latest/userguide/identity.html)
    # in the Amazon Quick Sight User Guide.
    #
    # **Getting Identity-Enhanced Credentials**
    #
    # To obtain identity-enhanced credentials, follow these steps:
    #
    # - Call the GetIdentityContext API to retrieve an identity token for
    #   the specified user.
    # - Use the identity token with the [STS AssumeRole
    #   API](https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRole.html)
    #   to obtain identity-enhanced IAM role session credentials.
    #
    # **Usage with STS AssumeRole**
    #
    # The identity token returned by this API should be used with the STS
    # AssumeRole API to obtain credentials for an identity-enhanced IAM role
    # session. When calling AssumeRole, include the identity token in the
    # `ProvidedContexts` parameter with `ProviderArn` set to
    # `arn:aws:iam::aws:contextProvider/QuickSight` and `ContextAssertion`
    # set to the identity token received from this API.
    #
    # The assumed role must allow the `sts:SetContext` action in addition to
    # `sts:AssumeRole` in its trust relationship policy. The trust policy
    # should include both actions for the principal that will be assuming
    # the role.
    rest_operation get_identity_context, "GetIdentityContext", ::AWS::QuickSight::GetIdentityContextRequest, ::AWS::QuickSight::GetIdentityContextResponse, "POST", "/accounts/{AwsAccountId}/identity-context", path_shape: "GetIdentityContextRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Describes the policy of the specified type that an Amazon Quick Sight
    # principal has. If the principal has no policy of that type, the
    # response contains no policy details.
    rest_operation get_policy_assignment, "GetPolicyAssignment", ::AWS::QuickSight::GetPolicyAssignmentRequest, ::AWS::QuickSight::GetPolicyAssignmentResponse, "GET", "/governance-policy-mgmt/accounts/{AccountId}/policy-assignments", path_shape: "GetPolicyAssignmentRequest",
      errors: [AccessDeniedException, InternalFailureException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Generates a session URL and authorization code that you can use to
    # embed the Amazon Amazon Quick Sight console in your web server code.
    # Use `GetSessionEmbedUrl` where you want to provide an authoring portal
    # that allows users to create data sources, datasets, analyses, and
    # dashboards. The users who access an embedded Amazon Quick Sight
    # console need belong to the author or admin security cohort. If you
    # want to restrict permissions to some of these features, add a custom
    # permissions profile to the user with the `UpdateUser` API operation.
    # Use `RegisterUser` API operation to add a new user with a custom
    # permission profile attached. For more information, see the following
    # sections in the *Quick User Guide*:
    #
    # - [Embedding
    #   Analytics](https://docs.aws.amazon.com/quicksight/latest/user/embedded-analytics.html)
    # - [Customizing Access to the Quick
    #   Console](https://docs.aws.amazon.com/quicksight/latest/user/customizing-permissions-to-the-quicksight-console.html)
    rest_operation get_session_embed_url, "GetSessionEmbedUrl", ::AWS::QuickSight::GetSessionEmbedUrlRequest, ::AWS::QuickSight::GetSessionEmbedUrlResponse, "GET", "/accounts/{AwsAccountId}/session-embed-url", path_shape: "GetSessionEmbedUrlRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, QuickSightUserNotFoundException, ResourceExistsException, ResourceNotFoundException, SessionLifetimeInMinutesInvalidException, ThrottlingException, UnsupportedUserEditionException],
      traits: {response_contains_sensitive: true}

    # Lists the access control applications in a Quick Sight account in the
    # current Amazon Web Services Region. You can filter the results by
    # namespace. Quick Sight paginates the results. To retrieve additional
    # results, use the `NextToken` parameter.
    rest_operation list_access_control_applications, "ListAccessControlApplications", ::AWS::QuickSight::ListAccessControlApplicationsRequest, ::AWS::QuickSight::ListAccessControlApplicationsResponse, "GET", "/accounts/{AwsAccountId}/access-control-applications", path_shape: "ListAccessControlApplicationsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Lists all action connectors in the specified Amazon Web Services
    # account. Returns summary information for each connector including its
    # name, type, creation time, and status.
    rest_operation list_action_connectors, "ListActionConnectors", ::AWS::QuickSight::ListActionConnectorsRequest, ::AWS::QuickSight::ListActionConnectorsResponse, "GET", "/accounts/{AwsAccountId}/action-connectors", path_shape: "ListActionConnectorsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Lists all agents in an Amazon QuickSight account.
    rest_operation list_agents, "ListAgents", ::AWS::QuickSight::ListAgentsRequest, ::AWS::QuickSight::ListAgentsResponse, "GET", "/accounts/{AwsAccountId}/agents", path_shape: "ListAgentsRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, PreconditionNotMetException, ThrottlingException, UnsupportedUserEditionException]

    # Lists Amazon Quick Sight analyses that exist in the specified Amazon
    # Web Services account.
    rest_operation list_analyses, "ListAnalyses", ::AWS::QuickSight::ListAnalysesRequest, ::AWS::QuickSight::ListAnalysesResponse, "GET", "/accounts/{AwsAccountId}/analyses", path_shape: "ListAnalysesRequest", decode: :response,
      errors: [InternalFailureException, InvalidNextTokenException, ThrottlingException, UnsupportedUserEditionException]

    # Lists all approval policies in the specified Quick Sight account. The
    # results are paginated. If the response includes a `NextToken` value,
    # pass it in a subsequent call to retrieve the next set of results.
    rest_operation list_approval_policies, "ListApprovalPolicies", ::AWS::QuickSight::ListApprovalPoliciesRequest, ::AWS::QuickSight::ListApprovalPoliciesResponse, "GET", "/governance/approvalworkflows/policies",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Lists the apps in an Amazon Web Services account. Results are
    # paginated; use the `NextToken` parameter to retrieve additional
    # results.
    rest_operation list_apps, "ListApps", ::AWS::QuickSight::ListAppsRequest, ::AWS::QuickSight::ListAppsResponse, "GET", "/accounts/{AwsAccountId}/apps", path_shape: "ListAppsRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterException, ThrottlingException]

    # Lists all asset bundle export jobs that have been taken place in the
    # last 14 days. Jobs created more than 14 days ago are deleted forever
    # and are not returned. If you are using the same job ID for multiple
    # jobs, `ListAssetBundleExportJobs` only returns the most recent job
    # that uses the repeated job ID.
    rest_operation list_asset_bundle_export_jobs, "ListAssetBundleExportJobs", ::AWS::QuickSight::ListAssetBundleExportJobsRequest, ::AWS::QuickSight::ListAssetBundleExportJobsResponse, "GET", "/accounts/{AwsAccountId}/asset-bundle-export-jobs", path_shape: "ListAssetBundleExportJobsRequest", decode: :response,
      errors: [AccessDeniedException, InvalidNextTokenException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Lists all asset bundle import jobs that have taken place in the last
    # 14 days. Jobs created more than 14 days ago are deleted forever and
    # are not returned. If you are using the same job ID for multiple jobs,
    # `ListAssetBundleImportJobs` only returns the most recent job that uses
    # the repeated job ID.
    rest_operation list_asset_bundle_import_jobs, "ListAssetBundleImportJobs", ::AWS::QuickSight::ListAssetBundleImportJobsRequest, ::AWS::QuickSight::ListAssetBundleImportJobsResponse, "GET", "/accounts/{AwsAccountId}/asset-bundle-import-jobs", path_shape: "ListAssetBundleImportJobsRequest", decode: :response,
      errors: [AccessDeniedException, InvalidNextTokenException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Lists all brands in an Quick Sight account.
    rest_operation list_brands, "ListBrands", ::AWS::QuickSight::ListBrandsRequest, ::AWS::QuickSight::ListBrandsResponse, "GET", "/accounts/{AwsAccountId}/brands", path_shape: "ListBrandsRequest",
      errors: [AccessDeniedException, InternalServerException, InvalidRequestException, ThrottlingException]

    # Returns a list of all the custom permissions profiles.
    rest_operation list_custom_permissions, "ListCustomPermissions", ::AWS::QuickSight::ListCustomPermissionsRequest, ::AWS::QuickSight::ListCustomPermissionsResponse, "GET", "/accounts/{AwsAccountId}/custom-permissions", path_shape: "ListCustomPermissionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Lists dashboards in an Amazon Web Services account.
    rest_operation list_dashboards, "ListDashboards", ::AWS::QuickSight::ListDashboardsRequest, ::AWS::QuickSight::ListDashboardsResponse, "GET", "/accounts/{AwsAccountId}/dashboards", path_shape: "ListDashboardsRequest", decode: :response,
      errors: [InternalFailureException, InvalidNextTokenException, ThrottlingException, UnsupportedUserEditionException]

    # Lists all the versions of the dashboards in the Amazon Quick Sight
    # subscription.
    rest_operation list_dashboard_versions, "ListDashboardVersions", ::AWS::QuickSight::ListDashboardVersionsRequest, ::AWS::QuickSight::ListDashboardVersionsResponse, "GET", "/accounts/{AwsAccountId}/dashboards/{DashboardId}/versions", path_shape: "ListDashboardVersionsRequest", decode: :response,
      errors: [InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Lists all of the datasets belonging to the current Amazon Web Services
    # account in an 				Amazon Web Services Region.
    #
    # The permissions resource is
    # 				`arn:aws:quicksight:region:aws-account-id:dataset/*`.
    rest_operation list_data_sets, "ListDataSets", ::AWS::QuickSight::ListDataSetsRequest, ::AWS::QuickSight::ListDataSetsResponse, "GET", "/accounts/{AwsAccountId}/data-sets", path_shape: "ListDataSetsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ThrottlingException]

    # Lists data sources in current Amazon Web Services Region that belong
    # to this Amazon Web Services account.
    rest_operation list_data_sources, "ListDataSources", ::AWS::QuickSight::ListDataSourcesRequest, ::AWS::QuickSight::ListDataSourcesResponse, "GET", "/accounts/{AwsAccountId}/data-sources", path_shape: "ListDataSourcesRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ThrottlingException]

    # Lists all DLP settings in an Amazon Web Services account.
    rest_operation list_dlp_settings, "ListDlpSettings", ::AWS::QuickSight::ListDlpSettingsRequest, ::AWS::QuickSight::ListDlpSettingsResponse, "GET", "/accounts/{AwsAccountId}/data-loss-prevention/settings", path_shape: "ListDlpSettingsRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ThrottlingException]

    # Lists flows in an Amazon Web Services account.
    rest_operation list_flows, "ListFlows", ::AWS::QuickSight::ListFlowsRequest, ::AWS::QuickSight::ListFlowsResponse, "GET", "/accounts/{AwsAccountId}/flows", path_shape: "ListFlowsInput", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ThrottlingException]

    # List all assets (`DASHBOARD`, `ANALYSIS`, and `DATASET`) in a folder.
    rest_operation list_folder_members, "ListFolderMembers", ::AWS::QuickSight::ListFolderMembersRequest, ::AWS::QuickSight::ListFolderMembersResponse, "GET", "/accounts/{AwsAccountId}/folders/{FolderId}/members", path_shape: "ListFolderMembersRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Lists all folders in an account.
    rest_operation list_folders, "ListFolders", ::AWS::QuickSight::ListFoldersRequest, ::AWS::QuickSight::ListFoldersResponse, "GET", "/accounts/{AwsAccountId}/folders", path_shape: "ListFoldersRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # List all folders that a resource is a member of.
    rest_operation list_folders_for_resource, "ListFoldersForResource", ::AWS::QuickSight::ListFoldersForResourceRequest, ::AWS::QuickSight::ListFoldersForResourceResponse, "GET", "/accounts/{AwsAccountId}/resource/{ResourceArn}/folders", path_shape: "ListFoldersForResourceRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Lists member users in a group.
    rest_operation list_group_memberships, "ListGroupMemberships", ::AWS::QuickSight::ListGroupMembershipsRequest, ::AWS::QuickSight::ListGroupMembershipsResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/groups/{GroupName}/members", path_shape: "ListGroupMembershipsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Lists all user groups in Amazon Quick Sight.
    rest_operation list_groups, "ListGroups", ::AWS::QuickSight::ListGroupsRequest, ::AWS::QuickSight::ListGroupsResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/groups", path_shape: "ListGroupsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Lists the 			IAM policy assignments in the current Amazon Quick Sight
    # 			account.
    rest_operation list_iam_policy_assignments, "ListIAMPolicyAssignments", ::AWS::QuickSight::ListIAMPolicyAssignmentsRequest, ::AWS::QuickSight::ListIAMPolicyAssignmentsResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/v2/iam-policy-assignments", path_shape: "ListIAMPolicyAssignmentsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Lists all of 			the IAM policy assignments, including the Amazon
    # 			Resource Names 			(ARNs), 			for the IAM policies assigned to the
    # specified user and 			group, 			or groups that the user belongs to.
    rest_operation list_iam_policy_assignments_for_user, "ListIAMPolicyAssignmentsForUser", ::AWS::QuickSight::ListIAMPolicyAssignmentsForUserRequest, ::AWS::QuickSight::ListIAMPolicyAssignmentsForUserResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/users/{UserName}/iam-policy-assignments", path_shape: "ListIAMPolicyAssignmentsForUserRequest", decode: :response,
      errors: [AccessDeniedException, ConcurrentUpdatingException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Lists all services and authorized targets that the Quick Sight IAM
    # Identity Center application can access.
    #
    # This operation is only supported for Quick Sight accounts that use IAM
    # Identity Center.
    rest_operation list_identity_propagation_configs, "ListIdentityPropagationConfigs", ::AWS::QuickSight::ListIdentityPropagationConfigsRequest, ::AWS::QuickSight::ListIdentityPropagationConfigsResponse, "GET", "/accounts/{AwsAccountId}/identity-propagation-config", path_shape: "ListIdentityPropagationConfigsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Lists the access control applications that are associated with an
    # inbound connector. Quick Sight paginates the results. To retrieve
    # additional results, use the `NextToken` parameter.
    rest_operation list_inbound_connector_application_associations, "ListInboundConnectorApplicationAssociations", ::AWS::QuickSight::ListInboundConnectorApplicationAssociationsRequest, ::AWS::QuickSight::ListInboundConnectorApplicationAssociationsResponse, "GET", "/accounts/{AwsAccountId}/inbound-connectors/{InboundConnectorId}/associations", path_shape: "ListInboundConnectorApplicationAssociationsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Lists the inbound connectors in a Quick Sight account. You can filter
    # the results by connector type. Quick Sight paginates the results. To
    # retrieve additional results, use the `NextToken` parameter.
    rest_operation list_inbound_connectors, "ListInboundConnectors", ::AWS::QuickSight::ListInboundConnectorsRequest, ::AWS::QuickSight::ListInboundConnectorsResponse, "GET", "/accounts/{AwsAccountId}/inbound-connectors", path_shape: "ListInboundConnectorsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Lists the history of SPICE ingestions for a dataset. Limited to 5 TPS
    # per user and 25 TPS per account.
    rest_operation list_ingestions, "ListIngestions", ::AWS::QuickSight::ListIngestionsRequest, ::AWS::QuickSight::ListIngestionsResponse, "GET", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/ingestions", path_shape: "ListIngestionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Lists the refresh schedules for an Amazon Quick Sight knowledge base.
    # Currently, a knowledge base can have only one refresh schedule, so the
    # list contains at most one schedule. Results are paginated. To retrieve
    # the next page of results, use the `NextToken` value from the previous
    # response.
    rest_operation list_knowledge_base_refresh_schedules, "ListKnowledgeBaseRefreshSchedules", ::AWS::QuickSight::ListKnowledgeBaseRefreshSchedulesRequest, ::AWS::QuickSight::ListKnowledgeBaseRefreshSchedulesResponse, "GET", "/v1/accounts/{AwsAccountId}/knowledge-bases/{KnowledgeBaseId}/kb-refresh-schedules", path_shape: "ListKnowledgeBaseRefreshSchedulesRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Lists all knowledge bases in an Amazon QuickSight account.
    rest_operation list_knowledge_bases, "ListKnowledgeBases", ::AWS::QuickSight::ListKnowledgeBasesRequest, ::AWS::QuickSight::ListKnowledgeBasesResponse, "GET", "/v1/accounts/{AwsAccountId}/knowledge-bases", path_shape: "ListKnowledgeBasesRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, InvalidRequestException, PreconditionNotMetException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Lists all limits profiles in an Amazon Quick Sight account. Results
    # are paginated. Use the `maxResults` parameter to limit the number of
    # results returned in a single call, and use the `nextToken` parameter
    # to retrieve the next page of results.
    rest_operation list_limits_profiles, "ListLimitsProfiles", ::AWS::QuickSight::ListLimitsProfilesRequest, ::AWS::QuickSight::ListLimitsProfilesResponse, "GET", "/governance/limits/accounts/{accountId}/profiles", path_shape: "ListLimitsProfilesRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ThrottlingException]

    # Lists the namespaces for the specified Amazon Web Services account.
    # This operation doesn't list deleted namespaces.
    rest_operation list_namespaces, "ListNamespaces", ::AWS::QuickSight::ListNamespacesRequest, ::AWS::QuickSight::ListNamespacesResponse, "GET", "/accounts/{AwsAccountId}/namespaces", path_shape: "ListNamespacesRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Lists all OAuthClientApplications in the current Amazon Web Services
    # Region that belong to this Amazon Web Services account.
    rest_operation list_o_auth_client_applications, "ListOAuthClientApplications", ::AWS::QuickSight::ListOAuthClientApplicationsRequest, ::AWS::QuickSight::ListOAuthClientApplicationsResponse, "GET", "/accounts/{AwsAccountId}/oauth-client-applications", path_shape: "ListOAuthClientApplicationsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Lists the Amazon Quick Sight principals that have a governance policy.
    # This operation returns paginated results. A page can contain fewer
    # results than `MaxResults`, or none, and still include a `NextToken`.
    # Continue to call the operation until the response doesn't include a
    # `NextToken`. We recommend that you use pagination to make sure that
    # the operation returns quickly and successfully.
    #
    # Results are eventually consistent and might not reflect recent
    # changes. If the policy has no assignments, the response contains an
    # empty `Principals` list. If the policy doesn't exist, the request
    # fails with a `ResourceNotFoundException`.
    rest_operation list_principals_for_policy, "ListPrincipalsForPolicy", ::AWS::QuickSight::ListPrincipalsForPolicyRequest, ::AWS::QuickSight::ListPrincipalsForPolicyResponse, "GET", "/governance-policy-mgmt/accounts/{AccountId}/policy-assignments/by-policy", path_shape: "ListPrincipalsForPolicyRequest",
      errors: [AccessDeniedException, InternalFailureException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the refresh schedules of a dataset. Each dataset can have up to
    # 5 schedules.
    rest_operation list_refresh_schedules, "ListRefreshSchedules", ::AWS::QuickSight::ListRefreshSchedulesRequest, ::AWS::QuickSight::ListRefreshSchedulesResponse, "GET", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/refresh-schedules", path_shape: "ListRefreshSchedulesRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Lists all groups that are associated with a role.
    rest_operation list_role_memberships, "ListRoleMemberships", ::AWS::QuickSight::ListRoleMembershipsRequest, ::AWS::QuickSight::ListRoleMembershipsResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/roles/{Role}/members", path_shape: "ListRoleMembershipsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Lists all self-upgrade requests for a Quick account.
    rest_operation list_self_upgrades, "ListSelfUpgrades", ::AWS::QuickSight::ListSelfUpgradesRequest, ::AWS::QuickSight::ListSelfUpgradesResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/self-upgrade-requests", path_shape: "ListSelfUpgradesRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Lists the resources in an Amazon QuickSight space.
    rest_operation list_space_resources, "ListSpaceResources", ::AWS::QuickSight::ListSpaceResourcesRequest, ::AWS::QuickSight::ListSpaceResourcesResponse, "GET", "/v1/accounts/{AwsAccountId}/spaces/{SpaceId}/resources", path_shape: "ListSpaceResourcesRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Lists all Amazon QuickSight spaces in an Amazon Web Services account.
    rest_operation list_spaces, "ListSpaces", ::AWS::QuickSight::ListSpacesRequest, ::AWS::QuickSight::ListSpacesResponse, "GET", "/v1/accounts/{AwsAccountId}/spaces", path_shape: "ListSpacesRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Lists the tags assigned to a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::QuickSight::ListTagsForResourceRequest, ::AWS::QuickSight::ListTagsForResourceResponse, "GET", "/resources/{ResourceArn}/tags", path_shape: "ListTagsForResourceRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Lists all the aliases of a template.
    rest_operation list_template_aliases, "ListTemplateAliases", ::AWS::QuickSight::ListTemplateAliasesRequest, ::AWS::QuickSight::ListTemplateAliasesResponse, "GET", "/accounts/{AwsAccountId}/templates/{TemplateId}/aliases", path_shape: "ListTemplateAliasesRequest", decode: :response,
      errors: [InternalFailureException, InvalidNextTokenException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Lists all the templates in the current Amazon Quick Sight account.
    rest_operation list_templates, "ListTemplates", ::AWS::QuickSight::ListTemplatesRequest, ::AWS::QuickSight::ListTemplatesResponse, "GET", "/accounts/{AwsAccountId}/templates", path_shape: "ListTemplatesRequest", decode: :response,
      errors: [InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Lists all the versions of the templates in the current Amazon Quick
    # Sight account.
    rest_operation list_template_versions, "ListTemplateVersions", ::AWS::QuickSight::ListTemplateVersionsRequest, ::AWS::QuickSight::ListTemplateVersionsResponse, "GET", "/accounts/{AwsAccountId}/templates/{TemplateId}/versions", path_shape: "ListTemplateVersionsRequest", decode: :response,
      errors: [InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Lists all the aliases of a theme.
    rest_operation list_theme_aliases, "ListThemeAliases", ::AWS::QuickSight::ListThemeAliasesRequest, ::AWS::QuickSight::ListThemeAliasesResponse, "GET", "/accounts/{AwsAccountId}/themes/{ThemeId}/aliases", path_shape: "ListThemeAliasesRequest", decode: :response,
      errors: [ConflictException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Lists all the themes in the current Amazon Web Services account.
    rest_operation list_themes, "ListThemes", ::AWS::QuickSight::ListThemesRequest, ::AWS::QuickSight::ListThemesResponse, "GET", "/accounts/{AwsAccountId}/themes", path_shape: "ListThemesRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Lists all the versions of the themes in the current Amazon Web
    # Services account.
    rest_operation list_theme_versions, "ListThemeVersions", ::AWS::QuickSight::ListThemeVersionsRequest, ::AWS::QuickSight::ListThemeVersionsResponse, "GET", "/accounts/{AwsAccountId}/themes/{ThemeId}/versions", path_shape: "ListThemeVersionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Lists all of the refresh schedules for a topic.
    rest_operation list_topic_refresh_schedules, "ListTopicRefreshSchedules", ::AWS::QuickSight::ListTopicRefreshSchedulesRequest, ::AWS::QuickSight::ListTopicRefreshSchedulesResponse, "GET", "/accounts/{AwsAccountId}/topics/{TopicId}/schedules", path_shape: "ListTopicRefreshSchedulesRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Lists all reviewed answers for a Q Topic.
    rest_operation list_topic_reviewed_answers, "ListTopicReviewedAnswers", ::AWS::QuickSight::ListTopicReviewedAnswersRequest, ::AWS::QuickSight::ListTopicReviewedAnswersResponse, "GET", "/accounts/{AwsAccountId}/topics/{TopicId}/reviewed-answers", path_shape: "ListTopicReviewedAnswersRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Lists all of the topics within an account.
    rest_operation list_topics, "ListTopics", ::AWS::QuickSight::ListTopicsRequest, ::AWS::QuickSight::ListTopicsResponse, "GET", "/accounts/{AwsAccountId}/topics", path_shape: "ListTopicsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ThrottlingException]

    # Lists all of the Q topics in the specified Amazon Web Services account
    # in an Amazon Web Services Region.
    rest_operation list_topics_v2, "ListTopicsV2", ::AWS::QuickSight::ListTopicsV2Request, ::AWS::QuickSight::ListTopicsV2Response, "GET", "/accounts/{AwsAccountId}/topicsV2", path_shape: "ListTopicsV2Request", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ThrottlingException]

    # Lists the Amazon Quick Sight groups that an Amazon Quick Sight user is
    # a member of.
    rest_operation list_user_groups, "ListUserGroups", ::AWS::QuickSight::ListUserGroupsRequest, ::AWS::QuickSight::ListUserGroupsResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/users/{UserName}/groups", path_shape: "ListUserGroupsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Returns a list of all of the Amazon Quick Sight users belonging to
    # this account.
    rest_operation list_users, "ListUsers", ::AWS::QuickSight::ListUsersRequest, ::AWS::QuickSight::ListUsersResponse, "GET", "/accounts/{AwsAccountId}/namespaces/{Namespace}/users", path_shape: "ListUsersRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Lists per-user index capacity consumption for an account.
    rest_operation list_users_index_capacity, "ListUsersIndexCapacity", ::AWS::QuickSight::ListUsersIndexCapacityRequest, ::AWS::QuickSight::ListUsersIndexCapacityResponse, "POST", "/accounts/{awsAccountId}/quick-index/user-capacity", path_shape: "ListUsersIndexCapacityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Lists all of the VPC connections in the current set Amazon Web
    # Services Region of an 				Amazon Web Services account.
    rest_operation list_vpc_connections, "ListVPCConnections", ::AWS::QuickSight::ListVPCConnectionsRequest, ::AWS::QuickSight::ListVPCConnectionsResponse, "GET", "/accounts/{AwsAccountId}/vpc-connections", path_shape: "ListVPCConnectionsRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ThrottlingException, UnsupportedUserEditionException]

    # Predicts existing visuals or generates new visuals to answer a given
    # query.
    #
    # This API uses [trusted identity
    # propagation](https://docs.aws.amazon.com/singlesignon/latest/userguide/trustedidentitypropagation.html)
    # to ensure that an end user is authenticated and receives the embed URL
    # that is specific to that user. The IAM Identity Center application
    # that the user has logged into needs to have [trusted Identity
    # Propagation enabled for
    # Quick](https://docs.aws.amazon.com/singlesignon/latest/userguide/trustedidentitypropagation-using-customermanagedapps-specify-trusted-apps.html)
    # with the scope value set to `quicksight:read`. Before you use this
    # action, make sure that you have configured the relevant Quick resource
    # and permissions.
    #
    # We recommend enabling the `QSearchStatus` API to unlock the full
    # potential of `PredictQnA`. When `QSearchStatus` is enabled, it first
    # checks the specified dashboard for any existing visuals that match the
    # question. If no matching visuals are found, `PredictQnA` uses
    # generative Q&A to provide an answer. To update the `QSearchStatus`,
    # see
    # [UpdateQuickSightQSearchConfiguration](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_UpdateQuickSightQSearchConfiguration.html).
    rest_operation predict_qa_results, "PredictQAResults", ::AWS::QuickSight::PredictQAResultsRequest, ::AWS::QuickSight::PredictQAResultsResponse, "POST", "/accounts/{AwsAccountId}/qa/predict", path_shape: "PredictQAResultsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Creates or updates the dataset refresh properties for the dataset.
    rest_operation put_data_set_refresh_properties, "PutDataSetRefreshProperties", ::AWS::QuickSight::PutDataSetRefreshPropertiesRequest, ::AWS::QuickSight::PutDataSetRefreshPropertiesResponse, "PUT", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/refresh-properties", path_shape: "PutDataSetRefreshPropertiesRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Assigns a governance policy to an Amazon Quick Sight principal. A
    # principal can have one policy of each policy type. If the principal
    # already has a policy of the same type, this operation replaces it.
    #
    # To make the change conditional, specify `ExistingPolicyArn`,
    # `Revision`, or both. If the current assignment doesn't match, the
    # request fails with a `ConflictException` and makes no change. If the
    # principal already has the specified policy, the request succeeds and
    # makes no change.
    rest_operation put_policy_assignment, "PutPolicyAssignment", ::AWS::QuickSight::PutPolicyAssignmentRequest, ::AWS::QuickSight::PutPolicyAssignmentResponse, "PUT", "/governance-policy-mgmt/accounts/{AccountId}/policy-assignments", path_shape: "PutPolicyAssignmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an Amazon Quick Sight user whose identity is associated with
    # the Identity and Access Management (IAM) identity or role specified in
    # the request. When you register a new user from the Quick Sight API,
    # Quick Sight generates a registration URL. The user accesses this
    # registration URL to create their account. Quick Sight doesn't send a
    # registration email to users who are registered from the Quick Sight
    # API. If you want new users to receive a registration email, then add
    # those users in the Quick Sight console. For more information on
    # registering a new user in the Quick Sight console, see [Inviting users
    # to access Quick
    # Sight](https://docs.aws.amazon.com/quicksight/latest/user/managing-users.html#inviting-users).
    rest_operation register_user, "RegisterUser", ::AWS::QuickSight::RegisterUserRequest, ::AWS::QuickSight::RegisterUserResponse, "POST", "/accounts/{AwsAccountId}/namespaces/{Namespace}/users", path_shape: "RegisterUserRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceExistsException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Restores an analysis.
    rest_operation restore_analysis, "RestoreAnalysis", ::AWS::QuickSight::RestoreAnalysisRequest, ::AWS::QuickSight::RestoreAnalysisResponse, "POST", "/accounts/{AwsAccountId}/restore/analyses/{AnalysisId}", path_shape: "RestoreAnalysisRequest", decode: :response,
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Searches for action connectors in the specified Amazon Web Services
    # account using filters. You can search by connector name, type, or user
    # permissions.
    rest_operation search_action_connectors, "SearchActionConnectors", ::AWS::QuickSight::SearchActionConnectorsRequest, ::AWS::QuickSight::SearchActionConnectorsResponse, "POST", "/accounts/{AwsAccountId}/search/action-connectors", path_shape: "SearchActionConnectorsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InvalidNextTokenException, InvalidParameterValueException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Searches for agents based on specified filters.
    rest_operation search_agents, "SearchAgents", ::AWS::QuickSight::SearchAgentsRequest, ::AWS::QuickSight::SearchAgentsResponse, "POST", "/accounts/{AwsAccountId}/search/agents", path_shape: "SearchAgentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceExistsException, ThrottlingException]

    # Searches for analyses that belong to the user specified in the filter.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not reflect very recent updates and changes.
    rest_operation search_analyses, "SearchAnalyses", ::AWS::QuickSight::SearchAnalysesRequest, ::AWS::QuickSight::SearchAnalysesResponse, "POST", "/accounts/{AwsAccountId}/search/analyses", path_shape: "SearchAnalysesRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Searches for apps in an Amazon Web Services account using the
    # specified filters. This operation is eventually consistent; the
    # results might not reflect very recent updates. Results are paginated;
    # use the `NextToken` parameter to retrieve additional results.
    rest_operation search_apps, "SearchApps", ::AWS::QuickSight::SearchAppsRequest, ::AWS::QuickSight::SearchAppsResponse, "POST", "/accounts/{AwsAccountId}/search/apps", path_shape: "SearchAppsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterException, ThrottlingException]

    # Searches for dashboards that belong to a user.
    #
    # **Note:**
    #
    # This operation is eventually consistent. The results are best effort
    # and may not reflect very recent updates and changes.
    rest_operation search_dashboards, "SearchDashboards", ::AWS::QuickSight::SearchDashboardsRequest, ::AWS::QuickSight::SearchDashboardsResponse, "POST", "/accounts/{AwsAccountId}/search/dashboards", path_shape: "SearchDashboardsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Use the `SearchDataSets` operation to search for datasets that belong
    # to an 			account.
    rest_operation search_data_sets, "SearchDataSets", ::AWS::QuickSight::SearchDataSetsRequest, ::AWS::QuickSight::SearchDataSetsResponse, "POST", "/accounts/{AwsAccountId}/search/data-sets", path_shape: "SearchDataSetsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Use the `SearchDataSources` operation to search for data sources that
    # 			belong to an account.
    rest_operation search_data_sources, "SearchDataSources", ::AWS::QuickSight::SearchDataSourcesRequest, ::AWS::QuickSight::SearchDataSourcesResponse, "POST", "/accounts/{AwsAccountId}/search/data-sources", path_shape: "SearchDataSourcesRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Search for the flows in an Amazon Web Services account.
    rest_operation search_flows, "SearchFlows", ::AWS::QuickSight::SearchFlowsRequest, ::AWS::QuickSight::SearchFlowsResponse, "POST", "/accounts/{AwsAccountId}/flows/searchFlows", path_shape: "SearchFlowsInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ThrottlingException]

    # Searches the subfolders in a folder.
    rest_operation search_folders, "SearchFolders", ::AWS::QuickSight::SearchFoldersRequest, ::AWS::QuickSight::SearchFoldersResponse, "POST", "/accounts/{AwsAccountId}/search/folders", path_shape: "SearchFoldersRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Use the `SearchGroups` operation to search groups in a specified Quick
    # Sight namespace using the supplied filters.
    rest_operation search_groups, "SearchGroups", ::AWS::QuickSight::SearchGroupsRequest, ::AWS::QuickSight::SearchGroupsResponse, "POST", "/accounts/{AwsAccountId}/namespaces/{Namespace}/groups-search", path_shape: "SearchGroupsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Searches for a subset of knowledge bases based on specified filters.
    rest_operation search_knowledge_bases, "SearchKnowledgeBases", ::AWS::QuickSight::SearchKnowledgeBasesRequest, ::AWS::QuickSight::SearchKnowledgeBasesResponse, "POST", "/v1/accounts/{AwsAccountId}/search/knowledge-bases", path_shape: "SearchKnowledgeBasesRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Searches for Amazon QuickSight spaces that match the specified
    # filters.
    rest_operation search_spaces, "SearchSpaces", ::AWS::QuickSight::SearchSpacesRequest, ::AWS::QuickSight::SearchSpacesResponse, "POST", "/v1/accounts/{AwsAccountId}/search/spaces", path_shape: "SearchSpacesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Searches for any Q topic that exists in an Quick account.
    rest_operation search_topics, "SearchTopics", ::AWS::QuickSight::SearchTopicsRequest, ::AWS::QuickSight::SearchTopicsResponse, "POST", "/accounts/{AwsAccountId}/search/topics", path_shape: "SearchTopicsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Searches for any Q topic that exists in an Amazon Web Services
    # account.
    rest_operation search_topics_v2, "SearchTopicsV2", ::AWS::QuickSight::SearchTopicsV2Request, ::AWS::QuickSight::SearchTopicsV2Response, "POST", "/accounts/{AwsAccountId}/search/topicsV2", path_shape: "SearchTopicsV2Request", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Starts an Asset Bundle export job.
    #
    # An Asset Bundle export job exports specified Amazon Quick Sight
    # assets. You can also choose to export any asset dependencies in the
    # same job. Export jobs run asynchronously and can be polled with a
    # `DescribeAssetBundleExportJob` API call. When a job is successfully
    # completed, a download URL that contains the exported assets is
    # returned. The URL is valid for 5 minutes and can be refreshed with a
    # `DescribeAssetBundleExportJob` API call. Each Amazon Quick Sight
    # account can run up to 5 export jobs concurrently.
    #
    # The API caller must have the necessary permissions in their IAM role
    # to access each resource before the resources can be exported.
    rest_operation start_asset_bundle_export_job, "StartAssetBundleExportJob", ::AWS::QuickSight::StartAssetBundleExportJobRequest, ::AWS::QuickSight::StartAssetBundleExportJobResponse, "POST", "/accounts/{AwsAccountId}/asset-bundle-export-jobs/export", path_shape: "StartAssetBundleExportJobRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Starts an Asset Bundle import job.
    #
    # An Asset Bundle import job imports specified Amazon Quick Sight assets
    # into an Amazon Quick Sight account. You can also choose to import a
    # naming prefix and specified configuration overrides. The assets that
    # are contained in the bundle file that you provide are used to create
    # or update a new or existing asset in your Amazon Quick Sight account.
    # Each Amazon Quick Sight account can run up to 5 import jobs
    # concurrently.
    #
    # The API caller must have the necessary `"create"`, `"describe"`, and
    # `"update"` permissions in their IAM role to access each resource type
    # that is contained in the bundle file before the resources can be
    # imported.
    rest_operation start_asset_bundle_import_job, "StartAssetBundleImportJob", ::AWS::QuickSight::StartAssetBundleImportJobRequest, ::AWS::QuickSight::StartAssetBundleImportJobResponse, "POST", "/accounts/{AwsAccountId}/asset-bundle-import-jobs/import", path_shape: "StartAssetBundleImportJobRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Starts a new job for a specified automation. The job runs the
    # automation with the provided input payload.
    rest_operation start_automation_job, "StartAutomationJob", ::AWS::QuickSight::StartAutomationJobRequest, ::AWS::QuickSight::StartAutomationJobResponse, "POST", "/accounts/{AwsAccountId}/automation-groups/{AutomationGroupId}/automations/{AutomationId}/jobs", path_shape: "StartAutomationJobRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Starts an asynchronous job that generates a snapshot of a dashboard's
    # output. You can request one or several of the following format
    # configurations in each API call.
    #
    # - 1 PDF
    # - 1 Excel workbook that includes up to 5 table or pivot table visuals
    # - 5 CSVs from table or pivot table visuals
    #
    # **Note:**
    #
    # Exporting CSV, Excel, or Pixel Perfect PDF reports requires Pixel
    # Perfect Report Add-on.
    #
    # The status of a submitted job can be polled with the
    # `DescribeDashboardSnapshotJob` API. When you call the
    # `DescribeDashboardSnapshotJob` API, check the `JobStatus` field in the
    # response. Once the job reaches a `COMPLETED` or `FAILED` status, use
    # the `DescribeDashboardSnapshotJobResult` API to obtain the URLs for
    # the generated files. If the job fails, the
    # `DescribeDashboardSnapshotJobResult` API returns detailed information
    # about the error that occurred.
    #
    # **StartDashboardSnapshotJob API throttling**
    #
    # Quick Sight utilizes API throttling to create a more consistent user
    # experience within a time span for customers when they call the
    # `StartDashboardSnapshotJob`. By default, 12 jobs can run
    # simlutaneously in one Amazon Web Services account and users can submit
    # up 10 API requests per second before an account is throttled. If an
    # overwhelming number of API requests are made by the same user in a
    # short period of time, Quick Sight throttles the API calls to maintin
    # an optimal experience and reliability for all Quick Sight users.
    #
    # **Common throttling scenarios**
    #
    # The following list provides information about the most commin
    # throttling scenarios that can occur.
    #
    # - **A large number of `SnapshotExport` API jobs are running
    #   simultaneously on an Amazon Web Services account.** When a new
    #   `StartDashboardSnapshotJob` is created and there are already 12 jobs
    #   with the `RUNNING` status, the new job request fails and returns a
    #   `LimitExceededException` error. Wait for a current job to comlpete
    #   before you resubmit the new job.
    # - **A large number of API requests are submitted on an Amazon Web
    #   Services account.** When a user makes more than 10 API calls to the
    #   Quick Sight API in one second, a `ThrottlingException` is returned.
    #
    # If your use case requires a higher throttling limit, contact your
    # account admin or [Amazon Web
    # ServicesSupport](http://aws.amazon.com/contact-us/) to explore options
    # to tailor a more optimal expereince for your account.
    #
    # **Best practices to handle throttling**
    #
    # If your use case projects high levels of API traffic, try to reduce
    # the degree of frequency and parallelism of API calls as much as you
    # can to avoid throttling. You can also perform a timing test to
    # calculate an estimate for the total processing time of your projected
    # load that stays within the throttling limits of the Quick Sight APIs.
    # For example, if your projected traffic is 100 snapshot jobs before
    # 12:00 PM per day, start 12 jobs in parallel and measure the amount of
    # time it takes to proccess all 12 jobs. Once you obtain the result,
    # multiply the duration by 9, for example `(12 minutes * 9 = 108
    # minutes)`. Use the new result to determine the latest time at which
    # the jobs need to be started to meet your target deadline.
    #
    # The time that it takes to process a job can be impacted by the
    # following factors:
    #
    # - The dataset type (Direct Query or SPICE).
    # - The size of the dataset.
    # - The complexity of the calculated fields that are used in the
    #   dashboard.
    # - The number of visuals that are on a sheet.
    # - The types of visuals that are on the sheet.
    # - The number of formats and snapshots that are requested in the job
    #   configuration.
    # - The size of the generated snapshots.
    #
    # **Registered user support**
    #
    # You can generate snapshots for registered Quick Sight users by using
    # the Snapshot Job APIs with [identity-enhanced IAM role session
    # credentials](https://docs.aws.amazon.com/singlesignon/latest/userguide/trustedidentitypropagation-identity-enhanced-iam-role-sessions.html).
    # This approach allows you to create snapshots on behalf of specific
    # Quick Sight users while respecting their row-level security (RLS),
    # column-level security (CLS), dynamic default parameters and dashboard
    # parameter/filter settings.
    #
    # To generate snapshots for registered Quick Sight users, you need to:
    #
    # - Obtain identity-enhanced IAM role session credentials from Amazon
    #   Web Services Security Token Service (STS).
    # - Use these credentials to call the Snapshot Job APIs.
    #
    # Identity-enhanced credentials are credentials that contain information
    # about the end user (e.g., registered Quick Sight user).
    #
    # If your Quick Sight users are backed by [Amazon Web Services Identity
    # Center](https://docs.aws.amazon.com/singlesignon/latest/userguide/what-is.html),
    # then you need to set up a [trusted token
    # issuer](https://docs.aws.amazon.com/singlesignon/latest/userguide/setuptrustedtokenissuer.html).
    # Then, getting identity-enhanced IAM credentials for a Quick Sight user
    # will look like the following:
    #
    # - Authenticate user with your OIDC compliant Identity Provider. You
    #   should get auth tokens back.
    # - Use the OIDC API,
    #   [CreateTokenWithIAM](https://docs.aws.amazon.com/singlesignon/latest/OIDCAPIReference/API_CreateTokenWithIAM.html),
    #   to exchange auth tokens to IAM tokens. One of the resulted tokens
    #   will be identity token.
    # - Call STS AssumeRole API as you normally would, but provide an extra
    #   `ProvidedContexts` parameter in the API request. The list of
    #   contexts must have a single trusted context assertion. The
    #   `ProviderArn` should be
    #   `arn:aws:iam::aws:contextProvider/IdentityCenter` while
    #   `ContextAssertion` will be the identity token you received in
    #   response from CreateTokenWithIAM
    #
    # For more details, see [IdC documentation on Identity-enhanced IAM role
    # sessions](https://docs.aws.amazon.com/singlesignon/latest/userguide/trustedidentitypropagation-identity-enhanced-iam-role-sessions.html).
    #
    # To obtain Identity-enhanced credentials for Quick Sight native users,
    # IAM federated users, or Active Directory users, follow the steps
    # below:
    #
    # - Call Quick Sight [GetIdentityContext
    #   API](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_GetIdentityContext.html)
    #   to get identity token.
    # - Call STS AssumeRole API as you normally would, but provide extra
    #   `ProvidedContexts` parameter in the API request. The list of
    #   contexts must have a single trusted context assertion. The
    #   `ProviderArn` should be
    #   `arn:aws:iam::aws:contextProvider/QuickSight` while
    #   `ContextAssertion` will be the identity token you received in
    #   response from GetIdentityContext
    #
    # After obtaining the identity-enhanced IAM role session credentials,
    # you can use them to start a job, describe the job and describe job
    # result. You can use the same credentials as long as they haven't
    # expired. All API requests made with these credentials are considered
    # to be made by the impersonated Quick Sight user.
    #
    # **Important:**
    #
    # When using identity-enhanced session credentials, set the
    # UserConfiguration request attribute to null. Otherwise, the request
    # will be invalid.
    #
    # **Possible error scenarios**
    #
    # The request fails with an Access Denied error in the following
    # scenarios:
    #
    # - The credentials have expired.
    # - The impersonated Quick Sight user doesn't have access to the
    #   specified dashboard.
    # - The impersonated Quick Sight user is restricted from exporting data
    #   in the selected formats. For more information about export
    #   restrictions, see [Customizing access to Amazon Quick Sight
    #   capabilities](https://docs.aws.amazon.com/quicksuite/latest/userguide/create-custom-permisions-profile.html).
    rest_operation start_dashboard_snapshot_job, "StartDashboardSnapshotJob", ::AWS::QuickSight::StartDashboardSnapshotJobRequest, ::AWS::QuickSight::StartDashboardSnapshotJobResponse, "POST", "/accounts/{AwsAccountId}/dashboards/{DashboardId}/snapshot-jobs", path_shape: "StartDashboardSnapshotJobRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedPricingPlanException, UnsupportedUserEditionException]

    # Starts an asynchronous job that runs an existing dashboard schedule
    # and sends the dashboard snapshot through email.
    #
    # Only one job can run simultaneously in a given schedule. Repeated
    # requests are skipped with a `202` HTTP status code.
    #
    # For more information, see [Scheduling and sending Amazon Quick Sight
    # reports by
    # email](https://docs.aws.amazon.com/quicksight/latest/user/sending-reports.html)
    # and [Configuring email report settings for a Amazon Quick Sight
    # dashboard](https://docs.aws.amazon.com/quicksight/latest/user/email-reports-from-dashboard.html)
    # in the *Amazon Quick Sight User Guide*.
    rest_operation start_dashboard_snapshot_job_schedule, "StartDashboardSnapshotJobSchedule", ::AWS::QuickSight::StartDashboardSnapshotJobScheduleRequest, ::AWS::QuickSight::StartDashboardSnapshotJobScheduleResponse, "POST", "/accounts/{AwsAccountId}/dashboards/{DashboardId}/schedules/{ScheduleId}", path_shape: "StartDashboardSnapshotJobScheduleRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Assigns one or more tags (key-value pairs) to the specified Amazon
    # Quick Sight 			resource.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to 			scope user permissions, by granting a user permission
    # to access or change only resources 			with certain tag values. You can
    # use the `TagResource` operation with a 			resource that already has
    # tags. If you specify a new tag key for the resource, this tag 			is
    # appended to the list of tags associated with the resource. If you
    # specify a tag key 			that is already associated with the resource, the
    # new tag value that you specify 			replaces the previous value for that
    # tag.
    #
    # You can associate as many as 50 tags with a resource. Amazon Quick
    # Sight supports 			tagging on data set, data source, dashboard,
    # template, topic, and user.
    #
    # Tagging for Amazon Quick Sight works in a similar way to tagging for
    # other Amazon Web Services services, except for the following:
    #
    # - Tags are used to track costs for users in Amazon Quick Sight. You
    #   can't tag other resources that Amazon Quick Sight costs are based
    #   on, such as storage capacoty (SPICE), session usage, alert
    #   consumption, or reporting units.
    # - Amazon Quick Sight doesn't currently support the tag editor for
    #   Resource Groups.
    rest_operation tag_resource, "TagResource", ::AWS::QuickSight::TagResourceRequest, ::AWS::QuickSight::TagResourceResponse, "POST", "/resources/{ResourceArn}/tags", path_shape: "TagResourceRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Removes a tag or tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::QuickSight::UntagResourceRequest, ::AWS::QuickSight::UntagResourceResponse, "DELETE", "/resources/{ResourceArn}/tags", path_shape: "UntagResourceRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates an access control application. You can change its name,
    # description, status, IdP settings such as the client ID and issuer
    # URL, and its Quick Sight authentication settings such as redirect
    # URIs.
    #
    # You can't change the `IdpAuthorizingType`, the
    # `QuickAuthenticationType`, or the trusted token issuer after the
    # application is created. To manage client secrets, use
    # `CreateAccessControlApplicationSecret`,
    # `UpdateAccessControlApplicationSecret`, and
    # `DeleteAccessControlApplicationSecret`.
    rest_operation update_access_control_application, "UpdateAccessControlApplication", ::AWS::QuickSight::UpdateAccessControlApplicationRequest, ::AWS::QuickSight::UpdateAccessControlApplicationResponse, "PATCH", "/accounts/{AwsAccountId}/access-control-applications/{ApplicationId}", path_shape: "UpdateAccessControlApplicationRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates the Amazon Web Services Secrets Manager secret ARNs of an
    # IdP-provided client secret. You can add, replace, or remove the ARN
    # for a Region, but you can't remove the last remaining Region. To
    # remove it, delete the client secret.
    rest_operation update_access_control_application_secret, "UpdateAccessControlApplicationSecret", ::AWS::QuickSight::UpdateAccessControlApplicationSecretRequest, ::AWS::QuickSight::UpdateAccessControlApplicationSecretResponse, "PUT", "/accounts/{AwsAccountId}/access-control-applications/{ApplicationId}/client-secrets/{ClientSecretId}", path_shape: "UpdateAccessControlApplicationSecretRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates Amazon Quick Sight customizations. Currently, the only
    # customization that you can use is a theme.
    #
    # You can use customizations for your Amazon Web Services account or, if
    # you specify a namespace, for a Quick Sight namespace instead.
    # Customizations that apply to a namespace override customizations that
    # apply to an Amazon Web Services account. To find out which
    # customizations apply, use the `DescribeAccountCustomization` API
    # operation.
    rest_operation update_account_customization, "UpdateAccountCustomization", ::AWS::QuickSight::UpdateAccountCustomizationRequest, ::AWS::QuickSight::UpdateAccountCustomizationResponse, "PUT", "/accounts/{AwsAccountId}/customizations", path_shape: "UpdateAccountCustomizationRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Applies a custom permissions profile to an account.
    rest_operation update_account_custom_permission, "UpdateAccountCustomPermission", ::AWS::QuickSight::UpdateAccountCustomPermissionRequest, ::AWS::QuickSight::UpdateAccountCustomPermissionResponse, "PUT", "/accounts/{AwsAccountId}/custom-permission", path_shape: "UpdateAccountCustomPermissionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates the Amazon Quick Sight settings in your Amazon Web Services
    # account.
    rest_operation update_account_settings, "UpdateAccountSettings", ::AWS::QuickSight::UpdateAccountSettingsRequest, ::AWS::QuickSight::UpdateAccountSettingsResponse, "PUT", "/accounts/{AwsAccountId}/settings", path_shape: "UpdateAccountSettingsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Updates an existing action connector with new configuration details,
    # authentication settings, or enabled actions. 	 You can modify the
    # connector's name, description, authentication configuration, and which
    # actions are enabled. For more information,
    # [https://docs.aws.amazon.com/quicksuite/latest/userguide/quick-action-auth.html](https://docs.aws.amazon.com/quicksuite/latest/userguide/quick-action-auth.html).
    rest_operation update_action_connector, "UpdateActionConnector", ::AWS::QuickSight::UpdateActionConnectorRequest, ::AWS::QuickSight::UpdateActionConnectorResponse, "PUT", "/accounts/{AwsAccountId}/action-connectors/{ActionConnectorId}", path_shape: "UpdateActionConnectorRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates the permissions for an action connector by granting or
    # revoking access for specific users and groups. You can control who can
    # view, use, or manage the action connector.
    rest_operation update_action_connector_permissions, "UpdateActionConnectorPermissions", ::AWS::QuickSight::UpdateActionConnectorPermissionsRequest, ::AWS::QuickSight::UpdateActionConnectorPermissionsResponse, "POST", "/accounts/{AwsAccountId}/action-connectors/{ActionConnectorId}/permissions", path_shape: "UpdateActionConnectorPermissionsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates an existing agent.
    rest_operation update_agent, "UpdateAgent", ::AWS::QuickSight::UpdateAgentRequest, ::AWS::QuickSight::UpdateAgentResponse, "PUT", "/accounts/{AwsAccountId}/agents/{AgentId}", path_shape: "UpdateAgentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Updates the resource permissions for an agent.
    rest_operation update_agent_permissions, "UpdateAgentPermissions", ::AWS::QuickSight::UpdateAgentPermissionsRequest, ::AWS::QuickSight::UpdateAgentPermissionsResponse, "PUT", "/accounts/{AwsAccountId}/agents/{AgentId}/permissions", path_shape: "UpdateAgentPermissionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates an analysis in Amazon Quick Sight
    rest_operation update_analysis, "UpdateAnalysis", ::AWS::QuickSight::UpdateAnalysisRequest, ::AWS::QuickSight::UpdateAnalysisResponse, "PUT", "/accounts/{AwsAccountId}/analyses/{AnalysisId}", path_shape: "UpdateAnalysisRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates the read and write permissions for an analysis.
    rest_operation update_analysis_permissions, "UpdateAnalysisPermissions", ::AWS::QuickSight::UpdateAnalysisPermissionsRequest, ::AWS::QuickSight::UpdateAnalysisPermissionsResponse, "PUT", "/accounts/{AwsAccountId}/analyses/{AnalysisId}/permissions", path_shape: "UpdateAnalysisPermissionsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates an Quick application with a token exchange grant. This
    # operation only supports Quick applications that are registered with
    # IAM Identity Center.
    rest_operation update_application_with_token_exchange_grant, "UpdateApplicationWithTokenExchangeGrant", ::AWS::QuickSight::UpdateApplicationWithTokenExchangeGrantRequest, ::AWS::QuickSight::UpdateApplicationWithTokenExchangeGrantResponse, "PUT", "/accounts/{AwsAccountId}/application-with-token-exchange-grant", path_shape: "UpdateApplicationWithTokenExchangeGrantRequest", decode: :response,
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Updates the resource permissions for an app. You can grant or revoke
    # permissions and, optionally, change the app's visibility.
    rest_operation update_app_permissions, "UpdateAppPermissions", ::AWS::QuickSight::UpdateAppPermissionsRequest, ::AWS::QuickSight::UpdateAppPermissionsResponse, "PUT", "/accounts/{AwsAccountId}/apps/{AppId}/permissions", path_shape: "UpdateAppPermissionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Updates an approval policy in Quick Sight.
    rest_operation update_approval_policy, "UpdateApprovalPolicy", ::AWS::QuickSight::UpdateApprovalPolicyRequest, ::AWS::QuickSight::UpdateApprovalPolicyResponse, "PATCH", "/governance/approvalworkflows/policies/{PolicyId}", path_shape: "UpdateApprovalPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates a brand.
    rest_operation update_brand, "UpdateBrand", ::AWS::QuickSight::UpdateBrandRequest, ::AWS::QuickSight::UpdateBrandResponse, "PUT", "/accounts/{AwsAccountId}/brands/{BrandId}", path_shape: "UpdateBrandRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates a brand assignment.
    rest_operation update_brand_assignment, "UpdateBrandAssignment", ::AWS::QuickSight::UpdateBrandAssignmentRequest, ::AWS::QuickSight::UpdateBrandAssignmentResponse, "PUT", "/accounts/{AwsAccountId}/brandassignments", path_shape: "UpdateBrandAssignmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the published version of a brand.
    rest_operation update_brand_published_version, "UpdateBrandPublishedVersion", ::AWS::QuickSight::UpdateBrandPublishedVersionRequest, ::AWS::QuickSight::UpdateBrandPublishedVersionResponse, "PUT", "/accounts/{AwsAccountId}/brands/{BrandId}/publishedversion", path_shape: "UpdateBrandPublishedVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates a custom permissions profile.
    rest_operation update_custom_permissions, "UpdateCustomPermissions", ::AWS::QuickSight::UpdateCustomPermissionsRequest, ::AWS::QuickSight::UpdateCustomPermissionsResponse, "PUT", "/accounts/{AwsAccountId}/custom-permissions/{CustomPermissionsName}", path_shape: "UpdateCustomPermissionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Updates a dashboard in an Amazon Web Services account.
    #
    # **Note:**
    #
    # Updating a Dashboard creates a new dashboard version but does not
    # immediately publish the new version. You can update the published
    # version of a dashboard by using the `UpdateDashboardPublishedVersion`
    # API operation.
    rest_operation update_dashboard, "UpdateDashboard", ::AWS::QuickSight::UpdateDashboardRequest, ::AWS::QuickSight::UpdateDashboardResponse, "PUT", "/accounts/{AwsAccountId}/dashboards/{DashboardId}", path_shape: "UpdateDashboardRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates the linked analyses on a dashboard.
    rest_operation update_dashboard_links, "UpdateDashboardLinks", ::AWS::QuickSight::UpdateDashboardLinksRequest, ::AWS::QuickSight::UpdateDashboardLinksResponse, "PUT", "/accounts/{AwsAccountId}/dashboards/{DashboardId}/linked-entities", path_shape: "UpdateDashboardLinksRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates read and write permissions on a dashboard.
    rest_operation update_dashboard_permissions, "UpdateDashboardPermissions", ::AWS::QuickSight::UpdateDashboardPermissionsRequest, ::AWS::QuickSight::UpdateDashboardPermissionsResponse, "PUT", "/accounts/{AwsAccountId}/dashboards/{DashboardId}/permissions", path_shape: "UpdateDashboardPermissionsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates the published version of a dashboard.
    rest_operation update_dashboard_published_version, "UpdateDashboardPublishedVersion", ::AWS::QuickSight::UpdateDashboardPublishedVersionRequest, ::AWS::QuickSight::UpdateDashboardPublishedVersionResponse, "PUT", "/accounts/{AwsAccountId}/dashboards/{DashboardId}/versions/{VersionNumber}", path_shape: "UpdateDashboardPublishedVersionRequest", decode: :response,
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates a Dashboard QA configuration.
    rest_operation update_dashboards_qa_configuration, "UpdateDashboardsQAConfiguration", ::AWS::QuickSight::UpdateDashboardsQAConfigurationRequest, ::AWS::QuickSight::UpdateDashboardsQAConfigurationResponse, "PUT", "/accounts/{AwsAccountId}/dashboards-qa-configuration", path_shape: "UpdateDashboardsQAConfigurationRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates a dataset. Partial updates are not supported by this
    # operation.
    rest_operation update_data_set, "UpdateDataSet", ::AWS::QuickSight::UpdateDataSetRequest, ::AWS::QuickSight::UpdateDataSetResponse, "PUT", "/accounts/{AwsAccountId}/data-sets/{DataSetId}", path_shape: "UpdateDataSetRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidDataSetParameterValueException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates the permissions on a dataset.
    #
    # The permissions resource is
    # 				`arn:aws:quicksight:region:aws-account-id:dataset/data-set-id`.
    rest_operation update_data_set_permissions, "UpdateDataSetPermissions", ::AWS::QuickSight::UpdateDataSetPermissionsRequest, ::AWS::QuickSight::UpdateDataSetPermissionsResponse, "POST", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/permissions", path_shape: "UpdateDataSetPermissionsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates a data source.
    rest_operation update_data_source, "UpdateDataSource", ::AWS::QuickSight::UpdateDataSourceRequest, ::AWS::QuickSight::UpdateDataSourceResponse, "PUT", "/accounts/{AwsAccountId}/data-sources/{DataSourceId}", path_shape: "UpdateDataSourceRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, CustomerManagedKeyUnavailableException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates the permissions to a data source.
    rest_operation update_data_source_permissions, "UpdateDataSourcePermissions", ::AWS::QuickSight::UpdateDataSourcePermissionsRequest, ::AWS::QuickSight::UpdateDataSourcePermissionsResponse, "POST", "/accounts/{AwsAccountId}/data-sources/{DataSourceId}/permissions", path_shape: "UpdateDataSourcePermissionsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates a Amazon Q Business application that is linked to a Quick
    # Sight account.
    rest_operation update_default_q_business_application, "UpdateDefaultQBusinessApplication", ::AWS::QuickSight::UpdateDefaultQBusinessApplicationRequest, ::AWS::QuickSight::UpdateDefaultQBusinessApplicationResponse, "PUT", "/accounts/{AwsAccountId}/default-qbusiness-application", path_shape: "UpdateDefaultQBusinessApplicationRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates an existing DLP setting configuration in an Amazon Web
    # Services account. Fields that are omitted from the request retain
    # their current values.
    rest_operation update_dlp_setting, "UpdateDlpSetting", ::AWS::QuickSight::UpdateDlpSettingRequest, ::AWS::QuickSight::UpdateDlpSettingResponse, "PUT", "/accounts/{AwsAccountId}/data-loss-prevention/settings/{DlpSettingId}", path_shape: "UpdateDlpSettingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates an existing flow. Supply only the fields you want to change.
    # Updates both DRAFT and PUBLISHED versions. When `FlowDefinition` is
    # provided, all existing steps are replaced with the new definition.
    rest_operation update_flow, "UpdateFlow", ::AWS::QuickSight::UpdateFlowRequest, ::AWS::QuickSight::UpdateFlowResponse, "PUT", "/accounts/{AwsAccountId}/flows/{FlowId}", path_shape: "UpdateFlowRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # Updates permissions against principals on a flow.
    rest_operation update_flow_permissions, "UpdateFlowPermissions", ::AWS::QuickSight::UpdateFlowPermissionsRequest, ::AWS::QuickSight::UpdateFlowPermissionsResponse, "PUT", "/accounts/{AwsAccountId}/flows/{FlowId}/permissions", path_shape: "UpdateFlowPermissionsInput", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ThrottlingException]

    # Updates the name of a folder.
    rest_operation update_folder, "UpdateFolder", ::AWS::QuickSight::UpdateFolderRequest, ::AWS::QuickSight::UpdateFolderResponse, "PUT", "/accounts/{AwsAccountId}/folders/{FolderId}", path_shape: "UpdateFolderRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates permissions of a folder.
    rest_operation update_folder_permissions, "UpdateFolderPermissions", ::AWS::QuickSight::UpdateFolderPermissionsRequest, ::AWS::QuickSight::UpdateFolderPermissionsResponse, "PUT", "/accounts/{AwsAccountId}/folders/{FolderId}/permissions", path_shape: "UpdateFolderPermissionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Changes a group description.
    rest_operation update_group, "UpdateGroup", ::AWS::QuickSight::UpdateGroupRequest, ::AWS::QuickSight::UpdateGroupResponse, "PUT", "/accounts/{AwsAccountId}/namespaces/{Namespace}/groups/{GroupName}", path_shape: "UpdateGroupRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Updates an existing IAM policy assignment. This operation updates only
    # 			the optional parameter or parameters that are specified in the
    # request. This overwrites 			all of the users included in `Identities`.
    rest_operation update_iam_policy_assignment, "UpdateIAMPolicyAssignment", ::AWS::QuickSight::UpdateIAMPolicyAssignmentRequest, ::AWS::QuickSight::UpdateIAMPolicyAssignmentResponse, "PUT", "/accounts/{AwsAccountId}/namespaces/{Namespace}/iam-policy-assignments/{AssignmentName}", path_shape: "UpdateIAMPolicyAssignmentRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentUpdatingException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Adds or updates services and authorized targets to configure what the
    # Quick Sight IAM Identity Center application can access.
    #
    # This operation is only supported for Quick Sight accounts using IAM
    # Identity Center
    rest_operation update_identity_propagation_config, "UpdateIdentityPropagationConfig", ::AWS::QuickSight::UpdateIdentityPropagationConfigRequest, ::AWS::QuickSight::UpdateIdentityPropagationConfigResponse, "POST", "/accounts/{AwsAccountId}/identity-propagation-config/{Service}", path_shape: "UpdateIdentityPropagationConfigRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates an inbound connector. You can change its name, description,
    # status, and configuration. You can't change the connector type after
    # the connector is created.
    rest_operation update_inbound_connector, "UpdateInboundConnector", ::AWS::QuickSight::UpdateInboundConnectorRequest, ::AWS::QuickSight::UpdateInboundConnectorResponse, "PATCH", "/accounts/{AwsAccountId}/inbound-connectors/{InboundConnectorId}", path_shape: "UpdateInboundConnectorRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Associates access control applications with an inbound connector,
    # disassociates them from it, or both. You can add up to 20 associations
    # and remove up to 20 associations in each request. An inbound connector
    # supports up to 6,000 associations.
    rest_operation update_inbound_connector_application_associations, "UpdateInboundConnectorApplicationAssociations", ::AWS::QuickSight::UpdateInboundConnectorApplicationAssociationsRequest, ::AWS::QuickSight::UpdateInboundConnectorApplicationAssociationsResponse, "PUT", "/accounts/{AwsAccountId}/inbound-connectors/{InboundConnectorId}/associations", path_shape: "UpdateInboundConnectorApplicationAssociationsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Updates the content and status of IP rules. Traffic from a source is
    # allowed when the source satisfies either the `IpRestrictionRule`,
    # `VpcIdRestrictionRule`, or `VpcEndpointIdRestrictionRule`. To use this
    # operation, you must provide the entire map of rules. You can use the
    # `DescribeIpRestriction` operation to get the current rule map.
    rest_operation update_ip_restriction, "UpdateIpRestriction", ::AWS::QuickSight::UpdateIpRestrictionRequest, ::AWS::QuickSight::UpdateIpRestrictionResponse, "POST", "/accounts/{AwsAccountId}/ip-restriction", path_shape: "UpdateIpRestrictionRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Updates a customer managed key in a Quick Sight account.
    rest_operation update_key_registration, "UpdateKeyRegistration", ::AWS::QuickSight::UpdateKeyRegistrationRequest, ::AWS::QuickSight::UpdateKeyRegistrationResponse, "POST", "/accounts/{AwsAccountId}/key-registration", path_shape: "UpdateKeyRegistrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ThrottlingException]

    # Updates the properties of an existing knowledge base.
    rest_operation update_knowledge_base, "UpdateKnowledgeBase", ::AWS::QuickSight::UpdateKnowledgeBaseRequest, ::AWS::QuickSight::UpdateKnowledgeBaseResponse, "POST", "/v1/accounts/{AwsAccountId}/knowledge-bases/{KnowledgeBaseId}", path_shape: "UpdateKnowledgeBaseRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Updates the resource permissions for a knowledge base.
    rest_operation update_knowledge_base_permissions, "UpdateKnowledgeBasePermissions", ::AWS::QuickSight::UpdateKnowledgeBasePermissionsRequest, ::AWS::QuickSight::UpdateKnowledgeBasePermissionsResponse, "POST", "/v1/accounts/{AwsAccountId}/knowledge-bases/{KnowledgeBaseId}/permissions", path_shape: "UpdateKnowledgeBasePermissionsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Updates the refresh schedule for an Amazon Quick Sight knowledge base.
    # Use this operation to change how often the knowledge base refreshes,
    # or to enable or disable the schedule. Specify the schedule by its
    # `ScheduleId`. The operation changes only the fields that you provide.
    # Any field that you omit keeps its existing value.
    rest_operation update_knowledge_base_refresh_schedule, "UpdateKnowledgeBaseRefreshSchedule", ::AWS::QuickSight::UpdateKnowledgeBaseRefreshScheduleRequest, ::AWS::QuickSight::UpdateKnowledgeBaseRefreshScheduleResponse, "PUT", "/v1/accounts/{AwsAccountId}/knowledge-bases/{KnowledgeBaseId}/kb-refresh-schedules/{ScheduleId}", path_shape: "UpdateKnowledgeBaseRefreshScheduleRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Updates the properties of an existing limits profile.
    rest_operation update_limits_profile, "UpdateLimitsProfile", ::AWS::QuickSight::UpdateLimitsProfileRequest, ::AWS::QuickSight::UpdateLimitsProfileResponse, "PUT", "/governance/limits/accounts/{accountId}/profiles/{profileId}", path_shape: "UpdateLimitsProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates an OAuthClientApplication.
    rest_operation update_o_auth_client_application, "UpdateOAuthClientApplication", ::AWS::QuickSight::UpdateOAuthClientApplicationRequest, ::AWS::QuickSight::UpdateOAuthClientApplicationResponse, "PUT", "/accounts/{AwsAccountId}/oauth-client-applications/{OAuthClientApplicationId}", path_shape: "UpdateOAuthClientApplicationRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # **Important:**
    #
    # This API controls public sharing settings for your entire Quick Sight
    # account, affecting data security and access. When you enable public
    # sharing:
    #
    # - Dashboards can be shared publicly
    # - This setting affects your entire Amazon Web Services account and all
    #   Quick Sight users
    #
    # **Before proceeding:** Ensure you understand the security implications
    # and have proper IAM permissions configured.
    #
    # Use the `UpdatePublicSharingSettings` operation to turn on or turn off
    # the public sharing settings of an Amazon Quick Sight dashboard.
    #
    # To use this operation, turn on session capacity pricing for your
    # Amazon Quick Sight account.
    #
    # Before you can turn on public sharing on your account, make sure to
    # give public sharing permissions to an administrative user in the
    # Identity and Access Management (IAM) console. For more information on
    # using IAM with Amazon Quick Sight, see [Using Quick with
    # IAM](https://docs.aws.amazon.com/quicksight/latest/user/security_iam_service-with-iam.html)
    # in the *Amazon Quick Sight User Guide*.
    rest_operation update_public_sharing_settings, "UpdatePublicSharingSettings", ::AWS::QuickSight::UpdatePublicSharingSettingsRequest, ::AWS::QuickSight::UpdatePublicSharingSettingsResponse, "PUT", "/accounts/{AwsAccountId}/public-sharing-settings", path_shape: "UpdatePublicSharingSettingsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException, UnsupportedPricingPlanException]

    # Updates a personalization configuration.
    rest_operation update_q_personalization_configuration, "UpdateQPersonalizationConfiguration", ::AWS::QuickSight::UpdateQPersonalizationConfigurationRequest, ::AWS::QuickSight::UpdateQPersonalizationConfigurationResponse, "PUT", "/accounts/{AwsAccountId}/q-personalization-configuration", path_shape: "UpdateQPersonalizationConfigurationRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Updates the state of a Quick Sight Q Search configuration.
    rest_operation update_quick_sight_q_search_configuration, "UpdateQuickSightQSearchConfiguration", ::AWS::QuickSight::UpdateQuickSightQSearchConfigurationRequest, ::AWS::QuickSight::UpdateQuickSightQSearchConfigurationResponse, "PUT", "/accounts/{AwsAccountId}/quicksight-q-search-configuration", path_shape: "UpdateQuickSightQSearchConfigurationRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates a refresh schedule for a dataset.
    rest_operation update_refresh_schedule, "UpdateRefreshSchedule", ::AWS::QuickSight::UpdateRefreshScheduleRequest, ::AWS::QuickSight::UpdateRefreshScheduleResponse, "PUT", "/accounts/{AwsAccountId}/data-sets/{DataSetId}/refresh-schedules", path_shape: "UpdateRefreshScheduleRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ThrottlingException]

    # Updates the service role configuration that Amazon Quick Sight uses to
    # access resources in your Amazon Web Services account. To use this
    # operation, you must have the `quicksight:UpdateResourcePermissions`
    # and `iam:PassRole` permissions.
    #
    # Call this operation in the Amazon Web Services Region where your
    # Amazon Quick Sight account is registered (the home Region). You can
    # switch from a role managed by Amazon Quick Sight to a customer-managed
    # role, or replace one customer-managed role with another. You can't use
    # this operation to switch back to a role managed by Amazon Quick Sight.
    rest_operation update_resource_permissions, "UpdateResourcePermissions", ::AWS::QuickSight::UpdateResourcePermissionsRequest, ::AWS::QuickSight::UpdateResourcePermissionsResponse, "PUT", "/accounts/{AwsAccountId}/account-resource-permissions", path_shape: "UpdateResourcePermissionsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates the custom permissions that are associated with a role.
    rest_operation update_role_custom_permission, "UpdateRoleCustomPermission", ::AWS::QuickSight::UpdateRoleCustomPermissionRequest, ::AWS::QuickSight::UpdateRoleCustomPermissionResponse, "PUT", "/accounts/{AwsAccountId}/namespaces/{Namespace}/roles/{Role}/custom-permission", path_shape: "UpdateRoleCustomPermissionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Updates a self-upgrade request for a Quick user by approving, denying,
    # or verifying the request.
    rest_operation update_self_upgrade, "UpdateSelfUpgrade", ::AWS::QuickSight::UpdateSelfUpgradeRequest, ::AWS::QuickSight::UpdateSelfUpgradeResponse, "POST", "/accounts/{AwsAccountId}/namespaces/{Namespace}/update-self-upgrade-request", path_shape: "UpdateSelfUpgradeRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidNextTokenException, InvalidParameterValueException, LimitExceededException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Updates the self-upgrade configuration for a Quick account.
    rest_operation update_self_upgrade_configuration, "UpdateSelfUpgradeConfiguration", ::AWS::QuickSight::UpdateSelfUpgradeConfigurationRequest, ::AWS::QuickSight::UpdateSelfUpgradeConfigurationResponse, "PUT", "/accounts/{AwsAccountId}/namespaces/{Namespace}/self-upgrade-configuration", path_shape: "UpdateSelfUpgradeConfigurationRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Updates the metadata of an Amazon QuickSight space.
    rest_operation update_space, "UpdateSpace", ::AWS::QuickSight::UpdateSpaceRequest, ::AWS::QuickSight::UpdateSpaceResponse, "PUT", "/v1/accounts/{AwsAccountId}/spaces/{SpaceId}", path_shape: "UpdateSpaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates the permissions for an Amazon QuickSight space.
    rest_operation update_space_permissions, "UpdateSpacePermissions", ::AWS::QuickSight::UpdateSpacePermissionsRequest, ::AWS::QuickSight::UpdateSpacePermissionsResponse, "PUT", "/v1/accounts/{AwsAccountId}/spaces/{SpaceId}/permissions", path_shape: "UpdateSpacePermissionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Adds or removes resources from an Amazon QuickSight space.
    rest_operation update_space_resources, "UpdateSpaceResources", ::AWS::QuickSight::UpdateSpaceResourcesRequest, ::AWS::QuickSight::UpdateSpaceResourcesResponse, "PUT", "/v1/accounts/{AwsAccountId}/spaces/{SpaceId}/resources", path_shape: "UpdateSpaceResourcesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Updates the SPICE capacity configuration for a Quick Sight account.
    rest_operation update_spice_capacity_configuration, "UpdateSPICECapacityConfiguration", ::AWS::QuickSight::UpdateSPICECapacityConfigurationRequest, ::AWS::QuickSight::UpdateSPICECapacityConfigurationResponse, "POST", "/accounts/{AwsAccountId}/spice-capacity-configuration", path_shape: "UpdateSPICECapacityConfigurationRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, ResourceNotFoundException, ThrottlingException]

    # Updates a template from an existing Amazon Quick Sight analysis or
    # another template.
    rest_operation update_template, "UpdateTemplate", ::AWS::QuickSight::UpdateTemplateRequest, ::AWS::QuickSight::UpdateTemplateResponse, "PUT", "/accounts/{AwsAccountId}/templates/{TemplateId}", path_shape: "UpdateTemplateRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates the template alias of a template.
    rest_operation update_template_alias, "UpdateTemplateAlias", ::AWS::QuickSight::UpdateTemplateAliasRequest, ::AWS::QuickSight::UpdateTemplateAliasResponse, "PUT", "/accounts/{AwsAccountId}/templates/{TemplateId}/aliases/{AliasName}", path_shape: "UpdateTemplateAliasRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates the resource permissions for a template.
    rest_operation update_template_permissions, "UpdateTemplatePermissions", ::AWS::QuickSight::UpdateTemplatePermissionsRequest, ::AWS::QuickSight::UpdateTemplatePermissionsResponse, "PUT", "/accounts/{AwsAccountId}/templates/{TemplateId}/permissions", path_shape: "UpdateTemplatePermissionsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates a theme.
    rest_operation update_theme, "UpdateTheme", ::AWS::QuickSight::UpdateThemeRequest, ::AWS::QuickSight::UpdateThemeResponse, "PUT", "/accounts/{AwsAccountId}/themes/{ThemeId}", path_shape: "UpdateThemeRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates an alias of a theme.
    rest_operation update_theme_alias, "UpdateThemeAlias", ::AWS::QuickSight::UpdateThemeAliasRequest, ::AWS::QuickSight::UpdateThemeAliasResponse, "PUT", "/accounts/{AwsAccountId}/themes/{ThemeId}/aliases/{AliasName}", path_shape: "UpdateThemeAliasRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalFailureException, InvalidParameterValueException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates the resource permissions for a theme. Permissions apply to the
    # action to grant or 			revoke permissions on, for example
    # `"quicksight:DescribeTheme"`.
    #
    # Theme permissions apply in groupings. Valid groupings include the
    # following for the three 			levels of permissions, which are user,
    # owner, or no permissions:
    #
    # - User `"quicksight:DescribeTheme"`
    # - `"quicksight:DescribeThemeAlias"`
    # - `"quicksight:ListThemeAliases"`
    # - `"quicksight:ListThemeVersions"`
    #
    # Owner
    #
    # - `"quicksight:DescribeTheme"`
    # - `"quicksight:DescribeThemeAlias"`
    # - `"quicksight:ListThemeAliases"`
    # - `"quicksight:ListThemeVersions"`
    # - `"quicksight:DeleteTheme"`
    # - `"quicksight:UpdateTheme"`
    # - `"quicksight:CreateThemeAlias"`
    # - `"quicksight:DeleteThemeAlias"`
    # - `"quicksight:UpdateThemeAlias"`
    # - `"quicksight:UpdateThemePermissions"`
    # - `"quicksight:DescribeThemePermissions"`
    #
    # To specify no permissions, omit the permissions list.
    rest_operation update_theme_permissions, "UpdateThemePermissions", ::AWS::QuickSight::UpdateThemePermissionsRequest, ::AWS::QuickSight::UpdateThemePermissionsResponse, "PUT", "/accounts/{AwsAccountId}/themes/{ThemeId}/permissions", path_shape: "UpdateThemePermissionsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates a topic.
    rest_operation update_topic, "UpdateTopic", ::AWS::QuickSight::UpdateTopicRequest, ::AWS::QuickSight::UpdateTopicResponse, "PUT", "/accounts/{AwsAccountId}/topics/{TopicId}", path_shape: "UpdateTopicRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Updates the permissions of a topic.
    rest_operation update_topic_permissions, "UpdateTopicPermissions", ::AWS::QuickSight::UpdateTopicPermissionsRequest, ::AWS::QuickSight::UpdateTopicPermissionsResponse, "PUT", "/accounts/{AwsAccountId}/topics/{TopicId}/permissions", path_shape: "UpdateTopicPermissionsRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates the permissions of a topic.
    rest_operation update_topic_permissions_v2, "UpdateTopicPermissionsV2", ::AWS::QuickSight::UpdateTopicPermissionsV2Request, ::AWS::QuickSight::UpdateTopicPermissionsV2Response, "PUT", "/accounts/{AwsAccountId}/topicsV2/{TopicId}/permissions", path_shape: "UpdateTopicPermissionsV2Request", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    # Updates a topic refresh schedule.
    rest_operation update_topic_refresh_schedule, "UpdateTopicRefreshSchedule", ::AWS::QuickSight::UpdateTopicRefreshScheduleRequest, ::AWS::QuickSight::UpdateTopicRefreshScheduleResponse, "PUT", "/accounts/{AwsAccountId}/topics/{TopicId}/schedules/{DatasetId}", path_shape: "UpdateTopicRefreshScheduleRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Updates the definition of a Q topic.
    rest_operation update_topic_v2, "UpdateTopicV2", ::AWS::QuickSight::UpdateTopicV2Request, ::AWS::QuickSight::UpdateTopicV2Response, "PUT", "/accounts/{AwsAccountId}/topicsV2/{TopicId}", path_shape: "UpdateTopicV2Request", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Updates an Amazon Quick Sight user.
    rest_operation update_user, "UpdateUser", ::AWS::QuickSight::UpdateUserRequest, ::AWS::QuickSight::UpdateUserResponse, "PUT", "/accounts/{AwsAccountId}/namespaces/{Namespace}/users/{UserName}", path_shape: "UpdateUserRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Updates a custom permissions profile for a user.
    rest_operation update_user_custom_permission, "UpdateUserCustomPermission", ::AWS::QuickSight::UpdateUserCustomPermissionRequest, ::AWS::QuickSight::UpdateUserCustomPermissionResponse, "PUT", "/accounts/{AwsAccountId}/namespaces/{Namespace}/users/{UserName}/custom-permission", path_shape: "UpdateUserCustomPermissionRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, PreconditionNotMetException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Updates a VPC connection.
    rest_operation update_vpc_connection, "UpdateVPCConnection", ::AWS::QuickSight::UpdateVPCConnectionRequest, ::AWS::QuickSight::UpdateVPCConnectionResponse, "PUT", "/accounts/{AwsAccountId}/vpc-connections/{VPCConnectionId}", path_shape: "UpdateVPCConnectionRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalFailureException, InvalidParameterValueException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnsupportedUserEditionException]

    def describe_folder_permissions_pages(input : DescribeFolderPermissionsRequest) : ::Iterator(DescribeFolderPermissionsResponse)
      Paginators::DescribeFolderPermissions.new(self, input)
    end

    define_kwargs_overload(:describe_folder_permissions_pages, DescribeFolderPermissionsRequest, ::Iterator(DescribeFolderPermissionsResponse))

    def describe_folder_permissions_each_item(input : DescribeFolderPermissionsRequest) : ::Iterator(ResourcePermission)
      describe_folder_permissions_pages(input).flat_map do |page|
        page.permissions || ::Array(ResourcePermission?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_folder_permissions_each_item, DescribeFolderPermissionsRequest, ::Iterator(ResourcePermission))

    def describe_folder_resolved_permissions_pages(input : DescribeFolderResolvedPermissionsRequest) : ::Iterator(DescribeFolderResolvedPermissionsResponse)
      Paginators::DescribeFolderResolvedPermissions.new(self, input)
    end

    define_kwargs_overload(:describe_folder_resolved_permissions_pages, DescribeFolderResolvedPermissionsRequest, ::Iterator(DescribeFolderResolvedPermissionsResponse))

    def describe_folder_resolved_permissions_each_item(input : DescribeFolderResolvedPermissionsRequest) : ::Iterator(ResourcePermission)
      describe_folder_resolved_permissions_pages(input).flat_map do |page|
        page.permissions || ::Array(ResourcePermission?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_folder_resolved_permissions_each_item, DescribeFolderResolvedPermissionsRequest, ::Iterator(ResourcePermission))

    def list_access_control_applications_pages(input : ListAccessControlApplicationsRequest) : ::Iterator(ListAccessControlApplicationsResponse)
      Paginators::ListAccessControlApplications.new(self, input)
    end

    define_kwargs_overload(:list_access_control_applications_pages, ListAccessControlApplicationsRequest, ::Iterator(ListAccessControlApplicationsResponse))

    def list_access_control_applications_each_item(input : ListAccessControlApplicationsRequest) : ::Iterator(AccessControlApplicationSummary)
      list_access_control_applications_pages(input).flat_map do |page|
        page.access_control_applications || ::Array(AccessControlApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_control_applications_each_item, ListAccessControlApplicationsRequest, ::Iterator(AccessControlApplicationSummary))

    def list_action_connectors_pages(input : ListActionConnectorsRequest) : ::Iterator(ListActionConnectorsResponse)
      Paginators::ListActionConnectors.new(self, input)
    end

    define_kwargs_overload(:list_action_connectors_pages, ListActionConnectorsRequest, ::Iterator(ListActionConnectorsResponse))

    def list_action_connectors_each_item(input : ListActionConnectorsRequest) : ::Iterator(ActionConnectorSummary)
      list_action_connectors_pages(input).flat_map do |page|
        page.action_connector_summaries || ::Array(ActionConnectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_action_connectors_each_item, ListActionConnectorsRequest, ::Iterator(ActionConnectorSummary))

    def list_analyses_pages(input : ListAnalysesRequest) : ::Iterator(ListAnalysesResponse)
      Paginators::ListAnalyses.new(self, input)
    end

    define_kwargs_overload(:list_analyses_pages, ListAnalysesRequest, ::Iterator(ListAnalysesResponse))

    def list_analyses_each_item(input : ListAnalysesRequest) : ::Iterator(AnalysisSummary)
      list_analyses_pages(input).flat_map do |page|
        page.analysis_summary_list || ::Array(AnalysisSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_analyses_each_item, ListAnalysesRequest, ::Iterator(AnalysisSummary))

    def list_approval_policies_pages(input : ListApprovalPoliciesRequest) : ::Iterator(ListApprovalPoliciesResponse)
      Paginators::ListApprovalPolicies.new(self, input)
    end

    define_kwargs_overload(:list_approval_policies_pages, ListApprovalPoliciesRequest, ::Iterator(ListApprovalPoliciesResponse))

    def list_approval_policies_each_item(input : ListApprovalPoliciesRequest) : ::Iterator(ApprovalPolicy)
      list_approval_policies_pages(input).flat_map do |page|
        page.policies || ::Array(ApprovalPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_approval_policies_each_item, ListApprovalPoliciesRequest, ::Iterator(ApprovalPolicy))

    def list_apps_pages(input : ListAppsRequest) : ::Iterator(ListAppsResponse)
      Paginators::ListApps.new(self, input)
    end

    define_kwargs_overload(:list_apps_pages, ListAppsRequest, ::Iterator(ListAppsResponse))

    def list_apps_each_item(input : ListAppsRequest) : ::Iterator(AppSummary)
      list_apps_pages(input).flat_map do |page|
        page.app_summary_list || ::Array(AppSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_apps_each_item, ListAppsRequest, ::Iterator(AppSummary))

    def list_asset_bundle_export_jobs_pages(input : ListAssetBundleExportJobsRequest) : ::Iterator(ListAssetBundleExportJobsResponse)
      Paginators::ListAssetBundleExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_asset_bundle_export_jobs_pages, ListAssetBundleExportJobsRequest, ::Iterator(ListAssetBundleExportJobsResponse))

    def list_asset_bundle_export_jobs_each_item(input : ListAssetBundleExportJobsRequest) : ::Iterator(AssetBundleExportJobSummary)
      list_asset_bundle_export_jobs_pages(input).flat_map do |page|
        page.asset_bundle_export_job_summary_list || ::Array(AssetBundleExportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_bundle_export_jobs_each_item, ListAssetBundleExportJobsRequest, ::Iterator(AssetBundleExportJobSummary))

    def list_asset_bundle_import_jobs_pages(input : ListAssetBundleImportJobsRequest) : ::Iterator(ListAssetBundleImportJobsResponse)
      Paginators::ListAssetBundleImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_asset_bundle_import_jobs_pages, ListAssetBundleImportJobsRequest, ::Iterator(ListAssetBundleImportJobsResponse))

    def list_asset_bundle_import_jobs_each_item(input : ListAssetBundleImportJobsRequest) : ::Iterator(AssetBundleImportJobSummary)
      list_asset_bundle_import_jobs_pages(input).flat_map do |page|
        page.asset_bundle_import_job_summary_list || ::Array(AssetBundleImportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_bundle_import_jobs_each_item, ListAssetBundleImportJobsRequest, ::Iterator(AssetBundleImportJobSummary))

    def list_brands_pages(input : ListBrandsRequest) : ::Iterator(ListBrandsResponse)
      Paginators::ListBrands.new(self, input)
    end

    define_kwargs_overload(:list_brands_pages, ListBrandsRequest, ::Iterator(ListBrandsResponse))

    def list_brands_each_item(input : ListBrandsRequest) : ::Iterator(BrandSummary)
      list_brands_pages(input).flat_map do |page|
        page.brands || ::Array(BrandSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_brands_each_item, ListBrandsRequest, ::Iterator(BrandSummary))

    def list_custom_permissions_pages(input : ListCustomPermissionsRequest) : ::Iterator(ListCustomPermissionsResponse)
      Paginators::ListCustomPermissions.new(self, input)
    end

    define_kwargs_overload(:list_custom_permissions_pages, ListCustomPermissionsRequest, ::Iterator(ListCustomPermissionsResponse))

    def list_custom_permissions_each_item(input : ListCustomPermissionsRequest) : ::Iterator(CustomPermissions)
      list_custom_permissions_pages(input).flat_map do |page|
        page.custom_permissions_list || ::Array(CustomPermissions?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_permissions_each_item, ListCustomPermissionsRequest, ::Iterator(CustomPermissions))

    def list_dashboards_pages(input : ListDashboardsRequest) : ::Iterator(ListDashboardsResponse)
      Paginators::ListDashboards.new(self, input)
    end

    define_kwargs_overload(:list_dashboards_pages, ListDashboardsRequest, ::Iterator(ListDashboardsResponse))

    def list_dashboards_each_item(input : ListDashboardsRequest) : ::Iterator(DashboardSummary)
      list_dashboards_pages(input).flat_map do |page|
        page.dashboard_summary_list || ::Array(DashboardSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dashboards_each_item, ListDashboardsRequest, ::Iterator(DashboardSummary))

    def list_dashboard_versions_pages(input : ListDashboardVersionsRequest) : ::Iterator(ListDashboardVersionsResponse)
      Paginators::ListDashboardVersions.new(self, input)
    end

    define_kwargs_overload(:list_dashboard_versions_pages, ListDashboardVersionsRequest, ::Iterator(ListDashboardVersionsResponse))

    def list_dashboard_versions_each_item(input : ListDashboardVersionsRequest) : ::Iterator(DashboardVersionSummary)
      list_dashboard_versions_pages(input).flat_map do |page|
        page.dashboard_version_summary_list || ::Array(DashboardVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dashboard_versions_each_item, ListDashboardVersionsRequest, ::Iterator(DashboardVersionSummary))

    def list_data_sets_pages(input : ListDataSetsRequest) : ::Iterator(ListDataSetsResponse)
      Paginators::ListDataSets.new(self, input)
    end

    define_kwargs_overload(:list_data_sets_pages, ListDataSetsRequest, ::Iterator(ListDataSetsResponse))

    def list_data_sets_each_item(input : ListDataSetsRequest) : ::Iterator(DataSetSummary)
      list_data_sets_pages(input).flat_map do |page|
        page.data_set_summaries || ::Array(DataSetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_sets_each_item, ListDataSetsRequest, ::Iterator(DataSetSummary))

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

    def list_dlp_settings_pages(input : ListDlpSettingsRequest) : ::Iterator(ListDlpSettingsResponse)
      Paginators::ListDlpSettings.new(self, input)
    end

    define_kwargs_overload(:list_dlp_settings_pages, ListDlpSettingsRequest, ::Iterator(ListDlpSettingsResponse))

    def list_dlp_settings_each_item(input : ListDlpSettingsRequest) : ::Iterator(DlpSettingSummary)
      list_dlp_settings_pages(input).flat_map do |page|
        page.dlp_setting_summaries || ::Array(DlpSettingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dlp_settings_each_item, ListDlpSettingsRequest, ::Iterator(DlpSettingSummary))

    def list_flows_pages(input : ListFlowsRequest) : ::Iterator(ListFlowsResponse)
      Paginators::ListFlows.new(self, input)
    end

    define_kwargs_overload(:list_flows_pages, ListFlowsRequest, ::Iterator(ListFlowsResponse))

    def list_flows_each_item(input : ListFlowsRequest) : ::Iterator(FlowSummary)
      list_flows_pages(input).flat_map do |page|
        page.flow_summary_list || ::Array(FlowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flows_each_item, ListFlowsRequest, ::Iterator(FlowSummary))

    def list_folder_members_pages(input : ListFolderMembersRequest) : ::Iterator(ListFolderMembersResponse)
      Paginators::ListFolderMembers.new(self, input)
    end

    define_kwargs_overload(:list_folder_members_pages, ListFolderMembersRequest, ::Iterator(ListFolderMembersResponse))

    def list_folder_members_each_item(input : ListFolderMembersRequest) : ::Iterator(MemberIdArnPair)
      list_folder_members_pages(input).flat_map do |page|
        page.folder_member_list || ::Array(MemberIdArnPair?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_folder_members_each_item, ListFolderMembersRequest, ::Iterator(MemberIdArnPair))

    def list_folders_pages(input : ListFoldersRequest) : ::Iterator(ListFoldersResponse)
      Paginators::ListFolders.new(self, input)
    end

    define_kwargs_overload(:list_folders_pages, ListFoldersRequest, ::Iterator(ListFoldersResponse))

    def list_folders_each_item(input : ListFoldersRequest) : ::Iterator(FolderSummary)
      list_folders_pages(input).flat_map do |page|
        page.folder_summary_list || ::Array(FolderSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_folders_each_item, ListFoldersRequest, ::Iterator(FolderSummary))

    def list_folders_for_resource_pages(input : ListFoldersForResourceRequest) : ::Iterator(ListFoldersForResourceResponse)
      Paginators::ListFoldersForResource.new(self, input)
    end

    define_kwargs_overload(:list_folders_for_resource_pages, ListFoldersForResourceRequest, ::Iterator(ListFoldersForResourceResponse))

    def list_folders_for_resource_each_item(input : ListFoldersForResourceRequest) : ::Iterator(::String)
      list_folders_for_resource_pages(input).flat_map do |page|
        page.folders || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_folders_for_resource_each_item, ListFoldersForResourceRequest, ::Iterator(::String))

    def list_group_memberships_pages(input : ListGroupMembershipsRequest) : ::Iterator(ListGroupMembershipsResponse)
      Paginators::ListGroupMemberships.new(self, input)
    end

    define_kwargs_overload(:list_group_memberships_pages, ListGroupMembershipsRequest, ::Iterator(ListGroupMembershipsResponse))

    def list_group_memberships_each_item(input : ListGroupMembershipsRequest) : ::Iterator(GroupMember)
      list_group_memberships_pages(input).flat_map do |page|
        page.group_member_list || ::Array(GroupMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_group_memberships_each_item, ListGroupMembershipsRequest, ::Iterator(GroupMember))

    def list_groups_pages(input : ListGroupsRequest) : ::Iterator(ListGroupsResponse)
      Paginators::ListGroups.new(self, input)
    end

    define_kwargs_overload(:list_groups_pages, ListGroupsRequest, ::Iterator(ListGroupsResponse))

    def list_groups_each_item(input : ListGroupsRequest) : ::Iterator(Group)
      list_groups_pages(input).flat_map do |page|
        page.group_list || ::Array(Group?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_each_item, ListGroupsRequest, ::Iterator(Group))

    def list_iam_policy_assignments_pages(input : ListIAMPolicyAssignmentsRequest) : ::Iterator(ListIAMPolicyAssignmentsResponse)
      Paginators::ListIAMPolicyAssignments.new(self, input)
    end

    define_kwargs_overload(:list_iam_policy_assignments_pages, ListIAMPolicyAssignmentsRequest, ::Iterator(ListIAMPolicyAssignmentsResponse))

    def list_iam_policy_assignments_each_item(input : ListIAMPolicyAssignmentsRequest) : ::Iterator(IAMPolicyAssignmentSummary)
      list_iam_policy_assignments_pages(input).flat_map do |page|
        page.iam_policy_assignments || ::Array(IAMPolicyAssignmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_iam_policy_assignments_each_item, ListIAMPolicyAssignmentsRequest, ::Iterator(IAMPolicyAssignmentSummary))

    def list_iam_policy_assignments_for_user_pages(input : ListIAMPolicyAssignmentsForUserRequest) : ::Iterator(ListIAMPolicyAssignmentsForUserResponse)
      Paginators::ListIAMPolicyAssignmentsForUser.new(self, input)
    end

    define_kwargs_overload(:list_iam_policy_assignments_for_user_pages, ListIAMPolicyAssignmentsForUserRequest, ::Iterator(ListIAMPolicyAssignmentsForUserResponse))

    def list_iam_policy_assignments_for_user_each_item(input : ListIAMPolicyAssignmentsForUserRequest) : ::Iterator(ActiveIAMPolicyAssignment)
      list_iam_policy_assignments_for_user_pages(input).flat_map do |page|
        page.active_assignments || ::Array(ActiveIAMPolicyAssignment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_iam_policy_assignments_for_user_each_item, ListIAMPolicyAssignmentsForUserRequest, ::Iterator(ActiveIAMPolicyAssignment))

    def list_inbound_connector_application_associations_pages(input : ListInboundConnectorApplicationAssociationsRequest) : ::Iterator(ListInboundConnectorApplicationAssociationsResponse)
      Paginators::ListInboundConnectorApplicationAssociations.new(self, input)
    end

    define_kwargs_overload(:list_inbound_connector_application_associations_pages, ListInboundConnectorApplicationAssociationsRequest, ::Iterator(ListInboundConnectorApplicationAssociationsResponse))

    def list_inbound_connector_application_associations_each_item(input : ListInboundConnectorApplicationAssociationsRequest) : ::Iterator(InboundConnectorApplicationAssociationSummary)
      list_inbound_connector_application_associations_pages(input).flat_map do |page|
        page.application_associations || ::Array(InboundConnectorApplicationAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inbound_connector_application_associations_each_item, ListInboundConnectorApplicationAssociationsRequest, ::Iterator(InboundConnectorApplicationAssociationSummary))

    def list_inbound_connectors_pages(input : ListInboundConnectorsRequest) : ::Iterator(ListInboundConnectorsResponse)
      Paginators::ListInboundConnectors.new(self, input)
    end

    define_kwargs_overload(:list_inbound_connectors_pages, ListInboundConnectorsRequest, ::Iterator(ListInboundConnectorsResponse))

    def list_inbound_connectors_each_item(input : ListInboundConnectorsRequest) : ::Iterator(InboundConnectorSummary)
      list_inbound_connectors_pages(input).flat_map do |page|
        page.inbound_connector_summaries || ::Array(InboundConnectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inbound_connectors_each_item, ListInboundConnectorsRequest, ::Iterator(InboundConnectorSummary))

    def list_ingestions_pages(input : ListIngestionsRequest) : ::Iterator(ListIngestionsResponse)
      Paginators::ListIngestions.new(self, input)
    end

    define_kwargs_overload(:list_ingestions_pages, ListIngestionsRequest, ::Iterator(ListIngestionsResponse))

    def list_ingestions_each_item(input : ListIngestionsRequest) : ::Iterator(Ingestion)
      list_ingestions_pages(input).flat_map do |page|
        page.ingestions || ::Array(Ingestion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ingestions_each_item, ListIngestionsRequest, ::Iterator(Ingestion))

    def list_knowledge_base_refresh_schedules_pages(input : ListKnowledgeBaseRefreshSchedulesRequest) : ::Iterator(ListKnowledgeBaseRefreshSchedulesResponse)
      Paginators::ListKnowledgeBaseRefreshSchedules.new(self, input)
    end

    define_kwargs_overload(:list_knowledge_base_refresh_schedules_pages, ListKnowledgeBaseRefreshSchedulesRequest, ::Iterator(ListKnowledgeBaseRefreshSchedulesResponse))

    def list_knowledge_base_refresh_schedules_each_item(input : ListKnowledgeBaseRefreshSchedulesRequest) : ::Iterator(KnowledgeBaseRefreshScheduleSummary)
      list_knowledge_base_refresh_schedules_pages(input).flat_map do |page|
        page.schedule_summaries || ::Array(KnowledgeBaseRefreshScheduleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_knowledge_base_refresh_schedules_each_item, ListKnowledgeBaseRefreshSchedulesRequest, ::Iterator(KnowledgeBaseRefreshScheduleSummary))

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

    def list_limits_profiles_pages(input : ListLimitsProfilesRequest) : ::Iterator(ListLimitsProfilesResponse)
      Paginators::ListLimitsProfiles.new(self, input)
    end

    define_kwargs_overload(:list_limits_profiles_pages, ListLimitsProfilesRequest, ::Iterator(ListLimitsProfilesResponse))

    def list_limits_profiles_each_item(input : ListLimitsProfilesRequest) : ::Iterator(LimitsProfile)
      list_limits_profiles_pages(input).flat_map do |page|
        page.profiles || ::Array(LimitsProfile?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_limits_profiles_each_item, ListLimitsProfilesRequest, ::Iterator(LimitsProfile))

    def list_namespaces_pages(input : ListNamespacesRequest) : ::Iterator(ListNamespacesResponse)
      Paginators::ListNamespaces.new(self, input)
    end

    define_kwargs_overload(:list_namespaces_pages, ListNamespacesRequest, ::Iterator(ListNamespacesResponse))

    def list_namespaces_each_item(input : ListNamespacesRequest) : ::Iterator(NamespaceInfoV2)
      list_namespaces_pages(input).flat_map do |page|
        page.namespaces || ::Array(NamespaceInfoV2?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_namespaces_each_item, ListNamespacesRequest, ::Iterator(NamespaceInfoV2))

    def list_o_auth_client_applications_pages(input : ListOAuthClientApplicationsRequest) : ::Iterator(ListOAuthClientApplicationsResponse)
      Paginators::ListOAuthClientApplications.new(self, input)
    end

    define_kwargs_overload(:list_o_auth_client_applications_pages, ListOAuthClientApplicationsRequest, ::Iterator(ListOAuthClientApplicationsResponse))

    def list_o_auth_client_applications_each_item(input : ListOAuthClientApplicationsRequest) : ::Iterator(OAuthClientApplicationSummary)
      list_o_auth_client_applications_pages(input).flat_map do |page|
        page.o_auth_client_applications || ::Array(OAuthClientApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_o_auth_client_applications_each_item, ListOAuthClientApplicationsRequest, ::Iterator(OAuthClientApplicationSummary))

    def list_principals_for_policy_pages(input : ListPrincipalsForPolicyRequest) : ::Iterator(ListPrincipalsForPolicyResponse)
      Paginators::ListPrincipalsForPolicy.new(self, input)
    end

    define_kwargs_overload(:list_principals_for_policy_pages, ListPrincipalsForPolicyRequest, ::Iterator(ListPrincipalsForPolicyResponse))

    def list_principals_for_policy_each_item(input : ListPrincipalsForPolicyRequest) : ::Iterator(PolicyPrincipal)
      list_principals_for_policy_pages(input).flat_map do |page|
        page.principals || ::Array(PolicyPrincipal?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_principals_for_policy_each_item, ListPrincipalsForPolicyRequest, ::Iterator(PolicyPrincipal))

    def list_role_memberships_pages(input : ListRoleMembershipsRequest) : ::Iterator(ListRoleMembershipsResponse)
      Paginators::ListRoleMemberships.new(self, input)
    end

    define_kwargs_overload(:list_role_memberships_pages, ListRoleMembershipsRequest, ::Iterator(ListRoleMembershipsResponse))

    def list_role_memberships_each_item(input : ListRoleMembershipsRequest) : ::Iterator(::String)
      list_role_memberships_pages(input).flat_map do |page|
        page.members_list || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_role_memberships_each_item, ListRoleMembershipsRequest, ::Iterator(::String))

    def list_template_aliases_pages(input : ListTemplateAliasesRequest) : ::Iterator(ListTemplateAliasesResponse)
      Paginators::ListTemplateAliases.new(self, input)
    end

    define_kwargs_overload(:list_template_aliases_pages, ListTemplateAliasesRequest, ::Iterator(ListTemplateAliasesResponse))

    def list_template_aliases_each_item(input : ListTemplateAliasesRequest) : ::Iterator(TemplateAlias)
      list_template_aliases_pages(input).flat_map do |page|
        page.template_alias_list || ::Array(TemplateAlias?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_template_aliases_each_item, ListTemplateAliasesRequest, ::Iterator(TemplateAlias))

    def list_templates_pages(input : ListTemplatesRequest) : ::Iterator(ListTemplatesResponse)
      Paginators::ListTemplates.new(self, input)
    end

    define_kwargs_overload(:list_templates_pages, ListTemplatesRequest, ::Iterator(ListTemplatesResponse))

    def list_templates_each_item(input : ListTemplatesRequest) : ::Iterator(TemplateSummary)
      list_templates_pages(input).flat_map do |page|
        page.template_summary_list || ::Array(TemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_templates_each_item, ListTemplatesRequest, ::Iterator(TemplateSummary))

    def list_template_versions_pages(input : ListTemplateVersionsRequest) : ::Iterator(ListTemplateVersionsResponse)
      Paginators::ListTemplateVersions.new(self, input)
    end

    define_kwargs_overload(:list_template_versions_pages, ListTemplateVersionsRequest, ::Iterator(ListTemplateVersionsResponse))

    def list_template_versions_each_item(input : ListTemplateVersionsRequest) : ::Iterator(TemplateVersionSummary)
      list_template_versions_pages(input).flat_map do |page|
        page.template_version_summary_list || ::Array(TemplateVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_template_versions_each_item, ListTemplateVersionsRequest, ::Iterator(TemplateVersionSummary))

    def list_themes_pages(input : ListThemesRequest) : ::Iterator(ListThemesResponse)
      Paginators::ListThemes.new(self, input)
    end

    define_kwargs_overload(:list_themes_pages, ListThemesRequest, ::Iterator(ListThemesResponse))

    def list_themes_each_item(input : ListThemesRequest) : ::Iterator(ThemeSummary)
      list_themes_pages(input).flat_map do |page|
        page.theme_summary_list || ::Array(ThemeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_themes_each_item, ListThemesRequest, ::Iterator(ThemeSummary))

    def list_theme_versions_pages(input : ListThemeVersionsRequest) : ::Iterator(ListThemeVersionsResponse)
      Paginators::ListThemeVersions.new(self, input)
    end

    define_kwargs_overload(:list_theme_versions_pages, ListThemeVersionsRequest, ::Iterator(ListThemeVersionsResponse))

    def list_theme_versions_each_item(input : ListThemeVersionsRequest) : ::Iterator(ThemeVersionSummary)
      list_theme_versions_pages(input).flat_map do |page|
        page.theme_version_summary_list || ::Array(ThemeVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_theme_versions_each_item, ListThemeVersionsRequest, ::Iterator(ThemeVersionSummary))

    def list_topics_pages(input : ListTopicsRequest) : ::Iterator(ListTopicsResponse)
      Paginators::ListTopics.new(self, input)
    end

    define_kwargs_overload(:list_topics_pages, ListTopicsRequest, ::Iterator(ListTopicsResponse))

    def list_topics_each_item(input : ListTopicsRequest) : ::Iterator(TopicSummary)
      list_topics_pages(input).flat_map do |page|
        page.topics_summaries || ::Array(TopicSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_topics_each_item, ListTopicsRequest, ::Iterator(TopicSummary))

    def list_topics_v2_pages(input : ListTopicsV2Request) : ::Iterator(ListTopicsV2Response)
      Paginators::ListTopicsV2.new(self, input)
    end

    define_kwargs_overload(:list_topics_v2_pages, ListTopicsV2Request, ::Iterator(ListTopicsV2Response))

    def list_topics_v2_each_item(input : ListTopicsV2Request) : ::Iterator(TopicV2Summary)
      list_topics_v2_pages(input).flat_map do |page|
        page.topic_summary_list || ::Array(TopicV2Summary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_topics_v2_each_item, ListTopicsV2Request, ::Iterator(TopicV2Summary))

    def list_user_groups_pages(input : ListUserGroupsRequest) : ::Iterator(ListUserGroupsResponse)
      Paginators::ListUserGroups.new(self, input)
    end

    define_kwargs_overload(:list_user_groups_pages, ListUserGroupsRequest, ::Iterator(ListUserGroupsResponse))

    def list_user_groups_each_item(input : ListUserGroupsRequest) : ::Iterator(Group)
      list_user_groups_pages(input).flat_map do |page|
        page.group_list || ::Array(Group?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_user_groups_each_item, ListUserGroupsRequest, ::Iterator(Group))

    def list_users_pages(input : ListUsersRequest) : ::Iterator(ListUsersResponse)
      Paginators::ListUsers.new(self, input)
    end

    define_kwargs_overload(:list_users_pages, ListUsersRequest, ::Iterator(ListUsersResponse))

    def list_users_each_item(input : ListUsersRequest) : ::Iterator(User)
      list_users_pages(input).flat_map do |page|
        page.user_list || ::Array(User?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_users_each_item, ListUsersRequest, ::Iterator(User))

    def list_vpc_connections_pages(input : ListVPCConnectionsRequest) : ::Iterator(ListVPCConnectionsResponse)
      Paginators::ListVPCConnections.new(self, input)
    end

    define_kwargs_overload(:list_vpc_connections_pages, ListVPCConnectionsRequest, ::Iterator(ListVPCConnectionsResponse))

    def list_vpc_connections_each_item(input : ListVPCConnectionsRequest) : ::Iterator(VPCConnectionSummary)
      list_vpc_connections_pages(input).flat_map do |page|
        page.vpc_connection_summaries || ::Array(VPCConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vpc_connections_each_item, ListVPCConnectionsRequest, ::Iterator(VPCConnectionSummary))

    def search_action_connectors_pages(input : SearchActionConnectorsRequest) : ::Iterator(SearchActionConnectorsResponse)
      Paginators::SearchActionConnectors.new(self, input)
    end

    define_kwargs_overload(:search_action_connectors_pages, SearchActionConnectorsRequest, ::Iterator(SearchActionConnectorsResponse))

    def search_action_connectors_each_item(input : SearchActionConnectorsRequest) : ::Iterator(ActionConnectorSummary)
      search_action_connectors_pages(input).flat_map do |page|
        page.action_connector_summaries || ::Array(ActionConnectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_action_connectors_each_item, SearchActionConnectorsRequest, ::Iterator(ActionConnectorSummary))

    def search_analyses_pages(input : SearchAnalysesRequest) : ::Iterator(SearchAnalysesResponse)
      Paginators::SearchAnalyses.new(self, input)
    end

    define_kwargs_overload(:search_analyses_pages, SearchAnalysesRequest, ::Iterator(SearchAnalysesResponse))

    def search_analyses_each_item(input : SearchAnalysesRequest) : ::Iterator(AnalysisSummary)
      search_analyses_pages(input).flat_map do |page|
        page.analysis_summary_list || ::Array(AnalysisSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_analyses_each_item, SearchAnalysesRequest, ::Iterator(AnalysisSummary))

    def search_apps_pages(input : SearchAppsRequest) : ::Iterator(SearchAppsResponse)
      Paginators::SearchApps.new(self, input)
    end

    define_kwargs_overload(:search_apps_pages, SearchAppsRequest, ::Iterator(SearchAppsResponse))

    def search_apps_each_item(input : SearchAppsRequest) : ::Iterator(AppSummary)
      search_apps_pages(input).flat_map do |page|
        page.app_summary_list || ::Array(AppSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_apps_each_item, SearchAppsRequest, ::Iterator(AppSummary))

    def search_dashboards_pages(input : SearchDashboardsRequest) : ::Iterator(SearchDashboardsResponse)
      Paginators::SearchDashboards.new(self, input)
    end

    define_kwargs_overload(:search_dashboards_pages, SearchDashboardsRequest, ::Iterator(SearchDashboardsResponse))

    def search_dashboards_each_item(input : SearchDashboardsRequest) : ::Iterator(DashboardSummary)
      search_dashboards_pages(input).flat_map do |page|
        page.dashboard_summary_list || ::Array(DashboardSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_dashboards_each_item, SearchDashboardsRequest, ::Iterator(DashboardSummary))

    def search_data_sets_pages(input : SearchDataSetsRequest) : ::Iterator(SearchDataSetsResponse)
      Paginators::SearchDataSets.new(self, input)
    end

    define_kwargs_overload(:search_data_sets_pages, SearchDataSetsRequest, ::Iterator(SearchDataSetsResponse))

    def search_data_sets_each_item(input : SearchDataSetsRequest) : ::Iterator(DataSetSummary)
      search_data_sets_pages(input).flat_map do |page|
        page.data_set_summaries || ::Array(DataSetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_data_sets_each_item, SearchDataSetsRequest, ::Iterator(DataSetSummary))

    def search_data_sources_pages(input : SearchDataSourcesRequest) : ::Iterator(SearchDataSourcesResponse)
      Paginators::SearchDataSources.new(self, input)
    end

    define_kwargs_overload(:search_data_sources_pages, SearchDataSourcesRequest, ::Iterator(SearchDataSourcesResponse))

    def search_data_sources_each_item(input : SearchDataSourcesRequest) : ::Iterator(DataSourceSummary)
      search_data_sources_pages(input).flat_map do |page|
        page.data_source_summaries || ::Array(DataSourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_data_sources_each_item, SearchDataSourcesRequest, ::Iterator(DataSourceSummary))

    def search_flows_pages(input : SearchFlowsRequest) : ::Iterator(SearchFlowsResponse)
      Paginators::SearchFlows.new(self, input)
    end

    define_kwargs_overload(:search_flows_pages, SearchFlowsRequest, ::Iterator(SearchFlowsResponse))

    def search_flows_each_item(input : SearchFlowsRequest) : ::Iterator(FlowSummary)
      search_flows_pages(input).flat_map do |page|
        page.flow_summary_list || ::Array(FlowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_flows_each_item, SearchFlowsRequest, ::Iterator(FlowSummary))

    def search_folders_pages(input : SearchFoldersRequest) : ::Iterator(SearchFoldersResponse)
      Paginators::SearchFolders.new(self, input)
    end

    define_kwargs_overload(:search_folders_pages, SearchFoldersRequest, ::Iterator(SearchFoldersResponse))

    def search_folders_each_item(input : SearchFoldersRequest) : ::Iterator(FolderSummary)
      search_folders_pages(input).flat_map do |page|
        page.folder_summary_list || ::Array(FolderSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_folders_each_item, SearchFoldersRequest, ::Iterator(FolderSummary))

    def search_groups_pages(input : SearchGroupsRequest) : ::Iterator(SearchGroupsResponse)
      Paginators::SearchGroups.new(self, input)
    end

    define_kwargs_overload(:search_groups_pages, SearchGroupsRequest, ::Iterator(SearchGroupsResponse))

    def search_groups_each_item(input : SearchGroupsRequest) : ::Iterator(Group)
      search_groups_pages(input).flat_map do |page|
        page.group_list || ::Array(Group?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_groups_each_item, SearchGroupsRequest, ::Iterator(Group))

    def search_knowledge_bases_pages(input : SearchKnowledgeBasesRequest) : ::Iterator(SearchKnowledgeBasesResponse)
      Paginators::SearchKnowledgeBases.new(self, input)
    end

    define_kwargs_overload(:search_knowledge_bases_pages, SearchKnowledgeBasesRequest, ::Iterator(SearchKnowledgeBasesResponse))

    def search_knowledge_bases_each_item(input : SearchKnowledgeBasesRequest) : ::Iterator(KnowledgeBaseSummary)
      search_knowledge_bases_pages(input).flat_map do |page|
        page.knowledge_base_summaries || ::Array(KnowledgeBaseSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_knowledge_bases_each_item, SearchKnowledgeBasesRequest, ::Iterator(KnowledgeBaseSummary))

    def search_topics_pages(input : SearchTopicsRequest) : ::Iterator(SearchTopicsResponse)
      Paginators::SearchTopics.new(self, input)
    end

    define_kwargs_overload(:search_topics_pages, SearchTopicsRequest, ::Iterator(SearchTopicsResponse))

    def search_topics_each_item(input : SearchTopicsRequest) : ::Iterator(TopicSummary)
      search_topics_pages(input).flat_map do |page|
        page.topic_summary_list || ::Array(TopicSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_topics_each_item, SearchTopicsRequest, ::Iterator(TopicSummary))

    def search_topics_v2_pages(input : SearchTopicsV2Request) : ::Iterator(SearchTopicsV2Response)
      Paginators::SearchTopicsV2.new(self, input)
    end

    define_kwargs_overload(:search_topics_v2_pages, SearchTopicsV2Request, ::Iterator(SearchTopicsV2Response))

    def search_topics_v2_each_item(input : SearchTopicsV2Request) : ::Iterator(TopicV2Summary)
      search_topics_v2_pages(input).flat_map do |page|
        page.topic_summary_list || ::Array(TopicV2Summary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_topics_v2_each_item, SearchTopicsV2Request, ::Iterator(TopicV2Summary))
    OPERATIONS = {
      {name: :batch_create_topic_reviewed_answer, input: BatchCreateTopicReviewedAnswerRequest, output: BatchCreateTopicReviewedAnswerResponse, kind: :request},
      {name: :batch_delete_knowledge_base, input: BatchDeleteKnowledgeBaseRequest, output: BatchDeleteKnowledgeBaseResponse, kind: :request},
      {name: :batch_delete_policy_assignment_by_policy, input: BatchDeletePolicyAssignmentByPolicyRequest, output: BatchDeletePolicyAssignmentByPolicyResponse, kind: :request},
      {name: :batch_delete_topic_reviewed_answer, input: BatchDeleteTopicReviewedAnswerRequest, output: BatchDeleteTopicReviewedAnswerResponse, kind: :request},
      {name: :batch_describe_user_limits, input: BatchDescribeUserLimitsRequest, output: BatchDescribeUserLimitsResponse, kind: :request},
      {name: :batch_put_policy_assignment_by_policy, input: BatchPutPolicyAssignmentByPolicyRequest, output: BatchPutPolicyAssignmentByPolicyResponse, kind: :request},
      {name: :cancel_ingestion, input: CancelIngestionRequest, output: CancelIngestionResponse, kind: :request},
      {name: :create_access_control_application, input: CreateAccessControlApplicationRequest, output: CreateAccessControlApplicationResponse, kind: :request},
      {name: :create_access_control_application_secret, input: CreateAccessControlApplicationSecretRequest, output: CreateAccessControlApplicationSecretResponse, kind: :request},
      {name: :create_account_customization, input: CreateAccountCustomizationRequest, output: CreateAccountCustomizationResponse, kind: :request},
      {name: :create_account_subscription, input: CreateAccountSubscriptionRequest, output: CreateAccountSubscriptionResponse, kind: :request},
      {name: :create_action_connector, input: CreateActionConnectorRequest, output: CreateActionConnectorResponse, kind: :request},
      {name: :create_agent, input: CreateAgentRequest, output: CreateAgentResponse, kind: :request},
      {name: :create_analysis, input: CreateAnalysisRequest, output: CreateAnalysisResponse, kind: :request},
      {name: :create_approval_policy, input: CreateApprovalPolicyRequest, output: CreateApprovalPolicyResponse, kind: :request},
      {name: :create_brand, input: CreateBrandRequest, output: CreateBrandResponse, kind: :request},
      {name: :create_custom_permissions, input: CreateCustomPermissionsRequest, output: CreateCustomPermissionsResponse, kind: :request},
      {name: :create_dashboard, input: CreateDashboardRequest, output: CreateDashboardResponse, kind: :request},
      {name: :create_data_set, input: CreateDataSetRequest, output: CreateDataSetResponse, kind: :request},
      {name: :create_data_source, input: CreateDataSourceRequest, output: CreateDataSourceResponse, kind: :request},
      {name: :create_dlp_setting, input: CreateDlpSettingRequest, output: CreateDlpSettingResponse, kind: :request},
      {name: :create_flow, input: CreateFlowRequest, output: CreateFlowResponse, kind: :request},
      {name: :create_folder, input: CreateFolderRequest, output: CreateFolderResponse, kind: :request},
      {name: :create_folder_membership, input: CreateFolderMembershipRequest, output: CreateFolderMembershipResponse, kind: :request},
      {name: :create_group, input: CreateGroupRequest, output: CreateGroupResponse, kind: :request},
      {name: :create_group_membership, input: CreateGroupMembershipRequest, output: CreateGroupMembershipResponse, kind: :request},
      {name: :create_iam_policy_assignment, input: CreateIAMPolicyAssignmentRequest, output: CreateIAMPolicyAssignmentResponse, kind: :request},
      {name: :create_inbound_connector, input: CreateInboundConnectorRequest, output: CreateInboundConnectorResponse, kind: :request},
      {name: :create_ingestion, input: CreateIngestionRequest, output: CreateIngestionResponse, kind: :request},
      {name: :create_knowledge_base, input: CreateKnowledgeBaseRequest, output: CreateKnowledgeBaseResponse, kind: :request},
      {name: :create_knowledge_base_refresh_schedule, input: CreateKnowledgeBaseRefreshScheduleRequest, output: CreateKnowledgeBaseRefreshScheduleResponse, kind: :request},
      {name: :create_limits_profile, input: CreateLimitsProfileRequest, output: CreateLimitsProfileResponse, kind: :request},
      {name: :create_namespace, input: CreateNamespaceRequest, output: CreateNamespaceResponse, kind: :request},
      {name: :create_o_auth_client_application, input: CreateOAuthClientApplicationRequest, output: CreateOAuthClientApplicationResponse, kind: :request},
      {name: :create_refresh_schedule, input: CreateRefreshScheduleRequest, output: CreateRefreshScheduleResponse, kind: :request},
      {name: :create_role_membership, input: CreateRoleMembershipRequest, output: CreateRoleMembershipResponse, kind: :request},
      {name: :create_space, input: CreateSpaceRequest, output: CreateSpaceResponse, kind: :request},
      {name: :create_template, input: CreateTemplateRequest, output: CreateTemplateResponse, kind: :request},
      {name: :create_template_alias, input: CreateTemplateAliasRequest, output: CreateTemplateAliasResponse, kind: :request},
      {name: :create_theme, input: CreateThemeRequest, output: CreateThemeResponse, kind: :request},
      {name: :create_theme_alias, input: CreateThemeAliasRequest, output: CreateThemeAliasResponse, kind: :request},
      {name: :create_topic, input: CreateTopicRequest, output: CreateTopicResponse, kind: :request},
      {name: :create_topic_refresh_schedule, input: CreateTopicRefreshScheduleRequest, output: CreateTopicRefreshScheduleResponse, kind: :request},
      {name: :create_topic_v2, input: CreateTopicV2Request, output: CreateTopicV2Response, kind: :request},
      {name: :create_vpc_connection, input: CreateVPCConnectionRequest, output: CreateVPCConnectionResponse, kind: :request},
      {name: :delete_access_control_application, input: DeleteAccessControlApplicationRequest, output: DeleteAccessControlApplicationResponse, kind: :request},
      {name: :delete_access_control_application_secret, input: DeleteAccessControlApplicationSecretRequest, output: DeleteAccessControlApplicationSecretResponse, kind: :request},
      {name: :delete_account_customization, input: DeleteAccountCustomizationRequest, output: DeleteAccountCustomizationResponse, kind: :request},
      {name: :delete_account_custom_permission, input: DeleteAccountCustomPermissionRequest, output: DeleteAccountCustomPermissionResponse, kind: :request},
      {name: :delete_account_subscription, input: DeleteAccountSubscriptionRequest, output: DeleteAccountSubscriptionResponse, kind: :request},
      {name: :delete_action_connector, input: DeleteActionConnectorRequest, output: DeleteActionConnectorResponse, kind: :request},
      {name: :delete_agent, input: DeleteAgentRequest, output: DeleteAgentResponse, kind: :request},
      {name: :delete_analysis, input: DeleteAnalysisRequest, output: DeleteAnalysisResponse, kind: :request},
      {name: :delete_app, input: DeleteAppRequest, output: DeleteAppResponse, kind: :request},
      {name: :delete_approval_policy, input: DeleteApprovalPolicyRequest, output: DeleteApprovalPolicyResponse, kind: :request},
      {name: :delete_brand, input: DeleteBrandRequest, output: DeleteBrandResponse, kind: :request},
      {name: :delete_brand_assignment, input: DeleteBrandAssignmentRequest, output: DeleteBrandAssignmentResponse, kind: :request},
      {name: :delete_custom_permissions, input: DeleteCustomPermissionsRequest, output: DeleteCustomPermissionsResponse, kind: :request},
      {name: :delete_dashboard, input: DeleteDashboardRequest, output: DeleteDashboardResponse, kind: :request},
      {name: :delete_data_set, input: DeleteDataSetRequest, output: DeleteDataSetResponse, kind: :request},
      {name: :delete_data_set_refresh_properties, input: DeleteDataSetRefreshPropertiesRequest, output: DeleteDataSetRefreshPropertiesResponse, kind: :request},
      {name: :delete_data_source, input: DeleteDataSourceRequest, output: DeleteDataSourceResponse, kind: :request},
      {name: :delete_default_q_business_application, input: DeleteDefaultQBusinessApplicationRequest, output: DeleteDefaultQBusinessApplicationResponse, kind: :request},
      {name: :delete_dlp_setting, input: DeleteDlpSettingRequest, output: DeleteDlpSettingResponse, kind: :request},
      {name: :delete_flow, input: DeleteFlowRequest, output: DeleteFlowResponse, kind: :request},
      {name: :delete_folder, input: DeleteFolderRequest, output: DeleteFolderResponse, kind: :request},
      {name: :delete_folder_membership, input: DeleteFolderMembershipRequest, output: DeleteFolderMembershipResponse, kind: :request},
      {name: :delete_group, input: DeleteGroupRequest, output: DeleteGroupResponse, kind: :request},
      {name: :delete_group_membership, input: DeleteGroupMembershipRequest, output: DeleteGroupMembershipResponse, kind: :request},
      {name: :delete_iam_policy_assignment, input: DeleteIAMPolicyAssignmentRequest, output: DeleteIAMPolicyAssignmentResponse, kind: :request},
      {name: :delete_identity_propagation_config, input: DeleteIdentityPropagationConfigRequest, output: DeleteIdentityPropagationConfigResponse, kind: :request},
      {name: :delete_inbound_connector, input: DeleteInboundConnectorRequest, output: DeleteInboundConnectorResponse, kind: :request},
      {name: :delete_knowledge_base, input: DeleteKnowledgeBaseRequest, output: DeleteKnowledgeBaseResponse, kind: :request},
      {name: :delete_knowledge_base_refresh_schedule, input: DeleteKnowledgeBaseRefreshScheduleRequest, output: DeleteKnowledgeBaseRefreshScheduleResponse, kind: :request},
      {name: :delete_limits_profile, input: DeleteLimitsProfileRequest, output: DeleteLimitsProfileResponse, kind: :request},
      {name: :delete_namespace, input: DeleteNamespaceRequest, output: DeleteNamespaceResponse, kind: :request},
      {name: :delete_o_auth_client_application, input: DeleteOAuthClientApplicationRequest, output: DeleteOAuthClientApplicationResponse, kind: :request},
      {name: :delete_policy_assignment, input: DeletePolicyAssignmentRequest, output: DeletePolicyAssignmentResponse, kind: :request},
      {name: :delete_refresh_schedule, input: DeleteRefreshScheduleRequest, output: DeleteRefreshScheduleResponse, kind: :request},
      {name: :delete_role_custom_permission, input: DeleteRoleCustomPermissionRequest, output: DeleteRoleCustomPermissionResponse, kind: :request},
      {name: :delete_role_membership, input: DeleteRoleMembershipRequest, output: DeleteRoleMembershipResponse, kind: :request},
      {name: :delete_space, input: DeleteSpaceRequest, output: DeleteSpaceResponse, kind: :request},
      {name: :delete_template, input: DeleteTemplateRequest, output: DeleteTemplateResponse, kind: :request},
      {name: :delete_template_alias, input: DeleteTemplateAliasRequest, output: DeleteTemplateAliasResponse, kind: :request},
      {name: :delete_theme, input: DeleteThemeRequest, output: DeleteThemeResponse, kind: :request},
      {name: :delete_theme_alias, input: DeleteThemeAliasRequest, output: DeleteThemeAliasResponse, kind: :request},
      {name: :delete_topic, input: DeleteTopicRequest, output: DeleteTopicResponse, kind: :request},
      {name: :delete_topic_refresh_schedule, input: DeleteTopicRefreshScheduleRequest, output: DeleteTopicRefreshScheduleResponse, kind: :request},
      {name: :delete_topic_v2, input: DeleteTopicV2Request, output: DeleteTopicV2Response, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: DeleteUserResponse, kind: :request},
      {name: :delete_user_by_principal_id, input: DeleteUserByPrincipalIdRequest, output: DeleteUserByPrincipalIdResponse, kind: :request},
      {name: :delete_user_custom_permission, input: DeleteUserCustomPermissionRequest, output: DeleteUserCustomPermissionResponse, kind: :request},
      {name: :delete_vpc_connection, input: DeleteVPCConnectionRequest, output: DeleteVPCConnectionResponse, kind: :request},
      {name: :describe_access_control_application, input: DescribeAccessControlApplicationRequest, output: DescribeAccessControlApplicationResponse, kind: :request},
      {name: :describe_account_customization, input: DescribeAccountCustomizationRequest, output: DescribeAccountCustomizationResponse, kind: :request},
      {name: :describe_account_custom_permission, input: DescribeAccountCustomPermissionRequest, output: DescribeAccountCustomPermissionResponse, kind: :request},
      {name: :describe_account_settings, input: DescribeAccountSettingsRequest, output: DescribeAccountSettingsResponse, kind: :request},
      {name: :describe_account_subscription, input: DescribeAccountSubscriptionRequest, output: DescribeAccountSubscriptionResponse, kind: :request},
      {name: :describe_action_connector, input: DescribeActionConnectorRequest, output: DescribeActionConnectorResponse, kind: :request},
      {name: :describe_action_connector_permissions, input: DescribeActionConnectorPermissionsRequest, output: DescribeActionConnectorPermissionsResponse, kind: :request},
      {name: :describe_agent, input: DescribeAgentRequest, output: DescribeAgentResponse, kind: :request},
      {name: :describe_agent_permissions, input: DescribeAgentPermissionsRequest, output: DescribeAgentPermissionsResponse, kind: :request},
      {name: :describe_analysis, input: DescribeAnalysisRequest, output: DescribeAnalysisResponse, kind: :request},
      {name: :describe_analysis_definition, input: DescribeAnalysisDefinitionRequest, output: DescribeAnalysisDefinitionResponse, kind: :request},
      {name: :describe_analysis_permissions, input: DescribeAnalysisPermissionsRequest, output: DescribeAnalysisPermissionsResponse, kind: :request},
      {name: :describe_app, input: DescribeAppRequest, output: DescribeAppResponse, kind: :request},
      {name: :describe_app_permissions, input: DescribeAppPermissionsRequest, output: DescribeAppPermissionsResponse, kind: :request},
      {name: :describe_approval_policy, input: DescribeApprovalPolicyRequest, output: DescribeApprovalPolicyResponse, kind: :request},
      {name: :describe_asset_bundle_export_job, input: DescribeAssetBundleExportJobRequest, output: DescribeAssetBundleExportJobResponse, kind: :request},
      {name: :describe_asset_bundle_import_job, input: DescribeAssetBundleImportJobRequest, output: DescribeAssetBundleImportJobResponse, kind: :request},
      {name: :describe_automation_job, input: DescribeAutomationJobRequest, output: DescribeAutomationJobResponse, kind: :request},
      {name: :describe_brand, input: DescribeBrandRequest, output: DescribeBrandResponse, kind: :request},
      {name: :describe_brand_assignment, input: DescribeBrandAssignmentRequest, output: DescribeBrandAssignmentResponse, kind: :request},
      {name: :describe_brand_published_version, input: DescribeBrandPublishedVersionRequest, output: DescribeBrandPublishedVersionResponse, kind: :request},
      {name: :describe_custom_permissions, input: DescribeCustomPermissionsRequest, output: DescribeCustomPermissionsResponse, kind: :request},
      {name: :describe_dashboard, input: DescribeDashboardRequest, output: DescribeDashboardResponse, kind: :request},
      {name: :describe_dashboard_definition, input: DescribeDashboardDefinitionRequest, output: DescribeDashboardDefinitionResponse, kind: :request},
      {name: :describe_dashboard_permissions, input: DescribeDashboardPermissionsRequest, output: DescribeDashboardPermissionsResponse, kind: :request},
      {name: :describe_dashboard_snapshot_job, input: DescribeDashboardSnapshotJobRequest, output: DescribeDashboardSnapshotJobResponse, kind: :request},
      {name: :describe_dashboard_snapshot_job_result, input: DescribeDashboardSnapshotJobResultRequest, output: DescribeDashboardSnapshotJobResultResponse, kind: :request},
      {name: :describe_dashboards_qa_configuration, input: DescribeDashboardsQAConfigurationRequest, output: DescribeDashboardsQAConfigurationResponse, kind: :request},
      {name: :describe_data_set, input: DescribeDataSetRequest, output: DescribeDataSetResponse, kind: :request},
      {name: :describe_data_set_permissions, input: DescribeDataSetPermissionsRequest, output: DescribeDataSetPermissionsResponse, kind: :request},
      {name: :describe_data_set_refresh_properties, input: DescribeDataSetRefreshPropertiesRequest, output: DescribeDataSetRefreshPropertiesResponse, kind: :request},
      {name: :describe_data_source, input: DescribeDataSourceRequest, output: DescribeDataSourceResponse, kind: :request},
      {name: :describe_data_source_permissions, input: DescribeDataSourcePermissionsRequest, output: DescribeDataSourcePermissionsResponse, kind: :request},
      {name: :describe_default_q_business_application, input: DescribeDefaultQBusinessApplicationRequest, output: DescribeDefaultQBusinessApplicationResponse, kind: :request},
      {name: :describe_dlp_setting, input: DescribeDlpSettingRequest, output: DescribeDlpSettingResponse, kind: :request},
      {name: :describe_flow, input: DescribeFlowRequest, output: DescribeFlowResponse, kind: :request},
      {name: :describe_folder, input: DescribeFolderRequest, output: DescribeFolderResponse, kind: :request},
      {name: :describe_folder_permissions, input: DescribeFolderPermissionsRequest, output: DescribeFolderPermissionsResponse, kind: :request},
      {name: :describe_folder_resolved_permissions, input: DescribeFolderResolvedPermissionsRequest, output: DescribeFolderResolvedPermissionsResponse, kind: :request},
      {name: :describe_group, input: DescribeGroupRequest, output: DescribeGroupResponse, kind: :request},
      {name: :describe_group_membership, input: DescribeGroupMembershipRequest, output: DescribeGroupMembershipResponse, kind: :request},
      {name: :describe_iam_policy_assignment, input: DescribeIAMPolicyAssignmentRequest, output: DescribeIAMPolicyAssignmentResponse, kind: :request},
      {name: :describe_inbound_connector, input: DescribeInboundConnectorRequest, output: DescribeInboundConnectorResponse, kind: :request},
      {name: :describe_ingestion, input: DescribeIngestionRequest, output: DescribeIngestionResponse, kind: :request},
      {name: :describe_ip_restriction, input: DescribeIpRestrictionRequest, output: DescribeIpRestrictionResponse, kind: :request},
      {name: :describe_key_registration, input: DescribeKeyRegistrationRequest, output: DescribeKeyRegistrationResponse, kind: :request},
      {name: :describe_knowledge_base, input: DescribeKnowledgeBaseRequest, output: DescribeKnowledgeBaseResponse, kind: :request},
      {name: :describe_knowledge_base_permissions, input: DescribeKnowledgeBasePermissionsRequest, output: DescribeKnowledgeBasePermissionsResponse, kind: :request},
      {name: :describe_knowledge_base_refresh_schedule, input: DescribeKnowledgeBaseRefreshScheduleRequest, output: DescribeKnowledgeBaseRefreshScheduleResponse, kind: :request},
      {name: :describe_limits_profile, input: DescribeLimitsProfileRequest, output: DescribeLimitsProfileResponse, kind: :request},
      {name: :describe_namespace, input: DescribeNamespaceRequest, output: DescribeNamespaceResponse, kind: :request},
      {name: :describe_o_auth_client_application, input: DescribeOAuthClientApplicationRequest, output: DescribeOAuthClientApplicationResponse, kind: :request},
      {name: :describe_q_personalization_configuration, input: DescribeQPersonalizationConfigurationRequest, output: DescribeQPersonalizationConfigurationResponse, kind: :request},
      {name: :describe_quick_sight_q_search_configuration, input: DescribeQuickSightQSearchConfigurationRequest, output: DescribeQuickSightQSearchConfigurationResponse, kind: :request},
      {name: :describe_refresh_schedule, input: DescribeRefreshScheduleRequest, output: DescribeRefreshScheduleResponse, kind: :request},
      {name: :describe_resource_permissions, input: DescribeResourcePermissionsRequest, output: DescribeResourcePermissionsResponse, kind: :request},
      {name: :describe_role_custom_permission, input: DescribeRoleCustomPermissionRequest, output: DescribeRoleCustomPermissionResponse, kind: :request},
      {name: :describe_self_upgrade_configuration, input: DescribeSelfUpgradeConfigurationRequest, output: DescribeSelfUpgradeConfigurationResponse, kind: :request},
      {name: :describe_space, input: DescribeSpaceRequest, output: DescribeSpaceResponse, kind: :request},
      {name: :describe_space_permissions, input: DescribeSpacePermissionsRequest, output: DescribeSpacePermissionsResponse, kind: :request},
      {name: :describe_template, input: DescribeTemplateRequest, output: DescribeTemplateResponse, kind: :request},
      {name: :describe_template_alias, input: DescribeTemplateAliasRequest, output: DescribeTemplateAliasResponse, kind: :request},
      {name: :describe_template_definition, input: DescribeTemplateDefinitionRequest, output: DescribeTemplateDefinitionResponse, kind: :request},
      {name: :describe_template_permissions, input: DescribeTemplatePermissionsRequest, output: DescribeTemplatePermissionsResponse, kind: :request},
      {name: :describe_theme, input: DescribeThemeRequest, output: DescribeThemeResponse, kind: :request},
      {name: :describe_theme_alias, input: DescribeThemeAliasRequest, output: DescribeThemeAliasResponse, kind: :request},
      {name: :describe_theme_permissions, input: DescribeThemePermissionsRequest, output: DescribeThemePermissionsResponse, kind: :request},
      {name: :describe_topic, input: DescribeTopicRequest, output: DescribeTopicResponse, kind: :request},
      {name: :describe_topic_permissions, input: DescribeTopicPermissionsRequest, output: DescribeTopicPermissionsResponse, kind: :request},
      {name: :describe_topic_permissions_v2, input: DescribeTopicPermissionsV2Request, output: DescribeTopicPermissionsV2Response, kind: :request},
      {name: :describe_topic_refresh, input: DescribeTopicRefreshRequest, output: DescribeTopicRefreshResponse, kind: :request},
      {name: :describe_topic_refresh_schedule, input: DescribeTopicRefreshScheduleRequest, output: DescribeTopicRefreshScheduleResponse, kind: :request},
      {name: :describe_topic_v2, input: DescribeTopicV2Request, output: DescribeTopicV2Response, kind: :request},
      {name: :describe_user, input: DescribeUserRequest, output: DescribeUserResponse, kind: :request},
      {name: :describe_vpc_connection, input: DescribeVPCConnectionRequest, output: DescribeVPCConnectionResponse, kind: :request},
      {name: :generate_embed_url_for_anonymous_user, input: GenerateEmbedUrlForAnonymousUserRequest, output: GenerateEmbedUrlForAnonymousUserResponse, kind: :request},
      {name: :generate_embed_url_for_registered_user, input: GenerateEmbedUrlForRegisteredUserRequest, output: GenerateEmbedUrlForRegisteredUserResponse, kind: :request},
      {name: :generate_embed_url_for_registered_user_with_identity, input: GenerateEmbedUrlForRegisteredUserWithIdentityRequest, output: GenerateEmbedUrlForRegisteredUserWithIdentityResponse, kind: :request},
      {name: :get_dashboard_embed_url, input: GetDashboardEmbedUrlRequest, output: GetDashboardEmbedUrlResponse, kind: :request},
      {name: :get_flow_metadata, input: GetFlowMetadataRequest, output: GetFlowMetadataResponse, kind: :request},
      {name: :get_flow_permissions, input: GetFlowPermissionsRequest, output: GetFlowPermissionsResponse, kind: :request},
      {name: :get_identity_context, input: GetIdentityContextRequest, output: GetIdentityContextResponse, kind: :request},
      {name: :get_policy_assignment, input: GetPolicyAssignmentRequest, output: GetPolicyAssignmentResponse, kind: :request},
      {name: :get_session_embed_url, input: GetSessionEmbedUrlRequest, output: GetSessionEmbedUrlResponse, kind: :request},
      {name: :list_access_control_applications, input: ListAccessControlApplicationsRequest, output: ListAccessControlApplicationsResponse, kind: :request},
      {name: :list_action_connectors, input: ListActionConnectorsRequest, output: ListActionConnectorsResponse, kind: :request},
      {name: :list_agents, input: ListAgentsRequest, output: ListAgentsResponse, kind: :request},
      {name: :list_analyses, input: ListAnalysesRequest, output: ListAnalysesResponse, kind: :request},
      {name: :list_approval_policies, input: ListApprovalPoliciesRequest, output: ListApprovalPoliciesResponse, kind: :request},
      {name: :list_apps, input: ListAppsRequest, output: ListAppsResponse, kind: :request},
      {name: :list_asset_bundle_export_jobs, input: ListAssetBundleExportJobsRequest, output: ListAssetBundleExportJobsResponse, kind: :request},
      {name: :list_asset_bundle_import_jobs, input: ListAssetBundleImportJobsRequest, output: ListAssetBundleImportJobsResponse, kind: :request},
      {name: :list_brands, input: ListBrandsRequest, output: ListBrandsResponse, kind: :request},
      {name: :list_custom_permissions, input: ListCustomPermissionsRequest, output: ListCustomPermissionsResponse, kind: :request},
      {name: :list_dashboards, input: ListDashboardsRequest, output: ListDashboardsResponse, kind: :request},
      {name: :list_dashboard_versions, input: ListDashboardVersionsRequest, output: ListDashboardVersionsResponse, kind: :request},
      {name: :list_data_sets, input: ListDataSetsRequest, output: ListDataSetsResponse, kind: :request},
      {name: :list_data_sources, input: ListDataSourcesRequest, output: ListDataSourcesResponse, kind: :request},
      {name: :list_dlp_settings, input: ListDlpSettingsRequest, output: ListDlpSettingsResponse, kind: :request},
      {name: :list_flows, input: ListFlowsRequest, output: ListFlowsResponse, kind: :request},
      {name: :list_folder_members, input: ListFolderMembersRequest, output: ListFolderMembersResponse, kind: :request},
      {name: :list_folders, input: ListFoldersRequest, output: ListFoldersResponse, kind: :request},
      {name: :list_folders_for_resource, input: ListFoldersForResourceRequest, output: ListFoldersForResourceResponse, kind: :request},
      {name: :list_group_memberships, input: ListGroupMembershipsRequest, output: ListGroupMembershipsResponse, kind: :request},
      {name: :list_groups, input: ListGroupsRequest, output: ListGroupsResponse, kind: :request},
      {name: :list_iam_policy_assignments, input: ListIAMPolicyAssignmentsRequest, output: ListIAMPolicyAssignmentsResponse, kind: :request},
      {name: :list_iam_policy_assignments_for_user, input: ListIAMPolicyAssignmentsForUserRequest, output: ListIAMPolicyAssignmentsForUserResponse, kind: :request},
      {name: :list_identity_propagation_configs, input: ListIdentityPropagationConfigsRequest, output: ListIdentityPropagationConfigsResponse, kind: :request},
      {name: :list_inbound_connector_application_associations, input: ListInboundConnectorApplicationAssociationsRequest, output: ListInboundConnectorApplicationAssociationsResponse, kind: :request},
      {name: :list_inbound_connectors, input: ListInboundConnectorsRequest, output: ListInboundConnectorsResponse, kind: :request},
      {name: :list_ingestions, input: ListIngestionsRequest, output: ListIngestionsResponse, kind: :request},
      {name: :list_knowledge_base_refresh_schedules, input: ListKnowledgeBaseRefreshSchedulesRequest, output: ListKnowledgeBaseRefreshSchedulesResponse, kind: :request},
      {name: :list_knowledge_bases, input: ListKnowledgeBasesRequest, output: ListKnowledgeBasesResponse, kind: :request},
      {name: :list_limits_profiles, input: ListLimitsProfilesRequest, output: ListLimitsProfilesResponse, kind: :request},
      {name: :list_namespaces, input: ListNamespacesRequest, output: ListNamespacesResponse, kind: :request},
      {name: :list_o_auth_client_applications, input: ListOAuthClientApplicationsRequest, output: ListOAuthClientApplicationsResponse, kind: :request},
      {name: :list_principals_for_policy, input: ListPrincipalsForPolicyRequest, output: ListPrincipalsForPolicyResponse, kind: :request},
      {name: :list_refresh_schedules, input: ListRefreshSchedulesRequest, output: ListRefreshSchedulesResponse, kind: :request},
      {name: :list_role_memberships, input: ListRoleMembershipsRequest, output: ListRoleMembershipsResponse, kind: :request},
      {name: :list_self_upgrades, input: ListSelfUpgradesRequest, output: ListSelfUpgradesResponse, kind: :request},
      {name: :list_space_resources, input: ListSpaceResourcesRequest, output: ListSpaceResourcesResponse, kind: :request},
      {name: :list_spaces, input: ListSpacesRequest, output: ListSpacesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_template_aliases, input: ListTemplateAliasesRequest, output: ListTemplateAliasesResponse, kind: :request},
      {name: :list_templates, input: ListTemplatesRequest, output: ListTemplatesResponse, kind: :request},
      {name: :list_template_versions, input: ListTemplateVersionsRequest, output: ListTemplateVersionsResponse, kind: :request},
      {name: :list_theme_aliases, input: ListThemeAliasesRequest, output: ListThemeAliasesResponse, kind: :request},
      {name: :list_themes, input: ListThemesRequest, output: ListThemesResponse, kind: :request},
      {name: :list_theme_versions, input: ListThemeVersionsRequest, output: ListThemeVersionsResponse, kind: :request},
      {name: :list_topic_refresh_schedules, input: ListTopicRefreshSchedulesRequest, output: ListTopicRefreshSchedulesResponse, kind: :request},
      {name: :list_topic_reviewed_answers, input: ListTopicReviewedAnswersRequest, output: ListTopicReviewedAnswersResponse, kind: :request},
      {name: :list_topics, input: ListTopicsRequest, output: ListTopicsResponse, kind: :request},
      {name: :list_topics_v2, input: ListTopicsV2Request, output: ListTopicsV2Response, kind: :request},
      {name: :list_user_groups, input: ListUserGroupsRequest, output: ListUserGroupsResponse, kind: :request},
      {name: :list_users, input: ListUsersRequest, output: ListUsersResponse, kind: :request},
      {name: :list_users_index_capacity, input: ListUsersIndexCapacityRequest, output: ListUsersIndexCapacityResponse, kind: :request},
      {name: :list_vpc_connections, input: ListVPCConnectionsRequest, output: ListVPCConnectionsResponse, kind: :request},
      {name: :predict_qa_results, input: PredictQAResultsRequest, output: PredictQAResultsResponse, kind: :request},
      {name: :put_data_set_refresh_properties, input: PutDataSetRefreshPropertiesRequest, output: PutDataSetRefreshPropertiesResponse, kind: :request},
      {name: :put_policy_assignment, input: PutPolicyAssignmentRequest, output: PutPolicyAssignmentResponse, kind: :request},
      {name: :register_user, input: RegisterUserRequest, output: RegisterUserResponse, kind: :request},
      {name: :restore_analysis, input: RestoreAnalysisRequest, output: RestoreAnalysisResponse, kind: :request},
      {name: :search_action_connectors, input: SearchActionConnectorsRequest, output: SearchActionConnectorsResponse, kind: :request},
      {name: :search_agents, input: SearchAgentsRequest, output: SearchAgentsResponse, kind: :request},
      {name: :search_analyses, input: SearchAnalysesRequest, output: SearchAnalysesResponse, kind: :request},
      {name: :search_apps, input: SearchAppsRequest, output: SearchAppsResponse, kind: :request},
      {name: :search_dashboards, input: SearchDashboardsRequest, output: SearchDashboardsResponse, kind: :request},
      {name: :search_data_sets, input: SearchDataSetsRequest, output: SearchDataSetsResponse, kind: :request},
      {name: :search_data_sources, input: SearchDataSourcesRequest, output: SearchDataSourcesResponse, kind: :request},
      {name: :search_flows, input: SearchFlowsRequest, output: SearchFlowsResponse, kind: :request},
      {name: :search_folders, input: SearchFoldersRequest, output: SearchFoldersResponse, kind: :request},
      {name: :search_groups, input: SearchGroupsRequest, output: SearchGroupsResponse, kind: :request},
      {name: :search_knowledge_bases, input: SearchKnowledgeBasesRequest, output: SearchKnowledgeBasesResponse, kind: :request},
      {name: :search_spaces, input: SearchSpacesRequest, output: SearchSpacesResponse, kind: :request},
      {name: :search_topics, input: SearchTopicsRequest, output: SearchTopicsResponse, kind: :request},
      {name: :search_topics_v2, input: SearchTopicsV2Request, output: SearchTopicsV2Response, kind: :request},
      {name: :start_asset_bundle_export_job, input: StartAssetBundleExportJobRequest, output: StartAssetBundleExportJobResponse, kind: :request},
      {name: :start_asset_bundle_import_job, input: StartAssetBundleImportJobRequest, output: StartAssetBundleImportJobResponse, kind: :request},
      {name: :start_automation_job, input: StartAutomationJobRequest, output: StartAutomationJobResponse, kind: :request},
      {name: :start_dashboard_snapshot_job, input: StartDashboardSnapshotJobRequest, output: StartDashboardSnapshotJobResponse, kind: :request},
      {name: :start_dashboard_snapshot_job_schedule, input: StartDashboardSnapshotJobScheduleRequest, output: StartDashboardSnapshotJobScheduleResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_access_control_application, input: UpdateAccessControlApplicationRequest, output: UpdateAccessControlApplicationResponse, kind: :request},
      {name: :update_access_control_application_secret, input: UpdateAccessControlApplicationSecretRequest, output: UpdateAccessControlApplicationSecretResponse, kind: :request},
      {name: :update_account_customization, input: UpdateAccountCustomizationRequest, output: UpdateAccountCustomizationResponse, kind: :request},
      {name: :update_account_custom_permission, input: UpdateAccountCustomPermissionRequest, output: UpdateAccountCustomPermissionResponse, kind: :request},
      {name: :update_account_settings, input: UpdateAccountSettingsRequest, output: UpdateAccountSettingsResponse, kind: :request},
      {name: :update_action_connector, input: UpdateActionConnectorRequest, output: UpdateActionConnectorResponse, kind: :request},
      {name: :update_action_connector_permissions, input: UpdateActionConnectorPermissionsRequest, output: UpdateActionConnectorPermissionsResponse, kind: :request},
      {name: :update_agent, input: UpdateAgentRequest, output: UpdateAgentResponse, kind: :request},
      {name: :update_agent_permissions, input: UpdateAgentPermissionsRequest, output: UpdateAgentPermissionsResponse, kind: :request},
      {name: :update_analysis, input: UpdateAnalysisRequest, output: UpdateAnalysisResponse, kind: :request},
      {name: :update_analysis_permissions, input: UpdateAnalysisPermissionsRequest, output: UpdateAnalysisPermissionsResponse, kind: :request},
      {name: :update_application_with_token_exchange_grant, input: UpdateApplicationWithTokenExchangeGrantRequest, output: UpdateApplicationWithTokenExchangeGrantResponse, kind: :request},
      {name: :update_app_permissions, input: UpdateAppPermissionsRequest, output: UpdateAppPermissionsResponse, kind: :request},
      {name: :update_approval_policy, input: UpdateApprovalPolicyRequest, output: UpdateApprovalPolicyResponse, kind: :request},
      {name: :update_brand, input: UpdateBrandRequest, output: UpdateBrandResponse, kind: :request},
      {name: :update_brand_assignment, input: UpdateBrandAssignmentRequest, output: UpdateBrandAssignmentResponse, kind: :request},
      {name: :update_brand_published_version, input: UpdateBrandPublishedVersionRequest, output: UpdateBrandPublishedVersionResponse, kind: :request},
      {name: :update_custom_permissions, input: UpdateCustomPermissionsRequest, output: UpdateCustomPermissionsResponse, kind: :request},
      {name: :update_dashboard, input: UpdateDashboardRequest, output: UpdateDashboardResponse, kind: :request},
      {name: :update_dashboard_links, input: UpdateDashboardLinksRequest, output: UpdateDashboardLinksResponse, kind: :request},
      {name: :update_dashboard_permissions, input: UpdateDashboardPermissionsRequest, output: UpdateDashboardPermissionsResponse, kind: :request},
      {name: :update_dashboard_published_version, input: UpdateDashboardPublishedVersionRequest, output: UpdateDashboardPublishedVersionResponse, kind: :request},
      {name: :update_dashboards_qa_configuration, input: UpdateDashboardsQAConfigurationRequest, output: UpdateDashboardsQAConfigurationResponse, kind: :request},
      {name: :update_data_set, input: UpdateDataSetRequest, output: UpdateDataSetResponse, kind: :request},
      {name: :update_data_set_permissions, input: UpdateDataSetPermissionsRequest, output: UpdateDataSetPermissionsResponse, kind: :request},
      {name: :update_data_source, input: UpdateDataSourceRequest, output: UpdateDataSourceResponse, kind: :request},
      {name: :update_data_source_permissions, input: UpdateDataSourcePermissionsRequest, output: UpdateDataSourcePermissionsResponse, kind: :request},
      {name: :update_default_q_business_application, input: UpdateDefaultQBusinessApplicationRequest, output: UpdateDefaultQBusinessApplicationResponse, kind: :request},
      {name: :update_dlp_setting, input: UpdateDlpSettingRequest, output: UpdateDlpSettingResponse, kind: :request},
      {name: :update_flow, input: UpdateFlowRequest, output: UpdateFlowResponse, kind: :request},
      {name: :update_flow_permissions, input: UpdateFlowPermissionsRequest, output: UpdateFlowPermissionsResponse, kind: :request},
      {name: :update_folder, input: UpdateFolderRequest, output: UpdateFolderResponse, kind: :request},
      {name: :update_folder_permissions, input: UpdateFolderPermissionsRequest, output: UpdateFolderPermissionsResponse, kind: :request},
      {name: :update_group, input: UpdateGroupRequest, output: UpdateGroupResponse, kind: :request},
      {name: :update_iam_policy_assignment, input: UpdateIAMPolicyAssignmentRequest, output: UpdateIAMPolicyAssignmentResponse, kind: :request},
      {name: :update_identity_propagation_config, input: UpdateIdentityPropagationConfigRequest, output: UpdateIdentityPropagationConfigResponse, kind: :request},
      {name: :update_inbound_connector, input: UpdateInboundConnectorRequest, output: UpdateInboundConnectorResponse, kind: :request},
      {name: :update_inbound_connector_application_associations, input: UpdateInboundConnectorApplicationAssociationsRequest, output: UpdateInboundConnectorApplicationAssociationsResponse, kind: :request},
      {name: :update_ip_restriction, input: UpdateIpRestrictionRequest, output: UpdateIpRestrictionResponse, kind: :request},
      {name: :update_key_registration, input: UpdateKeyRegistrationRequest, output: UpdateKeyRegistrationResponse, kind: :request},
      {name: :update_knowledge_base, input: UpdateKnowledgeBaseRequest, output: UpdateKnowledgeBaseResponse, kind: :request},
      {name: :update_knowledge_base_permissions, input: UpdateKnowledgeBasePermissionsRequest, output: UpdateKnowledgeBasePermissionsResponse, kind: :request},
      {name: :update_knowledge_base_refresh_schedule, input: UpdateKnowledgeBaseRefreshScheduleRequest, output: UpdateKnowledgeBaseRefreshScheduleResponse, kind: :request},
      {name: :update_limits_profile, input: UpdateLimitsProfileRequest, output: UpdateLimitsProfileResponse, kind: :request},
      {name: :update_o_auth_client_application, input: UpdateOAuthClientApplicationRequest, output: UpdateOAuthClientApplicationResponse, kind: :request},
      {name: :update_public_sharing_settings, input: UpdatePublicSharingSettingsRequest, output: UpdatePublicSharingSettingsResponse, kind: :request},
      {name: :update_q_personalization_configuration, input: UpdateQPersonalizationConfigurationRequest, output: UpdateQPersonalizationConfigurationResponse, kind: :request},
      {name: :update_quick_sight_q_search_configuration, input: UpdateQuickSightQSearchConfigurationRequest, output: UpdateQuickSightQSearchConfigurationResponse, kind: :request},
      {name: :update_refresh_schedule, input: UpdateRefreshScheduleRequest, output: UpdateRefreshScheduleResponse, kind: :request},
      {name: :update_resource_permissions, input: UpdateResourcePermissionsRequest, output: UpdateResourcePermissionsResponse, kind: :request},
      {name: :update_role_custom_permission, input: UpdateRoleCustomPermissionRequest, output: UpdateRoleCustomPermissionResponse, kind: :request},
      {name: :update_self_upgrade, input: UpdateSelfUpgradeRequest, output: UpdateSelfUpgradeResponse, kind: :request},
      {name: :update_self_upgrade_configuration, input: UpdateSelfUpgradeConfigurationRequest, output: UpdateSelfUpgradeConfigurationResponse, kind: :request},
      {name: :update_space, input: UpdateSpaceRequest, output: UpdateSpaceResponse, kind: :request},
      {name: :update_space_permissions, input: UpdateSpacePermissionsRequest, output: UpdateSpacePermissionsResponse, kind: :request},
      {name: :update_space_resources, input: UpdateSpaceResourcesRequest, output: UpdateSpaceResourcesResponse, kind: :request},
      {name: :update_spice_capacity_configuration, input: UpdateSPICECapacityConfigurationRequest, output: UpdateSPICECapacityConfigurationResponse, kind: :request},
      {name: :update_template, input: UpdateTemplateRequest, output: UpdateTemplateResponse, kind: :request},
      {name: :update_template_alias, input: UpdateTemplateAliasRequest, output: UpdateTemplateAliasResponse, kind: :request},
      {name: :update_template_permissions, input: UpdateTemplatePermissionsRequest, output: UpdateTemplatePermissionsResponse, kind: :request},
      {name: :update_theme, input: UpdateThemeRequest, output: UpdateThemeResponse, kind: :request},
      {name: :update_theme_alias, input: UpdateThemeAliasRequest, output: UpdateThemeAliasResponse, kind: :request},
      {name: :update_theme_permissions, input: UpdateThemePermissionsRequest, output: UpdateThemePermissionsResponse, kind: :request},
      {name: :update_topic, input: UpdateTopicRequest, output: UpdateTopicResponse, kind: :request},
      {name: :update_topic_permissions, input: UpdateTopicPermissionsRequest, output: UpdateTopicPermissionsResponse, kind: :request},
      {name: :update_topic_permissions_v2, input: UpdateTopicPermissionsV2Request, output: UpdateTopicPermissionsV2Response, kind: :request},
      {name: :update_topic_refresh_schedule, input: UpdateTopicRefreshScheduleRequest, output: UpdateTopicRefreshScheduleResponse, kind: :request},
      {name: :update_topic_v2, input: UpdateTopicV2Request, output: UpdateTopicV2Response, kind: :request},
      {name: :update_user, input: UpdateUserRequest, output: UpdateUserResponse, kind: :request},
      {name: :update_user_custom_permission, input: UpdateUserCustomPermissionRequest, output: UpdateUserCustomPermissionResponse, kind: :request},
      {name: :update_vpc_connection, input: UpdateVPCConnectionRequest, output: UpdateVPCConnectionResponse, kind: :request},
    }
  end
end
