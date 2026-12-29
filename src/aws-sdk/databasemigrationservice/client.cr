require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DatabaseMigrationService
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonDMSv20160101", "dms", "1.1", config, sdk_id: "Database Migration Service")
    end

    # Adds metadata tags to an DMS resource, including replication instance,
    # endpoint, subnet group, and migration task. These tags can also be
    # used with cost allocation reporting to track cost associated with DMS
    # resources, or used in a Condition statement in an IAM policy for DMS.
    # For more information, see
    # [`Tag`](https://docs.aws.amazon.com/dms/latest/APIReference/API_Tag.html)
    # data type description.
    json_operation add_tags_to_resource, "AddTagsToResource", ::AWS::DatabaseMigrationService::AddTagsToResourceMessage, ::AWS::DatabaseMigrationService::AddTagsToResourceResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Applies a pending maintenance action to a resource (for example, to a
    # replication instance).
    json_operation apply_pending_maintenance_action, "ApplyPendingMaintenanceAction", ::AWS::DatabaseMigrationService::ApplyPendingMaintenanceActionMessage, ::AWS::DatabaseMigrationService::ApplyPendingMaintenanceActionResponse,
      errors: [ResourceNotFoundFault]

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Starts the analysis of up to 20 source databases to recommend target
    # engines for each source database. This is a batch version of
    # [StartRecommendations](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartRecommendations.html).
    #
    # The result of analysis of each source database is reported
    # individually in the response. Because the batch request can result in
    # a combination of successful and unsuccessful actions, you should check
    # for batch errors even when the call returns an HTTP status code of
    # `200`.
    json_operation batch_start_recommendations, "BatchStartRecommendations", ::AWS::DatabaseMigrationService::BatchStartRecommendationsRequest, ::AWS::DatabaseMigrationService::BatchStartRecommendationsResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Cancels a single metadata model conversion operation that was started
    # with `StartMetadataModelConversion`.
    #
    # **Required permissions:** `dms:CancelMetadataModelConversion`. For
    # more information, see [Actions, resources, and condition keys for
    # Database Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation cancel_metadata_model_conversion, "CancelMetadataModelConversion", ::AWS::DatabaseMigrationService::CancelMetadataModelConversionMessage, ::AWS::DatabaseMigrationService::CancelMetadataModelConversionResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Cancels a single metadata model creation operation that was started
    # with `StartMetadataModelCreation`.
    #
    # **Required permissions:** `dms:CancelMetadataModelCreation`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation cancel_metadata_model_creation, "CancelMetadataModelCreation", ::AWS::DatabaseMigrationService::CancelMetadataModelCreationMessage, ::AWS::DatabaseMigrationService::CancelMetadataModelCreationResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Cancels a single premigration assessment run.
    #
    # This operation prevents any individual assessments from running if
    # they haven't started running. It also attempts to cancel any
    # individual assessments that are currently running.
    json_operation cancel_replication_task_assessment_run, "CancelReplicationTaskAssessmentRun", ::AWS::DatabaseMigrationService::CancelReplicationTaskAssessmentRunMessage, ::AWS::DatabaseMigrationService::CancelReplicationTaskAssessmentRunResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Creates a data migration using the provided settings.
    json_operation create_data_migration, "CreateDataMigration", ::AWS::DatabaseMigrationService::CreateDataMigrationMessage, ::AWS::DatabaseMigrationService::CreateDataMigrationResponse,
      errors: [FailedDependencyFault, InvalidOperationFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault],
      traits: {response_contains_sensitive: true}

    # Creates a data provider using the provided settings. A data provider
    # stores a data store type and location information about your database.
    #
    # **Required permissions:** `dms:CreateDataProvider`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation create_data_provider, "CreateDataProvider", ::AWS::DatabaseMigrationService::CreateDataProviderMessage, ::AWS::DatabaseMigrationService::CreateDataProviderResponse,
      errors: [AccessDeniedFault, FailedDependencyFault, ResourceAlreadyExistsFault, ResourceQuotaExceededFault]

    # Creates an endpoint using the provided settings.
    #
    # **Note:**
    #
    # For a MySQL source or target endpoint, don't explicitly specify the
    # database using the `DatabaseName` request parameter on the
    # `CreateEndpoint` API call. Specifying `DatabaseName` when you create a
    # MySQL endpoint replicates all the task tables to this single database.
    # For MySQL endpoints, you specify the database only when you specify
    # the schema in the table-mapping rules of the DMS task.
    json_operation create_endpoint, "CreateEndpoint", ::AWS::DatabaseMigrationService::CreateEndpointMessage, ::AWS::DatabaseMigrationService::CreateEndpointResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault, S3AccessDeniedFault],
      traits: {response_contains_sensitive: true}

    # Creates an DMS event notification subscription.
    #
    # You can specify the type of source (`SourceType`) you want to be
    # notified of, provide a list of DMS source IDs (`SourceIds`) that
    # triggers the events, and provide a list of event categories
    # (`EventCategories`) for events you want to be notified of. If you
    # specify both the `SourceType` and `SourceIds`, such as `SourceType =
    # replication-instance` and `SourceIdentifier = my-replinstance`, you
    # will be notified of all the replication instance events for the
    # specified source. If you specify a `SourceType` but don't specify a
    # `SourceIdentifier`, you receive notice of the events for that source
    # type for all your DMS sources. If you don't specify either
    # `SourceType` nor `SourceIdentifier`, you will be notified of events
    # generated from all DMS sources belonging to your customer account.
    #
    # For more information about DMS events, see [Working with Events and
    # Notifications](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Events.html)
    # in the *Database Migration Service User Guide.*
    json_operation create_event_subscription, "CreateEventSubscription", ::AWS::DatabaseMigrationService::CreateEventSubscriptionMessage, ::AWS::DatabaseMigrationService::CreateEventSubscriptionResponse,
      errors: [KMSAccessDeniedFault, KMSDisabledFault, KMSInvalidStateFault, KMSNotFoundFault, KMSThrottlingFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault, SNSInvalidTopicFault, SNSNoAuthorizationFault]

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Creates a Fleet Advisor collector using the specified parameters.
    json_operation create_fleet_advisor_collector, "CreateFleetAdvisorCollector", ::AWS::DatabaseMigrationService::CreateFleetAdvisorCollectorRequest, ::AWS::DatabaseMigrationService::CreateFleetAdvisorCollectorResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceQuotaExceededFault, S3AccessDeniedFault, S3ResourceNotFoundFault]

    # Creates the instance profile using the specified parameters.
    #
    # **Required permissions:** `dms:CreateInstanceProfile`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation create_instance_profile, "CreateInstanceProfile", ::AWS::DatabaseMigrationService::CreateInstanceProfileMessage, ::AWS::DatabaseMigrationService::CreateInstanceProfileResponse,
      errors: [AccessDeniedFault, FailedDependencyFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault, S3AccessDeniedFault, S3ResourceNotFoundFault]

    # Creates the migration project using the specified parameters.
    #
    # You can run this action only after you create an instance profile and
    # data providers using
    # [CreateInstanceProfile](https://docs.aws.amazon.com/dms/latest/APIReference/API_CreateInstanceProfile.html)
    # and
    # [CreateDataProvider](https://docs.aws.amazon.com/dms/latest/APIReference/API_CreateDataProvider.html).
    #
    # **Required permissions:** `dms:CreateMigrationProject`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation create_migration_project, "CreateMigrationProject", ::AWS::DatabaseMigrationService::CreateMigrationProjectMessage, ::AWS::DatabaseMigrationService::CreateMigrationProjectResponse,
      errors: [AccessDeniedFault, FailedDependencyFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault, S3AccessDeniedFault, S3ResourceNotFoundFault]

    # Creates a configuration that you can later provide to configure and
    # start an DMS Serverless replication. You can also provide options to
    # validate the configuration inputs before you start the replication.
    json_operation create_replication_config, "CreateReplicationConfig", ::AWS::DatabaseMigrationService::CreateReplicationConfigMessage, ::AWS::DatabaseMigrationService::CreateReplicationConfigResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, InvalidSubnet, KMSKeyNotAccessibleFault, ReplicationSubnetGroupDoesNotCoverEnoughAZs, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault]

    # Creates the replication instance using the specified parameters.
    #
    # DMS requires that your account have certain roles with appropriate
    # permissions before you can create a replication instance. For
    # information on the required roles, see [Creating the IAM Roles to Use
    # With the CLI and DMS
    # API](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#CHAP_Security.APIRole).
    # For information on the required permissions, see [IAM Permissions
    # Needed to Use
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#CHAP_Security.IAMPermissions).
    #
    # **Note:**
    #
    # If you don't specify a version when creating a replication instance,
    # DMS will create the instance using the default engine version. For
    # information about the default engine version, see [Release
    # Notes](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_ReleaseNotes.html).
    json_operation create_replication_instance, "CreateReplicationInstance", ::AWS::DatabaseMigrationService::CreateReplicationInstanceMessage, ::AWS::DatabaseMigrationService::CreateReplicationInstanceResponse,
      errors: [AccessDeniedFault, InsufficientResourceCapacityFault, InvalidResourceStateFault, InvalidSubnet, KMSKeyNotAccessibleFault, ReplicationSubnetGroupDoesNotCoverEnoughAZs, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault, StorageQuotaExceededFault]

    # Creates a replication subnet group given a list of the subnet IDs in a
    # VPC.
    #
    # The VPC needs to have at least one subnet in at least two availability
    # zones in the Amazon Web Services Region, otherwise the service will
    # throw a `ReplicationSubnetGroupDoesNotCoverEnoughAZs` exception.
    #
    # If a replication subnet group exists in your Amazon Web Services
    # account, the CreateReplicationSubnetGroup action returns the following
    # error message: The Replication Subnet Group already exists. In this
    # case, delete the existing replication subnet group. To do so, use the
    # [DeleteReplicationSubnetGroup](https://docs.aws.amazon.com/en_us/dms/latest/APIReference/API_DeleteReplicationSubnetGroup.html)
    # action. Optionally, choose Subnet groups in the DMS console, then
    # choose your subnet group. Next, choose Delete from Actions.
    json_operation create_replication_subnet_group, "CreateReplicationSubnetGroup", ::AWS::DatabaseMigrationService::CreateReplicationSubnetGroupMessage, ::AWS::DatabaseMigrationService::CreateReplicationSubnetGroupResponse,
      errors: [AccessDeniedFault, InvalidSubnet, ReplicationSubnetGroupDoesNotCoverEnoughAZs, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault]

    # Creates a replication task using the specified parameters.
    json_operation create_replication_task, "CreateReplicationTask", ::AWS::DatabaseMigrationService::CreateReplicationTaskMessage, ::AWS::DatabaseMigrationService::CreateReplicationTaskResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault]

    # Deletes the specified certificate.
    json_operation delete_certificate, "DeleteCertificate", ::AWS::DatabaseMigrationService::DeleteCertificateMessage, ::AWS::DatabaseMigrationService::DeleteCertificateResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Deletes the connection between a replication instance and an endpoint.
    json_operation delete_connection, "DeleteConnection", ::AWS::DatabaseMigrationService::DeleteConnectionMessage, ::AWS::DatabaseMigrationService::DeleteConnectionResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Deletes the specified data migration.
    json_operation delete_data_migration, "DeleteDataMigration", ::AWS::DatabaseMigrationService::DeleteDataMigrationMessage, ::AWS::DatabaseMigrationService::DeleteDataMigrationResponse,
      errors: [FailedDependencyFault, InvalidResourceStateFault, ResourceNotFoundFault],
      traits: {response_contains_sensitive: true}

    # Deletes the specified data provider.
    #
    # **Required permissions:** `dms:DeleteDataProvider`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    #
    # **Note:**
    #
    # All migration projects associated with the data provider must be
    # deleted or modified before you can delete the data provider.
    json_operation delete_data_provider, "DeleteDataProvider", ::AWS::DatabaseMigrationService::DeleteDataProviderMessage, ::AWS::DatabaseMigrationService::DeleteDataProviderResponse,
      errors: [AccessDeniedFault, FailedDependencyFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Deletes the specified endpoint.
    #
    # **Note:**
    #
    # All tasks associated with the endpoint must be deleted before you can
    # delete the endpoint.
    json_operation delete_endpoint, "DeleteEndpoint", ::AWS::DatabaseMigrationService::DeleteEndpointMessage, ::AWS::DatabaseMigrationService::DeleteEndpointResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault],
      traits: {response_contains_sensitive: true}

    # Deletes an DMS event subscription.
    json_operation delete_event_subscription, "DeleteEventSubscription", ::AWS::DatabaseMigrationService::DeleteEventSubscriptionMessage, ::AWS::DatabaseMigrationService::DeleteEventSubscriptionResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Deletes the specified Fleet Advisor collector.
    json_operation delete_fleet_advisor_collector, "DeleteFleetAdvisorCollector", ::AWS::DatabaseMigrationService::DeleteCollectorRequest, nil, return_type: Nil,
      errors: [AccessDeniedFault, CollectorNotFoundFault, InvalidResourceStateFault]

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Deletes the specified Fleet Advisor collector databases.
    json_operation delete_fleet_advisor_databases, "DeleteFleetAdvisorDatabases", ::AWS::DatabaseMigrationService::DeleteFleetAdvisorDatabasesRequest, ::AWS::DatabaseMigrationService::DeleteFleetAdvisorDatabasesResponse,
      errors: [AccessDeniedFault, InvalidOperationFault, ResourceNotFoundFault]

    # Deletes the specified instance profile.
    #
    # **Required permissions:** `dms:DeleteInstanceProfile`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    #
    # **Note:**
    #
    # All migration projects associated with the instance profile must be
    # deleted or modified before you can delete the instance profile.
    json_operation delete_instance_profile, "DeleteInstanceProfile", ::AWS::DatabaseMigrationService::DeleteInstanceProfileMessage, ::AWS::DatabaseMigrationService::DeleteInstanceProfileResponse,
      errors: [AccessDeniedFault, FailedDependencyFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Deletes the specified migration project.
    #
    # **Required permissions:** `dms:DeleteMigrationProject`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    #
    # **Note:**
    #
    # The migration project must be closed before you can delete it.
    json_operation delete_migration_project, "DeleteMigrationProject", ::AWS::DatabaseMigrationService::DeleteMigrationProjectMessage, ::AWS::DatabaseMigrationService::DeleteMigrationProjectResponse,
      errors: [AccessDeniedFault, FailedDependencyFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Deletes an DMS Serverless replication configuration. This effectively
    # deprovisions any and all replications that use this configuration. You
    # can't delete the configuration for an DMS Serverless replication that
    # is ongoing. You can delete the configuration when the replication is
    # in a non-RUNNING and non-STARTING state.
    json_operation delete_replication_config, "DeleteReplicationConfig", ::AWS::DatabaseMigrationService::DeleteReplicationConfigMessage, ::AWS::DatabaseMigrationService::DeleteReplicationConfigResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Deletes the specified replication instance.
    #
    # **Note:**
    #
    # You must delete any migration tasks that are associated with the
    # replication instance before you can delete it.
    json_operation delete_replication_instance, "DeleteReplicationInstance", ::AWS::DatabaseMigrationService::DeleteReplicationInstanceMessage, ::AWS::DatabaseMigrationService::DeleteReplicationInstanceResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Deletes a subnet group.
    json_operation delete_replication_subnet_group, "DeleteReplicationSubnetGroup", ::AWS::DatabaseMigrationService::DeleteReplicationSubnetGroupMessage, ::AWS::DatabaseMigrationService::DeleteReplicationSubnetGroupResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Deletes the specified replication task.
    json_operation delete_replication_task, "DeleteReplicationTask", ::AWS::DatabaseMigrationService::DeleteReplicationTaskMessage, ::AWS::DatabaseMigrationService::DeleteReplicationTaskResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Deletes the record of a single premigration assessment run.
    #
    # This operation removes all metadata that DMS maintains about this
    # assessment run. However, the operation leaves untouched all
    # information about this assessment run that is stored in your Amazon S3
    # bucket.
    json_operation delete_replication_task_assessment_run, "DeleteReplicationTaskAssessmentRun", ::AWS::DatabaseMigrationService::DeleteReplicationTaskAssessmentRunMessage, ::AWS::DatabaseMigrationService::DeleteReplicationTaskAssessmentRunResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Lists all of the DMS attributes for a customer account. These
    # attributes include DMS quotas for the account and a unique account
    # identifier in a particular DMS region. DMS quotas include a list of
    # resource quotas supported by the account, such as the number of
    # replication instances allowed. The description for each resource
    # quota, includes the quota name, current usage toward that quota, and
    # the quota's maximum value. DMS uses the unique account identifier to
    # name each artifact used by DMS in the given region.
    #
    # This command does not take any parameters.
    json_operation describe_account_attributes, "DescribeAccountAttributes", ::AWS::DatabaseMigrationService::DescribeAccountAttributesMessage, ::AWS::DatabaseMigrationService::DescribeAccountAttributesResponse

    # Provides a list of individual assessments that you can specify for a
    # new premigration assessment run, given one or more parameters.
    #
    # If you specify an existing migration task, this operation provides the
    # default individual assessments you can specify for that task.
    # Otherwise, the specified parameters model elements of a possible
    # migration task on which to base a premigration assessment run.
    #
    # To use these migration task modeling parameters, you must specify an
    # existing replication instance, a source database engine, a target
    # database engine, and a migration type. This combination of parameters
    # potentially limits the default individual assessments available for an
    # assessment run created for a corresponding migration task.
    #
    # If you specify no parameters, this operation provides a list of all
    # possible individual assessments that you can specify for an assessment
    # run. If you specify any one of the task modeling parameters, you must
    # specify all of them or the operation cannot provide a list of
    # individual assessments. The only parameter that you can specify alone
    # is for an existing migration task. The specified task definition then
    # determines the default list of individual assessments that you can
    # specify in an assessment run for the task.
    json_operation describe_applicable_individual_assessments, "DescribeApplicableIndividualAssessments", ::AWS::DatabaseMigrationService::DescribeApplicableIndividualAssessmentsMessage, ::AWS::DatabaseMigrationService::DescribeApplicableIndividualAssessmentsResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Provides a description of the certificate.
    json_operation describe_certificates, "DescribeCertificates", ::AWS::DatabaseMigrationService::DescribeCertificatesMessage, ::AWS::DatabaseMigrationService::DescribeCertificatesResponse,
      errors: [ResourceNotFoundFault]

    # Describes the status of the connections that have been made between
    # the replication instance and an endpoint. Connections are created when
    # you test an endpoint.
    json_operation describe_connections, "DescribeConnections", ::AWS::DatabaseMigrationService::DescribeConnectionsMessage, ::AWS::DatabaseMigrationService::DescribeConnectionsResponse,
      errors: [ResourceNotFoundFault]

    # Returns configuration parameters for a schema conversion project.
    #
    # **Required permissions:** `dms:DescribeConversionConfiguration`. For
    # more information, see [Actions, resources, and condition keys for
    # Database Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_conversion_configuration, "DescribeConversionConfiguration", ::AWS::DatabaseMigrationService::DescribeConversionConfigurationMessage, ::AWS::DatabaseMigrationService::DescribeConversionConfigurationResponse,
      errors: [ResourceNotFoundFault]

    # Returns information about data migrations.
    json_operation describe_data_migrations, "DescribeDataMigrations", ::AWS::DatabaseMigrationService::DescribeDataMigrationsMessage, ::AWS::DatabaseMigrationService::DescribeDataMigrationsResponse,
      errors: [FailedDependencyFault, InvalidResourceStateFault, ResourceNotFoundFault],
      traits: {response_contains_sensitive: true}

    # Returns a paginated list of data providers for your account in the
    # current region.
    #
    # **Required permissions:** `dms:ListDataProviders`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_data_providers, "DescribeDataProviders", ::AWS::DatabaseMigrationService::DescribeDataProvidersMessage, ::AWS::DatabaseMigrationService::DescribeDataProvidersResponse,
      errors: [AccessDeniedFault, FailedDependencyFault, ResourceNotFoundFault]

    # Returns information about the endpoints for your account in the
    # current region.
    json_operation describe_endpoints, "DescribeEndpoints", ::AWS::DatabaseMigrationService::DescribeEndpointsMessage, ::AWS::DatabaseMigrationService::DescribeEndpointsResponse,
      errors: [ResourceNotFoundFault],
      traits: {response_contains_sensitive: true}

    # Returns information about the possible endpoint settings available
    # when you create an endpoint for a specific database engine.
    json_operation describe_endpoint_settings, "DescribeEndpointSettings", ::AWS::DatabaseMigrationService::DescribeEndpointSettingsMessage, ::AWS::DatabaseMigrationService::DescribeEndpointSettingsResponse

    # Returns information about the type of endpoints available.
    json_operation describe_endpoint_types, "DescribeEndpointTypes", ::AWS::DatabaseMigrationService::DescribeEndpointTypesMessage, ::AWS::DatabaseMigrationService::DescribeEndpointTypesResponse

    # Returns information about the replication instance versions used in
    # the project.
    json_operation describe_engine_versions, "DescribeEngineVersions", ::AWS::DatabaseMigrationService::DescribeEngineVersionsMessage, ::AWS::DatabaseMigrationService::DescribeEngineVersionsResponse

    # Lists categories for all event source types, or, if specified, for a
    # specified source type. You can see a list of the event categories and
    # source types in [Working with Events and
    # Notifications](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Events.html)
    # in the *Database Migration Service User Guide.*
    json_operation describe_event_categories, "DescribeEventCategories", ::AWS::DatabaseMigrationService::DescribeEventCategoriesMessage, ::AWS::DatabaseMigrationService::DescribeEventCategoriesResponse

    # Lists events for a given source identifier and source type. You can
    # also specify a start and end time. For more information on DMS events,
    # see [Working with Events and
    # Notifications](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Events.html)
    # in the *Database Migration Service User Guide.*
    json_operation describe_events, "DescribeEvents", ::AWS::DatabaseMigrationService::DescribeEventsMessage, ::AWS::DatabaseMigrationService::DescribeEventsResponse

    # Lists all the event subscriptions for a customer account. The
    # description of a subscription includes `SubscriptionName`,
    # `SNSTopicARN`, `CustomerID`, `SourceType`, `SourceID`, `CreationTime`,
    # and `Status`.
    #
    # If you specify `SubscriptionName`, this action lists the description
    # for that subscription.
    json_operation describe_event_subscriptions, "DescribeEventSubscriptions", ::AWS::DatabaseMigrationService::DescribeEventSubscriptionsMessage, ::AWS::DatabaseMigrationService::DescribeEventSubscriptionsResponse,
      errors: [ResourceNotFoundFault]

    # Returns a paginated list of extension pack installation requests for a
    # migration project, initiated by
    # [StartExtensionPackAssociation](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartExtensionPackAssociation.html).
    #
    # **Required permissions:** `dms:ListExtensionPacks`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_extension_pack_associations, "DescribeExtensionPackAssociations", ::AWS::DatabaseMigrationService::DescribeExtensionPackAssociationsMessage, ::AWS::DatabaseMigrationService::DescribeExtensionPackAssociationsResponse

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Returns a list of the Fleet Advisor collectors in your account.
    json_operation describe_fleet_advisor_collectors, "DescribeFleetAdvisorCollectors", ::AWS::DatabaseMigrationService::DescribeFleetAdvisorCollectorsRequest, ::AWS::DatabaseMigrationService::DescribeFleetAdvisorCollectorsResponse,
      errors: [InvalidResourceStateFault]

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Returns a list of Fleet Advisor databases in your account.
    json_operation describe_fleet_advisor_databases, "DescribeFleetAdvisorDatabases", ::AWS::DatabaseMigrationService::DescribeFleetAdvisorDatabasesRequest, ::AWS::DatabaseMigrationService::DescribeFleetAdvisorDatabasesResponse,
      errors: [InvalidResourceStateFault]

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Provides descriptions of large-scale assessment (LSA) analyses
    # produced by your Fleet Advisor collectors.
    json_operation describe_fleet_advisor_lsa_analysis, "DescribeFleetAdvisorLsaAnalysis", ::AWS::DatabaseMigrationService::DescribeFleetAdvisorLsaAnalysisRequest, ::AWS::DatabaseMigrationService::DescribeFleetAdvisorLsaAnalysisResponse,
      errors: [InvalidResourceStateFault]

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Provides descriptions of the schemas discovered by your Fleet Advisor
    # collectors.
    json_operation describe_fleet_advisor_schema_object_summary, "DescribeFleetAdvisorSchemaObjectSummary", ::AWS::DatabaseMigrationService::DescribeFleetAdvisorSchemaObjectSummaryRequest, ::AWS::DatabaseMigrationService::DescribeFleetAdvisorSchemaObjectSummaryResponse,
      errors: [InvalidResourceStateFault]

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Returns a list of schemas detected by Fleet Advisor Collectors in your
    # account.
    json_operation describe_fleet_advisor_schemas, "DescribeFleetAdvisorSchemas", ::AWS::DatabaseMigrationService::DescribeFleetAdvisorSchemasRequest, ::AWS::DatabaseMigrationService::DescribeFleetAdvisorSchemasResponse,
      errors: [InvalidResourceStateFault]

    # Returns a paginated list of instance profiles for your account in the
    # current region.
    #
    # **Required permissions:** `dms:ListInstanceProfiles`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_instance_profiles, "DescribeInstanceProfiles", ::AWS::DatabaseMigrationService::DescribeInstanceProfilesMessage, ::AWS::DatabaseMigrationService::DescribeInstanceProfilesResponse,
      errors: [AccessDeniedFault, FailedDependencyFault, ResourceNotFoundFault]

    # Gets detailed information about the specified metadata model,
    # including its definition and corresponding converted objects in the
    # target database if applicable.
    #
    # **Required permissions:** `dms:DescribeMetadataModel`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_metadata_model, "DescribeMetadataModel", ::AWS::DatabaseMigrationService::DescribeMetadataModelMessage, ::AWS::DatabaseMigrationService::DescribeMetadataModelResponse,
      errors: [AccessDeniedFault, ResourceNotFoundFault]

    # Returns a paginated list of metadata model assessment requests for a
    # migration project, initiated by
    # [StartMetadataModelAssessment](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelAssessment.html).
    #
    # **Required permissions:** `dms:ListMetadataModelAssessments`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_metadata_model_assessments, "DescribeMetadataModelAssessments", ::AWS::DatabaseMigrationService::DescribeMetadataModelAssessmentsMessage, ::AWS::DatabaseMigrationService::DescribeMetadataModelAssessmentsResponse,
      errors: [ResourceNotFoundFault]

    # Gets a list of child metadata models for the specified metadata model
    # in the database hierarchy.
    #
    # **Required permissions:** `dms:DescribeMetadataModelChildren`. For
    # more information, see [Actions, resources, and condition keys for
    # Database Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_metadata_model_children, "DescribeMetadataModelChildren", ::AWS::DatabaseMigrationService::DescribeMetadataModelChildrenMessage, ::AWS::DatabaseMigrationService::DescribeMetadataModelChildrenResponse,
      errors: [AccessDeniedFault, ResourceNotFoundFault]

    # Returns a paginated list of metadata model conversion requests for a
    # migration project, initiated by
    # [StartMetadataModelConversion](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelConversion.html).
    #
    # To cancel a queued or in-progress request, call
    # [CancelMetadataModelConversion](https://docs.aws.amazon.com/dms/latest/APIReference/API_CancelMetadataModelConversion.html).
    #
    # **Required permissions:** `dms:ListMetadataModelConversions`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_metadata_model_conversions, "DescribeMetadataModelConversions", ::AWS::DatabaseMigrationService::DescribeMetadataModelConversionsMessage, ::AWS::DatabaseMigrationService::DescribeMetadataModelConversionsResponse,
      errors: [ResourceNotFoundFault]

    # Returns a paginated list of metadata model creation requests for a
    # migration project, initiated by
    # [StartMetadataModelCreation](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelCreation.html).
    #
    # To cancel a queued or in-progress request, call
    # [CancelMetadataModelCreation](https://docs.aws.amazon.com/dms/latest/APIReference/API_CancelMetadataModelCreation.html).
    #
    # **Required permissions:** `dms:DescribeMetadataModelCreations`. For
    # more information, see [Actions, resources, and condition keys for
    # Database Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_metadata_model_creations, "DescribeMetadataModelCreations", ::AWS::DatabaseMigrationService::DescribeMetadataModelCreationsMessage, ::AWS::DatabaseMigrationService::DescribeMetadataModelCreationsResponse,
      errors: [AccessDeniedFault, ResourceNotFoundFault]

    # Returns a paginated list of metadata model export requests for a
    # migration project, initiated by
    # [StartMetadataModelExportAsScript](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelExportAsScript.html).
    #
    # **Required permissions:** `dms:ListMetadataModelExports`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_metadata_model_exports_as_script, "DescribeMetadataModelExportsAsScript", ::AWS::DatabaseMigrationService::DescribeMetadataModelExportsAsScriptMessage, ::AWS::DatabaseMigrationService::DescribeMetadataModelExportsAsScriptResponse,
      errors: [ResourceNotFoundFault]

    # Returns a paginated list of metadata model export requests for a
    # migration project, initiated by
    # [StartMetadataModelExportToTarget](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelExportToTarget.html).
    #
    # **Required permissions:** `dms:ListMetadataModelExports`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_metadata_model_exports_to_target, "DescribeMetadataModelExportsToTarget", ::AWS::DatabaseMigrationService::DescribeMetadataModelExportsToTargetMessage, ::AWS::DatabaseMigrationService::DescribeMetadataModelExportsToTargetResponse,
      errors: [ResourceNotFoundFault]

    # Returns a paginated list of metadata model import requests for a
    # migration project, initiated by
    # [StartMetadataModelImport](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelImport.html).
    #
    # **Required permissions:** `dms:DescribeMetadataModelImports`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_metadata_model_imports, "DescribeMetadataModelImports", ::AWS::DatabaseMigrationService::DescribeMetadataModelImportsMessage, ::AWS::DatabaseMigrationService::DescribeMetadataModelImportsResponse,
      errors: [ResourceNotFoundFault]

    # Returns a paginated list of migration projects for your account in the
    # current region.
    #
    # **Required permissions:** `dms:ListMigrationProjects`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation describe_migration_projects, "DescribeMigrationProjects", ::AWS::DatabaseMigrationService::DescribeMigrationProjectsMessage, ::AWS::DatabaseMigrationService::DescribeMigrationProjectsResponse,
      errors: [AccessDeniedFault, FailedDependencyFault, ResourceNotFoundFault]

    # Returns information about the replication instance types that can be
    # created in the specified region.
    json_operation describe_orderable_replication_instances, "DescribeOrderableReplicationInstances", ::AWS::DatabaseMigrationService::DescribeOrderableReplicationInstancesMessage, ::AWS::DatabaseMigrationService::DescribeOrderableReplicationInstancesResponse

    # Returns a list of upcoming maintenance events for replication
    # instances in your account in the current Region.
    json_operation describe_pending_maintenance_actions, "DescribePendingMaintenanceActions", ::AWS::DatabaseMigrationService::DescribePendingMaintenanceActionsMessage, ::AWS::DatabaseMigrationService::DescribePendingMaintenanceActionsResponse,
      errors: [ResourceNotFoundFault]

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Returns a paginated list of limitations for recommendations of target
    # Amazon Web Services engines.
    json_operation describe_recommendation_limitations, "DescribeRecommendationLimitations", ::AWS::DatabaseMigrationService::DescribeRecommendationLimitationsRequest, ::AWS::DatabaseMigrationService::DescribeRecommendationLimitationsResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault]

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Returns a paginated list of target engine recommendations for your
    # source databases.
    json_operation describe_recommendations, "DescribeRecommendations", ::AWS::DatabaseMigrationService::DescribeRecommendationsRequest, ::AWS::DatabaseMigrationService::DescribeRecommendationsResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault]

    # Returns the status of the RefreshSchemas operation.
    json_operation describe_refresh_schemas_status, "DescribeRefreshSchemasStatus", ::AWS::DatabaseMigrationService::DescribeRefreshSchemasStatusMessage, ::AWS::DatabaseMigrationService::DescribeRefreshSchemasStatusResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Returns one or more existing DMS Serverless replication configurations
    # as a list of structures.
    json_operation describe_replication_configs, "DescribeReplicationConfigs", ::AWS::DatabaseMigrationService::DescribeReplicationConfigsMessage, ::AWS::DatabaseMigrationService::DescribeReplicationConfigsResponse,
      errors: [ResourceNotFoundFault]

    # Returns information about replication instances for your account in
    # the current region.
    json_operation describe_replication_instances, "DescribeReplicationInstances", ::AWS::DatabaseMigrationService::DescribeReplicationInstancesMessage, ::AWS::DatabaseMigrationService::DescribeReplicationInstancesResponse,
      errors: [ResourceNotFoundFault]

    # Returns information about the task logs for the specified task.
    json_operation describe_replication_instance_task_logs, "DescribeReplicationInstanceTaskLogs", ::AWS::DatabaseMigrationService::DescribeReplicationInstanceTaskLogsMessage, ::AWS::DatabaseMigrationService::DescribeReplicationInstanceTaskLogsResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Provides details on replication progress by returning status
    # information for one or more provisioned DMS Serverless replications.
    json_operation describe_replications, "DescribeReplications", ::AWS::DatabaseMigrationService::DescribeReplicationsMessage, ::AWS::DatabaseMigrationService::DescribeReplicationsResponse,
      errors: [ResourceNotFoundFault]

    # Returns information about the replication subnet groups.
    json_operation describe_replication_subnet_groups, "DescribeReplicationSubnetGroups", ::AWS::DatabaseMigrationService::DescribeReplicationSubnetGroupsMessage, ::AWS::DatabaseMigrationService::DescribeReplicationSubnetGroupsResponse,
      errors: [ResourceNotFoundFault]

    # Returns table and schema statistics for one or more provisioned
    # replications that use a given DMS Serverless replication
    # configuration.
    json_operation describe_replication_table_statistics, "DescribeReplicationTableStatistics", ::AWS::DatabaseMigrationService::DescribeReplicationTableStatisticsMessage, ::AWS::DatabaseMigrationService::DescribeReplicationTableStatisticsResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Returns the task assessment results from the Amazon S3 bucket that DMS
    # creates in your Amazon Web Services account. This action always
    # returns the latest results.
    #
    # For more information about DMS task assessments, see [Creating a task
    # assessment
    # report](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.AssessmentReport.html)
    # in the *Database Migration Service User Guide*.
    json_operation describe_replication_task_assessment_results, "DescribeReplicationTaskAssessmentResults", ::AWS::DatabaseMigrationService::DescribeReplicationTaskAssessmentResultsMessage, ::AWS::DatabaseMigrationService::DescribeReplicationTaskAssessmentResultsResponse,
      errors: [ResourceNotFoundFault],
      traits: {response_contains_sensitive: true}

    # Returns a paginated list of premigration assessment runs based on
    # filter settings.
    #
    # These filter settings can specify a combination of premigration
    # assessment runs, migration tasks, replication instances, and
    # assessment run status values.
    #
    # **Note:**
    #
    # This operation doesn't return information about individual
    # assessments. For this information, see the
    # `DescribeReplicationTaskIndividualAssessments` operation.
    json_operation describe_replication_task_assessment_runs, "DescribeReplicationTaskAssessmentRuns", ::AWS::DatabaseMigrationService::DescribeReplicationTaskAssessmentRunsMessage, ::AWS::DatabaseMigrationService::DescribeReplicationTaskAssessmentRunsResponse,
      errors: [ResourceNotFoundFault]

    # Returns a paginated list of individual assessments based on filter
    # settings.
    #
    # These filter settings can specify a combination of premigration
    # assessment runs, migration tasks, and assessment status values.
    json_operation describe_replication_task_individual_assessments, "DescribeReplicationTaskIndividualAssessments", ::AWS::DatabaseMigrationService::DescribeReplicationTaskIndividualAssessmentsMessage, ::AWS::DatabaseMigrationService::DescribeReplicationTaskIndividualAssessmentsResponse,
      errors: [ResourceNotFoundFault]

    # Returns information about replication tasks for your account in the
    # current region.
    json_operation describe_replication_tasks, "DescribeReplicationTasks", ::AWS::DatabaseMigrationService::DescribeReplicationTasksMessage, ::AWS::DatabaseMigrationService::DescribeReplicationTasksResponse,
      errors: [ResourceNotFoundFault]

    # Returns information about the schema for the specified endpoint.
    json_operation describe_schemas, "DescribeSchemas", ::AWS::DatabaseMigrationService::DescribeSchemasMessage, ::AWS::DatabaseMigrationService::DescribeSchemasResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Returns table statistics on the database migration task, including
    # table name, rows inserted, rows updated, and rows deleted.
    #
    # Note that the "last updated" column the DMS console only indicates the
    # time that DMS last updated the table statistics record for a table. It
    # does not indicate the time of the last update to the table.
    json_operation describe_table_statistics, "DescribeTableStatistics", ::AWS::DatabaseMigrationService::DescribeTableStatisticsMessage, ::AWS::DatabaseMigrationService::DescribeTableStatisticsResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Saves a copy of a database migration assessment report to your Amazon
    # S3 bucket. DMS can save your assessment report as a comma-separated
    # value (CSV) or a PDF file.
    #
    # **Required permissions:** `dms:ExportMetadataModelAssessment`. For
    # more information, see [Actions, resources, and condition keys for
    # Database Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation export_metadata_model_assessment, "ExportMetadataModelAssessment", ::AWS::DatabaseMigrationService::ExportMetadataModelAssessmentMessage, ::AWS::DatabaseMigrationService::ExportMetadataModelAssessmentResponse,
      errors: [ResourceNotFoundFault]

    # Converts source selection rules into their target counterparts for
    # schema conversion operations.
    #
    # **Required permissions:** `dms:GetTargetSelectionRules`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation get_target_selection_rules, "GetTargetSelectionRules", ::AWS::DatabaseMigrationService::GetTargetSelectionRulesMessage, ::AWS::DatabaseMigrationService::GetTargetSelectionRulesResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Uploads the specified certificate.
    json_operation import_certificate, "ImportCertificate", ::AWS::DatabaseMigrationService::ImportCertificateMessage, ::AWS::DatabaseMigrationService::ImportCertificateResponse,
      errors: [InvalidCertificateFault, KMSKeyNotAccessibleFault, ResourceAlreadyExistsFault, ResourceQuotaExceededFault]

    # Lists all metadata tags attached to an DMS resource, including
    # replication instance, endpoint, subnet group, and migration task. For
    # more information, see
    # [`Tag`](https://docs.aws.amazon.com/dms/latest/APIReference/API_Tag.html)
    # data type description.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::DatabaseMigrationService::ListTagsForResourceMessage, ::AWS::DatabaseMigrationService::ListTagsForResourceResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Modifies the specified schema conversion configuration using the
    # provided parameters.
    #
    # **Required permissions:** `dms:UpdateConversionConfiguration`. For
    # more information, see [Actions, resources, and condition keys for
    # Database Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation modify_conversion_configuration, "ModifyConversionConfiguration", ::AWS::DatabaseMigrationService::ModifyConversionConfigurationMessage, ::AWS::DatabaseMigrationService::ModifyConversionConfigurationResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Modifies an existing DMS data migration.
    json_operation modify_data_migration, "ModifyDataMigration", ::AWS::DatabaseMigrationService::ModifyDataMigrationMessage, ::AWS::DatabaseMigrationService::ModifyDataMigrationResponse,
      errors: [FailedDependencyFault, InvalidResourceStateFault, ResourceNotFoundFault],
      traits: {response_contains_sensitive: true}

    # Modifies the specified data provider using the provided settings.
    #
    # **Required permissions:** `dms:UpdateDataProvider`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    #
    # **Note:**
    #
    # You must remove the data provider from all migration projects before
    # you can modify it.
    json_operation modify_data_provider, "ModifyDataProvider", ::AWS::DatabaseMigrationService::ModifyDataProviderMessage, ::AWS::DatabaseMigrationService::ModifyDataProviderResponse,
      errors: [AccessDeniedFault, FailedDependencyFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Modifies the specified endpoint.
    #
    # **Note:**
    #
    # For a MySQL source or target endpoint, don't explicitly specify the
    # database using the `DatabaseName` request parameter on the
    # `ModifyEndpoint` API call. Specifying `DatabaseName` when you modify a
    # MySQL endpoint replicates all the task tables to this single database.
    # For MySQL endpoints, you specify the database only when you specify
    # the schema in the table-mapping rules of the DMS task.
    json_operation modify_endpoint, "ModifyEndpoint", ::AWS::DatabaseMigrationService::ModifyEndpointMessage, ::AWS::DatabaseMigrationService::ModifyEndpointResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceAlreadyExistsFault, ResourceNotFoundFault],
      traits: {response_contains_sensitive: true}

    # Modifies an existing DMS event notification subscription.
    json_operation modify_event_subscription, "ModifyEventSubscription", ::AWS::DatabaseMigrationService::ModifyEventSubscriptionMessage, ::AWS::DatabaseMigrationService::ModifyEventSubscriptionResponse,
      errors: [AccessDeniedFault, KMSAccessDeniedFault, KMSDisabledFault, KMSInvalidStateFault, KMSNotFoundFault, KMSThrottlingFault, ResourceNotFoundFault, ResourceQuotaExceededFault, SNSInvalidTopicFault, SNSNoAuthorizationFault]

    # Modifies the specified instance profile using the provided parameters.
    #
    # **Required permissions:** `dms:UpdateInstanceProfile`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    #
    # **Note:**
    #
    # All migration projects associated with the instance profile must be
    # deleted or modified before you can modify the instance profile.
    json_operation modify_instance_profile, "ModifyInstanceProfile", ::AWS::DatabaseMigrationService::ModifyInstanceProfileMessage, ::AWS::DatabaseMigrationService::ModifyInstanceProfileResponse,
      errors: [AccessDeniedFault, FailedDependencyFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceNotFoundFault, S3AccessDeniedFault, S3ResourceNotFoundFault]

    # Modifies the specified migration project using the provided
    # parameters.
    #
    # **Required permissions:** `dms:UpdateMigrationProject`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    #
    # **Note:**
    #
    # The migration project must be closed before you can modify it.
    json_operation modify_migration_project, "ModifyMigrationProject", ::AWS::DatabaseMigrationService::ModifyMigrationProjectMessage, ::AWS::DatabaseMigrationService::ModifyMigrationProjectResponse,
      errors: [AccessDeniedFault, FailedDependencyFault, InvalidResourceStateFault, ResourceNotFoundFault, S3AccessDeniedFault, S3ResourceNotFoundFault]

    # Modifies an existing DMS Serverless replication configuration that you
    # can use to start a replication. This command includes input validation
    # and logic to check the state of any replication that uses this
    # configuration. You can only modify a replication configuration before
    # any replication that uses it has started. As soon as you have
    # initially started a replication with a given configuiration, you can't
    # modify that configuration, even if you stop it.
    #
    # Other run statuses that allow you to run this command include FAILED
    # and CREATED. A provisioning state that allows you to run this command
    # is FAILED_PROVISION.
    json_operation modify_replication_config, "ModifyReplicationConfig", ::AWS::DatabaseMigrationService::ModifyReplicationConfigMessage, ::AWS::DatabaseMigrationService::ModifyReplicationConfigResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, InvalidSubnet, KMSKeyNotAccessibleFault, ReplicationSubnetGroupDoesNotCoverEnoughAZs, ResourceNotFoundFault]

    # Modifies the replication instance to apply new settings. You can
    # change one or more parameters by specifying these parameters and the
    # new values in the request.
    #
    # Some settings are applied during the maintenance window.
    json_operation modify_replication_instance, "ModifyReplicationInstance", ::AWS::DatabaseMigrationService::ModifyReplicationInstanceMessage, ::AWS::DatabaseMigrationService::ModifyReplicationInstanceResponse,
      errors: [AccessDeniedFault, InsufficientResourceCapacityFault, InvalidResourceStateFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, StorageQuotaExceededFault, UpgradeDependencyFailureFault]

    # Modifies the settings for the specified replication subnet group.
    json_operation modify_replication_subnet_group, "ModifyReplicationSubnetGroup", ::AWS::DatabaseMigrationService::ModifyReplicationSubnetGroupMessage, ::AWS::DatabaseMigrationService::ModifyReplicationSubnetGroupResponse,
      errors: [AccessDeniedFault, InvalidSubnet, ReplicationSubnetGroupDoesNotCoverEnoughAZs, ResourceNotFoundFault, ResourceQuotaExceededFault, SubnetAlreadyInUse]

    # Modifies the specified replication task.
    #
    # You can't modify the task endpoints. The task must be stopped before
    # you can modify it.
    #
    # For more information about DMS tasks, see [Working with Migration
    # Tasks](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.html)
    # in the *Database Migration Service User Guide*.
    json_operation modify_replication_task, "ModifyReplicationTask", ::AWS::DatabaseMigrationService::ModifyReplicationTaskMessage, ::AWS::DatabaseMigrationService::ModifyReplicationTaskResponse,
      errors: [InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceAlreadyExistsFault, ResourceNotFoundFault]

    # Moves a replication task from its current replication instance to a
    # different target replication instance using the specified parameters.
    # The target replication instance must be created with the same or later
    # DMS version as the current replication instance.
    json_operation move_replication_task, "MoveReplicationTask", ::AWS::DatabaseMigrationService::MoveReplicationTaskMessage, ::AWS::DatabaseMigrationService::MoveReplicationTaskResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceNotFoundFault, ResourceQuotaExceededFault]

    # Reboots a replication instance. Rebooting results in a momentary
    # outage, until the replication instance becomes available again.
    json_operation reboot_replication_instance, "RebootReplicationInstance", ::AWS::DatabaseMigrationService::RebootReplicationInstanceMessage, ::AWS::DatabaseMigrationService::RebootReplicationInstanceResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Populates the schema for the specified endpoint. This is an
    # asynchronous operation and can take several minutes. You can check the
    # status of this operation by calling the DescribeRefreshSchemasStatus
    # operation.
    json_operation refresh_schemas, "RefreshSchemas", ::AWS::DatabaseMigrationService::RefreshSchemasMessage, ::AWS::DatabaseMigrationService::RefreshSchemasResponse,
      errors: [InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceNotFoundFault, ResourceQuotaExceededFault]

    # Reloads the target database table with the source data for a given DMS
    # Serverless replication configuration.
    #
    # You can only use this operation with a task in the RUNNING state,
    # otherwise the service will throw an `InvalidResourceStateFault`
    # exception.
    json_operation reload_replication_tables, "ReloadReplicationTables", ::AWS::DatabaseMigrationService::ReloadReplicationTablesMessage, ::AWS::DatabaseMigrationService::ReloadReplicationTablesResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Reloads the target database table with the source data.
    #
    # You can only use this operation with a task in the `RUNNING` state,
    # otherwise the service will throw an `InvalidResourceStateFault`
    # exception.
    json_operation reload_tables, "ReloadTables", ::AWS::DatabaseMigrationService::ReloadTablesMessage, ::AWS::DatabaseMigrationService::ReloadTablesResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Removes metadata tags from an DMS resource, including replication
    # instance, endpoint, subnet group, and migration task. For more
    # information, see
    # [`Tag`](https://docs.aws.amazon.com/dms/latest/APIReference/API_Tag.html)
    # data type description.
    json_operation remove_tags_from_resource, "RemoveTagsFromResource", ::AWS::DatabaseMigrationService::RemoveTagsFromResourceMessage, ::AWS::DatabaseMigrationService::RemoveTagsFromResourceResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Runs large-scale assessment (LSA) analysis on every Fleet Advisor
    # collector in your account.
    json_operation run_fleet_advisor_lsa_analysis, "RunFleetAdvisorLsaAnalysis", nil, ::AWS::DatabaseMigrationService::RunFleetAdvisorLsaAnalysisResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Starts the specified data migration.
    json_operation start_data_migration, "StartDataMigration", ::AWS::DatabaseMigrationService::StartDataMigrationMessage, ::AWS::DatabaseMigrationService::StartDataMigrationResponse,
      errors: [FailedDependencyFault, InvalidOperationFault, InvalidResourceStateFault, ResourceNotFoundFault, ResourceQuotaExceededFault],
      traits: {response_contains_sensitive: true}

    # Queues the installation of the extension pack on your target database.
    # If other requests created by `Start*` operations are already in the
    # migration project's queue, the installation begins after they
    # complete.
    #
    # This operation requires a non-virtual target data provider.
    #
    # If the extension pack already exists, the operation reinstalls it. To
    # ensure compatibility, reconvert your database objects if the version
    # has changed since your last conversion. For more information, see
    # [Using extension packs in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/extension-pack.html).
    #
    # To check the status of the request, call
    # [DescribeExtensionPackAssociations](https://docs.aws.amazon.com/dms/latest/APIReference/API_DescribeExtensionPackAssociations.html)
    # using the returned `RequestIdentifier` as a filter.
    #
    # **Required permissions:** `dms:AssociateExtensionPack`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation start_extension_pack_association, "StartExtensionPackAssociation", ::AWS::DatabaseMigrationService::StartExtensionPackAssociationMessage, ::AWS::DatabaseMigrationService::StartExtensionPackAssociationResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault, S3AccessDeniedFault, S3ResourceNotFoundFault]

    # Queues an assessment of the selected source metadata models (database
    # objects such as tables, views, and procedures) to evaluate conversion
    # complexity to the target database format. If other requests created by
    # `Start*` operations are already in the migration project's queue, the
    # assessment begins after they complete.
    #
    # The assessment request loads metadata models that are not yet in the
    # metadata tree, but does not reload metadata models that are already
    # present. If your source database has changed since the metadata was
    # loaded, refresh the affected metadata models with
    # [StartMetadataModelImport](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelImport.html)
    # before calling this operation.
    #
    # To check the status of the assessment request, call
    # [DescribeMetadataModelAssessments](https://docs.aws.amazon.com/dms/latest/APIReference/API_DescribeMetadataModelAssessments.html)
    # using the returned `RequestIdentifier` as a filter.
    #
    # To export the conversion assessment report after the request completes
    # successfully, call
    # [ExportMetadataModelAssessment](https://docs.aws.amazon.com/dms/latest/APIReference/API_ExportMetadataModelAssessment.html).
    #
    # **Required permissions:** `dms:StartMetadataModelAssessment`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation start_metadata_model_assessment, "StartMetadataModelAssessment", ::AWS::DatabaseMigrationService::StartMetadataModelAssessmentMessage, ::AWS::DatabaseMigrationService::StartMetadataModelAssessmentResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault, S3AccessDeniedFault, S3ResourceNotFoundFault]

    # Queues a conversion of the selected source metadata models (database
    # objects such as tables, views, and procedures) to the target database
    # format. If other requests created by `Start*` operations are already
    # in the migration project's queue, the conversion begins after they
    # complete.
    #
    # The conversion request loads metadata models that are not yet in the
    # metadata tree, but does not reload metadata models that are already
    # present. If your source database has changed since the metadata was
    # loaded, refresh the affected metadata models with
    # [StartMetadataModelImport](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelImport.html)
    # before calling this operation.
    #
    # **Note:**
    #
    # If converted objects already exist in the target metadata tree, the
    # conversion overwrites them, including any manual edits.
    #
    # To check the status of the conversion request, call
    # [DescribeMetadataModelConversions](https://docs.aws.amazon.com/dms/latest/APIReference/API_DescribeMetadataModelConversions.html)
    # using the returned `RequestIdentifier` as a filter.
    #
    # To cancel a queued or in-progress request, call
    # [CancelMetadataModelConversion](https://docs.aws.amazon.com/dms/latest/APIReference/API_CancelMetadataModelConversion.html)
    # with the returned `RequestIdentifier`.
    #
    # After the conversion completes successfully:
    #
    # - To export a post-conversion assessment report, call
    #   [ExportMetadataModelAssessment](https://docs.aws.amazon.com/dms/latest/APIReference/API_ExportMetadataModelAssessment.html).
    # - To retrieve converted code, use any of the following options:
    #   [DescribeMetadataModel](https://docs.aws.amazon.com/dms/latest/APIReference/API_DescribeMetadataModel.html)
    #   and
    #   [DescribeMetadataModelChildren](https://docs.aws.amazon.com/dms/latest/APIReference/API_DescribeMetadataModelChildren.html)
    #   – navigate the target metadata tree and retrieve converted
    #   definitions.
    # - [StartMetadataModelExportAsScript](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelExportAsScript.html)
    #   – export as data definition language (DDL) scripts to your Amazon
    #   S3 bucket.
    # - [StartMetadataModelExportToTarget](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelExportToTarget.html)
    #   – apply directly to your target database.
    #
    # **Required permissions:** `dms:StartMetadataModelConversion`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation start_metadata_model_conversion, "StartMetadataModelConversion", ::AWS::DatabaseMigrationService::StartMetadataModelConversionMessage, ::AWS::DatabaseMigrationService::StartMetadataModelConversionResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault, S3AccessDeniedFault, S3ResourceNotFoundFault]

    # Queues the creation of a metadata model in the source metadata tree.
    # If other requests created by `Start*` operations are already in the
    # migration project's queue, the creation begins after they complete.
    #
    # **Note:**
    #
    # This operation supports only Microsoft SQL Server to Aurora PostgreSQL
    # and Microsoft SQL Server to Amazon RDS for PostgreSQL conversion
    # paths.
    #
    # To check the status of the creation request, call
    # [DescribeMetadataModelCreations](https://docs.aws.amazon.com/dms/latest/APIReference/API_DescribeMetadataModelCreations.html)
    # using the returned `RequestIdentifier` as a filter.
    #
    # To cancel a queued or in-progress request, call
    # [CancelMetadataModelCreation](https://docs.aws.amazon.com/dms/latest/APIReference/API_CancelMetadataModelCreation.html)
    # with the returned `RequestIdentifier`.
    #
    # **Important:**
    #
    # Calling
    # [StartMetadataModelImport](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelImport.html)
    # with `Refresh` deletes metadata models created by this operation.
    #
    # After the creation completes successfully:
    #
    # - To evaluate conversion complexity, call
    #   [StartMetadataModelAssessment](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelAssessment.html).
    # - To convert to the target database format, call
    #   [StartMetadataModelConversion](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartMetadataModelConversion.html).
    #
    # **Required permissions:** `dms:StartMetadataModelCreation`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation start_metadata_model_creation, "StartMetadataModelCreation", ::AWS::DatabaseMigrationService::StartMetadataModelCreationMessage, ::AWS::DatabaseMigrationService::StartMetadataModelCreationResponse,
      errors: [AccessDeniedFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault]

    # Queues an export of metadata models (database objects such as tables,
    # views, and procedures) as a data definition language (DDL) script. The
    # script is stored as a ZIP archive in the Amazon S3 bucket associated
    # with the migration project. If other requests created by `Start*`
    # operations are already in the migration project's queue, the export
    # begins after they complete.
    #
    # When exporting from the target metadata tree, the export applies only
    # to metadata models created by conversion. Metadata models imported
    # from the database are skipped.
    #
    # To check the status of the export request, call
    # [DescribeMetadataModelExportsAsScript](https://docs.aws.amazon.com/dms/latest/APIReference/API_DescribeMetadataModelExportsAsScript.html)
    # using the returned `RequestIdentifier` as a filter.
    #
    # **Required permissions:** `dms:StartMetadataModelExportAsScripts`. For
    # more information, see [Actions, resources, and condition keys for
    # Database Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation start_metadata_model_export_as_script, "StartMetadataModelExportAsScript", ::AWS::DatabaseMigrationService::StartMetadataModelExportAsScriptMessage, ::AWS::DatabaseMigrationService::StartMetadataModelExportAsScriptResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault, S3AccessDeniedFault, S3ResourceNotFoundFault]

    # Queues an export of the selected converted metadata models (database
    # objects such as tables, views, and procedures) to your target
    # database. If other requests created by `Start*` operations are already
    # in the migration project's queue, the export begins after they
    # complete.
    #
    # This operation requires a non-virtual target data provider.
    #
    # The export applies only metadata models created by conversion.
    # Metadata models imported from the database are skipped.
    #
    # **Note:**
    #
    # If objects with the same name already exist on the target database,
    # the export overwrites them.
    #
    # The operation installs the extension pack on the target database. For
    # more information, see [Using extension packs in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/extension-pack.html).
    #
    # To check the status of the export request, call
    # [DescribeMetadataModelExportsToTarget](https://docs.aws.amazon.com/dms/latest/APIReference/API_DescribeMetadataModelExportsToTarget.html)
    # using the returned `RequestIdentifier` as a filter.
    #
    # **Required permissions:** `dms:StartMetadataModelExportToTarget`. For
    # more information, see [Actions, resources, and condition keys for
    # Database Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation start_metadata_model_export_to_target, "StartMetadataModelExportToTarget", ::AWS::DatabaseMigrationService::StartMetadataModelExportToTargetMessage, ::AWS::DatabaseMigrationService::StartMetadataModelExportToTargetResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault, S3AccessDeniedFault, S3ResourceNotFoundFault]

    # Queues an import of metadata models (database objects such as tables,
    # views, and procedures) from your data provider into the metadata tree.
    # If other requests created by `Start*` operations are already in the
    # migration project's queue, the import begins after they complete.
    #
    # To check the status of the import request, call
    # [DescribeMetadataModelImports](https://docs.aws.amazon.com/dms/latest/APIReference/API_DescribeMetadataModelImports.html)
    # using the returned `RequestIdentifier` as a filter.
    #
    # **Required permissions:** `dms:StartMetadataModelImport`. For more
    # information, see [Actions, resources, and condition keys for Database
    # Migration
    # Service](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsdatabasemigrationservice.html).
    json_operation start_metadata_model_import, "StartMetadataModelImport", ::AWS::DatabaseMigrationService::StartMetadataModelImportMessage, ::AWS::DatabaseMigrationService::StartMetadataModelImportResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, ResourceQuotaExceededFault, S3AccessDeniedFault, S3ResourceNotFoundFault]

    # **Important:**
    #
    # End of support notice: On May 20, 2026, Amazon Web Services will end
    # support for Amazon Web Services DMS Fleet Advisor;. After May 20,
    # 2026, you will no longer be able to access the Amazon Web Services DMS
    # Fleet Advisor; console or Amazon Web Services DMS Fleet Advisor;
    # resources. For more information, see [Amazon Web Services DMS Fleet
    # Advisor end of
    # support](https://docs.aws.amazon.com/dms/latest/userguide/dms_fleet.advisor-end-of-support.html).
    #
    # Starts the analysis of your source database to provide recommendations
    # of target engines.
    #
    # You can create recommendations for multiple source databases using
    # [BatchStartRecommendations](https://docs.aws.amazon.com/dms/latest/APIReference/API_BatchStartRecommendations.html).
    json_operation start_recommendations, "StartRecommendations", ::AWS::DatabaseMigrationService::StartRecommendationsRequest, nil, return_type: Nil,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # For a given DMS Serverless replication configuration, DMS connects to
    # the source endpoint and collects the metadata to analyze the
    # replication workload. Using this metadata, DMS then computes and
    # provisions the required capacity and starts replicating to the target
    # endpoint using the server resources that DMS has provisioned for the
    # DMS Serverless replication.
    json_operation start_replication, "StartReplication", ::AWS::DatabaseMigrationService::StartReplicationMessage, ::AWS::DatabaseMigrationService::StartReplicationResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Starts the replication task.
    #
    # For more information about DMS tasks, see [Working with Migration
    # Tasks](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.html)
    # in the *Database Migration Service User Guide.*
    json_operation start_replication_task, "StartReplicationTask", ::AWS::DatabaseMigrationService::StartReplicationTaskMessage, ::AWS::DatabaseMigrationService::StartReplicationTaskResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Starts the replication task assessment for unsupported data types in
    # the source database.
    #
    # You can only use this operation for a task if the following conditions
    # are true:
    #
    # - The task must be in the `stopped` state.
    # - The task must have successful connections to the source and target.
    #
    # If either of these conditions are not met, an
    # `InvalidResourceStateFault` error will result.
    #
    # For information about DMS task assessments, see [Creating a task
    # assessment
    # report](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.AssessmentReport.html)
    # in the *Database Migration Service User Guide*.
    json_operation start_replication_task_assessment, "StartReplicationTaskAssessment", ::AWS::DatabaseMigrationService::StartReplicationTaskAssessmentMessage, ::AWS::DatabaseMigrationService::StartReplicationTaskAssessmentResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Starts a new premigration assessment run for one or more individual
    # assessments of a migration task.
    #
    # The assessments that you can specify depend on the source and target
    # database engine and the migration type defined for the given task. To
    # run this operation, your migration task must already be created. After
    # you run this operation, you can review the status of each individual
    # assessment. You can also run the migration task manually after the
    # assessment run and its individual assessments complete.
    json_operation start_replication_task_assessment_run, "StartReplicationTaskAssessmentRun", ::AWS::DatabaseMigrationService::StartReplicationTaskAssessmentRunMessage, ::AWS::DatabaseMigrationService::StartReplicationTaskAssessmentRunResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, KMSAccessDeniedFault, KMSDisabledFault, KMSFault, KMSInvalidStateFault, KMSKeyNotAccessibleFault, KMSNotFoundFault, ResourceAlreadyExistsFault, ResourceNotFoundFault, S3AccessDeniedFault, S3ResourceNotFoundFault]

    # Stops the specified data migration.
    json_operation stop_data_migration, "StopDataMigration", ::AWS::DatabaseMigrationService::StopDataMigrationMessage, ::AWS::DatabaseMigrationService::StopDataMigrationResponse,
      errors: [FailedDependencyFault, InvalidResourceStateFault, ResourceNotFoundFault],
      traits: {response_contains_sensitive: true}

    # For a given DMS Serverless replication configuration, DMS stops any
    # and all ongoing DMS Serverless replications. This command doesn't
    # deprovision the stopped replications.
    json_operation stop_replication, "StopReplication", ::AWS::DatabaseMigrationService::StopReplicationMessage, ::AWS::DatabaseMigrationService::StopReplicationResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, ResourceNotFoundFault]

    # Stops the replication task.
    json_operation stop_replication_task, "StopReplicationTask", ::AWS::DatabaseMigrationService::StopReplicationTaskMessage, ::AWS::DatabaseMigrationService::StopReplicationTaskResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Tests the connection between the replication instance and the
    # endpoint.
    json_operation test_connection, "TestConnection", ::AWS::DatabaseMigrationService::TestConnectionMessage, ::AWS::DatabaseMigrationService::TestConnectionResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault, KMSKeyNotAccessibleFault, ResourceNotFoundFault, ResourceQuotaExceededFault]

    # Migrates 10 active and enabled Amazon SNS subscriptions at a time and
    # converts them to corresponding Amazon EventBridge rules. By default,
    # this operation migrates subscriptions only when all your replication
    # instance versions are 3.4.5 or higher. If any replication instances
    # are from versions earlier than 3.4.5, the operation raises an error
    # and tells you to upgrade these instances to version 3.4.5 or higher.
    # To enable migration regardless of version, set the `Force` option to
    # true. However, if you don't upgrade instances earlier than version
    # 3.4.5, some types of events might not be available when you use Amazon
    # EventBridge.
    #
    # To call this operation, make sure that you have certain permissions
    # added to your user account. For more information, see [Migrating event
    # subscriptions to Amazon
    # EventBridge](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Events.html#CHAP_Events-migrate-to-eventbridge)
    # in the *Amazon Web Services Database Migration Service User Guide*.
    json_operation update_subscriptions_to_event_bridge, "UpdateSubscriptionsToEventBridge", ::AWS::DatabaseMigrationService::UpdateSubscriptionsToEventBridgeMessage, ::AWS::DatabaseMigrationService::UpdateSubscriptionsToEventBridgeResponse,
      errors: [AccessDeniedFault, InvalidResourceStateFault]

    def describe_applicable_individual_assessments_pages(input : DescribeApplicableIndividualAssessmentsMessage) : ::Iterator(DescribeApplicableIndividualAssessmentsResponse)
      Paginators::DescribeApplicableIndividualAssessments.new(self, input)
    end

    define_kwargs_overload(:describe_applicable_individual_assessments_pages, DescribeApplicableIndividualAssessmentsMessage, ::Iterator(DescribeApplicableIndividualAssessmentsResponse))

    def describe_applicable_individual_assessments_each_item(input : DescribeApplicableIndividualAssessmentsMessage) : ::Iterator(::String)
      describe_applicable_individual_assessments_pages(input).flat_map do |page|
        page.individual_assessment_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_applicable_individual_assessments_each_item, DescribeApplicableIndividualAssessmentsMessage, ::Iterator(::String))

    def describe_certificates_pages(input : DescribeCertificatesMessage) : ::Iterator(DescribeCertificatesResponse)
      Paginators::DescribeCertificates.new(self, input)
    end

    define_kwargs_overload(:describe_certificates_pages, DescribeCertificatesMessage, ::Iterator(DescribeCertificatesResponse))

    def describe_certificates_each_item(input : DescribeCertificatesMessage) : ::Iterator(Certificate)
      describe_certificates_pages(input).flat_map do |page|
        page.certificates || ::Array(Certificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_certificates_each_item, DescribeCertificatesMessage, ::Iterator(Certificate))

    def describe_connections_pages(input : DescribeConnectionsMessage) : ::Iterator(DescribeConnectionsResponse)
      Paginators::DescribeConnections.new(self, input)
    end

    define_kwargs_overload(:describe_connections_pages, DescribeConnectionsMessage, ::Iterator(DescribeConnectionsResponse))

    def describe_connections_each_item(input : DescribeConnectionsMessage) : ::Iterator(Connection)
      describe_connections_pages(input).flat_map do |page|
        page.connections || ::Array(Connection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_connections_each_item, DescribeConnectionsMessage, ::Iterator(Connection))

    def describe_data_migrations_pages(input : DescribeDataMigrationsMessage) : ::Iterator(DescribeDataMigrationsResponse)
      Paginators::DescribeDataMigrations.new(self, input)
    end

    define_kwargs_overload(:describe_data_migrations_pages, DescribeDataMigrationsMessage, ::Iterator(DescribeDataMigrationsResponse))

    def describe_data_migrations_each_item(input : DescribeDataMigrationsMessage) : ::Iterator(DataMigration)
      describe_data_migrations_pages(input).flat_map do |page|
        page.data_migrations || ::Array(DataMigration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_data_migrations_each_item, DescribeDataMigrationsMessage, ::Iterator(DataMigration))

    def describe_data_providers_pages(input : DescribeDataProvidersMessage) : ::Iterator(DescribeDataProvidersResponse)
      Paginators::DescribeDataProviders.new(self, input)
    end

    define_kwargs_overload(:describe_data_providers_pages, DescribeDataProvidersMessage, ::Iterator(DescribeDataProvidersResponse))

    def describe_data_providers_each_item(input : DescribeDataProvidersMessage) : ::Iterator(DataProvider)
      describe_data_providers_pages(input).flat_map do |page|
        page.data_providers || ::Array(DataProvider?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_data_providers_each_item, DescribeDataProvidersMessage, ::Iterator(DataProvider))

    def describe_endpoints_pages(input : DescribeEndpointsMessage) : ::Iterator(DescribeEndpointsResponse)
      Paginators::DescribeEndpoints.new(self, input)
    end

    define_kwargs_overload(:describe_endpoints_pages, DescribeEndpointsMessage, ::Iterator(DescribeEndpointsResponse))

    def describe_endpoints_each_item(input : DescribeEndpointsMessage) : ::Iterator(Endpoint)
      describe_endpoints_pages(input).flat_map do |page|
        page.endpoints || ::Array(Endpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_endpoints_each_item, DescribeEndpointsMessage, ::Iterator(Endpoint))

    def describe_endpoint_settings_pages(input : DescribeEndpointSettingsMessage) : ::Iterator(DescribeEndpointSettingsResponse)
      Paginators::DescribeEndpointSettings.new(self, input)
    end

    define_kwargs_overload(:describe_endpoint_settings_pages, DescribeEndpointSettingsMessage, ::Iterator(DescribeEndpointSettingsResponse))

    def describe_endpoint_settings_each_item(input : DescribeEndpointSettingsMessage) : ::Iterator(EndpointSetting)
      describe_endpoint_settings_pages(input).flat_map do |page|
        page.endpoint_settings || ::Array(EndpointSetting?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_endpoint_settings_each_item, DescribeEndpointSettingsMessage, ::Iterator(EndpointSetting))

    def describe_endpoint_types_pages(input : DescribeEndpointTypesMessage) : ::Iterator(DescribeEndpointTypesResponse)
      Paginators::DescribeEndpointTypes.new(self, input)
    end

    define_kwargs_overload(:describe_endpoint_types_pages, DescribeEndpointTypesMessage, ::Iterator(DescribeEndpointTypesResponse))

    def describe_endpoint_types_each_item(input : DescribeEndpointTypesMessage) : ::Iterator(SupportedEndpointType)
      describe_endpoint_types_pages(input).flat_map do |page|
        page.supported_endpoint_types || ::Array(SupportedEndpointType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_endpoint_types_each_item, DescribeEndpointTypesMessage, ::Iterator(SupportedEndpointType))

    def describe_engine_versions_pages(input : DescribeEngineVersionsMessage) : ::Iterator(DescribeEngineVersionsResponse)
      Paginators::DescribeEngineVersions.new(self, input)
    end

    define_kwargs_overload(:describe_engine_versions_pages, DescribeEngineVersionsMessage, ::Iterator(DescribeEngineVersionsResponse))

    def describe_engine_versions_each_item(input : DescribeEngineVersionsMessage) : ::Iterator(EngineVersion)
      describe_engine_versions_pages(input).flat_map do |page|
        page.engine_versions || ::Array(EngineVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_engine_versions_each_item, DescribeEngineVersionsMessage, ::Iterator(EngineVersion))

    def describe_events_pages(input : DescribeEventsMessage) : ::Iterator(DescribeEventsResponse)
      Paginators::DescribeEvents.new(self, input)
    end

    define_kwargs_overload(:describe_events_pages, DescribeEventsMessage, ::Iterator(DescribeEventsResponse))

    def describe_events_each_item(input : DescribeEventsMessage) : ::Iterator(Event)
      describe_events_pages(input).flat_map do |page|
        page.events || ::Array(Event?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_events_each_item, DescribeEventsMessage, ::Iterator(Event))

    def describe_event_subscriptions_pages(input : DescribeEventSubscriptionsMessage) : ::Iterator(DescribeEventSubscriptionsResponse)
      Paginators::DescribeEventSubscriptions.new(self, input)
    end

    define_kwargs_overload(:describe_event_subscriptions_pages, DescribeEventSubscriptionsMessage, ::Iterator(DescribeEventSubscriptionsResponse))

    def describe_event_subscriptions_each_item(input : DescribeEventSubscriptionsMessage) : ::Iterator(EventSubscription)
      describe_event_subscriptions_pages(input).flat_map do |page|
        page.event_subscriptions_list || ::Array(EventSubscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_event_subscriptions_each_item, DescribeEventSubscriptionsMessage, ::Iterator(EventSubscription))

    def describe_extension_pack_associations_pages(input : DescribeExtensionPackAssociationsMessage) : ::Iterator(DescribeExtensionPackAssociationsResponse)
      Paginators::DescribeExtensionPackAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_extension_pack_associations_pages, DescribeExtensionPackAssociationsMessage, ::Iterator(DescribeExtensionPackAssociationsResponse))

    def describe_extension_pack_associations_each_item(input : DescribeExtensionPackAssociationsMessage) : ::Iterator(SchemaConversionRequest)
      describe_extension_pack_associations_pages(input).flat_map do |page|
        page.requests || ::Array(SchemaConversionRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_extension_pack_associations_each_item, DescribeExtensionPackAssociationsMessage, ::Iterator(SchemaConversionRequest))

    def describe_fleet_advisor_collectors_pages(input : DescribeFleetAdvisorCollectorsRequest) : ::Iterator(DescribeFleetAdvisorCollectorsResponse)
      Paginators::DescribeFleetAdvisorCollectors.new(self, input)
    end

    define_kwargs_overload(:describe_fleet_advisor_collectors_pages, DescribeFleetAdvisorCollectorsRequest, ::Iterator(DescribeFleetAdvisorCollectorsResponse))

    def describe_fleet_advisor_collectors_each_item(input : DescribeFleetAdvisorCollectorsRequest) : ::Iterator(CollectorResponse)
      describe_fleet_advisor_collectors_pages(input).flat_map do |page|
        page.collectors || ::Array(CollectorResponse?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_fleet_advisor_collectors_each_item, DescribeFleetAdvisorCollectorsRequest, ::Iterator(CollectorResponse))

    def describe_fleet_advisor_databases_pages(input : DescribeFleetAdvisorDatabasesRequest) : ::Iterator(DescribeFleetAdvisorDatabasesResponse)
      Paginators::DescribeFleetAdvisorDatabases.new(self, input)
    end

    define_kwargs_overload(:describe_fleet_advisor_databases_pages, DescribeFleetAdvisorDatabasesRequest, ::Iterator(DescribeFleetAdvisorDatabasesResponse))

    def describe_fleet_advisor_databases_each_item(input : DescribeFleetAdvisorDatabasesRequest) : ::Iterator(DatabaseResponse)
      describe_fleet_advisor_databases_pages(input).flat_map do |page|
        page.databases || ::Array(DatabaseResponse?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_fleet_advisor_databases_each_item, DescribeFleetAdvisorDatabasesRequest, ::Iterator(DatabaseResponse))

    def describe_fleet_advisor_lsa_analysis_pages(input : DescribeFleetAdvisorLsaAnalysisRequest) : ::Iterator(DescribeFleetAdvisorLsaAnalysisResponse)
      Paginators::DescribeFleetAdvisorLsaAnalysis.new(self, input)
    end

    define_kwargs_overload(:describe_fleet_advisor_lsa_analysis_pages, DescribeFleetAdvisorLsaAnalysisRequest, ::Iterator(DescribeFleetAdvisorLsaAnalysisResponse))

    def describe_fleet_advisor_lsa_analysis_each_item(input : DescribeFleetAdvisorLsaAnalysisRequest) : ::Iterator(FleetAdvisorLsaAnalysisResponse)
      describe_fleet_advisor_lsa_analysis_pages(input).flat_map do |page|
        page.analysis || ::Array(FleetAdvisorLsaAnalysisResponse?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_fleet_advisor_lsa_analysis_each_item, DescribeFleetAdvisorLsaAnalysisRequest, ::Iterator(FleetAdvisorLsaAnalysisResponse))

    def describe_fleet_advisor_schema_object_summary_pages(input : DescribeFleetAdvisorSchemaObjectSummaryRequest) : ::Iterator(DescribeFleetAdvisorSchemaObjectSummaryResponse)
      Paginators::DescribeFleetAdvisorSchemaObjectSummary.new(self, input)
    end

    define_kwargs_overload(:describe_fleet_advisor_schema_object_summary_pages, DescribeFleetAdvisorSchemaObjectSummaryRequest, ::Iterator(DescribeFleetAdvisorSchemaObjectSummaryResponse))

    def describe_fleet_advisor_schema_object_summary_each_item(input : DescribeFleetAdvisorSchemaObjectSummaryRequest) : ::Iterator(FleetAdvisorSchemaObjectResponse)
      describe_fleet_advisor_schema_object_summary_pages(input).flat_map do |page|
        page.fleet_advisor_schema_objects || ::Array(FleetAdvisorSchemaObjectResponse?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_fleet_advisor_schema_object_summary_each_item, DescribeFleetAdvisorSchemaObjectSummaryRequest, ::Iterator(FleetAdvisorSchemaObjectResponse))

    def describe_fleet_advisor_schemas_pages(input : DescribeFleetAdvisorSchemasRequest) : ::Iterator(DescribeFleetAdvisorSchemasResponse)
      Paginators::DescribeFleetAdvisorSchemas.new(self, input)
    end

    define_kwargs_overload(:describe_fleet_advisor_schemas_pages, DescribeFleetAdvisorSchemasRequest, ::Iterator(DescribeFleetAdvisorSchemasResponse))

    def describe_fleet_advisor_schemas_each_item(input : DescribeFleetAdvisorSchemasRequest) : ::Iterator(SchemaResponse)
      describe_fleet_advisor_schemas_pages(input).flat_map do |page|
        page.fleet_advisor_schemas || ::Array(SchemaResponse?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_fleet_advisor_schemas_each_item, DescribeFleetAdvisorSchemasRequest, ::Iterator(SchemaResponse))

    def describe_instance_profiles_pages(input : DescribeInstanceProfilesMessage) : ::Iterator(DescribeInstanceProfilesResponse)
      Paginators::DescribeInstanceProfiles.new(self, input)
    end

    define_kwargs_overload(:describe_instance_profiles_pages, DescribeInstanceProfilesMessage, ::Iterator(DescribeInstanceProfilesResponse))

    def describe_instance_profiles_each_item(input : DescribeInstanceProfilesMessage) : ::Iterator(InstanceProfile)
      describe_instance_profiles_pages(input).flat_map do |page|
        page.instance_profiles || ::Array(InstanceProfile?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_profiles_each_item, DescribeInstanceProfilesMessage, ::Iterator(InstanceProfile))

    def describe_metadata_model_assessments_pages(input : DescribeMetadataModelAssessmentsMessage) : ::Iterator(DescribeMetadataModelAssessmentsResponse)
      Paginators::DescribeMetadataModelAssessments.new(self, input)
    end

    define_kwargs_overload(:describe_metadata_model_assessments_pages, DescribeMetadataModelAssessmentsMessage, ::Iterator(DescribeMetadataModelAssessmentsResponse))

    def describe_metadata_model_assessments_each_item(input : DescribeMetadataModelAssessmentsMessage) : ::Iterator(SchemaConversionRequest)
      describe_metadata_model_assessments_pages(input).flat_map do |page|
        page.requests || ::Array(SchemaConversionRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_metadata_model_assessments_each_item, DescribeMetadataModelAssessmentsMessage, ::Iterator(SchemaConversionRequest))

    def describe_metadata_model_children_pages(input : DescribeMetadataModelChildrenMessage) : ::Iterator(DescribeMetadataModelChildrenResponse)
      Paginators::DescribeMetadataModelChildren.new(self, input)
    end

    define_kwargs_overload(:describe_metadata_model_children_pages, DescribeMetadataModelChildrenMessage, ::Iterator(DescribeMetadataModelChildrenResponse))

    def describe_metadata_model_children_each_item(input : DescribeMetadataModelChildrenMessage) : ::Iterator(MetadataModelReference)
      describe_metadata_model_children_pages(input).flat_map do |page|
        page.metadata_model_children || ::Array(MetadataModelReference?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_metadata_model_children_each_item, DescribeMetadataModelChildrenMessage, ::Iterator(MetadataModelReference))

    def describe_metadata_model_conversions_pages(input : DescribeMetadataModelConversionsMessage) : ::Iterator(DescribeMetadataModelConversionsResponse)
      Paginators::DescribeMetadataModelConversions.new(self, input)
    end

    define_kwargs_overload(:describe_metadata_model_conversions_pages, DescribeMetadataModelConversionsMessage, ::Iterator(DescribeMetadataModelConversionsResponse))

    def describe_metadata_model_conversions_each_item(input : DescribeMetadataModelConversionsMessage) : ::Iterator(SchemaConversionRequest)
      describe_metadata_model_conversions_pages(input).flat_map do |page|
        page.requests || ::Array(SchemaConversionRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_metadata_model_conversions_each_item, DescribeMetadataModelConversionsMessage, ::Iterator(SchemaConversionRequest))

    def describe_metadata_model_creations_pages(input : DescribeMetadataModelCreationsMessage) : ::Iterator(DescribeMetadataModelCreationsResponse)
      Paginators::DescribeMetadataModelCreations.new(self, input)
    end

    define_kwargs_overload(:describe_metadata_model_creations_pages, DescribeMetadataModelCreationsMessage, ::Iterator(DescribeMetadataModelCreationsResponse))

    def describe_metadata_model_creations_each_item(input : DescribeMetadataModelCreationsMessage) : ::Iterator(SchemaConversionRequest)
      describe_metadata_model_creations_pages(input).flat_map do |page|
        page.requests || ::Array(SchemaConversionRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_metadata_model_creations_each_item, DescribeMetadataModelCreationsMessage, ::Iterator(SchemaConversionRequest))

    def describe_metadata_model_exports_as_script_pages(input : DescribeMetadataModelExportsAsScriptMessage) : ::Iterator(DescribeMetadataModelExportsAsScriptResponse)
      Paginators::DescribeMetadataModelExportsAsScript.new(self, input)
    end

    define_kwargs_overload(:describe_metadata_model_exports_as_script_pages, DescribeMetadataModelExportsAsScriptMessage, ::Iterator(DescribeMetadataModelExportsAsScriptResponse))

    def describe_metadata_model_exports_as_script_each_item(input : DescribeMetadataModelExportsAsScriptMessage) : ::Iterator(SchemaConversionRequest)
      describe_metadata_model_exports_as_script_pages(input).flat_map do |page|
        page.requests || ::Array(SchemaConversionRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_metadata_model_exports_as_script_each_item, DescribeMetadataModelExportsAsScriptMessage, ::Iterator(SchemaConversionRequest))

    def describe_metadata_model_exports_to_target_pages(input : DescribeMetadataModelExportsToTargetMessage) : ::Iterator(DescribeMetadataModelExportsToTargetResponse)
      Paginators::DescribeMetadataModelExportsToTarget.new(self, input)
    end

    define_kwargs_overload(:describe_metadata_model_exports_to_target_pages, DescribeMetadataModelExportsToTargetMessage, ::Iterator(DescribeMetadataModelExportsToTargetResponse))

    def describe_metadata_model_exports_to_target_each_item(input : DescribeMetadataModelExportsToTargetMessage) : ::Iterator(SchemaConversionRequest)
      describe_metadata_model_exports_to_target_pages(input).flat_map do |page|
        page.requests || ::Array(SchemaConversionRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_metadata_model_exports_to_target_each_item, DescribeMetadataModelExportsToTargetMessage, ::Iterator(SchemaConversionRequest))

    def describe_metadata_model_imports_pages(input : DescribeMetadataModelImportsMessage) : ::Iterator(DescribeMetadataModelImportsResponse)
      Paginators::DescribeMetadataModelImports.new(self, input)
    end

    define_kwargs_overload(:describe_metadata_model_imports_pages, DescribeMetadataModelImportsMessage, ::Iterator(DescribeMetadataModelImportsResponse))

    def describe_metadata_model_imports_each_item(input : DescribeMetadataModelImportsMessage) : ::Iterator(SchemaConversionRequest)
      describe_metadata_model_imports_pages(input).flat_map do |page|
        page.requests || ::Array(SchemaConversionRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_metadata_model_imports_each_item, DescribeMetadataModelImportsMessage, ::Iterator(SchemaConversionRequest))

    def describe_migration_projects_pages(input : DescribeMigrationProjectsMessage) : ::Iterator(DescribeMigrationProjectsResponse)
      Paginators::DescribeMigrationProjects.new(self, input)
    end

    define_kwargs_overload(:describe_migration_projects_pages, DescribeMigrationProjectsMessage, ::Iterator(DescribeMigrationProjectsResponse))

    def describe_migration_projects_each_item(input : DescribeMigrationProjectsMessage) : ::Iterator(MigrationProject)
      describe_migration_projects_pages(input).flat_map do |page|
        page.migration_projects || ::Array(MigrationProject?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_migration_projects_each_item, DescribeMigrationProjectsMessage, ::Iterator(MigrationProject))

    def describe_orderable_replication_instances_pages(input : DescribeOrderableReplicationInstancesMessage) : ::Iterator(DescribeOrderableReplicationInstancesResponse)
      Paginators::DescribeOrderableReplicationInstances.new(self, input)
    end

    define_kwargs_overload(:describe_orderable_replication_instances_pages, DescribeOrderableReplicationInstancesMessage, ::Iterator(DescribeOrderableReplicationInstancesResponse))

    def describe_orderable_replication_instances_each_item(input : DescribeOrderableReplicationInstancesMessage) : ::Iterator(OrderableReplicationInstance)
      describe_orderable_replication_instances_pages(input).flat_map do |page|
        page.orderable_replication_instances || ::Array(OrderableReplicationInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_orderable_replication_instances_each_item, DescribeOrderableReplicationInstancesMessage, ::Iterator(OrderableReplicationInstance))

    def describe_pending_maintenance_actions_pages(input : DescribePendingMaintenanceActionsMessage) : ::Iterator(DescribePendingMaintenanceActionsResponse)
      Paginators::DescribePendingMaintenanceActions.new(self, input)
    end

    define_kwargs_overload(:describe_pending_maintenance_actions_pages, DescribePendingMaintenanceActionsMessage, ::Iterator(DescribePendingMaintenanceActionsResponse))

    def describe_pending_maintenance_actions_each_item(input : DescribePendingMaintenanceActionsMessage) : ::Iterator(ResourcePendingMaintenanceActions)
      describe_pending_maintenance_actions_pages(input).flat_map do |page|
        page.pending_maintenance_actions || ::Array(ResourcePendingMaintenanceActions?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_pending_maintenance_actions_each_item, DescribePendingMaintenanceActionsMessage, ::Iterator(ResourcePendingMaintenanceActions))

    def describe_recommendation_limitations_pages(input : DescribeRecommendationLimitationsRequest) : ::Iterator(DescribeRecommendationLimitationsResponse)
      Paginators::DescribeRecommendationLimitations.new(self, input)
    end

    define_kwargs_overload(:describe_recommendation_limitations_pages, DescribeRecommendationLimitationsRequest, ::Iterator(DescribeRecommendationLimitationsResponse))

    def describe_recommendation_limitations_each_item(input : DescribeRecommendationLimitationsRequest) : ::Iterator(Limitation)
      describe_recommendation_limitations_pages(input).flat_map do |page|
        page.limitations || ::Array(Limitation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_recommendation_limitations_each_item, DescribeRecommendationLimitationsRequest, ::Iterator(Limitation))

    def describe_recommendations_pages(input : DescribeRecommendationsRequest) : ::Iterator(DescribeRecommendationsResponse)
      Paginators::DescribeRecommendations.new(self, input)
    end

    define_kwargs_overload(:describe_recommendations_pages, DescribeRecommendationsRequest, ::Iterator(DescribeRecommendationsResponse))

    def describe_recommendations_each_item(input : DescribeRecommendationsRequest) : ::Iterator(Recommendation)
      describe_recommendations_pages(input).flat_map do |page|
        page.recommendations || ::Array(Recommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_recommendations_each_item, DescribeRecommendationsRequest, ::Iterator(Recommendation))

    def describe_replication_configs_pages(input : DescribeReplicationConfigsMessage) : ::Iterator(DescribeReplicationConfigsResponse)
      Paginators::DescribeReplicationConfigs.new(self, input)
    end

    define_kwargs_overload(:describe_replication_configs_pages, DescribeReplicationConfigsMessage, ::Iterator(DescribeReplicationConfigsResponse))

    def describe_replication_configs_each_item(input : DescribeReplicationConfigsMessage) : ::Iterator(ReplicationConfig)
      describe_replication_configs_pages(input).flat_map do |page|
        page.replication_configs || ::Array(ReplicationConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_configs_each_item, DescribeReplicationConfigsMessage, ::Iterator(ReplicationConfig))

    def describe_replication_instances_pages(input : DescribeReplicationInstancesMessage) : ::Iterator(DescribeReplicationInstancesResponse)
      Paginators::DescribeReplicationInstances.new(self, input)
    end

    define_kwargs_overload(:describe_replication_instances_pages, DescribeReplicationInstancesMessage, ::Iterator(DescribeReplicationInstancesResponse))

    def describe_replication_instances_each_item(input : DescribeReplicationInstancesMessage) : ::Iterator(ReplicationInstance)
      describe_replication_instances_pages(input).flat_map do |page|
        page.replication_instances || ::Array(ReplicationInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_instances_each_item, DescribeReplicationInstancesMessage, ::Iterator(ReplicationInstance))

    def describe_replication_instance_task_logs_pages(input : DescribeReplicationInstanceTaskLogsMessage) : ::Iterator(DescribeReplicationInstanceTaskLogsResponse)
      Paginators::DescribeReplicationInstanceTaskLogs.new(self, input)
    end

    define_kwargs_overload(:describe_replication_instance_task_logs_pages, DescribeReplicationInstanceTaskLogsMessage, ::Iterator(DescribeReplicationInstanceTaskLogsResponse))

    def describe_replication_instance_task_logs_each_item(input : DescribeReplicationInstanceTaskLogsMessage) : ::Iterator(ReplicationInstanceTaskLog)
      describe_replication_instance_task_logs_pages(input).flat_map do |page|
        page.replication_instance_task_logs || ::Array(ReplicationInstanceTaskLog?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_instance_task_logs_each_item, DescribeReplicationInstanceTaskLogsMessage, ::Iterator(ReplicationInstanceTaskLog))

    def describe_replications_pages(input : DescribeReplicationsMessage) : ::Iterator(DescribeReplicationsResponse)
      Paginators::DescribeReplications.new(self, input)
    end

    define_kwargs_overload(:describe_replications_pages, DescribeReplicationsMessage, ::Iterator(DescribeReplicationsResponse))

    def describe_replications_each_item(input : DescribeReplicationsMessage) : ::Iterator(Replication)
      describe_replications_pages(input).flat_map do |page|
        page.replications || ::Array(Replication?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replications_each_item, DescribeReplicationsMessage, ::Iterator(Replication))

    def describe_replication_subnet_groups_pages(input : DescribeReplicationSubnetGroupsMessage) : ::Iterator(DescribeReplicationSubnetGroupsResponse)
      Paginators::DescribeReplicationSubnetGroups.new(self, input)
    end

    define_kwargs_overload(:describe_replication_subnet_groups_pages, DescribeReplicationSubnetGroupsMessage, ::Iterator(DescribeReplicationSubnetGroupsResponse))

    def describe_replication_subnet_groups_each_item(input : DescribeReplicationSubnetGroupsMessage) : ::Iterator(ReplicationSubnetGroup)
      describe_replication_subnet_groups_pages(input).flat_map do |page|
        page.replication_subnet_groups || ::Array(ReplicationSubnetGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_subnet_groups_each_item, DescribeReplicationSubnetGroupsMessage, ::Iterator(ReplicationSubnetGroup))

    def describe_replication_table_statistics_pages(input : DescribeReplicationTableStatisticsMessage) : ::Iterator(DescribeReplicationTableStatisticsResponse)
      Paginators::DescribeReplicationTableStatistics.new(self, input)
    end

    define_kwargs_overload(:describe_replication_table_statistics_pages, DescribeReplicationTableStatisticsMessage, ::Iterator(DescribeReplicationTableStatisticsResponse))

    def describe_replication_table_statistics_each_item(input : DescribeReplicationTableStatisticsMessage) : ::Iterator(TableStatistics)
      describe_replication_table_statistics_pages(input).flat_map do |page|
        page.replication_table_statistics || ::Array(TableStatistics?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_table_statistics_each_item, DescribeReplicationTableStatisticsMessage, ::Iterator(TableStatistics))

    def describe_replication_task_assessment_results_pages(input : DescribeReplicationTaskAssessmentResultsMessage) : ::Iterator(DescribeReplicationTaskAssessmentResultsResponse)
      Paginators::DescribeReplicationTaskAssessmentResults.new(self, input)
    end

    define_kwargs_overload(:describe_replication_task_assessment_results_pages, DescribeReplicationTaskAssessmentResultsMessage, ::Iterator(DescribeReplicationTaskAssessmentResultsResponse))

    def describe_replication_task_assessment_results_each_item(input : DescribeReplicationTaskAssessmentResultsMessage) : ::Iterator(ReplicationTaskAssessmentResult)
      describe_replication_task_assessment_results_pages(input).flat_map do |page|
        page.replication_task_assessment_results || ::Array(ReplicationTaskAssessmentResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_task_assessment_results_each_item, DescribeReplicationTaskAssessmentResultsMessage, ::Iterator(ReplicationTaskAssessmentResult))

    def describe_replication_task_assessment_runs_pages(input : DescribeReplicationTaskAssessmentRunsMessage) : ::Iterator(DescribeReplicationTaskAssessmentRunsResponse)
      Paginators::DescribeReplicationTaskAssessmentRuns.new(self, input)
    end

    define_kwargs_overload(:describe_replication_task_assessment_runs_pages, DescribeReplicationTaskAssessmentRunsMessage, ::Iterator(DescribeReplicationTaskAssessmentRunsResponse))

    def describe_replication_task_assessment_runs_each_item(input : DescribeReplicationTaskAssessmentRunsMessage) : ::Iterator(ReplicationTaskAssessmentRun)
      describe_replication_task_assessment_runs_pages(input).flat_map do |page|
        page.replication_task_assessment_runs || ::Array(ReplicationTaskAssessmentRun?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_task_assessment_runs_each_item, DescribeReplicationTaskAssessmentRunsMessage, ::Iterator(ReplicationTaskAssessmentRun))

    def describe_replication_task_individual_assessments_pages(input : DescribeReplicationTaskIndividualAssessmentsMessage) : ::Iterator(DescribeReplicationTaskIndividualAssessmentsResponse)
      Paginators::DescribeReplicationTaskIndividualAssessments.new(self, input)
    end

    define_kwargs_overload(:describe_replication_task_individual_assessments_pages, DescribeReplicationTaskIndividualAssessmentsMessage, ::Iterator(DescribeReplicationTaskIndividualAssessmentsResponse))

    def describe_replication_task_individual_assessments_each_item(input : DescribeReplicationTaskIndividualAssessmentsMessage) : ::Iterator(ReplicationTaskIndividualAssessment)
      describe_replication_task_individual_assessments_pages(input).flat_map do |page|
        page.replication_task_individual_assessments || ::Array(ReplicationTaskIndividualAssessment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_task_individual_assessments_each_item, DescribeReplicationTaskIndividualAssessmentsMessage, ::Iterator(ReplicationTaskIndividualAssessment))

    def describe_replication_tasks_pages(input : DescribeReplicationTasksMessage) : ::Iterator(DescribeReplicationTasksResponse)
      Paginators::DescribeReplicationTasks.new(self, input)
    end

    define_kwargs_overload(:describe_replication_tasks_pages, DescribeReplicationTasksMessage, ::Iterator(DescribeReplicationTasksResponse))

    def describe_replication_tasks_each_item(input : DescribeReplicationTasksMessage) : ::Iterator(ReplicationTask)
      describe_replication_tasks_pages(input).flat_map do |page|
        page.replication_tasks || ::Array(ReplicationTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_tasks_each_item, DescribeReplicationTasksMessage, ::Iterator(ReplicationTask))

    def describe_schemas_pages(input : DescribeSchemasMessage) : ::Iterator(DescribeSchemasResponse)
      Paginators::DescribeSchemas.new(self, input)
    end

    define_kwargs_overload(:describe_schemas_pages, DescribeSchemasMessage, ::Iterator(DescribeSchemasResponse))

    def describe_schemas_each_item(input : DescribeSchemasMessage) : ::Iterator(::String)
      describe_schemas_pages(input).flat_map do |page|
        page.schemas || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_schemas_each_item, DescribeSchemasMessage, ::Iterator(::String))

    def describe_table_statistics_pages(input : DescribeTableStatisticsMessage) : ::Iterator(DescribeTableStatisticsResponse)
      Paginators::DescribeTableStatistics.new(self, input)
    end

    define_kwargs_overload(:describe_table_statistics_pages, DescribeTableStatisticsMessage, ::Iterator(DescribeTableStatisticsResponse))

    def describe_table_statistics_each_item(input : DescribeTableStatisticsMessage) : ::Iterator(TableStatistics)
      describe_table_statistics_pages(input).flat_map do |page|
        page.table_statistics || ::Array(TableStatistics?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_table_statistics_each_item, DescribeTableStatisticsMessage, ::Iterator(TableStatistics))

    # Wait until testing connection succeeds.
    def wait_until_test_connection_succeeds(input : DescribeConnectionsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeConnectionsResponse
      AWS::Waiters.poll(
        waiter_name: "TestConnectionSucceeds",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeConnectionsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_connections(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.connections).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "successful" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.connections).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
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
      end.as(DescribeConnectionsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_test_connection_succeeds, DescribeConnectionsMessage, DescribeConnectionsResponse)

    # Wait until testing endpoint is deleted.
    def wait_until_endpoint_deleted(input : DescribeEndpointsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "EndpointDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeEndpointsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_endpoints(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundFault"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.endpoints).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "active" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.endpoints).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "creating" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_endpoint_deleted, DescribeEndpointsMessage, ::Nil)

    # Wait until DMS extension pack is associated.
    def wait_until_extension_pack_associated(input : DescribeExtensionPackAssociationsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeExtensionPackAssociationsResponse
      AWS::Waiters.poll(
        waiter_name: "ExtensionPackAssociated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeExtensionPackAssociationsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_extension_pack_associations(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeExtensionPackAssociationsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_extension_pack_associated, DescribeExtensionPackAssociationsMessage, DescribeExtensionPackAssociationsResponse)

    # Wait until DMS metadata model is assessed.
    def wait_until_metadata_model_assessed(input : DescribeMetadataModelAssessmentsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMetadataModelAssessmentsResponse
      AWS::Waiters.poll(
        waiter_name: "MetadataModelAssessed",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMetadataModelAssessmentsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_metadata_model_assessments(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeMetadataModelAssessmentsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_metadata_model_assessed, DescribeMetadataModelAssessmentsMessage, DescribeMetadataModelAssessmentsResponse)

    # Wait until DMS metadata model conversion is cancelled.
    def wait_until_metadata_model_conversion_cancelled(input : DescribeMetadataModelConversionsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMetadataModelConversionsResponse
      AWS::Waiters.poll(
        waiter_name: "MetadataModelConversionCancelled",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMetadataModelConversionsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_metadata_model_conversions(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "CANCELED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeMetadataModelConversionsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_metadata_model_conversion_cancelled, DescribeMetadataModelConversionsMessage, DescribeMetadataModelConversionsResponse)

    # Wait until DMS metadata model is converted.
    def wait_until_metadata_model_converted(input : DescribeMetadataModelConversionsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMetadataModelConversionsResponse
      AWS::Waiters.poll(
        waiter_name: "MetadataModelConverted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMetadataModelConversionsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_metadata_model_conversions(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeMetadataModelConversionsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_metadata_model_converted, DescribeMetadataModelConversionsMessage, DescribeMetadataModelConversionsResponse)

    # Wait until DMS metadata model is created.
    def wait_until_metadata_model_created(input : DescribeMetadataModelCreationsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMetadataModelCreationsResponse
      AWS::Waiters.poll(
        waiter_name: "MetadataModelCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMetadataModelCreationsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_metadata_model_creations(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeMetadataModelCreationsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_metadata_model_created, DescribeMetadataModelCreationsMessage, DescribeMetadataModelCreationsResponse)

    # Wait until DMS metadata model creation is cancelled.
    def wait_until_metadata_model_creation_cancelled(input : DescribeMetadataModelCreationsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMetadataModelCreationsResponse
      AWS::Waiters.poll(
        waiter_name: "MetadataModelCreationCancelled",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMetadataModelCreationsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_metadata_model_creations(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "CANCELED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeMetadataModelCreationsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_metadata_model_creation_cancelled, DescribeMetadataModelCreationsMessage, DescribeMetadataModelCreationsResponse)

    # Wait until DMS metadata model is exported as script.
    def wait_until_metadata_model_exported_as_script(input : DescribeMetadataModelExportsAsScriptMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMetadataModelExportsAsScriptResponse
      AWS::Waiters.poll(
        waiter_name: "MetadataModelExportedAsScript",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMetadataModelExportsAsScriptResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_metadata_model_exports_as_script(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeMetadataModelExportsAsScriptResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_metadata_model_exported_as_script, DescribeMetadataModelExportsAsScriptMessage, DescribeMetadataModelExportsAsScriptResponse)

    # Wait until DMS metadata model is exported to target.
    def wait_until_metadata_model_exported_to_target(input : DescribeMetadataModelExportsToTargetMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMetadataModelExportsToTargetResponse
      AWS::Waiters.poll(
        waiter_name: "MetadataModelExportedToTarget",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMetadataModelExportsToTargetResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_metadata_model_exports_to_target(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeMetadataModelExportsToTargetResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_metadata_model_exported_to_target, DescribeMetadataModelExportsToTargetMessage, DescribeMetadataModelExportsToTargetResponse)

    # Wait until DMS metadata model is imported.
    def wait_until_metadata_model_imported(input : DescribeMetadataModelImportsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMetadataModelImportsResponse
      AWS::Waiters.poll(
        waiter_name: "MetadataModelImported",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMetadataModelImportsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_metadata_model_imports(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.requests).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeMetadataModelImportsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_metadata_model_imported, DescribeMetadataModelImportsMessage, DescribeMetadataModelImportsResponse)

    # Wait until DMS replication instance is available.
    def wait_until_replication_instance_available(input : DescribeReplicationInstancesMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeReplicationInstancesResponse
      AWS::Waiters.poll(
        waiter_name: "ReplicationInstanceAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeReplicationInstancesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_replication_instances(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_instances).try(&.map { |__el| __el.try(&.replication_instance_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_instances).try(&.map { |__el| __el.try(&.replication_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_instances).try(&.map { |__el| __el.try(&.replication_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-credentials" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_instances).try(&.map { |__el| __el.try(&.replication_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-network" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_instances).try(&.map { |__el| __el.try(&.replication_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "inaccessible-encryption-credentials" }))))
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
      end.as(DescribeReplicationInstancesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_replication_instance_available, DescribeReplicationInstancesMessage, DescribeReplicationInstancesResponse)

    # Wait until DMS replication instance is deleted.
    def wait_until_replication_instance_deleted(input : DescribeReplicationInstancesMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ReplicationInstanceDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeReplicationInstancesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_replication_instances(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_instances).try(&.map { |__el| __el.try(&.replication_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundFault"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_replication_instance_deleted, DescribeReplicationInstancesMessage, ::Nil)

    # Wait until DMS replication task is deleted.
    def wait_until_replication_task_deleted(input : DescribeReplicationTasksMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ReplicationTaskDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeReplicationTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_replication_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "ready" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "creating" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "stopped" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "running" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundFault"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_replication_task_deleted, DescribeReplicationTasksMessage, ::Nil)

    # Wait until DMS replication task is ready.
    def wait_until_replication_task_ready(input : DescribeReplicationTasksMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeReplicationTasksResponse
      AWS::Waiters.poll(
        waiter_name: "ReplicationTaskReady",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeReplicationTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_replication_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "ready" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "starting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "running" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "stopping" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "stopped" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "modifying" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "testing" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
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
      end.as(DescribeReplicationTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_replication_task_ready, DescribeReplicationTasksMessage, DescribeReplicationTasksResponse)

    # Wait until DMS replication task is running.
    def wait_until_replication_task_running(input : DescribeReplicationTasksMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeReplicationTasksResponse
      AWS::Waiters.poll(
        waiter_name: "ReplicationTaskRunning",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeReplicationTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_replication_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "running" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "ready" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "creating" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "stopping" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "stopped" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "modifying" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "testing" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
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
      end.as(DescribeReplicationTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_replication_task_running, DescribeReplicationTasksMessage, DescribeReplicationTasksResponse)

    # Wait until DMS replication task is stopped.
    def wait_until_replication_task_stopped(input : DescribeReplicationTasksMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeReplicationTasksResponse
      AWS::Waiters.poll(
        waiter_name: "ReplicationTaskStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeReplicationTasksResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_replication_tasks(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "stopped" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "ready" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "creating" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "starting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "modifying" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "testing" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_tasks).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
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
      end.as(DescribeReplicationTasksResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_replication_task_stopped, DescribeReplicationTasksMessage, DescribeReplicationTasksResponse)
    OPERATIONS = {
      {name: :add_tags_to_resource, input: AddTagsToResourceMessage, output: AddTagsToResourceResponse, kind: :request},
      {name: :apply_pending_maintenance_action, input: ApplyPendingMaintenanceActionMessage, output: ApplyPendingMaintenanceActionResponse, kind: :request},
      {name: :batch_start_recommendations, input: BatchStartRecommendationsRequest, output: BatchStartRecommendationsResponse, kind: :request},
      {name: :cancel_metadata_model_conversion, input: CancelMetadataModelConversionMessage, output: CancelMetadataModelConversionResponse, kind: :request},
      {name: :cancel_metadata_model_creation, input: CancelMetadataModelCreationMessage, output: CancelMetadataModelCreationResponse, kind: :request},
      {name: :cancel_replication_task_assessment_run, input: CancelReplicationTaskAssessmentRunMessage, output: CancelReplicationTaskAssessmentRunResponse, kind: :request},
      {name: :create_data_migration, input: CreateDataMigrationMessage, output: CreateDataMigrationResponse, kind: :request},
      {name: :create_data_provider, input: CreateDataProviderMessage, output: CreateDataProviderResponse, kind: :request},
      {name: :create_endpoint, input: CreateEndpointMessage, output: CreateEndpointResponse, kind: :request},
      {name: :create_event_subscription, input: CreateEventSubscriptionMessage, output: CreateEventSubscriptionResponse, kind: :request},
      {name: :create_fleet_advisor_collector, input: CreateFleetAdvisorCollectorRequest, output: CreateFleetAdvisorCollectorResponse, kind: :request},
      {name: :create_instance_profile, input: CreateInstanceProfileMessage, output: CreateInstanceProfileResponse, kind: :request},
      {name: :create_migration_project, input: CreateMigrationProjectMessage, output: CreateMigrationProjectResponse, kind: :request},
      {name: :create_replication_config, input: CreateReplicationConfigMessage, output: CreateReplicationConfigResponse, kind: :request},
      {name: :create_replication_instance, input: CreateReplicationInstanceMessage, output: CreateReplicationInstanceResponse, kind: :request},
      {name: :create_replication_subnet_group, input: CreateReplicationSubnetGroupMessage, output: CreateReplicationSubnetGroupResponse, kind: :request},
      {name: :create_replication_task, input: CreateReplicationTaskMessage, output: CreateReplicationTaskResponse, kind: :request},
      {name: :delete_certificate, input: DeleteCertificateMessage, output: DeleteCertificateResponse, kind: :request},
      {name: :delete_connection, input: DeleteConnectionMessage, output: DeleteConnectionResponse, kind: :request},
      {name: :delete_data_migration, input: DeleteDataMigrationMessage, output: DeleteDataMigrationResponse, kind: :request},
      {name: :delete_data_provider, input: DeleteDataProviderMessage, output: DeleteDataProviderResponse, kind: :request},
      {name: :delete_endpoint, input: DeleteEndpointMessage, output: DeleteEndpointResponse, kind: :request},
      {name: :delete_event_subscription, input: DeleteEventSubscriptionMessage, output: DeleteEventSubscriptionResponse, kind: :request},
      {name: :delete_fleet_advisor_collector, input: DeleteCollectorRequest, output: Nil, kind: :request},
      {name: :delete_fleet_advisor_databases, input: DeleteFleetAdvisorDatabasesRequest, output: DeleteFleetAdvisorDatabasesResponse, kind: :request},
      {name: :delete_instance_profile, input: DeleteInstanceProfileMessage, output: DeleteInstanceProfileResponse, kind: :request},
      {name: :delete_migration_project, input: DeleteMigrationProjectMessage, output: DeleteMigrationProjectResponse, kind: :request},
      {name: :delete_replication_config, input: DeleteReplicationConfigMessage, output: DeleteReplicationConfigResponse, kind: :request},
      {name: :delete_replication_instance, input: DeleteReplicationInstanceMessage, output: DeleteReplicationInstanceResponse, kind: :request},
      {name: :delete_replication_subnet_group, input: DeleteReplicationSubnetGroupMessage, output: DeleteReplicationSubnetGroupResponse, kind: :request},
      {name: :delete_replication_task, input: DeleteReplicationTaskMessage, output: DeleteReplicationTaskResponse, kind: :request},
      {name: :delete_replication_task_assessment_run, input: DeleteReplicationTaskAssessmentRunMessage, output: DeleteReplicationTaskAssessmentRunResponse, kind: :request},
      {name: :describe_account_attributes, input: DescribeAccountAttributesMessage, output: DescribeAccountAttributesResponse, kind: :request},
      {name: :describe_applicable_individual_assessments, input: DescribeApplicableIndividualAssessmentsMessage, output: DescribeApplicableIndividualAssessmentsResponse, kind: :request},
      {name: :describe_certificates, input: DescribeCertificatesMessage, output: DescribeCertificatesResponse, kind: :request},
      {name: :describe_connections, input: DescribeConnectionsMessage, output: DescribeConnectionsResponse, kind: :request},
      {name: :describe_conversion_configuration, input: DescribeConversionConfigurationMessage, output: DescribeConversionConfigurationResponse, kind: :request},
      {name: :describe_data_migrations, input: DescribeDataMigrationsMessage, output: DescribeDataMigrationsResponse, kind: :request},
      {name: :describe_data_providers, input: DescribeDataProvidersMessage, output: DescribeDataProvidersResponse, kind: :request},
      {name: :describe_endpoints, input: DescribeEndpointsMessage, output: DescribeEndpointsResponse, kind: :request},
      {name: :describe_endpoint_settings, input: DescribeEndpointSettingsMessage, output: DescribeEndpointSettingsResponse, kind: :request},
      {name: :describe_endpoint_types, input: DescribeEndpointTypesMessage, output: DescribeEndpointTypesResponse, kind: :request},
      {name: :describe_engine_versions, input: DescribeEngineVersionsMessage, output: DescribeEngineVersionsResponse, kind: :request},
      {name: :describe_event_categories, input: DescribeEventCategoriesMessage, output: DescribeEventCategoriesResponse, kind: :request},
      {name: :describe_events, input: DescribeEventsMessage, output: DescribeEventsResponse, kind: :request},
      {name: :describe_event_subscriptions, input: DescribeEventSubscriptionsMessage, output: DescribeEventSubscriptionsResponse, kind: :request},
      {name: :describe_extension_pack_associations, input: DescribeExtensionPackAssociationsMessage, output: DescribeExtensionPackAssociationsResponse, kind: :request},
      {name: :describe_fleet_advisor_collectors, input: DescribeFleetAdvisorCollectorsRequest, output: DescribeFleetAdvisorCollectorsResponse, kind: :request},
      {name: :describe_fleet_advisor_databases, input: DescribeFleetAdvisorDatabasesRequest, output: DescribeFleetAdvisorDatabasesResponse, kind: :request},
      {name: :describe_fleet_advisor_lsa_analysis, input: DescribeFleetAdvisorLsaAnalysisRequest, output: DescribeFleetAdvisorLsaAnalysisResponse, kind: :request},
      {name: :describe_fleet_advisor_schema_object_summary, input: DescribeFleetAdvisorSchemaObjectSummaryRequest, output: DescribeFleetAdvisorSchemaObjectSummaryResponse, kind: :request},
      {name: :describe_fleet_advisor_schemas, input: DescribeFleetAdvisorSchemasRequest, output: DescribeFleetAdvisorSchemasResponse, kind: :request},
      {name: :describe_instance_profiles, input: DescribeInstanceProfilesMessage, output: DescribeInstanceProfilesResponse, kind: :request},
      {name: :describe_metadata_model, input: DescribeMetadataModelMessage, output: DescribeMetadataModelResponse, kind: :request},
      {name: :describe_metadata_model_assessments, input: DescribeMetadataModelAssessmentsMessage, output: DescribeMetadataModelAssessmentsResponse, kind: :request},
      {name: :describe_metadata_model_children, input: DescribeMetadataModelChildrenMessage, output: DescribeMetadataModelChildrenResponse, kind: :request},
      {name: :describe_metadata_model_conversions, input: DescribeMetadataModelConversionsMessage, output: DescribeMetadataModelConversionsResponse, kind: :request},
      {name: :describe_metadata_model_creations, input: DescribeMetadataModelCreationsMessage, output: DescribeMetadataModelCreationsResponse, kind: :request},
      {name: :describe_metadata_model_exports_as_script, input: DescribeMetadataModelExportsAsScriptMessage, output: DescribeMetadataModelExportsAsScriptResponse, kind: :request},
      {name: :describe_metadata_model_exports_to_target, input: DescribeMetadataModelExportsToTargetMessage, output: DescribeMetadataModelExportsToTargetResponse, kind: :request},
      {name: :describe_metadata_model_imports, input: DescribeMetadataModelImportsMessage, output: DescribeMetadataModelImportsResponse, kind: :request},
      {name: :describe_migration_projects, input: DescribeMigrationProjectsMessage, output: DescribeMigrationProjectsResponse, kind: :request},
      {name: :describe_orderable_replication_instances, input: DescribeOrderableReplicationInstancesMessage, output: DescribeOrderableReplicationInstancesResponse, kind: :request},
      {name: :describe_pending_maintenance_actions, input: DescribePendingMaintenanceActionsMessage, output: DescribePendingMaintenanceActionsResponse, kind: :request},
      {name: :describe_recommendation_limitations, input: DescribeRecommendationLimitationsRequest, output: DescribeRecommendationLimitationsResponse, kind: :request},
      {name: :describe_recommendations, input: DescribeRecommendationsRequest, output: DescribeRecommendationsResponse, kind: :request},
      {name: :describe_refresh_schemas_status, input: DescribeRefreshSchemasStatusMessage, output: DescribeRefreshSchemasStatusResponse, kind: :request},
      {name: :describe_replication_configs, input: DescribeReplicationConfigsMessage, output: DescribeReplicationConfigsResponse, kind: :request},
      {name: :describe_replication_instances, input: DescribeReplicationInstancesMessage, output: DescribeReplicationInstancesResponse, kind: :request},
      {name: :describe_replication_instance_task_logs, input: DescribeReplicationInstanceTaskLogsMessage, output: DescribeReplicationInstanceTaskLogsResponse, kind: :request},
      {name: :describe_replications, input: DescribeReplicationsMessage, output: DescribeReplicationsResponse, kind: :request},
      {name: :describe_replication_subnet_groups, input: DescribeReplicationSubnetGroupsMessage, output: DescribeReplicationSubnetGroupsResponse, kind: :request},
      {name: :describe_replication_table_statistics, input: DescribeReplicationTableStatisticsMessage, output: DescribeReplicationTableStatisticsResponse, kind: :request},
      {name: :describe_replication_task_assessment_results, input: DescribeReplicationTaskAssessmentResultsMessage, output: DescribeReplicationTaskAssessmentResultsResponse, kind: :request},
      {name: :describe_replication_task_assessment_runs, input: DescribeReplicationTaskAssessmentRunsMessage, output: DescribeReplicationTaskAssessmentRunsResponse, kind: :request},
      {name: :describe_replication_task_individual_assessments, input: DescribeReplicationTaskIndividualAssessmentsMessage, output: DescribeReplicationTaskIndividualAssessmentsResponse, kind: :request},
      {name: :describe_replication_tasks, input: DescribeReplicationTasksMessage, output: DescribeReplicationTasksResponse, kind: :request},
      {name: :describe_schemas, input: DescribeSchemasMessage, output: DescribeSchemasResponse, kind: :request},
      {name: :describe_table_statistics, input: DescribeTableStatisticsMessage, output: DescribeTableStatisticsResponse, kind: :request},
      {name: :export_metadata_model_assessment, input: ExportMetadataModelAssessmentMessage, output: ExportMetadataModelAssessmentResponse, kind: :request},
      {name: :get_target_selection_rules, input: GetTargetSelectionRulesMessage, output: GetTargetSelectionRulesResponse, kind: :request},
      {name: :import_certificate, input: ImportCertificateMessage, output: ImportCertificateResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceMessage, output: ListTagsForResourceResponse, kind: :request},
      {name: :modify_conversion_configuration, input: ModifyConversionConfigurationMessage, output: ModifyConversionConfigurationResponse, kind: :request},
      {name: :modify_data_migration, input: ModifyDataMigrationMessage, output: ModifyDataMigrationResponse, kind: :request},
      {name: :modify_data_provider, input: ModifyDataProviderMessage, output: ModifyDataProviderResponse, kind: :request},
      {name: :modify_endpoint, input: ModifyEndpointMessage, output: ModifyEndpointResponse, kind: :request},
      {name: :modify_event_subscription, input: ModifyEventSubscriptionMessage, output: ModifyEventSubscriptionResponse, kind: :request},
      {name: :modify_instance_profile, input: ModifyInstanceProfileMessage, output: ModifyInstanceProfileResponse, kind: :request},
      {name: :modify_migration_project, input: ModifyMigrationProjectMessage, output: ModifyMigrationProjectResponse, kind: :request},
      {name: :modify_replication_config, input: ModifyReplicationConfigMessage, output: ModifyReplicationConfigResponse, kind: :request},
      {name: :modify_replication_instance, input: ModifyReplicationInstanceMessage, output: ModifyReplicationInstanceResponse, kind: :request},
      {name: :modify_replication_subnet_group, input: ModifyReplicationSubnetGroupMessage, output: ModifyReplicationSubnetGroupResponse, kind: :request},
      {name: :modify_replication_task, input: ModifyReplicationTaskMessage, output: ModifyReplicationTaskResponse, kind: :request},
      {name: :move_replication_task, input: MoveReplicationTaskMessage, output: MoveReplicationTaskResponse, kind: :request},
      {name: :reboot_replication_instance, input: RebootReplicationInstanceMessage, output: RebootReplicationInstanceResponse, kind: :request},
      {name: :refresh_schemas, input: RefreshSchemasMessage, output: RefreshSchemasResponse, kind: :request},
      {name: :reload_replication_tables, input: ReloadReplicationTablesMessage, output: ReloadReplicationTablesResponse, kind: :request},
      {name: :reload_tables, input: ReloadTablesMessage, output: ReloadTablesResponse, kind: :request},
      {name: :remove_tags_from_resource, input: RemoveTagsFromResourceMessage, output: RemoveTagsFromResourceResponse, kind: :request},
      {name: :run_fleet_advisor_lsa_analysis, input: ::Nil, output: RunFleetAdvisorLsaAnalysisResponse, kind: :unit_input},
      {name: :start_data_migration, input: StartDataMigrationMessage, output: StartDataMigrationResponse, kind: :request},
      {name: :start_extension_pack_association, input: StartExtensionPackAssociationMessage, output: StartExtensionPackAssociationResponse, kind: :request},
      {name: :start_metadata_model_assessment, input: StartMetadataModelAssessmentMessage, output: StartMetadataModelAssessmentResponse, kind: :request},
      {name: :start_metadata_model_conversion, input: StartMetadataModelConversionMessage, output: StartMetadataModelConversionResponse, kind: :request},
      {name: :start_metadata_model_creation, input: StartMetadataModelCreationMessage, output: StartMetadataModelCreationResponse, kind: :request},
      {name: :start_metadata_model_export_as_script, input: StartMetadataModelExportAsScriptMessage, output: StartMetadataModelExportAsScriptResponse, kind: :request},
      {name: :start_metadata_model_export_to_target, input: StartMetadataModelExportToTargetMessage, output: StartMetadataModelExportToTargetResponse, kind: :request},
      {name: :start_metadata_model_import, input: StartMetadataModelImportMessage, output: StartMetadataModelImportResponse, kind: :request},
      {name: :start_recommendations, input: StartRecommendationsRequest, output: Nil, kind: :request},
      {name: :start_replication, input: StartReplicationMessage, output: StartReplicationResponse, kind: :request},
      {name: :start_replication_task, input: StartReplicationTaskMessage, output: StartReplicationTaskResponse, kind: :request},
      {name: :start_replication_task_assessment, input: StartReplicationTaskAssessmentMessage, output: StartReplicationTaskAssessmentResponse, kind: :request},
      {name: :start_replication_task_assessment_run, input: StartReplicationTaskAssessmentRunMessage, output: StartReplicationTaskAssessmentRunResponse, kind: :request},
      {name: :stop_data_migration, input: StopDataMigrationMessage, output: StopDataMigrationResponse, kind: :request},
      {name: :stop_replication, input: StopReplicationMessage, output: StopReplicationResponse, kind: :request},
      {name: :stop_replication_task, input: StopReplicationTaskMessage, output: StopReplicationTaskResponse, kind: :request},
      {name: :test_connection, input: TestConnectionMessage, output: TestConnectionResponse, kind: :request},
      {name: :update_subscriptions_to_event_bridge, input: UpdateSubscriptionsToEventBridgeMessage, output: UpdateSubscriptionsToEventBridgeResponse, kind: :request},
    }
  end
end
