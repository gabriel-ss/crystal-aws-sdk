require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::DocDB
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("rds", "2014-10-31", config, sdk_id: "DocDB")
    end

    # Adds a source identifier to an existing event notification
    # subscription.
    query_operation add_source_identifier_to_subscription, "AddSourceIdentifierToSubscription", ::AWS::DocDB::AddSourceIdentifierToSubscriptionMessage, ::AWS::DocDB::AddSourceIdentifierToSubscriptionResponse,
      errors: [{SourceNotFoundFault, "SourceNotFound", "SourceNotFoundFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Adds metadata tags to an Amazon DocumentDB resource. You can use these
    # tags with cost allocation reporting to track costs that are associated
    # with Amazon DocumentDB resources or in a `Condition` statement in an
    # Identity and Access Management (IAM) policy for Amazon DocumentDB.
    query_operation add_tags_to_resource, "AddTagsToResource", ::AWS::DocDB::AddTagsToResourceMessage, nil, return_type: Nil,
      errors: [DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}]

    # Applies a pending maintenance action to a resource (for example, to an
    # Amazon DocumentDB instance).
    query_operation apply_pending_maintenance_action, "ApplyPendingMaintenanceAction", ::AWS::DocDB::ApplyPendingMaintenanceActionMessage, ::AWS::DocDB::ApplyPendingMaintenanceActionResponse,
      errors: [InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, ResourceNotFoundFault]

    # Copies the specified cluster parameter group.
    query_operation copy_db_cluster_parameter_group, "CopyDBClusterParameterGroup", ::AWS::DocDB::CopyDBClusterParameterGroupMessage, ::AWS::DocDB::CopyDBClusterParameterGroupResponse,
      errors: [{DBParameterGroupAlreadyExistsFault, "DBParameterGroupAlreadyExists", "DBParameterGroupAlreadyExistsFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBParameterGroupQuotaExceededFault, "DBParameterGroupQuotaExceeded", "DBParameterGroupQuotaExceededFault"}]

    # Copies a snapshot of a cluster.
    #
    # To copy a cluster snapshot from a shared manual cluster snapshot,
    # `SourceDBClusterSnapshotIdentifier` must be the Amazon Resource Name
    # (ARN) of the shared cluster snapshot. You can only copy a shared DB
    # cluster snapshot, whether encrypted or not, in the same Amazon Web
    # Services Region.
    #
    # To cancel the copy operation after it is in progress, delete the
    # target cluster snapshot identified by
    # `TargetDBClusterSnapshotIdentifier` while that cluster snapshot is in
    # the *copying* status.
    query_operation copy_db_cluster_snapshot, "CopyDBClusterSnapshot", ::AWS::DocDB::CopyDBClusterSnapshotMessage, ::AWS::DocDB::CopyDBClusterSnapshotResponse,
      errors: [DBClusterSnapshotAlreadyExistsFault, DBClusterSnapshotNotFoundFault, InvalidDBClusterSnapshotStateFault, InvalidDBClusterStateFault, KMSKeyNotAccessibleFault, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}]

    # Creates a new Amazon DocumentDB cluster.
    query_operation create_db_cluster, "CreateDBCluster", ::AWS::DocDB::CreateDBClusterMessage, ::AWS::DocDB::CreateDBClusterResponse,
      errors: [DBClusterAlreadyExistsFault, DBClusterNotFoundFault, {DBClusterParameterGroupNotFoundFault, "DBClusterParameterGroupNotFound", "DBClusterParameterGroupNotFoundFault"}, DBClusterQuotaExceededFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, GlobalClusterNotFoundFault, {InsufficientStorageClusterCapacityFault, "InsufficientStorageClusterCapacity", "InsufficientStorageClusterCapacityFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, InvalidDBSubnetGroupStateFault, InvalidGlobalClusterStateFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}]

    # Creates a new cluster parameter group.
    #
    # Parameters in a cluster parameter group apply to all of the instances
    # in a cluster.
    #
    # A cluster parameter group is initially created with the default
    # parameters for the database engine used by instances in the cluster.
    # In Amazon DocumentDB, you cannot make modifications directly to the
    # `default.docdb3.6` cluster parameter group. If your Amazon DocumentDB
    # cluster is using the default cluster parameter group and you want to
    # modify a value in it, you must first [create a new parameter
    # group](https://docs.aws.amazon.com/documentdb/latest/devguide/cluster_parameter_group-create.html)
    # or [copy an existing parameter
    # group](https://docs.aws.amazon.com/documentdb/latest/devguide/cluster_parameter_group-copy.html),
    # modify it, and then apply the modified parameter group to your
    # cluster. For the new cluster parameter group and associated settings
    # to take effect, you must then reboot the instances in the cluster
    # without failover. For more information, see [Modifying Amazon
    # DocumentDB Cluster Parameter
    # Groups](https://docs.aws.amazon.com/documentdb/latest/devguide/cluster_parameter_group-modify.html).
    query_operation create_db_cluster_parameter_group, "CreateDBClusterParameterGroup", ::AWS::DocDB::CreateDBClusterParameterGroupMessage, ::AWS::DocDB::CreateDBClusterParameterGroupResponse,
      errors: [{DBParameterGroupAlreadyExistsFault, "DBParameterGroupAlreadyExists", "DBParameterGroupAlreadyExistsFault"}, {DBParameterGroupQuotaExceededFault, "DBParameterGroupQuotaExceeded", "DBParameterGroupQuotaExceededFault"}]

    # Creates a snapshot of a cluster.
    query_operation create_db_cluster_snapshot, "CreateDBClusterSnapshot", ::AWS::DocDB::CreateDBClusterSnapshotMessage, ::AWS::DocDB::CreateDBClusterSnapshotResponse,
      errors: [DBClusterNotFoundFault, DBClusterSnapshotAlreadyExistsFault, InvalidDBClusterSnapshotStateFault, InvalidDBClusterStateFault, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}]

    # Creates a new instance.
    query_operation create_db_instance, "CreateDBInstance", ::AWS::DocDB::CreateDBInstanceMessage, ::AWS::DocDB::CreateDBInstanceResponse,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, DBClusterNotFoundFault, {DBInstanceAlreadyExistsFault, "DBInstanceAlreadyExists", "DBInstanceAlreadyExistsFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, {InstanceQuotaExceededFault, "InstanceQuotaExceeded", "InstanceQuotaExceededFault"}, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, InvalidDBClusterStateFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}]

    # Creates a new subnet group. subnet groups must contain at least one
    # subnet in at least two Availability Zones in the Amazon Web Services
    # Region.
    query_operation create_db_subnet_group, "CreateDBSubnetGroup", ::AWS::DocDB::CreateDBSubnetGroupMessage, ::AWS::DocDB::CreateDBSubnetGroupResponse,
      errors: [{DBSubnetGroupAlreadyExistsFault, "DBSubnetGroupAlreadyExists", "DBSubnetGroupAlreadyExistsFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, {DBSubnetGroupQuotaExceededFault, "DBSubnetGroupQuotaExceeded", "DBSubnetGroupQuotaExceededFault"}, DBSubnetQuotaExceededFault, InvalidSubnet]

    # Creates an Amazon DocumentDB event notification subscription. This
    # action requires a topic Amazon Resource Name (ARN) created by using
    # the Amazon DocumentDB console, the Amazon SNS console, or the Amazon
    # SNS API. To obtain an ARN with Amazon SNS, you must create a topic in
    # Amazon SNS and subscribe to the topic. The ARN is displayed in the
    # Amazon SNS console.
    #
    # You can specify the type of source (`SourceType`) that you want to be
    # notified of. You can also provide a list of Amazon DocumentDB sources
    # (`SourceIds`) that trigger the events, and you can provide a list of
    # event categories (`EventCategories`) for events that you want to be
    # notified of. For example, you can specify `SourceType = db-instance`,
    # `SourceIds = mydbinstance1, mydbinstance2` and `EventCategories =
    # Availability, Backup`.
    #
    # If you specify both the `SourceType` and `SourceIds` (such as
    # `SourceType = db-instance` and `SourceIdentifier = myDBInstance1`),
    # you are notified of all the `db-instance` events for the specified
    # source. If you specify a `SourceType` but do not specify a
    # `SourceIdentifier`, you receive notice of the events for that source
    # type for all your Amazon DocumentDB sources. If you do not specify
    # either the `SourceType` or the `SourceIdentifier`, you are notified of
    # events generated from all Amazon DocumentDB sources belonging to your
    # customer account.
    query_operation create_event_subscription, "CreateEventSubscription", ::AWS::DocDB::CreateEventSubscriptionMessage, ::AWS::DocDB::CreateEventSubscriptionResponse,
      errors: [{EventSubscriptionQuotaExceededFault, "EventSubscriptionQuotaExceeded", "EventSubscriptionQuotaExceededFault"}, {SNSInvalidTopicFault, "SNSInvalidTopic", "SNSInvalidTopicFault"}, {SNSNoAuthorizationFault, "SNSNoAuthorization", "SNSNoAuthorizationFault"}, {SNSTopicArnNotFoundFault, "SNSTopicArnNotFound", "SNSTopicArnNotFoundFault"}, {SourceNotFoundFault, "SourceNotFound", "SourceNotFoundFault"}, {SubscriptionAlreadyExistFault, "SubscriptionAlreadyExist", "SubscriptionAlreadyExistFault"}, {SubscriptionCategoryNotFoundFault, "SubscriptionCategoryNotFound", "SubscriptionCategoryNotFoundFault"}]

    # Creates an Amazon DocumentDB global cluster that can span multiple
    # multiple Amazon Web Services Regions. The global cluster contains one
    # primary cluster with read-write capability, and up-to 10 read-only
    # secondary clusters. Global clusters uses storage-based fast
    # replication across regions with latencies less than one second, using
    # dedicated infrastructure with no impact to your workload’s
    # performance.
    #
    # You can create a global cluster that is initially empty, and then add
    # a primary and a secondary to it. Or you can specify an existing
    # cluster during the create operation, and this cluster becomes the
    # primary of the global cluster.
    #
    # **Note:**
    #
    # This action only applies to Amazon DocumentDB clusters.
    query_operation create_global_cluster, "CreateGlobalCluster", ::AWS::DocDB::CreateGlobalClusterMessage, ::AWS::DocDB::CreateGlobalClusterResponse,
      errors: [DBClusterNotFoundFault, GlobalClusterAlreadyExistsFault, GlobalClusterQuotaExceededFault, InvalidDBClusterStateFault]

    # Deletes a previously provisioned cluster. When you delete a cluster,
    # all automated backups for that cluster are deleted and can't be
    # recovered. Manual DB cluster snapshots of the specified cluster are
    # not deleted.
    query_operation delete_db_cluster, "DeleteDBCluster", ::AWS::DocDB::DeleteDBClusterMessage, ::AWS::DocDB::DeleteDBClusterResponse,
      errors: [DBClusterNotFoundFault, DBClusterSnapshotAlreadyExistsFault, InvalidDBClusterSnapshotStateFault, InvalidDBClusterStateFault, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}]

    # Deletes a specified cluster parameter group. The cluster parameter
    # group to be deleted can't be associated with any clusters.
    query_operation delete_db_cluster_parameter_group, "DeleteDBClusterParameterGroup", ::AWS::DocDB::DeleteDBClusterParameterGroupMessage, nil, return_type: Nil,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Deletes a cluster snapshot. If the snapshot is being copied, the copy
    # operation is terminated.
    #
    # **Note:**
    #
    # The cluster snapshot must be in the `available` state to be deleted.
    query_operation delete_db_cluster_snapshot, "DeleteDBClusterSnapshot", ::AWS::DocDB::DeleteDBClusterSnapshotMessage, ::AWS::DocDB::DeleteDBClusterSnapshotResponse,
      errors: [DBClusterSnapshotNotFoundFault, InvalidDBClusterSnapshotStateFault]

    # Deletes a previously provisioned instance.
    query_operation delete_db_instance, "DeleteDBInstance", ::AWS::DocDB::DeleteDBInstanceMessage, ::AWS::DocDB::DeleteDBInstanceResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBSnapshotAlreadyExistsFault, "DBSnapshotAlreadyExists", "DBSnapshotAlreadyExistsFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}]

    # Deletes a subnet group.
    #
    # **Note:**
    #
    # The specified database subnet group must not be associated with any DB
    # instances.
    query_operation delete_db_subnet_group, "DeleteDBSubnetGroup", ::AWS::DocDB::DeleteDBSubnetGroupMessage, nil, return_type: Nil,
      errors: [DBSubnetGroupNotFoundFault, InvalidDBSubnetGroupStateFault, InvalidDBSubnetStateFault]

    # Deletes an Amazon DocumentDB event notification subscription.
    query_operation delete_event_subscription, "DeleteEventSubscription", ::AWS::DocDB::DeleteEventSubscriptionMessage, ::AWS::DocDB::DeleteEventSubscriptionResponse,
      errors: [{InvalidEventSubscriptionStateFault, "InvalidEventSubscriptionState", "InvalidEventSubscriptionStateFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Deletes a global cluster. The primary and secondary clusters must
    # already be detached or deleted before attempting to delete a global
    # cluster.
    #
    # **Note:**
    #
    # This action only applies to Amazon DocumentDB clusters.
    query_operation delete_global_cluster, "DeleteGlobalCluster", ::AWS::DocDB::DeleteGlobalClusterMessage, ::AWS::DocDB::DeleteGlobalClusterResponse,
      errors: [GlobalClusterNotFoundFault, InvalidGlobalClusterStateFault]

    # Returns a list of certificate authority (CA) certificates provided by
    # Amazon DocumentDB for this Amazon Web Services account.
    query_operation describe_certificates, "DescribeCertificates", ::AWS::DocDB::DescribeCertificatesMessage, ::AWS::DocDB::CertificateMessage,
      errors: [{CertificateNotFoundFault, "CertificateNotFound", "CertificateNotFoundFault"}]

    # Returns a list of `DBClusterParameterGroup` descriptions. If a
    # `DBClusterParameterGroupName` parameter is specified, the list
    # contains only the description of the specified cluster parameter
    # group.
    query_operation describe_db_cluster_parameter_groups, "DescribeDBClusterParameterGroups", ::AWS::DocDB::DescribeDBClusterParameterGroupsMessage, ::AWS::DocDB::DBClusterParameterGroupsMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}]

    # Returns the detailed parameter list for a particular cluster parameter
    # group.
    query_operation describe_db_cluster_parameters, "DescribeDBClusterParameters", ::AWS::DocDB::DescribeDBClusterParametersMessage, ::AWS::DocDB::DBClusterParameterGroupDetails,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}]

    # Returns information about provisioned Amazon DocumentDB clusters. This
    # API operation supports pagination. For certain management features
    # such as cluster and instance lifecycle management, Amazon DocumentDB
    # leverages operational technology that is shared with Amazon RDS and
    # Amazon Neptune. Use the `filterName=engine,Values=docdb` filter
    # parameter to return only Amazon DocumentDB clusters.
    query_operation describe_db_clusters, "DescribeDBClusters", ::AWS::DocDB::DescribeDBClustersMessage, ::AWS::DocDB::DBClusterMessage,
      errors: [DBClusterNotFoundFault]

    # Returns a list of cluster snapshot attribute names and values for a
    # manual DB cluster snapshot.
    #
    # When you share snapshots with other Amazon Web Services accounts,
    # `DescribeDBClusterSnapshotAttributes` returns the `restore` attribute
    # and a list of IDs for the Amazon Web Services accounts that are
    # authorized to copy or restore the manual cluster snapshot. If `all` is
    # included in the list of values for the `restore` attribute, then the
    # manual cluster snapshot is public and can be copied or restored by all
    # Amazon Web Services accounts.
    query_operation describe_db_cluster_snapshot_attributes, "DescribeDBClusterSnapshotAttributes", ::AWS::DocDB::DescribeDBClusterSnapshotAttributesMessage, ::AWS::DocDB::DescribeDBClusterSnapshotAttributesResponse,
      errors: [DBClusterSnapshotNotFoundFault]

    # Returns information about cluster snapshots. This API operation
    # supports pagination.
    query_operation describe_db_cluster_snapshots, "DescribeDBClusterSnapshots", ::AWS::DocDB::DescribeDBClusterSnapshotsMessage, ::AWS::DocDB::DBClusterSnapshotMessage,
      errors: [DBClusterSnapshotNotFoundFault]

    # Returns a list of the available engines.
    query_operation describe_db_engine_versions, "DescribeDBEngineVersions", ::AWS::DocDB::DescribeDBEngineVersionsMessage, ::AWS::DocDB::DBEngineVersionMessage

    # Returns information about provisioned Amazon DocumentDB instances.
    # This API supports pagination.
    query_operation describe_db_instances, "DescribeDBInstances", ::AWS::DocDB::DescribeDBInstancesMessage, ::AWS::DocDB::DBInstanceMessage,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}]

    # Returns a list of `DBSubnetGroup` descriptions. If a
    # `DBSubnetGroupName` is specified, the list will contain only the
    # descriptions of the specified `DBSubnetGroup`.
    query_operation describe_db_subnet_groups, "DescribeDBSubnetGroups", ::AWS::DocDB::DescribeDBSubnetGroupsMessage, ::AWS::DocDB::DBSubnetGroupMessage,
      errors: [DBSubnetGroupNotFoundFault]

    # Returns the default engine and system parameter information for the
    # cluster database engine.
    query_operation describe_engine_default_cluster_parameters, "DescribeEngineDefaultClusterParameters", ::AWS::DocDB::DescribeEngineDefaultClusterParametersMessage, ::AWS::DocDB::DescribeEngineDefaultClusterParametersResponse

    # Displays a list of categories for all event source types, or, if
    # specified, for a specified source type.
    query_operation describe_event_categories, "DescribeEventCategories", ::AWS::DocDB::DescribeEventCategoriesMessage, ::AWS::DocDB::EventCategoriesMessage

    # Returns events related to instances, security groups, snapshots, and
    # DB parameter groups for the past 14 days. You can obtain events
    # specific to a particular DB instance, security group, snapshot, or
    # parameter group by providing the name as a parameter. By default, the
    # events of the past hour are returned.
    query_operation describe_events, "DescribeEvents", ::AWS::DocDB::DescribeEventsMessage, ::AWS::DocDB::EventsMessage

    # Lists all the subscription descriptions for a customer account. The
    # description for a subscription includes `SubscriptionName`,
    # `SNSTopicARN`, `CustomerID`, `SourceType`, `SourceID`, `CreationTime`,
    # and `Status`.
    #
    # If you specify a `SubscriptionName`, lists the description for that
    # subscription.
    query_operation describe_event_subscriptions, "DescribeEventSubscriptions", ::AWS::DocDB::DescribeEventSubscriptionsMessage, ::AWS::DocDB::EventSubscriptionsMessage,
      errors: [{SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Returns information about Amazon DocumentDB global clusters. This API
    # supports pagination.
    #
    # **Note:**
    #
    # This action only applies to Amazon DocumentDB clusters.
    query_operation describe_global_clusters, "DescribeGlobalClusters", ::AWS::DocDB::DescribeGlobalClustersMessage, ::AWS::DocDB::GlobalClustersMessage,
      errors: [GlobalClusterNotFoundFault]

    # Returns a list of orderable instance options for the specified engine.
    query_operation describe_orderable_db_instance_options, "DescribeOrderableDBInstanceOptions", ::AWS::DocDB::DescribeOrderableDBInstanceOptionsMessage, ::AWS::DocDB::OrderableDBInstanceOptionsMessage

    # Returns a list of resources (for example, instances) that have at
    # least one pending maintenance action.
    query_operation describe_pending_maintenance_actions, "DescribePendingMaintenanceActions", ::AWS::DocDB::DescribePendingMaintenanceActionsMessage, ::AWS::DocDB::PendingMaintenanceActionsMessage,
      errors: [ResourceNotFoundFault]

    # Describes the properties of specific platform versions for Amazon
    # DocumentDB Serverless v2.
    query_operation describe_serverless_v2_platform_versions, "DescribeServerlessV2PlatformVersions", ::AWS::DocDB::DescribeServerlessV2PlatformVersionsMessage, ::AWS::DocDB::ServerlessV2PlatformVersionsMessage

    # Forces a failover for a cluster.
    #
    # A failover for a cluster promotes one of the Amazon DocumentDB
    # replicas (read-only instances) in the cluster to be the primary
    # instance (the cluster writer).
    #
    # If the primary instance fails, Amazon DocumentDB automatically fails
    # over to an Amazon DocumentDB replica, if one exists. You can force a
    # failover when you want to simulate a failure of a primary instance for
    # testing.
    query_operation failover_db_cluster, "FailoverDBCluster", ::AWS::DocDB::FailoverDBClusterMessage, ::AWS::DocDB::FailoverDBClusterResponse,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Promotes the specified secondary DB cluster to be the primary DB
    # cluster in the global cluster when failing over a global cluster
    # occurs.
    #
    # Use this operation to respond to an unplanned event, such as a
    # regional disaster in the primary region. Failing over can result in a
    # loss of write transaction data that wasn't replicated to the chosen
    # secondary before the failover event occurred. However, the recovery
    # process that promotes a DB instance on the chosen seconday DB cluster
    # to be the primary writer DB instance guarantees that the data is in a
    # transactionally consistent state.
    query_operation failover_global_cluster, "FailoverGlobalCluster", ::AWS::DocDB::FailoverGlobalClusterMessage, ::AWS::DocDB::FailoverGlobalClusterResponse,
      errors: [DBClusterNotFoundFault, GlobalClusterNotFoundFault, InvalidDBClusterStateFault, InvalidGlobalClusterStateFault]

    # Lists all tags on an Amazon DocumentDB resource.
    query_operation list_tags_for_resource, "ListTagsForResource", ::AWS::DocDB::ListTagsForResourceMessage, ::AWS::DocDB::TagListMessage,
      errors: [DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}]

    # Modifies a setting for an Amazon DocumentDB cluster. You can change
    # one or more database configuration parameters by specifying these
    # parameters and the new values in the request.
    query_operation modify_db_cluster, "ModifyDBCluster", ::AWS::DocDB::ModifyDBClusterMessage, ::AWS::DocDB::ModifyDBClusterResponse,
      errors: [DBClusterAlreadyExistsFault, DBClusterNotFoundFault, {DBClusterParameterGroupNotFoundFault, "DBClusterParameterGroupNotFound", "DBClusterParameterGroupNotFoundFault"}, DBSubnetGroupNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {InvalidDBSecurityGroupStateFault, "InvalidDBSecurityGroupState", "InvalidDBSecurityGroupStateFault"}, InvalidDBSubnetGroupStateFault, InvalidSubnet, InvalidVPCNetworkStateFault, NetworkTypeNotSupported, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}]

    # Modifies the parameters of a cluster parameter group. To modify more
    # than one parameter, submit a list of the following: `ParameterName`,
    # `ParameterValue`, and `ApplyMethod`. A maximum of 20 parameters can be
    # modified in a single request.
    #
    # **Note:**
    #
    # Changes to dynamic parameters are applied immediately. Changes to
    # static parameters require a reboot or maintenance window
    #
    # before the change can take effect.
    #
    # **Important:**
    #
    # After you create a cluster parameter group, you should wait at least 5
    # minutes before creating your first cluster that uses that cluster
    # parameter group as the default parameter group. This allows Amazon
    # DocumentDB to fully complete the create action before the parameter
    # group is used as the default for a new cluster. This step is
    # especially important for parameters that are critical when creating
    # the default database for a cluster, such as the character set for the
    # default database defined by the `character_set_database` parameter.
    query_operation modify_db_cluster_parameter_group, "ModifyDBClusterParameterGroup", ::AWS::DocDB::ModifyDBClusterParameterGroupMessage, ::AWS::DocDB::DBClusterParameterGroupNameMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Adds an attribute and values to, or removes an attribute and values
    # from, a manual cluster snapshot.
    #
    # To share a manual cluster snapshot with other Amazon Web Services
    # accounts, specify `restore` as the `AttributeName`, and use the
    # `ValuesToAdd` parameter to add a list of IDs of the Amazon Web
    # Services accounts that are authorized to restore the manual cluster
    # snapshot. Use the value `all` to make the manual cluster snapshot
    # public, which means that it can be copied or restored by all Amazon
    # Web Services accounts. Do not add the `all` value for any manual
    # cluster snapshots that contain private information that you don't want
    # available to all Amazon Web Services accounts. If a manual cluster
    # snapshot is encrypted, it can be shared, but only by specifying a list
    # of authorized Amazon Web Services account IDs for the `ValuesToAdd`
    # parameter. You can't use `all` as a value for that parameter in this
    # case.
    query_operation modify_db_cluster_snapshot_attribute, "ModifyDBClusterSnapshotAttribute", ::AWS::DocDB::ModifyDBClusterSnapshotAttributeMessage, ::AWS::DocDB::ModifyDBClusterSnapshotAttributeResponse,
      errors: [DBClusterSnapshotNotFoundFault, InvalidDBClusterSnapshotStateFault, {SharedSnapshotQuotaExceededFault, "SharedSnapshotQuotaExceeded", "SharedSnapshotQuotaExceededFault"}]

    # Modifies settings for an instance. You can change one or more database
    # configuration parameters by specifying these parameters and the new
    # values in the request.
    query_operation modify_db_instance, "ModifyDBInstance", ::AWS::DocDB::ModifyDBInstanceMessage, ::AWS::DocDB::ModifyDBInstanceResponse,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, {CertificateNotFoundFault, "CertificateNotFound", "CertificateNotFoundFault"}, {DBInstanceAlreadyExistsFault, "DBInstanceAlreadyExists", "DBInstanceAlreadyExistsFault"}, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, {DBUpgradeDependencyFailureFault, "DBUpgradeDependencyFailure", "DBUpgradeDependencyFailureFault"}, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {InvalidDBSecurityGroupStateFault, "InvalidDBSecurityGroupState", "InvalidDBSecurityGroupStateFault"}, InvalidVPCNetworkStateFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}]

    # Modifies an existing subnet group. subnet groups must contain at least
    # one subnet in at least two Availability Zones in the Amazon Web
    # Services Region.
    query_operation modify_db_subnet_group, "ModifyDBSubnetGroup", ::AWS::DocDB::ModifyDBSubnetGroupMessage, ::AWS::DocDB::ModifyDBSubnetGroupResponse,
      errors: [DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, DBSubnetQuotaExceededFault, InvalidSubnet, SubnetAlreadyInUse]

    # Modifies an existing Amazon DocumentDB event notification
    # subscription.
    query_operation modify_event_subscription, "ModifyEventSubscription", ::AWS::DocDB::ModifyEventSubscriptionMessage, ::AWS::DocDB::ModifyEventSubscriptionResponse,
      errors: [{EventSubscriptionQuotaExceededFault, "EventSubscriptionQuotaExceeded", "EventSubscriptionQuotaExceededFault"}, {SNSInvalidTopicFault, "SNSInvalidTopic", "SNSInvalidTopicFault"}, {SNSNoAuthorizationFault, "SNSNoAuthorization", "SNSNoAuthorizationFault"}, {SNSTopicArnNotFoundFault, "SNSTopicArnNotFound", "SNSTopicArnNotFoundFault"}, {SubscriptionCategoryNotFoundFault, "SubscriptionCategoryNotFound", "SubscriptionCategoryNotFoundFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Modify a setting for an Amazon DocumentDB global cluster. You can
    # change one or more configuration parameters (for example: deletion
    # protection), or the global cluster identifier by specifying these
    # parameters and the new values in the request.
    #
    # **Note:**
    #
    # This action only applies to Amazon DocumentDB clusters.
    query_operation modify_global_cluster, "ModifyGlobalCluster", ::AWS::DocDB::ModifyGlobalClusterMessage, ::AWS::DocDB::ModifyGlobalClusterResponse,
      errors: [GlobalClusterNotFoundFault, InvalidGlobalClusterStateFault]

    # You might need to reboot your instance, usually for maintenance
    # reasons. For example, if you make certain changes, or if you change
    # the cluster parameter group that is associated with the instance, you
    # must reboot the instance for the changes to take effect.
    #
    # Rebooting an instance restarts the database engine service. Rebooting
    # an instance results in a momentary outage, during which the instance
    # status is set to *rebooting*.
    query_operation reboot_db_instance, "RebootDBInstance", ::AWS::DocDB::RebootDBInstanceMessage, ::AWS::DocDB::RebootDBInstanceResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Detaches an Amazon DocumentDB secondary cluster from a global cluster.
    # The cluster becomes a standalone cluster with read-write capability
    # instead of being read-only and receiving data from a primary in a
    # different region.
    #
    # **Note:**
    #
    # This action only applies to Amazon DocumentDB clusters.
    query_operation remove_from_global_cluster, "RemoveFromGlobalCluster", ::AWS::DocDB::RemoveFromGlobalClusterMessage, ::AWS::DocDB::RemoveFromGlobalClusterResponse,
      errors: [DBClusterNotFoundFault, GlobalClusterNotFoundFault, InvalidGlobalClusterStateFault]

    # Removes a source identifier from an existing Amazon DocumentDB event
    # notification subscription.
    query_operation remove_source_identifier_from_subscription, "RemoveSourceIdentifierFromSubscription", ::AWS::DocDB::RemoveSourceIdentifierFromSubscriptionMessage, ::AWS::DocDB::RemoveSourceIdentifierFromSubscriptionResponse,
      errors: [{SourceNotFoundFault, "SourceNotFound", "SourceNotFoundFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Removes metadata tags from an Amazon DocumentDB resource.
    query_operation remove_tags_from_resource, "RemoveTagsFromResource", ::AWS::DocDB::RemoveTagsFromResourceMessage, nil, return_type: Nil,
      errors: [DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}]

    # Modifies the parameters of a cluster parameter group to the default
    # value. To reset specific parameters, submit a list of the following:
    # `ParameterName` and `ApplyMethod`. To reset the entire cluster
    # parameter group, specify the `DBClusterParameterGroupName` and
    # `ResetAllParameters` parameters.
    #
    # When you reset the entire group, dynamic parameters are updated
    # immediately and static parameters are set to `pending-reboot` to take
    # effect on the next DB instance reboot.
    query_operation reset_db_cluster_parameter_group, "ResetDBClusterParameterGroup", ::AWS::DocDB::ResetDBClusterParameterGroupMessage, ::AWS::DocDB::DBClusterParameterGroupNameMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Creates a new cluster from a snapshot or cluster snapshot.
    #
    # If a snapshot is specified, the target cluster is created from the
    # source DB snapshot with a default configuration and default security
    # group.
    #
    # If a cluster snapshot is specified, the target cluster is created from
    # the source cluster restore point with the same configuration as the
    # original source DB cluster, except that the new cluster is created
    # with the default security group.
    query_operation restore_db_cluster_from_snapshot, "RestoreDBClusterFromSnapshot", ::AWS::DocDB::RestoreDBClusterFromSnapshotMessage, ::AWS::DocDB::RestoreDBClusterFromSnapshotResponse,
      errors: [DBClusterAlreadyExistsFault, DBClusterQuotaExceededFault, DBClusterSnapshotNotFoundFault, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}, DBSubnetGroupNotFoundFault, InsufficientDBClusterCapacityFault, {InsufficientStorageClusterCapacityFault, "InsufficientStorageClusterCapacity", "InsufficientStorageClusterCapacityFault"}, InvalidDBClusterSnapshotStateFault, {InvalidDBSnapshotStateFault, "InvalidDBSnapshotState", "InvalidDBSnapshotStateFault"}, InvalidRestoreFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}]

    # Restores a cluster to an arbitrary point in time. Users can restore to
    # any point in time before `LatestRestorableTime` for up to
    # `BackupRetentionPeriod` days. The target cluster is created from the
    # source cluster with the same configuration as the original cluster,
    # except that the new cluster is created with the default security
    # group.
    query_operation restore_db_cluster_to_point_in_time, "RestoreDBClusterToPointInTime", ::AWS::DocDB::RestoreDBClusterToPointInTimeMessage, ::AWS::DocDB::RestoreDBClusterToPointInTimeResponse,
      errors: [DBClusterAlreadyExistsFault, DBClusterNotFoundFault, DBClusterQuotaExceededFault, DBClusterSnapshotNotFoundFault, DBSubnetGroupNotFoundFault, InsufficientDBClusterCapacityFault, {InsufficientStorageClusterCapacityFault, "InsufficientStorageClusterCapacity", "InsufficientStorageClusterCapacityFault"}, InvalidDBClusterSnapshotStateFault, InvalidDBClusterStateFault, {InvalidDBSnapshotStateFault, "InvalidDBSnapshotState", "InvalidDBSnapshotStateFault"}, InvalidRestoreFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}]

    # Restarts the stopped cluster that is specified by
    # `DBClusterIdentifier`. For more information, see [Stopping and
    # Starting an Amazon DocumentDB
    # Cluster](https://docs.aws.amazon.com/documentdb/latest/devguide/db-cluster-stop-start.html).
    query_operation start_db_cluster, "StartDBCluster", ::AWS::DocDB::StartDBClusterMessage, ::AWS::DocDB::StartDBClusterResponse,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Stops the running cluster that is specified by `DBClusterIdentifier`.
    # The cluster must be in the *available* state. For more information,
    # see [Stopping and Starting an Amazon DocumentDB
    # Cluster](https://docs.aws.amazon.com/documentdb/latest/devguide/db-cluster-stop-start.html).
    query_operation stop_db_cluster, "StopDBCluster", ::AWS::DocDB::StopDBClusterMessage, ::AWS::DocDB::StopDBClusterResponse,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Switches over the specified secondary Amazon DocumentDB cluster to be
    # the new primary Amazon DocumentDB cluster in the global database
    # cluster.
    query_operation switchover_global_cluster, "SwitchoverGlobalCluster", ::AWS::DocDB::SwitchoverGlobalClusterMessage, ::AWS::DocDB::SwitchoverGlobalClusterResponse,
      errors: [DBClusterNotFoundFault, GlobalClusterNotFoundFault, InvalidDBClusterStateFault, InvalidGlobalClusterStateFault]

    def describe_certificates_pages(input : DescribeCertificatesMessage) : ::Iterator(CertificateMessage)
      Paginators::DescribeCertificates.new(self, input)
    end

    define_kwargs_overload(:describe_certificates_pages, DescribeCertificatesMessage, ::Iterator(CertificateMessage))

    def describe_certificates_each_item(input : DescribeCertificatesMessage) : ::Iterator(Certificate)
      describe_certificates_pages(input).flat_map do |page|
        page.certificates || ::Array(Certificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_certificates_each_item, DescribeCertificatesMessage, ::Iterator(Certificate))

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
      {name: :add_source_identifier_to_subscription, input: AddSourceIdentifierToSubscriptionMessage, output: AddSourceIdentifierToSubscriptionResponse, kind: :request},
      {name: :add_tags_to_resource, input: AddTagsToResourceMessage, output: Nil, kind: :request},
      {name: :apply_pending_maintenance_action, input: ApplyPendingMaintenanceActionMessage, output: ApplyPendingMaintenanceActionResponse, kind: :request},
      {name: :copy_db_cluster_parameter_group, input: CopyDBClusterParameterGroupMessage, output: CopyDBClusterParameterGroupResponse, kind: :request},
      {name: :copy_db_cluster_snapshot, input: CopyDBClusterSnapshotMessage, output: CopyDBClusterSnapshotResponse, kind: :request},
      {name: :create_db_cluster, input: CreateDBClusterMessage, output: CreateDBClusterResponse, kind: :request},
      {name: :create_db_cluster_parameter_group, input: CreateDBClusterParameterGroupMessage, output: CreateDBClusterParameterGroupResponse, kind: :request},
      {name: :create_db_cluster_snapshot, input: CreateDBClusterSnapshotMessage, output: CreateDBClusterSnapshotResponse, kind: :request},
      {name: :create_db_instance, input: CreateDBInstanceMessage, output: CreateDBInstanceResponse, kind: :request},
      {name: :create_db_subnet_group, input: CreateDBSubnetGroupMessage, output: CreateDBSubnetGroupResponse, kind: :request},
      {name: :create_event_subscription, input: CreateEventSubscriptionMessage, output: CreateEventSubscriptionResponse, kind: :request},
      {name: :create_global_cluster, input: CreateGlobalClusterMessage, output: CreateGlobalClusterResponse, kind: :request},
      {name: :delete_db_cluster, input: DeleteDBClusterMessage, output: DeleteDBClusterResponse, kind: :request},
      {name: :delete_db_cluster_parameter_group, input: DeleteDBClusterParameterGroupMessage, output: Nil, kind: :request},
      {name: :delete_db_cluster_snapshot, input: DeleteDBClusterSnapshotMessage, output: DeleteDBClusterSnapshotResponse, kind: :request},
      {name: :delete_db_instance, input: DeleteDBInstanceMessage, output: DeleteDBInstanceResponse, kind: :request},
      {name: :delete_db_subnet_group, input: DeleteDBSubnetGroupMessage, output: Nil, kind: :request},
      {name: :delete_event_subscription, input: DeleteEventSubscriptionMessage, output: DeleteEventSubscriptionResponse, kind: :request},
      {name: :delete_global_cluster, input: DeleteGlobalClusterMessage, output: DeleteGlobalClusterResponse, kind: :request},
      {name: :describe_certificates, input: DescribeCertificatesMessage, output: CertificateMessage, kind: :request},
      {name: :describe_db_cluster_parameter_groups, input: DescribeDBClusterParameterGroupsMessage, output: DBClusterParameterGroupsMessage, kind: :request},
      {name: :describe_db_cluster_parameters, input: DescribeDBClusterParametersMessage, output: DBClusterParameterGroupDetails, kind: :request},
      {name: :describe_db_clusters, input: DescribeDBClustersMessage, output: DBClusterMessage, kind: :request},
      {name: :describe_db_cluster_snapshot_attributes, input: DescribeDBClusterSnapshotAttributesMessage, output: DescribeDBClusterSnapshotAttributesResponse, kind: :request},
      {name: :describe_db_cluster_snapshots, input: DescribeDBClusterSnapshotsMessage, output: DBClusterSnapshotMessage, kind: :request},
      {name: :describe_db_engine_versions, input: DescribeDBEngineVersionsMessage, output: DBEngineVersionMessage, kind: :request},
      {name: :describe_db_instances, input: DescribeDBInstancesMessage, output: DBInstanceMessage, kind: :request},
      {name: :describe_db_subnet_groups, input: DescribeDBSubnetGroupsMessage, output: DBSubnetGroupMessage, kind: :request},
      {name: :describe_engine_default_cluster_parameters, input: DescribeEngineDefaultClusterParametersMessage, output: DescribeEngineDefaultClusterParametersResponse, kind: :request},
      {name: :describe_event_categories, input: DescribeEventCategoriesMessage, output: EventCategoriesMessage, kind: :request},
      {name: :describe_events, input: DescribeEventsMessage, output: EventsMessage, kind: :request},
      {name: :describe_event_subscriptions, input: DescribeEventSubscriptionsMessage, output: EventSubscriptionsMessage, kind: :request},
      {name: :describe_global_clusters, input: DescribeGlobalClustersMessage, output: GlobalClustersMessage, kind: :request},
      {name: :describe_orderable_db_instance_options, input: DescribeOrderableDBInstanceOptionsMessage, output: OrderableDBInstanceOptionsMessage, kind: :request},
      {name: :describe_pending_maintenance_actions, input: DescribePendingMaintenanceActionsMessage, output: PendingMaintenanceActionsMessage, kind: :request},
      {name: :describe_serverless_v2_platform_versions, input: DescribeServerlessV2PlatformVersionsMessage, output: ServerlessV2PlatformVersionsMessage, kind: :request},
      {name: :failover_db_cluster, input: FailoverDBClusterMessage, output: FailoverDBClusterResponse, kind: :request},
      {name: :failover_global_cluster, input: FailoverGlobalClusterMessage, output: FailoverGlobalClusterResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceMessage, output: TagListMessage, kind: :request},
      {name: :modify_db_cluster, input: ModifyDBClusterMessage, output: ModifyDBClusterResponse, kind: :request},
      {name: :modify_db_cluster_parameter_group, input: ModifyDBClusterParameterGroupMessage, output: DBClusterParameterGroupNameMessage, kind: :request},
      {name: :modify_db_cluster_snapshot_attribute, input: ModifyDBClusterSnapshotAttributeMessage, output: ModifyDBClusterSnapshotAttributeResponse, kind: :request},
      {name: :modify_db_instance, input: ModifyDBInstanceMessage, output: ModifyDBInstanceResponse, kind: :request},
      {name: :modify_db_subnet_group, input: ModifyDBSubnetGroupMessage, output: ModifyDBSubnetGroupResponse, kind: :request},
      {name: :modify_event_subscription, input: ModifyEventSubscriptionMessage, output: ModifyEventSubscriptionResponse, kind: :request},
      {name: :modify_global_cluster, input: ModifyGlobalClusterMessage, output: ModifyGlobalClusterResponse, kind: :request},
      {name: :reboot_db_instance, input: RebootDBInstanceMessage, output: RebootDBInstanceResponse, kind: :request},
      {name: :remove_from_global_cluster, input: RemoveFromGlobalClusterMessage, output: RemoveFromGlobalClusterResponse, kind: :request},
      {name: :remove_source_identifier_from_subscription, input: RemoveSourceIdentifierFromSubscriptionMessage, output: RemoveSourceIdentifierFromSubscriptionResponse, kind: :request},
      {name: :remove_tags_from_resource, input: RemoveTagsFromResourceMessage, output: Nil, kind: :request},
      {name: :reset_db_cluster_parameter_group, input: ResetDBClusterParameterGroupMessage, output: DBClusterParameterGroupNameMessage, kind: :request},
      {name: :restore_db_cluster_from_snapshot, input: RestoreDBClusterFromSnapshotMessage, output: RestoreDBClusterFromSnapshotResponse, kind: :request},
      {name: :restore_db_cluster_to_point_in_time, input: RestoreDBClusterToPointInTimeMessage, output: RestoreDBClusterToPointInTimeResponse, kind: :request},
      {name: :start_db_cluster, input: StartDBClusterMessage, output: StartDBClusterResponse, kind: :request},
      {name: :stop_db_cluster, input: StopDBClusterMessage, output: StopDBClusterResponse, kind: :request},
      {name: :switchover_global_cluster, input: SwitchoverGlobalClusterMessage, output: SwitchoverGlobalClusterResponse, kind: :request},
    }
  end
end
