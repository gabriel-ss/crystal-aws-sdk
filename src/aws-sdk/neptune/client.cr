require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::Neptune
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("rds", "2014-10-31", config, sdk_id: "Neptune")
    end

    # Associates an Identity and Access Management (IAM) role with an
    # Neptune DB cluster.
    query_operation add_role_to_db_cluster, "AddRoleToDBCluster", ::AWS::Neptune::AddRoleToDBClusterMessage, nil, return_type: Nil,
      errors: [DBClusterNotFoundFault, {DBClusterRoleAlreadyExistsFault, "DBClusterRoleAlreadyExists", "DBClusterRoleAlreadyExistsFault"}, {DBClusterRoleQuotaExceededFault, "DBClusterRoleQuotaExceeded", "DBClusterRoleQuotaExceededFault"}, InvalidDBClusterStateFault]

    # Adds a source identifier to an existing event notification
    # subscription.
    query_operation add_source_identifier_to_subscription, "AddSourceIdentifierToSubscription", ::AWS::Neptune::AddSourceIdentifierToSubscriptionMessage, ::AWS::Neptune::AddSourceIdentifierToSubscriptionResponse,
      errors: [{SourceNotFoundFault, "SourceNotFound", "SourceNotFoundFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Adds metadata tags to an Amazon Neptune resource. These tags can also
    # be used with cost allocation reporting to track cost associated with
    # Amazon Neptune resources, or used in a Condition statement in an IAM
    # policy for Amazon Neptune.
    query_operation add_tags_to_resource, "AddTagsToResource", ::AWS::Neptune::AddTagsToResourceMessage, nil, return_type: Nil,
      errors: [DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}]

    # Applies a pending maintenance action to a resource (for example, to a
    # DB instance).
    query_operation apply_pending_maintenance_action, "ApplyPendingMaintenanceAction", ::AWS::Neptune::ApplyPendingMaintenanceActionMessage, ::AWS::Neptune::ApplyPendingMaintenanceActionResponse,
      errors: [ResourceNotFoundFault]

    # Copies the specified DB cluster parameter group.
    query_operation copy_db_cluster_parameter_group, "CopyDBClusterParameterGroup", ::AWS::Neptune::CopyDBClusterParameterGroupMessage, ::AWS::Neptune::CopyDBClusterParameterGroupResponse,
      errors: [{DBParameterGroupAlreadyExistsFault, "DBParameterGroupAlreadyExists", "DBParameterGroupAlreadyExistsFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBParameterGroupQuotaExceededFault, "DBParameterGroupQuotaExceeded", "DBParameterGroupQuotaExceededFault"}]

    # Copies a snapshot of a DB cluster.
    #
    # To copy a DB cluster snapshot from a shared manual DB cluster
    # snapshot, `SourceDBClusterSnapshotIdentifier` must be the Amazon
    # Resource Name (ARN) of the shared DB cluster snapshot.
    query_operation copy_db_cluster_snapshot, "CopyDBClusterSnapshot", ::AWS::Neptune::CopyDBClusterSnapshotMessage, ::AWS::Neptune::CopyDBClusterSnapshotResponse,
      errors: [DBClusterSnapshotAlreadyExistsFault, DBClusterSnapshotNotFoundFault, InvalidDBClusterSnapshotStateFault, InvalidDBClusterStateFault, KMSKeyNotAccessibleFault, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}]

    # Copies the specified DB parameter group.
    query_operation copy_db_parameter_group, "CopyDBParameterGroup", ::AWS::Neptune::CopyDBParameterGroupMessage, ::AWS::Neptune::CopyDBParameterGroupResponse,
      errors: [{DBParameterGroupAlreadyExistsFault, "DBParameterGroupAlreadyExists", "DBParameterGroupAlreadyExistsFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBParameterGroupQuotaExceededFault, "DBParameterGroupQuotaExceeded", "DBParameterGroupQuotaExceededFault"}]

    # Creates a new Amazon Neptune DB cluster.
    #
    # You can use the `ReplicationSourceIdentifier` parameter to create the
    # DB cluster as a Read Replica of another DB cluster or Amazon Neptune
    # DB instance.
    #
    # Note that when you create a new cluster using `CreateDBCluster`
    # directly, deletion protection is disabled by default (when you create
    # a new production cluster in the console, deletion protection is
    # enabled by default). You can only delete a DB cluster if its
    # `DeletionProtection` field is set to `false`.
    query_operation create_db_cluster, "CreateDBCluster", ::AWS::Neptune::CreateDBClusterMessage, ::AWS::Neptune::CreateDBClusterResponse,
      errors: [DBClusterAlreadyExistsFault, DBClusterNotFoundFault, {DBClusterParameterGroupNotFoundFault, "DBClusterParameterGroupNotFound", "DBClusterParameterGroupNotFoundFault"}, DBClusterQuotaExceededFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, GlobalClusterNotFoundFault, {InsufficientStorageClusterCapacityFault, "InsufficientStorageClusterCapacity", "InsufficientStorageClusterCapacityFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, InvalidDBSubnetGroupStateFault, InvalidGlobalClusterStateFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, {NetworkTypeNotSupportedFault, "NetworkTypeNotSupported", "NetworkTypeNotSupportedFault"}, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}]

    # Creates a new custom endpoint and associates it with an Amazon Neptune
    # DB cluster.
    query_operation create_db_cluster_endpoint, "CreateDBClusterEndpoint", ::AWS::Neptune::CreateDBClusterEndpointMessage, ::AWS::Neptune::CreateDBClusterEndpointResponse,
      errors: [DBClusterEndpointAlreadyExistsFault, DBClusterEndpointQuotaExceededFault, DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Creates a new DB cluster parameter group.
    #
    # Parameters in a DB cluster parameter group apply to all of the
    # instances in a DB cluster.
    #
    # A DB cluster parameter group is initially created with the default
    # parameters for the database engine used by instances in the DB
    # cluster. To provide custom values for any of the parameters, you must
    # modify the group after creating it using
    # ModifyDBClusterParameterGroup. Once you've created a DB cluster
    # parameter group, you need to associate it with your DB cluster using
    # ModifyDBCluster. When you associate a new DB cluster parameter group
    # with a running DB cluster, you need to reboot the DB instances in the
    # DB cluster without failover for the new DB cluster parameter group and
    # associated settings to take effect.
    query_operation create_db_cluster_parameter_group, "CreateDBClusterParameterGroup", ::AWS::Neptune::CreateDBClusterParameterGroupMessage, ::AWS::Neptune::CreateDBClusterParameterGroupResponse,
      errors: [{DBParameterGroupAlreadyExistsFault, "DBParameterGroupAlreadyExists", "DBParameterGroupAlreadyExistsFault"}, {DBParameterGroupQuotaExceededFault, "DBParameterGroupQuotaExceeded", "DBParameterGroupQuotaExceededFault"}]

    # Creates a snapshot of a DB cluster.
    query_operation create_db_cluster_snapshot, "CreateDBClusterSnapshot", ::AWS::Neptune::CreateDBClusterSnapshotMessage, ::AWS::Neptune::CreateDBClusterSnapshotResponse,
      errors: [DBClusterNotFoundFault, DBClusterSnapshotAlreadyExistsFault, InvalidDBClusterSnapshotStateFault, InvalidDBClusterStateFault, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}]

    # Creates a new DB instance.
    query_operation create_db_instance, "CreateDBInstance", ::AWS::Neptune::CreateDBInstanceMessage, ::AWS::Neptune::CreateDBInstanceResponse,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, DBClusterNotFoundFault, {DBInstanceAlreadyExistsFault, "DBInstanceAlreadyExists", "DBInstanceAlreadyExistsFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, DomainNotFoundFault, {InstanceQuotaExceededFault, "InstanceQuotaExceeded", "InstanceQuotaExceededFault"}, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, InvalidDBClusterStateFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, OptionGroupNotFoundFault, ProvisionedIopsNotAvailableInAZFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}]

    # Creates a new DB parameter group.
    #
    # A DB parameter group is initially created with the default parameters
    # for the database engine used by the DB instance. To provide custom
    # values for any of the parameters, you must modify the group after
    # creating it using *ModifyDBParameterGroup*. Once you've created a DB
    # parameter group, you need to associate it with your DB instance using
    # *ModifyDBInstance*. When you associate a new DB parameter group with a
    # running DB instance, you need to reboot the DB instance without
    # failover for the new DB parameter group and associated settings to
    # take effect.
    #
    # **Important:**
    #
    # After you create a DB parameter group, you should wait at least 5
    # minutes before creating your first DB instance that uses that DB
    # parameter group as the default parameter group. This allows Amazon
    # Neptune to fully complete the create action before the parameter group
    # is used as the default for a new DB instance. This is especially
    # important for parameters that are critical when creating the default
    # database for a DB instance, such as the character set for the default
    # database defined by the `character_set_database` parameter. You can
    # use the *Parameter Groups* option of the Amazon Neptune console or the
    # *DescribeDBParameters* command to verify that your DB parameter group
    # has been created or modified.
    query_operation create_db_parameter_group, "CreateDBParameterGroup", ::AWS::Neptune::CreateDBParameterGroupMessage, ::AWS::Neptune::CreateDBParameterGroupResponse,
      errors: [{DBParameterGroupAlreadyExistsFault, "DBParameterGroupAlreadyExists", "DBParameterGroupAlreadyExistsFault"}, {DBParameterGroupQuotaExceededFault, "DBParameterGroupQuotaExceeded", "DBParameterGroupQuotaExceededFault"}]

    # Creates a new DB subnet group. DB subnet groups must contain at least
    # one subnet in at least two AZs in the Amazon Region.
    query_operation create_db_subnet_group, "CreateDBSubnetGroup", ::AWS::Neptune::CreateDBSubnetGroupMessage, ::AWS::Neptune::CreateDBSubnetGroupResponse,
      errors: [{DBSubnetGroupAlreadyExistsFault, "DBSubnetGroupAlreadyExists", "DBSubnetGroupAlreadyExistsFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, {DBSubnetGroupQuotaExceededFault, "DBSubnetGroupQuotaExceeded", "DBSubnetGroupQuotaExceededFault"}, DBSubnetQuotaExceededFault, InvalidSubnet]

    # Creates an event notification subscription. This action requires a
    # topic ARN (Amazon Resource Name) created by either the Neptune
    # console, the SNS console, or the SNS API. To obtain an ARN with SNS,
    # you must create a topic in Amazon SNS and subscribe to the topic. The
    # ARN is displayed in the SNS console.
    #
    # You can specify the type of source (SourceType) you want to be
    # notified of, provide a list of Neptune sources (SourceIds) that
    # triggers the events, and provide a list of event categories
    # (EventCategories) for events you want to be notified of. For example,
    # you can specify SourceType = db-instance, SourceIds = mydbinstance1,
    # mydbinstance2 and EventCategories = Availability, Backup.
    #
    # If you specify both the SourceType and SourceIds, such as SourceType =
    # db-instance and SourceIdentifier = myDBInstance1, you are notified of
    # all the db-instance events for the specified source. If you specify a
    # SourceType but do not specify a SourceIdentifier, you receive notice
    # of the events for that source type for all your Neptune sources. If
    # you do not specify either the SourceType nor the SourceIdentifier, you
    # are notified of events generated from all Neptune sources belonging to
    # your customer account.
    query_operation create_event_subscription, "CreateEventSubscription", ::AWS::Neptune::CreateEventSubscriptionMessage, ::AWS::Neptune::CreateEventSubscriptionResponse,
      errors: [{EventSubscriptionQuotaExceededFault, "EventSubscriptionQuotaExceeded", "EventSubscriptionQuotaExceededFault"}, {SNSInvalidTopicFault, "SNSInvalidTopic", "SNSInvalidTopicFault"}, {SNSNoAuthorizationFault, "SNSNoAuthorization", "SNSNoAuthorizationFault"}, {SNSTopicArnNotFoundFault, "SNSTopicArnNotFound", "SNSTopicArnNotFoundFault"}, {SourceNotFoundFault, "SourceNotFound", "SourceNotFoundFault"}, {SubscriptionAlreadyExistFault, "SubscriptionAlreadyExist", "SubscriptionAlreadyExistFault"}, {SubscriptionCategoryNotFoundFault, "SubscriptionCategoryNotFound", "SubscriptionCategoryNotFoundFault"}]

    # Creates a Neptune global database spread across multiple Amazon
    # Regions. The global database contains a single primary cluster with
    # read-write capability, and read-only secondary clusters that receive
    # data from the primary cluster through high-speed replication performed
    # by the Neptune storage subsystem.
    #
    # You can create a global database that is initially empty, and then add
    # a primary cluster and secondary clusters to it, or you can specify an
    # existing Neptune cluster during the create operation to become the
    # primary cluster of the global database.
    query_operation create_global_cluster, "CreateGlobalCluster", ::AWS::Neptune::CreateGlobalClusterMessage, ::AWS::Neptune::CreateGlobalClusterResponse,
      errors: [DBClusterNotFoundFault, GlobalClusterAlreadyExistsFault, GlobalClusterQuotaExceededFault, InvalidDBClusterStateFault]

    # The DeleteDBCluster action deletes a previously provisioned DB
    # cluster. When you delete a DB cluster, all automated backups for that
    # DB cluster are deleted and can't be recovered. Manual DB cluster
    # snapshots of the specified DB cluster are not deleted.
    #
    # Note that the DB Cluster cannot be deleted if deletion protection is
    # enabled. To delete it, you must first set its `DeletionProtection`
    # field to `False`.
    query_operation delete_db_cluster, "DeleteDBCluster", ::AWS::Neptune::DeleteDBClusterMessage, ::AWS::Neptune::DeleteDBClusterResponse,
      errors: [DBClusterNotFoundFault, DBClusterSnapshotAlreadyExistsFault, InvalidDBClusterSnapshotStateFault, InvalidDBClusterStateFault, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}]

    # Deletes a custom endpoint and removes it from an Amazon Neptune DB
    # cluster.
    query_operation delete_db_cluster_endpoint, "DeleteDBClusterEndpoint", ::AWS::Neptune::DeleteDBClusterEndpointMessage, ::AWS::Neptune::DeleteDBClusterEndpointResponse,
      errors: [DBClusterEndpointNotFoundFault, InvalidDBClusterEndpointStateFault, InvalidDBClusterStateFault]

    # Deletes a specified DB cluster parameter group. The DB cluster
    # parameter group to be deleted can't be associated with any DB
    # clusters.
    query_operation delete_db_cluster_parameter_group, "DeleteDBClusterParameterGroup", ::AWS::Neptune::DeleteDBClusterParameterGroupMessage, nil, return_type: Nil,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Deletes a DB cluster snapshot. If the snapshot is being copied, the
    # copy operation is terminated.
    #
    # **Note:**
    #
    # The DB cluster snapshot must be in the `available` state to be
    # deleted.
    query_operation delete_db_cluster_snapshot, "DeleteDBClusterSnapshot", ::AWS::Neptune::DeleteDBClusterSnapshotMessage, ::AWS::Neptune::DeleteDBClusterSnapshotResponse,
      errors: [DBClusterSnapshotNotFoundFault, InvalidDBClusterSnapshotStateFault]

    # The DeleteDBInstance action deletes a previously provisioned DB
    # instance. When you delete a DB instance, all automated backups for
    # that instance are deleted and can't be recovered. Manual DB snapshots
    # of the DB instance to be deleted by `DeleteDBInstance` are not
    # deleted.
    #
    # If you request a final DB snapshot the status of the Amazon Neptune DB
    # instance is `deleting` until the DB snapshot is created. The API
    # action `DescribeDBInstance` is used to monitor the status of this
    # operation. The action can't be canceled or reverted once submitted.
    #
    # Note that when a DB instance is in a failure state and has a status of
    # `failed`, `incompatible-restore`, or `incompatible-network`, you can
    # only delete it when the `SkipFinalSnapshot` parameter is set to
    # `true`.
    #
    # You can't delete a DB instance if it is the only instance in the DB
    # cluster, or if it has deletion protection enabled.
    query_operation delete_db_instance, "DeleteDBInstance", ::AWS::Neptune::DeleteDBInstanceMessage, ::AWS::Neptune::DeleteDBInstanceResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBSnapshotAlreadyExistsFault, "DBSnapshotAlreadyExists", "DBSnapshotAlreadyExistsFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}]

    # Deletes a specified DBParameterGroup. The DBParameterGroup to be
    # deleted can't be associated with any DB instances.
    query_operation delete_db_parameter_group, "DeleteDBParameterGroup", ::AWS::Neptune::DeleteDBParameterGroupMessage, nil, return_type: Nil,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Deletes a DB subnet group.
    #
    # **Note:**
    #
    # The specified database subnet group must not be associated with any DB
    # instances.
    query_operation delete_db_subnet_group, "DeleteDBSubnetGroup", ::AWS::Neptune::DeleteDBSubnetGroupMessage, nil, return_type: Nil,
      errors: [DBSubnetGroupNotFoundFault, InvalidDBSubnetGroupStateFault, InvalidDBSubnetStateFault]

    # Deletes an event notification subscription.
    query_operation delete_event_subscription, "DeleteEventSubscription", ::AWS::Neptune::DeleteEventSubscriptionMessage, ::AWS::Neptune::DeleteEventSubscriptionResponse,
      errors: [{InvalidEventSubscriptionStateFault, "InvalidEventSubscriptionState", "InvalidEventSubscriptionStateFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Deletes a global database. The primary and all secondary clusters must
    # already be detached or deleted first.
    query_operation delete_global_cluster, "DeleteGlobalCluster", ::AWS::Neptune::DeleteGlobalClusterMessage, ::AWS::Neptune::DeleteGlobalClusterResponse,
      errors: [GlobalClusterNotFoundFault, InvalidGlobalClusterStateFault]

    # Returns information about endpoints for an Amazon Neptune DB cluster.
    #
    # **Note:**
    #
    # This operation can also return information for Amazon RDS clusters and
    # Amazon DocDB clusters.
    query_operation describe_db_cluster_endpoints, "DescribeDBClusterEndpoints", ::AWS::Neptune::DescribeDBClusterEndpointsMessage, ::AWS::Neptune::DBClusterEndpointMessage,
      errors: [DBClusterNotFoundFault]

    # Returns a list of `DBClusterParameterGroup` descriptions. If a
    # `DBClusterParameterGroupName` parameter is specified, the list will
    # contain only the description of the specified DB cluster parameter
    # group.
    query_operation describe_db_cluster_parameter_groups, "DescribeDBClusterParameterGroups", ::AWS::Neptune::DescribeDBClusterParameterGroupsMessage, ::AWS::Neptune::DBClusterParameterGroupsMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}]

    # Returns the detailed parameter list for a particular DB cluster
    # parameter group.
    query_operation describe_db_cluster_parameters, "DescribeDBClusterParameters", ::AWS::Neptune::DescribeDBClusterParametersMessage, ::AWS::Neptune::DBClusterParameterGroupDetails,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}]

    # Returns information about provisioned DB clusters, and supports
    # pagination.
    #
    # **Note:**
    #
    # This operation can also return information for Amazon RDS clusters and
    # Amazon DocDB clusters.
    query_operation describe_db_clusters, "DescribeDBClusters", ::AWS::Neptune::DescribeDBClustersMessage, ::AWS::Neptune::DBClusterMessage,
      errors: [DBClusterNotFoundFault]

    # Returns a list of DB cluster snapshot attribute names and values for a
    # manual DB cluster snapshot.
    #
    # When sharing snapshots with other Amazon accounts,
    # `DescribeDBClusterSnapshotAttributes` returns the `restore` attribute
    # and a list of IDs for the Amazon accounts that are authorized to copy
    # or restore the manual DB cluster snapshot. If `all` is included in the
    # list of values for the `restore` attribute, then the manual DB cluster
    # snapshot is public and can be copied or restored by all Amazon
    # accounts.
    #
    # To add or remove access for an Amazon account to copy or restore a
    # manual DB cluster snapshot, or to make the manual DB cluster snapshot
    # public or private, use the ModifyDBClusterSnapshotAttribute API
    # action.
    query_operation describe_db_cluster_snapshot_attributes, "DescribeDBClusterSnapshotAttributes", ::AWS::Neptune::DescribeDBClusterSnapshotAttributesMessage, ::AWS::Neptune::DescribeDBClusterSnapshotAttributesResponse,
      errors: [DBClusterSnapshotNotFoundFault]

    # Returns information about DB cluster snapshots. This API action
    # supports pagination.
    query_operation describe_db_cluster_snapshots, "DescribeDBClusterSnapshots", ::AWS::Neptune::DescribeDBClusterSnapshotsMessage, ::AWS::Neptune::DBClusterSnapshotMessage,
      errors: [DBClusterSnapshotNotFoundFault]

    # Returns a list of the available DB engines.
    query_operation describe_db_engine_versions, "DescribeDBEngineVersions", ::AWS::Neptune::DescribeDBEngineVersionsMessage, ::AWS::Neptune::DBEngineVersionMessage

    # Returns information about provisioned instances, and supports
    # pagination.
    #
    # **Note:**
    #
    # This operation can also return information for Amazon RDS instances
    # and Amazon DocDB instances.
    query_operation describe_db_instances, "DescribeDBInstances", ::AWS::Neptune::DescribeDBInstancesMessage, ::AWS::Neptune::DBInstanceMessage,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}]

    # Returns a list of `DBParameterGroup` descriptions. If a
    # `DBParameterGroupName` is specified, the list will contain only the
    # description of the specified DB parameter group.
    query_operation describe_db_parameter_groups, "DescribeDBParameterGroups", ::AWS::Neptune::DescribeDBParameterGroupsMessage, ::AWS::Neptune::DBParameterGroupsMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}]

    # Returns the detailed parameter list for a particular DB parameter
    # group.
    query_operation describe_db_parameters, "DescribeDBParameters", ::AWS::Neptune::DescribeDBParametersMessage, ::AWS::Neptune::DBParameterGroupDetails,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}]

    # Returns a list of DBSubnetGroup descriptions. If a DBSubnetGroupName
    # is specified, the list will contain only the descriptions of the
    # specified DBSubnetGroup.
    #
    # For an overview of CIDR ranges, go to the [Wikipedia
    # Tutorial](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
    query_operation describe_db_subnet_groups, "DescribeDBSubnetGroups", ::AWS::Neptune::DescribeDBSubnetGroupsMessage, ::AWS::Neptune::DBSubnetGroupMessage,
      errors: [DBSubnetGroupNotFoundFault]

    # Returns the default engine and system parameter information for the
    # cluster database engine.
    query_operation describe_engine_default_cluster_parameters, "DescribeEngineDefaultClusterParameters", ::AWS::Neptune::DescribeEngineDefaultClusterParametersMessage, ::AWS::Neptune::DescribeEngineDefaultClusterParametersResponse

    # Returns the default engine and system parameter information for the
    # specified database engine.
    query_operation describe_engine_default_parameters, "DescribeEngineDefaultParameters", ::AWS::Neptune::DescribeEngineDefaultParametersMessage, ::AWS::Neptune::DescribeEngineDefaultParametersResponse

    # Displays a list of categories for all event source types, or, if
    # specified, for a specified source type.
    query_operation describe_event_categories, "DescribeEventCategories", ::AWS::Neptune::DescribeEventCategoriesMessage, ::AWS::Neptune::EventCategoriesMessage

    # Returns events related to DB instances, DB security groups, DB
    # snapshots, and DB parameter groups for the past 14 days. Events
    # specific to a particular DB instance, DB security group, database
    # snapshot, or DB parameter group can be obtained by providing the name
    # as a parameter. By default, the past hour of events are returned.
    query_operation describe_events, "DescribeEvents", ::AWS::Neptune::DescribeEventsMessage, ::AWS::Neptune::EventsMessage

    # Lists all the subscription descriptions for a customer account. The
    # description for a subscription includes SubscriptionName, SNSTopicARN,
    # CustomerID, SourceType, SourceID, CreationTime, and Status.
    #
    # If you specify a SubscriptionName, lists the description for that
    # subscription.
    query_operation describe_event_subscriptions, "DescribeEventSubscriptions", ::AWS::Neptune::DescribeEventSubscriptionsMessage, ::AWS::Neptune::EventSubscriptionsMessage,
      errors: [{SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Returns information about Neptune global database clusters. This API
    # supports pagination.
    query_operation describe_global_clusters, "DescribeGlobalClusters", ::AWS::Neptune::DescribeGlobalClustersMessage, ::AWS::Neptune::GlobalClustersMessage,
      errors: [GlobalClusterNotFoundFault]

    # Returns a list of orderable DB instance options for the specified
    # engine.
    query_operation describe_orderable_db_instance_options, "DescribeOrderableDBInstanceOptions", ::AWS::Neptune::DescribeOrderableDBInstanceOptionsMessage, ::AWS::Neptune::OrderableDBInstanceOptionsMessage

    # Returns a list of resources (for example, DB instances) that have at
    # least one pending maintenance action.
    query_operation describe_pending_maintenance_actions, "DescribePendingMaintenanceActions", ::AWS::Neptune::DescribePendingMaintenanceActionsMessage, ::AWS::Neptune::PendingMaintenanceActionsMessage,
      errors: [ResourceNotFoundFault]

    # Describes the properties of specific platform versions for Neptune
    # Serverless.
    query_operation describe_serverless_v2_platform_versions, "DescribeServerlessV2PlatformVersions", ::AWS::Neptune::DescribeServerlessV2PlatformVersionsMessage, ::AWS::Neptune::ServerlessV2PlatformVersionsMessage

    # You can call DescribeValidDBInstanceModifications to learn what
    # modifications you can make to your DB instance. You can use this
    # information when you call ModifyDBInstance.
    query_operation describe_valid_db_instance_modifications, "DescribeValidDBInstanceModifications", ::AWS::Neptune::DescribeValidDBInstanceModificationsMessage, ::AWS::Neptune::DescribeValidDBInstanceModificationsResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Forces a failover for a DB cluster.
    #
    # A failover for a DB cluster promotes one of the Read Replicas
    # (read-only instances) in the DB cluster to be the primary instance
    # (the cluster writer).
    #
    # Amazon Neptune will automatically fail over to a Read Replica, if one
    # exists, when the primary instance fails. You can force a failover when
    # you want to simulate a failure of a primary instance for testing.
    # Because each instance in a DB cluster has its own endpoint address,
    # you will need to clean up and re-establish any existing connections
    # that use those endpoint addresses when the failover is complete.
    query_operation failover_db_cluster, "FailoverDBCluster", ::AWS::Neptune::FailoverDBClusterMessage, ::AWS::Neptune::FailoverDBClusterResponse,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Initiates the failover process for a Neptune global database.
    #
    # A failover for a Neptune global database promotes one of secondary
    # read-only DB clusters to be the primary DB cluster and demotes the
    # primary DB cluster to being a secondary (read-only) DB cluster. In
    # other words, the role of the current primary DB cluster and the
    # selected target secondary DB cluster are switched. The selected
    # secondary DB cluster assumes full read/write capabilities for the
    # Neptune global database.
    #
    # **Note:**
    #
    # This action applies **only** to Neptune global databases. This action
    # is only intended for use on healthy Neptune global databases with
    # healthy Neptune DB clusters and no region-wide outages, to test
    # disaster recovery scenarios or to reconfigure the global database
    # topology.
    query_operation failover_global_cluster, "FailoverGlobalCluster", ::AWS::Neptune::FailoverGlobalClusterMessage, ::AWS::Neptune::FailoverGlobalClusterResponse,
      errors: [DBClusterNotFoundFault, GlobalClusterNotFoundFault, InvalidDBClusterStateFault, InvalidGlobalClusterStateFault]

    # Lists all tags on an Amazon Neptune resource.
    query_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Neptune::ListTagsForResourceMessage, ::AWS::Neptune::TagListMessage,
      errors: [DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}]

    # Modify a setting for a DB cluster. You can change one or more database
    # configuration parameters by specifying these parameters and the new
    # values in the request.
    query_operation modify_db_cluster, "ModifyDBCluster", ::AWS::Neptune::ModifyDBClusterMessage, ::AWS::Neptune::ModifyDBClusterResponse,
      errors: [DBClusterAlreadyExistsFault, DBClusterNotFoundFault, {DBClusterParameterGroupNotFoundFault, "DBClusterParameterGroupNotFound", "DBClusterParameterGroupNotFoundFault"}, DBSubnetGroupNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {InvalidDBSecurityGroupStateFault, "InvalidDBSecurityGroupState", "InvalidDBSecurityGroupStateFault"}, InvalidDBSubnetGroupStateFault, InvalidSubnet, InvalidVPCNetworkStateFault, {NetworkTypeNotSupportedFault, "NetworkTypeNotSupported", "NetworkTypeNotSupportedFault"}, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}]

    # Modifies the properties of an endpoint in an Amazon Neptune DB
    # cluster.
    query_operation modify_db_cluster_endpoint, "ModifyDBClusterEndpoint", ::AWS::Neptune::ModifyDBClusterEndpointMessage, ::AWS::Neptune::ModifyDBClusterEndpointResponse,
      errors: [DBClusterEndpointNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, InvalidDBClusterEndpointStateFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Modifies the parameters of a DB cluster parameter group. To modify
    # more than one parameter, submit a list of the following:
    # `ParameterName`, `ParameterValue`, and `ApplyMethod`. A maximum of 20
    # parameters can be modified in a single request.
    #
    # **Note:**
    #
    # Changes to dynamic parameters are applied immediately. Changes to
    # static parameters require a reboot without failover to the DB cluster
    # associated with the parameter group before the change can take effect.
    #
    # **Important:**
    #
    # After you create a DB cluster parameter group, you should wait at
    # least 5 minutes before creating your first DB cluster that uses that
    # DB cluster parameter group as the default parameter group. This allows
    # Amazon Neptune to fully complete the create action before the
    # parameter group is used as the default for a new DB cluster. This is
    # especially important for parameters that are critical when creating
    # the default database for a DB cluster, such as the character set for
    # the default database defined by the `character_set_database`
    # parameter. You can use the *Parameter Groups* option of the Amazon
    # Neptune console or the DescribeDBClusterParameters command to verify
    # that your DB cluster parameter group has been created or modified.
    query_operation modify_db_cluster_parameter_group, "ModifyDBClusterParameterGroup", ::AWS::Neptune::ModifyDBClusterParameterGroupMessage, ::AWS::Neptune::DBClusterParameterGroupNameMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Adds an attribute and values to, or removes an attribute and values
    # from, a manual DB cluster snapshot.
    #
    # To share a manual DB cluster snapshot with other Amazon accounts,
    # specify `restore` as the `AttributeName` and use the `ValuesToAdd`
    # parameter to add a list of IDs of the Amazon accounts that are
    # authorized to restore the manual DB cluster snapshot. Use the value
    # `all` to make the manual DB cluster snapshot public, which means that
    # it can be copied or restored by all Amazon accounts. Do not add the
    # `all` value for any manual DB cluster snapshots that contain private
    # information that you don't want available to all Amazon accounts. If a
    # manual DB cluster snapshot is encrypted, it can be shared, but only by
    # specifying a list of authorized Amazon account IDs for the
    # `ValuesToAdd` parameter. You can't use `all` as a value for that
    # parameter in this case.
    #
    # To view which Amazon accounts have access to copy or restore a manual
    # DB cluster snapshot, or whether a manual DB cluster snapshot public or
    # private, use the DescribeDBClusterSnapshotAttributes API action.
    query_operation modify_db_cluster_snapshot_attribute, "ModifyDBClusterSnapshotAttribute", ::AWS::Neptune::ModifyDBClusterSnapshotAttributeMessage, ::AWS::Neptune::ModifyDBClusterSnapshotAttributeResponse,
      errors: [DBClusterSnapshotNotFoundFault, InvalidDBClusterSnapshotStateFault, {SharedSnapshotQuotaExceededFault, "SharedSnapshotQuotaExceeded", "SharedSnapshotQuotaExceededFault"}]

    # Modifies settings for a DB instance. You can change one or more
    # database configuration parameters by specifying these parameters and
    # the new values in the request. To learn what modifications you can
    # make to your DB instance, call DescribeValidDBInstanceModifications
    # before you call ModifyDBInstance.
    query_operation modify_db_instance, "ModifyDBInstance", ::AWS::Neptune::ModifyDBInstanceMessage, ::AWS::Neptune::ModifyDBInstanceResponse,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, {CertificateNotFoundFault, "CertificateNotFound", "CertificateNotFoundFault"}, {DBInstanceAlreadyExistsFault, "DBInstanceAlreadyExists", "DBInstanceAlreadyExistsFault"}, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, {DBUpgradeDependencyFailureFault, "DBUpgradeDependencyFailure", "DBUpgradeDependencyFailureFault"}, DomainNotFoundFault, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {InvalidDBSecurityGroupStateFault, "InvalidDBSecurityGroupState", "InvalidDBSecurityGroupStateFault"}, InvalidVPCNetworkStateFault, OptionGroupNotFoundFault, ProvisionedIopsNotAvailableInAZFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}]

    # Modifies the parameters of a DB parameter group. To modify more than
    # one parameter, submit a list of the following: `ParameterName`,
    # `ParameterValue`, and `ApplyMethod`. A maximum of 20 parameters can be
    # modified in a single request.
    #
    # **Note:**
    #
    # Changes to dynamic parameters are applied immediately. Changes to
    # static parameters require a reboot without failover to the DB instance
    # associated with the parameter group before the change can take effect.
    #
    # **Important:**
    #
    # After you modify a DB parameter group, you should wait at least 5
    # minutes before creating your first DB instance that uses that DB
    # parameter group as the default parameter group. This allows Amazon
    # Neptune to fully complete the modify action before the parameter group
    # is used as the default for a new DB instance. This is especially
    # important for parameters that are critical when creating the default
    # database for a DB instance, such as the character set for the default
    # database defined by the `character_set_database` parameter. You can
    # use the *Parameter Groups* option of the Amazon Neptune console or the
    # *DescribeDBParameters* command to verify that your DB parameter group
    # has been created or modified.
    query_operation modify_db_parameter_group, "ModifyDBParameterGroup", ::AWS::Neptune::ModifyDBParameterGroupMessage, ::AWS::Neptune::DBParameterGroupNameMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Modifies an existing DB subnet group. DB subnet groups must contain at
    # least one subnet in at least two AZs in the Amazon Region.
    query_operation modify_db_subnet_group, "ModifyDBSubnetGroup", ::AWS::Neptune::ModifyDBSubnetGroupMessage, ::AWS::Neptune::ModifyDBSubnetGroupResponse,
      errors: [DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, DBSubnetQuotaExceededFault, InvalidSubnet, SubnetAlreadyInUse]

    # Modifies an existing event notification subscription. Note that you
    # can't modify the source identifiers using this call; to change source
    # identifiers for a subscription, use the
    # AddSourceIdentifierToSubscription and
    # RemoveSourceIdentifierFromSubscription calls.
    #
    # You can see a list of the event categories for a given SourceType by
    # using the **DescribeEventCategories** action.
    query_operation modify_event_subscription, "ModifyEventSubscription", ::AWS::Neptune::ModifyEventSubscriptionMessage, ::AWS::Neptune::ModifyEventSubscriptionResponse,
      errors: [{EventSubscriptionQuotaExceededFault, "EventSubscriptionQuotaExceeded", "EventSubscriptionQuotaExceededFault"}, {SNSInvalidTopicFault, "SNSInvalidTopic", "SNSInvalidTopicFault"}, {SNSNoAuthorizationFault, "SNSNoAuthorization", "SNSNoAuthorizationFault"}, {SNSTopicArnNotFoundFault, "SNSTopicArnNotFound", "SNSTopicArnNotFoundFault"}, {SubscriptionCategoryNotFoundFault, "SubscriptionCategoryNotFound", "SubscriptionCategoryNotFoundFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Modify a setting for an Amazon Neptune global cluster. You can change
    # one or more database configuration parameters by specifying these
    # parameters and their new values in the request.
    query_operation modify_global_cluster, "ModifyGlobalCluster", ::AWS::Neptune::ModifyGlobalClusterMessage, ::AWS::Neptune::ModifyGlobalClusterResponse,
      errors: [GlobalClusterAlreadyExistsFault, GlobalClusterNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, InvalidGlobalClusterStateFault]

    # Not supported.
    query_operation promote_read_replica_db_cluster, "PromoteReadReplicaDBCluster", ::AWS::Neptune::PromoteReadReplicaDBClusterMessage, ::AWS::Neptune::PromoteReadReplicaDBClusterResponse,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault]

    # You might need to reboot your DB instance, usually for maintenance
    # reasons. For example, if you make certain modifications, or if you
    # change the DB parameter group associated with the DB instance, you
    # must reboot the instance for the changes to take effect.
    #
    # Rebooting a DB instance restarts the database engine service.
    # Rebooting a DB instance results in a momentary outage, during which
    # the DB instance status is set to rebooting.
    query_operation reboot_db_instance, "RebootDBInstance", ::AWS::Neptune::RebootDBInstanceMessage, ::AWS::Neptune::RebootDBInstanceResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Detaches a Neptune DB cluster from a Neptune global database. A
    # secondary cluster becomes a normal standalone cluster with read-write
    # capability instead of being read-only, and no longer receives data
    # from the primary cluster.
    query_operation remove_from_global_cluster, "RemoveFromGlobalCluster", ::AWS::Neptune::RemoveFromGlobalClusterMessage, ::AWS::Neptune::RemoveFromGlobalClusterResponse,
      errors: [DBClusterNotFoundFault, GlobalClusterNotFoundFault, InvalidGlobalClusterStateFault]

    # Disassociates an Identity and Access Management (IAM) role from a DB
    # cluster.
    query_operation remove_role_from_db_cluster, "RemoveRoleFromDBCluster", ::AWS::Neptune::RemoveRoleFromDBClusterMessage, nil, return_type: Nil,
      errors: [DBClusterNotFoundFault, {DBClusterRoleNotFoundFault, "DBClusterRoleNotFound", "DBClusterRoleNotFoundFault"}, InvalidDBClusterStateFault]

    # Removes a source identifier from an existing event notification
    # subscription.
    query_operation remove_source_identifier_from_subscription, "RemoveSourceIdentifierFromSubscription", ::AWS::Neptune::RemoveSourceIdentifierFromSubscriptionMessage, ::AWS::Neptune::RemoveSourceIdentifierFromSubscriptionResponse,
      errors: [{SourceNotFoundFault, "SourceNotFound", "SourceNotFoundFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Removes metadata tags from an Amazon Neptune resource.
    query_operation remove_tags_from_resource, "RemoveTagsFromResource", ::AWS::Neptune::RemoveTagsFromResourceMessage, nil, return_type: Nil,
      errors: [DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}]

    # Modifies the parameters of a DB cluster parameter group to the default
    # value. To reset specific parameters submit a list of the following:
    # `ParameterName` and `ApplyMethod`. To reset the entire DB cluster
    # parameter group, specify the `DBClusterParameterGroupName` and
    # `ResetAllParameters` parameters.
    #
    # When resetting the entire group, dynamic parameters are updated
    # immediately and static parameters are set to `pending-reboot` to take
    # effect on the next DB instance restart or RebootDBInstance request.
    # You must call RebootDBInstance for every DB instance in your DB
    # cluster that you want the updated static parameter to apply to.
    query_operation reset_db_cluster_parameter_group, "ResetDBClusterParameterGroup", ::AWS::Neptune::ResetDBClusterParameterGroupMessage, ::AWS::Neptune::DBClusterParameterGroupNameMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Modifies the parameters of a DB parameter group to the engine/system
    # default value. To reset specific parameters, provide a list of the
    # following: `ParameterName` and `ApplyMethod`. To reset the entire DB
    # parameter group, specify the `DBParameterGroup` name and
    # `ResetAllParameters` parameters. When resetting the entire group,
    # dynamic parameters are updated immediately and static parameters are
    # set to `pending-reboot` to take effect on the next DB instance restart
    # or `RebootDBInstance` request.
    query_operation reset_db_parameter_group, "ResetDBParameterGroup", ::AWS::Neptune::ResetDBParameterGroupMessage, ::AWS::Neptune::DBParameterGroupNameMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Creates a new DB cluster from a DB snapshot or DB cluster snapshot.
    #
    # If a DB snapshot is specified, the target DB cluster is created from
    # the source DB snapshot with a default configuration and default
    # security group.
    #
    # If a DB cluster snapshot is specified, the target DB cluster is
    # created from the source DB cluster restore point with the same
    # configuration as the original source DB cluster, except that the new
    # DB cluster is created with the default security group.
    query_operation restore_db_cluster_from_snapshot, "RestoreDBClusterFromSnapshot", ::AWS::Neptune::RestoreDBClusterFromSnapshotMessage, ::AWS::Neptune::RestoreDBClusterFromSnapshotResponse,
      errors: [DBClusterAlreadyExistsFault, {DBClusterParameterGroupNotFoundFault, "DBClusterParameterGroupNotFound", "DBClusterParameterGroupNotFoundFault"}, DBClusterQuotaExceededFault, DBClusterSnapshotNotFoundFault, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}, DBSubnetGroupNotFoundFault, InsufficientDBClusterCapacityFault, {InsufficientStorageClusterCapacityFault, "InsufficientStorageClusterCapacity", "InsufficientStorageClusterCapacityFault"}, InvalidDBClusterSnapshotStateFault, {InvalidDBSnapshotStateFault, "InvalidDBSnapshotState", "InvalidDBSnapshotStateFault"}, InvalidRestoreFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, {NetworkTypeNotSupportedFault, "NetworkTypeNotSupported", "NetworkTypeNotSupportedFault"}, OptionGroupNotFoundFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}]

    # Restores a DB cluster to an arbitrary point in time. Users can restore
    # to any point in time before `LatestRestorableTime` for up to
    # `BackupRetentionPeriod` days. The target DB cluster is created from
    # the source DB cluster with the same configuration as the original DB
    # cluster, except that the new DB cluster is created with the default DB
    # security group.
    #
    # **Note:**
    #
    # This action only restores the DB cluster, not the DB instances for
    # that DB cluster. You must invoke the CreateDBInstance action to create
    # DB instances for the restored DB cluster, specifying the identifier of
    # the restored DB cluster in `DBClusterIdentifier`. You can create DB
    # instances only after the `RestoreDBClusterToPointInTime` action has
    # completed and the DB cluster is available.
    query_operation restore_db_cluster_to_point_in_time, "RestoreDBClusterToPointInTime", ::AWS::Neptune::RestoreDBClusterToPointInTimeMessage, ::AWS::Neptune::RestoreDBClusterToPointInTimeResponse,
      errors: [DBClusterAlreadyExistsFault, DBClusterNotFoundFault, {DBClusterParameterGroupNotFoundFault, "DBClusterParameterGroupNotFound", "DBClusterParameterGroupNotFoundFault"}, DBClusterQuotaExceededFault, DBClusterSnapshotNotFoundFault, DBSubnetGroupNotFoundFault, InsufficientDBClusterCapacityFault, {InsufficientStorageClusterCapacityFault, "InsufficientStorageClusterCapacity", "InsufficientStorageClusterCapacityFault"}, InvalidDBClusterSnapshotStateFault, InvalidDBClusterStateFault, {InvalidDBSnapshotStateFault, "InvalidDBSnapshotState", "InvalidDBSnapshotStateFault"}, InvalidRestoreFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, {NetworkTypeNotSupportedFault, "NetworkTypeNotSupported", "NetworkTypeNotSupportedFault"}, OptionGroupNotFoundFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}]

    # Starts an Amazon Neptune DB cluster that was stopped using the Amazon
    # console, the Amazon CLI stop-db-cluster command, or the StopDBCluster
    # API.
    query_operation start_db_cluster, "StartDBCluster", ::AWS::Neptune::StartDBClusterMessage, ::AWS::Neptune::StartDBClusterResponse,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Stops an Amazon Neptune DB cluster. When you stop a DB cluster,
    # Neptune retains the DB cluster's metadata, including its endpoints and
    # DB parameter groups.
    #
    # Neptune also retains the transaction logs so you can do a
    # point-in-time restore if necessary.
    query_operation stop_db_cluster, "StopDBCluster", ::AWS::Neptune::StopDBClusterMessage, ::AWS::Neptune::StopDBClusterResponse,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Switches over the specified secondary DB cluster to be the new primary
    # DB cluster in the global database cluster. Switchover operations were
    # previously called "managed planned failovers."
    #
    # Promotes the specified secondary cluster to assume full read/write
    # capabilities and demotes the current primary cluster to a secondary
    # (read-only) cluster, maintaining the original replication topology.
    # All secondary clusters are synchronized with the primary at the
    # beginning of the process so the new primary continues operations for
    # the global database without losing any data. Your database is
    # unavailable for a short time while the primary and selected secondary
    # clusters are assuming their new roles.
    #
    # **Note:**
    #
    # This operation is intended for controlled environments, for operations
    # such as "regional rotation" or to fall back to the original primary
    # after a global database failover.
    query_operation switchover_global_cluster, "SwitchoverGlobalCluster", ::AWS::Neptune::SwitchoverGlobalClusterMessage, ::AWS::Neptune::SwitchoverGlobalClusterResponse,
      errors: [DBClusterNotFoundFault, GlobalClusterNotFoundFault, InvalidDBClusterStateFault, InvalidGlobalClusterStateFault]

    def describe_db_cluster_endpoints_pages(input : DescribeDBClusterEndpointsMessage) : ::Iterator(DBClusterEndpointMessage)
      Paginators::DescribeDBClusterEndpoints.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_endpoints_pages, DescribeDBClusterEndpointsMessage, ::Iterator(DBClusterEndpointMessage))

    def describe_db_cluster_endpoints_each_item(input : DescribeDBClusterEndpointsMessage) : ::Iterator(DBClusterEndpoint)
      describe_db_cluster_endpoints_pages(input).flat_map do |page|
        page.db_cluster_endpoints || ::Array(DBClusterEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_endpoints_each_item, DescribeDBClusterEndpointsMessage, ::Iterator(DBClusterEndpoint))

    def describe_db_cluster_parameter_groups_pages(input : DescribeDBClusterParameterGroupsMessage) : ::Iterator(DBClusterParameterGroupsMessage)
      Paginators::DescribeDBClusterParameterGroups.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_parameter_groups_pages, DescribeDBClusterParameterGroupsMessage, ::Iterator(DBClusterParameterGroupsMessage))

    def describe_db_cluster_parameter_groups_each_item(input : DescribeDBClusterParameterGroupsMessage) : ::Iterator(DBClusterParameterGroup)
      describe_db_cluster_parameter_groups_pages(input).flat_map do |page|
        page.db_cluster_parameter_groups || ::Array(DBClusterParameterGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_parameter_groups_each_item, DescribeDBClusterParameterGroupsMessage, ::Iterator(DBClusterParameterGroup))

    def describe_db_cluster_parameters_pages(input : DescribeDBClusterParametersMessage) : ::Iterator(DBClusterParameterGroupDetails)
      Paginators::DescribeDBClusterParameters.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_parameters_pages, DescribeDBClusterParametersMessage, ::Iterator(DBClusterParameterGroupDetails))

    def describe_db_cluster_parameters_each_item(input : DescribeDBClusterParametersMessage) : ::Iterator(Parameter)
      describe_db_cluster_parameters_pages(input).flat_map do |page|
        page.parameters || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_parameters_each_item, DescribeDBClusterParametersMessage, ::Iterator(Parameter))

    def describe_db_clusters_pages(input : DescribeDBClustersMessage) : ::Iterator(DBClusterMessage)
      Paginators::DescribeDBClusters.new(self, input)
    end

    define_kwargs_overload(:describe_db_clusters_pages, DescribeDBClustersMessage, ::Iterator(DBClusterMessage))

    def describe_db_clusters_each_item(input : DescribeDBClustersMessage) : ::Iterator(DBCluster)
      describe_db_clusters_pages(input).flat_map do |page|
        page.db_clusters || ::Array(DBCluster?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_clusters_each_item, DescribeDBClustersMessage, ::Iterator(DBCluster))

    def describe_db_cluster_snapshots_pages(input : DescribeDBClusterSnapshotsMessage) : ::Iterator(DBClusterSnapshotMessage)
      Paginators::DescribeDBClusterSnapshots.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_snapshots_pages, DescribeDBClusterSnapshotsMessage, ::Iterator(DBClusterSnapshotMessage))

    def describe_db_cluster_snapshots_each_item(input : DescribeDBClusterSnapshotsMessage) : ::Iterator(DBClusterSnapshot)
      describe_db_cluster_snapshots_pages(input).flat_map do |page|
        page.db_cluster_snapshots || ::Array(DBClusterSnapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_snapshots_each_item, DescribeDBClusterSnapshotsMessage, ::Iterator(DBClusterSnapshot))

    def describe_db_engine_versions_pages(input : DescribeDBEngineVersionsMessage) : ::Iterator(DBEngineVersionMessage)
      Paginators::DescribeDBEngineVersions.new(self, input)
    end

    define_kwargs_overload(:describe_db_engine_versions_pages, DescribeDBEngineVersionsMessage, ::Iterator(DBEngineVersionMessage))

    def describe_db_engine_versions_each_item(input : DescribeDBEngineVersionsMessage) : ::Iterator(DBEngineVersion)
      describe_db_engine_versions_pages(input).flat_map do |page|
        page.db_engine_versions || ::Array(DBEngineVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_engine_versions_each_item, DescribeDBEngineVersionsMessage, ::Iterator(DBEngineVersion))

    def describe_db_instances_pages(input : DescribeDBInstancesMessage) : ::Iterator(DBInstanceMessage)
      Paginators::DescribeDBInstances.new(self, input)
    end

    define_kwargs_overload(:describe_db_instances_pages, DescribeDBInstancesMessage, ::Iterator(DBInstanceMessage))

    def describe_db_instances_each_item(input : DescribeDBInstancesMessage) : ::Iterator(DBInstance)
      describe_db_instances_pages(input).flat_map do |page|
        page.db_instances || ::Array(DBInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_instances_each_item, DescribeDBInstancesMessage, ::Iterator(DBInstance))

    def describe_db_parameter_groups_pages(input : DescribeDBParameterGroupsMessage) : ::Iterator(DBParameterGroupsMessage)
      Paginators::DescribeDBParameterGroups.new(self, input)
    end

    define_kwargs_overload(:describe_db_parameter_groups_pages, DescribeDBParameterGroupsMessage, ::Iterator(DBParameterGroupsMessage))

    def describe_db_parameter_groups_each_item(input : DescribeDBParameterGroupsMessage) : ::Iterator(DBParameterGroup)
      describe_db_parameter_groups_pages(input).flat_map do |page|
        page.db_parameter_groups || ::Array(DBParameterGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_parameter_groups_each_item, DescribeDBParameterGroupsMessage, ::Iterator(DBParameterGroup))

    def describe_db_parameters_pages(input : DescribeDBParametersMessage) : ::Iterator(DBParameterGroupDetails)
      Paginators::DescribeDBParameters.new(self, input)
    end

    define_kwargs_overload(:describe_db_parameters_pages, DescribeDBParametersMessage, ::Iterator(DBParameterGroupDetails))

    def describe_db_parameters_each_item(input : DescribeDBParametersMessage) : ::Iterator(Parameter)
      describe_db_parameters_pages(input).flat_map do |page|
        page.parameters || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_parameters_each_item, DescribeDBParametersMessage, ::Iterator(Parameter))

    def describe_db_subnet_groups_pages(input : DescribeDBSubnetGroupsMessage) : ::Iterator(DBSubnetGroupMessage)
      Paginators::DescribeDBSubnetGroups.new(self, input)
    end

    define_kwargs_overload(:describe_db_subnet_groups_pages, DescribeDBSubnetGroupsMessage, ::Iterator(DBSubnetGroupMessage))

    def describe_db_subnet_groups_each_item(input : DescribeDBSubnetGroupsMessage) : ::Iterator(DBSubnetGroup)
      describe_db_subnet_groups_pages(input).flat_map do |page|
        page.db_subnet_groups || ::Array(DBSubnetGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_subnet_groups_each_item, DescribeDBSubnetGroupsMessage, ::Iterator(DBSubnetGroup))

    def describe_engine_default_parameters_pages(input : DescribeEngineDefaultParametersMessage) : ::Iterator(DescribeEngineDefaultParametersResponse)
      Paginators::DescribeEngineDefaultParameters.new(self, input)
    end

    define_kwargs_overload(:describe_engine_default_parameters_pages, DescribeEngineDefaultParametersMessage, ::Iterator(DescribeEngineDefaultParametersResponse))

    def describe_engine_default_parameters_each_item(input : DescribeEngineDefaultParametersMessage) : ::Iterator(Parameter)
      describe_engine_default_parameters_pages(input).flat_map do |page|
        page.engine_defaults.try(&.parameters) || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_engine_default_parameters_each_item, DescribeEngineDefaultParametersMessage, ::Iterator(Parameter))

    def describe_events_pages(input : DescribeEventsMessage) : ::Iterator(EventsMessage)
      Paginators::DescribeEvents.new(self, input)
    end

    define_kwargs_overload(:describe_events_pages, DescribeEventsMessage, ::Iterator(EventsMessage))

    def describe_events_each_item(input : DescribeEventsMessage) : ::Iterator(Event)
      describe_events_pages(input).flat_map do |page|
        page.events || ::Array(Event?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_events_each_item, DescribeEventsMessage, ::Iterator(Event))

    def describe_event_subscriptions_pages(input : DescribeEventSubscriptionsMessage) : ::Iterator(EventSubscriptionsMessage)
      Paginators::DescribeEventSubscriptions.new(self, input)
    end

    define_kwargs_overload(:describe_event_subscriptions_pages, DescribeEventSubscriptionsMessage, ::Iterator(EventSubscriptionsMessage))

    def describe_event_subscriptions_each_item(input : DescribeEventSubscriptionsMessage) : ::Iterator(EventSubscription)
      describe_event_subscriptions_pages(input).flat_map do |page|
        page.event_subscriptions_list || ::Array(EventSubscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_event_subscriptions_each_item, DescribeEventSubscriptionsMessage, ::Iterator(EventSubscription))

    def describe_global_clusters_pages(input : DescribeGlobalClustersMessage) : ::Iterator(GlobalClustersMessage)
      Paginators::DescribeGlobalClusters.new(self, input)
    end

    define_kwargs_overload(:describe_global_clusters_pages, DescribeGlobalClustersMessage, ::Iterator(GlobalClustersMessage))

    def describe_global_clusters_each_item(input : DescribeGlobalClustersMessage) : ::Iterator(GlobalCluster)
      describe_global_clusters_pages(input).flat_map do |page|
        page.global_clusters || ::Array(GlobalCluster?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_global_clusters_each_item, DescribeGlobalClustersMessage, ::Iterator(GlobalCluster))

    def describe_orderable_db_instance_options_pages(input : DescribeOrderableDBInstanceOptionsMessage) : ::Iterator(OrderableDBInstanceOptionsMessage)
      Paginators::DescribeOrderableDBInstanceOptions.new(self, input)
    end

    define_kwargs_overload(:describe_orderable_db_instance_options_pages, DescribeOrderableDBInstanceOptionsMessage, ::Iterator(OrderableDBInstanceOptionsMessage))

    def describe_orderable_db_instance_options_each_item(input : DescribeOrderableDBInstanceOptionsMessage) : ::Iterator(OrderableDBInstanceOption)
      describe_orderable_db_instance_options_pages(input).flat_map do |page|
        page.orderable_db_instance_options || ::Array(OrderableDBInstanceOption?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_orderable_db_instance_options_each_item, DescribeOrderableDBInstanceOptionsMessage, ::Iterator(OrderableDBInstanceOption))

    def describe_pending_maintenance_actions_pages(input : DescribePendingMaintenanceActionsMessage) : ::Iterator(PendingMaintenanceActionsMessage)
      Paginators::DescribePendingMaintenanceActions.new(self, input)
    end

    define_kwargs_overload(:describe_pending_maintenance_actions_pages, DescribePendingMaintenanceActionsMessage, ::Iterator(PendingMaintenanceActionsMessage))

    def describe_pending_maintenance_actions_each_item(input : DescribePendingMaintenanceActionsMessage) : ::Iterator(ResourcePendingMaintenanceActions)
      describe_pending_maintenance_actions_pages(input).flat_map do |page|
        page.pending_maintenance_actions || ::Array(ResourcePendingMaintenanceActions?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_pending_maintenance_actions_each_item, DescribePendingMaintenanceActionsMessage, ::Iterator(ResourcePendingMaintenanceActions))

    def describe_serverless_v2_platform_versions_pages(input : DescribeServerlessV2PlatformVersionsMessage) : ::Iterator(ServerlessV2PlatformVersionsMessage)
      Paginators::DescribeServerlessV2PlatformVersions.new(self, input)
    end

    define_kwargs_overload(:describe_serverless_v2_platform_versions_pages, DescribeServerlessV2PlatformVersionsMessage, ::Iterator(ServerlessV2PlatformVersionsMessage))

    def describe_serverless_v2_platform_versions_each_item(input : DescribeServerlessV2PlatformVersionsMessage) : ::Iterator(ServerlessV2PlatformVersionInfo)
      describe_serverless_v2_platform_versions_pages(input).flat_map do |page|
        page.serverless_v2_platform_versions || ::Array(ServerlessV2PlatformVersionInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_serverless_v2_platform_versions_each_item, DescribeServerlessV2PlatformVersionsMessage, ::Iterator(ServerlessV2PlatformVersionInfo))

    def wait_until_db_instance_available(input : DescribeDBInstancesMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DBInstanceMessage
      AWS::Waiters.poll(
        waiter_name: "DBInstanceAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DBInstanceMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_db_instances(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-restore" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-parameters" }))))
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
      end.as(DBInstanceMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_db_instance_available, DescribeDBInstancesMessage, DBInstanceMessage)

    def wait_until_db_instance_deleted(input : DescribeDBInstancesMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DBInstanceMessage?
      AWS::Waiters.poll(
        waiter_name: "DBInstanceDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DBInstanceMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_db_instances(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "DBInstanceNotFound" || __error_code == "DBInstanceNotFoundFault")))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "creating" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "modifying" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "rebooting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "resetting-master-credentials" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DBInstanceMessage?)
    end

    define_kwargs_overload_for_waiter(:wait_until_db_instance_deleted, DescribeDBInstancesMessage, DBInstanceMessage?)
    OPERATIONS = {
      {name: :add_role_to_db_cluster, input: AddRoleToDBClusterMessage, output: Nil, kind: :request},
      {name: :add_source_identifier_to_subscription, input: AddSourceIdentifierToSubscriptionMessage, output: AddSourceIdentifierToSubscriptionResponse, kind: :request},
      {name: :add_tags_to_resource, input: AddTagsToResourceMessage, output: Nil, kind: :request},
      {name: :apply_pending_maintenance_action, input: ApplyPendingMaintenanceActionMessage, output: ApplyPendingMaintenanceActionResponse, kind: :request},
      {name: :copy_db_cluster_parameter_group, input: CopyDBClusterParameterGroupMessage, output: CopyDBClusterParameterGroupResponse, kind: :request},
      {name: :copy_db_cluster_snapshot, input: CopyDBClusterSnapshotMessage, output: CopyDBClusterSnapshotResponse, kind: :request},
      {name: :copy_db_parameter_group, input: CopyDBParameterGroupMessage, output: CopyDBParameterGroupResponse, kind: :request},
      {name: :create_db_cluster, input: CreateDBClusterMessage, output: CreateDBClusterResponse, kind: :request},
      {name: :create_db_cluster_endpoint, input: CreateDBClusterEndpointMessage, output: CreateDBClusterEndpointResponse, kind: :request},
      {name: :create_db_cluster_parameter_group, input: CreateDBClusterParameterGroupMessage, output: CreateDBClusterParameterGroupResponse, kind: :request},
      {name: :create_db_cluster_snapshot, input: CreateDBClusterSnapshotMessage, output: CreateDBClusterSnapshotResponse, kind: :request},
      {name: :create_db_instance, input: CreateDBInstanceMessage, output: CreateDBInstanceResponse, kind: :request},
      {name: :create_db_parameter_group, input: CreateDBParameterGroupMessage, output: CreateDBParameterGroupResponse, kind: :request},
      {name: :create_db_subnet_group, input: CreateDBSubnetGroupMessage, output: CreateDBSubnetGroupResponse, kind: :request},
      {name: :create_event_subscription, input: CreateEventSubscriptionMessage, output: CreateEventSubscriptionResponse, kind: :request},
      {name: :create_global_cluster, input: CreateGlobalClusterMessage, output: CreateGlobalClusterResponse, kind: :request},
      {name: :delete_db_cluster, input: DeleteDBClusterMessage, output: DeleteDBClusterResponse, kind: :request},
      {name: :delete_db_cluster_endpoint, input: DeleteDBClusterEndpointMessage, output: DeleteDBClusterEndpointResponse, kind: :request},
      {name: :delete_db_cluster_parameter_group, input: DeleteDBClusterParameterGroupMessage, output: Nil, kind: :request},
      {name: :delete_db_cluster_snapshot, input: DeleteDBClusterSnapshotMessage, output: DeleteDBClusterSnapshotResponse, kind: :request},
      {name: :delete_db_instance, input: DeleteDBInstanceMessage, output: DeleteDBInstanceResponse, kind: :request},
      {name: :delete_db_parameter_group, input: DeleteDBParameterGroupMessage, output: Nil, kind: :request},
      {name: :delete_db_subnet_group, input: DeleteDBSubnetGroupMessage, output: Nil, kind: :request},
      {name: :delete_event_subscription, input: DeleteEventSubscriptionMessage, output: DeleteEventSubscriptionResponse, kind: :request},
      {name: :delete_global_cluster, input: DeleteGlobalClusterMessage, output: DeleteGlobalClusterResponse, kind: :request},
      {name: :describe_db_cluster_endpoints, input: DescribeDBClusterEndpointsMessage, output: DBClusterEndpointMessage, kind: :request},
      {name: :describe_db_cluster_parameter_groups, input: DescribeDBClusterParameterGroupsMessage, output: DBClusterParameterGroupsMessage, kind: :request},
      {name: :describe_db_cluster_parameters, input: DescribeDBClusterParametersMessage, output: DBClusterParameterGroupDetails, kind: :request},
      {name: :describe_db_clusters, input: DescribeDBClustersMessage, output: DBClusterMessage, kind: :request},
      {name: :describe_db_cluster_snapshot_attributes, input: DescribeDBClusterSnapshotAttributesMessage, output: DescribeDBClusterSnapshotAttributesResponse, kind: :request},
      {name: :describe_db_cluster_snapshots, input: DescribeDBClusterSnapshotsMessage, output: DBClusterSnapshotMessage, kind: :request},
      {name: :describe_db_engine_versions, input: DescribeDBEngineVersionsMessage, output: DBEngineVersionMessage, kind: :request},
      {name: :describe_db_instances, input: DescribeDBInstancesMessage, output: DBInstanceMessage, kind: :request},
      {name: :describe_db_parameter_groups, input: DescribeDBParameterGroupsMessage, output: DBParameterGroupsMessage, kind: :request},
      {name: :describe_db_parameters, input: DescribeDBParametersMessage, output: DBParameterGroupDetails, kind: :request},
      {name: :describe_db_subnet_groups, input: DescribeDBSubnetGroupsMessage, output: DBSubnetGroupMessage, kind: :request},
      {name: :describe_engine_default_cluster_parameters, input: DescribeEngineDefaultClusterParametersMessage, output: DescribeEngineDefaultClusterParametersResponse, kind: :request},
      {name: :describe_engine_default_parameters, input: DescribeEngineDefaultParametersMessage, output: DescribeEngineDefaultParametersResponse, kind: :request},
      {name: :describe_event_categories, input: DescribeEventCategoriesMessage, output: EventCategoriesMessage, kind: :request},
      {name: :describe_events, input: DescribeEventsMessage, output: EventsMessage, kind: :request},
      {name: :describe_event_subscriptions, input: DescribeEventSubscriptionsMessage, output: EventSubscriptionsMessage, kind: :request},
      {name: :describe_global_clusters, input: DescribeGlobalClustersMessage, output: GlobalClustersMessage, kind: :request},
      {name: :describe_orderable_db_instance_options, input: DescribeOrderableDBInstanceOptionsMessage, output: OrderableDBInstanceOptionsMessage, kind: :request},
      {name: :describe_pending_maintenance_actions, input: DescribePendingMaintenanceActionsMessage, output: PendingMaintenanceActionsMessage, kind: :request},
      {name: :describe_serverless_v2_platform_versions, input: DescribeServerlessV2PlatformVersionsMessage, output: ServerlessV2PlatformVersionsMessage, kind: :request},
      {name: :describe_valid_db_instance_modifications, input: DescribeValidDBInstanceModificationsMessage, output: DescribeValidDBInstanceModificationsResponse, kind: :request},
      {name: :failover_db_cluster, input: FailoverDBClusterMessage, output: FailoverDBClusterResponse, kind: :request},
      {name: :failover_global_cluster, input: FailoverGlobalClusterMessage, output: FailoverGlobalClusterResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceMessage, output: TagListMessage, kind: :request},
      {name: :modify_db_cluster, input: ModifyDBClusterMessage, output: ModifyDBClusterResponse, kind: :request},
      {name: :modify_db_cluster_endpoint, input: ModifyDBClusterEndpointMessage, output: ModifyDBClusterEndpointResponse, kind: :request},
      {name: :modify_db_cluster_parameter_group, input: ModifyDBClusterParameterGroupMessage, output: DBClusterParameterGroupNameMessage, kind: :request},
      {name: :modify_db_cluster_snapshot_attribute, input: ModifyDBClusterSnapshotAttributeMessage, output: ModifyDBClusterSnapshotAttributeResponse, kind: :request},
      {name: :modify_db_instance, input: ModifyDBInstanceMessage, output: ModifyDBInstanceResponse, kind: :request},
      {name: :modify_db_parameter_group, input: ModifyDBParameterGroupMessage, output: DBParameterGroupNameMessage, kind: :request},
      {name: :modify_db_subnet_group, input: ModifyDBSubnetGroupMessage, output: ModifyDBSubnetGroupResponse, kind: :request},
      {name: :modify_event_subscription, input: ModifyEventSubscriptionMessage, output: ModifyEventSubscriptionResponse, kind: :request},
      {name: :modify_global_cluster, input: ModifyGlobalClusterMessage, output: ModifyGlobalClusterResponse, kind: :request},
      {name: :promote_read_replica_db_cluster, input: PromoteReadReplicaDBClusterMessage, output: PromoteReadReplicaDBClusterResponse, kind: :request},
      {name: :reboot_db_instance, input: RebootDBInstanceMessage, output: RebootDBInstanceResponse, kind: :request},
      {name: :remove_from_global_cluster, input: RemoveFromGlobalClusterMessage, output: RemoveFromGlobalClusterResponse, kind: :request},
      {name: :remove_role_from_db_cluster, input: RemoveRoleFromDBClusterMessage, output: Nil, kind: :request},
      {name: :remove_source_identifier_from_subscription, input: RemoveSourceIdentifierFromSubscriptionMessage, output: RemoveSourceIdentifierFromSubscriptionResponse, kind: :request},
      {name: :remove_tags_from_resource, input: RemoveTagsFromResourceMessage, output: Nil, kind: :request},
      {name: :reset_db_cluster_parameter_group, input: ResetDBClusterParameterGroupMessage, output: DBClusterParameterGroupNameMessage, kind: :request},
      {name: :reset_db_parameter_group, input: ResetDBParameterGroupMessage, output: DBParameterGroupNameMessage, kind: :request},
      {name: :restore_db_cluster_from_snapshot, input: RestoreDBClusterFromSnapshotMessage, output: RestoreDBClusterFromSnapshotResponse, kind: :request},
      {name: :restore_db_cluster_to_point_in_time, input: RestoreDBClusterToPointInTimeMessage, output: RestoreDBClusterToPointInTimeResponse, kind: :request},
      {name: :start_db_cluster, input: StartDBClusterMessage, output: StartDBClusterResponse, kind: :request},
      {name: :stop_db_cluster, input: StopDBClusterMessage, output: StopDBClusterResponse, kind: :request},
      {name: :switchover_global_cluster, input: SwitchoverGlobalClusterMessage, output: SwitchoverGlobalClusterResponse, kind: :request},
    }
  end
end
