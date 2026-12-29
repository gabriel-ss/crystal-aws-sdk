require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CloudTrail
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("CloudTrail_20131101", "cloudtrail", "1.1", config, sdk_id: "CloudTrail")
    end

    # Adds one or more tags to a trail, event data store, dashboard, or
    # channel, up to a limit of 50. Overwrites an existing tag's value when
    # a new value is specified for an existing tag key. Tag key names must
    # be unique; you cannot have two keys with the same name but different
    # values. If you specify a key without a value, the tag will be created
    # with the specified key and a value of null. You can tag a trail or
    # event data store that applies to all Amazon Web Services Regions only
    # from the Region in which the trail or event data store was created
    # (also known as its home Region).
    json_operation add_tags, "AddTags", ::AWS::CloudTrail::AddTagsRequest, ::AWS::CloudTrail::AddTagsResponse,
      errors: [ChannelARNInvalidException, ChannelNotFoundException, CloudTrailARNInvalidException, ConflictException, EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InvalidTagParameterException, InvalidTrailNameException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, ResourceNotFoundException, ResourceTypeNotSupportedException, TagsLimitExceededException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Cancels a query if the query is not in a terminated state, such as
    # `CANCELLED`, `FAILED`, `TIMED_OUT`, or `FINISHED`. You must specify an
    # ARN value for `EventDataStore`. The ID of the query that you want to
    # cancel is also required. When you run `CancelQuery`, the query status
    # might show as `CANCELLED` even if the operation is not yet finished.
    json_operation cancel_query, "CancelQuery", ::AWS::CloudTrail::CancelQueryRequest, ::AWS::CloudTrail::CancelQueryResponse,
      errors: [ConflictException, EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InactiveQueryException, InvalidParameterException, NoManagementAccountSLRExistsException, OperationNotPermittedException, QueryIdNotFoundException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Creates a channel for CloudTrail to ingest events from a partner or
    # external source. After you create a channel, a CloudTrail Lake event
    # data store can log events from the partner or source that you specify.
    json_operation create_channel, "CreateChannel", ::AWS::CloudTrail::CreateChannelRequest, ::AWS::CloudTrail::CreateChannelResponse,
      errors: [ChannelAlreadyExistsException, ChannelMaxLimitExceededException, EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InvalidEventDataStoreCategoryException, InvalidParameterException, InvalidSourceException, InvalidTagParameterException, OperationNotPermittedException, TagsLimitExceededException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Creates a custom dashboard or the Highlights dashboard.
    #
    # - **Custom dashboards** - Custom dashboards allow you to query events
    #   in any event data store type. You can add up to 10 widgets to a
    #   custom dashboard. You can manually refresh a custom dashboard, or
    #   you can set a refresh schedule.
    # - **Highlights dashboard** - You can create the Highlights dashboard
    #   to see a summary of key user activities and API usage across all
    #   your event data stores. CloudTrail Lake manages the Highlights
    #   dashboard and refreshes the dashboard every 6 hours. To create the
    #   Highlights dashboard, you must set and enable a refresh schedule.
    #
    # CloudTrail runs queries to populate the dashboard's widgets during a
    # manual or scheduled refresh. CloudTrail must be granted permissions to
    # run the `StartQuery` operation on your behalf. To provide permissions,
    # run the `PutResourcePolicy` operation to attach a resource-based
    # policy to each event data store. For more information, see [Example:
    # Allow CloudTrail to run queries to populate a
    # dashboard](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/security_iam_resource-based-policy-examples.html#security_iam_resource-based-policy-examples-eds-dashboard)
    # in the *CloudTrail User Guide*.
    #
    # To set a refresh schedule, CloudTrail must be granted permissions to
    # run the `StartDashboardRefresh` operation to refresh the dashboard on
    # your behalf. To provide permissions, run the `PutResourcePolicy`
    # operation to attach a resource-based policy to the dashboard. For more
    # information, see [Resource-based policy example for a
    # dashboard](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/security_iam_resource-based-policy-examples.html#security_iam_resource-based-policy-examples-dashboards)
    # in the *CloudTrail User Guide*.
    #
    # For more information about dashboards, see [CloudTrail Lake
    # dashboards](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/lake-dashboard.html)
    # in the *CloudTrail User Guide*.
    json_operation create_dashboard, "CreateDashboard", ::AWS::CloudTrail::CreateDashboardRequest, ::AWS::CloudTrail::CreateDashboardResponse,
      errors: [ConflictException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InsufficientEncryptionPolicyException, InvalidQueryStatementException, InvalidTagParameterException, ServiceQuotaExceededException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Creates a new event data store.
    json_operation create_event_data_store, "CreateEventDataStore", ::AWS::CloudTrail::CreateEventDataStoreRequest, ::AWS::CloudTrail::CreateEventDataStoreResponse,
      errors: [CloudTrailAccessNotEnabledException, ConflictException, EventDataStoreAlreadyExistsException, EventDataStoreMaxLimitExceededException, InsufficientDependencyServiceAccessPermissionException, InsufficientEncryptionPolicyException, InvalidEventSelectorsException, InvalidKmsKeyIdException, InvalidParameterException, InvalidTagParameterException, KmsException, KmsKeyNotFoundException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, OrganizationNotInAllFeaturesModeException, OrganizationsNotInUseException, ThrottlingException, UnsupportedOperationException]

    # Creates a trail that specifies the settings for delivery of log data
    # to an Amazon S3 bucket.
    json_operation create_trail, "CreateTrail", ::AWS::CloudTrail::CreateTrailRequest, ::AWS::CloudTrail::CreateTrailResponse,
      errors: [CloudTrailAccessNotEnabledException, CloudTrailInvalidClientTokenIdException, CloudWatchLogsDeliveryUnavailableException, ConflictException, InsufficientDependencyServiceAccessPermissionException, InsufficientEncryptionPolicyException, InsufficientS3BucketPolicyException, InsufficientSnsTopicPolicyException, InvalidCloudWatchLogsLogGroupArnException, InvalidCloudWatchLogsRoleArnException, InvalidKmsKeyIdException, InvalidParameterCombinationException, InvalidParameterException, InvalidS3BucketNameException, InvalidS3PrefixException, InvalidSnsTopicNameException, InvalidTagParameterException, InvalidTrailNameException, KmsException, KmsKeyDisabledException, KmsKeyNotFoundException, MaximumNumberOfTrailsExceededException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, OrganizationNotInAllFeaturesModeException, OrganizationsNotInUseException, S3BucketDoesNotExistException, TagsLimitExceededException, ThrottlingException, TrailAlreadyExistsException, TrailNotProvidedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Deletes a channel.
    json_operation delete_channel, "DeleteChannel", ::AWS::CloudTrail::DeleteChannelRequest, ::AWS::CloudTrail::DeleteChannelResponse,
      errors: [ChannelARNInvalidException, ChannelNotFoundException, OperationNotPermittedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Deletes the specified dashboard. You cannot delete a dashboard that
    # has termination protection enabled.
    json_operation delete_dashboard, "DeleteDashboard", ::AWS::CloudTrail::DeleteDashboardRequest, ::AWS::CloudTrail::DeleteDashboardResponse,
      errors: [ConflictException, ResourceNotFoundException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Disables the event data store specified by `EventDataStore`, which
    # accepts an event data store ARN. After you run `DeleteEventDataStore`,
    # the event data store enters a `PENDING_DELETION` state, and is
    # automatically deleted after a wait period of seven days.
    # `TerminationProtectionEnabled` must be set to `False` on the event
    # data store and the `FederationStatus` must be `DISABLED`. You cannot
    # delete an event data store if `TerminationProtectionEnabled` is `True`
    # or the `FederationStatus` is `ENABLED`.
    #
    # After you run `DeleteEventDataStore` on an event data store, you
    # cannot run `ListQueries`, `DescribeQuery`, or `GetQueryResults` on
    # queries that are using an event data store in a `PENDING_DELETION`
    # state. An event data store in the `PENDING_DELETION` state does not
    # incur costs.
    json_operation delete_event_data_store, "DeleteEventDataStore", ::AWS::CloudTrail::DeleteEventDataStoreRequest, ::AWS::CloudTrail::DeleteEventDataStoreResponse,
      errors: [ChannelExistsForEDSException, ConflictException, EventDataStoreARNInvalidException, EventDataStoreFederationEnabledException, EventDataStoreHasOngoingImportException, EventDataStoreNotFoundException, EventDataStoreTerminationProtectedException, InactiveEventDataStoreException, InsufficientDependencyServiceAccessPermissionException, InvalidParameterException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, UnsupportedOperationException]

    # Deletes the resource-based policy attached to the CloudTrail event
    # data store, dashboard, or channel.
    json_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::CloudTrail::DeleteResourcePolicyRequest, ::AWS::CloudTrail::DeleteResourcePolicyResponse,
      errors: [ConflictException, OperationNotPermittedException, ResourceARNNotValidException, ResourceNotFoundException, ResourcePolicyNotFoundException, ResourceTypeNotSupportedException, UnsupportedOperationException]

    # Deletes a trail. This operation must be called from the Region in
    # which the trail was created. `DeleteTrail` cannot be called on the
    # shadow trails (replicated trails in other Regions) of a trail that is
    # enabled in all Regions.
    #
    # **Important:**
    #
    # While deleting a CloudTrail trail is an irreversible action,
    # CloudTrail does not delete log files in the Amazon S3 bucket for that
    # trail, the Amazon S3 bucket itself, or the CloudWatchlog group to
    # which the trail delivers events. Deleting a multi-Region trail will
    # stop logging of events in all Amazon Web Services Regions enabled in
    # your Amazon Web Services account. Deleting a single-Region trail will
    # stop logging of events in that Region only. It will not stop logging
    # of events in other Regions even if the trails in those other Regions
    # have identical names to the deleted trail.
    #
    # For information about account closure and deletion of CloudTrail
    # trails, see
    # [https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-account-closure.html](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-account-closure.html).
    json_operation delete_trail, "DeleteTrail", ::AWS::CloudTrail::DeleteTrailRequest, ::AWS::CloudTrail::DeleteTrailResponse,
      errors: [CloudTrailARNInvalidException, ConflictException, InsufficientDependencyServiceAccessPermissionException, InvalidHomeRegionException, InvalidTrailNameException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, ThrottlingException, TrailNotFoundException, UnsupportedOperationException]

    # Removes CloudTrail delegated administrator permissions from a member
    # account in an organization.
    json_operation deregister_organization_delegated_admin, "DeregisterOrganizationDelegatedAdmin", ::AWS::CloudTrail::DeregisterOrganizationDelegatedAdminRequest, ::AWS::CloudTrail::DeregisterOrganizationDelegatedAdminResponse,
      errors: [AccountNotFoundException, AccountNotRegisteredException, CloudTrailAccessNotEnabledException, ConflictException, InsufficientDependencyServiceAccessPermissionException, InvalidParameterException, NotOrganizationManagementAccountException, OperationNotPermittedException, OrganizationNotInAllFeaturesModeException, OrganizationsNotInUseException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Returns metadata about a query, including query run time in
    # milliseconds, number of events scanned and matched, and query status.
    # If the query results were delivered to an S3 bucket, the response also
    # provides the S3 URI and the delivery status.
    #
    # You must specify either `QueryId` or `QueryAlias`. Specifying the
    # `QueryAlias` parameter returns information about the last query run
    # for the alias. You can provide `RefreshId` along with `QueryAlias` to
    # view the query results of a dashboard query for the specified
    # `RefreshId`.
    json_operation describe_query, "DescribeQuery", ::AWS::CloudTrail::DescribeQueryRequest, ::AWS::CloudTrail::DescribeQueryResponse,
      errors: [EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InvalidParameterException, NoManagementAccountSLRExistsException, OperationNotPermittedException, QueryIdNotFoundException, UnsupportedOperationException]

    # Retrieves settings for one or more trails associated with the current
    # Region for your account.
    json_operation describe_trails, "DescribeTrails", ::AWS::CloudTrail::DescribeTrailsRequest, ::AWS::CloudTrail::DescribeTrailsResponse,
      errors: [CloudTrailARNInvalidException, InvalidTrailNameException, NoManagementAccountSLRExistsException, OperationNotPermittedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Disables Lake query federation on the specified event data store. When
    # you disable federation, CloudTrail disables the integration with Glue,
    # Lake Formation, and Amazon Athena. After disabling Lake query
    # federation, you can no longer query your event data in Amazon Athena.
    #
    # No CloudTrail Lake data is deleted when you disable federation and you
    # can continue to run queries in CloudTrail Lake.
    json_operation disable_federation, "DisableFederation", ::AWS::CloudTrail::DisableFederationRequest, ::AWS::CloudTrail::DisableFederationResponse,
      errors: [AccessDeniedException, CloudTrailAccessNotEnabledException, ConcurrentModificationException, EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InsufficientDependencyServiceAccessPermissionException, InvalidParameterException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, OrganizationNotInAllFeaturesModeException, OrganizationsNotInUseException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Enables Lake query federation on the specified event data store.
    # Federating an event data store lets you view the metadata associated
    # with the event data store in the Glue [Data
    # Catalog](https://docs.aws.amazon.com/glue/latest/dg/components-overview.html#data-catalog-intro)
    # and run SQL queries against your event data using Amazon Athena. The
    # table metadata stored in the Glue Data Catalog lets the Athena query
    # engine know how to find, read, and process the data that you want to
    # query.
    #
    # When you enable Lake query federation, CloudTrail creates a managed
    # database named `aws:cloudtrail` (if the database doesn't already
    # exist) and a managed federated table in the Glue Data Catalog. The
    # event data store ID is used for the table name. CloudTrail registers
    # the role ARN and event data store in [Lake
    # Formation](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/query-federation-lake-formation.html),
    # the service responsible for allowing fine-grained access control of
    # the federated resources in the Glue Data Catalog.
    #
    # For more information about Lake query federation, see [Federate an
    # event data
    # store](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/query-federation.html).
    json_operation enable_federation, "EnableFederation", ::AWS::CloudTrail::EnableFederationRequest, ::AWS::CloudTrail::EnableFederationResponse,
      errors: [AccessDeniedException, CloudTrailAccessNotEnabledException, ConcurrentModificationException, EventDataStoreARNInvalidException, EventDataStoreFederationEnabledException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InsufficientDependencyServiceAccessPermissionException, InvalidParameterException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, OrganizationNotInAllFeaturesModeException, OrganizationsNotInUseException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Generates a query from a natural language prompt. This operation uses
    # generative artificial intelligence (generative AI) to produce a
    # ready-to-use SQL query from the prompt.
    #
    # The prompt can be a question or a statement about the event data in
    # your event data store. For example, you can enter prompts like "What
    # are my top errors in the past month?" and “Give me a list of users
    # that used SNS.”
    #
    # The prompt must be in English. For information about limitations,
    # permissions, and supported Regions, see [Create CloudTrail Lake
    # queries from natural language
    # prompts](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/lake-query-generator.html)
    # in the *CloudTrail* user guide.
    #
    # **Note:**
    #
    # Do not include any personally identifying, confidential, or sensitive
    # information in your prompts.
    #
    # This feature uses generative AI large language models (LLMs); we
    # recommend double-checking the LLM response.
    json_operation generate_query, "GenerateQuery", ::AWS::CloudTrail::GenerateQueryRequest, ::AWS::CloudTrail::GenerateQueryResponse,
      errors: [EventDataStoreARNInvalidException, EventDataStoreNotFoundException, GenerateResponseException, InactiveEventDataStoreException, InvalidParameterException, NoManagementAccountSLRExistsException, OperationNotPermittedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Returns information about a specific channel.
    json_operation get_channel, "GetChannel", ::AWS::CloudTrail::GetChannelRequest, ::AWS::CloudTrail::GetChannelResponse,
      errors: [ChannelARNInvalidException, ChannelNotFoundException, OperationNotPermittedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Returns the specified dashboard.
    json_operation get_dashboard, "GetDashboard", ::AWS::CloudTrail::GetDashboardRequest, ::AWS::CloudTrail::GetDashboardResponse,
      errors: [ResourceNotFoundException, UnsupportedOperationException]

    # Retrieves the current event configuration settings for the specified
    # event data store or trail. The response includes maximum event size
    # configuration, the context key selectors configured for the event data
    # store, and any aggregation settings configured for the trail.
    json_operation get_event_configuration, "GetEventConfiguration", ::AWS::CloudTrail::GetEventConfigurationRequest, ::AWS::CloudTrail::GetEventConfigurationResponse,
      errors: [CloudTrailARNInvalidException, EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InvalidEventDataStoreCategoryException, InvalidEventDataStoreStatusException, InvalidParameterCombinationException, InvalidParameterException, InvalidTrailNameException, NoManagementAccountSLRExistsException, OperationNotPermittedException, TrailNotFoundException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Returns information about an event data store specified as either an
    # ARN or the ID portion of the ARN.
    json_operation get_event_data_store, "GetEventDataStore", ::AWS::CloudTrail::GetEventDataStoreRequest, ::AWS::CloudTrail::GetEventDataStoreResponse,
      errors: [EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InvalidParameterException, NoManagementAccountSLRExistsException, OperationNotPermittedException, UnsupportedOperationException]

    # Describes the settings for the event selectors that you configured for
    # your trail. The information returned for your event selectors includes
    # the following:
    #
    # - If your event selector includes read-only events, write-only events,
    #   or all events. This applies to management events, data events, and
    #   network activity events.
    # - If your event selector includes management events.
    # - If your event selector includes network activity events, the event
    #   sources for which you are logging network activity events.
    # - If your event selector includes data events, the resources on which
    #   you are logging data events.
    #
    # For more information about logging management, data, and network
    # activity events, see the following topics in the *CloudTrail User
    # Guide*:
    #
    # - [Logging management
    #   events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-management-events-with-cloudtrail.html)
    # - [Logging data
    #   events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-data-events-with-cloudtrail.html)
    # - [Logging network activity
    #   events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-network-events-with-cloudtrail.html)
    json_operation get_event_selectors, "GetEventSelectors", ::AWS::CloudTrail::GetEventSelectorsRequest, ::AWS::CloudTrail::GetEventSelectorsResponse,
      errors: [CloudTrailARNInvalidException, InvalidTrailNameException, NoManagementAccountSLRExistsException, OperationNotPermittedException, TrailNotFoundException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Returns information about a specific import.
    json_operation get_import, "GetImport", ::AWS::CloudTrail::GetImportRequest, ::AWS::CloudTrail::GetImportResponse,
      errors: [ImportNotFoundException, InvalidParameterException, OperationNotPermittedException, UnsupportedOperationException]

    # Describes the settings for the Insights event selectors that you
    # configured for your trail or event data store. `GetInsightSelectors`
    # shows if CloudTrail Insights logging is enabled and which Insights
    # types are configured with corresponding event categories. If you run
    # `GetInsightSelectors` on a trail or event data store that does not
    # have Insights events enabled, the operation throws the exception
    # `InsightNotEnabledException`
    #
    # Specify either the `EventDataStore` parameter to get Insights event
    # selectors for an event data store, or the `TrailName` parameter to the
    # get Insights event selectors for a trail. You cannot specify these
    # parameters together.
    #
    # For more information, see [Working with CloudTrail
    # Insights](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-insights-events-with-cloudtrail.html)
    # in the *CloudTrail User Guide*.
    json_operation get_insight_selectors, "GetInsightSelectors", ::AWS::CloudTrail::GetInsightSelectorsRequest, ::AWS::CloudTrail::GetInsightSelectorsResponse,
      errors: [CloudTrailARNInvalidException, InsightNotEnabledException, InvalidParameterCombinationException, InvalidParameterException, InvalidTrailNameException, NoManagementAccountSLRExistsException, OperationNotPermittedException, ThrottlingException, TrailNotFoundException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Gets event data results of a query. You must specify the `QueryID`
    # value returned by the `StartQuery` operation.
    json_operation get_query_results, "GetQueryResults", ::AWS::CloudTrail::GetQueryResultsRequest, ::AWS::CloudTrail::GetQueryResultsResponse,
      errors: [EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InsufficientEncryptionPolicyException, InvalidMaxResultsException, InvalidNextTokenException, InvalidParameterException, NoManagementAccountSLRExistsException, OperationNotPermittedException, QueryIdNotFoundException, UnsupportedOperationException]

    # Retrieves the JSON text of the resource-based policy document attached
    # to the CloudTrail event data store, dashboard, or channel.
    json_operation get_resource_policy, "GetResourcePolicy", ::AWS::CloudTrail::GetResourcePolicyRequest, ::AWS::CloudTrail::GetResourcePolicyResponse,
      errors: [OperationNotPermittedException, ResourceARNNotValidException, ResourceNotFoundException, ResourcePolicyNotFoundException, ResourceTypeNotSupportedException, UnsupportedOperationException]

    # Returns settings information for a specified trail.
    json_operation get_trail, "GetTrail", ::AWS::CloudTrail::GetTrailRequest, ::AWS::CloudTrail::GetTrailResponse,
      errors: [CloudTrailARNInvalidException, InvalidTrailNameException, OperationNotPermittedException, TrailNotFoundException, UnsupportedOperationException]

    # Returns a JSON-formatted list of information about the specified
    # trail. Fields include information on delivery errors, Amazon SNS and
    # Amazon S3 errors, and start and stop logging times for each trail.
    # This operation returns trail status from a single Region. To return
    # trail status from all Regions, you must call the operation on each
    # Region.
    json_operation get_trail_status, "GetTrailStatus", ::AWS::CloudTrail::GetTrailStatusRequest, ::AWS::CloudTrail::GetTrailStatusResponse,
      errors: [CloudTrailARNInvalidException, InvalidTrailNameException, OperationNotPermittedException, TrailNotFoundException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Lists the channels in the current account, and their source names.
    json_operation list_channels, "ListChannels", ::AWS::CloudTrail::ListChannelsRequest, ::AWS::CloudTrail::ListChannelsResponse,
      errors: [InvalidNextTokenException, OperationNotPermittedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Returns information about all dashboards in the account, in the
    # current Region.
    json_operation list_dashboards, "ListDashboards", ::AWS::CloudTrail::ListDashboardsRequest, ::AWS::CloudTrail::ListDashboardsResponse,
      errors: [UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Returns information about all event data stores in the account, in the
    # current Region.
    json_operation list_event_data_stores, "ListEventDataStores", ::AWS::CloudTrail::ListEventDataStoresRequest, ::AWS::CloudTrail::ListEventDataStoresResponse,
      errors: [InvalidMaxResultsException, InvalidNextTokenException, NoManagementAccountSLRExistsException, OperationNotPermittedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Returns a list of failures for the specified import.
    json_operation list_import_failures, "ListImportFailures", ::AWS::CloudTrail::ListImportFailuresRequest, ::AWS::CloudTrail::ListImportFailuresResponse,
      errors: [InvalidNextTokenException, InvalidParameterException, OperationNotPermittedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Returns information on all imports, or a select set of imports by
    # `ImportStatus` or `Destination`.
    json_operation list_imports, "ListImports", ::AWS::CloudTrail::ListImportsRequest, ::AWS::CloudTrail::ListImportsResponse,
      errors: [EventDataStoreARNInvalidException, InvalidNextTokenException, InvalidParameterException, OperationNotPermittedException, UnsupportedOperationException]

    # Returns Insights events generated on a trail that logs data events.
    # You can list Insights events that occurred in a Region within the last
    # 90 days.
    #
    # ListInsightsData supports the following Dimensions for Insights
    # events:
    #
    # - Event ID
    # - Event name
    # - Event source
    #
    # All dimensions are optional. The default number of results returned is
    # 50, with a maximum of 50 possible. The response includes a token that
    # you can use to get the next page of results.
    #
    # The rate of ListInsightsData requests is limited to two per second,
    # per account, per Region. If this limit is exceeded, a throttling error
    # occurs.
    #
    # **Note:**
    #
    # For data event Insights on organization trails, only the management
    # account and delegated administrator accounts can call
    # `ListInsightsData`. For these callers, the API returns Insights events
    # only for the caller's own account. Member accounts cannot call this
    # API on organization trails.
    json_operation list_insights_data, "ListInsightsData", ::AWS::CloudTrail::ListInsightsDataRequest, ::AWS::CloudTrail::ListInsightsDataResponse,
      errors: [InvalidParameterException, OperationNotPermittedException, UnsupportedOperationException]

    # Returns Insights metrics data for trails that have enabled Insights.
    # The request must include the `EventSource`, `EventName`, and
    # `InsightType` parameters.
    #
    # If the `InsightType` is set to `ApiErrorRateInsight`, the request must
    # also include the `ErrorCode` parameter.
    #
    # The following are the available time periods for
    # `ListInsightsMetricData`. Each cutoff is inclusive.
    #
    # - Data points with a period of 60 seconds (1-minute) are available for
    #   15 days.
    # - Data points with a period of 300 seconds (5-minute) are available
    #   for 63 days.
    # - Data points with a period of 3600 seconds (1 hour) are available for
    #   90 days.
    #
    # To use `ListInsightsMetricData` operation, you must have the following
    # permissions:
    #
    # - If `ListInsightsMetricData` is invoked with `TrailName` parameter,
    #   access to the `ListInsightsMetricData` API operation is linked to
    #   the `cloudtrail:LookupEvents` action and
    #   `cloudtrail:ListInsightsData`. To use this operation, you must have
    #   permissions to perform the `cloudtrail:LookupEvents` and
    #   `cloudtrail:ListInsightsData` action on the specific trail.
    # - If `ListInsightsMetricData` is invoked without `TrailName`
    #   parameter, access to the `ListInsightsMetricData` API operation is
    #   linked to the `cloudtrail:LookupEvents` action only. To use this
    #   operation, you must have permissions to perform the
    #   `cloudtrail:LookupEvents` action.
    #
    # **Note:**
    #
    # For data event Insights on organization trails, only the management
    # account and delegated administrator accounts can call
    # `ListInsightsMetricData`. For these callers, the API returns Insights
    # metrics only for the caller's own account. Member accounts cannot call
    # this API on organization trails.
    json_operation list_insights_metric_data, "ListInsightsMetricData", ::AWS::CloudTrail::ListInsightsMetricDataRequest, ::AWS::CloudTrail::ListInsightsMetricDataResponse,
      errors: [InvalidParameterException, InvalidTrailNameException, OperationNotPermittedException, UnsupportedOperationException]

    # Returns all public keys whose private keys were used to sign the
    # digest files within the specified time range. The public key is needed
    # to validate digest files that were signed with its corresponding
    # private key.
    #
    # **Note:**
    #
    # CloudTrail uses different private and public key pairs per Region.
    # Each digest file is signed with a private key unique to its Region.
    # When you validate a digest file from a specific Region, you must look
    # in the same Region for its corresponding public key.
    json_operation list_public_keys, "ListPublicKeys", ::AWS::CloudTrail::ListPublicKeysRequest, ::AWS::CloudTrail::ListPublicKeysResponse,
      errors: [InvalidTimeRangeException, InvalidTokenException, OperationNotPermittedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Returns a list of queries and query statuses for the past seven days.
    # You must specify an ARN value for `EventDataStore`. Optionally, to
    # shorten the list of results, you can specify a time range, formatted
    # as timestamps, by adding `StartTime` and `EndTime` parameters, and a
    # `QueryStatus` value. Valid values for `QueryStatus` include `QUEUED`,
    # `RUNNING`, `FINISHED`, `FAILED`, `TIMED_OUT`, or `CANCELLED`.
    json_operation list_queries, "ListQueries", ::AWS::CloudTrail::ListQueriesRequest, ::AWS::CloudTrail::ListQueriesResponse,
      errors: [EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InvalidDateRangeException, InvalidMaxResultsException, InvalidNextTokenException, InvalidParameterException, InvalidQueryStatusException, NoManagementAccountSLRExistsException, OperationNotPermittedException, UnsupportedOperationException]

    # Lists the tags for the specified trails, event data stores,
    # dashboards, or channels in the current Region.
    json_operation list_tags, "ListTags", ::AWS::CloudTrail::ListTagsRequest, ::AWS::CloudTrail::ListTagsResponse,
      errors: [ChannelARNInvalidException, CloudTrailARNInvalidException, EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InvalidTokenException, InvalidTrailNameException, NoManagementAccountSLRExistsException, OperationNotPermittedException, ResourceNotFoundException, ResourceTypeNotSupportedException, UnsupportedOperationException]

    # Lists trails that are in the current account.
    json_operation list_trails, "ListTrails", ::AWS::CloudTrail::ListTrailsRequest, ::AWS::CloudTrail::ListTrailsResponse,
      errors: [OperationNotPermittedException, UnsupportedOperationException]

    # Looks up [management
    # events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-concepts.html#cloudtrail-concepts-management-events)
    # or [CloudTrail Insights
    # events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-concepts.html#cloudtrail-concepts-insights-events)
    # that are captured by CloudTrail. You can look up events that occurred
    # in a Region within the last 90 days.
    #
    # **Note:**
    #
    # `LookupEvents` returns recent Insights events for trails that enable
    # Insights. To view Insights events for an event data store, you can run
    # queries on your Insights event data store, and you can also view the
    # Lake dashboard for Insights.
    #
    # Lookup supports the following attributes for management events:
    #
    # - Amazon Web Services access key
    # - Event ID
    # - Event name
    # - Event source
    # - Read only
    # - Resource name
    # - Resource type
    # - User name
    #
    # Lookup supports the following attributes for Insights events:
    #
    # - Event ID
    # - Event name
    # - Event source
    #
    # All attributes are optional. The default number of results returned is
    # 50, with a maximum of 50 possible. The response includes a token that
    # you can use to get the next page of results.
    #
    # **Important:**
    #
    # The rate of lookup requests is limited to two per second, per account,
    # per Region. If this limit is exceeded, a throttling error occurs.
    json_operation lookup_events, "LookupEvents", ::AWS::CloudTrail::LookupEventsRequest, ::AWS::CloudTrail::LookupEventsResponse,
      errors: [InvalidEventCategoryException, InvalidLookupAttributesException, InvalidMaxResultsException, InvalidNextTokenException, InvalidTimeRangeException, OperationNotPermittedException, UnsupportedOperationException]

    # Updates the event configuration settings for the specified event data
    # store or trail. This operation supports updating the maximum event
    # size, adding or modifying context key selectors for event data store,
    # and configuring aggregation settings for the trail.
    json_operation put_event_configuration, "PutEventConfiguration", ::AWS::CloudTrail::PutEventConfigurationRequest, ::AWS::CloudTrail::PutEventConfigurationResponse,
      errors: [CloudTrailARNInvalidException, ConflictException, EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InsufficientDependencyServiceAccessPermissionException, InsufficientIAMAccessPermissionException, InvalidEventDataStoreCategoryException, InvalidEventDataStoreStatusException, InvalidHomeRegionException, InvalidParameterCombinationException, InvalidParameterException, InvalidTrailNameException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, ThrottlingException, TrailNotFoundException, UnsupportedOperationException]

    # Configures event selectors (also referred to as *basic event
    # selectors*) or advanced event selectors for your trail. You can use
    # either `AdvancedEventSelectors` or `EventSelectors`, but not both. If
    # you apply `AdvancedEventSelectors` to a trail, any existing
    # `EventSelectors` are overwritten.
    #
    # You can use `AdvancedEventSelectors` to log management events, data
    # events for all resource types, and network activity events.
    #
    # You can use `EventSelectors` to log management events and data events
    # for the following resource types:
    #
    # - `AWS::DynamoDB::Table`
    # - `AWS::Lambda::Function`
    # - `AWS::S3::Object`
    #
    # You can't use `EventSelectors` to log network activity events.
    #
    # If you want your trail to log Insights events, be sure the event
    # selector or advanced event selector enables logging of the Insights
    # event types you want configured for your trail. For more information
    # about logging Insights events, see [Working with CloudTrail
    # Insights](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-insights-events-with-cloudtrail.html)
    # in the *CloudTrail User Guide*. By default, trails created without
    # specific event selectors are configured to log all read and write
    # management events, and no data events or network activity events.
    #
    # When an event occurs in your account, CloudTrail evaluates the event
    # selectors or advanced event selectors in all trails. For each trail,
    # if the event matches any event selector, the trail processes and logs
    # the event. If the event doesn't match any event selector, the trail
    # doesn't log the event.
    #
    # Example
    #
    # - You create an event selector for a trail and specify that you want
    #   to log write-only events.
    # - The EC2 `GetConsoleOutput` and `RunInstances` API operations occur
    #   in your account.
    # - CloudTrail evaluates whether the events match your event selectors.
    # - The `RunInstances` is a write-only event and it matches your event
    #   selector. The trail logs the event.
    # - The `GetConsoleOutput` is a read-only event that doesn't match your
    #   event selector. The trail doesn't log the event.
    #
    # The `PutEventSelectors` operation must be called from the Region in
    # which the trail was created; otherwise, an
    # `InvalidHomeRegionException` exception is thrown.
    #
    # You can configure up to five event selectors for each trail.
    #
    # You can add advanced event selectors, and conditions for your advanced
    # event selectors, up to a maximum of 500 values for all conditions and
    # selectors on a trail. For more information, see [Logging management
    # events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-management-events-with-cloudtrail.html),
    # [Logging data
    # events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-data-events-with-cloudtrail.html),
    # [Logging network activity
    # events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-network-events-with-cloudtrail.html),
    # and [Quotas in
    # CloudTrail](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/WhatIsCloudTrail-Limits.html)
    # in the *CloudTrail User Guide*.
    json_operation put_event_selectors, "PutEventSelectors", ::AWS::CloudTrail::PutEventSelectorsRequest, ::AWS::CloudTrail::PutEventSelectorsResponse,
      errors: [CloudTrailARNInvalidException, ConflictException, InsufficientDependencyServiceAccessPermissionException, InvalidEventSelectorsException, InvalidHomeRegionException, InvalidTrailNameException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, ThrottlingException, TrailNotFoundException, UnsupportedOperationException]

    # Lets you enable Insights event logging on specific event categories by
    # specifying the Insights selectors that you want to enable on an
    # existing trail or event data store. You also use `PutInsightSelectors`
    # to turn off Insights event logging, by passing an empty list of
    # Insights types. The valid Insights event types are
    # `ApiErrorRateInsight` and `ApiCallRateInsight`, and valid
    # EventCategories are `Management` and `Data`.
    #
    # **Note:**
    #
    # Insights on data events are not supported on event data stores. For
    # event data stores, you can only enable Insights on management events.
    #
    # To enable Insights on an event data store, you must specify the ARNs
    # (or ID suffix of the ARNs) for the source event data store
    # (`EventDataStore`) and the destination event data store
    # (`InsightsDestination`). The source event data store logs management
    # events and enables Insights. The destination event data store logs
    # Insights events based upon the management event activity of the source
    # event data store. The source and destination event data stores must
    # belong to the same Amazon Web Services account.
    #
    # To log Insights events for a trail, you must specify the name
    # (`TrailName`) of the CloudTrail trail for which you want to change or
    # add Insights selectors.
    #
    # - For Management events Insights: To log CloudTrail Insights on the
    #   API call rate, the trail or event data store must log `write`
    #   management events. To log CloudTrail Insights on the API error rate,
    #   the trail or event data store must log `read` or `write` management
    #   events.
    # - For Data events Insights: To log CloudTrail Insights on the API call
    #   rate or API error rate, the trail must log `read` or `write` data
    #   events. Data events Insights are not supported on event data store.
    #
    # To log CloudTrail Insights events on API call volume, the trail or
    # event data store must log `write` management events. To log CloudTrail
    # Insights events on API error rate, the trail or event data store must
    # log `read` or `write` management events. You can call
    # `GetEventSelectors` on a trail to check whether the trail logs
    # management events. You can call `GetEventDataStore` on an event data
    # store to check whether the event data store logs management events.
    #
    # For more information, see [Working with CloudTrail
    # Insights](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-insights-events-with-cloudtrail.html)
    # in the *CloudTrail User Guide*.
    json_operation put_insight_selectors, "PutInsightSelectors", ::AWS::CloudTrail::PutInsightSelectorsRequest, ::AWS::CloudTrail::PutInsightSelectorsResponse,
      errors: [CloudTrailARNInvalidException, ConflictException, InsufficientEncryptionPolicyException, InsufficientS3BucketPolicyException, InvalidHomeRegionException, InvalidInsightSelectorsException, InvalidParameterCombinationException, InvalidParameterException, InvalidTrailNameException, KmsException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, S3BucketDoesNotExistException, ThrottlingException, TrailNotFoundException, UnsupportedOperationException]

    # Attaches a resource-based permission policy to a CloudTrail event data
    # store, dashboard, or channel. For more information about
    # resource-based policies, see [CloudTrail resource-based policy
    # examples](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/security_iam_resource-based-policy-examples.html)
    # in the *CloudTrail User Guide*.
    json_operation put_resource_policy, "PutResourcePolicy", ::AWS::CloudTrail::PutResourcePolicyRequest, ::AWS::CloudTrail::PutResourcePolicyResponse,
      errors: [ConflictException, OperationNotPermittedException, ResourceARNNotValidException, ResourceNotFoundException, ResourcePolicyNotValidException, ResourceTypeNotSupportedException, UnsupportedOperationException]

    # Registers an organization’s member account as the CloudTrail
    # [delegated
    # administrator](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-delegated-administrator.html).
    json_operation register_organization_delegated_admin, "RegisterOrganizationDelegatedAdmin", ::AWS::CloudTrail::RegisterOrganizationDelegatedAdminRequest, ::AWS::CloudTrail::RegisterOrganizationDelegatedAdminResponse,
      errors: [AccountNotFoundException, AccountRegisteredException, CannotDelegateManagementAccountException, CloudTrailAccessNotEnabledException, ConflictException, DelegatedAdminAccountLimitExceededException, InsufficientDependencyServiceAccessPermissionException, InsufficientIAMAccessPermissionException, InvalidParameterException, NotOrganizationManagementAccountException, OperationNotPermittedException, OrganizationNotInAllFeaturesModeException, OrganizationsNotInUseException, UnsupportedOperationException]

    # Removes the specified tags from a trail, event data store, dashboard,
    # or channel.
    json_operation remove_tags, "RemoveTags", ::AWS::CloudTrail::RemoveTagsRequest, ::AWS::CloudTrail::RemoveTagsResponse,
      errors: [ChannelARNInvalidException, ChannelNotFoundException, CloudTrailARNInvalidException, ConflictException, EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InvalidTagParameterException, InvalidTrailNameException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, ResourceNotFoundException, ResourceTypeNotSupportedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Restores a deleted event data store specified by `EventDataStore`,
    # which accepts an event data store ARN. You can only restore a deleted
    # event data store within the seven-day wait period after deletion.
    # Restoring an event data store can take several minutes, depending on
    # the size of the event data store.
    json_operation restore_event_data_store, "RestoreEventDataStore", ::AWS::CloudTrail::RestoreEventDataStoreRequest, ::AWS::CloudTrail::RestoreEventDataStoreResponse,
      errors: [CloudTrailAccessNotEnabledException, EventDataStoreARNInvalidException, EventDataStoreMaxLimitExceededException, EventDataStoreNotFoundException, InsufficientDependencyServiceAccessPermissionException, InvalidEventDataStoreStatusException, InvalidParameterException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, OrganizationNotInAllFeaturesModeException, OrganizationsNotInUseException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Searches sample queries and returns a list of sample queries that are
    # sorted by relevance. To search for sample queries, provide a natural
    # language `SearchPhrase` in English.
    json_operation search_sample_queries, "SearchSampleQueries", ::AWS::CloudTrail::SearchSampleQueriesRequest, ::AWS::CloudTrail::SearchSampleQueriesResponse,
      errors: [InvalidParameterException, OperationNotPermittedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Starts a refresh of the specified dashboard.
    #
    # Each time a dashboard is refreshed, CloudTrail runs queries to
    # populate the dashboard's widgets. CloudTrail must be granted
    # permissions to run the `StartQuery` operation on your behalf. To
    # provide permissions, run the `PutResourcePolicy` operation to attach a
    # resource-based policy to each event data store. For more information,
    # see [Example: Allow CloudTrail to run queries to populate a
    # dashboard](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/security_iam_resource-based-policy-examples.html#security_iam_resource-based-policy-examples-eds-dashboard)
    # in the *CloudTrail User Guide*.
    json_operation start_dashboard_refresh, "StartDashboardRefresh", ::AWS::CloudTrail::StartDashboardRefreshRequest, ::AWS::CloudTrail::StartDashboardRefreshResponse,
      errors: [EventDataStoreNotFoundException, InactiveEventDataStoreException, ResourceNotFoundException, ServiceQuotaExceededException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Starts the ingestion of live events on an event data store specified
    # as either an ARN or the ID portion of the ARN. To start ingestion, the
    # event data store `Status` must be `STOPPED_INGESTION` and the
    # `eventCategory` must be `Management`, `Data`, `NetworkActivity`, or
    # `ConfigurationItem`.
    json_operation start_event_data_store_ingestion, "StartEventDataStoreIngestion", ::AWS::CloudTrail::StartEventDataStoreIngestionRequest, ::AWS::CloudTrail::StartEventDataStoreIngestionResponse,
      errors: [ConflictException, EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InsufficientDependencyServiceAccessPermissionException, InvalidEventDataStoreCategoryException, InvalidEventDataStoreStatusException, InvalidParameterException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Starts an import of logged trail events from a source S3 bucket to a
    # destination event data store. By default, CloudTrail only imports
    # events contained in the S3 bucket's `CloudTrail` prefix and the
    # prefixes inside the `CloudTrail` prefix, and does not check prefixes
    # for other Amazon Web Services services. If you want to import
    # CloudTrail events contained in another prefix, you must include the
    # prefix in the `S3LocationUri`. For more considerations about importing
    # trail events, see [Considerations for copying trail
    # events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-copy-trail-to-lake.html#cloudtrail-trail-copy-considerations)
    # in the *CloudTrail User Guide*.
    #
    # When you start a new import, the `Destinations` and `ImportSource`
    # parameters are required. Before starting a new import, disable any
    # access control lists (ACLs) attached to the source S3 bucket. For more
    # information about disabling ACLs, see [Controlling ownership of
    # objects and disabling ACLs for your
    # bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/about-object-ownership.html).
    #
    # When you retry an import, the `ImportID` parameter is required.
    #
    # **Note:**
    #
    # If the destination event data store is for an organization, you must
    # use the management account to import trail events. You cannot use the
    # delegated administrator account for the organization.
    json_operation start_import, "StartImport", ::AWS::CloudTrail::StartImportRequest, ::AWS::CloudTrail::StartImportResponse,
      errors: [AccountHasOngoingImportException, EventDataStoreARNInvalidException, EventDataStoreNotFoundException, ImportNotFoundException, InactiveEventDataStoreException, InsufficientEncryptionPolicyException, InvalidEventDataStoreCategoryException, InvalidEventDataStoreStatusException, InvalidImportSourceException, InvalidParameterException, OperationNotPermittedException, UnsupportedOperationException]

    # Starts the recording of Amazon Web Services API calls and log file
    # delivery for a trail. For a trail that is enabled in all Regions, this
    # operation must be called from the Region in which the trail was
    # created. This operation cannot be called on the shadow trails
    # (replicated trails in other Regions) of a trail that is enabled in all
    # Regions.
    json_operation start_logging, "StartLogging", ::AWS::CloudTrail::StartLoggingRequest, ::AWS::CloudTrail::StartLoggingResponse,
      errors: [CloudTrailARNInvalidException, ConflictException, InsufficientDependencyServiceAccessPermissionException, InvalidHomeRegionException, InvalidTrailNameException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, ThrottlingException, TrailNotFoundException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Starts a CloudTrail Lake query. Use the `QueryStatement` parameter to
    # provide your SQL query, enclosed in single quotation marks. Use the
    # optional `DeliveryS3Uri` parameter to deliver the query results to an
    # S3 bucket.
    #
    # `StartQuery` requires you specify either the `QueryStatement`
    # parameter, or a `QueryAlias` and any `QueryParameters`. In the current
    # release, the `QueryAlias` and `QueryParameters` parameters are used
    # only for the queries that populate the CloudTrail Lake dashboards.
    json_operation start_query, "StartQuery", ::AWS::CloudTrail::StartQueryRequest, ::AWS::CloudTrail::StartQueryResponse,
      errors: [EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InsufficientEncryptionPolicyException, InsufficientS3BucketPolicyException, InvalidParameterException, InvalidQueryStatementException, InvalidS3BucketNameException, InvalidS3PrefixException, MaxConcurrentQueriesException, NoManagementAccountSLRExistsException, OperationNotPermittedException, S3BucketDoesNotExistException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Stops the ingestion of live events on an event data store specified as
    # either an ARN or the ID portion of the ARN. To stop ingestion, the
    # event data store `Status` must be `ENABLED` and the `eventCategory`
    # must be `Management`, `Data`, `NetworkActivity`, or
    # `ConfigurationItem`.
    json_operation stop_event_data_store_ingestion, "StopEventDataStoreIngestion", ::AWS::CloudTrail::StopEventDataStoreIngestionRequest, ::AWS::CloudTrail::StopEventDataStoreIngestionResponse,
      errors: [ConflictException, EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InsufficientDependencyServiceAccessPermissionException, InvalidEventDataStoreCategoryException, InvalidEventDataStoreStatusException, InvalidParameterException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Stops a specified import.
    json_operation stop_import, "StopImport", ::AWS::CloudTrail::StopImportRequest, ::AWS::CloudTrail::StopImportResponse,
      errors: [ImportNotFoundException, InvalidParameterException, OperationNotPermittedException, UnsupportedOperationException]

    # Suspends the recording of Amazon Web Services API calls and log file
    # delivery for the specified trail. Under most circumstances, there is
    # no need to use this action. You can update a trail without stopping it
    # first. This action is the only way to stop recording. For a trail
    # enabled in all Regions, this operation must be called from the Region
    # in which the trail was created, or an `InvalidHomeRegionException`
    # will occur. This operation cannot be called on the shadow trails
    # (replicated trails in other Regions) of a trail enabled in all
    # Regions.
    json_operation stop_logging, "StopLogging", ::AWS::CloudTrail::StopLoggingRequest, ::AWS::CloudTrail::StopLoggingResponse,
      errors: [CloudTrailARNInvalidException, ConflictException, InsufficientDependencyServiceAccessPermissionException, InvalidHomeRegionException, InvalidTrailNameException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, ThrottlingException, TrailNotFoundException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Updates a channel specified by a required channel ARN or UUID.
    json_operation update_channel, "UpdateChannel", ::AWS::CloudTrail::UpdateChannelRequest, ::AWS::CloudTrail::UpdateChannelResponse,
      errors: [ChannelAlreadyExistsException, ChannelARNInvalidException, ChannelNotFoundException, EventDataStoreARNInvalidException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InvalidEventDataStoreCategoryException, InvalidParameterException, OperationNotPermittedException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Updates the specified dashboard.
    #
    # To set a refresh schedule, CloudTrail must be granted permissions to
    # run the `StartDashboardRefresh` operation to refresh the dashboard on
    # your behalf. To provide permissions, run the `PutResourcePolicy`
    # operation to attach a resource-based policy to the dashboard. For more
    # information, see [Resource-based policy example for a
    # dashboard](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/security_iam_resource-based-policy-examples.html#security_iam_resource-based-policy-examples-dashboards)
    # in the *CloudTrail User Guide*.
    #
    # CloudTrail runs queries to populate the dashboard's widgets during a
    # manual or scheduled refresh. CloudTrail must be granted permissions to
    # run the `StartQuery` operation on your behalf. To provide permissions,
    # run the `PutResourcePolicy` operation to attach a resource-based
    # policy to each event data store. For more information, see [Example:
    # Allow CloudTrail to run queries to populate a
    # dashboard](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/security_iam_resource-based-policy-examples.html#security_iam_resource-based-policy-examples-eds-dashboard)
    # in the *CloudTrail User Guide*.
    json_operation update_dashboard, "UpdateDashboard", ::AWS::CloudTrail::UpdateDashboardRequest, ::AWS::CloudTrail::UpdateDashboardResponse,
      errors: [ConflictException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InsufficientEncryptionPolicyException, InvalidQueryStatementException, ResourceNotFoundException, ServiceQuotaExceededException, UnsupportedOperationException]

    # **Important:**
    #
    # CloudTrail Lake will no longer be open to new customers starting May
    # 31, 2026. If you would like to use CloudTrail Lake, sign up prior to
    # that date. Existing customers can continue to use the service as
    # normal. For more information, see [CloudTrail Lake availability
    # change](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-service-availability-change.html).
    #
    # Updates an event data store. The required `EventDataStore` value is an
    # ARN or the ID portion of the ARN. Other parameters are optional, but
    # at least one optional parameter must be specified, or CloudTrail
    # throws an error. `RetentionPeriod` is in days, and valid values are
    # integers between 7 and 3653 if the `BillingMode` is set to
    # `EXTENDABLE_RETENTION_PRICING`, or between 7 and 2557 if `BillingMode`
    # is set to `FIXED_RETENTION_PRICING`. By default,
    # `TerminationProtection` is enabled.
    #
    # For event data stores for CloudTrail events, `AdvancedEventSelectors`
    # includes or excludes management, data, or network activity events in
    # your event data store. For more information about
    # `AdvancedEventSelectors`, see
    # [AdvancedEventSelectors](https://docs.aws.amazon.com/awscloudtrail/latest/APIReference/API_AdvancedEventSelector.html).
    #
    # For event data stores for CloudTrail Insights events, Config
    # configuration items, Audit Manager evidence, or non-Amazon Web
    # Services events, `AdvancedEventSelectors` includes events of that type
    # in your event data store.
    json_operation update_event_data_store, "UpdateEventDataStore", ::AWS::CloudTrail::UpdateEventDataStoreRequest, ::AWS::CloudTrail::UpdateEventDataStoreResponse,
      errors: [CloudTrailAccessNotEnabledException, ConflictException, EventDataStoreAlreadyExistsException, EventDataStoreARNInvalidException, EventDataStoreHasOngoingImportException, EventDataStoreNotFoundException, InactiveEventDataStoreException, InsufficientDependencyServiceAccessPermissionException, InsufficientEncryptionPolicyException, InvalidEventSelectorsException, InvalidInsightSelectorsException, InvalidKmsKeyIdException, InvalidParameterException, KmsException, KmsKeyNotFoundException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, OrganizationNotInAllFeaturesModeException, OrganizationsNotInUseException, ThrottlingException, UnsupportedOperationException]

    # Updates trail settings that control what events you are logging, and
    # how to handle log files. Changes to a trail do not require stopping
    # the CloudTrail service. Use this action to designate an existing
    # bucket for log delivery. If the existing bucket has previously been a
    # target for CloudTrail log files, an IAM policy exists for the bucket.
    # `UpdateTrail` must be called from the Region in which the trail was
    # created; otherwise, an `InvalidHomeRegionException` is thrown.
    json_operation update_trail, "UpdateTrail", ::AWS::CloudTrail::UpdateTrailRequest, ::AWS::CloudTrail::UpdateTrailResponse,
      errors: [CloudTrailAccessNotEnabledException, CloudTrailARNInvalidException, CloudTrailInvalidClientTokenIdException, CloudWatchLogsDeliveryUnavailableException, ConflictException, InsufficientDependencyServiceAccessPermissionException, InsufficientEncryptionPolicyException, InsufficientS3BucketPolicyException, InsufficientSnsTopicPolicyException, InvalidCloudWatchLogsLogGroupArnException, InvalidCloudWatchLogsRoleArnException, InvalidEventSelectorsException, InvalidHomeRegionException, InvalidKmsKeyIdException, InvalidParameterCombinationException, InvalidParameterException, InvalidS3BucketNameException, InvalidS3PrefixException, InvalidSnsTopicNameException, InvalidTrailNameException, KmsException, KmsKeyDisabledException, KmsKeyNotFoundException, NoManagementAccountSLRExistsException, NotOrganizationMasterAccountException, OperationNotPermittedException, OrganizationNotInAllFeaturesModeException, OrganizationsNotInUseException, S3BucketDoesNotExistException, ThrottlingException, TrailNotFoundException, TrailNotProvidedException, UnsupportedOperationException]

    def get_query_results_pages(input : GetQueryResultsRequest) : ::Iterator(GetQueryResultsResponse)
      Paginators::GetQueryResults.new(self, input)
    end

    define_kwargs_overload(:get_query_results_pages, GetQueryResultsRequest, ::Iterator(GetQueryResultsResponse))

    def get_query_results_each_item(input : GetQueryResultsRequest) : ::Iterator(::Array(::Hash(::String, ::String)))
      get_query_results_pages(input).flat_map do |page|
        page.query_result_rows || ::Array(::Array(::Hash(::String, ::String))?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_query_results_each_item, GetQueryResultsRequest, ::Iterator(::Array(::Hash(::String, ::String))))

    def list_channels_pages(input : ListChannelsRequest) : ::Iterator(ListChannelsResponse)
      Paginators::ListChannels.new(self, input)
    end

    define_kwargs_overload(:list_channels_pages, ListChannelsRequest, ::Iterator(ListChannelsResponse))

    def list_channels_each_item(input : ListChannelsRequest) : ::Iterator(Channel)
      list_channels_pages(input).flat_map do |page|
        page.channels || ::Array(Channel?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channels_each_item, ListChannelsRequest, ::Iterator(Channel))

    def list_event_data_stores_pages(input : ListEventDataStoresRequest) : ::Iterator(ListEventDataStoresResponse)
      Paginators::ListEventDataStores.new(self, input)
    end

    define_kwargs_overload(:list_event_data_stores_pages, ListEventDataStoresRequest, ::Iterator(ListEventDataStoresResponse))

    def list_event_data_stores_each_item(input : ListEventDataStoresRequest) : ::Iterator(EventDataStore)
      list_event_data_stores_pages(input).flat_map do |page|
        page.event_data_stores || ::Array(EventDataStore?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_data_stores_each_item, ListEventDataStoresRequest, ::Iterator(EventDataStore))

    def list_import_failures_pages(input : ListImportFailuresRequest) : ::Iterator(ListImportFailuresResponse)
      Paginators::ListImportFailures.new(self, input)
    end

    define_kwargs_overload(:list_import_failures_pages, ListImportFailuresRequest, ::Iterator(ListImportFailuresResponse))

    def list_import_failures_each_item(input : ListImportFailuresRequest) : ::Iterator(ImportFailureListItem)
      list_import_failures_pages(input).flat_map do |page|
        page.failures || ::Array(ImportFailureListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_import_failures_each_item, ListImportFailuresRequest, ::Iterator(ImportFailureListItem))

    def list_imports_pages(input : ListImportsRequest) : ::Iterator(ListImportsResponse)
      Paginators::ListImports.new(self, input)
    end

    define_kwargs_overload(:list_imports_pages, ListImportsRequest, ::Iterator(ListImportsResponse))

    def list_imports_each_item(input : ListImportsRequest) : ::Iterator(ImportsListItem)
      list_imports_pages(input).flat_map do |page|
        page.imports || ::Array(ImportsListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_imports_each_item, ListImportsRequest, ::Iterator(ImportsListItem))

    def list_insights_data_pages(input : ListInsightsDataRequest) : ::Iterator(ListInsightsDataResponse)
      Paginators::ListInsightsData.new(self, input)
    end

    define_kwargs_overload(:list_insights_data_pages, ListInsightsDataRequest, ::Iterator(ListInsightsDataResponse))

    def list_insights_data_each_item(input : ListInsightsDataRequest) : ::Iterator(Event)
      list_insights_data_pages(input).flat_map do |page|
        page.events || ::Array(Event?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_insights_data_each_item, ListInsightsDataRequest, ::Iterator(Event))

    def list_insights_metric_data_pages(input : ListInsightsMetricDataRequest) : ::Iterator(ListInsightsMetricDataResponse)
      Paginators::ListInsightsMetricData.new(self, input)
    end

    define_kwargs_overload(:list_insights_metric_data_pages, ListInsightsMetricDataRequest, ::Iterator(ListInsightsMetricDataResponse))

    def list_public_keys_pages(input : ListPublicKeysRequest) : ::Iterator(ListPublicKeysResponse)
      Paginators::ListPublicKeys.new(self, input)
    end

    define_kwargs_overload(:list_public_keys_pages, ListPublicKeysRequest, ::Iterator(ListPublicKeysResponse))

    def list_public_keys_each_item(input : ListPublicKeysRequest) : ::Iterator(PublicKey)
      list_public_keys_pages(input).flat_map do |page|
        page.public_key_list || ::Array(PublicKey?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_public_keys_each_item, ListPublicKeysRequest, ::Iterator(PublicKey))

    def list_queries_pages(input : ListQueriesRequest) : ::Iterator(ListQueriesResponse)
      Paginators::ListQueries.new(self, input)
    end

    define_kwargs_overload(:list_queries_pages, ListQueriesRequest, ::Iterator(ListQueriesResponse))

    def list_queries_each_item(input : ListQueriesRequest) : ::Iterator(Query)
      list_queries_pages(input).flat_map do |page|
        page.queries || ::Array(Query?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queries_each_item, ListQueriesRequest, ::Iterator(Query))

    def list_tags_pages(input : ListTagsRequest) : ::Iterator(ListTagsResponse)
      Paginators::ListTags.new(self, input)
    end

    define_kwargs_overload(:list_tags_pages, ListTagsRequest, ::Iterator(ListTagsResponse))

    def list_tags_each_item(input : ListTagsRequest) : ::Iterator(ResourceTag)
      list_tags_pages(input).flat_map do |page|
        page.resource_tag_list || ::Array(ResourceTag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_each_item, ListTagsRequest, ::Iterator(ResourceTag))

    def list_trails_pages(input : ListTrailsRequest) : ::Iterator(ListTrailsResponse)
      Paginators::ListTrails.new(self, input)
    end

    define_kwargs_overload(:list_trails_pages, ListTrailsRequest, ::Iterator(ListTrailsResponse))

    def list_trails_each_item(input : ListTrailsRequest) : ::Iterator(TrailInfo)
      list_trails_pages(input).flat_map do |page|
        page.trails || ::Array(TrailInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trails_each_item, ListTrailsRequest, ::Iterator(TrailInfo))

    def lookup_events_pages(input : LookupEventsRequest) : ::Iterator(LookupEventsResponse)
      Paginators::LookupEvents.new(self, input)
    end

    define_kwargs_overload(:lookup_events_pages, LookupEventsRequest, ::Iterator(LookupEventsResponse))

    def lookup_events_each_item(input : LookupEventsRequest) : ::Iterator(Event)
      lookup_events_pages(input).flat_map do |page|
        page.events || ::Array(Event?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:lookup_events_each_item, LookupEventsRequest, ::Iterator(Event))
    OPERATIONS = {
      {name: :add_tags, input: AddTagsRequest, output: AddTagsResponse, kind: :request},
      {name: :cancel_query, input: CancelQueryRequest, output: CancelQueryResponse, kind: :request},
      {name: :create_channel, input: CreateChannelRequest, output: CreateChannelResponse, kind: :request},
      {name: :create_dashboard, input: CreateDashboardRequest, output: CreateDashboardResponse, kind: :request},
      {name: :create_event_data_store, input: CreateEventDataStoreRequest, output: CreateEventDataStoreResponse, kind: :request},
      {name: :create_trail, input: CreateTrailRequest, output: CreateTrailResponse, kind: :request},
      {name: :delete_channel, input: DeleteChannelRequest, output: DeleteChannelResponse, kind: :request},
      {name: :delete_dashboard, input: DeleteDashboardRequest, output: DeleteDashboardResponse, kind: :request},
      {name: :delete_event_data_store, input: DeleteEventDataStoreRequest, output: DeleteEventDataStoreResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_trail, input: DeleteTrailRequest, output: DeleteTrailResponse, kind: :request},
      {name: :deregister_organization_delegated_admin, input: DeregisterOrganizationDelegatedAdminRequest, output: DeregisterOrganizationDelegatedAdminResponse, kind: :request},
      {name: :describe_query, input: DescribeQueryRequest, output: DescribeQueryResponse, kind: :request},
      {name: :describe_trails, input: DescribeTrailsRequest, output: DescribeTrailsResponse, kind: :request},
      {name: :disable_federation, input: DisableFederationRequest, output: DisableFederationResponse, kind: :request},
      {name: :enable_federation, input: EnableFederationRequest, output: EnableFederationResponse, kind: :request},
      {name: :generate_query, input: GenerateQueryRequest, output: GenerateQueryResponse, kind: :request},
      {name: :get_channel, input: GetChannelRequest, output: GetChannelResponse, kind: :request},
      {name: :get_dashboard, input: GetDashboardRequest, output: GetDashboardResponse, kind: :request},
      {name: :get_event_configuration, input: GetEventConfigurationRequest, output: GetEventConfigurationResponse, kind: :request},
      {name: :get_event_data_store, input: GetEventDataStoreRequest, output: GetEventDataStoreResponse, kind: :request},
      {name: :get_event_selectors, input: GetEventSelectorsRequest, output: GetEventSelectorsResponse, kind: :request},
      {name: :get_import, input: GetImportRequest, output: GetImportResponse, kind: :request},
      {name: :get_insight_selectors, input: GetInsightSelectorsRequest, output: GetInsightSelectorsResponse, kind: :request},
      {name: :get_query_results, input: GetQueryResultsRequest, output: GetQueryResultsResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_trail, input: GetTrailRequest, output: GetTrailResponse, kind: :request},
      {name: :get_trail_status, input: GetTrailStatusRequest, output: GetTrailStatusResponse, kind: :request},
      {name: :list_channels, input: ListChannelsRequest, output: ListChannelsResponse, kind: :request},
      {name: :list_dashboards, input: ListDashboardsRequest, output: ListDashboardsResponse, kind: :request},
      {name: :list_event_data_stores, input: ListEventDataStoresRequest, output: ListEventDataStoresResponse, kind: :request},
      {name: :list_import_failures, input: ListImportFailuresRequest, output: ListImportFailuresResponse, kind: :request},
      {name: :list_imports, input: ListImportsRequest, output: ListImportsResponse, kind: :request},
      {name: :list_insights_data, input: ListInsightsDataRequest, output: ListInsightsDataResponse, kind: :request},
      {name: :list_insights_metric_data, input: ListInsightsMetricDataRequest, output: ListInsightsMetricDataResponse, kind: :request},
      {name: :list_public_keys, input: ListPublicKeysRequest, output: ListPublicKeysResponse, kind: :request},
      {name: :list_queries, input: ListQueriesRequest, output: ListQueriesResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :list_trails, input: ListTrailsRequest, output: ListTrailsResponse, kind: :request},
      {name: :lookup_events, input: LookupEventsRequest, output: LookupEventsResponse, kind: :request},
      {name: :put_event_configuration, input: PutEventConfigurationRequest, output: PutEventConfigurationResponse, kind: :request},
      {name: :put_event_selectors, input: PutEventSelectorsRequest, output: PutEventSelectorsResponse, kind: :request},
      {name: :put_insight_selectors, input: PutInsightSelectorsRequest, output: PutInsightSelectorsResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :register_organization_delegated_admin, input: RegisterOrganizationDelegatedAdminRequest, output: RegisterOrganizationDelegatedAdminResponse, kind: :request},
      {name: :remove_tags, input: RemoveTagsRequest, output: RemoveTagsResponse, kind: :request},
      {name: :restore_event_data_store, input: RestoreEventDataStoreRequest, output: RestoreEventDataStoreResponse, kind: :request},
      {name: :search_sample_queries, input: SearchSampleQueriesRequest, output: SearchSampleQueriesResponse, kind: :request},
      {name: :start_dashboard_refresh, input: StartDashboardRefreshRequest, output: StartDashboardRefreshResponse, kind: :request},
      {name: :start_event_data_store_ingestion, input: StartEventDataStoreIngestionRequest, output: StartEventDataStoreIngestionResponse, kind: :request},
      {name: :start_import, input: StartImportRequest, output: StartImportResponse, kind: :request},
      {name: :start_logging, input: StartLoggingRequest, output: StartLoggingResponse, kind: :request},
      {name: :start_query, input: StartQueryRequest, output: StartQueryResponse, kind: :request},
      {name: :stop_event_data_store_ingestion, input: StopEventDataStoreIngestionRequest, output: StopEventDataStoreIngestionResponse, kind: :request},
      {name: :stop_import, input: StopImportRequest, output: StopImportResponse, kind: :request},
      {name: :stop_logging, input: StopLoggingRequest, output: StopLoggingResponse, kind: :request},
      {name: :update_channel, input: UpdateChannelRequest, output: UpdateChannelResponse, kind: :request},
      {name: :update_dashboard, input: UpdateDashboardRequest, output: UpdateDashboardResponse, kind: :request},
      {name: :update_event_data_store, input: UpdateEventDataStoreRequest, output: UpdateEventDataStoreResponse, kind: :request},
      {name: :update_trail, input: UpdateTrailRequest, output: UpdateTrailResponse, kind: :request},
    }
  end
end
