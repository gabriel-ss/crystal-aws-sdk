require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SecurityLake
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "securitylake", sdk_id: "SecurityLake")
    end

    private RETRYABLE_ERRORS_CREATEDATALAKEEXCEPTIONSUBSCRIPTION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDATALAKEEXCEPTIONSUBSCRIPTION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDATALAKEEXCEPTIONSUBSCRIPTION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDATALAKEEXCEPTIONSUBSCRIPTION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DEREGISTERDATALAKEDELEGATEDADMINISTRATOR  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DEREGISTERDATALAKEDELEGATEDADMINISTRATOR = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATALAKEEXCEPTIONSUBSCRIPTION          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDATALAKEEXCEPTIONSUBSCRIPTION         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATALAKEEXCEPTIONS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDATALAKEEXCEPTIONS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REGISTERDATALAKEDELEGATEDADMINISTRATOR    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REGISTERDATALAKEDELEGATEDADMINISTRATOR   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDATALAKEEXCEPTIONSUBSCRIPTION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEDATALAKEEXCEPTIONSUBSCRIPTION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAWSLOGSOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAWSLOGSOURCE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECUSTOMLOGSOURCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECUSTOMLOGSOURCE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDATALAKE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDATALAKE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDATALAKEORGANIZATIONCONFIGURATION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDATALAKEORGANIZATIONCONFIGURATION  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAWSLOGSOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAWSLOGSOURCE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECUSTOMLOGSOURCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECUSTOMLOGSOURCE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDATALAKE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDATALAKE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDATALAKEORGANIZATIONCONFIGURATION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDATALAKEORGANIZATIONCONFIGURATION  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATALAKEORGANIZATIONCONFIGURATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDATALAKEORGANIZATIONCONFIGURATION     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATALAKESOURCES                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDATALAKESOURCES                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATALAKES                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDATALAKES                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLOGSOURCES                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTLOGSOURCES                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDATALAKE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEDATALAKE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESUBSCRIBER                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESUBSCRIBER                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUBSCRIBER                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSUBSCRIBER                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESUBSCRIBER                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESUBSCRIBER                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESUBSCRIBER                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESUBSCRIBER                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSUBSCRIBERS                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSUBSCRIBERS                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESUBSCRIBERNOTIFICATION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESUBSCRIBERNOTIFICATION             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESUBSCRIBERNOTIFICATION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESUBSCRIBERNOTIFICATION             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESUBSCRIBERNOTIFICATION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESUBSCRIBERNOTIFICATION             = ::Set(::String){"ThrottlingException"}
    # Creates the specified notification subscription in Amazon Security
    # Lake for the organization you specify. The notification subscription
    # is created for exceptions that cannot be resolved by Security Lake
    # automatically.
    rest_operation create_data_lake_exception_subscription, "CreateDataLakeExceptionSubscription", ::AWS::SecurityLake::CreateDataLakeExceptionSubscriptionRequest, ::AWS::SecurityLake::CreateDataLakeExceptionSubscriptionResponse, "POST", "/v1/datalake/exceptions/subscription",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDATALAKEEXCEPTIONSUBSCRIPTION, throttling_error_codes: THROTTLING_ERRORS_CREATEDATALAKEEXCEPTIONSUBSCRIPTION}

    # Deletes the specified notification subscription in Amazon Security
    # Lake for the organization you specify.
    rest_operation delete_data_lake_exception_subscription, "DeleteDataLakeExceptionSubscription", ::AWS::SecurityLake::DeleteDataLakeExceptionSubscriptionRequest, ::AWS::SecurityLake::DeleteDataLakeExceptionSubscriptionResponse, "DELETE", "/v1/datalake/exceptions/subscription",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDATALAKEEXCEPTIONSUBSCRIPTION, throttling_error_codes: THROTTLING_ERRORS_DELETEDATALAKEEXCEPTIONSUBSCRIPTION}

    # Deletes the Amazon Security Lake delegated administrator account for
    # the organization. This API can only be called by the organization
    # management account. The organization management account cannot be the
    # delegated administrator account.
    rest_operation deregister_data_lake_delegated_administrator, "DeregisterDataLakeDelegatedAdministrator", ::AWS::SecurityLake::DeregisterDataLakeDelegatedAdministratorRequest, ::AWS::SecurityLake::DeregisterDataLakeDelegatedAdministratorResponse, "DELETE", "/v1/datalake/delegate",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DEREGISTERDATALAKEDELEGATEDADMINISTRATOR, throttling_error_codes: THROTTLING_ERRORS_DEREGISTERDATALAKEDELEGATEDADMINISTRATOR}

    # Retrieves the protocol and endpoint that were provided when
    # subscribing to Amazon SNS topics for exception notifications.
    rest_operation get_data_lake_exception_subscription, "GetDataLakeExceptionSubscription", ::AWS::SecurityLake::GetDataLakeExceptionSubscriptionRequest, ::AWS::SecurityLake::GetDataLakeExceptionSubscriptionResponse, "GET", "/v1/datalake/exceptions/subscription",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATALAKEEXCEPTIONSUBSCRIPTION, throttling_error_codes: THROTTLING_ERRORS_GETDATALAKEEXCEPTIONSUBSCRIPTION}

    # Lists the Amazon Security Lake exceptions that you can use to find the
    # source of problems and fix them.
    rest_operation list_data_lake_exceptions, "ListDataLakeExceptions", ::AWS::SecurityLake::ListDataLakeExceptionsRequest, ::AWS::SecurityLake::ListDataLakeExceptionsResponse, "POST", "/v1/datalake/exceptions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDATALAKEEXCEPTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTDATALAKEEXCEPTIONS}

    # Retrieves the tags (keys and values) that are associated with an
    # Amazon Security Lake resource: a subscriber, or the data lake
    # configuration for your Amazon Web Services account in a particular
    # Amazon Web Services Region.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SecurityLake::ListTagsForResourceRequest, ::AWS::SecurityLake::ListTagsForResourceResponse, "GET", "/v1/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Designates the Amazon Security Lake delegated administrator account
    # for the organization. This API can only be called by the organization
    # management account. The organization management account cannot be the
    # delegated administrator account.
    rest_operation register_data_lake_delegated_administrator, "RegisterDataLakeDelegatedAdministrator", ::AWS::SecurityLake::RegisterDataLakeDelegatedAdministratorRequest, ::AWS::SecurityLake::RegisterDataLakeDelegatedAdministratorResponse, "POST", "/v1/datalake/delegate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REGISTERDATALAKEDELEGATEDADMINISTRATOR, throttling_error_codes: THROTTLING_ERRORS_REGISTERDATALAKEDELEGATEDADMINISTRATOR}

    # Adds or updates one or more tags that are associated with an Amazon
    # Security Lake resource: a subscriber, or the data lake configuration
    # for your Amazon Web Services account in a particular Amazon Web
    # Services Region. A *tag* is a label that you can define and associate
    # with Amazon Web Services resources. Each tag consists of a required
    # *tag key* and an associated *tag value*. A *tag key* is a general
    # label that acts as a category for a more specific tag value. A *tag
    # value* acts as a descriptor for a tag key. Tags can help you identify,
    # categorize, and manage resources in different ways, such as by owner,
    # environment, or other criteria. For more information, see [Tagging
    # Amazon Security Lake
    # resources](https://docs.aws.amazon.com/security-lake/latest/userguide/tagging-resources.html)
    # in the *Amazon Security Lake User Guide*.
    rest_operation tag_resource, "TagResource", ::AWS::SecurityLake::TagResourceRequest, ::AWS::SecurityLake::TagResourceResponse, "POST", "/v1/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes one or more tags (keys and values) from an Amazon Security
    # Lake resource: a subscriber, or the data lake configuration for your
    # Amazon Web Services account in a particular Amazon Web Services
    # Region.
    rest_operation untag_resource, "UntagResource", ::AWS::SecurityLake::UntagResourceRequest, ::AWS::SecurityLake::UntagResourceResponse, "DELETE", "/v1/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates the specified notification subscription in Amazon Security
    # Lake for the organization you specify.
    rest_operation update_data_lake_exception_subscription, "UpdateDataLakeExceptionSubscription", ::AWS::SecurityLake::UpdateDataLakeExceptionSubscriptionRequest, ::AWS::SecurityLake::UpdateDataLakeExceptionSubscriptionResponse, "PUT", "/v1/datalake/exceptions/subscription",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDATALAKEEXCEPTIONSUBSCRIPTION, throttling_error_codes: THROTTLING_ERRORS_UPDATEDATALAKEEXCEPTIONSUBSCRIPTION}

    # Adds a natively supported Amazon Web Services service as an Amazon
    # Security Lake source. Enables source types for member accounts in
    # required Amazon Web Services Regions, based on the parameters you
    # specify. You can choose any source type in any Region for either
    # accounts that are part of a trusted organization or standalone
    # accounts. Once you add an Amazon Web Services service as a source,
    # Security Lake starts collecting logs and events from it.
    #
    # You can use this API only to enable natively supported Amazon Web
    # Services services as a source. Use `CreateCustomLogSource` to enable
    # data collection from a custom source.
    rest_operation create_aws_log_source, "CreateAwsLogSource", ::AWS::SecurityLake::CreateAwsLogSourceRequest, ::AWS::SecurityLake::CreateAwsLogSourceResponse, "POST", "/v1/datalake/logsources/aws",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAWSLOGSOURCE, throttling_error_codes: THROTTLING_ERRORS_CREATEAWSLOGSOURCE}

    # Adds a third-party custom source in Amazon Security Lake, from the
    # Amazon Web Services Region where you want to create a custom source.
    # Security Lake can collect logs and events from third-party custom
    # sources. After creating the appropriate IAM role to invoke Glue
    # crawler, use this API to add a custom source name in Security Lake.
    # This operation creates a partition in the Amazon S3 bucket for
    # Security Lake as the target location for log files from the custom
    # source. In addition, this operation also creates an associated Glue
    # table and an Glue crawler.
    rest_operation create_custom_log_source, "CreateCustomLogSource", ::AWS::SecurityLake::CreateCustomLogSourceRequest, ::AWS::SecurityLake::CreateCustomLogSourceResponse, "POST", "/v1/datalake/logsources/custom",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECUSTOMLOGSOURCE, throttling_error_codes: THROTTLING_ERRORS_CREATECUSTOMLOGSOURCE}

    # Initializes an Amazon Security Lake instance with the provided (or
    # default) configuration. You can enable Security Lake in Amazon Web
    # Services Regions with customized settings before enabling log
    # collection in Regions. To specify particular Regions, configure these
    # Regions using the `configurations` parameter. If you have already
    # enabled Security Lake in a Region when you call this command, the
    # command will update the Region if you provide new configuration
    # parameters. If you have not already enabled Security Lake in the
    # Region when you call this API, it will set up the data lake in the
    # Region with the specified configurations.
    #
    # When you enable Security Lake, it starts ingesting security data after
    # the `CreateAwsLogSource` call and after you create subscribers using
    # the `CreateSubscriber` API. This includes ingesting security data from
    # sources, storing data, and making data accessible to subscribers.
    # Security Lake also enables all the existing settings and resources
    # that it stores or maintains for your Amazon Web Services account in
    # the current Region, including security log and event data. For more
    # information, see the [Amazon Security Lake User
    # Guide](https://docs.aws.amazon.com/security-lake/latest/userguide/what-is-security-lake.html).
    rest_operation create_data_lake, "CreateDataLake", ::AWS::SecurityLake::CreateDataLakeRequest, ::AWS::SecurityLake::CreateDataLakeResponse, "POST", "/v1/datalake",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDATALAKE, throttling_error_codes: THROTTLING_ERRORS_CREATEDATALAKE}

    # Automatically enables Amazon Security Lake for new member accounts in
    # your organization. Security Lake is not automatically enabled for any
    # existing member accounts in your organization.
    #
    # This operation merges the new data lake organization configuration
    # with the existing configuration for Security Lake in your
    # organization. If you want to create a new data lake organization
    # configuration, you must delete the existing one using
    # [DeleteDataLakeOrganizationConfiguration](https://docs.aws.amazon.com/security-lake/latest/APIReference/API_DeleteDataLakeOrganizationConfiguration.html).
    rest_operation create_data_lake_organization_configuration, "CreateDataLakeOrganizationConfiguration", ::AWS::SecurityLake::CreateDataLakeOrganizationConfigurationRequest, ::AWS::SecurityLake::CreateDataLakeOrganizationConfigurationResponse, "POST", "/v1/datalake/organization/configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDATALAKEORGANIZATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_CREATEDATALAKEORGANIZATIONCONFIGURATION}

    # Removes a natively supported Amazon Web Services service as an Amazon
    # Security Lake source. You can remove a source for one or more Regions.
    # When you remove the source, Security Lake stops collecting data from
    # that source in the specified Regions and accounts, and subscribers can
    # no longer consume new data from the source. However, subscribers can
    # still consume data that Security Lake collected from the source before
    # removal.
    #
    # You can choose any source type in any Amazon Web Services Region for
    # either accounts that are part of a trusted organization or standalone
    # accounts.
    rest_operation delete_aws_log_source, "DeleteAwsLogSource", ::AWS::SecurityLake::DeleteAwsLogSourceRequest, ::AWS::SecurityLake::DeleteAwsLogSourceResponse, "POST", "/v1/datalake/logsources/aws/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAWSLOGSOURCE, throttling_error_codes: THROTTLING_ERRORS_DELETEAWSLOGSOURCE}

    # Removes a custom log source from Amazon Security Lake, to stop sending
    # data from the custom source to Security Lake.
    rest_operation delete_custom_log_source, "DeleteCustomLogSource", ::AWS::SecurityLake::DeleteCustomLogSourceRequest, ::AWS::SecurityLake::DeleteCustomLogSourceResponse, "DELETE", "/v1/datalake/logsources/custom/{sourceName}", path_shape: "DeleteCustomLogSourceRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECUSTOMLOGSOURCE, throttling_error_codes: THROTTLING_ERRORS_DELETECUSTOMLOGSOURCE}

    # When you disable Amazon Security Lake from your account, Security Lake
    # is disabled in all Amazon Web Services Regions and it stops collecting
    # data from your sources. Also, this API automatically takes steps to
    # remove the account from Security Lake. However, Security Lake retains
    # all of your existing settings and the resources that it created in
    # your Amazon Web Services account in the current Amazon Web Services
    # Region.
    #
    # The `DeleteDataLake` operation does not delete the data that is stored
    # in your Amazon S3 bucket, which is owned by your Amazon Web Services
    # account. For more information, see the [Amazon Security Lake User
    # Guide](https://docs.aws.amazon.com/security-lake/latest/userguide/disable-security-lake.html).
    rest_operation delete_data_lake, "DeleteDataLake", ::AWS::SecurityLake::DeleteDataLakeRequest, ::AWS::SecurityLake::DeleteDataLakeResponse, "POST", "/v1/datalake/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDATALAKE, throttling_error_codes: THROTTLING_ERRORS_DELETEDATALAKE}

    # Turns off automatic enablement of Amazon Security Lake for member
    # accounts that are added to an organization in Organizations. Only the
    # delegated Security Lake administrator for an organization can perform
    # this operation. If the delegated Security Lake administrator performs
    # this operation, new member accounts won't automatically contribute
    # data to the data lake.
    rest_operation delete_data_lake_organization_configuration, "DeleteDataLakeOrganizationConfiguration", ::AWS::SecurityLake::DeleteDataLakeOrganizationConfigurationRequest, ::AWS::SecurityLake::DeleteDataLakeOrganizationConfigurationResponse, "POST", "/v1/datalake/organization/configuration/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDATALAKEORGANIZATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DELETEDATALAKEORGANIZATIONCONFIGURATION}

    # Retrieves the configuration that will be automatically set up for
    # accounts added to the organization after the organization has
    # onboarded to Amazon Security Lake. This API does not take input
    # parameters.
    rest_operation get_data_lake_organization_configuration, "GetDataLakeOrganizationConfiguration", ::AWS::SecurityLake::GetDataLakeOrganizationConfigurationRequest, ::AWS::SecurityLake::GetDataLakeOrganizationConfigurationResponse, "GET", "/v1/datalake/organization/configuration",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATALAKEORGANIZATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETDATALAKEORGANIZATIONCONFIGURATION}

    # Retrieves a snapshot of the current Region, including whether Amazon
    # Security Lake is enabled for those accounts and which sources Security
    # Lake is collecting data from.
    rest_operation get_data_lake_sources, "GetDataLakeSources", ::AWS::SecurityLake::GetDataLakeSourcesRequest, ::AWS::SecurityLake::GetDataLakeSourcesResponse, "POST", "/v1/datalake/sources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATALAKESOURCES, throttling_error_codes: THROTTLING_ERRORS_GETDATALAKESOURCES}

    # Retrieves the Amazon Security Lake configuration object for the
    # specified Amazon Web Services Regions. You can use this operation to
    # determine whether Security Lake is enabled for a Region.
    rest_operation list_data_lakes, "ListDataLakes", ::AWS::SecurityLake::ListDataLakesRequest, ::AWS::SecurityLake::ListDataLakesResponse, "GET", "/v1/datalakes",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDATALAKES, throttling_error_codes: THROTTLING_ERRORS_LISTDATALAKES}

    # Retrieves the log sources.
    rest_operation list_log_sources, "ListLogSources", ::AWS::SecurityLake::ListLogSourcesRequest, ::AWS::SecurityLake::ListLogSourcesResponse, "POST", "/v1/datalake/logsources/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLOGSOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTLOGSOURCES}

    # You can use `UpdateDataLake` to specify where to store your security
    # data, how it should be encrypted at rest and for how long. You can add
    # a [Rollup
    # Region](https://docs.aws.amazon.com/security-lake/latest/userguide/manage-regions.html#add-rollup-region)
    # to consolidate data from multiple Amazon Web Services Regions, replace
    # default encryption (SSE-S3) with [Customer Manged
    # Key](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-cmk),
    # or specify transition and expiration actions through storage
    # [Lifecycle
    # management](https://docs.aws.amazon.com/security-lake/latest/userguide/lifecycle-management.html).
    # The `UpdateDataLake` API works as an "upsert" operation that performs
    # an insert if the specified item or record does not exist, or an update
    # if it already exists. Security Lake securely stores your data at rest
    # using Amazon Web Services encryption solutions. For more details, see
    # [Data protection in Amazon Security
    # Lake](https://docs.aws.amazon.com/security-lake/latest/userguide/data-protection.html).
    #
    # For example, omitting the key `encryptionConfiguration` from a Region
    # that is included in an update call that currently uses KMS will leave
    # that Region's KMS key in place, but specifying
    # `encryptionConfiguration: {kmsKeyId: 'S3_MANAGED_KEY'}` for that same
    # Region will reset the key to `S3-managed`.
    #
    # For more details about lifecycle management and how to update
    # retention settings for one or more Regions after enabling Security
    # Lake, see the [Amazon Security Lake User
    # Guide](https://docs.aws.amazon.com/security-lake/latest/userguide/lifecycle-management.html).
    rest_operation update_data_lake, "UpdateDataLake", ::AWS::SecurityLake::UpdateDataLakeRequest, ::AWS::SecurityLake::UpdateDataLakeResponse, "PUT", "/v1/datalake",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDATALAKE, throttling_error_codes: THROTTLING_ERRORS_UPDATEDATALAKE}

    # Creates a subscriber for accounts that are already enabled in Amazon
    # Security Lake. You can create a subscriber with access to data in the
    # current Amazon Web Services Region.
    rest_operation create_subscriber, "CreateSubscriber", ::AWS::SecurityLake::CreateSubscriberRequest, ::AWS::SecurityLake::CreateSubscriberResponse, "POST", "/v1/subscribers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESUBSCRIBER, throttling_error_codes: THROTTLING_ERRORS_CREATESUBSCRIBER}

    # Retrieves the subscription information for the specified subscription
    # ID. You can get information about a specific subscriber.
    rest_operation get_subscriber, "GetSubscriber", ::AWS::SecurityLake::GetSubscriberRequest, ::AWS::SecurityLake::GetSubscriberResponse, "GET", "/v1/subscribers/{subscriberId}", path_shape: "GetSubscriberRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSUBSCRIBER, throttling_error_codes: THROTTLING_ERRORS_GETSUBSCRIBER}

    # Updates an existing subscription for the given Amazon Security Lake
    # account ID. You can update a subscriber by changing the sources that
    # the subscriber consumes data from.
    rest_operation update_subscriber, "UpdateSubscriber", ::AWS::SecurityLake::UpdateSubscriberRequest, ::AWS::SecurityLake::UpdateSubscriberResponse, "PUT", "/v1/subscribers/{subscriberId}", path_shape: "UpdateSubscriberRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESUBSCRIBER, throttling_error_codes: THROTTLING_ERRORS_UPDATESUBSCRIBER}

    # Deletes the subscription permission and all notification settings for
    # accounts that are already enabled in Amazon Security Lake. When you
    # run `DeleteSubscriber`, the subscriber will no longer consume data
    # from Security Lake and the subscriber is removed. This operation
    # deletes the subscriber and removes access to data in the current
    # Amazon Web Services Region.
    rest_operation delete_subscriber, "DeleteSubscriber", ::AWS::SecurityLake::DeleteSubscriberRequest, ::AWS::SecurityLake::DeleteSubscriberResponse, "DELETE", "/v1/subscribers/{subscriberId}", path_shape: "DeleteSubscriberRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESUBSCRIBER, throttling_error_codes: THROTTLING_ERRORS_DELETESUBSCRIBER}

    # Lists all subscribers for the specific Amazon Security Lake account
    # ID. You can retrieve a list of subscriptions associated with a
    # specific organization or Amazon Web Services account.
    rest_operation list_subscribers, "ListSubscribers", ::AWS::SecurityLake::ListSubscribersRequest, ::AWS::SecurityLake::ListSubscribersResponse, "GET", "/v1/subscribers",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSUBSCRIBERS, throttling_error_codes: THROTTLING_ERRORS_LISTSUBSCRIBERS}

    # Notifies the subscriber when new data is written to the data lake for
    # the sources that the subscriber consumes in Security Lake. You can
    # create only one subscriber notification per subscriber.
    rest_operation create_subscriber_notification, "CreateSubscriberNotification", ::AWS::SecurityLake::CreateSubscriberNotificationRequest, ::AWS::SecurityLake::CreateSubscriberNotificationResponse, "POST", "/v1/subscribers/{subscriberId}/notification", path_shape: "CreateSubscriberNotificationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESUBSCRIBERNOTIFICATION, throttling_error_codes: THROTTLING_ERRORS_CREATESUBSCRIBERNOTIFICATION}

    # Deletes the specified subscription notification in Amazon Security
    # Lake for the organization you specify.
    rest_operation delete_subscriber_notification, "DeleteSubscriberNotification", ::AWS::SecurityLake::DeleteSubscriberNotificationRequest, ::AWS::SecurityLake::DeleteSubscriberNotificationResponse, "DELETE", "/v1/subscribers/{subscriberId}/notification", path_shape: "DeleteSubscriberNotificationRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESUBSCRIBERNOTIFICATION, throttling_error_codes: THROTTLING_ERRORS_DELETESUBSCRIBERNOTIFICATION}

    # Updates an existing notification method for the subscription (SQS or
    # HTTPs endpoint) or switches the notification subscription endpoint for
    # a subscriber.
    rest_operation update_subscriber_notification, "UpdateSubscriberNotification", ::AWS::SecurityLake::UpdateSubscriberNotificationRequest, ::AWS::SecurityLake::UpdateSubscriberNotificationResponse, "PUT", "/v1/subscribers/{subscriberId}/notification", path_shape: "UpdateSubscriberNotificationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESUBSCRIBERNOTIFICATION, throttling_error_codes: THROTTLING_ERRORS_UPDATESUBSCRIBERNOTIFICATION}

    def list_data_lake_exceptions_pages(input : ListDataLakeExceptionsRequest) : ::Iterator(ListDataLakeExceptionsResponse)
      Paginators::ListDataLakeExceptions.new(self, input)
    end

    define_kwargs_overload(:list_data_lake_exceptions_pages, ListDataLakeExceptionsRequest, ::Iterator(ListDataLakeExceptionsResponse))

    def list_data_lake_exceptions_each_item(input : ListDataLakeExceptionsRequest) : ::Iterator(DataLakeException)
      list_data_lake_exceptions_pages(input).flat_map do |page|
        page.exceptions || ::Array(DataLakeException?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_lake_exceptions_each_item, ListDataLakeExceptionsRequest, ::Iterator(DataLakeException))

    def get_data_lake_sources_pages(input : GetDataLakeSourcesRequest) : ::Iterator(GetDataLakeSourcesResponse)
      Paginators::GetDataLakeSources.new(self, input)
    end

    define_kwargs_overload(:get_data_lake_sources_pages, GetDataLakeSourcesRequest, ::Iterator(GetDataLakeSourcesResponse))

    def get_data_lake_sources_each_item(input : GetDataLakeSourcesRequest) : ::Iterator(DataLakeSource)
      get_data_lake_sources_pages(input).flat_map do |page|
        page.data_lake_sources || ::Array(DataLakeSource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_data_lake_sources_each_item, GetDataLakeSourcesRequest, ::Iterator(DataLakeSource))

    def list_log_sources_pages(input : ListLogSourcesRequest) : ::Iterator(ListLogSourcesResponse)
      Paginators::ListLogSources.new(self, input)
    end

    define_kwargs_overload(:list_log_sources_pages, ListLogSourcesRequest, ::Iterator(ListLogSourcesResponse))

    def list_log_sources_each_item(input : ListLogSourcesRequest) : ::Iterator(LogSource)
      list_log_sources_pages(input).flat_map do |page|
        page.sources || ::Array(LogSource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_log_sources_each_item, ListLogSourcesRequest, ::Iterator(LogSource))

    def list_subscribers_pages(input : ListSubscribersRequest) : ::Iterator(ListSubscribersResponse)
      Paginators::ListSubscribers.new(self, input)
    end

    define_kwargs_overload(:list_subscribers_pages, ListSubscribersRequest, ::Iterator(ListSubscribersResponse))

    def list_subscribers_each_item(input : ListSubscribersRequest) : ::Iterator(SubscriberResource)
      list_subscribers_pages(input).flat_map do |page|
        page.subscribers || ::Array(SubscriberResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscribers_each_item, ListSubscribersRequest, ::Iterator(SubscriberResource))
    OPERATIONS = {
      {name: :create_data_lake_exception_subscription, input: CreateDataLakeExceptionSubscriptionRequest, output: CreateDataLakeExceptionSubscriptionResponse, kind: :request},
      {name: :delete_data_lake_exception_subscription, input: DeleteDataLakeExceptionSubscriptionRequest, output: DeleteDataLakeExceptionSubscriptionResponse, kind: :request},
      {name: :deregister_data_lake_delegated_administrator, input: DeregisterDataLakeDelegatedAdministratorRequest, output: DeregisterDataLakeDelegatedAdministratorResponse, kind: :request},
      {name: :get_data_lake_exception_subscription, input: GetDataLakeExceptionSubscriptionRequest, output: GetDataLakeExceptionSubscriptionResponse, kind: :request},
      {name: :list_data_lake_exceptions, input: ListDataLakeExceptionsRequest, output: ListDataLakeExceptionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :register_data_lake_delegated_administrator, input: RegisterDataLakeDelegatedAdministratorRequest, output: RegisterDataLakeDelegatedAdministratorResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_data_lake_exception_subscription, input: UpdateDataLakeExceptionSubscriptionRequest, output: UpdateDataLakeExceptionSubscriptionResponse, kind: :request},
      {name: :create_aws_log_source, input: CreateAwsLogSourceRequest, output: CreateAwsLogSourceResponse, kind: :request},
      {name: :create_custom_log_source, input: CreateCustomLogSourceRequest, output: CreateCustomLogSourceResponse, kind: :request},
      {name: :create_data_lake, input: CreateDataLakeRequest, output: CreateDataLakeResponse, kind: :request},
      {name: :create_data_lake_organization_configuration, input: CreateDataLakeOrganizationConfigurationRequest, output: CreateDataLakeOrganizationConfigurationResponse, kind: :request},
      {name: :delete_aws_log_source, input: DeleteAwsLogSourceRequest, output: DeleteAwsLogSourceResponse, kind: :request},
      {name: :delete_custom_log_source, input: DeleteCustomLogSourceRequest, output: DeleteCustomLogSourceResponse, kind: :request},
      {name: :delete_data_lake, input: DeleteDataLakeRequest, output: DeleteDataLakeResponse, kind: :request},
      {name: :delete_data_lake_organization_configuration, input: DeleteDataLakeOrganizationConfigurationRequest, output: DeleteDataLakeOrganizationConfigurationResponse, kind: :request},
      {name: :get_data_lake_organization_configuration, input: GetDataLakeOrganizationConfigurationRequest, output: GetDataLakeOrganizationConfigurationResponse, kind: :request},
      {name: :get_data_lake_sources, input: GetDataLakeSourcesRequest, output: GetDataLakeSourcesResponse, kind: :request},
      {name: :list_data_lakes, input: ListDataLakesRequest, output: ListDataLakesResponse, kind: :request},
      {name: :list_log_sources, input: ListLogSourcesRequest, output: ListLogSourcesResponse, kind: :request},
      {name: :update_data_lake, input: UpdateDataLakeRequest, output: UpdateDataLakeResponse, kind: :request},
      {name: :create_subscriber, input: CreateSubscriberRequest, output: CreateSubscriberResponse, kind: :request},
      {name: :get_subscriber, input: GetSubscriberRequest, output: GetSubscriberResponse, kind: :request},
      {name: :update_subscriber, input: UpdateSubscriberRequest, output: UpdateSubscriberResponse, kind: :request},
      {name: :delete_subscriber, input: DeleteSubscriberRequest, output: DeleteSubscriberResponse, kind: :request},
      {name: :list_subscribers, input: ListSubscribersRequest, output: ListSubscribersResponse, kind: :request},
      {name: :create_subscriber_notification, input: CreateSubscriberNotificationRequest, output: CreateSubscriberNotificationResponse, kind: :request},
      {name: :delete_subscriber_notification, input: DeleteSubscriberNotificationRequest, output: DeleteSubscriberNotificationResponse, kind: :request},
      {name: :update_subscriber_notification, input: UpdateSubscriberNotificationRequest, output: UpdateSubscriberNotificationResponse, kind: :request},
    }
  end
end
