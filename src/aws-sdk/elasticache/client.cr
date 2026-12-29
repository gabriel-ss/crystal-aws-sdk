require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::ElastiCache
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("elasticache", "2015-02-02", config, sdk_id: "ElastiCache")
    end

    # A tag is a key-value pair where the key and value are case-sensitive.
    # You can use tags to categorize and track all your ElastiCache
    # resources. When you add or remove tags on replication groups, those
    # actions will be replicated to all nodes in the replication group. For
    # more information, see [Resource-level
    # permissions](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/IAM.ResourceLevelPermissions.html).
    #
    # For example, you can use cost-allocation tags to your ElastiCache
    # resources, Amazon generates a cost allocation report as a
    # comma-separated value (CSV) file with your usage and costs aggregated
    # by your tags. You can apply tags that represent business categories
    # (such as cost centers, application names, or owners) to organize your
    # costs across multiple services.
    #
    # For more information, see [Using Cost Allocation Tags in Amazon
    # ElastiCache](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/Tagging.html)
    # in the *ElastiCache User Guide*.
    query_operation add_tags_to_resource, "AddTagsToResource", ::AWS::ElastiCache::AddTagsToResourceMessage, ::AWS::ElastiCache::TagListMessage,
      errors: [{CacheClusterNotFoundFault, "CacheClusterNotFound", "CacheClusterNotFoundFault"}, {CacheParameterGroupNotFoundFault, "CacheParameterGroupNotFound", "CacheParameterGroupNotFoundFault"}, {CacheSecurityGroupNotFoundFault, "CacheSecurityGroupNotFound", "CacheSecurityGroupNotFoundFault"}, CacheSubnetGroupNotFoundFault, GlobalReplicationGroupNotFoundFault, {InvalidARNFault, "InvalidARN", "InvalidARNFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, InvalidServerlessCacheSnapshotStateFault, InvalidServerlessCacheStateFault, ReplicationGroupNotFoundFault, {ReservedCacheNodeNotFoundFault, "ReservedCacheNodeNotFound", "ReservedCacheNodeNotFoundFault"}, ServerlessCacheNotFoundFault, ServerlessCacheSnapshotNotFoundFault, SnapshotNotFoundFault, TagQuotaPerResourceExceeded, {UserGroupNotFoundFault, "UserGroupNotFound", "UserGroupNotFoundFault"}, {UserNotFoundFault, "UserNotFound", "UserNotFoundFault"}]

    # Allows network ingress to a cache security group. Applications using
    # ElastiCache must be running on Amazon EC2, and Amazon EC2 security
    # groups are used as the authorization mechanism.
    #
    # **Note:**
    #
    # You cannot authorize ingress from an Amazon EC2 security group in one
    # region to an ElastiCache cluster in another region.
    query_operation authorize_cache_security_group_ingress, "AuthorizeCacheSecurityGroupIngress", ::AWS::ElastiCache::AuthorizeCacheSecurityGroupIngressMessage, ::AWS::ElastiCache::AuthorizeCacheSecurityGroupIngressResponse,
      errors: [{AuthorizationAlreadyExistsFault, "AuthorizationAlreadyExists", "AuthorizationAlreadyExistsFault"}, {CacheSecurityGroupNotFoundFault, "CacheSecurityGroupNotFound", "CacheSecurityGroupNotFoundFault"}, {InvalidCacheSecurityGroupStateFault, "InvalidCacheSecurityGroupState", "InvalidCacheSecurityGroupStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Apply the service update. For more information on service updates and
    # applying them, see [Applying Service
    # Updates](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/applying-updates.html).
    query_operation batch_apply_update_action, "BatchApplyUpdateAction", ::AWS::ElastiCache::BatchApplyUpdateActionMessage, ::AWS::ElastiCache::UpdateActionResultsMessage,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, ServiceUpdateNotFoundFault]

    # Stop the service update. For more information on service updates and
    # stopping them, see [Stopping Service
    # Updates](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/stopping-self-service-updates.html).
    query_operation batch_stop_update_action, "BatchStopUpdateAction", ::AWS::ElastiCache::BatchStopUpdateActionMessage, ::AWS::ElastiCache::UpdateActionResultsMessage,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, ServiceUpdateNotFoundFault]

    # Completes the migration of data.
    query_operation complete_migration, "CompleteMigration", ::AWS::ElastiCache::CompleteMigrationMessage, ::AWS::ElastiCache::CompleteMigrationResponse,
      errors: [{InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, InvalidServerlessCacheStateFault, MigrationHealthFault, ReplicationGroupNotFoundFault, ReplicationGroupNotUnderMigrationFault, ServerlessCacheNotFoundFault, ServerlessCacheNotUnderMigrationFault]

    # Creates a copy of an existing serverless cache’s snapshot. Available
    # for Valkey, Redis OSS and Serverless Memcached only.
    query_operation copy_serverless_cache_snapshot, "CopyServerlessCacheSnapshot", ::AWS::ElastiCache::CopyServerlessCacheSnapshotRequest, ::AWS::ElastiCache::CopyServerlessCacheSnapshotResponse,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, InvalidServerlessCacheSnapshotStateFault, ServerlessCacheSnapshotAlreadyExistsFault, ServerlessCacheSnapshotNotFoundFault, ServerlessCacheSnapshotQuotaExceededFault, ServiceLinkedRoleNotFoundFault, TagQuotaPerResourceExceeded]

    # Makes a copy of an existing snapshot.
    #
    # **Note:**
    #
    # This operation is valid for Valkey or Redis OSS only.
    #
    # **Important:**
    #
    # Users or groups that have permissions to use the `CopySnapshot`
    # operation can create their own Amazon S3 buckets and copy snapshots to
    # it. To control access to your snapshots, use an IAM policy to control
    # who has the ability to use the `CopySnapshot` operation. For more
    # information about using IAM to control the use of ElastiCache
    # operations, see [Exporting
    # Snapshots](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/backups-exporting.html)
    # and [Authentication & Access
    # Control](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/IAM.html).
    #
    # You could receive the following error messages.
    #
    # **Error Messages**
    #
    # - **Error Message:** The S3 bucket %s is outside of the region.
    #   **Solution:** Create an Amazon S3 bucket in the same region as your
    #   snapshot. For more information, see [Step 1: Create an Amazon S3
    #   Bucket](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/backups-exporting.html#backups-exporting-create-s3-bucket)
    #   in the ElastiCache User Guide.
    # - **Error Message:** The S3 bucket %s does not exist. **Solution:**
    #   Create an Amazon S3 bucket in the same region as your snapshot. For
    #   more information, see [Step 1: Create an Amazon S3
    #   Bucket](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/backups-exporting.html#backups-exporting-create-s3-bucket)
    #   in the ElastiCache User Guide.
    # - **Error Message:** The S3 bucket %s is not owned by the
    #   authenticated user. **Solution:** Create an Amazon S3 bucket in the
    #   same region as your snapshot. For more information, see [Step 1:
    #   Create an Amazon S3
    #   Bucket](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/backups-exporting.html#backups-exporting-create-s3-bucket)
    #   in the ElastiCache User Guide.
    # - **Error Message:** The authenticated user does not have sufficient
    #   permissions to perform the desired activity. **Solution:** Contact
    #   your system administrator to get the needed permissions.
    # - **Error Message:** The S3 bucket %s already contains an object with
    #   key %s. **Solution:** Give the `TargetSnapshotName` a new and unique
    #   value. If exporting a snapshot, you could alternatively create a new
    #   Amazon S3 bucket and use this same value for `TargetSnapshotName`.
    # - **Error Message:** ElastiCache has not been granted READ permissions
    #   %s on the S3 Bucket. **Solution:** Add List and Read permissions on
    #   the bucket. For more information, see [Step 2: Grant ElastiCache
    #   Access to Your Amazon S3
    #   Bucket](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/backups-exporting.html#backups-exporting-grant-access)
    #   in the ElastiCache User Guide.
    # - **Error Message:** ElastiCache has not been granted WRITE
    #   permissions %s on the S3 Bucket. **Solution:** Add Upload/Delete
    #   permissions on the bucket. For more information, see [Step 2: Grant
    #   ElastiCache Access to Your Amazon S3
    #   Bucket](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/backups-exporting.html#backups-exporting-grant-access)
    #   in the ElastiCache User Guide.
    # - **Error Message:** ElastiCache has not been granted READ_ACP
    #   permissions %s on the S3 Bucket. **Solution:** Add View Permissions
    #   on the bucket. For more information, see [Step 2: Grant ElastiCache
    #   Access to Your Amazon S3
    #   Bucket](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/backups-exporting.html#backups-exporting-grant-access)
    #   in the ElastiCache User Guide.
    query_operation copy_snapshot, "CopySnapshot", ::AWS::ElastiCache::CopySnapshotMessage, ::AWS::ElastiCache::CopySnapshotResponse,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidSnapshotStateFault, "InvalidSnapshotState", "InvalidSnapshotStateFault"}, SnapshotAlreadyExistsFault, SnapshotNotFoundFault, SnapshotQuotaExceededFault, TagQuotaPerResourceExceeded]

    # Creates a cluster. All nodes in the cluster run the same
    # protocol-compliant cache engine software, either Memcached, Valkey or
    # Redis OSS.
    #
    # This operation is not supported for Valkey or Redis OSS (cluster mode
    # enabled) clusters.
    query_operation create_cache_cluster, "CreateCacheCluster", ::AWS::ElastiCache::CreateCacheClusterMessage, ::AWS::ElastiCache::CreateCacheClusterResponse,
      errors: [{CacheClusterAlreadyExistsFault, "CacheClusterAlreadyExists", "CacheClusterAlreadyExistsFault"}, {CacheParameterGroupNotFoundFault, "CacheParameterGroupNotFound", "CacheParameterGroupNotFoundFault"}, {CacheSecurityGroupNotFoundFault, "CacheSecurityGroupNotFound", "CacheSecurityGroupNotFoundFault"}, CacheSubnetGroupNotFoundFault, {ClusterQuotaForCustomerExceededFault, "ClusterQuotaForCustomerExceeded", "ClusterQuotaForCustomerExceededFault"}, {InsufficientCacheClusterCapacityFault, "InsufficientCacheClusterCapacity", "InsufficientCacheClusterCapacityFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, InvalidVPCNetworkStateFault, {NodeQuotaForClusterExceededFault, "NodeQuotaForClusterExceeded", "NodeQuotaForClusterExceededFault"}, {NodeQuotaForCustomerExceededFault, "NodeQuotaForCustomerExceeded", "NodeQuotaForCustomerExceededFault"}, ReplicationGroupNotFoundFault, TagQuotaPerResourceExceeded]

    # Creates a new Amazon ElastiCache cache parameter group. An ElastiCache
    # cache parameter group is a collection of parameters and their values
    # that are applied to all of the nodes in any cluster or replication
    # group using the CacheParameterGroup.
    #
    # A newly created CacheParameterGroup is an exact duplicate of the
    # default parameter group for the CacheParameterGroupFamily. To
    # customize the newly created CacheParameterGroup you can change the
    # values of specific parameters. For more information, see:
    #
    # - [ModifyCacheParameterGroup](https://docs.aws.amazon.com/AmazonElastiCache/latest/APIReference/API_ModifyCacheParameterGroup.html)
    #   in the ElastiCache API Reference.
    # - [Parameters and Parameter
    #   Groups](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/ParameterGroups.html)
    #   in the ElastiCache User Guide.
    query_operation create_cache_parameter_group, "CreateCacheParameterGroup", ::AWS::ElastiCache::CreateCacheParameterGroupMessage, ::AWS::ElastiCache::CreateCacheParameterGroupResponse,
      errors: [{CacheParameterGroupAlreadyExistsFault, "CacheParameterGroupAlreadyExists", "CacheParameterGroupAlreadyExistsFault"}, {CacheParameterGroupQuotaExceededFault, "CacheParameterGroupQuotaExceeded", "CacheParameterGroupQuotaExceededFault"}, {InvalidCacheParameterGroupStateFault, "InvalidCacheParameterGroupState", "InvalidCacheParameterGroupStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, TagQuotaPerResourceExceeded]

    # Creates a new cache security group. Use a cache security group to
    # control access to one or more clusters.
    #
    # Cache security groups are only used when you are creating a cluster
    # outside of an Amazon Virtual Private Cloud (Amazon VPC). If you are
    # creating a cluster inside of a VPC, use a cache subnet group instead.
    # For more information, see
    # [CreateCacheSubnetGroup](https://docs.aws.amazon.com/AmazonElastiCache/latest/APIReference/API_CreateCacheSubnetGroup.html).
    query_operation create_cache_security_group, "CreateCacheSecurityGroup", ::AWS::ElastiCache::CreateCacheSecurityGroupMessage, ::AWS::ElastiCache::CreateCacheSecurityGroupResponse,
      errors: [{CacheSecurityGroupAlreadyExistsFault, "CacheSecurityGroupAlreadyExists", "CacheSecurityGroupAlreadyExistsFault"}, {CacheSecurityGroupQuotaExceededFault, "QuotaExceeded.CacheSecurityGroup", "CacheSecurityGroupQuotaExceededFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, TagQuotaPerResourceExceeded]

    # Creates a new cache subnet group.
    #
    # Use this parameter only when you are creating a cluster in an Amazon
    # Virtual Private Cloud (Amazon VPC).
    query_operation create_cache_subnet_group, "CreateCacheSubnetGroup", ::AWS::ElastiCache::CreateCacheSubnetGroupMessage, ::AWS::ElastiCache::CreateCacheSubnetGroupResponse,
      errors: [{CacheSubnetGroupAlreadyExistsFault, "CacheSubnetGroupAlreadyExists", "CacheSubnetGroupAlreadyExistsFault"}, {CacheSubnetGroupQuotaExceededFault, "CacheSubnetGroupQuotaExceeded", "CacheSubnetGroupQuotaExceededFault"}, CacheSubnetQuotaExceededFault, InvalidSubnet, SubnetNotAllowedFault, TagQuotaPerResourceExceeded]

    # Global Datastore offers fully managed, fast, reliable and secure
    # cross-region replication. Using Global Datastore with Valkey or Redis
    # OSS, you can create cross-region read replica clusters for ElastiCache
    # to enable low-latency reads and disaster recovery across regions. For
    # more information, see [Replication Across Regions Using Global
    # Datastore](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/Redis-Global-Datastore.html).
    #
    # - The **GlobalReplicationGroupIdSuffix** is the name of the Global
    #   datastore.
    # - The **PrimaryReplicationGroupId** represents the name of the primary
    #   cluster that accepts writes and will replicate updates to the
    #   secondary cluster.
    query_operation create_global_replication_group, "CreateGlobalReplicationGroup", ::AWS::ElastiCache::CreateGlobalReplicationGroupMessage, ::AWS::ElastiCache::CreateGlobalReplicationGroupResponse,
      errors: [GlobalReplicationGroupAlreadyExistsFault, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, ReplicationGroupNotFoundFault, ServiceLinkedRoleNotFoundFault, TagQuotaPerResourceExceeded]

    # Creates a Valkey or Redis OSS (cluster mode disabled) or a Valkey or
    # Redis OSS (cluster mode enabled) replication group.
    #
    # This API can be used to create a standalone regional replication group
    # or a secondary replication group associated with a Global datastore.
    #
    # A Valkey or Redis OSS (cluster mode disabled) replication group is a
    # collection of nodes, where one of the nodes is a read/write primary
    # and the others are read-only replicas. Writes to the primary are
    # asynchronously propagated to the replicas.
    #
    # A Valkey or Redis OSS cluster-mode enabled cluster is comprised of
    # from 1 to 90 shards (API/CLI: node groups). Each shard has a primary
    # node and up to 5 read-only replica nodes. The configuration can range
    # from 90 shards and 0 replicas to 15 shards and 5 replicas, which is
    # the maximum number or replicas allowed.
    #
    # The node or shard limit can be increased to a maximum of 500 per
    # cluster if the Valkey or Redis OSS engine version is 5.0.6 or higher.
    # For example, you can choose to configure a 500 node cluster that
    # ranges between 83 shards (one primary and 5 replicas per shard) and
    # 500 shards (single primary and no replicas). Make sure there are
    # enough available IP addresses to accommodate the increase. Common
    # pitfalls include the subnets in the subnet group have too small a CIDR
    # range or the subnets are shared and heavily used by other clusters.
    # For more information, see [Creating a Subnet
    # Group](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/SubnetGroups.Creating.html).
    # For versions below 5.0.6, the limit is 250 per cluster.
    #
    # To request a limit increase, see [Amazon Service
    # Limits](https://docs.aws.amazon.com/general/latest/gr/aws_service_limits.html)
    # and choose the limit type **Nodes per cluster per instance type**.
    #
    # When a Valkey or Redis OSS (cluster mode disabled) replication group
    # has been successfully created, you can add one or more read replicas
    # to it, up to a total of 5 read replicas. If you need to increase or
    # decrease the number of node groups (console: shards), you can use
    # scaling. For more information, see [Scaling self-designed
    # clusters](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/Scaling.html)
    # in the *ElastiCache User Guide*.
    #
    # **Note:**
    #
    # This operation is valid for Valkey and Redis OSS only.
    query_operation create_replication_group, "CreateReplicationGroup", ::AWS::ElastiCache::CreateReplicationGroupMessage, ::AWS::ElastiCache::CreateReplicationGroupResponse,
      errors: [{CacheClusterNotFoundFault, "CacheClusterNotFound", "CacheClusterNotFoundFault"}, {CacheParameterGroupNotFoundFault, "CacheParameterGroupNotFound", "CacheParameterGroupNotFoundFault"}, {CacheSecurityGroupNotFoundFault, "CacheSecurityGroupNotFound", "CacheSecurityGroupNotFoundFault"}, CacheSubnetGroupNotFoundFault, {ClusterQuotaForCustomerExceededFault, "ClusterQuotaForCustomerExceeded", "ClusterQuotaForCustomerExceededFault"}, GlobalReplicationGroupNotFoundFault, {InsufficientCacheClusterCapacityFault, "InsufficientCacheClusterCapacity", "InsufficientCacheClusterCapacityFault"}, {InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}, {InvalidGlobalReplicationGroupStateFault, "InvalidGlobalReplicationGroupState", "InvalidGlobalReplicationGroupStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidUserGroupStateFault, "InvalidUserGroupState", "InvalidUserGroupStateFault"}, InvalidVPCNetworkStateFault, {NodeGroupsPerReplicationGroupQuotaExceededFault, "NodeGroupsPerReplicationGroupQuotaExceeded", "NodeGroupsPerReplicationGroupQuotaExceededFault"}, {NodeQuotaForClusterExceededFault, "NodeQuotaForClusterExceeded", "NodeQuotaForClusterExceededFault"}, {NodeQuotaForCustomerExceededFault, "NodeQuotaForCustomerExceeded", "NodeQuotaForCustomerExceededFault"}, {ReplicationGroupAlreadyExistsFault, "ReplicationGroupAlreadyExists", "ReplicationGroupAlreadyExistsFault"}, TagQuotaPerResourceExceeded, {UserGroupNotFoundFault, "UserGroupNotFound", "UserGroupNotFoundFault"}]

    # Creates a serverless cache.
    query_operation create_serverless_cache, "CreateServerlessCache", ::AWS::ElastiCache::CreateServerlessCacheRequest, ::AWS::ElastiCache::CreateServerlessCacheResponse,
      errors: [InvalidCredentialsException, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, InvalidServerlessCacheStateFault, {InvalidUserGroupStateFault, "InvalidUserGroupState", "InvalidUserGroupStateFault"}, ServerlessCacheAlreadyExistsFault, ServerlessCacheNotFoundFault, ServerlessCacheQuotaForCustomerExceededFault, ServiceLinkedRoleNotFoundFault, TagQuotaPerResourceExceeded, {UserGroupNotFoundFault, "UserGroupNotFound", "UserGroupNotFoundFault"}]

    # This API creates a copy of an entire ServerlessCache at a specific
    # moment in time. Available for Valkey, Redis OSS and Serverless
    # Memcached only.
    query_operation create_serverless_cache_snapshot, "CreateServerlessCacheSnapshot", ::AWS::ElastiCache::CreateServerlessCacheSnapshotRequest, ::AWS::ElastiCache::CreateServerlessCacheSnapshotResponse,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, InvalidServerlessCacheStateFault, ServerlessCacheNotFoundFault, ServerlessCacheSnapshotAlreadyExistsFault, ServerlessCacheSnapshotQuotaExceededFault, ServiceLinkedRoleNotFoundFault, TagQuotaPerResourceExceeded]

    # Creates a copy of an entire cluster or replication group at a specific
    # moment in time.
    #
    # **Note:**
    #
    # This operation is valid for Valkey or Redis OSS only.
    query_operation create_snapshot, "CreateSnapshot", ::AWS::ElastiCache::CreateSnapshotMessage, ::AWS::ElastiCache::CreateSnapshotResponse,
      errors: [{CacheClusterNotFoundFault, "CacheClusterNotFound", "CacheClusterNotFoundFault"}, {InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, ReplicationGroupNotFoundFault, SnapshotAlreadyExistsFault, SnapshotFeatureNotSupportedFault, SnapshotQuotaExceededFault, TagQuotaPerResourceExceeded]

    # For Valkey engine version 7.2 onwards and Redis OSS 6.0 to 7.1:
    # Creates a user. For more information, see [Using Role Based Access
    # Control
    # (RBAC)](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/Clusters.RBAC.html).
    query_operation create_user, "CreateUser", ::AWS::ElastiCache::CreateUserMessage, ::AWS::ElastiCache::User,
      errors: [{DuplicateUserNameFault, "DuplicateUserName", "DuplicateUserNameFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, ServiceLinkedRoleNotFoundFault, TagQuotaPerResourceExceeded, {UserAlreadyExistsFault, "UserAlreadyExists", "UserAlreadyExistsFault"}, {UserQuotaExceededFault, "UserQuotaExceeded", "UserQuotaExceededFault"}]

    # For Valkey engine version 7.2 onwards and Redis OSS 6.0 to 7.1:
    # Creates a user group. For more information, see [Using Role Based
    # Access Control
    # (RBAC)](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/Clusters.RBAC.html)
    query_operation create_user_group, "CreateUserGroup", ::AWS::ElastiCache::CreateUserGroupMessage, ::AWS::ElastiCache::UserGroup,
      errors: [DefaultUserRequired, {DuplicateUserNameFault, "DuplicateUserName", "DuplicateUserNameFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, ServiceLinkedRoleNotFoundFault, TagQuotaPerResourceExceeded, {UserGroupAlreadyExistsFault, "UserGroupAlreadyExists", "UserGroupAlreadyExistsFault"}, {UserGroupQuotaExceededFault, "UserGroupQuotaExceeded", "UserGroupQuotaExceededFault"}, {UserNotFoundFault, "UserNotFound", "UserNotFoundFault"}]

    # Decreases the number of node groups in a Global datastore
    query_operation decrease_node_groups_in_global_replication_group, "DecreaseNodeGroupsInGlobalReplicationGroup", ::AWS::ElastiCache::DecreaseNodeGroupsInGlobalReplicationGroupMessage, ::AWS::ElastiCache::DecreaseNodeGroupsInGlobalReplicationGroupResponse,
      errors: [GlobalReplicationGroupNotFoundFault, {InvalidGlobalReplicationGroupStateFault, "InvalidGlobalReplicationGroupState", "InvalidGlobalReplicationGroupStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Dynamically decreases the number of replicas in a Valkey or Redis OSS
    # (cluster mode disabled) replication group or the number of replica
    # nodes in one or more node groups (shards) of a Valkey or Redis OSS
    # (cluster mode enabled) replication group. This operation is performed
    # with no cluster down time.
    query_operation decrease_replica_count, "DecreaseReplicaCount", ::AWS::ElastiCache::DecreaseReplicaCountMessage, ::AWS::ElastiCache::DecreaseReplicaCountResponse,
      errors: [{ClusterQuotaForCustomerExceededFault, "ClusterQuotaForCustomerExceeded", "ClusterQuotaForCustomerExceededFault"}, {InsufficientCacheClusterCapacityFault, "InsufficientCacheClusterCapacity", "InsufficientCacheClusterCapacityFault"}, {InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, InvalidVPCNetworkStateFault, {NodeGroupsPerReplicationGroupQuotaExceededFault, "NodeGroupsPerReplicationGroupQuotaExceeded", "NodeGroupsPerReplicationGroupQuotaExceededFault"}, {NodeQuotaForCustomerExceededFault, "NodeQuotaForCustomerExceeded", "NodeQuotaForCustomerExceededFault"}, NoOperationFault, ReplicationGroupNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Deletes a previously provisioned cluster. `DeleteCacheCluster` deletes
    # all associated cache nodes, node endpoints and the cluster itself.
    # When you receive a successful response from this operation, Amazon
    # ElastiCache immediately begins deleting the cluster; you cannot cancel
    # or revert this operation.
    #
    # This operation is not valid for:
    #
    # - Valkey or Redis OSS (cluster mode enabled) clusters
    # - Valkey or Redis OSS (cluster mode disabled) clusters
    # - A cluster that is the last read replica of a replication group
    # - A cluster that is the primary node of a replication group
    # - A node group (shard) that has Multi-AZ mode enabled
    # - A cluster from a Valkey or Redis OSS (cluster mode enabled)
    #   replication group
    # - A cluster that is not in the `available` state
    query_operation delete_cache_cluster, "DeleteCacheCluster", ::AWS::ElastiCache::DeleteCacheClusterMessage, ::AWS::ElastiCache::DeleteCacheClusterResponse,
      errors: [{CacheClusterNotFoundFault, "CacheClusterNotFound", "CacheClusterNotFoundFault"}, {InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, SnapshotAlreadyExistsFault, SnapshotFeatureNotSupportedFault, SnapshotQuotaExceededFault]

    # Deletes the specified cache parameter group. You cannot delete a cache
    # parameter group if it is associated with any cache clusters. You
    # cannot delete the default cache parameter groups in your account.
    query_operation delete_cache_parameter_group, "DeleteCacheParameterGroup", ::AWS::ElastiCache::DeleteCacheParameterGroupMessage, nil, return_type: Nil,
      errors: [{CacheParameterGroupNotFoundFault, "CacheParameterGroupNotFound", "CacheParameterGroupNotFoundFault"}, {InvalidCacheParameterGroupStateFault, "InvalidCacheParameterGroupState", "InvalidCacheParameterGroupStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Deletes a cache security group.
    #
    # **Note:**
    #
    # You cannot delete a cache security group if it is associated with any
    # clusters.
    query_operation delete_cache_security_group, "DeleteCacheSecurityGroup", ::AWS::ElastiCache::DeleteCacheSecurityGroupMessage, nil, return_type: Nil,
      errors: [{CacheSecurityGroupNotFoundFault, "CacheSecurityGroupNotFound", "CacheSecurityGroupNotFoundFault"}, {InvalidCacheSecurityGroupStateFault, "InvalidCacheSecurityGroupState", "InvalidCacheSecurityGroupStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Deletes a cache subnet group.
    #
    # **Note:**
    #
    # You cannot delete a default cache subnet group or one that is
    # associated with any clusters.
    query_operation delete_cache_subnet_group, "DeleteCacheSubnetGroup", ::AWS::ElastiCache::DeleteCacheSubnetGroupMessage, nil, return_type: Nil,
      errors: [CacheSubnetGroupInUse, CacheSubnetGroupNotFoundFault]

    # Deleting a Global datastore is a two-step process:
    #
    # - First, you must DisassociateGlobalReplicationGroup to remove the
    #   secondary clusters in the Global datastore.
    # - Once the Global datastore contains only the primary cluster, you can
    #   use the `DeleteGlobalReplicationGroup` API to delete the Global
    #   datastore while retainining the primary cluster using
    #   `RetainPrimaryReplicationGroup=true`.
    #
    # Since the Global Datastore has only a primary cluster, you can delete
    # the Global Datastore while retaining the primary by setting
    # `RetainPrimaryReplicationGroup=true`. The primary cluster is never
    # deleted when deleting a Global Datastore. It can only be deleted when
    # it no longer is associated with any Global Datastore.
    #
    # When you receive a successful response from this operation, Amazon
    # ElastiCache immediately begins deleting the selected resources; you
    # cannot cancel or revert this operation.
    query_operation delete_global_replication_group, "DeleteGlobalReplicationGroup", ::AWS::ElastiCache::DeleteGlobalReplicationGroupMessage, ::AWS::ElastiCache::DeleteGlobalReplicationGroupResponse,
      errors: [GlobalReplicationGroupNotFoundFault, {InvalidGlobalReplicationGroupStateFault, "InvalidGlobalReplicationGroupState", "InvalidGlobalReplicationGroupStateFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Deletes an existing replication group. By default, this operation
    # deletes the entire replication group, including the primary/primaries
    # and all of the read replicas. If the replication group has only one
    # primary, you can optionally delete only the read replicas, while
    # retaining the primary by setting `RetainPrimaryCluster=true`.
    #
    # When you receive a successful response from this operation, Amazon
    # ElastiCache immediately begins deleting the selected resources; you
    # cannot cancel or revert this operation.
    #
    # **Note:**
    #
    # - `CreateSnapshot` permission is required to create a final snapshot.
    #   Without this permission, the API call will fail with an `Access
    #   Denied` exception.
    # - This operation is valid for Redis OSS only.
    query_operation delete_replication_group, "DeleteReplicationGroup", ::AWS::ElastiCache::DeleteReplicationGroupMessage, ::AWS::ElastiCache::DeleteReplicationGroupResponse,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, ReplicationGroupNotFoundFault, SnapshotAlreadyExistsFault, SnapshotFeatureNotSupportedFault, SnapshotQuotaExceededFault]

    # Deletes a specified existing serverless cache.
    #
    # **Note:**
    #
    # `CreateServerlessCacheSnapshot` permission is required to create a
    # final snapshot. Without this permission, the API call will fail with
    # an `Access Denied` exception.
    query_operation delete_serverless_cache, "DeleteServerlessCache", ::AWS::ElastiCache::DeleteServerlessCacheRequest, ::AWS::ElastiCache::DeleteServerlessCacheResponse,
      errors: [InvalidCredentialsException, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, InvalidServerlessCacheStateFault, ServerlessCacheNotFoundFault, ServerlessCacheSnapshotAlreadyExistsFault, ServiceLinkedRoleNotFoundFault]

    # Deletes an existing serverless cache snapshot. Available for Valkey,
    # Redis OSS and Serverless Memcached only.
    query_operation delete_serverless_cache_snapshot, "DeleteServerlessCacheSnapshot", ::AWS::ElastiCache::DeleteServerlessCacheSnapshotRequest, ::AWS::ElastiCache::DeleteServerlessCacheSnapshotResponse,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, InvalidServerlessCacheSnapshotStateFault, ServerlessCacheSnapshotNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Deletes an existing snapshot. When you receive a successful response
    # from this operation, ElastiCache immediately begins deleting the
    # snapshot; you cannot cancel or revert this operation.
    #
    # **Note:**
    #
    # This operation is valid for Valkey or Redis OSS only.
    query_operation delete_snapshot, "DeleteSnapshot", ::AWS::ElastiCache::DeleteSnapshotMessage, ::AWS::ElastiCache::DeleteSnapshotResponse,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidSnapshotStateFault, "InvalidSnapshotState", "InvalidSnapshotStateFault"}, SnapshotNotFoundFault]

    # For Valkey engine version 7.2 onwards and Redis OSS 6.0 onwards:
    # Deletes a user. The user will be removed from all user groups and in
    # turn removed from all replication groups. For more information, see
    # [Using Role Based Access Control
    # (RBAC)](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/Clusters.RBAC.html).
    query_operation delete_user, "DeleteUser", ::AWS::ElastiCache::DeleteUserMessage, ::AWS::ElastiCache::User,
      errors: [{DefaultUserAssociatedToUserGroupFault, "DefaultUserAssociatedToUserGroup", "DefaultUserAssociatedToUserGroupFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidUserStateFault, "InvalidUserState", "InvalidUserStateFault"}, ServiceLinkedRoleNotFoundFault, {UserNotFoundFault, "UserNotFound", "UserNotFoundFault"}]

    # For Valkey engine version 7.2 onwards and Redis OSS 6.0 onwards:
    # Deletes a user group. The user group must first be disassociated from
    # the replication group before it can be deleted. For more information,
    # see [Using Role Based Access Control
    # (RBAC)](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/Clusters.RBAC.html).
    query_operation delete_user_group, "DeleteUserGroup", ::AWS::ElastiCache::DeleteUserGroupMessage, ::AWS::ElastiCache::UserGroup,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidUserGroupStateFault, "InvalidUserGroupState", "InvalidUserGroupStateFault"}, ServiceLinkedRoleNotFoundFault, {UserGroupNotFoundFault, "UserGroupNotFound", "UserGroupNotFoundFault"}]

    # Returns information about all provisioned clusters if no cluster
    # identifier is specified, or about a specific cache cluster if a
    # cluster identifier is supplied.
    #
    # By default, abbreviated information about the clusters is returned.
    # You can use the optional *ShowCacheNodeInfo* flag to retrieve detailed
    # information about the cache nodes associated with the clusters. These
    # details include the DNS address and port for the cache node endpoint.
    #
    # If the cluster is in the *creating* state, only cluster-level
    # information is displayed until all of the nodes are successfully
    # provisioned.
    #
    # If the cluster is in the *deleting* state, only cluster-level
    # information is displayed.
    #
    # If cache nodes are currently being added to the cluster, node endpoint
    # information and creation time for the additional nodes are not
    # displayed until they are completely provisioned. When the cluster
    # state is *available*, the cluster is ready for use.
    #
    # If cache nodes are currently being removed from the cluster, no
    # endpoint information for the removed nodes is displayed.
    query_operation describe_cache_clusters, "DescribeCacheClusters", ::AWS::ElastiCache::DescribeCacheClustersMessage, ::AWS::ElastiCache::CacheClusterMessage,
      errors: [{CacheClusterNotFoundFault, "CacheClusterNotFound", "CacheClusterNotFoundFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Returns a list of the available cache engines and their versions.
    query_operation describe_cache_engine_versions, "DescribeCacheEngineVersions", ::AWS::ElastiCache::DescribeCacheEngineVersionsMessage, ::AWS::ElastiCache::CacheEngineVersionMessage

    # Returns a list of cache parameter group descriptions. If a cache
    # parameter group name is specified, the list contains only the
    # descriptions for that group.
    query_operation describe_cache_parameter_groups, "DescribeCacheParameterGroups", ::AWS::ElastiCache::DescribeCacheParameterGroupsMessage, ::AWS::ElastiCache::CacheParameterGroupsMessage,
      errors: [{CacheParameterGroupNotFoundFault, "CacheParameterGroupNotFound", "CacheParameterGroupNotFoundFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Returns the detailed parameter list for a particular cache parameter
    # group.
    query_operation describe_cache_parameters, "DescribeCacheParameters", ::AWS::ElastiCache::DescribeCacheParametersMessage, ::AWS::ElastiCache::CacheParameterGroupDetails,
      errors: [{CacheParameterGroupNotFoundFault, "CacheParameterGroupNotFound", "CacheParameterGroupNotFoundFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Returns a list of cache security group descriptions. If a cache
    # security group name is specified, the list contains only the
    # description of that group. This applicable only when you have
    # ElastiCache in Classic setup
    query_operation describe_cache_security_groups, "DescribeCacheSecurityGroups", ::AWS::ElastiCache::DescribeCacheSecurityGroupsMessage, ::AWS::ElastiCache::CacheSecurityGroupMessage,
      errors: [{CacheSecurityGroupNotFoundFault, "CacheSecurityGroupNotFound", "CacheSecurityGroupNotFoundFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Returns a list of cache subnet group descriptions. If a subnet group
    # name is specified, the list contains only the description of that
    # group. This is applicable only when you have ElastiCache in VPC setup.
    # All ElastiCache clusters now launch in VPC by default.
    query_operation describe_cache_subnet_groups, "DescribeCacheSubnetGroups", ::AWS::ElastiCache::DescribeCacheSubnetGroupsMessage, ::AWS::ElastiCache::CacheSubnetGroupMessage,
      errors: [CacheSubnetGroupNotFoundFault]

    # Returns the default engine and system parameter information for the
    # specified cache engine.
    query_operation describe_engine_default_parameters, "DescribeEngineDefaultParameters", ::AWS::ElastiCache::DescribeEngineDefaultParametersMessage, ::AWS::ElastiCache::DescribeEngineDefaultParametersResponse,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Returns events related to clusters, cache security groups, and cache
    # parameter groups. You can obtain events specific to a particular
    # cluster, cache security group, or cache parameter group by providing
    # the name as a parameter.
    #
    # By default, only the events occurring within the last hour are
    # returned; however, you can retrieve up to 14 days' worth of events if
    # necessary.
    query_operation describe_events, "DescribeEvents", ::AWS::ElastiCache::DescribeEventsMessage, ::AWS::ElastiCache::EventsMessage,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Returns information about a particular global replication group. If no
    # identifier is specified, returns information about all Global
    # datastores.
    query_operation describe_global_replication_groups, "DescribeGlobalReplicationGroups", ::AWS::ElastiCache::DescribeGlobalReplicationGroupsMessage, ::AWS::ElastiCache::DescribeGlobalReplicationGroupsResponse,
      errors: [GlobalReplicationGroupNotFoundFault, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Returns information about a particular replication group. If no
    # identifier is specified, `DescribeReplicationGroups` returns
    # information about all replication groups.
    #
    # **Note:**
    #
    # This operation is valid for Valkey or Redis OSS only.
    query_operation describe_replication_groups, "DescribeReplicationGroups", ::AWS::ElastiCache::DescribeReplicationGroupsMessage, ::AWS::ElastiCache::ReplicationGroupMessage,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, ReplicationGroupNotFoundFault]

    # Returns information about reserved cache nodes for this account, or
    # about a specified reserved cache node.
    query_operation describe_reserved_cache_nodes, "DescribeReservedCacheNodes", ::AWS::ElastiCache::DescribeReservedCacheNodesMessage, ::AWS::ElastiCache::ReservedCacheNodeMessage,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {ReservedCacheNodeNotFoundFault, "ReservedCacheNodeNotFound", "ReservedCacheNodeNotFoundFault"}]

    # Lists available reserved cache node offerings.
    query_operation describe_reserved_cache_nodes_offerings, "DescribeReservedCacheNodesOfferings", ::AWS::ElastiCache::DescribeReservedCacheNodesOfferingsMessage, ::AWS::ElastiCache::ReservedCacheNodesOfferingMessage,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {ReservedCacheNodesOfferingNotFoundFault, "ReservedCacheNodesOfferingNotFound", "ReservedCacheNodesOfferingNotFoundFault"}]

    # Returns information about a specific serverless cache. If no
    # identifier is specified, then the API returns information on all the
    # serverless caches belonging to this Amazon Web Services account.
    query_operation describe_serverless_caches, "DescribeServerlessCaches", ::AWS::ElastiCache::DescribeServerlessCachesRequest, ::AWS::ElastiCache::DescribeServerlessCachesResponse,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, ServerlessCacheNotFoundFault]

    # Returns information about serverless cache snapshots. By default, this
    # API lists all of the customer’s serverless cache snapshots. It can
    # also describe a single serverless cache snapshot, or the snapshots
    # associated with a particular serverless cache. Available for Valkey,
    # Redis OSS and Serverless Memcached only.
    query_operation describe_serverless_cache_snapshots, "DescribeServerlessCacheSnapshots", ::AWS::ElastiCache::DescribeServerlessCacheSnapshotsRequest, ::AWS::ElastiCache::DescribeServerlessCacheSnapshotsResponse,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, ServerlessCacheNotFoundFault, ServerlessCacheSnapshotNotFoundFault]

    # Returns details of the service updates
    query_operation describe_service_updates, "DescribeServiceUpdates", ::AWS::ElastiCache::DescribeServiceUpdatesMessage, ::AWS::ElastiCache::ServiceUpdatesMessage,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, ServiceUpdateNotFoundFault]

    # Returns information about cluster or replication group snapshots. By
    # default, `DescribeSnapshots` lists all of your snapshots; it can
    # optionally describe a single snapshot, or just the snapshots
    # associated with a particular cache cluster.
    #
    # **Note:**
    #
    # This operation is valid for Valkey or Redis OSS only.
    query_operation describe_snapshots, "DescribeSnapshots", ::AWS::ElastiCache::DescribeSnapshotsMessage, ::AWS::ElastiCache::DescribeSnapshotsListMessage,
      errors: [{CacheClusterNotFoundFault, "CacheClusterNotFound", "CacheClusterNotFoundFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, SnapshotNotFoundFault]

    # Returns details of the update actions
    query_operation describe_update_actions, "DescribeUpdateActions", ::AWS::ElastiCache::DescribeUpdateActionsMessage, ::AWS::ElastiCache::UpdateActionsMessage,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Returns a list of user groups.
    query_operation describe_user_groups, "DescribeUserGroups", ::AWS::ElastiCache::DescribeUserGroupsMessage, ::AWS::ElastiCache::DescribeUserGroupsResponse,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, ServiceLinkedRoleNotFoundFault, {UserGroupNotFoundFault, "UserGroupNotFound", "UserGroupNotFoundFault"}]

    # Returns a list of users.
    query_operation describe_users, "DescribeUsers", ::AWS::ElastiCache::DescribeUsersMessage, ::AWS::ElastiCache::DescribeUsersResponse,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, ServiceLinkedRoleNotFoundFault, {UserNotFoundFault, "UserNotFound", "UserNotFoundFault"}]

    # Remove a secondary cluster from the Global datastore using the Global
    # datastore name. The secondary cluster will no longer receive updates
    # from the primary cluster, but will remain as a standalone cluster in
    # that Amazon region.
    query_operation disassociate_global_replication_group, "DisassociateGlobalReplicationGroup", ::AWS::ElastiCache::DisassociateGlobalReplicationGroupMessage, ::AWS::ElastiCache::DisassociateGlobalReplicationGroupResponse,
      errors: [GlobalReplicationGroupNotFoundFault, {InvalidGlobalReplicationGroupStateFault, "InvalidGlobalReplicationGroupState", "InvalidGlobalReplicationGroupStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Provides the functionality to export the serverless cache snapshot
    # data to Amazon S3. Available for Valkey and Redis OSS only.
    query_operation export_serverless_cache_snapshot, "ExportServerlessCacheSnapshot", ::AWS::ElastiCache::ExportServerlessCacheSnapshotRequest, ::AWS::ElastiCache::ExportServerlessCacheSnapshotResponse,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, InvalidServerlessCacheSnapshotStateFault, ServerlessCacheSnapshotNotFoundFault, ServiceLinkedRoleNotFoundFault]

    # Used to failover the primary region to a secondary region. The
    # secondary region will become primary, and all other clusters will
    # become secondary.
    query_operation failover_global_replication_group, "FailoverGlobalReplicationGroup", ::AWS::ElastiCache::FailoverGlobalReplicationGroupMessage, ::AWS::ElastiCache::FailoverGlobalReplicationGroupResponse,
      errors: [GlobalReplicationGroupNotFoundFault, {InvalidGlobalReplicationGroupStateFault, "InvalidGlobalReplicationGroupState", "InvalidGlobalReplicationGroupStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Increase the number of node groups in the Global datastore
    query_operation increase_node_groups_in_global_replication_group, "IncreaseNodeGroupsInGlobalReplicationGroup", ::AWS::ElastiCache::IncreaseNodeGroupsInGlobalReplicationGroupMessage, ::AWS::ElastiCache::IncreaseNodeGroupsInGlobalReplicationGroupResponse,
      errors: [GlobalReplicationGroupNotFoundFault, {InvalidGlobalReplicationGroupStateFault, "InvalidGlobalReplicationGroupState", "InvalidGlobalReplicationGroupStateFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Dynamically increases the number of replicas in a Valkey or Redis OSS
    # (cluster mode disabled) replication group or the number of replica
    # nodes in one or more node groups (shards) of a Valkey or Redis OSS
    # (cluster mode enabled) replication group. This operation is performed
    # with no cluster down time.
    query_operation increase_replica_count, "IncreaseReplicaCount", ::AWS::ElastiCache::IncreaseReplicaCountMessage, ::AWS::ElastiCache::IncreaseReplicaCountResponse,
      errors: [{ClusterQuotaForCustomerExceededFault, "ClusterQuotaForCustomerExceeded", "ClusterQuotaForCustomerExceededFault"}, {InsufficientCacheClusterCapacityFault, "InsufficientCacheClusterCapacity", "InsufficientCacheClusterCapacityFault"}, {InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}, InvalidKMSKeyFault, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, InvalidVPCNetworkStateFault, {NodeGroupsPerReplicationGroupQuotaExceededFault, "NodeGroupsPerReplicationGroupQuotaExceeded", "NodeGroupsPerReplicationGroupQuotaExceededFault"}, {NodeQuotaForCustomerExceededFault, "NodeQuotaForCustomerExceeded", "NodeQuotaForCustomerExceededFault"}, NoOperationFault, ReplicationGroupNotFoundFault]

    # Lists all available node types that you can scale with your cluster's
    # replication group's current node type.
    #
    # When you use the `ModifyCacheCluster` or `ModifyReplicationGroup`
    # operations to scale your cluster or replication group, the value of
    # the `CacheNodeType` parameter must be one of the node types returned
    # by this operation.
    query_operation list_allowed_node_type_modifications, "ListAllowedNodeTypeModifications", ::AWS::ElastiCache::ListAllowedNodeTypeModificationsMessage, ::AWS::ElastiCache::AllowedNodeTypeModificationsMessage,
      errors: [{CacheClusterNotFoundFault, "CacheClusterNotFound", "CacheClusterNotFoundFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, ReplicationGroupNotFoundFault]

    # Lists all tags currently on a named resource.
    #
    # A tag is a key-value pair where the key and value are case-sensitive.
    # You can use tags to categorize and track all your ElastiCache
    # resources. When you add or remove tags on replication groups, those
    # actions will be replicated to all nodes in the replication group. For
    # more information, see [Resource-level
    # permissions](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/IAM.ResourceLevelPermissions.html).
    #
    # If the cluster is not in the *available* state, `ListTagsForResource`
    # returns an error.
    query_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ElastiCache::ListTagsForResourceMessage, ::AWS::ElastiCache::TagListMessage,
      errors: [{CacheClusterNotFoundFault, "CacheClusterNotFound", "CacheClusterNotFoundFault"}, {CacheParameterGroupNotFoundFault, "CacheParameterGroupNotFound", "CacheParameterGroupNotFoundFault"}, {CacheSecurityGroupNotFoundFault, "CacheSecurityGroupNotFound", "CacheSecurityGroupNotFoundFault"}, CacheSubnetGroupNotFoundFault, GlobalReplicationGroupNotFoundFault, {InvalidARNFault, "InvalidARN", "InvalidARNFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, InvalidServerlessCacheSnapshotStateFault, InvalidServerlessCacheStateFault, ReplicationGroupNotFoundFault, {ReservedCacheNodeNotFoundFault, "ReservedCacheNodeNotFound", "ReservedCacheNodeNotFoundFault"}, ServerlessCacheNotFoundFault, ServerlessCacheSnapshotNotFoundFault, SnapshotNotFoundFault, {UserGroupNotFoundFault, "UserGroupNotFound", "UserGroupNotFoundFault"}, {UserNotFoundFault, "UserNotFound", "UserNotFoundFault"}]

    # Modifies the settings for a cluster. You can use this operation to
    # change one or more cluster configuration parameters by specifying the
    # parameters and the new values.
    query_operation modify_cache_cluster, "ModifyCacheCluster", ::AWS::ElastiCache::ModifyCacheClusterMessage, ::AWS::ElastiCache::ModifyCacheClusterResponse,
      errors: [{CacheClusterNotFoundFault, "CacheClusterNotFound", "CacheClusterNotFoundFault"}, {CacheParameterGroupNotFoundFault, "CacheParameterGroupNotFound", "CacheParameterGroupNotFoundFault"}, {CacheSecurityGroupNotFoundFault, "CacheSecurityGroupNotFound", "CacheSecurityGroupNotFoundFault"}, {InsufficientCacheClusterCapacityFault, "InsufficientCacheClusterCapacity", "InsufficientCacheClusterCapacityFault"}, {InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}, {InvalidCacheSecurityGroupStateFault, "InvalidCacheSecurityGroupState", "InvalidCacheSecurityGroupStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, InvalidVPCNetworkStateFault, {NodeQuotaForClusterExceededFault, "NodeQuotaForClusterExceeded", "NodeQuotaForClusterExceededFault"}, {NodeQuotaForCustomerExceededFault, "NodeQuotaForCustomerExceeded", "NodeQuotaForCustomerExceededFault"}]

    # Modifies the parameters of a cache parameter group. You can modify up
    # to 20 parameters in a single request by submitting a list parameter
    # name and value pairs.
    query_operation modify_cache_parameter_group, "ModifyCacheParameterGroup", ::AWS::ElastiCache::ModifyCacheParameterGroupMessage, ::AWS::ElastiCache::CacheParameterGroupNameMessage,
      errors: [{CacheParameterGroupNotFoundFault, "CacheParameterGroupNotFound", "CacheParameterGroupNotFoundFault"}, {InvalidCacheParameterGroupStateFault, "InvalidCacheParameterGroupState", "InvalidCacheParameterGroupStateFault"}, {InvalidGlobalReplicationGroupStateFault, "InvalidGlobalReplicationGroupState", "InvalidGlobalReplicationGroupStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Modifies an existing cache subnet group.
    query_operation modify_cache_subnet_group, "ModifyCacheSubnetGroup", ::AWS::ElastiCache::ModifyCacheSubnetGroupMessage, ::AWS::ElastiCache::ModifyCacheSubnetGroupResponse,
      errors: [CacheSubnetGroupNotFoundFault, CacheSubnetQuotaExceededFault, InvalidSubnet, SubnetInUse, SubnetNotAllowedFault]

    # Modifies the settings for a Global datastore.
    query_operation modify_global_replication_group, "ModifyGlobalReplicationGroup", ::AWS::ElastiCache::ModifyGlobalReplicationGroupMessage, ::AWS::ElastiCache::ModifyGlobalReplicationGroupResponse,
      errors: [GlobalReplicationGroupNotFoundFault, {InvalidGlobalReplicationGroupStateFault, "InvalidGlobalReplicationGroupState", "InvalidGlobalReplicationGroupStateFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Modifies the settings for a replication group. This is limited to
    # Valkey and Redis OSS 7 and above.
    #
    # - [Scaling for Valkey or Redis OSS (cluster mode
    #   enabled)](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/scaling-redis-cluster-mode-enabled.html)
    #   in the ElastiCache User Guide
    # - [ModifyReplicationGroupShardConfiguration](https://docs.aws.amazon.com/AmazonElastiCache/latest/APIReference/API_ModifyReplicationGroupShardConfiguration.html)
    #   in the ElastiCache API Reference
    #
    # **Note:**
    #
    # This operation is valid for Valkey or Redis OSS only.
    query_operation modify_replication_group, "ModifyReplicationGroup", ::AWS::ElastiCache::ModifyReplicationGroupMessage, ::AWS::ElastiCache::ModifyReplicationGroupResponse,
      errors: [{CacheClusterNotFoundFault, "CacheClusterNotFound", "CacheClusterNotFoundFault"}, {CacheParameterGroupNotFoundFault, "CacheParameterGroupNotFound", "CacheParameterGroupNotFoundFault"}, {CacheSecurityGroupNotFoundFault, "CacheSecurityGroupNotFound", "CacheSecurityGroupNotFoundFault"}, {InsufficientCacheClusterCapacityFault, "InsufficientCacheClusterCapacity", "InsufficientCacheClusterCapacityFault"}, {InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}, {InvalidCacheSecurityGroupStateFault, "InvalidCacheSecurityGroupState", "InvalidCacheSecurityGroupStateFault"}, InvalidKMSKeyFault, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, {InvalidUserGroupStateFault, "InvalidUserGroupState", "InvalidUserGroupStateFault"}, InvalidVPCNetworkStateFault, {NodeQuotaForClusterExceededFault, "NodeQuotaForClusterExceeded", "NodeQuotaForClusterExceededFault"}, {NodeQuotaForCustomerExceededFault, "NodeQuotaForCustomerExceeded", "NodeQuotaForCustomerExceededFault"}, ReplicationGroupNotFoundFault, {UserGroupNotFoundFault, "UserGroupNotFound", "UserGroupNotFoundFault"}]

    # Modifies a replication group's shards (node groups) by allowing you to
    # add shards, remove shards, or rebalance the keyspaces among existing
    # shards.
    query_operation modify_replication_group_shard_configuration, "ModifyReplicationGroupShardConfiguration", ::AWS::ElastiCache::ModifyReplicationGroupShardConfigurationMessage, ::AWS::ElastiCache::ModifyReplicationGroupShardConfigurationResponse,
      errors: [{InsufficientCacheClusterCapacityFault, "InsufficientCacheClusterCapacity", "InsufficientCacheClusterCapacityFault"}, {InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}, InvalidKMSKeyFault, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, InvalidVPCNetworkStateFault, {NodeGroupsPerReplicationGroupQuotaExceededFault, "NodeGroupsPerReplicationGroupQuotaExceeded", "NodeGroupsPerReplicationGroupQuotaExceededFault"}, {NodeQuotaForCustomerExceededFault, "NodeQuotaForCustomerExceeded", "NodeQuotaForCustomerExceededFault"}, ReplicationGroupNotFoundFault]

    # This API modifies the attributes of a serverless cache.
    query_operation modify_serverless_cache, "ModifyServerlessCache", ::AWS::ElastiCache::ModifyServerlessCacheRequest, ::AWS::ElastiCache::ModifyServerlessCacheResponse,
      errors: [InvalidCredentialsException, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, InvalidServerlessCacheStateFault, {InvalidUserGroupStateFault, "InvalidUserGroupState", "InvalidUserGroupStateFault"}, ServerlessCacheNotFoundFault, ServiceLinkedRoleNotFoundFault, {UserGroupNotFoundFault, "UserGroupNotFound", "UserGroupNotFoundFault"}]

    # Changes user password(s) and/or access string.
    query_operation modify_user, "ModifyUser", ::AWS::ElastiCache::ModifyUserMessage, ::AWS::ElastiCache::User,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidUserStateFault, "InvalidUserState", "InvalidUserStateFault"}, ServiceLinkedRoleNotFoundFault, {UserNotFoundFault, "UserNotFound", "UserNotFoundFault"}]

    # Changes the list of users that belong to the user group.
    query_operation modify_user_group, "ModifyUserGroup", ::AWS::ElastiCache::ModifyUserGroupMessage, ::AWS::ElastiCache::UserGroup,
      errors: [DefaultUserRequired, {DuplicateUserNameFault, "DuplicateUserName", "DuplicateUserNameFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidUserGroupStateFault, "InvalidUserGroupState", "InvalidUserGroupStateFault"}, ServiceLinkedRoleNotFoundFault, {UserGroupNotFoundFault, "UserGroupNotFound", "UserGroupNotFoundFault"}, {UserNotFoundFault, "UserNotFound", "UserNotFoundFault"}]

    # Prepares the serverless cache for data migration by validating the
    # configuration and setting up the migration resources.
    query_operation prepare_migration, "PrepareMigration", ::AWS::ElastiCache::PrepareMigrationRequest, ::AWS::ElastiCache::PrepareMigrationResponse,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, InvalidServerlessCacheStateFault, ServerlessCacheAlreadyUnderMigrationFault, ServerlessCacheNotFoundFault]

    # Allows you to purchase a reserved cache node offering. Reserved nodes
    # are not eligible for cancellation and are non-refundable. For more
    # information, see [Managing Costs with Reserved
    # Nodes](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/reserved-nodes.html).
    query_operation purchase_reserved_cache_nodes_offering, "PurchaseReservedCacheNodesOffering", ::AWS::ElastiCache::PurchaseReservedCacheNodesOfferingMessage, ::AWS::ElastiCache::PurchaseReservedCacheNodesOfferingResponse,
      errors: [{InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {ReservedCacheNodeAlreadyExistsFault, "ReservedCacheNodeAlreadyExists", "ReservedCacheNodeAlreadyExistsFault"}, {ReservedCacheNodeQuotaExceededFault, "ReservedCacheNodeQuotaExceeded", "ReservedCacheNodeQuotaExceededFault"}, {ReservedCacheNodesOfferingNotFoundFault, "ReservedCacheNodesOfferingNotFound", "ReservedCacheNodesOfferingNotFoundFault"}, TagQuotaPerResourceExceeded]

    # Redistribute slots to ensure uniform distribution across existing
    # shards in the cluster.
    query_operation rebalance_slots_in_global_replication_group, "RebalanceSlotsInGlobalReplicationGroup", ::AWS::ElastiCache::RebalanceSlotsInGlobalReplicationGroupMessage, ::AWS::ElastiCache::RebalanceSlotsInGlobalReplicationGroupResponse,
      errors: [GlobalReplicationGroupNotFoundFault, {InvalidGlobalReplicationGroupStateFault, "InvalidGlobalReplicationGroupState", "InvalidGlobalReplicationGroupStateFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Reboots some, or all, of the cache nodes within a provisioned cluster.
    # This operation applies any modified cache parameter groups to the
    # cluster. The reboot operation takes place as soon as possible, and
    # results in a momentary outage to the cluster. During the reboot, the
    # cluster status is set to REBOOTING.
    #
    # The reboot causes the contents of the cache (for each cache node being
    # rebooted) to be lost.
    #
    # When the reboot is complete, a cluster event is created.
    #
    # Rebooting a cluster is currently supported on Memcached, Valkey and
    # Redis OSS (cluster mode disabled) clusters. Rebooting is not supported
    # on Valkey or Redis OSS (cluster mode enabled) clusters.
    #
    # If you make changes to parameters that require a Valkey or Redis OSS
    # (cluster mode enabled) cluster reboot for the changes to be applied,
    # see [Rebooting a
    # Cluster](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/nodes.rebooting.html)
    # for an alternate process.
    query_operation reboot_cache_cluster, "RebootCacheCluster", ::AWS::ElastiCache::RebootCacheClusterMessage, ::AWS::ElastiCache::RebootCacheClusterResponse,
      errors: [{CacheClusterNotFoundFault, "CacheClusterNotFound", "CacheClusterNotFoundFault"}, {InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}]

    # Removes the tags identified by the `TagKeys` list from the named
    # resource. A tag is a key-value pair where the key and value are
    # case-sensitive. You can use tags to categorize and track all your
    # ElastiCache resources. When you add or remove tags on replication
    # groups, those actions will be replicated to all nodes in the
    # replication group. For more information, see [Resource-level
    # permissions](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/IAM.ResourceLevelPermissions.html).
    query_operation remove_tags_from_resource, "RemoveTagsFromResource", ::AWS::ElastiCache::RemoveTagsFromResourceMessage, ::AWS::ElastiCache::TagListMessage,
      errors: [{CacheClusterNotFoundFault, "CacheClusterNotFound", "CacheClusterNotFoundFault"}, {CacheParameterGroupNotFoundFault, "CacheParameterGroupNotFound", "CacheParameterGroupNotFoundFault"}, {CacheSecurityGroupNotFoundFault, "CacheSecurityGroupNotFound", "CacheSecurityGroupNotFoundFault"}, CacheSubnetGroupNotFoundFault, GlobalReplicationGroupNotFoundFault, {InvalidARNFault, "InvalidARN", "InvalidARNFault"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, InvalidServerlessCacheSnapshotStateFault, InvalidServerlessCacheStateFault, ReplicationGroupNotFoundFault, {ReservedCacheNodeNotFoundFault, "ReservedCacheNodeNotFound", "ReservedCacheNodeNotFoundFault"}, ServerlessCacheNotFoundFault, ServerlessCacheSnapshotNotFoundFault, SnapshotNotFoundFault, {TagNotFoundFault, "TagNotFound", "TagNotFoundFault"}, {UserGroupNotFoundFault, "UserGroupNotFound", "UserGroupNotFoundFault"}, {UserNotFoundFault, "UserNotFound", "UserNotFoundFault"}]

    # Modifies the parameters of a cache parameter group to the engine or
    # system default value. You can reset specific parameters by submitting
    # a list of parameter names. To reset the entire cache parameter group,
    # specify the `ResetAllParameters` and `CacheParameterGroupName`
    # parameters.
    query_operation reset_cache_parameter_group, "ResetCacheParameterGroup", ::AWS::ElastiCache::ResetCacheParameterGroupMessage, ::AWS::ElastiCache::CacheParameterGroupNameMessage,
      errors: [{CacheParameterGroupNotFoundFault, "CacheParameterGroupNotFound", "CacheParameterGroupNotFoundFault"}, {InvalidCacheParameterGroupStateFault, "InvalidCacheParameterGroupState", "InvalidCacheParameterGroupStateFault"}, {InvalidGlobalReplicationGroupStateFault, "InvalidGlobalReplicationGroupState", "InvalidGlobalReplicationGroupStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Revokes ingress from a cache security group. Use this operation to
    # disallow access from an Amazon EC2 security group that had been
    # previously authorized.
    query_operation revoke_cache_security_group_ingress, "RevokeCacheSecurityGroupIngress", ::AWS::ElastiCache::RevokeCacheSecurityGroupIngressMessage, ::AWS::ElastiCache::RevokeCacheSecurityGroupIngressResponse,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, {CacheSecurityGroupNotFoundFault, "CacheSecurityGroupNotFound", "CacheSecurityGroupNotFoundFault"}, {InvalidCacheSecurityGroupStateFault, "InvalidCacheSecurityGroupState", "InvalidCacheSecurityGroupStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}]

    # Starts the migration of data.
    query_operation start_migration, "StartMigration", ::AWS::ElastiCache::StartMigrationMessage, ::AWS::ElastiCache::StartMigrationResponse,
      errors: [{InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, InvalidServerlessCacheStateFault, MigrationHealthFault, ReplicationGroupAlreadyUnderMigrationFault, ReplicationGroupNotFoundFault, ServerlessCacheNotFoundFault, ServerlessCacheNotUnderMigrationFault]

    # Stops an ongoing data sync between the source and the serverless
    # cache. The migration remains open and the data sync can be restarted.
    # This operation is valid only while the migration is syncing; during
    # cutover it returns `InvalidServerlessCacheStateFault`.
    query_operation stop_migration, "StopMigration", ::AWS::ElastiCache::StopMigrationRequest, ::AWS::ElastiCache::StopMigrationResponse,
      errors: [{InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, InvalidServerlessCacheStateFault, ServerlessCacheNotFoundFault, ServerlessCacheNotUnderMigrationFault]

    # Represents the input of a `TestFailover` operation which tests
    # automatic failover on a specified node group (called shard in the
    # console) in a replication group (called cluster in the console).
    #
    # This API is designed for testing the behavior of your application in
    # case of ElastiCache failover. It is not designed to be an operational
    # tool for initiating a failover to overcome a problem you may have with
    # the cluster. Moreover, in certain conditions such as large-scale
    # operational events, Amazon may block this API.
    #
    # **Note the following**
    #
    # - A customer can use this operation to test automatic failover on up
    #   to 15 shards (called node groups in the ElastiCache API and Amazon
    #   CLI) in any rolling 24-hour period.
    # - If calling this operation on shards in different clusters (called
    #   replication groups in the API and CLI), the calls can be made
    #   concurrently.
    # - If calling this operation multiple times on different shards in the
    #   same Valkey or Redis OSS (cluster mode enabled) replication group,
    #   the first node replacement must complete before a subsequent call
    #   can be made.
    # - To determine whether the node replacement is complete you can check
    #   Events using the Amazon ElastiCache console, the Amazon CLI, or the
    #   ElastiCache API. Look for the following automatic failover related
    #   events, listed here in order of occurrance: Replication group
    #   message: `Test Failover API called for node group`
    # - Cache cluster message: `Failover from primary node to replica node
    #   completed`
    # - Replication group message: `Failover from primary node to replica
    #   node completed`
    # - Cache cluster message: `Recovering cache nodes`
    # - Cache cluster message: `Finished recovery for cache nodes`
    # - [Viewing ElastiCache
    #   Events](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/ECEvents.Viewing.html)
    #   in the *ElastiCache User Guide*
    # - [DescribeEvents](https://docs.aws.amazon.com/AmazonElastiCache/latest/APIReference/API_DescribeEvents.html)
    #   in the ElastiCache API Reference
    #
    # Also see, [Testing
    # Multi-AZ](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/AutoFailover.html#auto-failover-test)
    # in the *ElastiCache User Guide*.
    query_operation test_failover, "TestFailover", ::AWS::ElastiCache::TestFailoverMessage, ::AWS::ElastiCache::TestFailoverResponse,
      errors: [{APICallRateForCustomerExceededFault, "APICallRateForCustomerExceeded", "APICallRateForCustomerExceededFault"}, {InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}, InvalidKMSKeyFault, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, NodeGroupNotFoundFault, ReplicationGroupNotFoundFault, TestFailoverNotAvailableFault]

    # Async API to test connection between source and target replication
    # group.
    query_operation test_migration, "TestMigration", ::AWS::ElastiCache::TestMigrationMessage, ::AWS::ElastiCache::TestMigrationResponse,
      errors: [{InvalidCacheClusterStateFault, "InvalidCacheClusterState", "InvalidCacheClusterStateFault"}, {InvalidParameterCombinationException, "InvalidParameterCombination", "InvalidParameterCombinationException"}, {InvalidParameterValueException, "InvalidParameterValue", "InvalidParameterValueException"}, {InvalidReplicationGroupStateFault, "InvalidReplicationGroupState", "InvalidReplicationGroupStateFault"}, ReplicationGroupAlreadyUnderMigrationFault, ReplicationGroupNotFoundFault]

    def describe_cache_clusters_pages(input : DescribeCacheClustersMessage) : ::Iterator(CacheClusterMessage)
      Paginators::DescribeCacheClusters.new(self, input)
    end

    define_kwargs_overload(:describe_cache_clusters_pages, DescribeCacheClustersMessage, ::Iterator(CacheClusterMessage))

    def describe_cache_clusters_each_item(input : DescribeCacheClustersMessage) : ::Iterator(CacheCluster)
      describe_cache_clusters_pages(input).flat_map do |page|
        page.cache_clusters || ::Array(CacheCluster?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cache_clusters_each_item, DescribeCacheClustersMessage, ::Iterator(CacheCluster))

    def describe_cache_engine_versions_pages(input : DescribeCacheEngineVersionsMessage) : ::Iterator(CacheEngineVersionMessage)
      Paginators::DescribeCacheEngineVersions.new(self, input)
    end

    define_kwargs_overload(:describe_cache_engine_versions_pages, DescribeCacheEngineVersionsMessage, ::Iterator(CacheEngineVersionMessage))

    def describe_cache_engine_versions_each_item(input : DescribeCacheEngineVersionsMessage) : ::Iterator(CacheEngineVersion)
      describe_cache_engine_versions_pages(input).flat_map do |page|
        page.cache_engine_versions || ::Array(CacheEngineVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cache_engine_versions_each_item, DescribeCacheEngineVersionsMessage, ::Iterator(CacheEngineVersion))

    def describe_cache_parameter_groups_pages(input : DescribeCacheParameterGroupsMessage) : ::Iterator(CacheParameterGroupsMessage)
      Paginators::DescribeCacheParameterGroups.new(self, input)
    end

    define_kwargs_overload(:describe_cache_parameter_groups_pages, DescribeCacheParameterGroupsMessage, ::Iterator(CacheParameterGroupsMessage))

    def describe_cache_parameter_groups_each_item(input : DescribeCacheParameterGroupsMessage) : ::Iterator(CacheParameterGroup)
      describe_cache_parameter_groups_pages(input).flat_map do |page|
        page.cache_parameter_groups || ::Array(CacheParameterGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cache_parameter_groups_each_item, DescribeCacheParameterGroupsMessage, ::Iterator(CacheParameterGroup))

    def describe_cache_parameters_pages(input : DescribeCacheParametersMessage) : ::Iterator(CacheParameterGroupDetails)
      Paginators::DescribeCacheParameters.new(self, input)
    end

    define_kwargs_overload(:describe_cache_parameters_pages, DescribeCacheParametersMessage, ::Iterator(CacheParameterGroupDetails))

    def describe_cache_parameters_each_item(input : DescribeCacheParametersMessage) : ::Iterator(Parameter)
      describe_cache_parameters_pages(input).flat_map do |page|
        page.parameters || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cache_parameters_each_item, DescribeCacheParametersMessage, ::Iterator(Parameter))

    def describe_cache_security_groups_pages(input : DescribeCacheSecurityGroupsMessage) : ::Iterator(CacheSecurityGroupMessage)
      Paginators::DescribeCacheSecurityGroups.new(self, input)
    end

    define_kwargs_overload(:describe_cache_security_groups_pages, DescribeCacheSecurityGroupsMessage, ::Iterator(CacheSecurityGroupMessage))

    def describe_cache_security_groups_each_item(input : DescribeCacheSecurityGroupsMessage) : ::Iterator(CacheSecurityGroup)
      describe_cache_security_groups_pages(input).flat_map do |page|
        page.cache_security_groups || ::Array(CacheSecurityGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cache_security_groups_each_item, DescribeCacheSecurityGroupsMessage, ::Iterator(CacheSecurityGroup))

    def describe_cache_subnet_groups_pages(input : DescribeCacheSubnetGroupsMessage) : ::Iterator(CacheSubnetGroupMessage)
      Paginators::DescribeCacheSubnetGroups.new(self, input)
    end

    define_kwargs_overload(:describe_cache_subnet_groups_pages, DescribeCacheSubnetGroupsMessage, ::Iterator(CacheSubnetGroupMessage))

    def describe_cache_subnet_groups_each_item(input : DescribeCacheSubnetGroupsMessage) : ::Iterator(CacheSubnetGroup)
      describe_cache_subnet_groups_pages(input).flat_map do |page|
        page.cache_subnet_groups || ::Array(CacheSubnetGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cache_subnet_groups_each_item, DescribeCacheSubnetGroupsMessage, ::Iterator(CacheSubnetGroup))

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

    def describe_global_replication_groups_pages(input : DescribeGlobalReplicationGroupsMessage) : ::Iterator(DescribeGlobalReplicationGroupsResponse)
      Paginators::DescribeGlobalReplicationGroups.new(self, input)
    end

    define_kwargs_overload(:describe_global_replication_groups_pages, DescribeGlobalReplicationGroupsMessage, ::Iterator(DescribeGlobalReplicationGroupsResponse))

    def describe_global_replication_groups_each_item(input : DescribeGlobalReplicationGroupsMessage) : ::Iterator(GlobalReplicationGroup)
      describe_global_replication_groups_pages(input).flat_map do |page|
        page.global_replication_groups || ::Array(GlobalReplicationGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_global_replication_groups_each_item, DescribeGlobalReplicationGroupsMessage, ::Iterator(GlobalReplicationGroup))

    def describe_replication_groups_pages(input : DescribeReplicationGroupsMessage) : ::Iterator(ReplicationGroupMessage)
      Paginators::DescribeReplicationGroups.new(self, input)
    end

    define_kwargs_overload(:describe_replication_groups_pages, DescribeReplicationGroupsMessage, ::Iterator(ReplicationGroupMessage))

    def describe_replication_groups_each_item(input : DescribeReplicationGroupsMessage) : ::Iterator(ReplicationGroup)
      describe_replication_groups_pages(input).flat_map do |page|
        page.replication_groups || ::Array(ReplicationGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_replication_groups_each_item, DescribeReplicationGroupsMessage, ::Iterator(ReplicationGroup))

    def describe_reserved_cache_nodes_pages(input : DescribeReservedCacheNodesMessage) : ::Iterator(ReservedCacheNodeMessage)
      Paginators::DescribeReservedCacheNodes.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_cache_nodes_pages, DescribeReservedCacheNodesMessage, ::Iterator(ReservedCacheNodeMessage))

    def describe_reserved_cache_nodes_each_item(input : DescribeReservedCacheNodesMessage) : ::Iterator(ReservedCacheNode)
      describe_reserved_cache_nodes_pages(input).flat_map do |page|
        page.reserved_cache_nodes || ::Array(ReservedCacheNode?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_cache_nodes_each_item, DescribeReservedCacheNodesMessage, ::Iterator(ReservedCacheNode))

    def describe_reserved_cache_nodes_offerings_pages(input : DescribeReservedCacheNodesOfferingsMessage) : ::Iterator(ReservedCacheNodesOfferingMessage)
      Paginators::DescribeReservedCacheNodesOfferings.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_cache_nodes_offerings_pages, DescribeReservedCacheNodesOfferingsMessage, ::Iterator(ReservedCacheNodesOfferingMessage))

    def describe_reserved_cache_nodes_offerings_each_item(input : DescribeReservedCacheNodesOfferingsMessage) : ::Iterator(ReservedCacheNodesOffering)
      describe_reserved_cache_nodes_offerings_pages(input).flat_map do |page|
        page.reserved_cache_nodes_offerings || ::Array(ReservedCacheNodesOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_cache_nodes_offerings_each_item, DescribeReservedCacheNodesOfferingsMessage, ::Iterator(ReservedCacheNodesOffering))

    def describe_serverless_caches_pages(input : DescribeServerlessCachesRequest) : ::Iterator(DescribeServerlessCachesResponse)
      Paginators::DescribeServerlessCaches.new(self, input)
    end

    define_kwargs_overload(:describe_serverless_caches_pages, DescribeServerlessCachesRequest, ::Iterator(DescribeServerlessCachesResponse))

    def describe_serverless_caches_each_item(input : DescribeServerlessCachesRequest) : ::Iterator(ServerlessCache)
      describe_serverless_caches_pages(input).flat_map do |page|
        page.serverless_caches || ::Array(ServerlessCache?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_serverless_caches_each_item, DescribeServerlessCachesRequest, ::Iterator(ServerlessCache))

    def describe_serverless_cache_snapshots_pages(input : DescribeServerlessCacheSnapshotsRequest) : ::Iterator(DescribeServerlessCacheSnapshotsResponse)
      Paginators::DescribeServerlessCacheSnapshots.new(self, input)
    end

    define_kwargs_overload(:describe_serverless_cache_snapshots_pages, DescribeServerlessCacheSnapshotsRequest, ::Iterator(DescribeServerlessCacheSnapshotsResponse))

    def describe_serverless_cache_snapshots_each_item(input : DescribeServerlessCacheSnapshotsRequest) : ::Iterator(ServerlessCacheSnapshot)
      describe_serverless_cache_snapshots_pages(input).flat_map do |page|
        page.serverless_cache_snapshots || ::Array(ServerlessCacheSnapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_serverless_cache_snapshots_each_item, DescribeServerlessCacheSnapshotsRequest, ::Iterator(ServerlessCacheSnapshot))

    def describe_service_updates_pages(input : DescribeServiceUpdatesMessage) : ::Iterator(ServiceUpdatesMessage)
      Paginators::DescribeServiceUpdates.new(self, input)
    end

    define_kwargs_overload(:describe_service_updates_pages, DescribeServiceUpdatesMessage, ::Iterator(ServiceUpdatesMessage))

    def describe_service_updates_each_item(input : DescribeServiceUpdatesMessage) : ::Iterator(ServiceUpdate)
      describe_service_updates_pages(input).flat_map do |page|
        page.service_updates || ::Array(ServiceUpdate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_service_updates_each_item, DescribeServiceUpdatesMessage, ::Iterator(ServiceUpdate))

    def describe_snapshots_pages(input : DescribeSnapshotsMessage) : ::Iterator(DescribeSnapshotsListMessage)
      Paginators::DescribeSnapshots.new(self, input)
    end

    define_kwargs_overload(:describe_snapshots_pages, DescribeSnapshotsMessage, ::Iterator(DescribeSnapshotsListMessage))

    def describe_snapshots_each_item(input : DescribeSnapshotsMessage) : ::Iterator(Snapshot)
      describe_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(Snapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_snapshots_each_item, DescribeSnapshotsMessage, ::Iterator(Snapshot))

    def describe_update_actions_pages(input : DescribeUpdateActionsMessage) : ::Iterator(UpdateActionsMessage)
      Paginators::DescribeUpdateActions.new(self, input)
    end

    define_kwargs_overload(:describe_update_actions_pages, DescribeUpdateActionsMessage, ::Iterator(UpdateActionsMessage))

    def describe_update_actions_each_item(input : DescribeUpdateActionsMessage) : ::Iterator(UpdateAction)
      describe_update_actions_pages(input).flat_map do |page|
        page.update_actions || ::Array(UpdateAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_update_actions_each_item, DescribeUpdateActionsMessage, ::Iterator(UpdateAction))

    def describe_user_groups_pages(input : DescribeUserGroupsMessage) : ::Iterator(DescribeUserGroupsResponse)
      Paginators::DescribeUserGroups.new(self, input)
    end

    define_kwargs_overload(:describe_user_groups_pages, DescribeUserGroupsMessage, ::Iterator(DescribeUserGroupsResponse))

    def describe_user_groups_each_item(input : DescribeUserGroupsMessage) : ::Iterator(UserGroup)
      describe_user_groups_pages(input).flat_map do |page|
        page.user_groups || ::Array(UserGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_user_groups_each_item, DescribeUserGroupsMessage, ::Iterator(UserGroup))

    def describe_users_pages(input : DescribeUsersMessage) : ::Iterator(DescribeUsersResponse)
      Paginators::DescribeUsers.new(self, input)
    end

    define_kwargs_overload(:describe_users_pages, DescribeUsersMessage, ::Iterator(DescribeUsersResponse))

    def describe_users_each_item(input : DescribeUsersMessage) : ::Iterator(User)
      describe_users_pages(input).flat_map do |page|
        page.users || ::Array(User?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_users_each_item, DescribeUsersMessage, ::Iterator(User))

    # Wait until ElastiCache cluster is available.
    def wait_until_cache_cluster_available(input : DescribeCacheClustersMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : CacheClusterMessage
      AWS::Waiters.poll(
        waiter_name: "CacheClusterAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : CacheClusterMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_cache_clusters(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.cache_clusters).try(&.map { |__el| __el.try(&.cache_cluster_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.cache_clusters).try(&.map { |__el| __el.try(&.cache_cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.cache_clusters).try(&.map { |__el| __el.try(&.cache_cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.cache_clusters).try(&.map { |__el| __el.try(&.cache_cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-network" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.cache_clusters).try(&.map { |__el| __el.try(&.cache_cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "restore-failed" }))))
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
      end.as(CacheClusterMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_cache_cluster_available, DescribeCacheClustersMessage, CacheClusterMessage)

    # Wait until ElastiCache cluster is deleted.
    def wait_until_cache_cluster_deleted(input : DescribeCacheClustersMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : CacheClusterMessage?
      AWS::Waiters.poll(
        waiter_name: "CacheClusterDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : CacheClusterMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_cache_clusters(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.cache_clusters).try(&.map { |__el| __el.try(&.cache_cluster_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "CacheClusterNotFound" || __error_code == "CacheClusterNotFoundFault")))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.cache_clusters).try(&.map { |__el| __el.try(&.cache_cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.cache_clusters).try(&.map { |__el| __el.try(&.cache_cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "creating" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.cache_clusters).try(&.map { |__el| __el.try(&.cache_cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-network" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.cache_clusters).try(&.map { |__el| __el.try(&.cache_cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "modifying" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.cache_clusters).try(&.map { |__el| __el.try(&.cache_cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "restore-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.cache_clusters).try(&.map { |__el| __el.try(&.cache_cluster_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "snapshotting" }))))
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
      end.as(CacheClusterMessage?)
    end

    define_kwargs_overload_for_waiter(:wait_until_cache_cluster_deleted, DescribeCacheClustersMessage, CacheClusterMessage?)

    # Wait until ElastiCache replication group is available.
    def wait_until_replication_group_available(input : DescribeReplicationGroupsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ReplicationGroupMessage
      AWS::Waiters.poll(
        waiter_name: "ReplicationGroupAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : ReplicationGroupMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_replication_groups(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_groups).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_groups).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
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
      end.as(ReplicationGroupMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_replication_group_available, DescribeReplicationGroupsMessage, ReplicationGroupMessage)

    # Wait until ElastiCache replication group is deleted.
    def wait_until_replication_group_deleted(input : DescribeReplicationGroupsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ReplicationGroupMessage?
      AWS::Waiters.poll(
        waiter_name: "ReplicationGroupDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : ReplicationGroupMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_replication_groups(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_groups).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.replication_groups).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ReplicationGroupNotFoundFault"))
          __matched_state = "success"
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
      end.as(ReplicationGroupMessage?)
    end

    define_kwargs_overload_for_waiter(:wait_until_replication_group_deleted, DescribeReplicationGroupsMessage, ReplicationGroupMessage?)
    OPERATIONS = {
      {name: :add_tags_to_resource, input: AddTagsToResourceMessage, output: TagListMessage, kind: :request},
      {name: :authorize_cache_security_group_ingress, input: AuthorizeCacheSecurityGroupIngressMessage, output: AuthorizeCacheSecurityGroupIngressResponse, kind: :request},
      {name: :batch_apply_update_action, input: BatchApplyUpdateActionMessage, output: UpdateActionResultsMessage, kind: :request},
      {name: :batch_stop_update_action, input: BatchStopUpdateActionMessage, output: UpdateActionResultsMessage, kind: :request},
      {name: :complete_migration, input: CompleteMigrationMessage, output: CompleteMigrationResponse, kind: :request},
      {name: :copy_serverless_cache_snapshot, input: CopyServerlessCacheSnapshotRequest, output: CopyServerlessCacheSnapshotResponse, kind: :request},
      {name: :copy_snapshot, input: CopySnapshotMessage, output: CopySnapshotResponse, kind: :request},
      {name: :create_cache_cluster, input: CreateCacheClusterMessage, output: CreateCacheClusterResponse, kind: :request},
      {name: :create_cache_parameter_group, input: CreateCacheParameterGroupMessage, output: CreateCacheParameterGroupResponse, kind: :request},
      {name: :create_cache_security_group, input: CreateCacheSecurityGroupMessage, output: CreateCacheSecurityGroupResponse, kind: :request},
      {name: :create_cache_subnet_group, input: CreateCacheSubnetGroupMessage, output: CreateCacheSubnetGroupResponse, kind: :request},
      {name: :create_global_replication_group, input: CreateGlobalReplicationGroupMessage, output: CreateGlobalReplicationGroupResponse, kind: :request},
      {name: :create_replication_group, input: CreateReplicationGroupMessage, output: CreateReplicationGroupResponse, kind: :request},
      {name: :create_serverless_cache, input: CreateServerlessCacheRequest, output: CreateServerlessCacheResponse, kind: :request},
      {name: :create_serverless_cache_snapshot, input: CreateServerlessCacheSnapshotRequest, output: CreateServerlessCacheSnapshotResponse, kind: :request},
      {name: :create_snapshot, input: CreateSnapshotMessage, output: CreateSnapshotResponse, kind: :request},
      {name: :create_user, input: CreateUserMessage, output: User, kind: :request},
      {name: :create_user_group, input: CreateUserGroupMessage, output: UserGroup, kind: :request},
      {name: :decrease_node_groups_in_global_replication_group, input: DecreaseNodeGroupsInGlobalReplicationGroupMessage, output: DecreaseNodeGroupsInGlobalReplicationGroupResponse, kind: :request},
      {name: :decrease_replica_count, input: DecreaseReplicaCountMessage, output: DecreaseReplicaCountResponse, kind: :request},
      {name: :delete_cache_cluster, input: DeleteCacheClusterMessage, output: DeleteCacheClusterResponse, kind: :request},
      {name: :delete_cache_parameter_group, input: DeleteCacheParameterGroupMessage, output: Nil, kind: :request},
      {name: :delete_cache_security_group, input: DeleteCacheSecurityGroupMessage, output: Nil, kind: :request},
      {name: :delete_cache_subnet_group, input: DeleteCacheSubnetGroupMessage, output: Nil, kind: :request},
      {name: :delete_global_replication_group, input: DeleteGlobalReplicationGroupMessage, output: DeleteGlobalReplicationGroupResponse, kind: :request},
      {name: :delete_replication_group, input: DeleteReplicationGroupMessage, output: DeleteReplicationGroupResponse, kind: :request},
      {name: :delete_serverless_cache, input: DeleteServerlessCacheRequest, output: DeleteServerlessCacheResponse, kind: :request},
      {name: :delete_serverless_cache_snapshot, input: DeleteServerlessCacheSnapshotRequest, output: DeleteServerlessCacheSnapshotResponse, kind: :request},
      {name: :delete_snapshot, input: DeleteSnapshotMessage, output: DeleteSnapshotResponse, kind: :request},
      {name: :delete_user, input: DeleteUserMessage, output: User, kind: :request},
      {name: :delete_user_group, input: DeleteUserGroupMessage, output: UserGroup, kind: :request},
      {name: :describe_cache_clusters, input: DescribeCacheClustersMessage, output: CacheClusterMessage, kind: :request},
      {name: :describe_cache_engine_versions, input: DescribeCacheEngineVersionsMessage, output: CacheEngineVersionMessage, kind: :request},
      {name: :describe_cache_parameter_groups, input: DescribeCacheParameterGroupsMessage, output: CacheParameterGroupsMessage, kind: :request},
      {name: :describe_cache_parameters, input: DescribeCacheParametersMessage, output: CacheParameterGroupDetails, kind: :request},
      {name: :describe_cache_security_groups, input: DescribeCacheSecurityGroupsMessage, output: CacheSecurityGroupMessage, kind: :request},
      {name: :describe_cache_subnet_groups, input: DescribeCacheSubnetGroupsMessage, output: CacheSubnetGroupMessage, kind: :request},
      {name: :describe_engine_default_parameters, input: DescribeEngineDefaultParametersMessage, output: DescribeEngineDefaultParametersResponse, kind: :request},
      {name: :describe_events, input: DescribeEventsMessage, output: EventsMessage, kind: :request},
      {name: :describe_global_replication_groups, input: DescribeGlobalReplicationGroupsMessage, output: DescribeGlobalReplicationGroupsResponse, kind: :request},
      {name: :describe_replication_groups, input: DescribeReplicationGroupsMessage, output: ReplicationGroupMessage, kind: :request},
      {name: :describe_reserved_cache_nodes, input: DescribeReservedCacheNodesMessage, output: ReservedCacheNodeMessage, kind: :request},
      {name: :describe_reserved_cache_nodes_offerings, input: DescribeReservedCacheNodesOfferingsMessage, output: ReservedCacheNodesOfferingMessage, kind: :request},
      {name: :describe_serverless_caches, input: DescribeServerlessCachesRequest, output: DescribeServerlessCachesResponse, kind: :request},
      {name: :describe_serverless_cache_snapshots, input: DescribeServerlessCacheSnapshotsRequest, output: DescribeServerlessCacheSnapshotsResponse, kind: :request},
      {name: :describe_service_updates, input: DescribeServiceUpdatesMessage, output: ServiceUpdatesMessage, kind: :request},
      {name: :describe_snapshots, input: DescribeSnapshotsMessage, output: DescribeSnapshotsListMessage, kind: :request},
      {name: :describe_update_actions, input: DescribeUpdateActionsMessage, output: UpdateActionsMessage, kind: :request},
      {name: :describe_user_groups, input: DescribeUserGroupsMessage, output: DescribeUserGroupsResponse, kind: :request},
      {name: :describe_users, input: DescribeUsersMessage, output: DescribeUsersResponse, kind: :request},
      {name: :disassociate_global_replication_group, input: DisassociateGlobalReplicationGroupMessage, output: DisassociateGlobalReplicationGroupResponse, kind: :request},
      {name: :export_serverless_cache_snapshot, input: ExportServerlessCacheSnapshotRequest, output: ExportServerlessCacheSnapshotResponse, kind: :request},
      {name: :failover_global_replication_group, input: FailoverGlobalReplicationGroupMessage, output: FailoverGlobalReplicationGroupResponse, kind: :request},
      {name: :increase_node_groups_in_global_replication_group, input: IncreaseNodeGroupsInGlobalReplicationGroupMessage, output: IncreaseNodeGroupsInGlobalReplicationGroupResponse, kind: :request},
      {name: :increase_replica_count, input: IncreaseReplicaCountMessage, output: IncreaseReplicaCountResponse, kind: :request},
      {name: :list_allowed_node_type_modifications, input: ListAllowedNodeTypeModificationsMessage, output: AllowedNodeTypeModificationsMessage, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceMessage, output: TagListMessage, kind: :request},
      {name: :modify_cache_cluster, input: ModifyCacheClusterMessage, output: ModifyCacheClusterResponse, kind: :request},
      {name: :modify_cache_parameter_group, input: ModifyCacheParameterGroupMessage, output: CacheParameterGroupNameMessage, kind: :request},
      {name: :modify_cache_subnet_group, input: ModifyCacheSubnetGroupMessage, output: ModifyCacheSubnetGroupResponse, kind: :request},
      {name: :modify_global_replication_group, input: ModifyGlobalReplicationGroupMessage, output: ModifyGlobalReplicationGroupResponse, kind: :request},
      {name: :modify_replication_group, input: ModifyReplicationGroupMessage, output: ModifyReplicationGroupResponse, kind: :request},
      {name: :modify_replication_group_shard_configuration, input: ModifyReplicationGroupShardConfigurationMessage, output: ModifyReplicationGroupShardConfigurationResponse, kind: :request},
      {name: :modify_serverless_cache, input: ModifyServerlessCacheRequest, output: ModifyServerlessCacheResponse, kind: :request},
      {name: :modify_user, input: ModifyUserMessage, output: User, kind: :request},
      {name: :modify_user_group, input: ModifyUserGroupMessage, output: UserGroup, kind: :request},
      {name: :prepare_migration, input: PrepareMigrationRequest, output: PrepareMigrationResponse, kind: :request},
      {name: :purchase_reserved_cache_nodes_offering, input: PurchaseReservedCacheNodesOfferingMessage, output: PurchaseReservedCacheNodesOfferingResponse, kind: :request},
      {name: :rebalance_slots_in_global_replication_group, input: RebalanceSlotsInGlobalReplicationGroupMessage, output: RebalanceSlotsInGlobalReplicationGroupResponse, kind: :request},
      {name: :reboot_cache_cluster, input: RebootCacheClusterMessage, output: RebootCacheClusterResponse, kind: :request},
      {name: :remove_tags_from_resource, input: RemoveTagsFromResourceMessage, output: TagListMessage, kind: :request},
      {name: :reset_cache_parameter_group, input: ResetCacheParameterGroupMessage, output: CacheParameterGroupNameMessage, kind: :request},
      {name: :revoke_cache_security_group_ingress, input: RevokeCacheSecurityGroupIngressMessage, output: RevokeCacheSecurityGroupIngressResponse, kind: :request},
      {name: :start_migration, input: StartMigrationMessage, output: StartMigrationResponse, kind: :request},
      {name: :stop_migration, input: StopMigrationRequest, output: StopMigrationResponse, kind: :request},
      {name: :test_failover, input: TestFailoverMessage, output: TestFailoverResponse, kind: :request},
      {name: :test_migration, input: TestMigrationMessage, output: TestMigrationResponse, kind: :request},
    }
  end
end
