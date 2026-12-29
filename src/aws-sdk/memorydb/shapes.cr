require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MemoryDB
  # An Access Control List. You can authenticate users with Access Contol
  # Lists.
  #
  # ACLs enable you to control cluster access by grouping users. These
  # Access control lists are designed as a way to organize access to
  # clusters.
  class ACL
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Access Control List
    member name : ::String, "Name"

    # Indicates ACL status. Can be "creating", "active", "modifying",
    # "deleting".
    member status : ::String, "Status"

    # The list of user names that belong to the ACL.
    member user_names : ::Array(::String), "UserNames"

    # The minimum engine version supported for the ACL
    member minimum_engine_version : ::String, "MinimumEngineVersion"

    # A list of updates being applied to the ACL.
    member pending_changes : AWS::MemoryDB::ACLPendingChanges, "PendingChanges"

    # A list of clusters associated with the ACL.
    member clusters : ::Array(::String), "Clusters"

    # The Amazon Resource Name (ARN) of the ACL
    member arn : ::String, "ARN"

    define_shape_methods
  end

  struct ACLAlreadyExistsFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # An ACL with the specified name already exists.
  class ACLAlreadyExistsFault < ServiceError
    cbor_error ACLAlreadyExistsFaultPayload, message: message
  end

  struct ACLNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified ACL does not exist.
  class ACLNotFoundFault < ServiceError
    cbor_error ACLNotFoundFaultPayload, message: message
  end

  # Returns the updates being applied to the ACL.
  class ACLPendingChanges
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of user names being removed from the ACL
    member user_names_to_remove : ::Array(::String), "UserNamesToRemove"

    # A list of users being added to the ACL
    member user_names_to_add : ::Array(::String), "UserNamesToAdd"

    define_shape_methods
  end

  struct ACLQuotaExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the maximum
  # number of ACLs allowed.
  class ACLQuotaExceededFault < ServiceError
    cbor_error ACLQuotaExceededFaultPayload, message: message
  end

  # The status of the ACL update
  class ACLsUpdateStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of ACLs pending to be applied.
    member acl_to_apply : ::String, "ACLToApply"

    define_shape_methods
  end

  struct APICallRateForCustomerExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The customer has exceeded the maximum number of API requests allowed per
  # time period.
  class APICallRateForCustomerExceededFault < ServiceError
    cbor_error APICallRateForCustomerExceededFaultPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::MemoryDB::AZStatus, AZStatus,
    {Singleaz, "singleaz", ""},
    {Multiaz, "multiaz", ""},
  )

  # Denotes the user's authentication properties, such as whether it
  # requires a password to authenticate. Used in output responses.
  class Authentication
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether the user requires a password to authenticate.
    member type_ : (AWS::MemoryDB::AuthenticationType | ::String), "Type", converter: AWS::MemoryDB::Converters::AuthenticationType

    # The number of passwords belonging to the user. The maximum is two.
    member password_count : ::Int32, "PasswordCount"

    define_shape_methods
  end

  # Denotes the user's authentication properties, such as whether it
  # requires a password to authenticate. Used in output responses.
  class AuthenticationMode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether the user requires a password to authenticate. All
    # newly-created users require a password.
    member type_ : (AWS::MemoryDB::InputAuthenticationType | ::String), "Type", converter: AWS::MemoryDB::Converters::InputAuthenticationType

    # The password(s) used for authentication
    member passwords : ::Array(::String), "Passwords"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MemoryDB::AuthenticationType, AuthenticationType,
    {Password, "password", ""},
    {NoPassword, "no-password", ""},
    {Iam, "iam", ""},
  )

  # Indicates if the cluster has a Multi-AZ configuration (multiaz) or not
  # (singleaz).
  class AvailabilityZone
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Availability Zone.
    member name : ::String, "Name"

    define_shape_methods
  end

  class BatchUpdateClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The cluster names to apply the updates.
    member cluster_names : ::Array(::String), "ClusterNames", required: true

    # The unique ID of the service update
    member service_update : AWS::MemoryDB::ServiceUpdateRequest, "ServiceUpdate"

    define_shape_methods
  end

  class BatchUpdateClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of clusters that have been updated.
    member processed_clusters : ::Array(AWS::MemoryDB::Cluster), "ProcessedClusters"

    # The list of clusters where updates have not been applied.
    member unprocessed_clusters : ::Array(AWS::MemoryDB::UnprocessedCluster), "UnprocessedClusters"

    define_shape_methods
  end

  # Contains all of the attributes of a specific cluster.
  class Cluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The user-supplied name of the cluster. This identifier is a unique key
    # that identifies a cluster.
    member name : ::String, "Name"

    # A description of the cluster
    member description : ::String, "Description"

    # The status of the cluster. For example, Available, Updating, Creating.
    member status : ::String, "Status"

    # A group of settings that are currently being applied.
    member pending_updates : AWS::MemoryDB::ClusterPendingUpdates, "PendingUpdates"

    # The name of the multi-Region cluster that this cluster belongs to.
    member multi_region_cluster_name : ::String, "MultiRegionClusterName"

    # The number of shards in the cluster
    member number_of_shards : ::Int32, "NumberOfShards"

    # A list of shards that are members of the cluster.
    member shards : ::Array(AWS::MemoryDB::Shard), "Shards"

    # Indicates if the cluster has a Multi-AZ configuration (multiaz) or not
    # (singleaz).
    member availability_mode : (AWS::MemoryDB::AZStatus | ::String), "AvailabilityMode", converter: AWS::MemoryDB::Converters::AZStatus

    # The cluster's configuration endpoint
    member cluster_endpoint : AWS::MemoryDB::Endpoint, "ClusterEndpoint"

    # The cluster's node type
    member node_type : ::String, "NodeType"

    # The name of the engine used by the cluster.
    member engine : ::String, "Engine"

    # The Redis OSS engine version used by the cluster
    member engine_version : ::String, "EngineVersion"

    # The Redis OSS engine patch version used by the cluster
    member engine_patch_version : ::String, "EnginePatchVersion"

    # The name of the parameter group used by the cluster
    member parameter_group_name : ::String, "ParameterGroupName"

    # The status of the parameter group used by the cluster, for example
    # 'active' or 'applying'.
    member parameter_group_status : ::String, "ParameterGroupStatus"

    # A list of security groups used by the cluster
    member security_groups : ::Array(AWS::MemoryDB::SecurityGroupMembership), "SecurityGroups"

    # The name of the subnet group used by the cluster
    member subnet_group_name : ::String, "SubnetGroupName"

    # A flag to indicate if In-transit encryption is enabled
    member tls_enabled : ::Bool, "TLSEnabled"

    # The ID of the KMS key used to encrypt the cluster
    member kms_key_id : ::String, "KmsKeyId"

    # The Amazon Resource Name (ARN) of the cluster.
    member arn : ::String, "ARN"

    # The Amazon Resource Name (ARN) of the SNS notification topic
    member sns_topic_arn : ::String, "SnsTopicArn"

    # The SNS topic must be in Active status to receive notifications
    member sns_topic_status : ::String, "SnsTopicStatus"

    # The number of days for which MemoryDB retains automatic snapshots
    # before deleting them. For example, if you set SnapshotRetentionLimit
    # to 5, a snapshot that was taken today is retained for 5 days before
    # being deleted.
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit"

    # Specifies the weekly time range during which maintenance on the
    # cluster is performed. It is specified as a range in the format
    # ddd:hh24:mi-ddd:hh24:mi (24H Clock UTC). The minimum maintenance
    # window is a 60 minute period.
    member maintenance_window : ::String, "MaintenanceWindow"

    # The daily time range (in UTC) during which MemoryDB begins taking a
    # daily snapshot of your shard.
    #
    # Example: 05:00-09:00
    #
    # If you do not specify this parameter, MemoryDB automatically chooses
    # an appropriate time range.
    member snapshot_window : ::String, "SnapshotWindow"

    # The name of the Access Control List associated with this cluster.
    member acl_name : ::String, "ACLName"

    # When set to true, the cluster will automatically receive minor engine
    # version upgrades after launch.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade"

    # Enables data tiering. Data tiering is only supported for clusters
    # using the r6gd node type. This parameter must be set when using r6gd
    # nodes. For more information, see [Data
    # tiering](https://docs.aws.amazon.com/memorydb/latest/devguide/data-tiering.html).
    member data_tiering : (AWS::MemoryDB::DataTieringStatus | ::String), "DataTiering", converter: AWS::MemoryDB::Converters::DataTieringStatus

    # The IP address type for the cluster. Returns 'ipv4' for IPv4 only,
    # 'ipv6' for IPv6 only, or 'dual-stack' if the cluster supports both
    # IPv4 and IPv6 addressing.
    member network_type : (AWS::MemoryDB::NetworkType | ::String), "NetworkType", converter: AWS::MemoryDB::Converters::NetworkType

    # The mechanism that the cluster uses to discover IP addresses. Returns
    # 'ipv4' when DNS endpoints resolve to IPv4 addresses, or 'ipv6' when
    # DNS endpoints resolve to IPv6 addresses.
    member ip_discovery : (AWS::MemoryDB::IpDiscovery | ::String), "IpDiscovery", converter: AWS::MemoryDB::Converters::IpDiscovery

    define_shape_methods
  end

  struct ClusterAlreadyExistsFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A cluster with the specified name already exists.
  class ClusterAlreadyExistsFault < ServiceError
    cbor_error ClusterAlreadyExistsFaultPayload, message: message
  end

  # A list of cluster configuration options.
  class ClusterConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the cluster
    member name : ::String, "Name"

    # The description of the cluster configuration
    member description : ::String, "Description"

    # The node type used for the cluster
    member node_type : ::String, "NodeType"

    # The name of the engine used by the cluster configuration.
    member engine : ::String, "Engine"

    # The Redis OSS engine version used by the cluster
    member engine_version : ::String, "EngineVersion"

    # The specified maintenance window for the cluster
    member maintenance_window : ::String, "MaintenanceWindow"

    # The Amazon Resource Name (ARN) of the SNS notification topic for the
    # cluster
    member topic_arn : ::String, "TopicArn"

    # The port used by the cluster
    member port : ::Int32, "Port"

    # The name of parameter group used by the cluster
    member parameter_group_name : ::String, "ParameterGroupName"

    # The name of the subnet group used by the cluster
    member subnet_group_name : ::String, "SubnetGroupName"

    # The ID of the VPC the cluster belongs to
    member vpc_id : ::String, "VpcId"

    # The snapshot retention limit set by the cluster
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit"

    # The snapshot window set by the cluster
    member snapshot_window : ::String, "SnapshotWindow"

    # The number of shards in the cluster
    member num_shards : ::Int32, "NumShards"

    # The list of shards in the cluster
    member shards : ::Array(AWS::MemoryDB::ShardDetail), "Shards"

    # The name of the multi-Region parameter group associated with the
    # cluster configuration.
    member multi_region_parameter_group_name : ::String, "MultiRegionParameterGroupName"

    # The name for the multi-Region cluster associated with the cluster
    # configuration.
    member multi_region_cluster_name : ::String, "MultiRegionClusterName"

    define_shape_methods
  end

  struct ClusterNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified cluster does not exist.
  class ClusterNotFoundFault < ServiceError
    cbor_error ClusterNotFoundFaultPayload, message: message
  end

  # A list of updates being applied to the cluster
  class ClusterPendingUpdates
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of an online resharding operation.
    member resharding : AWS::MemoryDB::ReshardingStatus, "Resharding"

    # A list of ACLs associated with the cluster that are being updated
    member ac_ls : AWS::MemoryDB::ACLsUpdateStatus, "ACLs"

    # A list of service updates being applied to the cluster
    member service_updates : ::Array(AWS::MemoryDB::PendingModifiedServiceUpdate), "ServiceUpdates"

    define_shape_methods
  end

  struct ClusterQuotaForCustomerExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the maximum
  # number of clusters allowed for this customer.
  class ClusterQuotaForCustomerExceededFault < ServiceError
    cbor_error ClusterQuotaForCustomerExceededFaultPayload, message: message
  end

  class CopySnapshotRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of an existing snapshot from which to make a copy.
    member source_snapshot_name : ::String, "SourceSnapshotName", required: true

    # **Required.**
    # A name for the snapshot copy. MemoryDB does not permit overwriting a
    # snapshot, therefore this name must be unique within its context -
    # MemoryDB or an Amazon S3 bucket if exporting.
    member target_snapshot_name : ::String, "TargetSnapshotName", required: true

    # The Amazon S3 bucket to which the snapshot is exported. This parameter
    # is used only when exporting a snapshot for external access.
    #
    # When using this parameter to export a snapshot, be sure MemoryDB has
    # the needed permissions to this S3 bucket. For more information, see
    #
    # [Step 2: Grant MemoryDB Access to Your Amazon S3
    # Bucket](https://docs.aws.amazon.com/MemoryDB/latest/devguide/snapshots-exporting.html).
    member target_bucket : ::String, "TargetBucket"

    # The ID of the KMS key used to encrypt the target snapshot.
    member kms_key_id : ::String, "KmsKeyId"

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::MemoryDB::Tag), "Tags"

    define_shape_methods
  end

  class CopySnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Represents a copy of an entire cluster as of the time when the
    # snapshot was taken.
    member snapshot : AWS::MemoryDB::Snapshot, "Snapshot"

    define_shape_methods
  end

  class CreateACLRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Access Control List.
    member acl_name : ::String, "ACLName", required: true

    # The list of users that belong to the Access Control List.
    member user_names : ::Array(::String), "UserNames"

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::MemoryDB::Tag), "Tags"

    define_shape_methods
  end

  class CreateACLResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The newly-created Access Control List.
    member acl : AWS::MemoryDB::ACL, "ACL"

    define_shape_methods
  end

  class CreateClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the cluster. This value must be unique as it also serves
    # as the cluster identifier.
    member cluster_name : ::String, "ClusterName", required: true

    # **Required.**
    # The compute and memory capacity of the nodes in the cluster.
    member node_type : ::String, "NodeType", required: true

    # The name of the multi-Region cluster to be created.
    member multi_region_cluster_name : ::String, "MultiRegionClusterName"

    # The name of the parameter group associated with the cluster.
    member parameter_group_name : ::String, "ParameterGroupName"

    # An optional description of the cluster.
    member description : ::String, "Description"

    # The number of shards the cluster will contain. The default value is 1.
    member num_shards : ::Int32, "NumShards"

    # The number of replicas to apply to each shard. The default value is 1.
    # The maximum is 5.
    member num_replicas_per_shard : ::Int32, "NumReplicasPerShard"

    # The name of the subnet group to be used for the cluster.
    member subnet_group_name : ::String, "SubnetGroupName"

    # A list of security group names to associate with this cluster.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # Specifies the weekly time range during which maintenance on the
    # cluster is performed. It is specified as a range in the format
    # ddd:hh24:mi-ddd:hh24:mi (24H Clock UTC). The minimum maintenance
    # window is a 60 minute period.
    #
    # Valid values for `ddd` are:
    #
    # - `sun`
    # - `mon`
    # - `tue`
    # - `wed`
    # - `thu`
    # - `fri`
    # - `sat`
    #
    # Example: `sun:23:00-mon:01:30`
    member maintenance_window : ::String, "MaintenanceWindow"

    # The port number on which each of the nodes accepts connections.
    member port : ::Int32, "Port"

    # The Amazon Resource Name (ARN) of the Amazon Simple Notification
    # Service (SNS) topic to which notifications are sent.
    member sns_topic_arn : ::String, "SnsTopicArn"

    # A flag to enable in-transit encryption on the cluster.
    member tls_enabled : ::Bool, "TLSEnabled"

    # The ID of the KMS key used to encrypt the cluster.
    member kms_key_id : ::String, "KmsKeyId"

    # A list of Amazon Resource Names (ARN) that uniquely identify the RDB
    # snapshot files stored in Amazon S3. The snapshot files are used to
    # populate the new cluster. The Amazon S3 object name in the ARN cannot
    # contain any commas.
    member snapshot_arns : ::Array(::String), "SnapshotArns"

    # The name of a snapshot from which to restore data into the new
    # cluster. The snapshot status changes to restoring while the new
    # cluster is being created.
    member snapshot_name : ::String, "SnapshotName"

    # The number of days for which MemoryDB retains automatic snapshots
    # before deleting them. For example, if you set SnapshotRetentionLimit
    # to 5, a snapshot that was taken today is retained for 5 days before
    # being deleted.
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit"

    # A list of tags to be added to this resource. Tags are comma-separated
    # key,value pairs (e.g. Key=myKey, Value=myKeyValue. You can include
    # multiple tags as shown following: Key=myKey, Value=myKeyValue
    # Key=mySecondKey, Value=mySecondKeyValue.
    member tags : ::Array(AWS::MemoryDB::Tag), "Tags"

    # The daily time range (in UTC) during which MemoryDB begins taking a
    # daily snapshot of your shard.
    #
    # Example: 05:00-09:00
    #
    # If you do not specify this parameter, MemoryDB automatically chooses
    # an appropriate time range.
    member snapshot_window : ::String, "SnapshotWindow"

    # **Required.**
    # The name of the Access Control List to associate with the cluster.
    member acl_name : ::String, "ACLName", required: true

    # The name of the engine to be used for the cluster.
    member engine : ::String, "Engine"

    # The version number of the Redis OSS engine to be used for the cluster.
    member engine_version : ::String, "EngineVersion"

    # When set to true, the cluster will automatically receive minor engine
    # version upgrades after launch.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade"

    # Enables data tiering. Data tiering is only supported for clusters
    # using the r6gd node type. This parameter must be set when using r6gd
    # nodes. For more information, see [Data
    # tiering](https://docs.aws.amazon.com/memorydb/latest/devguide/data-tiering.html).
    member data_tiering : ::Bool, "DataTiering"

    # Specifies the IP address type for the cluster. Valid values are
    # 'ipv4', 'ipv6', or 'dual_stack'. When set to 'ipv4', the cluster will
    # only be accessible via IPv4 addresses. When set to 'ipv6', the cluster
    # will only be accessible via IPv6 addresses. When set to 'dual_stack',
    # the cluster will be accessible via both IPv4 and IPv6 addresses. If
    # not specified, the default is 'ipv4'.
    member network_type : (AWS::MemoryDB::NetworkType | ::String), "NetworkType", converter: AWS::MemoryDB::Converters::NetworkType

    # The mechanism for discovering IP addresses for the cluster discovery
    # protocol. Valid values are 'ipv4' or 'ipv6'. When set to 'ipv4',
    # cluster discovery functions such as cluster slots, cluster shards, and
    # cluster nodes return IPv4 addresses for cluster nodes. When set to
    # 'ipv6', the cluster discovery functions return IPv6 addresses for
    # cluster nodes. The value must be compatible with the NetworkType
    # parameter. If not specified, the default is 'ipv4'.
    member ip_discovery : (AWS::MemoryDB::IpDiscovery | ::String), "IpDiscovery", converter: AWS::MemoryDB::Converters::IpDiscovery

    define_shape_methods
  end

  class CreateClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The newly-created cluster.
    member cluster : AWS::MemoryDB::Cluster, "Cluster"

    define_shape_methods
  end

  class CreateMultiRegionClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A suffix to be added to the Multi-Region cluster name. Amazon MemoryDB
    # automatically applies a prefix to the Multi-Region cluster Name when
    # it is created. Each Amazon Region has its own prefix. For instance, a
    # Multi-Region cluster Name created in the US-West-1 region will begin
    # with "virxk", along with the suffix name you provide. The suffix
    # guarantees uniqueness of the Multi-Region cluster name across multiple
    # regions.
    member multi_region_cluster_name_suffix : ::String, "MultiRegionClusterNameSuffix", required: true

    # A description for the multi-Region cluster.
    member description : ::String, "Description"

    # The name of the engine to be used for the multi-Region cluster.
    member engine : ::String, "Engine"

    # The version of the engine to be used for the multi-Region cluster.
    member engine_version : ::String, "EngineVersion"

    # **Required.**
    # The node type to be used for the multi-Region cluster.
    member node_type : ::String, "NodeType", required: true

    # The name of the multi-Region parameter group to be associated with the
    # cluster.
    member multi_region_parameter_group_name : ::String, "MultiRegionParameterGroupName"

    # The number of shards for the multi-Region cluster.
    member num_shards : ::Int32, "NumShards"

    # Whether to enable TLS encryption for the multi-Region cluster.
    member tls_enabled : ::Bool, "TLSEnabled"

    # A list of tags to be applied to the multi-Region cluster.
    member tags : ::Array(AWS::MemoryDB::Tag), "Tags"

    define_shape_methods
  end

  class CreateMultiRegionClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Details about the newly created multi-Region cluster.
    member multi_region_cluster : AWS::MemoryDB::MultiRegionCluster, "MultiRegionCluster"

    define_shape_methods
  end

  class CreateParameterGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the parameter group.
    member parameter_group_name : ::String, "ParameterGroupName", required: true

    # **Required.**
    # The name of the parameter group family that the parameter group can be
    # used with.
    member family : ::String, "Family", required: true

    # An optional description of the parameter group.
    member description : ::String, "Description"

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::MemoryDB::Tag), "Tags"

    define_shape_methods
  end

  class CreateParameterGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The newly-created parameter group.
    member parameter_group : AWS::MemoryDB::ParameterGroup, "ParameterGroup"

    define_shape_methods
  end

  class CreateSnapshotRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The snapshot is created from this cluster.
    member cluster_name : ::String, "ClusterName", required: true

    # **Required.**
    # A name for the snapshot being created.
    member snapshot_name : ::String, "SnapshotName", required: true

    # The ID of the KMS key used to encrypt the snapshot.
    member kms_key_id : ::String, "KmsKeyId"

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::MemoryDB::Tag), "Tags"

    define_shape_methods
  end

  class CreateSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The newly-created snapshot.
    member snapshot : AWS::MemoryDB::Snapshot, "Snapshot"

    define_shape_methods
  end

  class CreateSubnetGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the subnet group.
    member subnet_group_name : ::String, "SubnetGroupName", required: true

    # A description for the subnet group.
    member description : ::String, "Description"

    # **Required.**
    # A list of VPC subnet IDs for the subnet group.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::MemoryDB::Tag), "Tags"

    define_shape_methods
  end

  class CreateSubnetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The newly-created subnet group.
    member subnet_group : AWS::MemoryDB::SubnetGroup, "SubnetGroup"

    define_shape_methods
  end

  class CreateUserRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the user. This value must be unique as it also serves as
    # the user identifier.
    member user_name : ::String, "UserName", required: true

    # **Required.**
    # Denotes the user's authentication properties, such as whether it
    # requires a password to authenticate.
    member authentication_mode : AWS::MemoryDB::AuthenticationMode, "AuthenticationMode", required: true

    # **Required.**
    # Access permissions string used for this user.
    member access_string : ::String, "AccessString", required: true

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::MemoryDB::Tag), "Tags"

    define_shape_methods
  end

  class CreateUserResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The newly-created user.
    member user : AWS::MemoryDB::User, "User"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MemoryDB::DataTieringStatus, DataTieringStatus,
    {True, "true", ""},
    {False, "false", ""},
  )

  struct DefaultUserRequiredPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A default user is required and must be specified.
  class DefaultUserRequired < ServiceError
    cbor_error DefaultUserRequiredPayload, message: message
  end

  class DeleteACLRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Access Control List to delete.
    member acl_name : ::String, "ACLName", required: true

    define_shape_methods
  end

  class DeleteACLResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Access Control List object that has been deleted.
    member acl : AWS::MemoryDB::ACL, "ACL"

    define_shape_methods
  end

  class DeleteClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the cluster to be deleted
    member cluster_name : ::String, "ClusterName", required: true

    # The name of the multi-Region cluster to be deleted.
    member multi_region_cluster_name : ::String, "MultiRegionClusterName"

    # The user-supplied name of a final cluster snapshot. This is the unique
    # name that identifies the snapshot. MemoryDB creates the snapshot, and
    # then deletes the cluster immediately afterward.
    member final_snapshot_name : ::String, "FinalSnapshotName"

    define_shape_methods
  end

  class DeleteClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The cluster object that has been deleted.
    member cluster : AWS::MemoryDB::Cluster, "Cluster"

    define_shape_methods
  end

  class DeleteMultiRegionClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the multi-Region cluster to be deleted.
    member multi_region_cluster_name : ::String, "MultiRegionClusterName", required: true

    define_shape_methods
  end

  class DeleteMultiRegionClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Details about the deleted multi-Region cluster.
    member multi_region_cluster : AWS::MemoryDB::MultiRegionCluster, "MultiRegionCluster"

    define_shape_methods
  end

  class DeleteParameterGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the parameter group to delete.
    member parameter_group_name : ::String, "ParameterGroupName", required: true

    define_shape_methods
  end

  class DeleteParameterGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The parameter group that has been deleted.
    member parameter_group : AWS::MemoryDB::ParameterGroup, "ParameterGroup"

    define_shape_methods
  end

  class DeleteSnapshotRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the snapshot to delete.
    member snapshot_name : ::String, "SnapshotName", required: true

    define_shape_methods
  end

  class DeleteSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The snapshot object that has been deleted.
    member snapshot : AWS::MemoryDB::Snapshot, "Snapshot"

    define_shape_methods
  end

  class DeleteSubnetGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the subnet group to delete.
    member subnet_group_name : ::String, "SubnetGroupName", required: true

    define_shape_methods
  end

  class DeleteSubnetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The subnet group object that has been deleted.
    member subnet_group : AWS::MemoryDB::SubnetGroup, "SubnetGroup"

    define_shape_methods
  end

  class DeleteUserRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the user to delete
    member user_name : ::String, "UserName", required: true

    define_shape_methods
  end

  class DeleteUserResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The user object that has been deleted.
    member user : AWS::MemoryDB::User, "User"

    define_shape_methods
  end

  class DescribeACLsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the ACL.
    member acl_name : ::String, "ACLName"

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeACLsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of ACLs.
    member ac_ls : ::Array(AWS::MemoryDB::ACL), "ACLs"

    # If nextToken is returned, there are more results available. The value
    # of nextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page. Keep all
    # other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeClustersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the cluster.
    member cluster_name : ::String, "ClusterName"

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # An optional flag that can be included in the request to retrieve
    # information about the individual shard(s).
    member show_shard_details : ::Bool, "ShowShardDetails"

    define_shape_methods
  end

  class DescribeClustersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # A list of clusters
    member clusters : ::Array(AWS::MemoryDB::Cluster), "Clusters"

    define_shape_methods
  end

  class DescribeEngineVersionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the engine for which to list available versions.
    member engine : ::String, "Engine"

    # The Redis OSS engine version
    member engine_version : ::String, "EngineVersion"

    # The name of a specific parameter group family to return details for.
    member parameter_group_family : ::String, "ParameterGroupFamily"

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # If true, specifies that only the default version of the specified
    # engine or engine and major version combination is to be returned.
    member default_only : ::Bool, "DefaultOnly"

    define_shape_methods
  end

  class DescribeEngineVersionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # A list of engine version details. Each element in the list contains
    # detailed information about one engine version.
    member engine_versions : ::Array(AWS::MemoryDB::EngineVersionInfo), "EngineVersions"

    define_shape_methods
  end

  class DescribeEventsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the event source for which events are returned. If
    # not specified, all sources are included in the response.
    member source_name : ::String, "SourceName"

    # The event source to retrieve events for. If no value is specified, all
    # events are returned.
    member source_type : (AWS::MemoryDB::SourceType | ::String), "SourceType", converter: AWS::MemoryDB::Converters::SourceType

    # The beginning of the time interval to retrieve events for, specified
    # in ISO 8601 format.
    #
    # Example: 2017-03-30T07:03:49.555Z
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time interval for which to retrieve events, specified
    # in ISO 8601 format.
    #
    # Example: 2017-03-30T07:03:49.555Z
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The number of minutes worth of events to retrieve.
    member duration : ::Int32, "Duration"

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeEventsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # A list of events. Each element in the list contains detailed
    # information about one event.
    member events : ::Array(AWS::MemoryDB::Event), "Events"

    define_shape_methods
  end

  class DescribeMultiRegionClustersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of a specific multi-Region cluster to describe.
    member multi_region_cluster_name : ::String, "MultiRegionClusterName"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # A token to specify where to start paginating.
    member next_token : ::String, "NextToken"

    # Details about the multi-Region cluster.
    member show_cluster_details : ::Bool, "ShowClusterDetails"

    define_shape_methods
  end

  class DescribeMultiRegionClustersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    # A list of multi-Region clusters.
    member multi_region_clusters : ::Array(AWS::MemoryDB::MultiRegionCluster), "MultiRegionClusters"

    define_shape_methods
  end

  class DescribeMultiRegionParameterGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The request for information on a specific multi-region parameter
    # group.
    member multi_region_parameter_group_name : ::String, "MultiRegionParameterGroupName"

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMultiRegionParameterGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token to include in the response. If this token is
    # provided, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    # A list of multi-region parameter groups. Each element in the list
    # contains detailed information about one parameter group.
    member multi_region_parameter_groups : ::Array(AWS::MemoryDB::MultiRegionParameterGroup), "MultiRegionParameterGroups"

    define_shape_methods
  end

  class DescribeMultiRegionParametersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the multi-region parameter group to return details for.
    member multi_region_parameter_group_name : ::String, "MultiRegionParameterGroupName", required: true

    # The parameter types to return. Valid values: user | system |
    # engine-default
    member source : ::String, "Source"

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMultiRegionParametersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional token to include in the response. If this token is
    # provided, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    # A list of parameters specific to a particular multi-region parameter
    # group. Each element in the list contains detailed information about
    # one parameter.
    member multi_region_parameters : ::Array(AWS::MemoryDB::MultiRegionParameter), "MultiRegionParameters"

    define_shape_methods
  end

  class DescribeParameterGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of a specific parameter group to return details for.
    member parameter_group_name : ::String, "ParameterGroupName"

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeParameterGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # A list of parameter groups. Each element in the list contains detailed
    # information about one parameter group.
    member parameter_groups : ::Array(AWS::MemoryDB::ParameterGroup), "ParameterGroups"

    define_shape_methods
  end

  class DescribeParametersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # he name of a specific parameter group to return details for.
    member parameter_group_name : ::String, "ParameterGroupName", required: true

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeParametersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # A list of parameters specific to a particular parameter group. Each
    # element in the list contains detailed information about one parameter.
    member parameters : ::Array(AWS::MemoryDB::Parameter), "Parameters"

    define_shape_methods
  end

  class DescribeReservedNodesOfferingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The offering identifier filter value. Use this parameter to show only
    # the available offering that matches the specified reservation
    # identifier.
    member reserved_nodes_offering_id : ::String, "ReservedNodesOfferingId"

    # The node type for the reserved nodes. For more information, see
    # [Supported node
    # types](https://docs.aws.amazon.com/memorydb/latest/devguide/nodes.reserved.html#reserved-nodes-supported).
    member node_type : ::String, "NodeType"

    # Duration filter value, specified in years or seconds. Use this
    # parameter to show only reservations for a given duration.
    member duration : ::String, "Duration"

    # The offering type filter value. Use this parameter to show only the
    # available offerings matching the specified offering type. Valid
    # values: "All Upfront"|"Partial Upfront"| "No Upfront"
    member offering_type : ::String, "OfferingType"

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxRecords value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by MaxRecords.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeReservedNodesOfferingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by MaxRecords.
    member next_token : ::String, "NextToken"

    # Lists available reserved node offerings.
    member reserved_nodes_offerings : ::Array(AWS::MemoryDB::ReservedNodesOffering), "ReservedNodesOfferings"

    define_shape_methods
  end

  class DescribeReservedNodesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The reserved node identifier filter value. Use this parameter to show
    # only the reservation that matches the specified reservation ID.
    member reservation_id : ::String, "ReservationId"

    # The offering identifier filter value. Use this parameter to show only
    # purchased reservations matching the specified offering identifier.
    member reserved_nodes_offering_id : ::String, "ReservedNodesOfferingId"

    # The node type filter value. Use this parameter to show only those
    # reservations matching the specified node type. For more information,
    # see [Supported node
    # types](https://docs.aws.amazon.com/memorydb/latest/devguide/nodes.reserved.html#reserved-nodes-supported).
    member node_type : ::String, "NodeType"

    # The duration filter value, specified in years or seconds. Use this
    # parameter to show only reservations for this duration.
    member duration : ::String, "Duration"

    # The offering type filter value. Use this parameter to show only the
    # available offerings matching the specified offering type. Valid
    # values: "All Upfront"|"Partial Upfront"| "No Upfront"
    member offering_type : ::String, "OfferingType"

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxRecords value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by MaxRecords.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeReservedNodesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by MaxRecords.
    member next_token : ::String, "NextToken"

    # Returns information about reserved nodes for this account, or about a
    # specified reserved node.
    member reserved_nodes : ::Array(AWS::MemoryDB::ReservedNode), "ReservedNodes"

    define_shape_methods
  end

  class DescribeServiceUpdatesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of the service update to describe.
    member service_update_name : ::String, "ServiceUpdateName"

    # The list of cluster names to identify service updates to apply.
    member cluster_names : ::Array(::String), "ClusterNames"

    # The status(es) of the service updates to filter on.
    member status : ::Array((AWS::MemoryDB::ServiceUpdateStatus | ::String)), "Status", converter: ::JSON::ArrayConverter(AWS::MemoryDB::Converters::ServiceUpdateStatus)

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeServiceUpdatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # A list of service updates
    member service_updates : ::Array(AWS::MemoryDB::ServiceUpdate), "ServiceUpdates"

    define_shape_methods
  end

  class DescribeSnapshotsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A user-supplied cluster identifier. If this parameter is specified,
    # only snapshots associated with that specific cluster are described.
    member cluster_name : ::String, "ClusterName"

    # A user-supplied name of the snapshot. If this parameter is specified,
    # only this named snapshot is described.
    member snapshot_name : ::String, "SnapshotName"

    # If set to system, the output shows snapshots that were automatically
    # created by MemoryDB. If set to user the output shows snapshots that
    # were manually created. If omitted, the output shows both automatically
    # and manually created snapshots.
    member source : ::String, "Source"

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # A Boolean value which if true, the shard configuration is included in
    # the snapshot description.
    member show_detail : ::Bool, "ShowDetail"

    define_shape_methods
  end

  class DescribeSnapshotsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # A list of snapshots. Each item in the list contains detailed
    # information about one snapshot.
    member snapshots : ::Array(AWS::MemoryDB::Snapshot), "Snapshots"

    define_shape_methods
  end

  class DescribeSubnetGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the subnet group to return details for.
    member subnet_group_name : ::String, "SubnetGroupName"

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSubnetGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # A list of subnet groups. Each element in the list contains detailed
    # information about one group.
    member subnet_groups : ::Array(AWS::MemoryDB::SubnetGroup), "SubnetGroups"

    define_shape_methods
  end

  class DescribeUsersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the user.
    member user_name : ::String, "UserName"

    # Filter to determine the list of users to return.
    member filters : ::Array(AWS::MemoryDB::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeUsersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of users.
    member users : ::Array(AWS::MemoryDB::User), "Users"

    # An optional argument to pass in case the total number of records
    # exceeds the value of MaxResults. If nextToken is returned, there are
    # more results available. The value of nextToken is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct DuplicateUserNameFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A user with the specified name already exists.
  class DuplicateUserNameFault < ServiceError
    cbor_error DuplicateUserNameFaultPayload, message: message
  end

  # Represents the information required for client programs to connect to
  # the cluster and its nodes.
  class Endpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The DNS hostname of the node.
    member address : ::String, "Address"

    # The port number that the engine is listening on.
    member port : ::Int32, "Port", default: 0

    define_shape_methods
  end

  # Provides details of the Redis OSS engine version
  class EngineVersionInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the engine for which version information is provided.
    member engine : ::String, "Engine"

    # The engine version
    member engine_version : ::String, "EngineVersion"

    # The patched engine version
    member engine_patch_version : ::String, "EnginePatchVersion"

    # Specifies the name of the parameter group family to which the engine
    # default parameters apply.
    member parameter_group_family : ::String, "ParameterGroupFamily"

    define_shape_methods
  end

  # Represents a single occurrence of something interesting within the
  # system. Some examples of events are creating a cluster or adding or
  # removing a node.
  class Event
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name for the source of the event. For example, if the event
    # occurred at the cluster level, the identifier would be the name of the
    # cluster.
    member source_name : ::String, "SourceName"

    # Specifies the origin of this event - a cluster, a parameter group, a
    # security group, etc.
    member source_type : (AWS::MemoryDB::SourceType | ::String), "SourceType", converter: AWS::MemoryDB::Converters::SourceType

    # The text of the event.
    member message : ::String, "Message"

    # The date and time when the event occurred.
    member date : ::Time, "Date", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class FailoverShardRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The cluster being failed over.
    member cluster_name : ::String, "ClusterName", required: true

    # **Required.**
    # The name of the shard.
    member shard_name : ::String, "ShardName", required: true

    define_shape_methods
  end

  class FailoverShardResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The cluster being failed over.
    member cluster : AWS::MemoryDB::Cluster, "Cluster"

    define_shape_methods
  end

  # Used to streamline results of a search based on the property being
  # filtered.
  class Filter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The property being filtered. For example, UserName.
    member name : ::String, "Name", required: true

    # **Required.**
    # The property values to filter on. For example, "user-123".
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MemoryDB::InputAuthenticationType, InputAuthenticationType,
    {Password, "password", ""},
    {Iam, "iam", ""},
  )

  struct InsufficientClusterCapacityFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The cluster does not have sufficient capacity to perform the requested
  # operation.
  class InsufficientClusterCapacityFault < ServiceError
    cbor_error InsufficientClusterCapacityFaultPayload, message: message
  end

  struct InvalidACLStateFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The ACL is not in a valid state for the requested operation.
  class InvalidACLStateFault < ServiceError
    cbor_error InvalidACLStateFaultPayload, message: message
  end

  struct InvalidARNFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified Amazon Resource Name (ARN) is not valid.
  class InvalidARNFault < ServiceError
    cbor_error InvalidARNFaultPayload, message: message
  end

  struct InvalidClusterStateFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The cluster is not in a valid state for the requested operation.
  class InvalidClusterStateFault < ServiceError
    cbor_error InvalidClusterStateFaultPayload, message: message
  end

  struct InvalidCredentialsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided credentials are not valid.
  class InvalidCredentialsException < ServiceError
    cbor_error InvalidCredentialsExceptionPayload, message: message
  end

  struct InvalidKMSKeyFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified KMS key is not valid or accessible.
  class InvalidKMSKeyFault < ServiceError
    cbor_error InvalidKMSKeyFaultPayload, message: message
  end

  struct InvalidMultiRegionClusterStateFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation cannot be performed on the multi-Region cluster
  # in its current state.
  class InvalidMultiRegionClusterStateFault < ServiceError
    cbor_error InvalidMultiRegionClusterStateFaultPayload, message: message
  end

  struct InvalidNodeStateFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The node is not in a valid state for the requested operation.
  class InvalidNodeStateFault < ServiceError
    cbor_error InvalidNodeStateFaultPayload, message: message
  end

  struct InvalidParameterCombinationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified parameter combination is not valid.
  class InvalidParameterCombinationException < ServiceError
    cbor_error InvalidParameterCombinationExceptionPayload, message: message
  end

  struct InvalidParameterGroupStateFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The parameter group is not in a valid state for the requested operation.
  class InvalidParameterGroupStateFault < ServiceError
    cbor_error InvalidParameterGroupStateFaultPayload, message: message
  end

  struct InvalidParameterValueExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified parameter value is not valid.
  class InvalidParameterValueException < ServiceError
    cbor_error InvalidParameterValueExceptionPayload, message: message
  end

  struct InvalidSnapshotStateFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The snapshot is not in a valid state for the requested operation.
  class InvalidSnapshotStateFault < ServiceError
    cbor_error InvalidSnapshotStateFaultPayload, message: message
  end

  struct InvalidSubnetPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified subnet is not valid.
  class InvalidSubnet < ServiceError
    cbor_error InvalidSubnetPayload, message: message
  end

  struct InvalidUserStateFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The user is not in a valid state for the requested operation.
  class InvalidUserStateFault < ServiceError
    cbor_error InvalidUserStateFaultPayload, message: message
  end

  struct InvalidVPCNetworkStateFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The VPC network is not in a valid state for the requested operation.
  class InvalidVPCNetworkStateFault < ServiceError
    cbor_error InvalidVPCNetworkStateFaultPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::MemoryDB::IpDiscovery, IpDiscovery,
    {Ipv4, "ipv4", ""},
    {Ipv6, "ipv6", ""},
  )

  class ListAllowedMultiRegionClusterUpdatesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the multi-Region cluster.
    member multi_region_cluster_name : ::String, "MultiRegionClusterName", required: true

    define_shape_methods
  end

  class ListAllowedMultiRegionClusterUpdatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The node types that the cluster can be scaled up to.
    member scale_up_node_types : ::Array(::String), "ScaleUpNodeTypes"

    # The node types that the cluster can be scaled down to.
    member scale_down_node_types : ::Array(::String), "ScaleDownNodeTypes"

    define_shape_methods
  end

  class ListAllowedNodeTypeUpdatesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the cluster you want to scale. MemoryDB uses the cluster
    # name to identify the current node type being used by this cluster, and
    # from that to create a list of node types you can scale up to.
    member cluster_name : ::String, "ClusterName", required: true

    define_shape_methods
  end

  class ListAllowedNodeTypeUpdatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list node types which you can use to scale up your cluster.
    member scale_up_node_types : ::Array(::String), "ScaleUpNodeTypes"

    # A list node types which you can use to scale down your cluster.
    member scale_down_node_types : ::Array(::String), "ScaleDownNodeTypes"

    define_shape_methods
  end

  class ListTagsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which you want the
    # list of tags.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of tags as key-value pairs.
    member tag_list : ::Array(AWS::MemoryDB::Tag), "TagList"

    define_shape_methods
  end

  # Represents a multi-Region cluster.
  class MultiRegionCluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the multi-Region cluster.
    member multi_region_cluster_name : ::String, "MultiRegionClusterName"

    # The description of the multi-Region cluster.
    member description : ::String, "Description"

    # The current status of the multi-Region cluster.
    member status : ::String, "Status"

    # The node type used by the multi-Region cluster.
    member node_type : ::String, "NodeType"

    # The name of the engine used by the multi-Region cluster.
    member engine : ::String, "Engine"

    # The version of the engine used by the multi-Region cluster.
    member engine_version : ::String, "EngineVersion"

    # The number of shards in the multi-Region cluster.
    member number_of_shards : ::Int32, "NumberOfShards"

    # The clusters in this multi-Region cluster.
    member clusters : ::Array(AWS::MemoryDB::RegionalCluster), "Clusters"

    # The name of the multi-Region parameter group associated with the
    # cluster.
    member multi_region_parameter_group_name : ::String, "MultiRegionParameterGroupName"

    # Indiciates if the multi-Region cluster is TLS enabled.
    member tls_enabled : ::Bool, "TLSEnabled"

    # The Amazon Resource Name (ARN) of the multi-Region cluster.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  struct MultiRegionClusterAlreadyExistsFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A multi-Region cluster with the specified name already exists.
  class MultiRegionClusterAlreadyExistsFault < ServiceError
    cbor_error MultiRegionClusterAlreadyExistsFaultPayload, message: message
  end

  struct MultiRegionClusterNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified multi-Region cluster does not exist.
  class MultiRegionClusterNotFoundFault < ServiceError
    cbor_error MultiRegionClusterNotFoundFaultPayload, message: message
  end

  # Describes an individual setting that controls some aspect of MemoryDB
  # behavior across multiple regions.
  class MultiRegionParameter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the parameter.
    member name : ::String, "Name"

    # The value of the parameter.
    member value : ::String, "Value"

    # A description of the parameter.
    member description : ::String, "Description"

    # Indicates the source of the parameter value. Valid values: user |
    # system | engine-default
    member source : ::String, "Source"

    # The valid data type for the parameter.
    member data_type : ::String, "DataType"

    # The valid range of values for the parameter.
    member allowed_values : ::String, "AllowedValues"

    # The earliest engine version to which the parameter can apply.
    member minimum_engine_version : ::String, "MinimumEngineVersion"

    define_shape_methods
  end

  # Represents the output of a CreateMultiRegionParameterGroup operation. A
  # multi-region parameter group represents a collection of parameters that
  # can be applied to clusters across multiple regions.
  class MultiRegionParameterGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the multi-region parameter group.
    member name : ::String, "Name"

    # The name of the parameter group family that this multi-region
    # parameter group is compatible with.
    member family : ::String, "Family"

    # A description of the multi-region parameter group.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of the multi-region parameter group.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  struct MultiRegionParameterGroupNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified multi-Region parameter group does not exist.
  class MultiRegionParameterGroupNotFoundFault < ServiceError
    cbor_error MultiRegionParameterGroupNotFoundFaultPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::MemoryDB::NetworkType, NetworkType,
    {Ipv4, "ipv4", ""},
    {Ipv6, "ipv6", ""},
    {DualStack, "dual_stack", ""},
  )

  struct NoOperationFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation would result in no changes.
  class NoOperationFault < ServiceError
    cbor_error NoOperationFaultPayload, message: message
  end

  # Represents an individual node within a cluster. Each node runs its own
  # instance of the cluster's protocol-compliant caching software.
  class Node
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The node identifier. A node name is a numeric identifier (0001, 0002,
    # etc.). The combination of cluster name, shard name and node name
    # uniquely identifies every node used in a customer's Amazon account.
    member name : ::String, "Name"

    # The status of the service update on the node
    member status : ::String, "Status"

    # The Availability Zone in which the node resides
    member availability_zone : ::String, "AvailabilityZone"

    # The date and time when the node was created.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The hostname for connecting to this node.
    member endpoint : AWS::MemoryDB::Endpoint, "Endpoint"

    define_shape_methods
  end

  struct NodeQuotaForClusterExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the maximum
  # number of nodes allowed for this cluster.
  class NodeQuotaForClusterExceededFault < ServiceError
    cbor_error NodeQuotaForClusterExceededFaultPayload, message: message
  end

  struct NodeQuotaForCustomerExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the maximum
  # number of nodes allowed for this customer.
  class NodeQuotaForCustomerExceededFault < ServiceError
    cbor_error NodeQuotaForCustomerExceededFaultPayload, message: message
  end

  # Describes an individual setting that controls some aspect of MemoryDB
  # behavior.
  class Parameter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the parameter
    member name : ::String, "Name"

    # The value of the parameter
    member value : ::String, "Value"

    # A description of the parameter
    member description : ::String, "Description"

    # The parameter's data type
    member data_type : ::String, "DataType"

    # The valid range of values for the parameter.
    member allowed_values : ::String, "AllowedValues"

    # The earliest engine version to which the parameter can apply.
    member minimum_engine_version : ::String, "MinimumEngineVersion"

    define_shape_methods
  end

  # Represents the output of a CreateParameterGroup operation. A parameter
  # group represents a combination of specific values for the parameters
  # that are passed to the engine software during startup.
  class ParameterGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the parameter group
    member name : ::String, "Name"

    # The name of the parameter group family that this parameter group is
    # compatible with.
    member family : ::String, "Family"

    # A description of the parameter group
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of the parameter group
    member arn : ::String, "ARN"

    define_shape_methods
  end

  struct ParameterGroupAlreadyExistsFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A parameter group with the specified name already exists.
  class ParameterGroupAlreadyExistsFault < ServiceError
    cbor_error ParameterGroupAlreadyExistsFaultPayload, message: message
  end

  struct ParameterGroupNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified parameter group does not exist.
  class ParameterGroupNotFoundFault < ServiceError
    cbor_error ParameterGroupNotFoundFaultPayload, message: message
  end

  struct ParameterGroupQuotaExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the maximum
  # number of parameter groups allowed.
  class ParameterGroupQuotaExceededFault < ServiceError
    cbor_error ParameterGroupQuotaExceededFaultPayload, message: message
  end

  # Describes a name-value pair that is used to update the value of a
  # parameter.
  class ParameterNameValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the parameter
    member parameter_name : ::String, "ParameterName"

    # The value of the parameter
    member parameter_value : ::String, "ParameterValue"

    define_shape_methods
  end

  # Update action that has yet to be processed for the corresponding
  # apply/stop request
  class PendingModifiedServiceUpdate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of the service update
    member service_update_name : ::String, "ServiceUpdateName"

    # The status of the service update
    member status : (AWS::MemoryDB::ServiceUpdateStatus | ::String), "Status", converter: AWS::MemoryDB::Converters::ServiceUpdateStatus

    define_shape_methods
  end

  class PurchaseReservedNodesOfferingRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the reserved node offering to purchase.
    member reserved_nodes_offering_id : ::String, "ReservedNodesOfferingId", required: true

    # A customer-specified identifier to track this reservation.
    member reservation_id : ::String, "ReservationId"

    # The number of node instances to reserve.
    member node_count : ::Int32, "NodeCount"

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::MemoryDB::Tag), "Tags"

    define_shape_methods
  end

  class PurchaseReservedNodesOfferingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Represents the output of a `PurchaseReservedNodesOffering` operation.
    member reserved_node : AWS::MemoryDB::ReservedNode, "ReservedNode"

    define_shape_methods
  end

  # The recurring charge to run this reserved node.
  class RecurringCharge
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The amount of the recurring charge to run this reserved node.
    member recurring_charge_amount : ::Float64, "RecurringChargeAmount", default: 0.0, converter: AWS::JSON::Float64Converter

    # The frequency of the recurring price charged to run this reserved
    # node.
    member recurring_charge_frequency : ::String, "RecurringChargeFrequency"

    define_shape_methods
  end

  # Represents a Regional cluster
  class RegionalCluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Regional cluster
    member cluster_name : ::String, "ClusterName"

    # The Region the current Regional cluster is assigned to.
    member region : ::String, "Region"

    # The status of the Regional cluster.
    member status : ::String, "Status"

    # The Amazon Resource Name (ARN) the Regional cluster
    member arn : ::String, "ARN"

    define_shape_methods
  end

  # A request to configure the number of replicas in a shard
  class ReplicaConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of replicas to scale up or down to
    member replica_count : ::Int32, "ReplicaCount", default: 0

    define_shape_methods
  end

  # Represents the output of a `PurchaseReservedNodesOffering` operation.
  class ReservedNode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A customer-specified identifier to track this reservation.
    member reservation_id : ::String, "ReservationId"

    # The ID of the reserved node offering to purchase.
    member reserved_nodes_offering_id : ::String, "ReservedNodesOfferingId"

    # The node type for the reserved nodes.
    member node_type : ::String, "NodeType"

    # The time the reservation started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The duration of the reservation in seconds.
    member duration : ::Int32, "Duration", default: 0

    # The fixed price charged for this reserved node.
    member fixed_price : ::Float64, "FixedPrice", default: 0.0, converter: AWS::JSON::Float64Converter

    # The number of nodes that have been reserved.
    member node_count : ::Int32, "NodeCount", default: 0

    # The offering type of this reserved node.
    member offering_type : ::String, "OfferingType"

    # The state of the reserved node.
    member state : ::String, "State"

    # The recurring price charged to run this reserved node.
    member recurring_charges : ::Array(AWS::MemoryDB::RecurringCharge), "RecurringCharges"

    # The Amazon Resource Name (ARN) of the reserved node.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  struct ReservedNodeAlreadyExistsFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # You already have a reservation with the given identifier.
  class ReservedNodeAlreadyExistsFault < ServiceError
    cbor_error ReservedNodeAlreadyExistsFaultPayload, message: message
  end

  struct ReservedNodeNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested node does not exist.
  class ReservedNodeNotFoundFault < ServiceError
    cbor_error ReservedNodeNotFoundFaultPayload, message: message
  end

  struct ReservedNodeQuotaExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the user's node
  # quota.
  class ReservedNodeQuotaExceededFault < ServiceError
    cbor_error ReservedNodeQuotaExceededFaultPayload, message: message
  end

  # The offering type of this node.
  class ReservedNodesOffering
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The offering identifier.
    member reserved_nodes_offering_id : ::String, "ReservedNodesOfferingId"

    # The node type for the reserved nodes. For more information, see
    # [Supported node
    # types](https://docs.aws.amazon.com/memorydb/latest/devguide/nodes.reserved.html#reserved-nodes-supported).
    member node_type : ::String, "NodeType"

    # The duration of the reservation in seconds.
    member duration : ::Int32, "Duration", default: 0

    # The fixed price charged for this reserved node.
    member fixed_price : ::Float64, "FixedPrice", default: 0.0, converter: AWS::JSON::Float64Converter

    # The offering type of this reserved node.
    member offering_type : ::String, "OfferingType"

    # The recurring price charged to run this reserved node.
    member recurring_charges : ::Array(AWS::MemoryDB::RecurringCharge), "RecurringCharges"

    define_shape_methods
  end

  struct ReservedNodesOfferingNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested node offering does not exist.
  class ReservedNodesOfferingNotFoundFault < ServiceError
    cbor_error ReservedNodesOfferingNotFoundFaultPayload, message: message
  end

  class ResetParameterGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the parameter group to reset.
    member parameter_group_name : ::String, "ParameterGroupName", required: true

    # If true, all parameters in the parameter group are reset to their
    # default values. If false, only the parameters listed by ParameterNames
    # are reset to their default values.
    member all_parameters : ::Bool, "AllParameters"

    # An array of parameter names to reset to their default values. If
    # AllParameters is true, do not use ParameterNames. If AllParameters is
    # false, you must specify the name of at least one parameter to reset.
    member parameter_names : ::Array(::String), "ParameterNames"

    define_shape_methods
  end

  class ResetParameterGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The parameter group being reset.
    member parameter_group : AWS::MemoryDB::ParameterGroup, "ParameterGroup"

    define_shape_methods
  end

  # The status of the online resharding
  class ReshardingStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the online resharding slot migration
    member slot_migration : AWS::MemoryDB::SlotMigration, "SlotMigration"

    define_shape_methods
  end

  # Represents a single security group and its status.
  class SecurityGroupMembership
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the security group.
    member security_group_id : ::String, "SecurityGroupId"

    # The status of the security group membership. The status changes
    # whenever a security group is modified, or when the security groups
    # assigned to a cluster are modified.
    member status : ::String, "Status"

    define_shape_methods
  end

  struct ServiceLinkedRoleNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The required service-linked role was not found.
  class ServiceLinkedRoleNotFoundFault < ServiceError
    cbor_error ServiceLinkedRoleNotFoundFaultPayload, message: message
  end

  # An update that you can apply to your MemoryDB clusters.
  class ServiceUpdate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the cluster to which the service update applies
    member cluster_name : ::String, "ClusterName"

    # The unique ID of the service update
    member service_update_name : ::String, "ServiceUpdateName"

    # The date when the service update is initially available
    member release_date : ::Time, "ReleaseDate", converter: AWS::JSON::EpochSecondsConverter

    # Provides details of the service update
    member description : ::String, "Description"

    # The status of the service update
    member status : (AWS::MemoryDB::ServiceUpdateStatus | ::String), "Status", converter: AWS::MemoryDB::Converters::ServiceUpdateStatus

    # Reflects the nature of the service update
    member type_ : (AWS::MemoryDB::ServiceUpdateType | ::String), "Type", converter: AWS::MemoryDB::Converters::ServiceUpdateType

    # The name of the engine for which a service update is available.
    member engine : ::String, "Engine"

    # A list of nodes updated by the service update
    member nodes_updated : ::String, "NodesUpdated"

    # The date at which the service update will be automatically applied
    member auto_update_start_date : ::Time, "AutoUpdateStartDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ServiceUpdateNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified service update does not exist.
  class ServiceUpdateNotFoundFault < ServiceError
    cbor_error ServiceUpdateNotFoundFaultPayload, message: message
  end

  # A request to apply a service update
  class ServiceUpdateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of the service update
    member service_update_name_to_apply : ::String, "ServiceUpdateNameToApply"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MemoryDB::ServiceUpdateStatus, ServiceUpdateStatus,
    {NotApplied, "available", ""},
    {InProgress, "in-progress", ""},
    {Complete, "complete", ""},
    {Scheduled, "scheduled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MemoryDB::ServiceUpdateType, ServiceUpdateType,
    {SecurityUpdate, "security-update", ""},
  )

  # Represents a collection of nodes in a cluster. One node in the node
  # group is the read/write primary node. All the other nodes are read-only
  # Replica nodes.
  class Shard
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the shard
    member name : ::String, "Name"

    # The current state of this replication group - creating, available,
    # modifying, deleting.
    member status : ::String, "Status"

    # The keyspace for this shard.
    member slots : ::String, "Slots"

    # A list containing information about individual nodes within the shard
    member nodes : ::Array(AWS::MemoryDB::Node), "Nodes"

    # The number of nodes in the shard
    member number_of_nodes : ::Int32, "NumberOfNodes"

    define_shape_methods
  end

  # Shard configuration options. Each shard configuration has the following:
  # Slots and ReplicaCount.
  class ShardConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A string that specifies the keyspace for a particular node group.
    # Keyspaces range from 0 to 16,383. The string is in the format
    # startkey-endkey.
    member slots : ::String, "Slots"

    # The number of read replica nodes in this shard.
    member replica_count : ::Int32, "ReplicaCount"

    define_shape_methods
  end

  # A request to configure the sharding properties of a cluster
  class ShardConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of shards in the cluster
    member shard_count : ::Int32, "ShardCount", default: 0

    define_shape_methods
  end

  # Provides details of a shard in a snapshot
  class ShardDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the shard
    member name : ::String, "Name"

    # The configuration details of the shard
    member configuration : AWS::MemoryDB::ShardConfiguration, "Configuration"

    # The size of the shard's snapshot
    member size : ::String, "Size"

    # The date and time that the shard's snapshot was created
    member snapshot_creation_time : ::Time, "SnapshotCreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ShardNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified shard does not exist.
  class ShardNotFoundFault < ServiceError
    cbor_error ShardNotFoundFaultPayload, message: message
  end

  struct ShardsPerClusterQuotaExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the maximum
  # number of shards allowed per cluster.
  class ShardsPerClusterQuotaExceededFault < ServiceError
    cbor_error ShardsPerClusterQuotaExceededFaultPayload, message: message
  end

  # Represents the progress of an online resharding operation.
  class SlotMigration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The percentage of the slot migration that is complete.
    member progress_percentage : ::Float64, "ProgressPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Represents a copy of an entire cluster as of the time when the snapshot
  # was taken.
  class Snapshot
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the snapshot
    member name : ::String, "Name"

    # The status of the snapshot. Valid values: creating | available |
    # restoring | copying | deleting.
    member status : ::String, "Status"

    # Indicates whether the snapshot is from an automatic backup (automated)
    # or was created manually (manual).
    member source : ::String, "Source"

    # The ID of the KMS key used to encrypt the snapshot.
    member kms_key_id : ::String, "KmsKeyId"

    # The ARN (Amazon Resource Name) of the snapshot.
    member arn : ::String, "ARN"

    # The configuration of the cluster from which the snapshot was taken
    member cluster_configuration : AWS::MemoryDB::ClusterConfiguration, "ClusterConfiguration"

    # Enables data tiering. Data tiering is only supported for clusters
    # using the r6gd node type. This parameter must be set when using r6gd
    # nodes. For more information, see [Data
    # tiering](https://docs.aws.amazon.com/memorydb/latest/devguide/data-tiering.html).
    member data_tiering : (AWS::MemoryDB::DataTieringStatus | ::String), "DataTiering", converter: AWS::MemoryDB::Converters::DataTieringStatus

    define_shape_methods
  end

  struct SnapshotAlreadyExistsFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A snapshot with the specified name already exists.
  class SnapshotAlreadyExistsFault < ServiceError
    cbor_error SnapshotAlreadyExistsFaultPayload, message: message
  end

  struct SnapshotNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified snapshot does not exist.
  class SnapshotNotFoundFault < ServiceError
    cbor_error SnapshotNotFoundFaultPayload, message: message
  end

  struct SnapshotQuotaExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the maximum
  # number of snapshots allowed.
  class SnapshotQuotaExceededFault < ServiceError
    cbor_error SnapshotQuotaExceededFaultPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::MemoryDB::SourceType, SourceType,
    {Node, "node", ""},
    {ParameterGroup, "parameter-group", ""},
    {SubnetGroup, "subnet-group", ""},
    {Cluster, "cluster", ""},
    {User, "user", ""},
    {Acl, "acl", ""},
  )

  # Represents the subnet associated with a cluster. This parameter refers
  # to subnets defined in Amazon Virtual Private Cloud (Amazon VPC) and used
  # with MemoryDB.
  class Subnet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the subnet.
    member identifier : ::String, "Identifier"

    # The Availability Zone where the subnet resides
    member availability_zone : AWS::MemoryDB::AvailabilityZone, "AvailabilityZone"

    # The network types supported by this subnet. Returns an array of
    # strings that can include 'ipv4', 'ipv6', or both, indicating whether
    # the subnet supports IPv4 only, IPv6 only, or dual-stack deployments.
    member supported_network_types : ::Array((AWS::MemoryDB::NetworkType | ::String)), "SupportedNetworkTypes", converter: ::JSON::ArrayConverter(AWS::MemoryDB::Converters::NetworkType)

    define_shape_methods
  end

  # Represents the output of one of the following operations:
  #
  # - CreateSubnetGroup
  # - UpdateSubnetGroup
  #
  # A subnet group is a collection of subnets (typically private) that you
  # can designate for your clusters running in an Amazon Virtual Private
  # Cloud (VPC) environment.
  class SubnetGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the subnet group
    member name : ::String, "Name"

    # A description of the subnet group
    member description : ::String, "Description"

    # The Amazon Virtual Private Cloud identifier (VPC ID) of the subnet
    # group.
    member vpc_id : ::String, "VpcId"

    # A list of subnets associated with the subnet group.
    member subnets : ::Array(AWS::MemoryDB::Subnet), "Subnets"

    # The ARN (Amazon Resource Name) of the subnet group.
    member arn : ::String, "ARN"

    # The network types supported by this subnet group. Returns an array of
    # strings that can include 'ipv4', 'ipv6', or both, indicating the IP
    # address types that can be used for clusters deployed in this subnet
    # group.
    member supported_network_types : ::Array((AWS::MemoryDB::NetworkType | ::String)), "SupportedNetworkTypes", converter: ::JSON::ArrayConverter(AWS::MemoryDB::Converters::NetworkType)

    define_shape_methods
  end

  struct SubnetGroupAlreadyExistsFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A subnet group with the specified name already exists.
  class SubnetGroupAlreadyExistsFault < ServiceError
    cbor_error SubnetGroupAlreadyExistsFaultPayload, message: message
  end

  struct SubnetGroupInUseFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The subnet group is currently in use and cannot be deleted.
  class SubnetGroupInUseFault < ServiceError
    cbor_error SubnetGroupInUseFaultPayload, message: message
  end

  struct SubnetGroupNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified subnet group does not exist.
  class SubnetGroupNotFoundFault < ServiceError
    cbor_error SubnetGroupNotFoundFaultPayload, message: message
  end

  struct SubnetGroupQuotaExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the maximum
  # number of subnet groups allowed.
  class SubnetGroupQuotaExceededFault < ServiceError
    cbor_error SubnetGroupQuotaExceededFaultPayload, message: message
  end

  struct SubnetInUsePayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The subnet is currently in use and cannot be deleted.
  class SubnetInUse < ServiceError
    cbor_error SubnetInUsePayload, message: message
  end

  struct SubnetNotAllowedFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified subnet is not allowed for this operation.
  class SubnetNotAllowedFault < ServiceError
    cbor_error SubnetNotAllowedFaultPayload, message: message
  end

  struct SubnetQuotaExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the maximum
  # number of subnets allowed.
  class SubnetQuotaExceededFault < ServiceError
    cbor_error SubnetQuotaExceededFaultPayload, message: message
  end

  # A tag that can be added to an MemoryDB resource. Tags are composed of a
  # Key/Value pair. You can use tags to categorize and track all your
  # MemoryDB resources. When you add or remove tags on clusters, those
  # actions will be replicated to all nodes in the cluster. A tag with a
  # null Value is permitted. For more information, see [Tagging your
  # MemoryDB
  # resources](https://docs.aws.amazon.com/MemoryDB/latest/devguide/tagging-resources.html)
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The key for the tag. May not be null.
    member key : ::String, "Key"

    # The tag's value. May be null.
    member value : ::String, "Value"

    define_shape_methods
  end

  struct TagNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified tag does not exist.
  class TagNotFoundFault < ServiceError
    cbor_error TagNotFoundFaultPayload, message: message
  end

  struct TagQuotaPerResourceExceededPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the maximum
  # number of tags allowed per resource.
  class TagQuotaPerResourceExceeded < ServiceError
    cbor_error TagQuotaPerResourceExceededPayload, message: message
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which the tags are
    # to be added.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::MemoryDB::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of tags as key-value pairs.
    member tag_list : ::Array(AWS::MemoryDB::Tag), "TagList"

    define_shape_methods
  end

  struct TestFailoverNotAvailableFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Test failover is not available for this cluster configuration.
  class TestFailoverNotAvailableFault < ServiceError
    cbor_error TestFailoverNotAvailableFaultPayload, message: message
  end

  # A cluster whose updates have failed
  class UnprocessedCluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the cluster
    member cluster_name : ::String, "ClusterName"

    # The error type associated with the update failure
    member error_type : ::String, "ErrorType"

    # The error message associated with the update failure
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which the tags are
    # to be removed.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The list of keys of the tags that are to be removed.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of tags removed.
    member tag_list : ::Array(AWS::MemoryDB::Tag), "TagList"

    define_shape_methods
  end

  class UpdateACLRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Access Control List.
    member acl_name : ::String, "ACLName", required: true

    # The list of users to add to the Access Control List.
    member user_names_to_add : ::Array(::String), "UserNamesToAdd"

    # The list of users to remove from the Access Control List.
    member user_names_to_remove : ::Array(::String), "UserNamesToRemove"

    define_shape_methods
  end

  class UpdateACLResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The updated Access Control List.
    member acl : AWS::MemoryDB::ACL, "ACL"

    define_shape_methods
  end

  class UpdateClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the cluster to update.
    member cluster_name : ::String, "ClusterName", required: true

    # The description of the cluster to update.
    member description : ::String, "Description"

    # The SecurityGroupIds to update.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # Specifies the weekly time range during which maintenance on the
    # cluster is performed. It is specified as a range in the format
    # ddd:hh24:mi-ddd:hh24:mi (24H Clock UTC). The minimum maintenance
    # window is a 60 minute period.
    #
    # Valid values for `ddd` are:
    #
    # - `sun`
    # - `mon`
    # - `tue`
    # - `wed`
    # - `thu`
    # - `fri`
    # - `sat`
    #
    # Example: `sun:23:00-mon:01:30`
    member maintenance_window : ::String, "MaintenanceWindow"

    # The SNS topic ARN to update.
    member sns_topic_arn : ::String, "SnsTopicArn"

    # The status of the Amazon SNS notification topic. Notifications are
    # sent only if the status is active.
    member sns_topic_status : ::String, "SnsTopicStatus"

    # The name of the parameter group to update.
    member parameter_group_name : ::String, "ParameterGroupName"

    # The daily time range (in UTC) during which MemoryDB begins taking a
    # daily snapshot of your cluster.
    member snapshot_window : ::String, "SnapshotWindow"

    # The number of days for which MemoryDB retains automatic cluster
    # snapshots before deleting them. For example, if you set
    # SnapshotRetentionLimit to 5, a snapshot that was taken today is
    # retained for 5 days before being deleted.
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit"

    # A valid node type that you want to scale this cluster up or down to.
    member node_type : ::String, "NodeType"

    # The name of the engine to be used for the cluster.
    member engine : ::String, "Engine"

    # The upgraded version of the engine to be run on the nodes. You can
    # upgrade to a newer engine version, but you cannot downgrade to an
    # earlier engine version. If you want to use an earlier engine version,
    # you must delete the existing cluster and create it anew with the
    # earlier engine version.
    member engine_version : ::String, "EngineVersion"

    # The number of replicas that will reside in each shard.
    member replica_configuration : AWS::MemoryDB::ReplicaConfigurationRequest, "ReplicaConfiguration"

    # The number of shards in the cluster.
    member shard_configuration : AWS::MemoryDB::ShardConfigurationRequest, "ShardConfiguration"

    # The Access Control List that is associated with the cluster.
    member acl_name : ::String, "ACLName"

    # The mechanism for discovering IP addresses for the cluster discovery
    # protocol. Valid values are 'ipv4' or 'ipv6'. When set to 'ipv4',
    # cluster discovery functions such as cluster slots, cluster shards, and
    # cluster nodes will return IPv4 addresses for cluster nodes. When set
    # to 'ipv6', the cluster discovery functions return IPv6 addresses for
    # cluster nodes. The value must be compatible with the NetworkType
    # parameter. If not specified, the default is 'ipv4'.
    member ip_discovery : (AWS::MemoryDB::IpDiscovery | ::String), "IpDiscovery", converter: AWS::MemoryDB::Converters::IpDiscovery

    define_shape_methods
  end

  class UpdateClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The updated cluster.
    member cluster : AWS::MemoryDB::Cluster, "Cluster"

    define_shape_methods
  end

  class UpdateMultiRegionClusterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the multi-Region cluster to be updated.
    member multi_region_cluster_name : ::String, "MultiRegionClusterName", required: true

    # The new node type to be used for the multi-Region cluster.
    member node_type : ::String, "NodeType"

    # A new description for the multi-Region cluster.
    member description : ::String, "Description"

    # The new engine version to be used for the multi-Region cluster.
    member engine_version : ::String, "EngineVersion"

    member shard_configuration : AWS::MemoryDB::ShardConfigurationRequest, "ShardConfiguration"

    # The new multi-Region parameter group to be associated with the
    # cluster.
    member multi_region_parameter_group_name : ::String, "MultiRegionParameterGroupName"

    # The strategy to use for the update operation. Supported values are
    # "coordinated" or "uncoordinated".
    member update_strategy : (AWS::MemoryDB::UpdateStrategy | ::String), "UpdateStrategy", converter: AWS::MemoryDB::Converters::UpdateStrategy

    define_shape_methods
  end

  class UpdateMultiRegionClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of updating the multi-Region cluster.
    member multi_region_cluster : AWS::MemoryDB::MultiRegionCluster, "MultiRegionCluster"

    define_shape_methods
  end

  class UpdateParameterGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the parameter group to update.
    member parameter_group_name : ::String, "ParameterGroupName", required: true

    # **Required.**
    # An array of parameter names and values for the parameter update. You
    # must supply at least one parameter name and value; subsequent
    # arguments are optional. A maximum of 20 parameters may be updated per
    # request.
    member parameter_name_values : ::Array(AWS::MemoryDB::ParameterNameValue), "ParameterNameValues", required: true

    define_shape_methods
  end

  class UpdateParameterGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The updated parameter group
    member parameter_group : AWS::MemoryDB::ParameterGroup, "ParameterGroup"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MemoryDB::UpdateStrategy, UpdateStrategy,
    {Coordinated, "coordinated", ""},
    {Uncoordinated, "uncoordinated", ""},
  )

  class UpdateSubnetGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the subnet group
    member subnet_group_name : ::String, "SubnetGroupName", required: true

    # A description of the subnet group
    member description : ::String, "Description"

    # The EC2 subnet IDs for the subnet group.
    member subnet_ids : ::Array(::String), "SubnetIds"

    define_shape_methods
  end

  class UpdateSubnetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The updated subnet group
    member subnet_group : AWS::MemoryDB::SubnetGroup, "SubnetGroup"

    define_shape_methods
  end

  class UpdateUserRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the user
    member user_name : ::String, "UserName", required: true

    # Denotes the user's authentication properties, such as whether it
    # requires a password to authenticate.
    member authentication_mode : AWS::MemoryDB::AuthenticationMode, "AuthenticationMode"

    # Access permissions string used for this user.
    member access_string : ::String, "AccessString"

    define_shape_methods
  end

  class UpdateUserResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The updated user
    member user : AWS::MemoryDB::User, "User"

    define_shape_methods
  end

  # You create users and assign them specific permissions by using an access
  # string. You assign the users to Access Control Lists aligned with a
  # specific role (administrators, human resources) that are then deployed
  # to one or more MemoryDB clusters.
  class User
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the user
    member name : ::String, "Name"

    # Indicates the user status. Can be "active", "modifying" or "deleting".
    member status : ::String, "Status"

    # Access permissions string used for this user.
    member access_string : ::String, "AccessString"

    # The names of the Access Control Lists to which the user belongs
    member acl_names : ::Array(::String), "ACLNames"

    # The minimum engine version supported for the user
    member minimum_engine_version : ::String, "MinimumEngineVersion"

    # Denotes whether the user requires a password to authenticate.
    member authentication : AWS::MemoryDB::Authentication, "Authentication"

    # The Amazon Resource Name (ARN) of the user.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  struct UserAlreadyExistsFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A user with the specified name already exists.
  class UserAlreadyExistsFault < ServiceError
    cbor_error UserAlreadyExistsFaultPayload, message: message
  end

  struct UserNotFoundFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified user does not exist.
  class UserNotFoundFault < ServiceError
    cbor_error UserNotFoundFaultPayload, message: message
  end

  struct UserQuotaExceededFaultPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the maximum
  # number of users allowed.
  class UserQuotaExceededFault < ServiceError
    cbor_error UserQuotaExceededFaultPayload, message: message
  end
end
