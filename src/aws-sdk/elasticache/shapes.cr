require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ElastiCache
  # The customer has exceeded the allowed rate of API calls.
  class APICallRateForCustomerExceededFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::AZMode, AZMode,
    {SingleAz, "single-az", ""},
    {CrossAz, "cross-az", ""},
  )

  # Represents the input of an AddTagsToResource operation.
  class AddTagsToResourceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which the tags are
    # to be added, for example
    # `arn:aws:elasticache:us-west-2:0123456789:cluster:myCluster` or
    # `arn:aws:elasticache:us-west-2:0123456789:snapshot:mySnapshot`.
    # ElastiCache resources are *cluster* and *snapshot*.
    #
    # For more information about ARNs, see [Amazon Resource Names (ARNs) and
    # Amazon Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member resource_name : ::String, "ResourceName", required: true,
      query: {key: "ResourceName", kind: :scalar}

    # **Required.**
    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  # Represents the allowed node types you can use to modify your cluster or
  # replication group.
  class AllowedNodeTypeModificationsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A string list, each element of which specifies a cache node type which
    # you can use to scale your cluster or replication group.
    #
    # When scaling up a Valkey or Redis OSS cluster or replication group
    # using `ModifyCacheCluster` or `ModifyReplicationGroup`, use a value
    # from this list for the `CacheNodeType` parameter.
    member scale_up_modifications : ::Array(::String), "ScaleUpModifications",
      xml_read: {name: "ScaleUpModifications", kind: :list, elem: :read_text}

    # A string list, each element of which specifies a cache node type which
    # you can use to scale your cluster or replication group. When scaling
    # down a Valkey or Redis OSS cluster or replication group using
    # ModifyCacheCluster or ModifyReplicationGroup, use a value from this
    # list for the CacheNodeType parameter.
    member scale_down_modifications : ::Array(::String), "ScaleDownModifications",
      xml_read: {name: "ScaleDownModifications", kind: :list, elem: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::AuthTokenUpdateStatus, AuthTokenUpdateStatus,
    {Setting, "SETTING", ""},
    {Rotating, "ROTATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::AuthTokenUpdateStrategyType, AuthTokenUpdateStrategyType,
    {Set, "SET", ""},
    {Rotate, "ROTATE", ""},
    {Delete, "DELETE", ""},
  )

  # Indicates whether the user requires a password to authenticate.
  class Authentication
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates whether the user requires a password to authenticate.
    member type_ : (AWS::ElastiCache::AuthenticationType | ::String), "Type",
      xml_read: {name: "Type", kind: :enum}

    # The number of passwords belonging to the user. The maximum is two.
    member password_count : ::Int32, "PasswordCount",
      xml_read: {name: "PasswordCount", kind: :read_i32}

    define_shape_methods
  end

  # Specifies the authentication mode to use.
  class AuthenticationMode
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Specifies the authentication type. Possible options are IAM
    # authentication, password and no password.
    member type_ : (AWS::ElastiCache::InputAuthenticationType | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # Specifies the passwords to use for authentication if `Type` is set to
    # `password`.
    member passwords : ::Array(::String), "Passwords",
      query: {key: "Passwords", kind: :list}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::AuthenticationType, AuthenticationType,
    {Password, "password", ""},
    {NoPassword, "no-password", ""},
    {Iam, "iam", ""},
  )

  # The specified Amazon EC2 security group is already authorized for the
  # specified cache security group.
  class AuthorizationAlreadyExistsFault < ServiceError
    query_error
  end

  # The specified Amazon EC2 security group is not authorized for the
  # specified cache security group.
  class AuthorizationNotFoundFault < ServiceError
    query_error
  end

  # Represents the input of an AuthorizeCacheSecurityGroupIngress operation.
  class AuthorizeCacheSecurityGroupIngressMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The cache security group that allows network ingress.
    member cache_security_group_name : ::String, "CacheSecurityGroupName", required: true,
      query: {key: "CacheSecurityGroupName", kind: :scalar}

    # **Required.**
    # The Amazon EC2 security group to be authorized for ingress to the
    # cache security group.
    member ec2_security_group_name : ::String, "EC2SecurityGroupName", required: true,
      query: {key: "EC2SecurityGroupName", kind: :scalar}

    # **Required.**
    # The Amazon account number of the Amazon EC2 security group owner. Note
    # that this is not the same thing as an Amazon access key ID - you must
    # provide a valid Amazon account number for this parameter.
    member ec2_security_group_owner_id : ::String, "EC2SecurityGroupOwnerId", required: true,
      query: {key: "EC2SecurityGroupOwnerId", kind: :scalar}

    define_shape_methods
  end

  class AuthorizeCacheSecurityGroupIngressResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cache_security_group : AWS::ElastiCache::CacheSecurityGroup, "CacheSecurityGroup",
      xml_read: {name: "CacheSecurityGroup", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::AutomaticFailoverStatus, AutomaticFailoverStatus,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
    {Enabling, "enabling", ""},
    {Disabling, "disabling", ""},
  )

  # Describes an Availability Zone in which the cluster is launched.
  class AvailabilityZone
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Availability Zone.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  class BatchApplyUpdateActionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The replication group IDs
    member replication_group_ids : ::Array(::String), "ReplicationGroupIds",
      query: {key: "ReplicationGroupIds", kind: :list}

    # The cache cluster IDs
    member cache_cluster_ids : ::Array(::String), "CacheClusterIds",
      query: {key: "CacheClusterIds", kind: :list}

    # **Required.**
    # The unique ID of the service update
    member service_update_name : ::String, "ServiceUpdateName", required: true,
      query: {key: "ServiceUpdateName", kind: :scalar}

    define_shape_methods
  end

  class BatchStopUpdateActionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The replication group IDs
    member replication_group_ids : ::Array(::String), "ReplicationGroupIds",
      query: {key: "ReplicationGroupIds", kind: :list}

    # The cache cluster IDs
    member cache_cluster_ids : ::Array(::String), "CacheClusterIds",
      query: {key: "CacheClusterIds", kind: :list}

    # **Required.**
    # The unique ID of the service update
    member service_update_name : ::String, "ServiceUpdateName", required: true,
      query: {key: "ServiceUpdateName", kind: :scalar}

    define_shape_methods
  end

  # Contains all of the attributes of a specific cluster.
  class CacheCluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The user-supplied identifier of the cluster. This identifier is a
    # unique key that identifies a cluster.
    member cache_cluster_id : ::String, "CacheClusterId",
      xml_read: {name: "CacheClusterId", kind: :read_text}

    # Represents a Memcached cluster endpoint which can be used by an
    # application to connect to any node in the cluster. The configuration
    # endpoint will always have `.cfg` in it.
    #
    # Example: `mem-3.9dvc4r.cfg.usw2.cache.amazonaws.com:11211`
    member configuration_endpoint : AWS::ElastiCache::Endpoint, "ConfigurationEndpoint",
      xml_read: {name: "ConfigurationEndpoint", kind: :struct}

    # The URL of the web page where you can download the latest ElastiCache
    # client library.
    member client_download_landing_page : ::String, "ClientDownloadLandingPage",
      xml_read: {name: "ClientDownloadLandingPage", kind: :read_text}

    # The name of the compute and memory capacity node type for the cluster.
    #
    # The following node types are supported by ElastiCache. Generally
    # speaking, the current generation types provide more memory and
    # computational power at lower cost when compared to their equivalent
    # previous generation counterparts.
    #
    # - General purpose: Current generation: **M7g node types**:
    #   `cache.m7g.large`, `cache.m7g.xlarge`, `cache.m7g.2xlarge`,
    #   `cache.m7g.4xlarge`, `cache.m7g.8xlarge`, `cache.m7g.12xlarge`,
    #   `cache.m7g.16xlarge` For region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **M6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.m6g.large`, `cache.m6g.xlarge`, `cache.m6g.2xlarge`,
    #   `cache.m6g.4xlarge`, `cache.m6g.8xlarge`, `cache.m6g.12xlarge`,
    #   `cache.m6g.16xlarge` **M5 node types:** `cache.m5.large`,
    #   `cache.m5.xlarge`, `cache.m5.2xlarge`, `cache.m5.4xlarge`,
    #   `cache.m5.12xlarge`, `cache.m5.24xlarge` **M4 node types:**
    #   `cache.m4.large`, `cache.m4.xlarge`, `cache.m4.2xlarge`,
    #   `cache.m4.4xlarge`, `cache.m4.10xlarge` **T4g node types**
    #   (available only for Redis OSS engine version 5.0.6 onward and
    #   Memcached engine version 1.5.16 onward): `cache.t4g.micro`,
    #   `cache.t4g.small`, `cache.t4g.medium` **T3 node types:**
    #   `cache.t3.micro`, `cache.t3.small`, `cache.t3.medium` **T2 node
    #   types:** `cache.t2.micro`, `cache.t2.small`, `cache.t2.medium`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **T1 node types:** `cache.t1.micro` **M1 node types:**
    #   `cache.m1.small`, `cache.m1.medium`, `cache.m1.large`,
    #   `cache.m1.xlarge` **M3 node types:** `cache.m3.medium`,
    #   `cache.m3.large`, `cache.m3.xlarge`, `cache.m3.2xlarge`
    #
    # Compute optimized:
    #
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **C1 node types:** `cache.c1.xlarge`
    #
    # Memory optimized:
    #
    # - Current generation: **R7g node types**: `cache.r7g.large`,
    #   `cache.r7g.xlarge`, `cache.r7g.2xlarge`, `cache.r7g.4xlarge`,
    #   `cache.r7g.8xlarge`, `cache.r7g.12xlarge`, `cache.r7g.16xlarge` For
    #   region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **R6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.r6g.large`, `cache.r6g.xlarge`, `cache.r6g.2xlarge`,
    #   `cache.r6g.4xlarge`, `cache.r6g.8xlarge`, `cache.r6g.12xlarge`,
    #   `cache.r6g.16xlarge` **R5 node types:** `cache.r5.large`,
    #   `cache.r5.xlarge`, `cache.r5.2xlarge`, `cache.r5.4xlarge`,
    #   `cache.r5.12xlarge`, `cache.r5.24xlarge` **R4 node types:**
    #   `cache.r4.large`, `cache.r4.xlarge`, `cache.r4.2xlarge`,
    #   `cache.r4.4xlarge`, `cache.r4.8xlarge`, `cache.r4.16xlarge`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **M2 node types:** `cache.m2.xlarge`, `cache.m2.2xlarge`,
    #   `cache.m2.4xlarge` **R3 node types:** `cache.r3.large`,
    #   `cache.r3.xlarge`, `cache.r3.2xlarge`, `cache.r3.4xlarge`,
    #   `cache.r3.8xlarge`
    #
    # **Additional node type info**
    #
    # - All current generation instance types are created in Amazon VPC by
    #   default.
    # - Valkey or Redis OSS append-only files (AOF) are not supported for T1
    #   or T2 instances.
    # - Valkey or Redis OSS Multi-AZ with automatic failover is not
    #   supported on T1 instances.
    # - The configuration variables `appendonly` and `appendfsync` are not
    #   supported on Valkey, or on Redis OSS version 2.8.22 and later.
    member cache_node_type : ::String, "CacheNodeType",
      xml_read: {name: "CacheNodeType", kind: :read_text}

    # The name of the cache engine (`memcached` or `redis`) to be used for
    # this cluster.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The version of the cache engine that is used in this cluster.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The current state of this cluster, one of the following values:
    # `available`, `creating`, `deleted`, `deleting`,
    # `incompatible-network`, `modifying`, `rebooting cluster nodes`,
    # `restore-failed`, or `snapshotting`.
    member cache_cluster_status : ::String, "CacheClusterStatus",
      xml_read: {name: "CacheClusterStatus", kind: :read_text}

    # The number of cache nodes in the cluster.
    #
    # For clusters running Valkey or Redis OSS, this value must be 1. For
    # clusters running Memcached, this value must be between 1 and 40.
    member num_cache_nodes : ::Int32, "NumCacheNodes",
      xml_read: {name: "NumCacheNodes", kind: :read_i32}

    # The name of the Availability Zone in which the cluster is located or
    # "Multiple" if the cache nodes are located in different Availability
    # Zones.
    member preferred_availability_zone : ::String, "PreferredAvailabilityZone",
      xml_read: {name: "PreferredAvailabilityZone", kind: :read_text}

    # The outpost ARN in which the cache cluster is created.
    member preferred_outpost_arn : ::String, "PreferredOutpostArn",
      xml_read: {name: "PreferredOutpostArn", kind: :read_text}

    # The date and time when the cluster was created.
    member cache_cluster_create_time : ::Time, "CacheClusterCreateTime",
      xml_read: {name: "CacheClusterCreateTime", kind: :read_time}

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
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      xml_read: {name: "PreferredMaintenanceWindow", kind: :read_text}

    member pending_modified_values : AWS::ElastiCache::PendingModifiedValues, "PendingModifiedValues",
      xml_read: {name: "PendingModifiedValues", kind: :struct}

    # Describes a notification topic and its status. Notification topics are
    # used for publishing ElastiCache events to subscribers using Amazon
    # Simple Notification Service (SNS).
    member notification_configuration : AWS::ElastiCache::NotificationConfiguration, "NotificationConfiguration",
      xml_read: {name: "NotificationConfiguration", kind: :struct}

    # A list of cache security group elements, composed of name and status
    # sub-elements.
    member cache_security_groups : ::Array(AWS::ElastiCache::CacheSecurityGroupMembership), "CacheSecurityGroups",
      xml_read: {name: "CacheSecurityGroups", kind: :list, elem: :struct}

    # Status of the cache parameter group.
    member cache_parameter_group : AWS::ElastiCache::CacheParameterGroupStatus, "CacheParameterGroup",
      xml_read: {name: "CacheParameterGroup", kind: :struct}

    # The name of the cache subnet group associated with the cluster.
    member cache_subnet_group_name : ::String, "CacheSubnetGroupName",
      xml_read: {name: "CacheSubnetGroupName", kind: :read_text}

    # A list of cache nodes that are members of the cluster.
    member cache_nodes : ::Array(AWS::ElastiCache::CacheNode), "CacheNodes",
      xml_read: {name: "CacheNodes", kind: :list, elem: :struct}

    # If you are running Valkey or Redis OSS engine version 6.0 or later,
    # set this parameter to yes if you want to opt-in to the next auto minor
    # version upgrade campaign. This parameter is disabled for previous
    # versions.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      xml_read: {name: "AutoMinorVersionUpgrade", kind: :read_bool}

    # A list of VPC Security Groups associated with the cluster.
    member security_groups : ::Array(AWS::ElastiCache::SecurityGroupMembership), "SecurityGroups",
      xml_read: {name: "SecurityGroups", kind: :list, elem: :struct}

    # The replication group to which this cluster belongs. If this field is
    # empty, the cluster is not associated with any replication group.
    member replication_group_id : ::String, "ReplicationGroupId",
      xml_read: {name: "ReplicationGroupId", kind: :read_text}

    # The number of days for which ElastiCache retains automatic cluster
    # snapshots before deleting them. For example, if you set
    # `SnapshotRetentionLimit` to 5, a snapshot that was taken today is
    # retained for 5 days before being deleted.
    #
    # **Important:**
    #
    # If the value of SnapshotRetentionLimit is set to zero (0), backups are
    # turned off.
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit",
      xml_read: {name: "SnapshotRetentionLimit", kind: :read_i32}

    # The daily time range (in UTC) during which ElastiCache begins taking a
    # daily snapshot of your cluster.
    #
    # Example: `05:00-09:00`
    member snapshot_window : ::String, "SnapshotWindow",
      xml_read: {name: "SnapshotWindow", kind: :read_text}

    # A flag that enables using an `AuthToken` (password) when issuing
    # Valkey or Redis OSS commands.
    #
    # Default: `false`
    member auth_token_enabled : ::Bool, "AuthTokenEnabled",
      xml_read: {name: "AuthTokenEnabled", kind: :read_bool}

    # The date the auth token was last modified
    member auth_token_last_modified_date : ::Time, "AuthTokenLastModifiedDate",
      xml_read: {name: "AuthTokenLastModifiedDate", kind: :read_time}

    # A flag that enables in-transit encryption when set to `true`.
    #
    # **Required:** Only available when creating a replication group in an
    # Amazon VPC using Redis OSS version `3.2.6`, `4.x` or later.
    #
    # Default: `false`
    member transit_encryption_enabled : ::Bool, "TransitEncryptionEnabled",
      xml_read: {name: "TransitEncryptionEnabled", kind: :read_bool}

    # A flag that enables encryption at-rest when set to `true`.
    #
    # You cannot modify the value of `AtRestEncryptionEnabled` after the
    # cluster is created. To enable at-rest encryption on a cluster you must
    # set `AtRestEncryptionEnabled` to `true` when you create a cluster.
    #
    # **Required:** Only available when creating a replication group in an
    # Amazon VPC using Redis OSS version `3.2.6`, `4.x` or later.
    #
    # Default: `false`
    member at_rest_encryption_enabled : ::Bool, "AtRestEncryptionEnabled",
      xml_read: {name: "AtRestEncryptionEnabled", kind: :read_bool}

    # The ARN (Amazon Resource Name) of the cache cluster.
    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    # A boolean value indicating whether log delivery is enabled for the
    # replication group.
    member replication_group_log_delivery_enabled : ::Bool, "ReplicationGroupLogDeliveryEnabled",
      xml_read: {name: "ReplicationGroupLogDeliveryEnabled", kind: :read_bool}

    # Returns the destination, format and type of the logs.
    member log_delivery_configurations : ::Array(AWS::ElastiCache::LogDeliveryConfiguration), "LogDeliveryConfigurations",
      xml_read: {name: "LogDeliveryConfigurations", kind: :list, elem: :struct}

    # Must be either `ipv4` | `ipv6` | `dual_stack`. IPv6 is supported for
    # workloads using Valkey 7.2 and above, Redis OSS engine version 6.2 7.1
    # or Memcached engine version 1.6.6 and above on all instances built on
    # the [Nitro system](http://aws.amazon.com/ec2/nitro/).
    member network_type : (AWS::ElastiCache::NetworkType | ::String), "NetworkType",
      xml_read: {name: "NetworkType", kind: :enum}

    # The network type associated with the cluster, either `ipv4` | `ipv6`.
    # IPv6 is supported for workloads using Valkey 7.2 and above, Redis OSS
    # engine version 6.2 to 7.1 or Memcached engine version 1.6.6 and above
    # on all instances built on the [Nitro
    # system](http://aws.amazon.com/ec2/nitro/).
    member ip_discovery : (AWS::ElastiCache::IpDiscovery | ::String), "IpDiscovery",
      xml_read: {name: "IpDiscovery", kind: :enum}

    # A setting that allows you to migrate your clients to use in-transit
    # encryption, with no downtime.
    member transit_encryption_mode : (AWS::ElastiCache::TransitEncryptionMode | ::String), "TransitEncryptionMode",
      xml_read: {name: "TransitEncryptionMode", kind: :enum}

    define_shape_methods
  end

  # You already have a cluster with the given identifier.
  class CacheClusterAlreadyExistsFault < ServiceError
    query_error
  end

  # Represents the output of a `DescribeCacheClusters` operation.
  class CacheClusterMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides an identifier to allow retrieval of paginated results.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of clusters. Each item in the list contains detailed
    # information about one cluster.
    member cache_clusters : ::Array(AWS::ElastiCache::CacheCluster), "CacheClusters",
      xml_read: {name: "CacheClusters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The requested cluster ID does not refer to an existing cluster.
  class CacheClusterNotFoundFault < ServiceError
    query_error
  end

  # Provides all of the details about a particular cache engine version.
  class CacheEngineVersion
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cache engine.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The version number of the cache engine.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The name of the cache parameter group family associated with this
    # cache engine.
    #
    # Valid values are: `memcached1.4` | `memcached1.5` | `memcached1.6` |
    # `redis2.6` | `redis2.8` | `redis3.2` | `redis4.0` | `redis5.0` |
    # `redis6.x` | `redis7`
    member cache_parameter_group_family : ::String, "CacheParameterGroupFamily",
      xml_read: {name: "CacheParameterGroupFamily", kind: :read_text}

    # The description of the cache engine.
    member cache_engine_description : ::String, "CacheEngineDescription",
      xml_read: {name: "CacheEngineDescription", kind: :read_text}

    # The description of the cache engine version.
    member cache_engine_version_description : ::String, "CacheEngineVersionDescription",
      xml_read: {name: "CacheEngineVersionDescription", kind: :read_text}

    define_shape_methods
  end

  # Represents the output of a DescribeCacheEngineVersions operation.
  class CacheEngineVersionMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides an identifier to allow retrieval of paginated results.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of cache engine version details. Each element in the list
    # contains detailed information about one cache engine version.
    member cache_engine_versions : ::Array(AWS::ElastiCache::CacheEngineVersion), "CacheEngineVersions",
      xml_read: {name: "CacheEngineVersions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents an individual cache node within a cluster. Each cache node
  # runs its own instance of the cluster's protocol-compliant caching
  # software - either Memcached, Valkey or Redis OSS.
  #
  # The following node types are supported by ElastiCache. Generally
  # speaking, the current generation types provide more memory and
  # computational power at lower cost when compared to their equivalent
  # previous generation counterparts.
  #
  # - General purpose: Current generation: **M7g node types**:
  #   `cache.m7g.large`, `cache.m7g.xlarge`, `cache.m7g.2xlarge`,
  #   `cache.m7g.4xlarge`, `cache.m7g.8xlarge`, `cache.m7g.12xlarge`,
  #   `cache.m7g.16xlarge` For region availability, see [Supported Node
  #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
  #   **M6g node types** (available only for Redis OSS engine version 5.0.6
  #   onward and for Memcached engine version 1.5.16 onward):
  #   `cache.m6g.large`, `cache.m6g.xlarge`, `cache.m6g.2xlarge`,
  #   `cache.m6g.4xlarge`, `cache.m6g.8xlarge`, `cache.m6g.12xlarge`,
  #   `cache.m6g.16xlarge` **M5 node types:** `cache.m5.large`,
  #   `cache.m5.xlarge`, `cache.m5.2xlarge`, `cache.m5.4xlarge`,
  #   `cache.m5.12xlarge`, `cache.m5.24xlarge` **M4 node types:**
  #   `cache.m4.large`, `cache.m4.xlarge`, `cache.m4.2xlarge`,
  #   `cache.m4.4xlarge`, `cache.m4.10xlarge` **T4g node types** (available
  #   only for Redis OSS engine version 5.0.6 onward and Memcached engine
  #   version 1.5.16 onward): `cache.t4g.micro`, `cache.t4g.small`,
  #   `cache.t4g.medium` **T3 node types:** `cache.t3.micro`,
  #   `cache.t3.small`, `cache.t3.medium` **T2 node types:**
  #   `cache.t2.micro`, `cache.t2.small`, `cache.t2.medium`
  # - Previous generation: (not recommended. Existing clusters are still
  #   supported but creation of new clusters is not supported for these
  #   types.) **T1 node types:** `cache.t1.micro` **M1 node types:**
  #   `cache.m1.small`, `cache.m1.medium`, `cache.m1.large`,
  #   `cache.m1.xlarge` **M3 node types:** `cache.m3.medium`,
  #   `cache.m3.large`, `cache.m3.xlarge`, `cache.m3.2xlarge`
  #
  # Compute optimized:
  #
  # - Previous generation: (not recommended. Existing clusters are still
  #   supported but creation of new clusters is not supported for these
  #   types.) **C1 node types:** `cache.c1.xlarge`
  #
  # Memory optimized:
  #
  # - Current generation: **R7g node types**: `cache.r7g.large`,
  #   `cache.r7g.xlarge`, `cache.r7g.2xlarge`, `cache.r7g.4xlarge`,
  #   `cache.r7g.8xlarge`, `cache.r7g.12xlarge`, `cache.r7g.16xlarge` For
  #   region availability, see [Supported Node
  #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
  #   **R6g node types** (available only for Redis OSS engine version 5.0.6
  #   onward and for Memcached engine version 1.5.16 onward):
  #   `cache.r6g.large`, `cache.r6g.xlarge`, `cache.r6g.2xlarge`,
  #   `cache.r6g.4xlarge`, `cache.r6g.8xlarge`, `cache.r6g.12xlarge`,
  #   `cache.r6g.16xlarge` **R5 node types:** `cache.r5.large`,
  #   `cache.r5.xlarge`, `cache.r5.2xlarge`, `cache.r5.4xlarge`,
  #   `cache.r5.12xlarge`, `cache.r5.24xlarge` **R4 node types:**
  #   `cache.r4.large`, `cache.r4.xlarge`, `cache.r4.2xlarge`,
  #   `cache.r4.4xlarge`, `cache.r4.8xlarge`, `cache.r4.16xlarge`
  # - Previous generation: (not recommended. Existing clusters are still
  #   supported but creation of new clusters is not supported for these
  #   types.) **M2 node types:** `cache.m2.xlarge`, `cache.m2.2xlarge`,
  #   `cache.m2.4xlarge` **R3 node types:** `cache.r3.large`,
  #   `cache.r3.xlarge`, `cache.r3.2xlarge`, `cache.r3.4xlarge`,
  #   `cache.r3.8xlarge`
  #
  # **Additional node type info**
  #
  # - All current generation instance types are created in Amazon VPC by
  #   default.
  # - Valkey or Redis OSS append-only files (AOF) are not supported for T1
  #   or T2 instances.
  # - Valkey or Redis OSS Multi-AZ with automatic failover is not supported
  #   on T1 instances.
  # - The configuration variables `appendonly` and `appendfsync` are not
  #   supported on Valkey, or on Redis OSS version 2.8.22 and later.
  class CacheNode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The cache node identifier. A node ID is a numeric identifier (0001,
    # 0002, etc.). The combination of cluster ID and node ID uniquely
    # identifies every cache node used in a customer's Amazon account.
    member cache_node_id : ::String, "CacheNodeId",
      xml_read: {name: "CacheNodeId", kind: :read_text}

    # The current state of this cache node, one of the following values:
    # `available`, `creating`, `rebooting`, or `deleting`.
    member cache_node_status : ::String, "CacheNodeStatus",
      xml_read: {name: "CacheNodeStatus", kind: :read_text}

    # The date and time when the cache node was created.
    member cache_node_create_time : ::Time, "CacheNodeCreateTime",
      xml_read: {name: "CacheNodeCreateTime", kind: :read_time}

    # The hostname for connecting to this cache node.
    member endpoint : AWS::ElastiCache::Endpoint, "Endpoint",
      xml_read: {name: "Endpoint", kind: :struct}

    # The status of the parameter group applied to this cache node.
    member parameter_group_status : ::String, "ParameterGroupStatus",
      xml_read: {name: "ParameterGroupStatus", kind: :read_text}

    # The ID of the primary node to which this read replica node is
    # synchronized. If this field is empty, this node is not associated with
    # a primary cluster.
    member source_cache_node_id : ::String, "SourceCacheNodeId",
      xml_read: {name: "SourceCacheNodeId", kind: :read_text}

    # The Availability Zone where this node was created and now resides.
    member customer_availability_zone : ::String, "CustomerAvailabilityZone",
      xml_read: {name: "CustomerAvailabilityZone", kind: :read_text}

    # The customer outpost ARN of the cache node.
    member customer_outpost_arn : ::String, "CustomerOutpostArn",
      xml_read: {name: "CustomerOutpostArn", kind: :read_text}

    define_shape_methods
  end

  # A parameter that has a different value for each cache node type it is
  # applied to. For example, in a Valkey or Redis OSS cluster, a
  # `cache.m1.large` cache node type would have a larger `maxmemory` value
  # than a `cache.m1.small` type.
  class CacheNodeTypeSpecificParameter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the parameter.
    member parameter_name : ::String, "ParameterName",
      xml_read: {name: "ParameterName", kind: :read_text}

    # A description of the parameter.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The source of the parameter value.
    member source : ::String, "Source",
      xml_read: {name: "Source", kind: :read_text}

    # The valid data type for the parameter.
    member data_type : ::String, "DataType",
      xml_read: {name: "DataType", kind: :read_text}

    # The valid range of values for the parameter.
    member allowed_values : ::String, "AllowedValues",
      xml_read: {name: "AllowedValues", kind: :read_text}

    # Indicates whether (`true`) or not (`false`) the parameter can be
    # modified. Some parameters have security or operational implications
    # that prevent them from being changed.
    member is_modifiable : ::Bool, "IsModifiable",
      xml_read: {name: "IsModifiable", kind: :read_bool}

    # The earliest cache engine version to which the parameter can apply.
    member minimum_engine_version : ::String, "MinimumEngineVersion",
      xml_read: {name: "MinimumEngineVersion", kind: :read_text}

    # A list of cache node types and their corresponding values for this
    # parameter.
    member cache_node_type_specific_values : ::Array(AWS::ElastiCache::CacheNodeTypeSpecificValue), "CacheNodeTypeSpecificValues",
      xml_read: {name: "CacheNodeTypeSpecificValues", kind: :list, elem: :struct}

    # Indicates whether a change to the parameter is applied immediately or
    # requires a reboot for the change to be applied. You can force a reboot
    # or wait until the next maintenance window's reboot. For more
    # information, see [Rebooting a
    # Cluster](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/Clusters.Rebooting.html).
    member change_type : (AWS::ElastiCache::ChangeType | ::String), "ChangeType",
      xml_read: {name: "ChangeType", kind: :enum}

    define_shape_methods
  end

  # A value that applies only to a certain cache node type.
  class CacheNodeTypeSpecificValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The cache node type for which this value applies.
    member cache_node_type : ::String, "CacheNodeType",
      xml_read: {name: "CacheNodeType", kind: :read_text}

    # The value for the cache node type.
    member value : ::String, "Value",
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # The status of the service update on the cache node
  class CacheNodeUpdateStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The node ID of the cache cluster
    member cache_node_id : ::String, "CacheNodeId",
      xml_read: {name: "CacheNodeId", kind: :read_text}

    # The update status of the node
    member node_update_status : (AWS::ElastiCache::NodeUpdateStatus | ::String), "NodeUpdateStatus",
      xml_read: {name: "NodeUpdateStatus", kind: :enum}

    # The deletion date of the node
    member node_deletion_date : ::Time, "NodeDeletionDate",
      xml_read: {name: "NodeDeletionDate", kind: :read_time}

    # The start date of the update for a node
    member node_update_start_date : ::Time, "NodeUpdateStartDate",
      xml_read: {name: "NodeUpdateStartDate", kind: :read_time}

    # The end date of the update for a node
    member node_update_end_date : ::Time, "NodeUpdateEndDate",
      xml_read: {name: "NodeUpdateEndDate", kind: :read_time}

    # Reflects whether the update was initiated by the customer or
    # automatically applied
    member node_update_initiated_by : (AWS::ElastiCache::NodeUpdateInitiatedBy | ::String), "NodeUpdateInitiatedBy",
      xml_read: {name: "NodeUpdateInitiatedBy", kind: :enum}

    # The date when the update is triggered
    member node_update_initiated_date : ::Time, "NodeUpdateInitiatedDate",
      xml_read: {name: "NodeUpdateInitiatedDate", kind: :read_time}

    # The date when the NodeUpdateStatus was last modified>
    member node_update_status_modified_date : ::Time, "NodeUpdateStatusModifiedDate",
      xml_read: {name: "NodeUpdateStatusModifiedDate", kind: :read_time}

    define_shape_methods
  end

  # Represents the output of a `CreateCacheParameterGroup` operation.
  class CacheParameterGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cache parameter group.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName",
      xml_read: {name: "CacheParameterGroupName", kind: :read_text}

    # The name of the cache parameter group family that this cache parameter
    # group is compatible with.
    #
    # Valid values are: `memcached1.4` | `memcached1.5` | `memcached1.6` |
    # `redis2.6` | `redis2.8` | `redis3.2` | `redis4.0` | `redis5.0` |
    # `redis6.x` | `redis7`
    member cache_parameter_group_family : ::String, "CacheParameterGroupFamily",
      xml_read: {name: "CacheParameterGroupFamily", kind: :read_text}

    # The description for this cache parameter group.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # Indicates whether the parameter group is associated with a Global
    # datastore
    member is_global : ::Bool, "IsGlobal",
      xml_read: {name: "IsGlobal", kind: :read_bool}

    # The ARN (Amazon Resource Name) of the cache parameter group.
    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    define_shape_methods
  end

  # A cache parameter group with the requested name already exists.
  class CacheParameterGroupAlreadyExistsFault < ServiceError
    query_error
  end

  # Represents the output of a `DescribeCacheParameters` operation.
  class CacheParameterGroupDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides an identifier to allow retrieval of paginated results.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of Parameter instances.
    member parameters : ::Array(AWS::ElastiCache::Parameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    # A list of parameters specific to a particular cache node type. Each
    # element in the list contains detailed information about one parameter.
    member cache_node_type_specific_parameters : ::Array(AWS::ElastiCache::CacheNodeTypeSpecificParameter), "CacheNodeTypeSpecificParameters",
      xml_read: {name: "CacheNodeTypeSpecificParameters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents the output of one of the following operations:
  #
  # - `ModifyCacheParameterGroup`
  # - `ResetCacheParameterGroup`
  class CacheParameterGroupNameMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cache parameter group.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName",
      xml_read: {name: "CacheParameterGroupName", kind: :read_text}

    define_shape_methods
  end

  # The requested cache parameter group name does not refer to an existing
  # cache parameter group.
  class CacheParameterGroupNotFoundFault < ServiceError
    query_error
  end

  # The request cannot be processed because it would exceed the maximum
  # number of cache security groups.
  class CacheParameterGroupQuotaExceededFault < ServiceError
    query_error
  end

  # Status of the cache parameter group.
  class CacheParameterGroupStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cache parameter group.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName",
      xml_read: {name: "CacheParameterGroupName", kind: :read_text}

    # The status of parameter updates.
    member parameter_apply_status : ::String, "ParameterApplyStatus",
      xml_read: {name: "ParameterApplyStatus", kind: :read_text}

    # A list of the cache node IDs which need to be rebooted for parameter
    # changes to be applied. A node ID is a numeric identifier (0001, 0002,
    # etc.).
    member cache_node_ids_to_reboot : ::Array(::String), "CacheNodeIdsToReboot",
      xml_read: {name: "CacheNodeIdsToReboot", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Represents the output of a `DescribeCacheParameterGroups` operation.
  class CacheParameterGroupsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides an identifier to allow retrieval of paginated results.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of cache parameter groups. Each element in the list contains
    # detailed information about one cache parameter group.
    member cache_parameter_groups : ::Array(AWS::ElastiCache::CacheParameterGroup), "CacheParameterGroups",
      xml_read: {name: "CacheParameterGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents the output of one of the following operations:
  #
  # - `AuthorizeCacheSecurityGroupIngress`
  # - `CreateCacheSecurityGroup`
  # - `RevokeCacheSecurityGroupIngress`
  class CacheSecurityGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon account ID of the cache security group owner.
    member owner_id : ::String, "OwnerId",
      xml_read: {name: "OwnerId", kind: :read_text}

    # The name of the cache security group.
    member cache_security_group_name : ::String, "CacheSecurityGroupName",
      xml_read: {name: "CacheSecurityGroupName", kind: :read_text}

    # The description of the cache security group.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # A list of Amazon EC2 security groups that are associated with this
    # cache security group.
    member ec2_security_groups : ::Array(AWS::ElastiCache::EC2SecurityGroup), "EC2SecurityGroups",
      xml_read: {name: "EC2SecurityGroups", kind: :list, elem: :struct}

    # The ARN of the cache security group,
    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    define_shape_methods
  end

  # A cache security group with the specified name already exists.
  class CacheSecurityGroupAlreadyExistsFault < ServiceError
    query_error
  end

  # Represents a cluster's status within a particular cache security group.
  class CacheSecurityGroupMembership
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cache security group.
    member cache_security_group_name : ::String, "CacheSecurityGroupName",
      xml_read: {name: "CacheSecurityGroupName", kind: :read_text}

    # The membership status in the cache security group. The status changes
    # when a cache security group is modified, or when the cache security
    # groups assigned to a cluster are modified.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end

  # Represents the output of a `DescribeCacheSecurityGroups` operation.
  class CacheSecurityGroupMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides an identifier to allow retrieval of paginated results.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of cache security groups. Each element in the list contains
    # detailed information about one group.
    member cache_security_groups : ::Array(AWS::ElastiCache::CacheSecurityGroup), "CacheSecurityGroups",
      xml_read: {name: "CacheSecurityGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The requested cache security group name does not refer to an existing
  # cache security group.
  class CacheSecurityGroupNotFoundFault < ServiceError
    query_error
  end

  # The request cannot be processed because it would exceed the allowed
  # number of cache security groups.
  class CacheSecurityGroupQuotaExceededFault < ServiceError
    query_error
  end

  # Represents the output of one of the following operations:
  #
  # - `CreateCacheSubnetGroup`
  # - `ModifyCacheSubnetGroup`
  class CacheSubnetGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cache subnet group.
    member cache_subnet_group_name : ::String, "CacheSubnetGroupName",
      xml_read: {name: "CacheSubnetGroupName", kind: :read_text}

    # The description of the cache subnet group.
    member cache_subnet_group_description : ::String, "CacheSubnetGroupDescription",
      xml_read: {name: "CacheSubnetGroupDescription", kind: :read_text}

    # The Amazon Virtual Private Cloud identifier (VPC ID) of the cache
    # subnet group.
    member vpc_id : ::String, "VpcId",
      xml_read: {name: "VpcId", kind: :read_text}

    # A list of subnets associated with the cache subnet group.
    member subnets : ::Array(AWS::ElastiCache::Subnet), "Subnets",
      xml_read: {name: "Subnets", kind: :list, elem: :struct}

    # The ARN (Amazon Resource Name) of the cache subnet group.
    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    # Either `ipv4` | `ipv6` | `dual_stack`. IPv6 is supported for workloads
    # using Valkey 7.2 and above, Redis OSS engine version 6.2 to 7.1 or
    # Memcached engine version 1.6.6 and above on all instances built on the
    # [Nitro system](http://aws.amazon.com/ec2/nitro/).
    member supported_network_types : ::Array((AWS::ElastiCache::NetworkType | ::String)), "SupportedNetworkTypes",
      xml_read: {name: "SupportedNetworkTypes", kind: :list, elem: :enum}

    define_shape_methods
  end

  # The requested cache subnet group name is already in use by an existing
  # cache subnet group.
  class CacheSubnetGroupAlreadyExistsFault < ServiceError
    query_error
  end

  # The requested cache subnet group is currently in use.
  class CacheSubnetGroupInUse < ServiceError
    query_error
  end

  # Represents the output of a `DescribeCacheSubnetGroups` operation.
  class CacheSubnetGroupMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides an identifier to allow retrieval of paginated results.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of cache subnet groups. Each element in the list contains
    # detailed information about one group.
    member cache_subnet_groups : ::Array(AWS::ElastiCache::CacheSubnetGroup), "CacheSubnetGroups",
      xml_read: {name: "CacheSubnetGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The requested cache subnet group name does not refer to an existing
  # cache subnet group.
  class CacheSubnetGroupNotFoundFault < ServiceError
    query_error
  end

  # The request cannot be processed because it would exceed the allowed
  # number of cache subnet groups.
  class CacheSubnetGroupQuotaExceededFault < ServiceError
    query_error
  end

  # The request cannot be processed because it would exceed the allowed
  # number of subnets in a cache subnet group.
  class CacheSubnetQuotaExceededFault < ServiceError
    query_error
  end

  # The usage limits for storage and ElastiCache Processing Units for the
  # cache.
  class CacheUsageLimits
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The maximum data storage limit in the cache, expressed in Gigabytes.
    member data_storage : AWS::ElastiCache::DataStorage, "DataStorage",
      query: {key: "DataStorage", kind: :nested},
      xml_read: {name: "DataStorage", kind: :struct}

    member ecpu_per_second : AWS::ElastiCache::ECPUPerSecond, "ECPUPerSecond",
      query: {key: "ECPUPerSecond", kind: :nested},
      xml_read: {name: "ECPUPerSecond", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::ChangeType, ChangeType,
    {Immediate, "immediate", ""},
    {RequiresReboot, "requires-reboot", ""},
  )

  # The configuration details of the CloudWatch Logs destination.
  class CloudWatchLogsDestinationDetails
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the CloudWatch Logs log group.
    member log_group : ::String, "LogGroup",
      query: {key: "LogGroup", kind: :scalar},
      xml_read: {name: "LogGroup", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::ClusterMode, ClusterMode,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
    {Compatible, "compatible", ""},
  )

  # The request cannot be processed because it would exceed the allowed
  # number of clusters per customer.
  class ClusterQuotaForCustomerExceededFault < ServiceError
    query_error
  end

  class CompleteMigrationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the replication group to which data is being migrated.
    member replication_group_id : ::String, "ReplicationGroupId",
      query: {key: "ReplicationGroupId", kind: :scalar}

    # The name of the serverless cache to which data is being migrated.
    member serverless_cache_name : ::String, "ServerlessCacheName",
      query: {key: "ServerlessCacheName", kind: :scalar}

    # Forces the migration to stop without ensuring that data is in sync. It
    # is recommended to use this option only to abort the migration and not
    # recommended when application wants to continue migration to
    # ElastiCache.
    member force : ::Bool, "Force",
      query: {key: "Force", kind: :scalar}

    define_shape_methods
  end

  class CompleteMigrationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member replication_group : AWS::ElastiCache::ReplicationGroup, "ReplicationGroup",
      xml_read: {name: "ReplicationGroup", kind: :struct}

    # Provides the details of the serverless cache for which the migration
    # completed.
    member serverless_cache : AWS::ElastiCache::ServerlessCache, "ServerlessCache",
      xml_read: {name: "ServerlessCache", kind: :struct}

    define_shape_methods
  end

  # Node group (shard) configuration options when adding or removing
  # replicas. Each node group (shard) configuration has the following
  # members: NodeGroupId, NewReplicaCount, and PreferredAvailabilityZones.
  class ConfigureShard
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The 4-digit id for the node group you are configuring. For Valkey or
    # Redis OSS (cluster mode disabled) replication groups, the node group
    # id is always 0001. To find a Valkey or Redis OSS (cluster mode
    # enabled)'s node group's (shard's) id, see [Finding a Shard's
    # Id](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/shard-find-id.html).
    member node_group_id : ::String, "NodeGroupId", required: true,
      query: {key: "NodeGroupId", kind: :scalar}

    # **Required.**
    # The number of replicas you want in this node group at the end of this
    # operation. The maximum value for `NewReplicaCount` is 5. The minimum
    # value depends upon the type of Valkey or Redis OSS replication group
    # you are working with.
    #
    # The minimum number of replicas in a shard or replication group is:
    #
    # - Valkey or Redis OSS (cluster mode disabled) If Multi-AZ: 1
    # - If Multi-AZ: 0
    #
    # Valkey or Redis OSS (cluster mode enabled): 0 (though you will not be
    # able to failover to a replica if your primary node fails)
    member new_replica_count : ::Int32, "NewReplicaCount", required: true,
      query: {key: "NewReplicaCount", kind: :scalar}

    # A list of `PreferredAvailabilityZone` strings that specify which
    # availability zones the replication group's nodes are to be in. The
    # nummber of `PreferredAvailabilityZone` values must equal the value of
    # `NewReplicaCount` plus 1 to account for the primary node. If this
    # member of `ReplicaConfiguration` is omitted, ElastiCache selects the
    # availability zone for each of the replicas.
    member preferred_availability_zones : ::Array(::String), "PreferredAvailabilityZones",
      query: {key: "PreferredAvailabilityZones", kind: :list, member_name: "PreferredAvailabilityZone"}

    # The outpost ARNs in which the cache cluster is created.
    member preferred_outpost_arns : ::Array(::String), "PreferredOutpostArns",
      query: {key: "PreferredOutpostArns", kind: :list, member_name: "PreferredOutpostArn"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::ConnectionType, ConnectionType,
    {Vpc, "vpc", ""},
    {Public, "public", ""},
  )

  class CopyServerlessCacheSnapshotRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the existing serverless cache’s snapshot to be
    # copied. Available for Valkey, Redis OSS and Serverless Memcached only.
    member source_serverless_cache_snapshot_name : ::String, "SourceServerlessCacheSnapshotName", required: true,
      query: {key: "SourceServerlessCacheSnapshotName", kind: :scalar}

    # **Required.**
    # The identifier for the snapshot to be created. Available for Valkey,
    # Redis OSS and Serverless Memcached only. This value is stored as a
    # lowercase string.
    member target_serverless_cache_snapshot_name : ::String, "TargetServerlessCacheSnapshotName", required: true,
      query: {key: "TargetServerlessCacheSnapshotName", kind: :scalar}

    # The identifier of the KMS key used to encrypt the target snapshot.
    # Available for Valkey, Redis OSS and Serverless Memcached only.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # A list of tags to be added to the target snapshot resource. A tag is a
    # key-value pair. Available for Valkey, Redis OSS and Serverless
    # Memcached only. Default: NULL
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CopyServerlessCacheSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The response for the attempt to copy the serverless cache snapshot.
    # Available for Valkey, Redis OSS and Serverless Memcached only.
    member serverless_cache_snapshot : AWS::ElastiCache::ServerlessCacheSnapshot, "ServerlessCacheSnapshot",
      xml_read: {name: "ServerlessCacheSnapshot", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `CopySnapshotMessage` operation.
  class CopySnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of an existing snapshot from which to make a copy.
    member source_snapshot_name : ::String, "SourceSnapshotName", required: true,
      query: {key: "SourceSnapshotName", kind: :scalar}

    # **Required.**
    # A name for the snapshot copy. ElastiCache does not permit overwriting
    # a snapshot, therefore this name must be unique within its context -
    # ElastiCache or an Amazon S3 bucket if exporting. This value is stored
    # as a lowercase string.
    member target_snapshot_name : ::String, "TargetSnapshotName", required: true,
      query: {key: "TargetSnapshotName", kind: :scalar}

    # The Amazon S3 bucket to which the snapshot is exported. This parameter
    # is used only when exporting a snapshot for external access.
    #
    # When using this parameter to export a snapshot, be sure Amazon
    # ElastiCache has the needed permissions to this S3 bucket. For more
    # information, see [Step 2: Grant ElastiCache Access to Your Amazon S3
    # Bucket](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/backups-exporting.html#backups-exporting-grant-access)
    # in the *Amazon ElastiCache User Guide*.
    #
    # For more information, see [Exporting a
    # Snapshot](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/backups-exporting.html)
    # in the *Amazon ElastiCache User Guide*.
    member target_bucket : ::String, "TargetBucket",
      query: {key: "TargetBucket", kind: :scalar}

    # The ID of the KMS key used to encrypt the target snapshot.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CopySnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member snapshot : AWS::ElastiCache::Snapshot, "Snapshot",
      xml_read: {name: "Snapshot", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a CreateCacheCluster operation.
  class CreateCacheClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The node group (shard) identifier. This parameter is stored as a
    # lowercase string.
    #
    # **Constraints:**
    #
    # - A name must contain from 1 to 50 alphanumeric characters or hyphens.
    # - The first character must be a letter.
    # - A name cannot end with a hyphen or contain two consecutive hyphens.
    member cache_cluster_id : ::String, "CacheClusterId", required: true,
      query: {key: "CacheClusterId", kind: :scalar}

    # The ID of the replication group to which this cluster should belong.
    # If this parameter is specified, the cluster is added to the specified
    # replication group as a read replica; otherwise, the cluster is a
    # standalone primary that is not part of any replication group.
    #
    # If the specified replication group is Multi-AZ enabled and the
    # Availability Zone is not specified, the cluster is created in
    # Availability Zones that provide the best spread of read replicas
    # across Availability Zones.
    #
    # **Note:**
    #
    # This parameter is only valid if the `Engine` parameter is `redis`.
    member replication_group_id : ::String, "ReplicationGroupId",
      query: {key: "ReplicationGroupId", kind: :scalar}

    # Specifies whether the nodes in this Memcached cluster are created in a
    # single Availability Zone or created across multiple Availability Zones
    # in the cluster's region.
    #
    # This parameter is only supported for Memcached clusters.
    #
    # If the `AZMode` and `PreferredAvailabilityZones` are not specified,
    # ElastiCache assumes `single-az` mode.
    member az_mode : (AWS::ElastiCache::AZMode | ::String), "AZMode",
      query: {key: "AZMode", kind: :scalar}

    # The EC2 Availability Zone in which the cluster is created.
    #
    # All nodes belonging to this cluster are placed in the preferred
    # Availability Zone. If you want to create your nodes across multiple
    # Availability Zones, use `PreferredAvailabilityZones`.
    #
    # Default: System chosen Availability Zone.
    member preferred_availability_zone : ::String, "PreferredAvailabilityZone",
      query: {key: "PreferredAvailabilityZone", kind: :scalar}

    # A list of the Availability Zones in which cache nodes are created. The
    # order of the zones in the list is not important.
    #
    # This option is only supported on Memcached.
    #
    # **Note:**
    #
    # If you are creating your cluster in an Amazon VPC (recommended) you
    # can only locate nodes in Availability Zones that are associated with
    # the subnets in the selected subnet group.
    #
    # The number of Availability Zones listed must equal the value of
    # `NumCacheNodes`.
    #
    # If you want all the nodes in the same Availability Zone, use
    # `PreferredAvailabilityZone` instead, or repeat the Availability Zone
    # multiple times in the list.
    #
    # Default: System chosen Availability Zones.
    member preferred_availability_zones : ::Array(::String), "PreferredAvailabilityZones",
      query: {key: "PreferredAvailabilityZones", kind: :list, member_name: "PreferredAvailabilityZone"}

    # The initial number of cache nodes that the cluster has.
    #
    # For clusters running Valkey or Redis OSS, this value must be 1. For
    # clusters running Memcached, this value must be between 1 and 40.
    #
    # If you need more than 40 nodes for your Memcached cluster, please fill
    # out the ElastiCache Limit Increase Request form at
    # [http://aws.amazon.com/contact-us/elasticache-node-limit-request/](http://aws.amazon.com/contact-us/elasticache-node-limit-request/).
    member num_cache_nodes : ::Int32, "NumCacheNodes",
      query: {key: "NumCacheNodes", kind: :scalar}

    # The compute and memory capacity of the nodes in the node group
    # (shard).
    #
    # The following node types are supported by ElastiCache. Generally
    # speaking, the current generation types provide more memory and
    # computational power at lower cost when compared to their equivalent
    # previous generation counterparts.
    #
    # - General purpose: Current generation: **M7g node types**:
    #   `cache.m7g.large`, `cache.m7g.xlarge`, `cache.m7g.2xlarge`,
    #   `cache.m7g.4xlarge`, `cache.m7g.8xlarge`, `cache.m7g.12xlarge`,
    #   `cache.m7g.16xlarge` For region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **M6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.m6g.large`, `cache.m6g.xlarge`, `cache.m6g.2xlarge`,
    #   `cache.m6g.4xlarge`, `cache.m6g.8xlarge`, `cache.m6g.12xlarge`,
    #   `cache.m6g.16xlarge` **M5 node types:** `cache.m5.large`,
    #   `cache.m5.xlarge`, `cache.m5.2xlarge`, `cache.m5.4xlarge`,
    #   `cache.m5.12xlarge`, `cache.m5.24xlarge` **M4 node types:**
    #   `cache.m4.large`, `cache.m4.xlarge`, `cache.m4.2xlarge`,
    #   `cache.m4.4xlarge`, `cache.m4.10xlarge` **T4g node types**
    #   (available only for Redis OSS engine version 5.0.6 onward and
    #   Memcached engine version 1.5.16 onward): `cache.t4g.micro`,
    #   `cache.t4g.small`, `cache.t4g.medium` **T3 node types:**
    #   `cache.t3.micro`, `cache.t3.small`, `cache.t3.medium` **T2 node
    #   types:** `cache.t2.micro`, `cache.t2.small`, `cache.t2.medium`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **T1 node types:** `cache.t1.micro` **M1 node types:**
    #   `cache.m1.small`, `cache.m1.medium`, `cache.m1.large`,
    #   `cache.m1.xlarge` **M3 node types:** `cache.m3.medium`,
    #   `cache.m3.large`, `cache.m3.xlarge`, `cache.m3.2xlarge`
    #
    # Compute optimized:
    #
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **C1 node types:** `cache.c1.xlarge`
    #
    # Memory optimized:
    #
    # - Current generation: **R7g node types**: `cache.r7g.large`,
    #   `cache.r7g.xlarge`, `cache.r7g.2xlarge`, `cache.r7g.4xlarge`,
    #   `cache.r7g.8xlarge`, `cache.r7g.12xlarge`, `cache.r7g.16xlarge` For
    #   region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **R6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.r6g.large`, `cache.r6g.xlarge`, `cache.r6g.2xlarge`,
    #   `cache.r6g.4xlarge`, `cache.r6g.8xlarge`, `cache.r6g.12xlarge`,
    #   `cache.r6g.16xlarge` **R5 node types:** `cache.r5.large`,
    #   `cache.r5.xlarge`, `cache.r5.2xlarge`, `cache.r5.4xlarge`,
    #   `cache.r5.12xlarge`, `cache.r5.24xlarge` **R4 node types:**
    #   `cache.r4.large`, `cache.r4.xlarge`, `cache.r4.2xlarge`,
    #   `cache.r4.4xlarge`, `cache.r4.8xlarge`, `cache.r4.16xlarge`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **M2 node types:** `cache.m2.xlarge`, `cache.m2.2xlarge`,
    #   `cache.m2.4xlarge` **R3 node types:** `cache.r3.large`,
    #   `cache.r3.xlarge`, `cache.r3.2xlarge`, `cache.r3.4xlarge`,
    #   `cache.r3.8xlarge`
    #
    # **Additional node type info**
    #
    # - All current generation instance types are created in Amazon VPC by
    #   default.
    # - Valkey or Redis OSS append-only files (AOF) are not supported for T1
    #   or T2 instances.
    # - Valkey or Redis OSS Multi-AZ with automatic failover is not
    #   supported on T1 instances.
    # - The configuration variables `appendonly` and `appendfsync` are not
    #   supported on Valkey, or on Redis OSS version 2.8.22 and later.
    member cache_node_type : ::String, "CacheNodeType",
      query: {key: "CacheNodeType", kind: :scalar}

    # The name of the cache engine to be used for this cluster.
    #
    # Valid values for this parameter are: `memcached` | `redis`
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # The version number of the cache engine to be used for this cluster. To
    # view the supported cache engine versions, use the
    # DescribeCacheEngineVersions operation.
    #
    # **Important:** You can upgrade to a newer engine version (see
    # [Selecting a Cache Engine and
    # Version](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/SelectEngine.html#VersionManagement)),
    # but you cannot downgrade to an earlier engine version. If you want to
    # use an earlier engine version, you must delete the existing cluster or
    # replication group and create it anew with the earlier engine version.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The name of the parameter group to associate with this cluster. If
    # this argument is omitted, the default parameter group for the
    # specified engine is used. You cannot use any parameter group which has
    # `cluster-enabled='yes'` when creating a cluster.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName",
      query: {key: "CacheParameterGroupName", kind: :scalar}

    # The name of the subnet group to be used for the cluster.
    #
    # Use this parameter only when you are creating a cluster in an Amazon
    # Virtual Private Cloud (Amazon VPC).
    #
    # **Important:**
    #
    # If you're going to launch your cluster in an Amazon VPC, you need to
    # create a subnet group before you start creating a cluster. For more
    # information, see [Subnets and Subnet
    # Groups](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/SubnetGroups.html).
    member cache_subnet_group_name : ::String, "CacheSubnetGroupName",
      query: {key: "CacheSubnetGroupName", kind: :scalar}

    # A list of security group names to associate with this cluster.
    #
    # Use this parameter only when you are creating a cluster outside of an
    # Amazon Virtual Private Cloud (Amazon VPC).
    member cache_security_group_names : ::Array(::String), "CacheSecurityGroupNames",
      query: {key: "CacheSecurityGroupNames", kind: :list, member_name: "CacheSecurityGroupName"}

    # One or more VPC security groups associated with the cluster.
    #
    # Use this parameter only when you are creating a cluster in an Amazon
    # Virtual Private Cloud (Amazon VPC).
    member security_group_ids : ::Array(::String), "SecurityGroupIds",
      query: {key: "SecurityGroupIds", kind: :list, member_name: "SecurityGroupId"}

    # A list of tags to be added to this resource.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # A single-element string list containing an Amazon Resource Name (ARN)
    # that uniquely identifies a Valkey or Redis OSS RDB snapshot file
    # stored in Amazon S3. The snapshot file is used to populate the node
    # group (shard). The Amazon S3 object name in the ARN cannot contain any
    # commas.
    #
    # **Note:**
    #
    # This parameter is only valid if the `Engine` parameter is `redis`.
    #
    # Example of an Amazon S3 ARN: `arn:aws:s3:::my_bucket/snapshot1.rdb`
    member snapshot_arns : ::Array(::String), "SnapshotArns",
      query: {key: "SnapshotArns", kind: :list, member_name: "SnapshotArn"}

    # The name of a Valkey or Redis OSS snapshot from which to restore data
    # into the new node group (shard). The snapshot status changes to
    # `restoring` while the new node group (shard) is being created.
    #
    # **Note:**
    #
    # This parameter is only valid if the `Engine` parameter is `redis`.
    member snapshot_name : ::String, "SnapshotName",
      query: {key: "SnapshotName", kind: :scalar}

    # Specifies the weekly time range during which maintenance on the
    # cluster is performed. It is specified as a range in the format
    # ddd:hh24:mi-ddd:hh24:mi (24H Clock UTC). The minimum maintenance
    # window is a 60 minute period.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # The port number on which each of the cache nodes accepts connections.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # The Amazon Resource Name (ARN) of the Amazon Simple Notification
    # Service (SNS) topic to which notifications are sent.
    #
    # **Note:**
    #
    # The Amazon SNS topic owner must be the same as the cluster owner.
    member notification_topic_arn : ::String, "NotificationTopicArn",
      query: {key: "NotificationTopicArn", kind: :scalar}

    # If you are running Valkey 7.2 and above or Redis OSS engine version
    # 6.0 and above, set this parameter to yes to opt-in to the next auto
    # minor version upgrade campaign. This parameter is disabled for
    # previous versions.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      query: {key: "AutoMinorVersionUpgrade", kind: :scalar}

    # The number of days for which ElastiCache retains automatic snapshots
    # before deleting them. For example, if you set `SnapshotRetentionLimit`
    # to 5, a snapshot taken today is retained for 5 days before being
    # deleted.
    #
    # **Note:**
    #
    # This parameter is only valid if the `Engine` parameter is `redis`.
    #
    # Default: 0 (i.e., automatic backups are disabled for this cache
    # cluster).
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit",
      query: {key: "SnapshotRetentionLimit", kind: :scalar}

    # The daily time range (in UTC) during which ElastiCache begins taking a
    # daily snapshot of your node group (shard).
    #
    # Example: `05:00-09:00`
    #
    # If you do not specify this parameter, ElastiCache automatically
    # chooses an appropriate time range.
    #
    # **Note:**
    #
    # This parameter is only valid if the `Engine` parameter is `redis`.
    member snapshot_window : ::String, "SnapshotWindow",
      query: {key: "SnapshotWindow", kind: :scalar}

    # **Reserved parameter.** The password used to access a password
    # protected server.
    #
    # Password constraints:
    #
    # - Must be only printable ASCII characters.
    # - Must be at least 16 characters and no more than 128 characters in
    #   length.
    # - The only permitted printable special characters are !, &, #, $, ^, ,
    #   and -. Other printable special characters cannot be used in the AUTH
    #   token.
    #
    # For more information, see [AUTH
    # password](http://redis.io/commands/AUTH) at
    # http://redis.io/commands/AUTH.
    member auth_token : ::String, "AuthToken",
      query: {key: "AuthToken", kind: :scalar}

    # Specifies whether the nodes in the cluster are created in a single
    # outpost or across multiple outposts.
    member outpost_mode : (AWS::ElastiCache::OutpostMode | ::String), "OutpostMode",
      query: {key: "OutpostMode", kind: :scalar}

    # The outpost ARN in which the cache cluster is created.
    member preferred_outpost_arn : ::String, "PreferredOutpostArn",
      query: {key: "PreferredOutpostArn", kind: :scalar}

    # The outpost ARNs in which the cache cluster is created.
    member preferred_outpost_arns : ::Array(::String), "PreferredOutpostArns",
      query: {key: "PreferredOutpostArns", kind: :list, member_name: "PreferredOutpostArn"}

    # Specifies the destination, format and type of the logs.
    member log_delivery_configurations : ::Array(AWS::ElastiCache::LogDeliveryConfigurationRequest), "LogDeliveryConfigurations",
      query: {key: "LogDeliveryConfigurations", kind: :list, member_name: "LogDeliveryConfigurationRequest"}

    # A flag that enables in-transit encryption when set to true.
    member transit_encryption_enabled : ::Bool, "TransitEncryptionEnabled",
      query: {key: "TransitEncryptionEnabled", kind: :scalar}

    # Must be either `ipv4` | `ipv6` | `dual_stack`. IPv6 is supported for
    # workloads using Valkey 7.2 and above, Redis OSS engine version 6.2 to
    # 7.1 and Memcached engine version 1.6.6 and above on all instances
    # built on the [Nitro system](http://aws.amazon.com/ec2/nitro/).
    member network_type : (AWS::ElastiCache::NetworkType | ::String), "NetworkType",
      query: {key: "NetworkType", kind: :scalar}

    # The network type you choose when modifying a cluster, either `ipv4` |
    # `ipv6`. IPv6 is supported for workloads using Valkey 7.2 and above,
    # Redis OSS engine version 6.2 to 7.1 and Memcached engine version 1.6.6
    # and above on all instances built on the [Nitro
    # system](http://aws.amazon.com/ec2/nitro/).
    member ip_discovery : (AWS::ElastiCache::IpDiscovery | ::String), "IpDiscovery",
      query: {key: "IpDiscovery", kind: :scalar}

    define_shape_methods
  end

  class CreateCacheClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cache_cluster : AWS::ElastiCache::CacheCluster, "CacheCluster",
      xml_read: {name: "CacheCluster", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `CreateCacheParameterGroup` operation.
  class CreateCacheParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A user-specified name for the cache parameter group. This value is
    # stored as a lowercase string.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName", required: true,
      query: {key: "CacheParameterGroupName", kind: :scalar}

    # **Required.**
    # The name of the cache parameter group family that the cache parameter
    # group can be used with.
    #
    # Valid values are: `valkey8` | `valkey7` | `memcached1.4` |
    # `memcached1.5` | `memcached1.6` | `redis2.6` | `redis2.8` | `redis3.2`
    # | `redis4.0` | `redis5.0` | `redis6.x` | `redis7`
    member cache_parameter_group_family : ::String, "CacheParameterGroupFamily", required: true,
      query: {key: "CacheParameterGroupFamily", kind: :scalar}

    # **Required.**
    # A user-specified description for the cache parameter group.
    member description : ::String, "Description", required: true,
      query: {key: "Description", kind: :scalar}

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateCacheParameterGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cache_parameter_group : AWS::ElastiCache::CacheParameterGroup, "CacheParameterGroup",
      xml_read: {name: "CacheParameterGroup", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `CreateCacheSecurityGroup` operation.
  class CreateCacheSecurityGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A name for the cache security group. This value is stored as a
    # lowercase string.
    #
    # Constraints: Must contain no more than 255 alphanumeric characters.
    # Cannot be the word "Default".
    #
    # Example: `mysecuritygroup`
    member cache_security_group_name : ::String, "CacheSecurityGroupName", required: true,
      query: {key: "CacheSecurityGroupName", kind: :scalar}

    # **Required.**
    # A description for the cache security group.
    member description : ::String, "Description", required: true,
      query: {key: "Description", kind: :scalar}

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateCacheSecurityGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cache_security_group : AWS::ElastiCache::CacheSecurityGroup, "CacheSecurityGroup",
      xml_read: {name: "CacheSecurityGroup", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `CreateCacheSubnetGroup` operation.
  class CreateCacheSubnetGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A name for the cache subnet group. This value is stored as a lowercase
    # string.
    #
    # Constraints: Must contain no more than 255 alphanumeric characters or
    # hyphens.
    #
    # Example: `mysubnetgroup`
    member cache_subnet_group_name : ::String, "CacheSubnetGroupName", required: true,
      query: {key: "CacheSubnetGroupName", kind: :scalar}

    # **Required.**
    # A description for the cache subnet group.
    member cache_subnet_group_description : ::String, "CacheSubnetGroupDescription", required: true,
      query: {key: "CacheSubnetGroupDescription", kind: :scalar}

    # **Required.**
    # A list of VPC subnet IDs for the cache subnet group.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true,
      query: {key: "SubnetIds", kind: :list, member_name: "SubnetIdentifier"}

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateCacheSubnetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cache_subnet_group : AWS::ElastiCache::CacheSubnetGroup, "CacheSubnetGroup",
      xml_read: {name: "CacheSubnetGroup", kind: :struct}

    define_shape_methods
  end

  class CreateGlobalReplicationGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The suffix name of a Global datastore. Amazon ElastiCache
    # automatically applies a prefix to the Global datastore ID when it is
    # created. Each Amazon Region has its own prefix. For instance, a Global
    # datastore ID created in the US-West-1 region will begin with "dsdfu"
    # along with the suffix name you provide. The suffix, combined with the
    # auto-generated prefix, guarantees uniqueness of the Global datastore
    # name across multiple regions.
    #
    # For a full list of Amazon Regions and their respective Global
    # datastore iD prefixes, see [Using the Amazon CLI with Global
    # datastores](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/Redis-Global-Datastores-CLI.html).
    member global_replication_group_id_suffix : ::String, "GlobalReplicationGroupIdSuffix", required: true,
      query: {key: "GlobalReplicationGroupIdSuffix", kind: :scalar}

    # Provides details of the Global datastore
    member global_replication_group_description : ::String, "GlobalReplicationGroupDescription",
      query: {key: "GlobalReplicationGroupDescription", kind: :scalar}

    # **Required.**
    # The name of the primary cluster that accepts writes and will replicate
    # updates to the secondary cluster. This value is stored as a lowercase
    # string.
    member primary_replication_group_id : ::String, "PrimaryReplicationGroupId", required: true,
      query: {key: "PrimaryReplicationGroupId", kind: :scalar}

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateGlobalReplicationGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_replication_group : AWS::ElastiCache::GlobalReplicationGroup, "GlobalReplicationGroup",
      xml_read: {name: "GlobalReplicationGroup", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `CreateReplicationGroup` operation.
  class CreateReplicationGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The replication group identifier. This parameter is stored as a
    # lowercase string.
    #
    # Constraints:
    #
    # - A name must contain from 1 to 40 alphanumeric characters or hyphens.
    # - The first character must be a letter.
    # - A name cannot end with a hyphen or contain two consecutive hyphens.
    member replication_group_id : ::String, "ReplicationGroupId", required: true,
      query: {key: "ReplicationGroupId", kind: :scalar}

    # **Required.**
    # A user-created description for the replication group.
    member replication_group_description : ::String, "ReplicationGroupDescription", required: true,
      query: {key: "ReplicationGroupDescription", kind: :scalar}

    # The name of the Global datastore
    member global_replication_group_id : ::String, "GlobalReplicationGroupId",
      query: {key: "GlobalReplicationGroupId", kind: :scalar}

    # The identifier of the cluster that serves as the primary for this
    # replication group. This cluster must already exist and have a status
    # of `available`.
    #
    # This parameter is not required if `NumCacheClusters`, `NumNodeGroups`,
    # or `ReplicasPerNodeGroup` is specified.
    member primary_cluster_id : ::String, "PrimaryClusterId",
      query: {key: "PrimaryClusterId", kind: :scalar}

    # Specifies whether a read-only replica is automatically promoted to
    # read/write primary if the existing primary fails.
    #
    # `AutomaticFailoverEnabled` must be enabled for Valkey or Redis OSS
    # (cluster mode enabled) replication groups.
    #
    # Default: false
    member automatic_failover_enabled : ::Bool, "AutomaticFailoverEnabled",
      query: {key: "AutomaticFailoverEnabled", kind: :scalar}

    # A flag indicating if you have Multi-AZ enabled to enhance fault
    # tolerance. For more information, see [Minimizing Downtime:
    # Multi-AZ](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/AutoFailover.html).
    member multi_az_enabled : ::Bool, "MultiAZEnabled",
      query: {key: "MultiAZEnabled", kind: :scalar}

    # The number of clusters this replication group initially has.
    #
    # This parameter is not used if there is more than one node group
    # (shard). You should use `ReplicasPerNodeGroup` instead.
    #
    # If `AutomaticFailoverEnabled` is `true`, the value of this parameter
    # must be at least 2. If `AutomaticFailoverEnabled` is `false` you can
    # omit this parameter (it will default to 1), or you can explicitly set
    # it to a value between 2 and 6.
    #
    # The maximum permitted value for `NumCacheClusters` is 6 (1 primary
    # plus 5 replicas).
    member num_cache_clusters : ::Int32, "NumCacheClusters",
      query: {key: "NumCacheClusters", kind: :scalar}

    # A list of EC2 Availability Zones in which the replication group's
    # clusters are created. The order of the Availability Zones in the list
    # is the order in which clusters are allocated. The primary cluster is
    # created in the first AZ in the list.
    #
    # This parameter is not used if there is more than one node group
    # (shard). You should use `NodeGroupConfiguration` instead.
    #
    # **Note:**
    #
    # If you are creating your replication group in an Amazon VPC
    # (recommended), you can only locate clusters in Availability Zones
    # associated with the subnets in the selected subnet group.
    #
    # The number of Availability Zones listed must equal the value of
    # `NumCacheClusters`.
    #
    # Default: system chosen Availability Zones.
    member preferred_cache_cluster_a_zs : ::Array(::String), "PreferredCacheClusterAZs",
      query: {key: "PreferredCacheClusterAZs", kind: :list, member_name: "AvailabilityZone"}

    # An optional parameter that specifies the number of node groups
    # (shards) for this Valkey or Redis OSS (cluster mode enabled)
    # replication group. For Valkey or Redis OSS (cluster mode disabled)
    # either omit this parameter or set it to 1.
    #
    # Default: 1
    member num_node_groups : ::Int32, "NumNodeGroups",
      query: {key: "NumNodeGroups", kind: :scalar}

    # An optional parameter that specifies the number of replica nodes in
    # each node group (shard). Valid values are 0 to 5.
    member replicas_per_node_group : ::Int32, "ReplicasPerNodeGroup",
      query: {key: "ReplicasPerNodeGroup", kind: :scalar}

    # A list of node group (shard) configuration options. Each node group
    # (shard) configuration has the following members:
    # `PrimaryAvailabilityZone`, `ReplicaAvailabilityZones`, `ReplicaCount`,
    # and `Slots`.
    #
    # If you're creating a Valkey or Redis OSS (cluster mode disabled) or a
    # Valkey or Redis OSS (cluster mode enabled) replication group, you can
    # use this parameter to individually configure each node group (shard),
    # or you can omit this parameter. However, it is required when seeding a
    # Valkey or Redis OSS (cluster mode enabled) cluster from a S3 rdb file.
    # You must configure each node group (shard) using this parameter
    # because you must specify the slots for each node group.
    member node_group_configuration : ::Array(AWS::ElastiCache::NodeGroupConfiguration), "NodeGroupConfiguration",
      query: {key: "NodeGroupConfiguration", kind: :list, member_name: "NodeGroupConfiguration"}

    # The compute and memory capacity of the nodes in the node group
    # (shard).
    #
    # The following node types are supported by ElastiCache. Generally
    # speaking, the current generation types provide more memory and
    # computational power at lower cost when compared to their equivalent
    # previous generation counterparts.
    #
    # - General purpose: Current generation: **M7g node types**:
    #   `cache.m7g.large`, `cache.m7g.xlarge`, `cache.m7g.2xlarge`,
    #   `cache.m7g.4xlarge`, `cache.m7g.8xlarge`, `cache.m7g.12xlarge`,
    #   `cache.m7g.16xlarge` For region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **M6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.m6g.large`, `cache.m6g.xlarge`, `cache.m6g.2xlarge`,
    #   `cache.m6g.4xlarge`, `cache.m6g.8xlarge`, `cache.m6g.12xlarge`,
    #   `cache.m6g.16xlarge` **M5 node types:** `cache.m5.large`,
    #   `cache.m5.xlarge`, `cache.m5.2xlarge`, `cache.m5.4xlarge`,
    #   `cache.m5.12xlarge`, `cache.m5.24xlarge` **M4 node types:**
    #   `cache.m4.large`, `cache.m4.xlarge`, `cache.m4.2xlarge`,
    #   `cache.m4.4xlarge`, `cache.m4.10xlarge` **T4g node types**
    #   (available only for Redis OSS engine version 5.0.6 onward and
    #   Memcached engine version 1.5.16 onward): `cache.t4g.micro`,
    #   `cache.t4g.small`, `cache.t4g.medium` **T3 node types:**
    #   `cache.t3.micro`, `cache.t3.small`, `cache.t3.medium` **T2 node
    #   types:** `cache.t2.micro`, `cache.t2.small`, `cache.t2.medium`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **T1 node types:** `cache.t1.micro` **M1 node types:**
    #   `cache.m1.small`, `cache.m1.medium`, `cache.m1.large`,
    #   `cache.m1.xlarge` **M3 node types:** `cache.m3.medium`,
    #   `cache.m3.large`, `cache.m3.xlarge`, `cache.m3.2xlarge`
    #
    # Compute optimized:
    #
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **C1 node types:** `cache.c1.xlarge`
    #
    # Memory optimized:
    #
    # - Current generation: **R7g node types**: `cache.r7g.large`,
    #   `cache.r7g.xlarge`, `cache.r7g.2xlarge`, `cache.r7g.4xlarge`,
    #   `cache.r7g.8xlarge`, `cache.r7g.12xlarge`, `cache.r7g.16xlarge` For
    #   region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **R6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.r6g.large`, `cache.r6g.xlarge`, `cache.r6g.2xlarge`,
    #   `cache.r6g.4xlarge`, `cache.r6g.8xlarge`, `cache.r6g.12xlarge`,
    #   `cache.r6g.16xlarge` **R5 node types:** `cache.r5.large`,
    #   `cache.r5.xlarge`, `cache.r5.2xlarge`, `cache.r5.4xlarge`,
    #   `cache.r5.12xlarge`, `cache.r5.24xlarge` **R4 node types:**
    #   `cache.r4.large`, `cache.r4.xlarge`, `cache.r4.2xlarge`,
    #   `cache.r4.4xlarge`, `cache.r4.8xlarge`, `cache.r4.16xlarge`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **M2 node types:** `cache.m2.xlarge`, `cache.m2.2xlarge`,
    #   `cache.m2.4xlarge` **R3 node types:** `cache.r3.large`,
    #   `cache.r3.xlarge`, `cache.r3.2xlarge`, `cache.r3.4xlarge`,
    #   `cache.r3.8xlarge`
    #
    # **Additional node type info**
    #
    # - All current generation instance types are created in Amazon VPC by
    #   default.
    # - Valkey or Redis OSS append-only files (AOF) are not supported for T1
    #   or T2 instances.
    # - Valkey or Redis OSS Multi-AZ with automatic failover is not
    #   supported on T1 instances.
    # - The configuration variables `appendonly` and `appendfsync` are not
    #   supported on Valkey, or on Redis OSS version 2.8.22 and later.
    member cache_node_type : ::String, "CacheNodeType",
      query: {key: "CacheNodeType", kind: :scalar}

    # The name of the cache engine to be used for the clusters in this
    # replication group. The value must be set to `valkey` or `redis`.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # The version number of the cache engine to be used for the clusters in
    # this replication group. To view the supported cache engine versions,
    # use the `DescribeCacheEngineVersions` operation.
    #
    # **Important:** You can upgrade to a newer engine version (see
    # [Selecting a Cache Engine and
    # Version](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/SelectEngine.html#VersionManagement))
    # in the *ElastiCache User Guide*, but you cannot downgrade to an
    # earlier engine version. If you want to use an earlier engine version,
    # you must delete the existing cluster or replication group and create
    # it anew with the earlier engine version.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The name of the parameter group to associate with this replication
    # group. If this argument is omitted, the default cache parameter group
    # for the specified engine is used.
    #
    # If you are running Valkey or Redis OSS version 3.2.4 or later, only
    # one node group (shard), and want to use a default parameter group, we
    # recommend that you specify the parameter group by name.
    #
    # - To create a Valkey or Redis OSS (cluster mode disabled) replication
    #   group, use `CacheParameterGroupName=default.redis3.2`.
    # - To create a Valkey or Redis OSS (cluster mode enabled) replication
    #   group, use `CacheParameterGroupName=default.redis3.2.cluster.on`.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName",
      query: {key: "CacheParameterGroupName", kind: :scalar}

    # The name of the cache subnet group to be used for the replication
    # group.
    #
    # **Important:**
    #
    # If you're going to launch your cluster in an Amazon VPC, you need to
    # create a subnet group before you start creating a cluster. For more
    # information, see [Subnets and Subnet
    # Groups](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/SubnetGroups.html).
    member cache_subnet_group_name : ::String, "CacheSubnetGroupName",
      query: {key: "CacheSubnetGroupName", kind: :scalar}

    # A list of cache security group names to associate with this
    # replication group.
    member cache_security_group_names : ::Array(::String), "CacheSecurityGroupNames",
      query: {key: "CacheSecurityGroupNames", kind: :list, member_name: "CacheSecurityGroupName"}

    # One or more Amazon VPC security groups associated with this
    # replication group.
    #
    # Use this parameter only when you are creating a replication group in
    # an Amazon Virtual Private Cloud (Amazon VPC).
    member security_group_ids : ::Array(::String), "SecurityGroupIds",
      query: {key: "SecurityGroupIds", kind: :list, member_name: "SecurityGroupId"}

    # A list of tags to be added to this resource. Tags are comma-separated
    # key,value pairs (e.g. Key=`myKey`, Value=`myKeyValue`. You can include
    # multiple tags as shown following: Key=`myKey`, Value=`myKeyValue`
    # Key=`mySecondKey`, Value=`mySecondKeyValue`. Tags on replication
    # groups will be replicated to all nodes.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # A list of Amazon Resource Names (ARN) that uniquely identify the
    # Valkey or Redis OSS RDB snapshot files stored in Amazon S3. The
    # snapshot files are used to populate the new replication group. The
    # Amazon S3 object name in the ARN cannot contain any commas. The new
    # replication group will have the number of node groups (console:
    # shards) specified by the parameter *NumNodeGroups* or the number of
    # node groups configured by *NodeGroupConfiguration* regardless of the
    # number of ARNs specified here.
    #
    # Example of an Amazon S3 ARN: `arn:aws:s3:::my_bucket/snapshot1.rdb`
    member snapshot_arns : ::Array(::String), "SnapshotArns",
      query: {key: "SnapshotArns", kind: :list, member_name: "SnapshotArn"}

    # The name of a snapshot from which to restore data into the new
    # replication group. The snapshot status changes to `restoring` while
    # the new replication group is being created.
    member snapshot_name : ::String, "SnapshotName",
      query: {key: "SnapshotName", kind: :scalar}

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
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # The port number on which each member of the replication group accepts
    # connections.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # The Amazon Resource Name (ARN) of the Amazon Simple Notification
    # Service (SNS) topic to which notifications are sent.
    #
    # **Note:**
    #
    # The Amazon SNS topic owner must be the same as the cluster owner.
    member notification_topic_arn : ::String, "NotificationTopicArn",
      query: {key: "NotificationTopicArn", kind: :scalar}

    # If you are running Valkey 7.2 and above or Redis OSS engine version
    # 6.0 and above, set this parameter to yes to opt-in to the next auto
    # minor version upgrade campaign. This parameter is disabled for
    # previous versions.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      query: {key: "AutoMinorVersionUpgrade", kind: :scalar}

    # The number of days for which ElastiCache retains automatic snapshots
    # before deleting them. For example, if you set `SnapshotRetentionLimit`
    # to 5, a snapshot that was taken today is retained for 5 days before
    # being deleted.
    #
    # Default: 0 (i.e., automatic backups are disabled for this cluster).
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit",
      query: {key: "SnapshotRetentionLimit", kind: :scalar}

    # The daily time range (in UTC) during which ElastiCache begins taking a
    # daily snapshot of your node group (shard).
    #
    # Example: `05:00-09:00`
    #
    # If you do not specify this parameter, ElastiCache automatically
    # chooses an appropriate time range.
    member snapshot_window : ::String, "SnapshotWindow",
      query: {key: "SnapshotWindow", kind: :scalar}

    # **Reserved parameter.** The password used to access a password
    # protected server.
    #
    # `AuthToken` can be specified only on replication groups where
    # `TransitEncryptionEnabled` is `true`.
    #
    # **Important:**
    #
    # For HIPAA compliance, you must specify `TransitEncryptionEnabled` as
    # `true`, an `AuthToken`, and a `CacheSubnetGroup`.
    #
    # Password constraints:
    #
    # - Must be only printable ASCII characters.
    # - Must be at least 16 characters and no more than 128 characters in
    #   length.
    # - The only permitted printable special characters are !, &, #, $, ^, ,
    #   and -. Other printable special characters cannot be used in the AUTH
    #   token.
    #
    # For more information, see [AUTH
    # password](http://redis.io/commands/AUTH) at
    # http://redis.io/commands/AUTH.
    member auth_token : ::String, "AuthToken",
      query: {key: "AuthToken", kind: :scalar}

    # A flag that enables in-transit encryption when set to `true`.
    #
    # This parameter is valid only if the `Engine` parameter is `redis`, the
    # `EngineVersion` parameter is `3.2.6`, `4.x` or later, and the cluster
    # is being created in an Amazon VPC.
    #
    # If you enable in-transit encryption, you must also specify a value for
    # `CacheSubnetGroup`.
    #
    # **Required:** Only available when creating a replication group in an
    # Amazon VPC using Redis OSS version `3.2.6`, `4.x` or later.
    #
    # Default: `false`
    #
    # **Important:**
    #
    # For HIPAA compliance, you must specify `TransitEncryptionEnabled` as
    # `true`, an `AuthToken`, and a `CacheSubnetGroup`.
    member transit_encryption_enabled : ::Bool, "TransitEncryptionEnabled",
      query: {key: "TransitEncryptionEnabled", kind: :scalar}

    # A flag that enables encryption at-rest on the replication group when
    # set to `true`. In some cases, encryption at-rest may be enabled even
    # when this value is false. Use `StorageEncryptionType` to view the
    # effective encryption state of a cluster.
    #
    # You cannot modify the value of `AtRestEncryptionEnabled` after the
    # replication group is created.
    #
    # Default: `true` when using Valkey, `false` when using Redis OSS
    member at_rest_encryption_enabled : ::Bool, "AtRestEncryptionEnabled",
      query: {key: "AtRestEncryptionEnabled", kind: :scalar}

    # The ID of the KMS key used to encrypt the disk in the cluster.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # The user group to associate with the replication group.
    member user_group_ids : ::Array(::String), "UserGroupIds",
      query: {key: "UserGroupIds", kind: :list}

    # Specifies the destination, format and type of the logs.
    member log_delivery_configurations : ::Array(AWS::ElastiCache::LogDeliveryConfigurationRequest), "LogDeliveryConfigurations",
      query: {key: "LogDeliveryConfigurations", kind: :list, member_name: "LogDeliveryConfigurationRequest"}

    # Enables data tiering. Data tiering is only supported for replication
    # groups using the r6gd node type. This parameter must be set to true
    # when using r6gd nodes. For more information, see [Data
    # tiering](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/data-tiering.html).
    member data_tiering_enabled : ::Bool, "DataTieringEnabled",
      query: {key: "DataTieringEnabled", kind: :scalar}

    # Must be either `ipv4` | `ipv6` | `dual_stack`. IPv6 is supported for
    # workloads using Valkey 7.2 and above, Redis OSS engine version 6.2 to
    # 7.1 and Memcached engine version 1.6.6 and above on all instances
    # built on the [Nitro system](http://aws.amazon.com/ec2/nitro/).
    member network_type : (AWS::ElastiCache::NetworkType | ::String), "NetworkType",
      query: {key: "NetworkType", kind: :scalar}

    # The network type you choose when creating a replication group, either
    # `ipv4` | `ipv6`. IPv6 is supported for workloads using Valkey 7.2 and
    # above, Redis OSS engine version 6.2 to 7.1 or Memcached engine version
    # 1.6.6 and above on all instances built on the [Nitro
    # system](http://aws.amazon.com/ec2/nitro/).
    member ip_discovery : (AWS::ElastiCache::IpDiscovery | ::String), "IpDiscovery",
      query: {key: "IpDiscovery", kind: :scalar}

    # A setting that allows you to migrate your clients to use in-transit
    # encryption, with no downtime.
    #
    # When setting `TransitEncryptionEnabled` to `true`, you can set your
    # `TransitEncryptionMode` to `preferred` in the same request, to allow
    # both encrypted and unencrypted connections at the same time. Once you
    # migrate all your Valkey or Redis OSS clients to use encrypted
    # connections you can modify the value to `required` to allow encrypted
    # connections only.
    #
    # Setting `TransitEncryptionMode` to `required` is a two-step process
    # that requires you to first set the `TransitEncryptionMode` to
    # `preferred`, after that you can set `TransitEncryptionMode` to
    # `required`.
    #
    # This process will not trigger the replacement of the replication
    # group.
    member transit_encryption_mode : (AWS::ElastiCache::TransitEncryptionMode | ::String), "TransitEncryptionMode",
      query: {key: "TransitEncryptionMode", kind: :scalar}

    # Enabled or Disabled. To modify cluster mode from Disabled to Enabled,
    # you must first set the cluster mode to Compatible. Compatible mode
    # allows your Valkey or Redis OSS clients to connect using both cluster
    # mode enabled and cluster mode disabled. After you migrate all Valkey
    # or Redis OSS clients to use cluster mode enabled, you can then
    # complete cluster mode configuration and set the cluster mode to
    # Enabled.
    member cluster_mode : (AWS::ElastiCache::ClusterMode | ::String), "ClusterMode",
      query: {key: "ClusterMode", kind: :scalar}

    # The name of the snapshot used to create a replication group. Available
    # for Valkey, Redis OSS only.
    member serverless_cache_snapshot_name : ::String, "ServerlessCacheSnapshotName",
      query: {key: "ServerlessCacheSnapshotName", kind: :scalar}

    # Specifies the durability setting for the replication group. When set
    # to `default`, the service determines the effective durability based on
    # the engine version, cluster mode, and other parameters. The resolved
    # setting is reflected in the `EffectiveDurability` property of the
    # replication group. For more information, see
    # [Durability](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/durability.html).
    member durability : (AWS::ElastiCache::Durability | ::String), "Durability",
      query: {key: "Durability", kind: :scalar}

    define_shape_methods
  end

  class CreateReplicationGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member replication_group : AWS::ElastiCache::ReplicationGroup, "ReplicationGroup",
      xml_read: {name: "ReplicationGroup", kind: :struct}

    define_shape_methods
  end

  class CreateServerlessCacheRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # User-provided identifier for the serverless cache. This parameter is
    # stored as a lowercase string.
    member serverless_cache_name : ::String, "ServerlessCacheName", required: true,
      query: {key: "ServerlessCacheName", kind: :scalar}

    # User-provided description for the serverless cache. The default is
    # NULL, i.e. if no description is provided then an empty string will be
    # returned. The maximum length is 255 characters.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # **Required.**
    # The name of the cache engine to be used for creating the serverless
    # cache.
    member engine : ::String, "Engine", required: true,
      query: {key: "Engine", kind: :scalar}

    # The version of the cache engine that will be used to create the
    # serverless cache.
    member major_engine_version : ::String, "MajorEngineVersion",
      query: {key: "MajorEngineVersion", kind: :scalar}

    # Sets the cache usage limits for storage and ElastiCache Processing
    # Units for the cache.
    member cache_usage_limits : AWS::ElastiCache::CacheUsageLimits, "CacheUsageLimits",
      query: {key: "CacheUsageLimits", kind: :nested}

    # ARN of the customer managed key for encrypting the data at rest. If no
    # KMS key is provided, a default service key is used.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # A list of the one or more VPC security groups to be associated with
    # the serverless cache. The security group will authorize traffic access
    # for the VPC end-point (private-link). If no other information is given
    # this will be the VPC’s Default Security Group that is associated
    # with the cluster VPC end-point.
    member security_group_ids : ::Array(::String), "SecurityGroupIds",
      query: {key: "SecurityGroupIds", kind: :list, member_name: "SecurityGroupId"}

    # The ARN(s) of the snapshot that the new serverless cache will be
    # created from. Available for Valkey, Redis OSS and Serverless Memcached
    # only.
    member snapshot_arns_to_restore : ::Array(::String), "SnapshotArnsToRestore",
      query: {key: "SnapshotArnsToRestore", kind: :list, member_name: "SnapshotArn"}

    # The list of tags (key, value) pairs to be added to the serverless
    # cache resource. Default is NULL.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # The identifier of the UserGroup to be associated with the serverless
    # cache. Available for Valkey and Redis OSS only. Default is NULL.
    member user_group_id : ::String, "UserGroupId",
      query: {key: "UserGroupId", kind: :scalar}

    # A list of the identifiers of the subnets where the VPC endpoint for
    # the serverless cache will be deployed. All the subnetIds must belong
    # to the same VPC.
    member subnet_ids : ::Array(::String), "SubnetIds",
      query: {key: "SubnetIds", kind: :list, member_name: "SubnetId"}

    # The number of days for which ElastiCache retains automatic snapshots
    # before deleting them. Available for Valkey, Redis OSS and Serverless
    # Memcached only. The maximum value allowed is 35 days.
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit",
      query: {key: "SnapshotRetentionLimit", kind: :scalar}

    # The daily time that snapshots will be created from the new serverless
    # cache. By default this number is populated with 0, i.e. no snapshots
    # will be created on an automatic daily basis. Available for Valkey,
    # Redis OSS and Serverless Memcached only.
    member daily_snapshot_time : ::String, "DailySnapshotTime",
      query: {key: "DailySnapshotTime", kind: :scalar}

    # The IP protocol version used by the serverless cache. Must be either
    # `ipv4` | `ipv6` | `dual_stack`. `ipv6` is only supported with
    # IPv6-only subnets. If not specified, defaults to `ipv4`, unless all
    # provided subnets are IPv6-only, in which case it defaults to `ipv6`.
    member network_type : (AWS::ElastiCache::NetworkType | ::String), "NetworkType",
      query: {key: "NetworkType", kind: :scalar}

    # The connection type for the serverless cache. Must be either `vpc` |
    # `public`. Use `vpc` to access the cache through a VPC endpoint, or
    # `public` to access the cache over the internet. If not specified,
    # defaults to `vpc`. This value cannot be changed after the serverless
    # cache is created. Setting this to `public` requires Valkey 9 or above.
    member connection_type : (AWS::ElastiCache::ConnectionType | ::String), "ConnectionType",
      query: {key: "ConnectionType", kind: :scalar}

    # Which serverless cache integrations to enable. Valid values are:
    #
    # - `dynamodb` – DynamoDB integration.
    #
    # DynamoDB integration requires the Valkey engine with a major engine
    # version of 9 or above. If not specified, no integrations are enabled.
    member integrations : ::Array(AWS::ElastiCache::IntegrationRequest), "Integrations",
      query: {key: "Integrations", kind: :list, member_name: "IntegrationRequest"}

    define_shape_methods
  end

  class CreateServerlessCacheResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The response for the attempt to create the serverless cache.
    member serverless_cache : AWS::ElastiCache::ServerlessCache, "ServerlessCache",
      xml_read: {name: "ServerlessCache", kind: :struct}

    define_shape_methods
  end

  class CreateServerlessCacheSnapshotRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name for the snapshot being created. Must be unique for the
    # customer account. Available for Valkey, Redis OSS and Serverless
    # Memcached only. Must be between 1 and 255 characters. This value is
    # stored as a lowercase string.
    member serverless_cache_snapshot_name : ::String, "ServerlessCacheSnapshotName", required: true,
      query: {key: "ServerlessCacheSnapshotName", kind: :scalar}

    # **Required.**
    # The name of an existing serverless cache. The snapshot is created from
    # this cache. Available for Valkey, Redis OSS and Serverless Memcached
    # only.
    member serverless_cache_name : ::String, "ServerlessCacheName", required: true,
      query: {key: "ServerlessCacheName", kind: :scalar}

    # The ID of the KMS key used to encrypt the snapshot. Available for
    # Valkey, Redis OSS and Serverless Memcached only. Default: NULL
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # A list of tags to be added to the snapshot resource. A tag is a
    # key-value pair. Available for Valkey, Redis OSS and Serverless
    # Memcached only.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateServerlessCacheSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The state of a serverless cache snapshot at a specific point in time,
    # to the millisecond. Available for Valkey, Redis OSS and Serverless
    # Memcached only.
    member serverless_cache_snapshot : AWS::ElastiCache::ServerlessCacheSnapshot, "ServerlessCacheSnapshot",
      xml_read: {name: "ServerlessCacheSnapshot", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `CreateSnapshot` operation.
  class CreateSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of an existing replication group. The snapshot is
    # created from this replication group.
    member replication_group_id : ::String, "ReplicationGroupId",
      query: {key: "ReplicationGroupId", kind: :scalar}

    # The identifier of an existing cluster. The snapshot is created from
    # this cluster.
    member cache_cluster_id : ::String, "CacheClusterId",
      query: {key: "CacheClusterId", kind: :scalar}

    # **Required.**
    # A name for the snapshot being created. This value is stored as a
    # lowercase string.
    member snapshot_name : ::String, "SnapshotName", required: true,
      query: {key: "SnapshotName", kind: :scalar}

    # The ID of the KMS key used to encrypt the snapshot.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member snapshot : AWS::ElastiCache::Snapshot, "Snapshot",
      xml_read: {name: "Snapshot", kind: :struct}

    define_shape_methods
  end

  class CreateUserGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID of the user group. This value is stored as a lowercase string.
    member user_group_id : ::String, "UserGroupId", required: true,
      query: {key: "UserGroupId", kind: :scalar}

    # **Required.**
    # Sets the engine listed in a user group. The options are valkey or
    # redis.
    member engine : ::String, "Engine", required: true,
      query: {key: "Engine", kind: :scalar}

    # The list of user IDs that belong to the user group.
    member user_ids : ::Array(::String), "UserIds",
      query: {key: "UserIds", kind: :list}

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted. Available for Valkey and Redis OSS only.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateUserMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID of the user. This value is stored as a lowercase string.
    member user_id : ::String, "UserId", required: true,
      query: {key: "UserId", kind: :scalar}

    # **Required.**
    # The username of the user.
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The options are valkey or redis.
    member engine : ::String, "Engine", required: true,
      query: {key: "Engine", kind: :scalar}

    # Passwords used for this user. You can create up to two passwords for
    # each user.
    member passwords : ::Array(::String), "Passwords",
      query: {key: "Passwords", kind: :list}

    # **Required.**
    # Access permissions string used for this user.
    member access_string : ::String, "AccessString", required: true,
      query: {key: "AccessString", kind: :scalar}

    # Indicates a password is not required for this user.
    member no_password_required : ::Bool, "NoPasswordRequired",
      query: {key: "NoPasswordRequired", kind: :scalar}

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # Specifies how to authenticate the user.
    member authentication_mode : AWS::ElastiCache::AuthenticationMode, "AuthenticationMode",
      query: {key: "AuthenticationMode", kind: :nested}

    define_shape_methods
  end

  # The endpoint from which data should be migrated.
  class CustomerNodeEndpoint
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The address of the node endpoint
    member address : ::String, "Address",
      query: {key: "Address", kind: :scalar}

    # The port of the node endpoint
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    define_shape_methods
  end

  # The data storage limit.
  class DataStorage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The upper limit for data storage the cache is set to use.
    member maximum : ::Int32, "Maximum",
      query: {key: "Maximum", kind: :scalar},
      xml_read: {name: "Maximum", kind: :read_i32}

    # The lower limit for data storage the cache is set to use.
    member minimum : ::Int32, "Minimum",
      query: {key: "Minimum", kind: :scalar},
      xml_read: {name: "Minimum", kind: :read_i32}

    # **Required.**
    # The unit that the storage is measured in, in GB.
    member unit : (AWS::ElastiCache::DataStorageUnit | ::String), "Unit", required: true,
      query: {key: "Unit", kind: :scalar},
      xml_read: {name: "Unit", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::DataStorageUnit, DataStorageUnit,
    {Gb, "GB", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::DataTieringStatus, DataTieringStatus,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  class DecreaseNodeGroupsInGlobalReplicationGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Global datastore
    member global_replication_group_id : ::String, "GlobalReplicationGroupId", required: true,
      query: {key: "GlobalReplicationGroupId", kind: :scalar}

    # **Required.**
    # The number of node groups (shards) that results from the modification
    # of the shard configuration
    member node_group_count : ::Int32, "NodeGroupCount", required: true,
      query: {key: "NodeGroupCount", kind: :scalar}

    # If the value of NodeGroupCount is less than the current number of node
    # groups (shards), then either NodeGroupsToRemove or NodeGroupsToRetain
    # is required. GlobalNodeGroupsToRemove is a list of NodeGroupIds to
    # remove from the cluster. ElastiCache will attempt to remove all node
    # groups listed by GlobalNodeGroupsToRemove from the cluster.
    member global_node_groups_to_remove : ::Array(::String), "GlobalNodeGroupsToRemove",
      query: {key: "GlobalNodeGroupsToRemove", kind: :list, member_name: "GlobalNodeGroupId"}

    # If the value of NodeGroupCount is less than the current number of node
    # groups (shards), then either NodeGroupsToRemove or NodeGroupsToRetain
    # is required. GlobalNodeGroupsToRetain is a list of NodeGroupIds to
    # retain from the cluster. ElastiCache will attempt to retain all node
    # groups listed by GlobalNodeGroupsToRetain from the cluster.
    member global_node_groups_to_retain : ::Array(::String), "GlobalNodeGroupsToRetain",
      query: {key: "GlobalNodeGroupsToRetain", kind: :list, member_name: "GlobalNodeGroupId"}

    # **Required.**
    # Indicates that the shard reconfiguration process begins immediately.
    # At present, the only permitted value for this parameter is true.
    member apply_immediately : ::Bool, "ApplyImmediately", required: true,
      query: {key: "ApplyImmediately", kind: :scalar}

    define_shape_methods
  end

  class DecreaseNodeGroupsInGlobalReplicationGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_replication_group : AWS::ElastiCache::GlobalReplicationGroup, "GlobalReplicationGroup",
      xml_read: {name: "GlobalReplicationGroup", kind: :struct}

    define_shape_methods
  end

  class DecreaseReplicaCountMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The id of the replication group from which you want to remove replica
    # nodes.
    member replication_group_id : ::String, "ReplicationGroupId", required: true,
      query: {key: "ReplicationGroupId", kind: :scalar}

    # The number of read replica nodes you want at the completion of this
    # operation. For Valkey or Redis OSS (cluster mode disabled) replication
    # groups, this is the number of replica nodes in the replication group.
    # For Valkey or Redis OSS (cluster mode enabled) replication groups,
    # this is the number of replica nodes in each of the replication group's
    # node groups.
    #
    # The minimum number of replicas in a shard or replication group is:
    #
    # - Valkey or Redis OSS (cluster mode disabled) If Multi-AZ is enabled:
    #   1
    # - If Multi-AZ is not enabled: 0
    #
    # Valkey or Redis OSS (cluster mode enabled): 0 (though you will not be
    # able to failover to a replica if your primary node fails)
    member new_replica_count : ::Int32, "NewReplicaCount",
      query: {key: "NewReplicaCount", kind: :scalar}

    # A list of `ConfigureShard` objects that can be used to configure each
    # shard in a Valkey or Redis OSS replication group. The `ConfigureShard`
    # has three members: `NewReplicaCount`, `NodeGroupId`, and
    # `PreferredAvailabilityZones`.
    member replica_configuration : ::Array(AWS::ElastiCache::ConfigureShard), "ReplicaConfiguration",
      query: {key: "ReplicaConfiguration", kind: :list, member_name: "ConfigureShard"}

    # A list of the node ids to remove from the replication group or node
    # group (shard).
    member replicas_to_remove : ::Array(::String), "ReplicasToRemove",
      query: {key: "ReplicasToRemove", kind: :list}

    # **Required.**
    # If `True`, the number of replica nodes is decreased immediately.
    # `ApplyImmediately=False` is not currently supported.
    member apply_immediately : ::Bool, "ApplyImmediately", required: true,
      query: {key: "ApplyImmediately", kind: :scalar}

    define_shape_methods
  end

  class DecreaseReplicaCountResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member replication_group : AWS::ElastiCache::ReplicationGroup, "ReplicationGroup",
      xml_read: {name: "ReplicationGroup", kind: :struct}

    define_shape_methods
  end

  # The default user assigned to the user group.
  class DefaultUserAssociatedToUserGroupFault < ServiceError
    query_error
  end

  # You must add default user to a user group.
  class DefaultUserRequired < ServiceError
    query_error
  end

  # Represents the input of a `DeleteCacheCluster` operation.
  class DeleteCacheClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The cluster identifier for the cluster to be deleted. This parameter
    # is not case sensitive.
    member cache_cluster_id : ::String, "CacheClusterId", required: true,
      query: {key: "CacheClusterId", kind: :scalar}

    # The user-supplied name of a final cluster snapshot. This is the unique
    # name that identifies the snapshot. ElastiCache creates the snapshot,
    # and then deletes the cluster immediately afterward.
    member final_snapshot_identifier : ::String, "FinalSnapshotIdentifier",
      query: {key: "FinalSnapshotIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DeleteCacheClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cache_cluster : AWS::ElastiCache::CacheCluster, "CacheCluster",
      xml_read: {name: "CacheCluster", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `DeleteCacheParameterGroup` operation.
  class DeleteCacheParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cache parameter group to delete.
    #
    # **Note:**
    #
    # The specified cache security group must not be associated with any
    # clusters.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName", required: true,
      query: {key: "CacheParameterGroupName", kind: :scalar}

    define_shape_methods
  end

  # Represents the input of a `DeleteCacheSecurityGroup` operation.
  class DeleteCacheSecurityGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cache security group to delete.
    #
    # **Note:**
    #
    # You cannot delete the default security group.
    member cache_security_group_name : ::String, "CacheSecurityGroupName", required: true,
      query: {key: "CacheSecurityGroupName", kind: :scalar}

    define_shape_methods
  end

  # Represents the input of a `DeleteCacheSubnetGroup` operation.
  class DeleteCacheSubnetGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cache subnet group to delete.
    #
    # Constraints: Must contain no more than 255 alphanumeric characters or
    # hyphens.
    member cache_subnet_group_name : ::String, "CacheSubnetGroupName", required: true,
      query: {key: "CacheSubnetGroupName", kind: :scalar}

    define_shape_methods
  end

  class DeleteGlobalReplicationGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Global datastore
    member global_replication_group_id : ::String, "GlobalReplicationGroupId", required: true,
      query: {key: "GlobalReplicationGroupId", kind: :scalar}

    # **Required.**
    # The primary replication group is retained as a standalone replication
    # group.
    member retain_primary_replication_group : ::Bool, "RetainPrimaryReplicationGroup", required: true,
      query: {key: "RetainPrimaryReplicationGroup", kind: :scalar}

    define_shape_methods
  end

  class DeleteGlobalReplicationGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_replication_group : AWS::ElastiCache::GlobalReplicationGroup, "GlobalReplicationGroup",
      xml_read: {name: "GlobalReplicationGroup", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `DeleteReplicationGroup` operation.
  class DeleteReplicationGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier for the cluster to be deleted. This parameter is not
    # case sensitive.
    member replication_group_id : ::String, "ReplicationGroupId", required: true,
      query: {key: "ReplicationGroupId", kind: :scalar}

    # If set to `true`, all of the read replicas are deleted, but the
    # primary node is retained.
    member retain_primary_cluster : ::Bool, "RetainPrimaryCluster",
      query: {key: "RetainPrimaryCluster", kind: :scalar}

    # The name of a final node group (shard) snapshot. ElastiCache creates
    # the snapshot from the primary node in the cluster, rather than one of
    # the replicas; this is to ensure that it captures the freshest data.
    # After the final snapshot is taken, the replication group is
    # immediately deleted.
    member final_snapshot_identifier : ::String, "FinalSnapshotIdentifier",
      query: {key: "FinalSnapshotIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DeleteReplicationGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member replication_group : AWS::ElastiCache::ReplicationGroup, "ReplicationGroup",
      xml_read: {name: "ReplicationGroup", kind: :struct}

    define_shape_methods
  end

  class DeleteServerlessCacheRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the serverless cache to be deleted.
    member serverless_cache_name : ::String, "ServerlessCacheName", required: true,
      query: {key: "ServerlessCacheName", kind: :scalar}

    # Name of the final snapshot to be taken before the serverless cache is
    # deleted. Available for Valkey, Redis OSS and Serverless Memcached
    # only. Default: NULL, i.e. a final snapshot is not taken.
    member final_snapshot_name : ::String, "FinalSnapshotName",
      query: {key: "FinalSnapshotName", kind: :scalar}

    define_shape_methods
  end

  class DeleteServerlessCacheResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides the details of the specified serverless cache that is about
    # to be deleted.
    member serverless_cache : AWS::ElastiCache::ServerlessCache, "ServerlessCache",
      xml_read: {name: "ServerlessCache", kind: :struct}

    define_shape_methods
  end

  class DeleteServerlessCacheSnapshotRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # Idenfitier of the snapshot to be deleted. Available for Valkey, Redis
    # OSS and Serverless Memcached only.
    member serverless_cache_snapshot_name : ::String, "ServerlessCacheSnapshotName", required: true,
      query: {key: "ServerlessCacheSnapshotName", kind: :scalar}

    define_shape_methods
  end

  class DeleteServerlessCacheSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The snapshot to be deleted. Available for Valkey, Redis OSS and
    # Serverless Memcached only.
    member serverless_cache_snapshot : AWS::ElastiCache::ServerlessCacheSnapshot, "ServerlessCacheSnapshot",
      xml_read: {name: "ServerlessCacheSnapshot", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `DeleteSnapshot` operation.
  class DeleteSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the snapshot to be deleted.
    member snapshot_name : ::String, "SnapshotName", required: true,
      query: {key: "SnapshotName", kind: :scalar}

    define_shape_methods
  end

  class DeleteSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member snapshot : AWS::ElastiCache::Snapshot, "Snapshot",
      xml_read: {name: "Snapshot", kind: :struct}

    define_shape_methods
  end

  class DeleteUserGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID of the user group.
    member user_group_id : ::String, "UserGroupId", required: true,
      query: {key: "UserGroupId", kind: :scalar}

    define_shape_methods
  end

  class DeleteUserMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID of the user.
    member user_id : ::String, "UserId", required: true,
      query: {key: "UserId", kind: :scalar}

    define_shape_methods
  end

  # Represents the input of a `DescribeCacheClusters` operation.
  class DescribeCacheClustersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The user-supplied cluster identifier. If this parameter is specified,
    # only information about that specific cluster is returned. This
    # parameter isn't case sensitive.
    member cache_cluster_id : ::String, "CacheClusterId",
      query: {key: "CacheClusterId", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # Default: 100
    #
    # Constraints: minimum 20; maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # An optional flag that can be included in the `DescribeCacheCluster`
    # request to retrieve information about the individual cache nodes.
    member show_cache_node_info : ::Bool, "ShowCacheNodeInfo",
      query: {key: "ShowCacheNodeInfo", kind: :scalar}

    # An optional flag that can be included in the `DescribeCacheCluster`
    # request to show only nodes (API/CLI: clusters) that are not members of
    # a replication group. In practice, this means Memcached and single node
    # Valkey or Redis OSS clusters.
    member show_cache_clusters_not_in_replication_groups : ::Bool, "ShowCacheClustersNotInReplicationGroups",
      query: {key: "ShowCacheClustersNotInReplicationGroups", kind: :scalar}

    define_shape_methods
  end

  # Represents the input of a `DescribeCacheEngineVersions` operation.
  class DescribeCacheEngineVersionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The cache engine to return. Valid values: `memcached` | `redis`
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # The cache engine version to return.
    #
    # Example: `1.4.14`
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The name of a specific cache parameter group family to return details
    # for.
    #
    # Valid values are: `memcached1.4` | `memcached1.5` | `memcached1.6` |
    # `redis2.6` | `redis2.8` | `redis3.2` | `redis4.0` | `redis5.0` |
    # `redis6.x` | `redis6.2` | `redis7` | `valkey7`
    #
    # Constraints:
    #
    # - Must be 1 to 255 alphanumeric characters
    # - First character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    member cache_parameter_group_family : ::String, "CacheParameterGroupFamily",
      query: {key: "CacheParameterGroupFamily", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # Default: 100
    #
    # Constraints: minimum 20; maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # If `true`, specifies that only the default version of the specified
    # engine or engine and major version combination is to be returned.
    member default_only : ::Bool, "DefaultOnly",
      query: {key: "DefaultOnly", kind: :scalar}

    define_shape_methods
  end

  # Represents the input of a `DescribeCacheParameterGroups` operation.
  class DescribeCacheParameterGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of a specific cache parameter group to return details for.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName",
      query: {key: "CacheParameterGroupName", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # Default: 100
    #
    # Constraints: minimum 20; maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # Represents the input of a `DescribeCacheParameters` operation.
  class DescribeCacheParametersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of a specific cache parameter group to return details for.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName", required: true,
      query: {key: "CacheParameterGroupName", kind: :scalar}

    # The parameter types to return.
    #
    # Valid values: `user` | `system` | `engine-default`
    member source : ::String, "Source",
      query: {key: "Source", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # Default: 100
    #
    # Constraints: minimum 20; maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # Represents the input of a `DescribeCacheSecurityGroups` operation.
  class DescribeCacheSecurityGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the cache security group to return details for.
    member cache_security_group_name : ::String, "CacheSecurityGroupName",
      query: {key: "CacheSecurityGroupName", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # Default: 100
    #
    # Constraints: minimum 20; maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # Represents the input of a `DescribeCacheSubnetGroups` operation.
  class DescribeCacheSubnetGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the cache subnet group to return details for.
    member cache_subnet_group_name : ::String, "CacheSubnetGroupName",
      query: {key: "CacheSubnetGroupName", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # Default: 100
    #
    # Constraints: minimum 20; maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # Represents the input of a `DescribeEngineDefaultParameters` operation.
  class DescribeEngineDefaultParametersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cache parameter group family.
    #
    # Valid values are: `memcached1.4` | `memcached1.5` | `memcached1.6` |
    # `redis2.6` | `redis2.8` | `redis3.2` | `redis4.0` | `redis5.0` |
    # `redis6.x` | `redis6.2` | `redis7`
    member cache_parameter_group_family : ::String, "CacheParameterGroupFamily", required: true,
      query: {key: "CacheParameterGroupFamily", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # Default: 100
    #
    # Constraints: minimum 20; maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeEngineDefaultParametersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member engine_defaults : AWS::ElastiCache::EngineDefaults, "EngineDefaults",
      xml_read: {name: "EngineDefaults", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `DescribeEvents` operation.
  class DescribeEventsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of the event source for which events are returned. If
    # not specified, all sources are included in the response.
    member source_identifier : ::String, "SourceIdentifier",
      query: {key: "SourceIdentifier", kind: :scalar}

    # The event source to retrieve events for. If no value is specified, all
    # events are returned.
    member source_type : (AWS::ElastiCache::SourceType | ::String), "SourceType",
      query: {key: "SourceType", kind: :scalar}

    # The beginning of the time interval to retrieve events for, specified
    # in ISO 8601 format.
    #
    # **Example:** 2017-03-30T07:03:49.555Z
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # The end of the time interval for which to retrieve events, specified
    # in ISO 8601 format.
    #
    # **Example:** 2017-03-30T07:03:49.555Z
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    # The number of minutes worth of events to retrieve.
    member duration : ::Int32, "Duration",
      query: {key: "Duration", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # Default: 100
    #
    # Constraints: minimum 20; maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeGlobalReplicationGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the Global datastore
    member global_replication_group_id : ::String, "GlobalReplicationGroupId",
      query: {key: "GlobalReplicationGroupId", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxRecords value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Returns the list of members that comprise the Global datastore.
    member show_member_info : ::Bool, "ShowMemberInfo",
      query: {key: "ShowMemberInfo", kind: :scalar}

    define_shape_methods
  end

  class DescribeGlobalReplicationGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by MaxRecords. >
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Indicates the slot configuration and global identifier for each slice
    # group.
    member global_replication_groups : ::Array(AWS::ElastiCache::GlobalReplicationGroup), "GlobalReplicationGroups",
      xml_read: {name: "GlobalReplicationGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents the input of a `DescribeReplicationGroups` operation.
  class DescribeReplicationGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier for the replication group to be described. This
    # parameter is not case sensitive.
    #
    # If you do not specify this parameter, information about all
    # replication groups is returned.
    member replication_group_id : ::String, "ReplicationGroupId",
      query: {key: "ReplicationGroupId", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # Default: 100
    #
    # Constraints: minimum 20; maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # Represents the input of a `DescribeReservedCacheNodes` operation.
  class DescribeReservedCacheNodesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The reserved cache node identifier filter value. Use this parameter to
    # show only the reservation that matches the specified reservation ID.
    member reserved_cache_node_id : ::String, "ReservedCacheNodeId",
      query: {key: "ReservedCacheNodeId", kind: :scalar}

    # The offering identifier filter value. Use this parameter to show only
    # purchased reservations matching the specified offering identifier.
    member reserved_cache_nodes_offering_id : ::String, "ReservedCacheNodesOfferingId",
      query: {key: "ReservedCacheNodesOfferingId", kind: :scalar}

    # The cache node type filter value. Use this parameter to show only
    # those reservations matching the specified cache node type.
    #
    # The following node types are supported by ElastiCache. Generally
    # speaking, the current generation types provide more memory and
    # computational power at lower cost when compared to their equivalent
    # previous generation counterparts.
    #
    # - General purpose: Current generation: **M7g node types**:
    #   `cache.m7g.large`, `cache.m7g.xlarge`, `cache.m7g.2xlarge`,
    #   `cache.m7g.4xlarge`, `cache.m7g.8xlarge`, `cache.m7g.12xlarge`,
    #   `cache.m7g.16xlarge` For region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **M6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.m6g.large`, `cache.m6g.xlarge`, `cache.m6g.2xlarge`,
    #   `cache.m6g.4xlarge`, `cache.m6g.8xlarge`, `cache.m6g.12xlarge`,
    #   `cache.m6g.16xlarge` **M5 node types:** `cache.m5.large`,
    #   `cache.m5.xlarge`, `cache.m5.2xlarge`, `cache.m5.4xlarge`,
    #   `cache.m5.12xlarge`, `cache.m5.24xlarge` **M4 node types:**
    #   `cache.m4.large`, `cache.m4.xlarge`, `cache.m4.2xlarge`,
    #   `cache.m4.4xlarge`, `cache.m4.10xlarge` **T4g node types**
    #   (available only for Redis OSS engine version 5.0.6 onward and
    #   Memcached engine version 1.5.16 onward): `cache.t4g.micro`,
    #   `cache.t4g.small`, `cache.t4g.medium` **T3 node types:**
    #   `cache.t3.micro`, `cache.t3.small`, `cache.t3.medium` **T2 node
    #   types:** `cache.t2.micro`, `cache.t2.small`, `cache.t2.medium`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **T1 node types:** `cache.t1.micro` **M1 node types:**
    #   `cache.m1.small`, `cache.m1.medium`, `cache.m1.large`,
    #   `cache.m1.xlarge` **M3 node types:** `cache.m3.medium`,
    #   `cache.m3.large`, `cache.m3.xlarge`, `cache.m3.2xlarge`
    #
    # Compute optimized:
    #
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **C1 node types:** `cache.c1.xlarge`
    #
    # Memory optimized:
    #
    # - Current generation: **R7g node types**: `cache.r7g.large`,
    #   `cache.r7g.xlarge`, `cache.r7g.2xlarge`, `cache.r7g.4xlarge`,
    #   `cache.r7g.8xlarge`, `cache.r7g.12xlarge`, `cache.r7g.16xlarge` For
    #   region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **R6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.r6g.large`, `cache.r6g.xlarge`, `cache.r6g.2xlarge`,
    #   `cache.r6g.4xlarge`, `cache.r6g.8xlarge`, `cache.r6g.12xlarge`,
    #   `cache.r6g.16xlarge` **R5 node types:** `cache.r5.large`,
    #   `cache.r5.xlarge`, `cache.r5.2xlarge`, `cache.r5.4xlarge`,
    #   `cache.r5.12xlarge`, `cache.r5.24xlarge` **R4 node types:**
    #   `cache.r4.large`, `cache.r4.xlarge`, `cache.r4.2xlarge`,
    #   `cache.r4.4xlarge`, `cache.r4.8xlarge`, `cache.r4.16xlarge`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **M2 node types:** `cache.m2.xlarge`, `cache.m2.2xlarge`,
    #   `cache.m2.4xlarge` **R3 node types:** `cache.r3.large`,
    #   `cache.r3.xlarge`, `cache.r3.2xlarge`, `cache.r3.4xlarge`,
    #   `cache.r3.8xlarge`
    #
    # **Additional node type info**
    #
    # - All current generation instance types are created in Amazon VPC by
    #   default.
    # - Valkey or Redis OSS append-only files (AOF) are not supported for T1
    #   or T2 instances.
    # - Valkey or Redis OSS Multi-AZ with automatic failover is not
    #   supported on T1 instances.
    # - The configuration variables `appendonly` and `appendfsync` are not
    #   supported on Valkey, or on Redis OSS version 2.8.22 and later.
    member cache_node_type : ::String, "CacheNodeType",
      query: {key: "CacheNodeType", kind: :scalar}

    # The duration filter value, specified in years or seconds. Use this
    # parameter to show only reservations for this duration.
    #
    # Valid Values: `1 | 3 | 31536000 | 94608000`
    member duration : ::String, "Duration",
      query: {key: "Duration", kind: :scalar}

    # The product description filter value. Use this parameter to show only
    # those reservations matching the specified product description.
    member product_description : ::String, "ProductDescription",
      query: {key: "ProductDescription", kind: :scalar}

    # The offering type filter value. Use this parameter to show only the
    # available offerings matching the specified offering type.
    #
    # Valid values: `"Light Utilization"|"Medium Utilization"|"Heavy
    # Utilization"|"All Upfront"|"Partial Upfront"| "No Upfront"`
    member offering_type : ::String, "OfferingType",
      query: {key: "OfferingType", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # Default: 100
    #
    # Constraints: minimum 20; maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # Represents the input of a `DescribeReservedCacheNodesOfferings`
  # operation.
  class DescribeReservedCacheNodesOfferingsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The offering identifier filter value. Use this parameter to show only
    # the available offering that matches the specified reservation
    # identifier.
    #
    # Example: `438012d3-4052-4cc7-b2e3-8d3372e0e706`
    member reserved_cache_nodes_offering_id : ::String, "ReservedCacheNodesOfferingId",
      query: {key: "ReservedCacheNodesOfferingId", kind: :scalar}

    # The cache node type filter value. Use this parameter to show only the
    # available offerings matching the specified cache node type.
    #
    # The following node types are supported by ElastiCache. Generally
    # speaking, the current generation types provide more memory and
    # computational power at lower cost when compared to their equivalent
    # previous generation counterparts.
    #
    # - General purpose: Current generation: **M7g node types**:
    #   `cache.m7g.large`, `cache.m7g.xlarge`, `cache.m7g.2xlarge`,
    #   `cache.m7g.4xlarge`, `cache.m7g.8xlarge`, `cache.m7g.12xlarge`,
    #   `cache.m7g.16xlarge` For region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **M6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.m6g.large`, `cache.m6g.xlarge`, `cache.m6g.2xlarge`,
    #   `cache.m6g.4xlarge`, `cache.m6g.8xlarge`, `cache.m6g.12xlarge`,
    #   `cache.m6g.16xlarge` **M5 node types:** `cache.m5.large`,
    #   `cache.m5.xlarge`, `cache.m5.2xlarge`, `cache.m5.4xlarge`,
    #   `cache.m5.12xlarge`, `cache.m5.24xlarge` **M4 node types:**
    #   `cache.m4.large`, `cache.m4.xlarge`, `cache.m4.2xlarge`,
    #   `cache.m4.4xlarge`, `cache.m4.10xlarge` **T4g node types**
    #   (available only for Redis OSS engine version 5.0.6 onward and
    #   Memcached engine version 1.5.16 onward): `cache.t4g.micro`,
    #   `cache.t4g.small`, `cache.t4g.medium` **T3 node types:**
    #   `cache.t3.micro`, `cache.t3.small`, `cache.t3.medium` **T2 node
    #   types:** `cache.t2.micro`, `cache.t2.small`, `cache.t2.medium`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **T1 node types:** `cache.t1.micro` **M1 node types:**
    #   `cache.m1.small`, `cache.m1.medium`, `cache.m1.large`,
    #   `cache.m1.xlarge` **M3 node types:** `cache.m3.medium`,
    #   `cache.m3.large`, `cache.m3.xlarge`, `cache.m3.2xlarge`
    #
    # Compute optimized:
    #
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **C1 node types:** `cache.c1.xlarge`
    #
    # Memory optimized:
    #
    # - Current generation: **R7g node types**: `cache.r7g.large`,
    #   `cache.r7g.xlarge`, `cache.r7g.2xlarge`, `cache.r7g.4xlarge`,
    #   `cache.r7g.8xlarge`, `cache.r7g.12xlarge`, `cache.r7g.16xlarge` For
    #   region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **R6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.r6g.large`, `cache.r6g.xlarge`, `cache.r6g.2xlarge`,
    #   `cache.r6g.4xlarge`, `cache.r6g.8xlarge`, `cache.r6g.12xlarge`,
    #   `cache.r6g.16xlarge` **R5 node types:** `cache.r5.large`,
    #   `cache.r5.xlarge`, `cache.r5.2xlarge`, `cache.r5.4xlarge`,
    #   `cache.r5.12xlarge`, `cache.r5.24xlarge` **R4 node types:**
    #   `cache.r4.large`, `cache.r4.xlarge`, `cache.r4.2xlarge`,
    #   `cache.r4.4xlarge`, `cache.r4.8xlarge`, `cache.r4.16xlarge`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **M2 node types:** `cache.m2.xlarge`, `cache.m2.2xlarge`,
    #   `cache.m2.4xlarge` **R3 node types:** `cache.r3.large`,
    #   `cache.r3.xlarge`, `cache.r3.2xlarge`, `cache.r3.4xlarge`,
    #   `cache.r3.8xlarge`
    #
    # **Additional node type info**
    #
    # - All current generation instance types are created in Amazon VPC by
    #   default.
    # - Valkey or Redis OSS append-only files (AOF) are not supported for T1
    #   or T2 instances.
    # - Valkey or Redis OSS Multi-AZ with automatic failover is not
    #   supported on T1 instances.
    # - The configuration variables `appendonly` and `appendfsync` are not
    #   supported on Valkey, or on Redis OSS version 2.8.22 and later.
    member cache_node_type : ::String, "CacheNodeType",
      query: {key: "CacheNodeType", kind: :scalar}

    # Duration filter value, specified in years or seconds. Use this
    # parameter to show only reservations for a given duration.
    #
    # Valid Values: `1 | 3 | 31536000 | 94608000`
    member duration : ::String, "Duration",
      query: {key: "Duration", kind: :scalar}

    # The product description filter value. Use this parameter to show only
    # the available offerings matching the specified product description.
    member product_description : ::String, "ProductDescription",
      query: {key: "ProductDescription", kind: :scalar}

    # The offering type filter value. Use this parameter to show only the
    # available offerings matching the specified offering type.
    #
    # Valid Values: `"Light Utilization"|"Medium Utilization"|"Heavy
    # Utilization" |"All Upfront"|"Partial Upfront"| "No Upfront"`
    member offering_type : ::String, "OfferingType",
      query: {key: "OfferingType", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # Default: 100
    #
    # Constraints: minimum 20; maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeServerlessCacheSnapshotsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of serverless cache. If this parameter is specified,
    # only snapshots associated with that specific serverless cache are
    # described. Available for Valkey, Redis OSS and Serverless Memcached
    # only.
    member serverless_cache_name : ::String, "ServerlessCacheName",
      query: {key: "ServerlessCacheName", kind: :scalar}

    # The identifier of the serverless cache’s snapshot. If this parameter
    # is specified, only this snapshot is described. Available for Valkey,
    # Redis OSS and Serverless Memcached only.
    member serverless_cache_snapshot_name : ::String, "ServerlessCacheSnapshotName",
      query: {key: "ServerlessCacheSnapshotName", kind: :scalar}

    # The type of snapshot that is being described. Available for Valkey,
    # Redis OSS and Serverless Memcached only.
    member snapshot_type : ::String, "SnapshotType",
      query: {key: "SnapshotType", kind: :scalar}

    # An optional marker returned from a prior request to support pagination
    # of results from this operation. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by max-results. Available for Valkey, Redis OSS and
    # Serverless Memcached only.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified max-results value, a market is
    # included in the response so that remaining results can be retrieved.
    # Available for Valkey, Redis OSS and Serverless Memcached only.The
    # default is 50. The Validation Constraints are a maximum of 50.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    define_shape_methods
  end

  class DescribeServerlessCacheSnapshotsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional marker returned from a prior request to support pagination
    # of results from this operation. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by max-results. Available for Valkey, Redis OSS and
    # Serverless Memcached only.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    # The serverless caches snapshots associated with a given description
    # request. Available for Valkey, Redis OSS and Serverless Memcached
    # only.
    member serverless_cache_snapshots : ::Array(AWS::ElastiCache::ServerlessCacheSnapshot), "ServerlessCacheSnapshots",
      xml_read: {name: "ServerlessCacheSnapshots", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeServerlessCachesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier for the serverless cache. If this parameter is
    # specified, only information about that specific serverless cache is
    # returned. Default: NULL
    member serverless_cache_name : ::String, "ServerlessCacheName",
      query: {key: "ServerlessCacheName", kind: :scalar}

    # The maximum number of records in the response. If more records exist
    # than the specified max-records value, the next token is included in
    # the response so that remaining results can be retrieved. The default
    # is 50.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    # An optional marker returned from a prior request to support pagination
    # of results from this operation. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by MaxResults.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  class DescribeServerlessCachesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional marker returned from a prior request to support pagination
    # of results from this operation. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by MaxResults.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    # The serverless caches associated with a given description request.
    member serverless_caches : ::Array(AWS::ElastiCache::ServerlessCache), "ServerlessCaches",
      xml_read: {name: "ServerlessCaches", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeServiceUpdatesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The unique ID of the service update
    member service_update_name : ::String, "ServiceUpdateName",
      query: {key: "ServiceUpdateName", kind: :scalar}

    # The status of the service update
    member service_update_status : ::Array((AWS::ElastiCache::ServiceUpdateStatus | ::String)), "ServiceUpdateStatus",
      query: {key: "ServiceUpdateStatus", kind: :list}

    # The maximum number of records to include in the response
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # Represents the output of a `DescribeSnapshots` operation.
  class DescribeSnapshotsListMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of snapshots. Each item in the list contains detailed
    # information about one snapshot.
    member snapshots : ::Array(AWS::ElastiCache::Snapshot), "Snapshots",
      xml_read: {name: "Snapshots", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents the input of a `DescribeSnapshotsMessage` operation.
  class DescribeSnapshotsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A user-supplied replication group identifier. If this parameter is
    # specified, only snapshots associated with that specific replication
    # group are described.
    member replication_group_id : ::String, "ReplicationGroupId",
      query: {key: "ReplicationGroupId", kind: :scalar}

    # A user-supplied cluster identifier. If this parameter is specified,
    # only snapshots associated with that specific cluster are described.
    member cache_cluster_id : ::String, "CacheClusterId",
      query: {key: "CacheClusterId", kind: :scalar}

    # A user-supplied name of the snapshot. If this parameter is specified,
    # only this snapshot are described.
    member snapshot_name : ::String, "SnapshotName",
      query: {key: "SnapshotName", kind: :scalar}

    # If set to `system`, the output shows snapshots that were automatically
    # created by ElastiCache. If set to `user` the output shows snapshots
    # that were manually created. If omitted, the output shows both
    # automatically and manually created snapshots.
    member snapshot_source : ::String, "SnapshotSource",
      query: {key: "SnapshotSource", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    #
    # Default: 50
    #
    # Constraints: minimum 20; maximum 50.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # A Boolean value which if true, the node group (shard) configuration is
    # included in the snapshot description.
    member show_node_group_config : ::Bool, "ShowNodeGroupConfig",
      query: {key: "ShowNodeGroupConfig", kind: :scalar}

    define_shape_methods
  end

  class DescribeUpdateActionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The unique ID of the service update
    member service_update_name : ::String, "ServiceUpdateName",
      query: {key: "ServiceUpdateName", kind: :scalar}

    # The replication group IDs
    member replication_group_ids : ::Array(::String), "ReplicationGroupIds",
      query: {key: "ReplicationGroupIds", kind: :list}

    # The cache cluster IDs
    member cache_cluster_ids : ::Array(::String), "CacheClusterIds",
      query: {key: "CacheClusterIds", kind: :list}

    # The Elasticache engine to which the update applies. Either Valkey,
    # Redis OSS or Memcached.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # The status of the service update
    member service_update_status : ::Array((AWS::ElastiCache::ServiceUpdateStatus | ::String)), "ServiceUpdateStatus",
      query: {key: "ServiceUpdateStatus", kind: :list}

    # The range of time specified to search for service updates that are in
    # available status
    member service_update_time_range : AWS::ElastiCache::TimeRangeFilter, "ServiceUpdateTimeRange",
      query: {key: "ServiceUpdateTimeRange", kind: :nested}

    # The status of the update action.
    member update_action_status : ::Array((AWS::ElastiCache::UpdateActionStatus | ::String)), "UpdateActionStatus",
      query: {key: "UpdateActionStatus", kind: :list}

    # Dictates whether to include node level update status in the response
    member show_node_level_update_status : ::Bool, "ShowNodeLevelUpdateStatus",
      query: {key: "ShowNodeLevelUpdateStatus", kind: :scalar}

    # The maximum number of records to include in the response
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeUserGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the user group.
    member user_group_id : ::String, "UserGroupId",
      query: {key: "UserGroupId", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxRecords value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by MaxRecords. >
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeUserGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Returns a list of user groups.
    member user_groups : ::Array(AWS::ElastiCache::UserGroup), "UserGroups",
      xml_read: {name: "UserGroups", kind: :list, elem: :struct}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by MaxRecords.>
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class DescribeUsersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The engine.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # The ID of the user.
    member user_id : ::String, "UserId",
      query: {key: "UserId", kind: :scalar}

    # Filter to determine the list of User IDs to return.
    member filters : ::Array(AWS::ElastiCache::Filter), "Filters",
      query: {key: "Filters", kind: :list}

    # The maximum number of records to include in the response. If more
    # records exist than the specified MaxRecords value, a marker is
    # included in the response so that the remaining results can be
    # retrieved.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by MaxRecords. >
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeUsersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of users.
    member users : ::Array(AWS::ElastiCache::User), "Users",
      xml_read: {name: "Users", kind: :list, elem: :struct}

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by MaxRecords. >
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # Configuration details of either a CloudWatch Logs destination or Kinesis
  # Data Firehose destination.
  class DestinationDetails
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The configuration details of the CloudWatch Logs destination.
    member cloud_watch_logs_details : AWS::ElastiCache::CloudWatchLogsDestinationDetails, "CloudWatchLogsDetails",
      query: {key: "CloudWatchLogsDetails", kind: :nested},
      xml_read: {name: "CloudWatchLogsDetails", kind: :struct}

    # The configuration details of the Kinesis Data Firehose destination.
    member kinesis_firehose_details : AWS::ElastiCache::KinesisFirehoseDestinationDetails, "KinesisFirehoseDetails",
      query: {key: "KinesisFirehoseDetails", kind: :nested},
      xml_read: {name: "KinesisFirehoseDetails", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::DestinationType, DestinationType,
    {CloudWatchLogs, "cloudwatch-logs", ""},
    {KinesisFirehose, "kinesis-firehose", ""},
  )

  class DisassociateGlobalReplicationGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Global datastore
    member global_replication_group_id : ::String, "GlobalReplicationGroupId", required: true,
      query: {key: "GlobalReplicationGroupId", kind: :scalar}

    # **Required.**
    # The name of the secondary cluster you wish to remove from the Global
    # datastore
    member replication_group_id : ::String, "ReplicationGroupId", required: true,
      query: {key: "ReplicationGroupId", kind: :scalar}

    # **Required.**
    # The Amazon region of secondary cluster you wish to remove from the
    # Global datastore
    member replication_group_region : ::String, "ReplicationGroupRegion", required: true,
      query: {key: "ReplicationGroupRegion", kind: :scalar}

    define_shape_methods
  end

  class DisassociateGlobalReplicationGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_replication_group : AWS::ElastiCache::GlobalReplicationGroup, "GlobalReplicationGroup",
      xml_read: {name: "GlobalReplicationGroup", kind: :struct}

    define_shape_methods
  end

  # A user with this username already exists.
  class DuplicateUserNameFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::Durability, Durability,
    {Default, "default", ""},
    {Async, "async", ""},
    {Sync, "sync", ""},
    {Disabled, "disabled", ""},
  )

  # Provides ownership and status information for an Amazon EC2 security
  # group.
  class EC2SecurityGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status of the Amazon EC2 security group.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The name of the Amazon EC2 security group.
    member ec2_security_group_name : ::String, "EC2SecurityGroupName",
      xml_read: {name: "EC2SecurityGroupName", kind: :read_text}

    # The Amazon account ID of the Amazon EC2 security group owner.
    member ec2_security_group_owner_id : ::String, "EC2SecurityGroupOwnerId",
      xml_read: {name: "EC2SecurityGroupOwnerId", kind: :read_text}

    define_shape_methods
  end

  # The configuration for the number of ElastiCache Processing Units (ECPU)
  # the cache can consume per second.
  class ECPUPerSecond
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The configuration for the maximum number of ECPUs the cache can
    # consume per second.
    member maximum : ::Int32, "Maximum",
      query: {key: "Maximum", kind: :scalar},
      xml_read: {name: "Maximum", kind: :read_i32}

    # The configuration for the minimum number of ECPUs the cache should be
    # able consume per second.
    member minimum : ::Int32, "Minimum",
      query: {key: "Minimum", kind: :scalar},
      xml_read: {name: "Minimum", kind: :read_i32}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::EffectiveDurability, EffectiveDurability,
    {Async, "async", ""},
    {Sync, "sync", ""},
    {Disabled, "disabled", ""},
  )

  # Represents the information required for client programs to connect to a
  # cache node. This value is read-only.
  class Endpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The DNS hostname of the cache node.
    member address : ::String, "Address",
      xml_read: {name: "Address", kind: :read_text}

    # The port number that the cache engine is listening on.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    define_shape_methods
  end

  # Represents the output of a `DescribeEngineDefaultParameters` operation.
  class EngineDefaults
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the name of the cache parameter group family to which the
    # engine default parameters apply.
    #
    # Valid values are: `memcached1.4` | `memcached1.5` | `memcached1.6` |
    # `redis2.6` | `redis2.8` | `redis3.2` | `redis4.0` | `redis5.0` |
    # `redis6.0` | `redis6.x` | `redis7`
    member cache_parameter_group_family : ::String, "CacheParameterGroupFamily",
      xml_read: {name: "CacheParameterGroupFamily", kind: :read_text}

    # Provides an identifier to allow retrieval of paginated results.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Contains a list of engine default parameters.
    member parameters : ::Array(AWS::ElastiCache::Parameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    # A list of parameters specific to a particular cache node type. Each
    # element in the list contains detailed information about one parameter.
    member cache_node_type_specific_parameters : ::Array(AWS::ElastiCache::CacheNodeTypeSpecificParameter), "CacheNodeTypeSpecificParameters",
      xml_read: {name: "CacheNodeTypeSpecificParameters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents a single occurrence of something interesting within the
  # system. Some examples of events are creating a cluster, adding or
  # removing a cache node, or rebooting a node.
  class Event
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier for the source of the event. For example, if the event
    # occurred at the cluster level, the identifier would be the name of the
    # cluster.
    member source_identifier : ::String, "SourceIdentifier",
      xml_read: {name: "SourceIdentifier", kind: :read_text}

    # Specifies the origin of this event - a cluster, a parameter group, a
    # security group, etc.
    member source_type : (AWS::ElastiCache::SourceType | ::String), "SourceType",
      xml_read: {name: "SourceType", kind: :enum}

    # The text of the event.
    member message : ::String, "Message",
      xml_read: {name: "Message", kind: :read_text}

    # The date and time when the event occurred.
    member date : ::Time, "Date",
      xml_read: {name: "Date", kind: :read_time}

    define_shape_methods
  end

  # Represents the output of a `DescribeEvents` operation.
  class EventsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides an identifier to allow retrieval of paginated results.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of events. Each element in the list contains detailed
    # information about one event.
    member events : ::Array(AWS::ElastiCache::Event), "Events",
      xml_read: {name: "Events", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ExportServerlessCacheSnapshotRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the serverless cache snapshot to be exported to S3.
    # Available for Valkey and Redis OSS only.
    member serverless_cache_snapshot_name : ::String, "ServerlessCacheSnapshotName", required: true,
      query: {key: "ServerlessCacheSnapshotName", kind: :scalar}

    # **Required.**
    # Name of the Amazon S3 bucket to export the snapshot to. The Amazon S3
    # bucket must also be in same region as the snapshot. Available for
    # Valkey and Redis OSS only.
    member s3_bucket_name : ::String, "S3BucketName", required: true,
      query: {key: "S3BucketName", kind: :scalar}

    define_shape_methods
  end

  class ExportServerlessCacheSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The state of a serverless cache at a specific point in time, to the
    # millisecond. Available for Valkey, Redis OSS and Serverless Memcached
    # only.
    member serverless_cache_snapshot : AWS::ElastiCache::ServerlessCacheSnapshot, "ServerlessCacheSnapshot",
      xml_read: {name: "ServerlessCacheSnapshot", kind: :struct}

    define_shape_methods
  end

  class FailoverGlobalReplicationGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Global datastore
    member global_replication_group_id : ::String, "GlobalReplicationGroupId", required: true,
      query: {key: "GlobalReplicationGroupId", kind: :scalar}

    # **Required.**
    # The Amazon region of the primary cluster of the Global datastore
    member primary_region : ::String, "PrimaryRegion", required: true,
      query: {key: "PrimaryRegion", kind: :scalar}

    # **Required.**
    # The name of the primary replication group
    member primary_replication_group_id : ::String, "PrimaryReplicationGroupId", required: true,
      query: {key: "PrimaryReplicationGroupId", kind: :scalar}

    define_shape_methods
  end

  class FailoverGlobalReplicationGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_replication_group : AWS::ElastiCache::GlobalReplicationGroup, "GlobalReplicationGroup",
      xml_read: {name: "GlobalReplicationGroup", kind: :struct}

    define_shape_methods
  end

  # Used to streamline results of a search based on the property being
  # filtered.
  class Filter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The property being filtered. For example, UserId.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar}

    # **Required.**
    # The property values to filter on. For example, "user-123".
    member values : ::Array(::String), "Values", required: true,
      query: {key: "Values", kind: :list}

    define_shape_methods
  end

  # Indicates the slot configuration and global identifier for a slice
  # group.
  class GlobalNodeGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the global node group
    member global_node_group_id : ::String, "GlobalNodeGroupId",
      xml_read: {name: "GlobalNodeGroupId", kind: :read_text}

    # The keyspace for this node group
    member slots : ::String, "Slots",
      xml_read: {name: "Slots", kind: :read_text}

    define_shape_methods
  end

  # Consists of a primary cluster that accepts writes and an associated
  # secondary cluster that resides in a different Amazon region. The
  # secondary cluster accepts only reads. The primary cluster automatically
  # replicates updates to the secondary cluster.
  #
  # - The **GlobalReplicationGroupIdSuffix** represents the name of the
  #   Global datastore, which is what you use to associate a secondary
  #   cluster.
  class GlobalReplicationGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Global datastore
    member global_replication_group_id : ::String, "GlobalReplicationGroupId",
      xml_read: {name: "GlobalReplicationGroupId", kind: :read_text}

    # The optional description of the Global datastore
    member global_replication_group_description : ::String, "GlobalReplicationGroupDescription",
      xml_read: {name: "GlobalReplicationGroupDescription", kind: :read_text}

    # The status of the Global datastore
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The cache node type of the Global datastore
    member cache_node_type : ::String, "CacheNodeType",
      xml_read: {name: "CacheNodeType", kind: :read_text}

    # The ElastiCache engine. For Valkey or Redis OSS only.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The ElastiCache engine version.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The replication groups that comprise the Global datastore.
    member members : ::Array(AWS::ElastiCache::GlobalReplicationGroupMember), "Members",
      xml_read: {name: "Members", kind: :list, elem: :struct}

    # A flag that indicates whether the Global datastore is cluster enabled.
    member cluster_enabled : ::Bool, "ClusterEnabled",
      xml_read: {name: "ClusterEnabled", kind: :read_bool}

    # Indicates the slot configuration and global identifier for each slice
    # group.
    member global_node_groups : ::Array(AWS::ElastiCache::GlobalNodeGroup), "GlobalNodeGroups",
      xml_read: {name: "GlobalNodeGroups", kind: :list, elem: :struct}

    # A flag that enables using an `AuthToken` (password) when issuing
    # Valkey or Redis OSS commands.
    #
    # Default: `false`
    member auth_token_enabled : ::Bool, "AuthTokenEnabled",
      xml_read: {name: "AuthTokenEnabled", kind: :read_bool}

    # A flag that enables in-transit encryption when set to true.
    #
    # **Required:** Only available when creating a replication group in an
    # Amazon VPC using Redis OSS version `3.2.6`, `4.x` or later.
    member transit_encryption_enabled : ::Bool, "TransitEncryptionEnabled",
      xml_read: {name: "TransitEncryptionEnabled", kind: :read_bool}

    # A flag that enables encryption at rest when set to `true`.
    #
    # You cannot modify the value of `AtRestEncryptionEnabled` after the
    # replication group is created. To enable encryption at rest on a
    # replication group you must set `AtRestEncryptionEnabled` to `true`
    # when you create the replication group.
    #
    # **Required:** Only available when creating a replication group in an
    # Amazon VPC using Redis OSS version `3.2.6`, `4.x` or later.
    member at_rest_encryption_enabled : ::Bool, "AtRestEncryptionEnabled",
      xml_read: {name: "AtRestEncryptionEnabled", kind: :read_bool}

    # The ARN (Amazon Resource Name) of the global replication group.
    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    define_shape_methods
  end

  # The Global datastore name already exists.
  class GlobalReplicationGroupAlreadyExistsFault < ServiceError
    query_error
  end

  # The name of the Global datastore and role of this replication group in
  # the Global datastore.
  class GlobalReplicationGroupInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Global datastore
    member global_replication_group_id : ::String, "GlobalReplicationGroupId",
      xml_read: {name: "GlobalReplicationGroupId", kind: :read_text}

    # The role of the replication group in a Global datastore. Can be
    # primary or secondary.
    member global_replication_group_member_role : ::String, "GlobalReplicationGroupMemberRole",
      xml_read: {name: "GlobalReplicationGroupMemberRole", kind: :read_text}

    define_shape_methods
  end

  # A member of a Global datastore. It contains the Replication Group Id,
  # the Amazon region and the role of the replication group.
  class GlobalReplicationGroupMember
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The replication group id of the Global datastore member.
    member replication_group_id : ::String, "ReplicationGroupId",
      xml_read: {name: "ReplicationGroupId", kind: :read_text}

    # The Amazon region of the Global datastore member.
    member replication_group_region : ::String, "ReplicationGroupRegion",
      xml_read: {name: "ReplicationGroupRegion", kind: :read_text}

    # Indicates the role of the replication group, primary or secondary.
    member role : ::String, "Role",
      xml_read: {name: "Role", kind: :read_text}

    # Indicates whether automatic failover is enabled for the replication
    # group.
    member automatic_failover : (AWS::ElastiCache::AutomaticFailoverStatus | ::String), "AutomaticFailover",
      xml_read: {name: "AutomaticFailover", kind: :enum}

    # The status of the membership of the replication group.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end

  # The Global datastore does not exist
  class GlobalReplicationGroupNotFoundFault < ServiceError
    query_error
  end

  class IncreaseNodeGroupsInGlobalReplicationGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Global datastore
    member global_replication_group_id : ::String, "GlobalReplicationGroupId", required: true,
      query: {key: "GlobalReplicationGroupId", kind: :scalar}

    # **Required.**
    # Total number of node groups you want
    member node_group_count : ::Int32, "NodeGroupCount", required: true,
      query: {key: "NodeGroupCount", kind: :scalar}

    # Describes the replication group IDs, the Amazon regions where they are
    # stored and the shard configuration for each that comprise the Global
    # datastore
    member regional_configurations : ::Array(AWS::ElastiCache::RegionalConfiguration), "RegionalConfigurations",
      query: {key: "RegionalConfigurations", kind: :list, member_name: "RegionalConfiguration"}

    # **Required.**
    # Indicates that the process begins immediately. At present, the only
    # permitted value for this parameter is true.
    member apply_immediately : ::Bool, "ApplyImmediately", required: true,
      query: {key: "ApplyImmediately", kind: :scalar}

    define_shape_methods
  end

  class IncreaseNodeGroupsInGlobalReplicationGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_replication_group : AWS::ElastiCache::GlobalReplicationGroup, "GlobalReplicationGroup",
      xml_read: {name: "GlobalReplicationGroup", kind: :struct}

    define_shape_methods
  end

  class IncreaseReplicaCountMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The id of the replication group to which you want to add replica
    # nodes.
    member replication_group_id : ::String, "ReplicationGroupId", required: true,
      query: {key: "ReplicationGroupId", kind: :scalar}

    # The number of read replica nodes you want at the completion of this
    # operation. For Valkey or Redis OSS (cluster mode disabled) replication
    # groups, this is the number of replica nodes in the replication group.
    # For Valkey or Redis OSS (cluster mode enabled) replication groups,
    # this is the number of replica nodes in each of the replication group's
    # node groups.
    member new_replica_count : ::Int32, "NewReplicaCount",
      query: {key: "NewReplicaCount", kind: :scalar}

    # A list of `ConfigureShard` objects that can be used to configure each
    # shard in a Valkey or Redis OSS (cluster mode enabled) replication
    # group. The `ConfigureShard` has three members: `NewReplicaCount`,
    # `NodeGroupId`, and `PreferredAvailabilityZones`.
    member replica_configuration : ::Array(AWS::ElastiCache::ConfigureShard), "ReplicaConfiguration",
      query: {key: "ReplicaConfiguration", kind: :list, member_name: "ConfigureShard"}

    # **Required.**
    # If `True`, the number of replica nodes is increased immediately.
    # `ApplyImmediately=False` is not currently supported.
    member apply_immediately : ::Bool, "ApplyImmediately", required: true,
      query: {key: "ApplyImmediately", kind: :scalar}

    define_shape_methods
  end

  class IncreaseReplicaCountResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member replication_group : AWS::ElastiCache::ReplicationGroup, "ReplicationGroup",
      xml_read: {name: "ReplicationGroup", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::InputAuthenticationType, InputAuthenticationType,
    {Password, "password", ""},
    {NoPassword, "no-password-required", ""},
    {Iam, "iam", ""},
  )

  # The requested cache node type is not available in the specified
  # Availability Zone. For more information, see
  # [InsufficientCacheClusterCapacity](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/ErrorMessages.html#ErrorMessages.INSUFFICIENT_CACHE_CLUSTER_CAPACITY)
  # in the ElastiCache User Guide.
  class InsufficientCacheClusterCapacityFault < ServiceError
    query_error
  end

  # An integration configured on the serverless cache, and its current
  # status. ElastiCache supports DynamoDB integration.
  class Integration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The integration type. ElastiCache supports `dynamodb`.
    member integration_type : (AWS::ElastiCache::IntegrationType | ::String), "IntegrationType",
      xml_read: {name: "IntegrationType", kind: :enum}

    # The current status of the integration. Valid values are:
    #
    # - `enabled` – The integration is enabled.
    # - `disabled` – The integration is disabled.
    member status : (AWS::ElastiCache::IntegrationStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    define_shape_methods
  end

  # Specifies an integration to enable on the serverless cache when you
  # create it.
  class IntegrationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The integration type to enable. Must be `dynamodb`.
    member integration_type : (AWS::ElastiCache::IntegrationType | ::String), "IntegrationType",
      query: {key: "IntegrationType", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::IntegrationStatus, IntegrationStatus,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
    {Enabling, "enabling", ""},
    {Disabling, "disabling", ""},
    {Failed, "failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::IntegrationType, IntegrationType,
    {Dynamodb, "dynamodb", ""},
  )

  # The requested Amazon Resource Name (ARN) does not refer to an existing
  # resource.
  class InvalidARNFault < ServiceError
    query_error
  end

  # The requested cluster is not in the `available` state.
  class InvalidCacheClusterStateFault < ServiceError
    query_error
  end

  # The current state of the cache parameter group does not allow the
  # requested operation to occur.
  class InvalidCacheParameterGroupStateFault < ServiceError
    query_error
  end

  # The current state of the cache security group does not allow deletion.
  class InvalidCacheSecurityGroupStateFault < ServiceError
    query_error
  end

  # You must enter valid credentials.
  class InvalidCredentialsException < ServiceError
    query_error
  end

  # The Global datastore is not available or in primary-only state.
  class InvalidGlobalReplicationGroupStateFault < ServiceError
    query_error
  end

  # The KMS key supplied is not valid.
  class InvalidKMSKeyFault < ServiceError
    query_error
  end

  # Two or more incompatible parameters were specified.
  class InvalidParameterCombinationException < ServiceError
    query_error
  end

  # The value for a parameter is invalid.
  class InvalidParameterValueException < ServiceError
    query_error
  end

  # The requested replication group is not in the `available` state.
  class InvalidReplicationGroupStateFault < ServiceError
    query_error
  end

  # The state of the serverless cache snapshot was not received. Available
  # for Valkey, Redis OSS and Serverless Memcached only.
  class InvalidServerlessCacheSnapshotStateFault < ServiceError
    query_error
  end

  # The account for these credentials is not currently active.
  class InvalidServerlessCacheStateFault < ServiceError
    query_error
  end

  # The current state of the snapshot does not allow the requested operation
  # to occur.
  class InvalidSnapshotStateFault < ServiceError
    query_error
  end

  # An invalid subnet identifier was specified.
  class InvalidSubnet < ServiceError
    query_error
  end

  # The user group is not in an active state.
  class InvalidUserGroupStateFault < ServiceError
    query_error
  end

  # The user is not in active state.
  class InvalidUserStateFault < ServiceError
    query_error
  end

  # The VPC network is in an invalid state.
  class InvalidVPCNetworkStateFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::IpDiscovery, IpDiscovery,
    {Ipv4, "ipv4", ""},
    {Ipv6, "ipv6", ""},
  )

  # The configuration details of the Kinesis Data Firehose destination.
  class KinesisFirehoseDestinationDetails
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Kinesis Data Firehose delivery stream.
    member delivery_stream : ::String, "DeliveryStream",
      query: {key: "DeliveryStream", kind: :scalar},
      xml_read: {name: "DeliveryStream", kind: :read_text}

    define_shape_methods
  end

  # The input parameters for the `ListAllowedNodeTypeModifications`
  # operation.
  class ListAllowedNodeTypeModificationsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the cluster you want to scale up to a larger node
    # instanced type. ElastiCache uses the cluster id to identify the
    # current node type of this cluster and from that to create a list of
    # node types you can scale up to.
    #
    # **Important:**
    #
    # You must provide a value for either the `CacheClusterId` or the
    # `ReplicationGroupId`.
    member cache_cluster_id : ::String, "CacheClusterId",
      query: {key: "CacheClusterId", kind: :scalar}

    # The name of the replication group want to scale up to a larger node
    # type. ElastiCache uses the replication group id to identify the
    # current node type being used by this replication group, and from that
    # to create a list of node types you can scale up to.
    #
    # **Important:**
    #
    # You must provide a value for either the `CacheClusterId` or the
    # `ReplicationGroupId`.
    member replication_group_id : ::String, "ReplicationGroupId",
      query: {key: "ReplicationGroupId", kind: :scalar}

    define_shape_methods
  end

  # The input parameters for the `ListTagsForResource` operation.
  class ListTagsForResourceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which you want the
    # list of tags, for example
    # `arn:aws:elasticache:us-west-2:0123456789:cluster:myCluster` or
    # `arn:aws:elasticache:us-west-2:0123456789:snapshot:mySnapshot`.
    #
    # For more information about ARNs, see [Amazon Resource Names (ARNs) and
    # Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member resource_name : ::String, "ResourceName", required: true,
      query: {key: "ResourceName", kind: :scalar}

    define_shape_methods
  end

  # Returns the destination, format and type of the logs.
  class LogDeliveryConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Refers to [slow-log](https://redis.io/commands/slowlog) or engine-log.
    member log_type : (AWS::ElastiCache::LogType | ::String), "LogType",
      xml_read: {name: "LogType", kind: :enum}

    # Returns the destination type, either `cloudwatch-logs` or
    # `kinesis-firehose`.
    member destination_type : (AWS::ElastiCache::DestinationType | ::String), "DestinationType",
      xml_read: {name: "DestinationType", kind: :enum}

    # Configuration details of either a CloudWatch Logs destination or
    # Kinesis Data Firehose destination.
    member destination_details : AWS::ElastiCache::DestinationDetails, "DestinationDetails",
      xml_read: {name: "DestinationDetails", kind: :struct}

    # Returns the log format, either JSON or TEXT.
    member log_format : (AWS::ElastiCache::LogFormat | ::String), "LogFormat",
      xml_read: {name: "LogFormat", kind: :enum}

    # Returns the log delivery configuration status. Values are one of
    # `enabling` | `disabling` | `modifying` | `active` | `error`
    member status : (AWS::ElastiCache::LogDeliveryConfigurationStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # Returns an error message for the log delivery configuration.
    member message : ::String, "Message",
      xml_read: {name: "Message", kind: :read_text}

    define_shape_methods
  end

  # Specifies the destination, format and type of the logs.
  class LogDeliveryConfigurationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Refers to [slow-log](https://redis.io/commands/slowlog) or
    # engine-log..
    member log_type : (AWS::ElastiCache::LogType | ::String), "LogType",
      query: {key: "LogType", kind: :scalar}

    # Specify either `cloudwatch-logs` or `kinesis-firehose` as the
    # destination type.
    member destination_type : (AWS::ElastiCache::DestinationType | ::String), "DestinationType",
      query: {key: "DestinationType", kind: :scalar}

    # Configuration details of either a CloudWatch Logs destination or
    # Kinesis Data Firehose destination.
    member destination_details : AWS::ElastiCache::DestinationDetails, "DestinationDetails",
      query: {key: "DestinationDetails", kind: :nested}

    # Specifies either JSON or TEXT
    member log_format : (AWS::ElastiCache::LogFormat | ::String), "LogFormat",
      query: {key: "LogFormat", kind: :scalar}

    # Specify if log delivery is enabled. Default `true`.
    member enabled : ::Bool, "Enabled",
      query: {key: "Enabled", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::LogDeliveryConfigurationStatus, LogDeliveryConfigurationStatus,
    {Active, "active", ""},
    {Enabling, "enabling", ""},
    {Modifying, "modifying", ""},
    {Disabling, "disabling", ""},
    {Error, "error", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::LogFormat, LogFormat,
    {Text, "text", ""},
    {Json, "json", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::LogType, LogType,
    {SlowLog, "slow-log", ""},
    {EngineLog, "engine-log", ""},
  )

  # The migration is not healthy. Check the events for this serverless cache
  # for more details. For `CompleteMigration`, set `Force` to true to bypass
  # this check.
  class MigrationHealthFault < ServiceError
    query_error
  end

  # Provides a summary of the current migration status for a serverless
  # cache.
  class MigrationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The current status of the migration.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The migration endpoint, which is the standard endpoint of the
    # serverless cache. Point your application at this endpoint during the
    # migration. Until cutover, ElastiCache routes requests on this endpoint
    # to your source.
    member migration_endpoint : AWS::ElastiCache::Endpoint, "MigrationEndpoint",
      xml_read: {name: "MigrationEndpoint", kind: :struct}

    # The cutover configuration for the migration.
    member cutover_mode : ::String, "CutoverMode",
      xml_read: {name: "CutoverMode", kind: :read_text}

    define_shape_methods
  end

  # Represents the input of a `ModifyCacheCluster` operation.
  class ModifyCacheClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The cluster identifier. This value is stored as a lowercase string.
    member cache_cluster_id : ::String, "CacheClusterId", required: true,
      query: {key: "CacheClusterId", kind: :scalar}

    # The number of cache nodes that the cluster should have. If the value
    # for `NumCacheNodes` is greater than the sum of the number of current
    # cache nodes and the number of cache nodes pending creation (which may
    # be zero), more nodes are added. If the value is less than the number
    # of existing cache nodes, nodes are removed. If the value is equal to
    # the number of current cache nodes, any pending add or remove requests
    # are canceled.
    #
    # If you are removing cache nodes, you must use the
    # `CacheNodeIdsToRemove` parameter to provide the IDs of the specific
    # cache nodes to remove.
    #
    # For clusters running Valkey or Redis OSS, this value must be 1. For
    # clusters running Memcached, this value must be between 1 and 40.
    #
    # **Note:**
    #
    # Adding or removing Memcached cache nodes can be applied immediately or
    # as a pending operation (see `ApplyImmediately`).
    #
    # A pending operation to modify the number of cache nodes in a cluster
    # during its maintenance window, whether by adding or removing nodes in
    # accordance with the scale out architecture, is not queued. The
    # customer's latest request to add or remove nodes to the cluster
    # overrides any previous pending operations to modify the number of
    # cache nodes in the cluster. For example, a request to remove 2 nodes
    # would override a previous pending operation to remove 3 nodes.
    # Similarly, a request to add 2 nodes would override a previous pending
    # operation to remove 3 nodes and vice versa. As Memcached cache nodes
    # may now be provisioned in different Availability Zones with flexible
    # cache node placement, a request to add nodes does not automatically
    # override a previous pending operation to add nodes. The customer can
    # modify the previous pending operation to add more nodes or explicitly
    # cancel the pending request and retry the new request. To cancel
    # pending operations to modify the number of cache nodes in a cluster,
    # use the `ModifyCacheCluster` request and set `NumCacheNodes` equal to
    # the number of cache nodes currently in the cluster.
    member num_cache_nodes : ::Int32, "NumCacheNodes",
      query: {key: "NumCacheNodes", kind: :scalar}

    # A list of cache node IDs to be removed. A node ID is a numeric
    # identifier (0001, 0002, etc.). This parameter is only valid when
    # `NumCacheNodes` is less than the existing number of cache nodes. The
    # number of cache node IDs supplied in this parameter must match the
    # difference between the existing number of cache nodes in the cluster
    # or pending cache nodes, whichever is greater, and the value of
    # `NumCacheNodes` in the request.
    #
    # For example: If you have 3 active cache nodes, 7 pending cache nodes,
    # and the number of cache nodes in this `ModifyCacheCluster` call is 5,
    # you must list 2 (7 - 5) cache node IDs to remove.
    member cache_node_ids_to_remove : ::Array(::String), "CacheNodeIdsToRemove",
      query: {key: "CacheNodeIdsToRemove", kind: :list, member_name: "CacheNodeId"}

    # Specifies whether the new nodes in this Memcached cluster are all
    # created in a single Availability Zone or created across multiple
    # Availability Zones.
    #
    # Valid values: `single-az` | `cross-az`.
    #
    # This option is only supported for Memcached clusters.
    #
    # **Note:**
    #
    # You cannot specify `single-az` if the Memcached cluster already has
    # cache nodes in different Availability Zones. If `cross-az` is
    # specified, existing Memcached nodes remain in their current
    # Availability Zone.
    #
    # Only newly created nodes are located in different Availability Zones.
    member az_mode : (AWS::ElastiCache::AZMode | ::String), "AZMode",
      query: {key: "AZMode", kind: :scalar}

    # **Note:**
    #
    # This option is only supported on Memcached clusters.
    #
    # The list of Availability Zones where the new Memcached cache nodes are
    # created.
    #
    # This parameter is only valid when `NumCacheNodes` in the request is
    # greater than the sum of the number of active cache nodes and the
    # number of cache nodes pending creation (which may be zero). The number
    # of Availability Zones supplied in this list must match the cache nodes
    # being added in this request.
    #
    # Scenarios:
    #
    # - **Scenario 1:** You have 3 active nodes and wish to add 2 nodes.
    #   Specify `NumCacheNodes=5` (3 + 2) and optionally specify two
    #   Availability Zones for the two new nodes.
    # - **Scenario 2:** You have 3 active nodes and 2 nodes pending creation
    #   (from the scenario 1 call) and want to add 1 more node. Specify
    #   `NumCacheNodes=6` ((3 + 2) + 1) and optionally specify an
    #   Availability Zone for the new node.
    # - **Scenario 3:** You want to cancel all pending operations. Specify
    #   `NumCacheNodes=3` to cancel all pending operations.
    #
    # The Availability Zone placement of nodes pending creation cannot be
    # modified. If you wish to cancel any nodes pending creation, add 0
    # nodes by setting `NumCacheNodes` to the number of current nodes.
    #
    # If `cross-az` is specified, existing Memcached nodes remain in their
    # current Availability Zone. Only newly created nodes can be located in
    # different Availability Zones. For guidance on how to move existing
    # Memcached nodes to different Availability Zones, see the
    # **Availability Zone Considerations** section of [Cache Node
    # Considerations for
    # Memcached](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html).
    #
    # **Impact of new add/remove requests upon pending requests**
    #
    # - Scenario-1 Pending Action: Delete
    # - New Request: Delete
    # - Result: The new delete, pending or immediate, replaces the pending
    #   delete.
    #
    # Scenario-2
    #
    # - Pending Action: Delete
    # - New Request: Create
    # - Result: The new create, pending or immediate, replaces the pending
    #   delete.
    #
    # Scenario-3
    #
    # - Pending Action: Create
    # - New Request: Delete
    # - Result: The new delete, pending or immediate, replaces the pending
    #   create.
    #
    # Scenario-4
    #
    # - Pending Action: Create
    # - New Request: Create
    # - Result: The new create is added to the pending create.
    #   **Important:** If the new create request is **Apply Immediately -
    #   Yes**, all creates are performed immediately. If the new create
    #   request is **Apply Immediately - No**, all creates are pending.
    member new_availability_zones : ::Array(::String), "NewAvailabilityZones",
      query: {key: "NewAvailabilityZones", kind: :list, member_name: "PreferredAvailabilityZone"}

    # A list of cache security group names to authorize on this cluster.
    # This change is asynchronously applied as soon as possible.
    #
    # You can use this parameter only with clusters that are created outside
    # of an Amazon Virtual Private Cloud (Amazon VPC).
    #
    # Constraints: Must contain no more than 255 alphanumeric characters.
    # Must not be "Default".
    member cache_security_group_names : ::Array(::String), "CacheSecurityGroupNames",
      query: {key: "CacheSecurityGroupNames", kind: :list, member_name: "CacheSecurityGroupName"}

    # Specifies the VPC Security Groups associated with the cluster.
    #
    # This parameter can be used only with clusters that are created in an
    # Amazon Virtual Private Cloud (Amazon VPC).
    member security_group_ids : ::Array(::String), "SecurityGroupIds",
      query: {key: "SecurityGroupIds", kind: :list, member_name: "SecurityGroupId"}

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
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # The Amazon Resource Name (ARN) of the Amazon SNS topic to which
    # notifications are sent.
    #
    # **Note:**
    #
    # The Amazon SNS topic owner must be same as the cluster owner.
    member notification_topic_arn : ::String, "NotificationTopicArn",
      query: {key: "NotificationTopicArn", kind: :scalar}

    # The name of the cache parameter group to apply to this cluster. This
    # change is asynchronously applied as soon as possible for parameters
    # when the `ApplyImmediately` parameter is specified as `true` for this
    # request.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName",
      query: {key: "CacheParameterGroupName", kind: :scalar}

    # The status of the Amazon SNS notification topic. Notifications are
    # sent only if the status is `active`.
    #
    # Valid values: `active` | `inactive`
    member notification_topic_status : ::String, "NotificationTopicStatus",
      query: {key: "NotificationTopicStatus", kind: :scalar}

    # If `true`, this parameter causes the modifications in this request and
    # any pending modifications to be applied, asynchronously and as soon as
    # possible, regardless of the `PreferredMaintenanceWindow` setting for
    # the cluster.
    #
    # If `false`, changes to the cluster are applied on the next maintenance
    # reboot, or the next failure reboot, whichever occurs first.
    #
    # **Important:**
    #
    # If you perform a `ModifyCacheCluster` before a pending modification is
    # applied, the pending modification is replaced by the newer
    # modification. However, a pending node-count increase on Memcached
    # clusters cannot be superseded by a request to add fewer nodes. To
    # change a pending node addition, first cancel it by setting
    # `NumCacheNodes` equal to the current number of nodes in the cluster,
    # then submit the new request. See the `NumCacheNodes` parameter for
    # details on node scaling behavior.
    #
    # Valid values: `true` | `false`
    #
    # Default: `false`
    member apply_immediately : ::Bool, "ApplyImmediately",
      query: {key: "ApplyImmediately", kind: :scalar}

    # The engine type used by the cache cluster. The options are valkey,
    # memcached or redis.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # The upgraded version of the cache engine to be run on the cache nodes.
    #
    # **Important:** You can upgrade to a newer engine version (see
    # [Selecting a Cache Engine and
    # Version](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/SelectEngine.html#VersionManagement)),
    # but you cannot downgrade to an earlier engine version. If you want to
    # use an earlier engine version, you must delete the existing cluster
    # and create it anew with the earlier engine version.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # If you are running Valkey 7.2 or Redis OSS engine version 6.0 or
    # later, set this parameter to yes to opt-in to the next auto minor
    # version upgrade campaign. This parameter is disabled for previous
    # versions.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      query: {key: "AutoMinorVersionUpgrade", kind: :scalar}

    # The number of days for which ElastiCache retains automatic cluster
    # snapshots before deleting them. For example, if you set
    # `SnapshotRetentionLimit` to 5, a snapshot that was taken today is
    # retained for 5 days before being deleted.
    #
    # **Note:**
    #
    # If the value of `SnapshotRetentionLimit` is set to zero (0), backups
    # are turned off.
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit",
      query: {key: "SnapshotRetentionLimit", kind: :scalar}

    # The daily time range (in UTC) during which ElastiCache begins taking a
    # daily snapshot of your cluster.
    member snapshot_window : ::String, "SnapshotWindow",
      query: {key: "SnapshotWindow", kind: :scalar}

    # A valid cache node type that you want to scale this cluster up to.
    member cache_node_type : ::String, "CacheNodeType",
      query: {key: "CacheNodeType", kind: :scalar}

    # Reserved parameter. The password used to access a password protected
    # server. This parameter must be specified with the `auth-token-update`
    # parameter. Password constraints:
    #
    # - Must be only printable ASCII characters
    # - Must be at least 16 characters and no more than 128 characters in
    #   length
    # - Cannot contain any of the following characters: '/', '"', or '@',
    #   '%'
    #
    # For more information, see AUTH password at
    # [AUTH](http://redis.io/commands/AUTH).
    member auth_token : ::String, "AuthToken",
      query: {key: "AuthToken", kind: :scalar}

    # Specifies the strategy to use to update the AUTH token. This parameter
    # must be specified with the `auth-token` parameter. Possible values:
    #
    # - ROTATE - default, if no update strategy is provided
    # - SET - allowed only after ROTATE
    # - DELETE - allowed only when transitioning to RBAC
    #
    # For more information, see [Authenticating Users with
    # AUTH](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/auth.html)
    member auth_token_update_strategy : (AWS::ElastiCache::AuthTokenUpdateStrategyType | ::String), "AuthTokenUpdateStrategy",
      query: {key: "AuthTokenUpdateStrategy", kind: :scalar}

    # Specifies the destination, format and type of the logs.
    member log_delivery_configurations : ::Array(AWS::ElastiCache::LogDeliveryConfigurationRequest), "LogDeliveryConfigurations",
      query: {key: "LogDeliveryConfigurations", kind: :list, member_name: "LogDeliveryConfigurationRequest"}

    # The network type you choose when modifying a cluster, either `ipv4` |
    # `ipv6`. IPv6 is supported for workloads using Valkey 7.2 and above,
    # Redis OSS engine version 6.2 to 7.1 or Memcached engine version 1.6.6
    # and above on all instances built on the [Nitro
    # system](http://aws.amazon.com/ec2/nitro/).
    member ip_discovery : (AWS::ElastiCache::IpDiscovery | ::String), "IpDiscovery",
      query: {key: "IpDiscovery", kind: :scalar}

    # Configures horizontal or vertical scaling for Memcached clusters,
    # specifying the scaling percentage and interval.
    member scale_config : AWS::ElastiCache::ScaleConfig, "ScaleConfig",
      query: {key: "ScaleConfig", kind: :nested}

    define_shape_methods
  end

  class ModifyCacheClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cache_cluster : AWS::ElastiCache::CacheCluster, "CacheCluster",
      xml_read: {name: "CacheCluster", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `ModifyCacheParameterGroup` operation.
  class ModifyCacheParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cache parameter group to modify.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName", required: true,
      query: {key: "CacheParameterGroupName", kind: :scalar}

    # **Required.**
    # An array of parameter names and values for the parameter update. You
    # must supply at least one parameter name and value; subsequent
    # arguments are optional. A maximum of 20 parameters may be modified per
    # request.
    member parameter_name_values : ::Array(AWS::ElastiCache::ParameterNameValue), "ParameterNameValues", required: true,
      query: {key: "ParameterNameValues", kind: :list, member_name: "ParameterNameValue"}

    define_shape_methods
  end

  # Represents the input of a `ModifyCacheSubnetGroup` operation.
  class ModifyCacheSubnetGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name for the cache subnet group. This value is stored as a
    # lowercase string.
    #
    # Constraints: Must contain no more than 255 alphanumeric characters or
    # hyphens.
    #
    # Example: `mysubnetgroup`
    member cache_subnet_group_name : ::String, "CacheSubnetGroupName", required: true,
      query: {key: "CacheSubnetGroupName", kind: :scalar}

    # A description of the cache subnet group.
    member cache_subnet_group_description : ::String, "CacheSubnetGroupDescription",
      query: {key: "CacheSubnetGroupDescription", kind: :scalar}

    # The EC2 subnet IDs for the cache subnet group.
    member subnet_ids : ::Array(::String), "SubnetIds",
      query: {key: "SubnetIds", kind: :list, member_name: "SubnetIdentifier"}

    define_shape_methods
  end

  class ModifyCacheSubnetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cache_subnet_group : AWS::ElastiCache::CacheSubnetGroup, "CacheSubnetGroup",
      xml_read: {name: "CacheSubnetGroup", kind: :struct}

    define_shape_methods
  end

  class ModifyGlobalReplicationGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Global datastore
    member global_replication_group_id : ::String, "GlobalReplicationGroupId", required: true,
      query: {key: "GlobalReplicationGroupId", kind: :scalar}

    # **Required.**
    # This parameter causes the modifications in this request and any
    # pending modifications to be applied, asynchronously and as soon as
    # possible. Modifications to Global Replication Groups cannot be
    # requested to be applied in PreferredMaintenceWindow.
    member apply_immediately : ::Bool, "ApplyImmediately", required: true,
      query: {key: "ApplyImmediately", kind: :scalar}

    # A valid cache node type that you want to scale this Global datastore
    # to.
    member cache_node_type : ::String, "CacheNodeType",
      query: {key: "CacheNodeType", kind: :scalar}

    # Modifies the engine listed in a global replication group message. The
    # options are valkey, memcached or redis.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # The upgraded version of the cache engine to be run on the clusters in
    # the Global datastore.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The name of the cache parameter group to use with the Global
    # datastore. It must be compatible with the major engine version used by
    # the Global datastore.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName",
      query: {key: "CacheParameterGroupName", kind: :scalar}

    # A description of the Global datastore
    member global_replication_group_description : ::String, "GlobalReplicationGroupDescription",
      query: {key: "GlobalReplicationGroupDescription", kind: :scalar}

    # Determines whether a read replica is automatically promoted to
    # read/write primary if the existing primary encounters a failure.
    member automatic_failover_enabled : ::Bool, "AutomaticFailoverEnabled",
      query: {key: "AutomaticFailoverEnabled", kind: :scalar}

    define_shape_methods
  end

  class ModifyGlobalReplicationGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_replication_group : AWS::ElastiCache::GlobalReplicationGroup, "GlobalReplicationGroup",
      xml_read: {name: "GlobalReplicationGroup", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `ModifyReplicationGroups` operation.
  class ModifyReplicationGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the replication group to modify.
    member replication_group_id : ::String, "ReplicationGroupId", required: true,
      query: {key: "ReplicationGroupId", kind: :scalar}

    # A description for the replication group. Maximum length is 255
    # characters.
    member replication_group_description : ::String, "ReplicationGroupDescription",
      query: {key: "ReplicationGroupDescription", kind: :scalar}

    # For replication groups with a single primary, if this parameter is
    # specified, ElastiCache promotes the specified cluster in the specified
    # replication group to the primary role. The nodes of all other clusters
    # in the replication group are read replicas.
    member primary_cluster_id : ::String, "PrimaryClusterId",
      query: {key: "PrimaryClusterId", kind: :scalar}

    # The cluster ID that is used as the daily snapshot source for the
    # replication group. This parameter cannot be set for Valkey or Redis
    # OSS (cluster mode enabled) replication groups.
    member snapshotting_cluster_id : ::String, "SnapshottingClusterId",
      query: {key: "SnapshottingClusterId", kind: :scalar}

    # Determines whether a read replica is automatically promoted to
    # read/write primary if the existing primary encounters a failure.
    #
    # Valid values: `true` | `false`
    member automatic_failover_enabled : ::Bool, "AutomaticFailoverEnabled",
      query: {key: "AutomaticFailoverEnabled", kind: :scalar}

    # A flag to indicate MultiAZ is enabled.
    member multi_az_enabled : ::Bool, "MultiAZEnabled",
      query: {key: "MultiAZEnabled", kind: :scalar}

    # **Deprecated.**
    #
    # Deprecated. This parameter is not used.
    member node_group_id : ::String, "NodeGroupId",
      query: {key: "NodeGroupId", kind: :scalar}

    # A list of cache security group names to authorize for the clusters in
    # this replication group. This change is asynchronously applied as soon
    # as possible.
    #
    # This parameter can be used only with replication group containing
    # clusters running outside of an Amazon Virtual Private Cloud (Amazon
    # VPC).
    #
    # Constraints: Must contain no more than 255 alphanumeric characters.
    # Must not be `Default`.
    member cache_security_group_names : ::Array(::String), "CacheSecurityGroupNames",
      query: {key: "CacheSecurityGroupNames", kind: :list, member_name: "CacheSecurityGroupName"}

    # Specifies the VPC Security Groups associated with the clusters in the
    # replication group.
    #
    # This parameter can be used only with replication group containing
    # clusters running in an Amazon Virtual Private Cloud (Amazon VPC).
    member security_group_ids : ::Array(::String), "SecurityGroupIds",
      query: {key: "SecurityGroupIds", kind: :list, member_name: "SecurityGroupId"}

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
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # The Amazon Resource Name (ARN) of the Amazon SNS topic to which
    # notifications are sent.
    #
    # **Note:**
    #
    # The Amazon SNS topic owner must be same as the replication group
    # owner.
    member notification_topic_arn : ::String, "NotificationTopicArn",
      query: {key: "NotificationTopicArn", kind: :scalar}

    # The name of the cache parameter group to apply to all of the clusters
    # in this replication group. This change is asynchronously applied as
    # soon as possible for parameters when the `ApplyImmediately` parameter
    # is specified as `true` for this request.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName",
      query: {key: "CacheParameterGroupName", kind: :scalar}

    # The status of the Amazon SNS notification topic for the replication
    # group. Notifications are sent only if the status is `active`.
    #
    # Valid values: `active` | `inactive`
    member notification_topic_status : ::String, "NotificationTopicStatus",
      query: {key: "NotificationTopicStatus", kind: :scalar}

    # If `true`, this parameter causes the modifications in this request and
    # any pending modifications to be applied, asynchronously and as soon as
    # possible, regardless of the `PreferredMaintenanceWindow` setting for
    # the replication group.
    #
    # If `false`, changes to the nodes in the replication group are applied
    # on the next maintenance reboot, or the next failure reboot, whichever
    # occurs first.
    #
    # Valid values: `true` | `false`
    #
    # Default: `false`
    member apply_immediately : ::Bool, "ApplyImmediately",
      query: {key: "ApplyImmediately", kind: :scalar}

    # Modifies the engine listed in a replication group message. The options
    # are valkey, memcached or redis.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # The upgraded version of the cache engine to be run on the clusters in
    # the replication group.
    #
    # **Important:** You can upgrade to a newer engine version (see
    # [Selecting a Cache Engine and
    # Version](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/SelectEngine.html#VersionManagement)),
    # but you cannot downgrade to an earlier engine version. If you want to
    # use an earlier engine version, you must delete the existing
    # replication group and create it anew with the earlier engine version.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # If you are running Valkey or Redis OSS engine version 6.0 or later,
    # set this parameter to yes if you want to opt-in to the next auto minor
    # version upgrade campaign. This parameter is disabled for previous
    # versions.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      query: {key: "AutoMinorVersionUpgrade", kind: :scalar}

    # The number of days for which ElastiCache retains automatic node group
    # (shard) snapshots before deleting them. For example, if you set
    # `SnapshotRetentionLimit` to 5, a snapshot that was taken today is
    # retained for 5 days before being deleted.
    #
    # **Important** If the value of SnapshotRetentionLimit is set to zero
    # (0), backups are turned off.
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit",
      query: {key: "SnapshotRetentionLimit", kind: :scalar}

    # The daily time range (in UTC) during which ElastiCache begins taking a
    # daily snapshot of the node group (shard) specified by
    # `SnapshottingClusterId`.
    #
    # Example: `05:00-09:00`
    #
    # If you do not specify this parameter, ElastiCache automatically
    # chooses an appropriate time range.
    member snapshot_window : ::String, "SnapshotWindow",
      query: {key: "SnapshotWindow", kind: :scalar}

    # A valid cache node type that you want to scale this replication group
    # to.
    member cache_node_type : ::String, "CacheNodeType",
      query: {key: "CacheNodeType", kind: :scalar}

    # Reserved parameter. The password used to access a password protected
    # server. This parameter must be specified with the
    # `auth-token-update-strategy` parameter. Password constraints:
    #
    # - Must be only printable ASCII characters
    # - Must be at least 16 characters and no more than 128 characters in
    #   length
    # - Cannot contain any of the following characters: '/', '"', or '@',
    #   '%'
    #
    # For more information, see AUTH password at
    # [AUTH](http://redis.io/commands/AUTH).
    member auth_token : ::String, "AuthToken",
      query: {key: "AuthToken", kind: :scalar}

    # Specifies the strategy to use to update the AUTH token. This parameter
    # must be specified with the `auth-token` parameter. Possible values:
    #
    # - ROTATE - default, if no update strategy is provided
    # - SET - allowed only after ROTATE
    # - DELETE - allowed only when transitioning to RBAC
    #
    # For more information, see [Authenticating Users with
    # AUTH](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/auth.html)
    member auth_token_update_strategy : (AWS::ElastiCache::AuthTokenUpdateStrategyType | ::String), "AuthTokenUpdateStrategy",
      query: {key: "AuthTokenUpdateStrategy", kind: :scalar}

    # The ID of the user group you are associating with the replication
    # group.
    member user_group_ids_to_add : ::Array(::String), "UserGroupIdsToAdd",
      query: {key: "UserGroupIdsToAdd", kind: :list}

    # The ID of the user group to disassociate from the replication group,
    # meaning the users in the group no longer can access the replication
    # group.
    member user_group_ids_to_remove : ::Array(::String), "UserGroupIdsToRemove",
      query: {key: "UserGroupIdsToRemove", kind: :list}

    # Removes the user group associated with this replication group.
    member remove_user_groups : ::Bool, "RemoveUserGroups",
      query: {key: "RemoveUserGroups", kind: :scalar}

    # Specifies the destination, format and type of the logs.
    member log_delivery_configurations : ::Array(AWS::ElastiCache::LogDeliveryConfigurationRequest), "LogDeliveryConfigurations",
      query: {key: "LogDeliveryConfigurations", kind: :list, member_name: "LogDeliveryConfigurationRequest"}

    # The network type you choose when modifying a cluster, either `ipv4` |
    # `ipv6`. IPv6 is supported for workloads using Valkey 7.2 and above,
    # Redis OSS engine version 6.2 to 7.1 and Memcached engine version 1.6.6
    # and above on all instances built on the [Nitro
    # system](http://aws.amazon.com/ec2/nitro/).
    member ip_discovery : (AWS::ElastiCache::IpDiscovery | ::String), "IpDiscovery",
      query: {key: "IpDiscovery", kind: :scalar}

    # A flag that enables in-transit encryption when set to true. If you are
    # enabling in-transit encryption for an existing cluster, you must also
    # set `TransitEncryptionMode` to `preferred`.
    member transit_encryption_enabled : ::Bool, "TransitEncryptionEnabled",
      query: {key: "TransitEncryptionEnabled", kind: :scalar}

    # A setting that allows you to migrate your clients to use in-transit
    # encryption, with no downtime.
    #
    # You must set `TransitEncryptionEnabled` to `true`, for your existing
    # cluster, and set `TransitEncryptionMode` to `preferred` in the same
    # request to allow both encrypted and unencrypted connections at the
    # same time. Once you migrate all your Valkey or Redis OSS clients to
    # use encrypted connections you can set the value to `required` to allow
    # encrypted connections only.
    #
    # Setting `TransitEncryptionMode` to `required` is a two-step process
    # that requires you to first set the `TransitEncryptionMode` to
    # `preferred`, after that you can set `TransitEncryptionMode` to
    # `required`.
    member transit_encryption_mode : (AWS::ElastiCache::TransitEncryptionMode | ::String), "TransitEncryptionMode",
      query: {key: "TransitEncryptionMode", kind: :scalar}

    # Enabled or Disabled. To modify cluster mode from Disabled to Enabled,
    # you must first set the cluster mode to Compatible. Compatible mode
    # allows your Valkey or Redis OSS clients to connect using both cluster
    # mode enabled and cluster mode disabled. After you migrate all Valkey
    # or Redis OSS clients to use cluster mode enabled, you can then
    # complete cluster mode configuration and set the cluster mode to
    # Enabled.
    member cluster_mode : (AWS::ElastiCache::ClusterMode | ::String), "ClusterMode",
      query: {key: "ClusterMode", kind: :scalar}

    # Specifies the durability setting for the replication group. Use this
    # parameter to change the durability mode of an existing replication
    # group, for example from `sync` to `async` or vice versa. For more
    # information, see
    # [Durability](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/durability.html).
    member durability : (AWS::ElastiCache::Durability | ::String), "Durability",
      query: {key: "Durability", kind: :scalar}

    define_shape_methods
  end

  class ModifyReplicationGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member replication_group : AWS::ElastiCache::ReplicationGroup, "ReplicationGroup",
      xml_read: {name: "ReplicationGroup", kind: :struct}

    define_shape_methods
  end

  # Represents the input for a `ModifyReplicationGroupShardConfiguration`
  # operation.
  class ModifyReplicationGroupShardConfigurationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Valkey or Redis OSS (cluster mode enabled) cluster
    # (replication group) on which the shards are to be configured.
    member replication_group_id : ::String, "ReplicationGroupId", required: true,
      query: {key: "ReplicationGroupId", kind: :scalar}

    # **Required.**
    # The number of node groups (shards) that results from the modification
    # of the shard configuration.
    member node_group_count : ::Int32, "NodeGroupCount", required: true,
      query: {key: "NodeGroupCount", kind: :scalar}

    # **Required.**
    # Indicates that the shard reconfiguration process begins immediately.
    # At present, the only permitted value for this parameter is `true`.
    #
    # Value: true
    member apply_immediately : ::Bool, "ApplyImmediately", required: true,
      query: {key: "ApplyImmediately", kind: :scalar}

    # Specifies the preferred availability zones for each node group in the
    # cluster. If the value of `NodeGroupCount` is greater than the current
    # number of node groups (shards), you can use this parameter to specify
    # the preferred availability zones of the cluster's shards. If you omit
    # this parameter ElastiCache selects availability zones for you.
    #
    # You can specify this parameter only if the value of `NodeGroupCount`
    # is greater than the current number of node groups (shards).
    member resharding_configuration : ::Array(AWS::ElastiCache::ReshardingConfiguration), "ReshardingConfiguration",
      query: {key: "ReshardingConfiguration", kind: :list, member_name: "ReshardingConfiguration"}

    # If the value of `NodeGroupCount` is less than the current number of
    # node groups (shards), then either `NodeGroupsToRemove` or
    # `NodeGroupsToRetain` is required. `NodeGroupsToRemove` is a list of
    # `NodeGroupId`s to remove from the cluster.
    #
    # ElastiCache will attempt to remove all node groups listed by
    # `NodeGroupsToRemove` from the cluster.
    member node_groups_to_remove : ::Array(::String), "NodeGroupsToRemove",
      query: {key: "NodeGroupsToRemove", kind: :list, member_name: "NodeGroupToRemove"}

    # If the value of `NodeGroupCount` is less than the current number of
    # node groups (shards), then either `NodeGroupsToRemove` or
    # `NodeGroupsToRetain` is required. `NodeGroupsToRetain` is a list of
    # `NodeGroupId`s to retain in the cluster.
    #
    # ElastiCache will attempt to remove all node groups except those listed
    # by `NodeGroupsToRetain` from the cluster.
    member node_groups_to_retain : ::Array(::String), "NodeGroupsToRetain",
      query: {key: "NodeGroupsToRetain", kind: :list, member_name: "NodeGroupToRetain"}

    define_shape_methods
  end

  class ModifyReplicationGroupShardConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member replication_group : AWS::ElastiCache::ReplicationGroup, "ReplicationGroup",
      xml_read: {name: "ReplicationGroup", kind: :struct}

    define_shape_methods
  end

  class ModifyServerlessCacheRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # User-provided identifier for the serverless cache to be modified.
    member serverless_cache_name : ::String, "ServerlessCacheName", required: true,
      query: {key: "ServerlessCacheName", kind: :scalar}

    # User provided description for the serverless cache. Default = NULL,
    # i.e. the existing description is not removed/modified. The description
    # has a maximum length of 255 characters.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # Modify the cache usage limit for the serverless cache.
    member cache_usage_limits : AWS::ElastiCache::CacheUsageLimits, "CacheUsageLimits",
      query: {key: "CacheUsageLimits", kind: :nested}

    # The identifier of the UserGroup to be removed from association with
    # the Valkey and Redis OSS serverless cache. Available for Valkey and
    # Redis OSS only. Default is NULL.
    member remove_user_group : ::Bool, "RemoveUserGroup",
      query: {key: "RemoveUserGroup", kind: :scalar}

    # The identifier of the UserGroup to be associated with the serverless
    # cache. Available for Valkey and Redis OSS only. Default is NULL - the
    # existing UserGroup is not removed.
    member user_group_id : ::String, "UserGroupId",
      query: {key: "UserGroupId", kind: :scalar}

    # The new list of VPC security groups to be associated with the
    # serverless cache. Populating this list means the current VPC security
    # groups will be removed. This security group is used to authorize
    # traffic access for the VPC end-point (private-link). Default = NULL -
    # the existing list of VPC security groups is not removed.
    member security_group_ids : ::Array(::String), "SecurityGroupIds",
      query: {key: "SecurityGroupIds", kind: :list, member_name: "SecurityGroupId"}

    # The number of days for which Elasticache retains automatic snapshots
    # before deleting them. Available for Valkey, Redis OSS and Serverless
    # Memcached only. Default = NULL, i.e. the existing
    # snapshot-retention-limit will not be removed or modified. The maximum
    # value allowed is 35 days.
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit",
      query: {key: "SnapshotRetentionLimit", kind: :scalar}

    # The daily time during which Elasticache begins taking a daily snapshot
    # of the serverless cache. Available for Valkey, Redis OSS and
    # Serverless Memcached only. The default is NULL, i.e. the existing
    # snapshot time configured for the cluster is not removed.
    member daily_snapshot_time : ::String, "DailySnapshotTime",
      query: {key: "DailySnapshotTime", kind: :scalar}

    # Modifies the engine listed in a serverless cache request. The options
    # are valkey, memcached or redis.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # Modifies the engine vesion listed in a serverless cache request.
    member major_engine_version : ::String, "MajorEngineVersion",
      query: {key: "MajorEngineVersion", kind: :scalar}

    define_shape_methods
  end

  class ModifyServerlessCacheResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The response for the attempt to modify the serverless cache.
    member serverless_cache : AWS::ElastiCache::ServerlessCache, "ServerlessCache",
      xml_read: {name: "ServerlessCache", kind: :struct}

    define_shape_methods
  end

  class ModifyUserGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID of the user group.
    member user_group_id : ::String, "UserGroupId", required: true,
      query: {key: "UserGroupId", kind: :scalar}

    # The list of user IDs to add to the user group.
    member user_ids_to_add : ::Array(::String), "UserIdsToAdd",
      query: {key: "UserIdsToAdd", kind: :list}

    # The list of user IDs to remove from the user group.
    member user_ids_to_remove : ::Array(::String), "UserIdsToRemove",
      query: {key: "UserIdsToRemove", kind: :list}

    # Modifies the engine listed in a user group. The options are valkey or
    # redis.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    define_shape_methods
  end

  class ModifyUserMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID of the user.
    member user_id : ::String, "UserId", required: true,
      query: {key: "UserId", kind: :scalar}

    # Access permissions string used for this user.
    member access_string : ::String, "AccessString",
      query: {key: "AccessString", kind: :scalar}

    # Adds additional user permissions to the access string.
    member append_access_string : ::String, "AppendAccessString",
      query: {key: "AppendAccessString", kind: :scalar}

    # The passwords belonging to the user. You are allowed up to two.
    member passwords : ::Array(::String), "Passwords",
      query: {key: "Passwords", kind: :list}

    # Indicates no password is required for the user.
    member no_password_required : ::Bool, "NoPasswordRequired",
      query: {key: "NoPasswordRequired", kind: :scalar}

    # Specifies how to authenticate the user.
    member authentication_mode : AWS::ElastiCache::AuthenticationMode, "AuthenticationMode",
      query: {key: "AuthenticationMode", kind: :nested}

    # Modifies the engine listed for a user. The options are valkey or
    # redis.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::MultiAZStatus, MultiAZStatus,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::NetworkType, NetworkType,
    {Ipv4, "ipv4", ""},
    {Ipv6, "ipv6", ""},
    {DualStack, "dual_stack", ""},
  )

  # The operation was not performed because no changes were required.
  class NoOperationFault < ServiceError
    query_error
  end

  # Represents a collection of cache nodes in a replication group. One node
  # in the node group is the read/write primary node. All the other nodes
  # are read-only Replica nodes.
  class NodeGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier for the node group (shard). A Valkey or Redis OSS
    # (cluster mode disabled) replication group contains only 1 node group;
    # therefore, the node group ID is 0001. A Valkey or Redis OSS (cluster
    # mode enabled) replication group contains 1 to 90 node groups numbered
    # 0001 to 0090. Optionally, the user can provide the id for a node
    # group.
    member node_group_id : ::String, "NodeGroupId",
      xml_read: {name: "NodeGroupId", kind: :read_text}

    # The current state of this replication group - `creating`, `available`,
    # `modifying`, `deleting`.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The endpoint of the primary node in this node group (shard).
    member primary_endpoint : AWS::ElastiCache::Endpoint, "PrimaryEndpoint",
      xml_read: {name: "PrimaryEndpoint", kind: :struct}

    # The endpoint of the replica nodes in this node group (shard). This
    # value is read-only.
    member reader_endpoint : AWS::ElastiCache::Endpoint, "ReaderEndpoint",
      xml_read: {name: "ReaderEndpoint", kind: :struct}

    # The keyspace for this node group (shard).
    member slots : ::String, "Slots",
      xml_read: {name: "Slots", kind: :read_text}

    # A list containing information about individual nodes within the node
    # group (shard).
    member node_group_members : ::Array(AWS::ElastiCache::NodeGroupMember), "NodeGroupMembers",
      xml_read: {name: "NodeGroupMembers", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Node group (shard) configuration options. Each node group (shard)
  # configuration has the following: `Slots`, `PrimaryAvailabilityZone`,
  # `ReplicaAvailabilityZones`, `ReplicaCount`.
  class NodeGroupConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Either the ElastiCache supplied 4-digit id or a user supplied id for
    # the node group these configuration values apply to.
    member node_group_id : ::String, "NodeGroupId",
      query: {key: "NodeGroupId", kind: :scalar},
      xml_read: {name: "NodeGroupId", kind: :read_text}

    # A string that specifies the keyspace for a particular node group.
    # Keyspaces range from 0 to 16,383. The string is in the format
    # `startkey-endkey`.
    #
    # Example: `"0-3999"`
    member slots : ::String, "Slots",
      query: {key: "Slots", kind: :scalar},
      xml_read: {name: "Slots", kind: :read_text}

    # The number of read replica nodes in this node group (shard).
    member replica_count : ::Int32, "ReplicaCount",
      query: {key: "ReplicaCount", kind: :scalar},
      xml_read: {name: "ReplicaCount", kind: :read_i32}

    # The Availability Zone where the primary node of this node group
    # (shard) is launched.
    member primary_availability_zone : ::String, "PrimaryAvailabilityZone",
      query: {key: "PrimaryAvailabilityZone", kind: :scalar},
      xml_read: {name: "PrimaryAvailabilityZone", kind: :read_text}

    # A list of Availability Zones to be used for the read replicas. The
    # number of Availability Zones in this list must match the value of
    # `ReplicaCount` or `ReplicasPerNodeGroup` if not specified.
    member replica_availability_zones : ::Array(::String), "ReplicaAvailabilityZones",
      query: {key: "ReplicaAvailabilityZones", kind: :list, member_name: "AvailabilityZone"},
      xml_read: {name: "ReplicaAvailabilityZones", kind: :list, elem: :read_text}

    # The outpost ARN of the primary node.
    member primary_outpost_arn : ::String, "PrimaryOutpostArn",
      query: {key: "PrimaryOutpostArn", kind: :scalar},
      xml_read: {name: "PrimaryOutpostArn", kind: :read_text}

    # The outpost ARN of the node replicas.
    member replica_outpost_arns : ::Array(::String), "ReplicaOutpostArns",
      query: {key: "ReplicaOutpostArns", kind: :list, member_name: "OutpostArn"},
      xml_read: {name: "ReplicaOutpostArns", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Represents a single node within a node group (shard).
  class NodeGroupMember
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the cluster to which the node belongs.
    member cache_cluster_id : ::String, "CacheClusterId",
      xml_read: {name: "CacheClusterId", kind: :read_text}

    # The ID of the node within its cluster. A node ID is a numeric
    # identifier (0001, 0002, etc.).
    member cache_node_id : ::String, "CacheNodeId",
      xml_read: {name: "CacheNodeId", kind: :read_text}

    # The information required for client programs to connect to a node for
    # read operations. The read endpoint is only applicable on Valkey or
    # Redis OSS (cluster mode disabled) clusters.
    member read_endpoint : AWS::ElastiCache::Endpoint, "ReadEndpoint",
      xml_read: {name: "ReadEndpoint", kind: :struct}

    # The name of the Availability Zone in which the node is located.
    member preferred_availability_zone : ::String, "PreferredAvailabilityZone",
      xml_read: {name: "PreferredAvailabilityZone", kind: :read_text}

    # The outpost ARN of the node group member.
    member preferred_outpost_arn : ::String, "PreferredOutpostArn",
      xml_read: {name: "PreferredOutpostArn", kind: :read_text}

    # The role that is currently assigned to the node - `primary` or
    # `replica`. This member is only applicable for Valkey or Redis OSS
    # (cluster mode disabled) replication groups.
    member current_role : ::String, "CurrentRole",
      xml_read: {name: "CurrentRole", kind: :read_text}

    define_shape_methods
  end

  # The status of the service update on the node group member
  class NodeGroupMemberUpdateStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The cache cluster ID
    member cache_cluster_id : ::String, "CacheClusterId",
      xml_read: {name: "CacheClusterId", kind: :read_text}

    # The node ID of the cache cluster
    member cache_node_id : ::String, "CacheNodeId",
      xml_read: {name: "CacheNodeId", kind: :read_text}

    # The update status of the node
    member node_update_status : (AWS::ElastiCache::NodeUpdateStatus | ::String), "NodeUpdateStatus",
      xml_read: {name: "NodeUpdateStatus", kind: :enum}

    # The deletion date of the node
    member node_deletion_date : ::Time, "NodeDeletionDate",
      xml_read: {name: "NodeDeletionDate", kind: :read_time}

    # The start date of the update for a node
    member node_update_start_date : ::Time, "NodeUpdateStartDate",
      xml_read: {name: "NodeUpdateStartDate", kind: :read_time}

    # The end date of the update for a node
    member node_update_end_date : ::Time, "NodeUpdateEndDate",
      xml_read: {name: "NodeUpdateEndDate", kind: :read_time}

    # Reflects whether the update was initiated by the customer or
    # automatically applied
    member node_update_initiated_by : (AWS::ElastiCache::NodeUpdateInitiatedBy | ::String), "NodeUpdateInitiatedBy",
      xml_read: {name: "NodeUpdateInitiatedBy", kind: :enum}

    # The date when the update is triggered
    member node_update_initiated_date : ::Time, "NodeUpdateInitiatedDate",
      xml_read: {name: "NodeUpdateInitiatedDate", kind: :read_time}

    # The date when the NodeUpdateStatus was last modified
    member node_update_status_modified_date : ::Time, "NodeUpdateStatusModifiedDate",
      xml_read: {name: "NodeUpdateStatusModifiedDate", kind: :read_time}

    define_shape_methods
  end

  # The node group specified by the `NodeGroupId` parameter could not be
  # found. Please verify that the node group exists and that you spelled the
  # `NodeGroupId` value correctly.
  class NodeGroupNotFoundFault < ServiceError
    query_error
  end

  # The status of the service update on the node group
  class NodeGroupUpdateStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the node group
    member node_group_id : ::String, "NodeGroupId",
      xml_read: {name: "NodeGroupId", kind: :read_text}

    # The status of the service update on the node group member
    member node_group_member_update_status : ::Array(AWS::ElastiCache::NodeGroupMemberUpdateStatus), "NodeGroupMemberUpdateStatus",
      xml_read: {name: "NodeGroupMemberUpdateStatus", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The request cannot be processed because it would exceed the maximum
  # allowed number of node groups (shards) in a single replication group.
  # The default maximum is 90
  class NodeGroupsPerReplicationGroupQuotaExceededFault < ServiceError
    query_error
  end

  # The request cannot be processed because it would exceed the allowed
  # number of cache nodes in a single cluster.
  class NodeQuotaForClusterExceededFault < ServiceError
    query_error
  end

  # The request cannot be processed because it would exceed the allowed
  # number of cache nodes per customer.
  class NodeQuotaForCustomerExceededFault < ServiceError
    query_error
  end

  # Represents an individual cache node in a snapshot of a cluster.
  class NodeSnapshot
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique identifier for the source cluster.
    member cache_cluster_id : ::String, "CacheClusterId",
      xml_read: {name: "CacheClusterId", kind: :read_text}

    # A unique identifier for the source node group (shard).
    member node_group_id : ::String, "NodeGroupId",
      xml_read: {name: "NodeGroupId", kind: :read_text}

    # The cache node identifier for the node in the source cluster.
    member cache_node_id : ::String, "CacheNodeId",
      xml_read: {name: "CacheNodeId", kind: :read_text}

    # The configuration for the source node group (shard).
    member node_group_configuration : AWS::ElastiCache::NodeGroupConfiguration, "NodeGroupConfiguration",
      xml_read: {name: "NodeGroupConfiguration", kind: :struct}

    # The size of the cache on the source cache node.
    member cache_size : ::String, "CacheSize",
      xml_read: {name: "CacheSize", kind: :read_text}

    # The date and time when the cache node was created in the source
    # cluster.
    member cache_node_create_time : ::Time, "CacheNodeCreateTime",
      xml_read: {name: "CacheNodeCreateTime", kind: :read_time}

    # The date and time when the source node's metadata and cache data set
    # was obtained for the snapshot.
    member snapshot_create_time : ::Time, "SnapshotCreateTime",
      xml_read: {name: "SnapshotCreateTime", kind: :read_time}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::NodeUpdateInitiatedBy, NodeUpdateInitiatedBy,
    {System, "system", ""},
    {Customer, "customer", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::NodeUpdateStatus, NodeUpdateStatus,
    {NotApplied, "not-applied", ""},
    {WaitingToStart, "waiting-to-start", ""},
    {InProgress, "in-progress", ""},
    {Stopping, "stopping", ""},
    {Stopped, "stopped", ""},
    {Complete, "complete", ""},
  )

  # Describes a notification topic and its status. Notification topics are
  # used for publishing ElastiCache events to subscribers using Amazon
  # Simple Notification Service (SNS).
  class NotificationConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) that identifies the topic.
    member topic_arn : ::String, "TopicArn",
      xml_read: {name: "TopicArn", kind: :read_text}

    # The current state of the topic.
    member topic_status : ::String, "TopicStatus",
      xml_read: {name: "TopicStatus", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::OutpostMode, OutpostMode,
    {SingleOutpost, "single-outpost", ""},
    {CrossOutpost, "cross-outpost", ""},
  )

  # Describes an individual setting that controls some aspect of ElastiCache
  # behavior.
  class Parameter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the parameter.
    member parameter_name : ::String, "ParameterName",
      xml_read: {name: "ParameterName", kind: :read_text}

    # The value of the parameter.
    member parameter_value : ::String, "ParameterValue",
      xml_read: {name: "ParameterValue", kind: :read_text}

    # A description of the parameter.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The source of the parameter.
    member source : ::String, "Source",
      xml_read: {name: "Source", kind: :read_text}

    # The valid data type for the parameter.
    member data_type : ::String, "DataType",
      xml_read: {name: "DataType", kind: :read_text}

    # The valid range of values for the parameter.
    member allowed_values : ::String, "AllowedValues",
      xml_read: {name: "AllowedValues", kind: :read_text}

    # Indicates whether (`true`) or not (`false`) the parameter can be
    # modified. Some parameters have security or operational implications
    # that prevent them from being changed.
    member is_modifiable : ::Bool, "IsModifiable",
      xml_read: {name: "IsModifiable", kind: :read_bool}

    # The earliest cache engine version to which the parameter can apply.
    member minimum_engine_version : ::String, "MinimumEngineVersion",
      xml_read: {name: "MinimumEngineVersion", kind: :read_text}

    # Indicates whether a change to the parameter is applied immediately or
    # requires a reboot for the change to be applied. You can force a reboot
    # or wait until the next maintenance window's reboot. For more
    # information, see [Rebooting a
    # Cluster](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/Clusters.Rebooting.html).
    member change_type : (AWS::ElastiCache::ChangeType | ::String), "ChangeType",
      xml_read: {name: "ChangeType", kind: :enum}

    define_shape_methods
  end

  # Describes a name-value pair that is used to update the value of a
  # parameter.
  class ParameterNameValue
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the parameter.
    member parameter_name : ::String, "ParameterName",
      query: {key: "ParameterName", kind: :scalar}

    # The value of the parameter.
    member parameter_value : ::String, "ParameterValue",
      query: {key: "ParameterValue", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::PendingAutomaticFailoverStatus, PendingAutomaticFailoverStatus,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  # The log delivery configurations being modified
  class PendingLogDeliveryConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Refers to [slow-log](https://redis.io/commands/slowlog) or
    # engine-log..
    member log_type : (AWS::ElastiCache::LogType | ::String), "LogType",
      xml_read: {name: "LogType", kind: :enum}

    # Returns the destination type, either CloudWatch Logs or Kinesis Data
    # Firehose.
    member destination_type : (AWS::ElastiCache::DestinationType | ::String), "DestinationType",
      xml_read: {name: "DestinationType", kind: :enum}

    # Configuration details of either a CloudWatch Logs destination or
    # Kinesis Data Firehose destination.
    member destination_details : AWS::ElastiCache::DestinationDetails, "DestinationDetails",
      xml_read: {name: "DestinationDetails", kind: :struct}

    # Returns the log format, either JSON or TEXT
    member log_format : (AWS::ElastiCache::LogFormat | ::String), "LogFormat",
      xml_read: {name: "LogFormat", kind: :enum}

    define_shape_methods
  end

  # A group of settings that are applied to the cluster in the future, or
  # that are currently being applied.
  class PendingModifiedValues
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The new number of cache nodes for the cluster.
    #
    # For clusters running Valkey or Redis OSS, this value must be 1. For
    # clusters running Memcached, this value must be between 1 and 40.
    member num_cache_nodes : ::Int32, "NumCacheNodes",
      xml_read: {name: "NumCacheNodes", kind: :read_i32}

    # A list of cache node IDs that are being removed (or will be removed)
    # from the cluster. A node ID is a 4-digit numeric identifier (0001,
    # 0002, etc.).
    member cache_node_ids_to_remove : ::Array(::String), "CacheNodeIdsToRemove",
      xml_read: {name: "CacheNodeIdsToRemove", kind: :list, elem: :read_text}

    # The new cache engine version that the cluster runs.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The cache node type that this cluster or replication group is scaled
    # to.
    member cache_node_type : ::String, "CacheNodeType",
      xml_read: {name: "CacheNodeType", kind: :read_text}

    # The auth token status
    member auth_token_status : (AWS::ElastiCache::AuthTokenUpdateStatus | ::String), "AuthTokenStatus",
      xml_read: {name: "AuthTokenStatus", kind: :enum}

    # The log delivery configurations being modified
    member log_delivery_configurations : ::Array(AWS::ElastiCache::PendingLogDeliveryConfiguration), "LogDeliveryConfigurations",
      xml_read: {name: "LogDeliveryConfigurations", kind: :list, elem: :struct}

    # A flag that enables in-transit encryption when set to true.
    member transit_encryption_enabled : ::Bool, "TransitEncryptionEnabled",
      xml_read: {name: "TransitEncryptionEnabled", kind: :read_bool}

    # A setting that allows you to migrate your clients to use in-transit
    # encryption, with no downtime.
    member transit_encryption_mode : (AWS::ElastiCache::TransitEncryptionMode | ::String), "TransitEncryptionMode",
      xml_read: {name: "TransitEncryptionMode", kind: :enum}

    # The scaling configuration changes that are pending for the Memcached
    # cluster.
    member scale_config : AWS::ElastiCache::ScaleConfig, "ScaleConfig",
      xml_read: {name: "ScaleConfig", kind: :struct}

    define_shape_methods
  end

  class PrepareMigrationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the serverless cache to prepare for migration.
    member serverless_cache_name : ::String, "ServerlessCacheName", required: true,
      query: {key: "ServerlessCacheName", kind: :scalar}

    # **Required.**
    # The list of endpoints from which to migrate data. For serverless cache
    # migrations, the list should have only one element.
    member customer_node_endpoint_list : ::Array(AWS::ElastiCache::CustomerNodeEndpoint), "CustomerNodeEndpointList", required: true,
      query: {key: "CustomerNodeEndpointList", kind: :list}

    # The authentication configuration for connecting to the source during
    # migration.
    member source_authentication_configuration : AWS::ElastiCache::SourceAuthenticationConfiguration, "SourceAuthenticationConfiguration",
      query: {key: "SourceAuthenticationConfiguration", kind: :nested}

    # The TLS configuration for connecting to the source during migration.
    member source_tls_configuration : AWS::ElastiCache::SourceTlsConfiguration, "SourceTlsConfiguration",
      query: {key: "SourceTlsConfiguration", kind: :nested}

    define_shape_methods
  end

  class PrepareMigrationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides the details of the serverless cache prepared for migration.
    member serverless_cache : AWS::ElastiCache::ServerlessCache, "ServerlessCache",
      xml_read: {name: "ServerlessCache", kind: :struct}

    define_shape_methods
  end

  # Update action that has been processed for the corresponding apply/stop
  # request
  class ProcessedUpdateAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the replication group
    member replication_group_id : ::String, "ReplicationGroupId",
      xml_read: {name: "ReplicationGroupId", kind: :read_text}

    # The ID of the cache cluster
    member cache_cluster_id : ::String, "CacheClusterId",
      xml_read: {name: "CacheClusterId", kind: :read_text}

    # The unique ID of the service update
    member service_update_name : ::String, "ServiceUpdateName",
      xml_read: {name: "ServiceUpdateName", kind: :read_text}

    # The status of the update action on the Valkey or Redis OSS cluster
    member update_action_status : (AWS::ElastiCache::UpdateActionStatus | ::String), "UpdateActionStatus",
      xml_read: {name: "UpdateActionStatus", kind: :enum}

    define_shape_methods
  end

  # Represents the input of a `PurchaseReservedCacheNodesOffering`
  # operation.
  class PurchaseReservedCacheNodesOfferingMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID of the reserved cache node offering to purchase.
    #
    # Example: `438012d3-4052-4cc7-b2e3-8d3372e0e706`
    member reserved_cache_nodes_offering_id : ::String, "ReservedCacheNodesOfferingId", required: true,
      query: {key: "ReservedCacheNodesOfferingId", kind: :scalar}

    # A customer-specified identifier to track this reservation.
    #
    # **Note:**
    #
    # The Reserved Cache Node ID is an unique customer-specified identifier
    # to track this reservation. If this parameter is not specified,
    # ElastiCache automatically generates an identifier for the reservation.
    #
    # Example: myreservationID
    member reserved_cache_node_id : ::String, "ReservedCacheNodeId",
      query: {key: "ReservedCacheNodeId", kind: :scalar}

    # The number of cache node instances to reserve.
    #
    # Default: `1`
    member cache_node_count : ::Int32, "CacheNodeCount",
      query: {key: "CacheNodeCount", kind: :scalar}

    # A list of tags to be added to this resource. A tag is a key-value
    # pair. A tag key must be accompanied by a tag value, although null is
    # accepted.
    member tags : ::Array(AWS::ElastiCache::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class PurchaseReservedCacheNodesOfferingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member reserved_cache_node : AWS::ElastiCache::ReservedCacheNode, "ReservedCacheNode",
      xml_read: {name: "ReservedCacheNode", kind: :struct}

    define_shape_methods
  end

  class RebalanceSlotsInGlobalReplicationGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Global datastore
    member global_replication_group_id : ::String, "GlobalReplicationGroupId", required: true,
      query: {key: "GlobalReplicationGroupId", kind: :scalar}

    # **Required.**
    # If `True`, redistribution is applied immediately.
    member apply_immediately : ::Bool, "ApplyImmediately", required: true,
      query: {key: "ApplyImmediately", kind: :scalar}

    define_shape_methods
  end

  class RebalanceSlotsInGlobalReplicationGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_replication_group : AWS::ElastiCache::GlobalReplicationGroup, "GlobalReplicationGroup",
      xml_read: {name: "GlobalReplicationGroup", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `RebootCacheCluster` operation.
  class RebootCacheClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The cluster identifier. This parameter is stored as a lowercase
    # string.
    member cache_cluster_id : ::String, "CacheClusterId", required: true,
      query: {key: "CacheClusterId", kind: :scalar}

    # **Required.**
    # A list of cache node IDs to reboot. A node ID is a numeric identifier
    # (0001, 0002, etc.). To reboot an entire cluster, specify all of the
    # cache node IDs.
    member cache_node_ids_to_reboot : ::Array(::String), "CacheNodeIdsToReboot", required: true,
      query: {key: "CacheNodeIdsToReboot", kind: :list, member_name: "CacheNodeId"}

    define_shape_methods
  end

  class RebootCacheClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cache_cluster : AWS::ElastiCache::CacheCluster, "CacheCluster",
      xml_read: {name: "CacheCluster", kind: :struct}

    define_shape_methods
  end

  # Contains the specific price and frequency of a recurring charges for a
  # reserved cache node, or for a reserved cache node offering.
  class RecurringCharge
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The monetary amount of the recurring charge.
    member recurring_charge_amount : ::Float64, "RecurringChargeAmount",
      xml_read: {name: "RecurringChargeAmount", kind: :read_f64}

    # The frequency of the recurring charge.
    member recurring_charge_frequency : ::String, "RecurringChargeFrequency",
      xml_read: {name: "RecurringChargeFrequency", kind: :read_text}

    define_shape_methods
  end

  # A list of the replication groups
  class RegionalConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the secondary cluster
    member replication_group_id : ::String, "ReplicationGroupId", required: true,
      query: {key: "ReplicationGroupId", kind: :scalar}

    # **Required.**
    # The Amazon region where the cluster is stored
    member replication_group_region : ::String, "ReplicationGroupRegion", required: true,
      query: {key: "ReplicationGroupRegion", kind: :scalar}

    # **Required.**
    # A list of `PreferredAvailabilityZones` objects that specifies the
    # configuration of a node group in the resharded cluster.
    member resharding_configuration : ::Array(AWS::ElastiCache::ReshardingConfiguration), "ReshardingConfiguration", required: true,
      query: {key: "ReshardingConfiguration", kind: :list, member_name: "ReshardingConfiguration"}

    define_shape_methods
  end

  # Represents the input of a `RemoveTagsFromResource` operation.
  class RemoveTagsFromResourceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource from which you want the
    # tags removed, for example
    # `arn:aws:elasticache:us-west-2:0123456789:cluster:myCluster` or
    # `arn:aws:elasticache:us-west-2:0123456789:snapshot:mySnapshot`.
    #
    # For more information about ARNs, see [Amazon Resource Names (ARNs) and
    # Amazon Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member resource_name : ::String, "ResourceName", required: true,
      query: {key: "ResourceName", kind: :scalar}

    # **Required.**
    # A list of `TagKeys` identifying the tags you want removed from the
    # named resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  # Contains all of the attributes of a specific Valkey or Redis OSS
  # replication group.
  class ReplicationGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier for the replication group.
    member replication_group_id : ::String, "ReplicationGroupId",
      xml_read: {name: "ReplicationGroupId", kind: :read_text}

    # The user supplied description of the replication group.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The name of the Global datastore and role of this replication group in
    # the Global datastore.
    member global_replication_group_info : AWS::ElastiCache::GlobalReplicationGroupInfo, "GlobalReplicationGroupInfo",
      xml_read: {name: "GlobalReplicationGroupInfo", kind: :struct}

    # The current state of this replication group - `creating`, `available`,
    # `modifying`, `deleting`, `create-failed`, `snapshotting`.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # A group of settings to be applied to the replication group, either
    # immediately or during the next maintenance window.
    member pending_modified_values : AWS::ElastiCache::ReplicationGroupPendingModifiedValues, "PendingModifiedValues",
      xml_read: {name: "PendingModifiedValues", kind: :struct}

    # The names of all the cache clusters that are part of this replication
    # group.
    member member_clusters : ::Array(::String), "MemberClusters",
      xml_read: {name: "MemberClusters", kind: :list, elem: :read_text}

    # A list of node groups in this replication group. For Valkey or Redis
    # OSS (cluster mode disabled) replication groups, this is a
    # single-element list. For Valkey or Redis OSS (cluster mode enabled)
    # replication groups, the list contains an entry for each node group
    # (shard).
    member node_groups : ::Array(AWS::ElastiCache::NodeGroup), "NodeGroups",
      xml_read: {name: "NodeGroups", kind: :list, elem: :struct}

    # The cluster ID that is used as the daily snapshot source for the
    # replication group.
    member snapshotting_cluster_id : ::String, "SnapshottingClusterId",
      xml_read: {name: "SnapshottingClusterId", kind: :read_text}

    # Indicates the status of automatic failover for this Valkey or Redis
    # OSS replication group.
    member automatic_failover : (AWS::ElastiCache::AutomaticFailoverStatus | ::String), "AutomaticFailover",
      xml_read: {name: "AutomaticFailover", kind: :enum}

    # A flag indicating if you have Multi-AZ enabled to enhance fault
    # tolerance. For more information, see [Minimizing Downtime:
    # Multi-AZ](http://docs.aws.amazon.com/AmazonElastiCache/latest/dg/AutoFailover.html)
    member multi_az : (AWS::ElastiCache::MultiAZStatus | ::String), "MultiAZ",
      xml_read: {name: "MultiAZ", kind: :enum}

    # The configuration endpoint for this replication group. Use the
    # configuration endpoint to connect to this replication group.
    member configuration_endpoint : AWS::ElastiCache::Endpoint, "ConfigurationEndpoint",
      xml_read: {name: "ConfigurationEndpoint", kind: :struct}

    # The number of days for which ElastiCache retains automatic cluster
    # snapshots before deleting them. For example, if you set
    # `SnapshotRetentionLimit` to 5, a snapshot that was taken today is
    # retained for 5 days before being deleted.
    #
    # **Important:**
    #
    # If the value of `SnapshotRetentionLimit` is set to zero (0), backups
    # are turned off.
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit",
      xml_read: {name: "SnapshotRetentionLimit", kind: :read_i32}

    # The daily time range (in UTC) during which ElastiCache begins taking a
    # daily snapshot of your node group (shard).
    #
    # Example: `05:00-09:00`
    #
    # If you do not specify this parameter, ElastiCache automatically
    # chooses an appropriate time range.
    #
    # **Note:**
    #
    # This parameter is only valid if the `Engine` parameter is `redis`.
    member snapshot_window : ::String, "SnapshotWindow",
      xml_read: {name: "SnapshotWindow", kind: :read_text}

    # A flag indicating whether or not this replication group is cluster
    # enabled; i.e., whether its data can be partitioned across multiple
    # shards (API/CLI: node groups).
    #
    # Valid values: `true` | `false`
    member cluster_enabled : ::Bool, "ClusterEnabled",
      xml_read: {name: "ClusterEnabled", kind: :read_bool}

    # The name of the compute and memory capacity node type for each node in
    # the replication group.
    member cache_node_type : ::String, "CacheNodeType",
      xml_read: {name: "CacheNodeType", kind: :read_text}

    # A flag that enables using an `AuthToken` (password) when issuing
    # Valkey or Redis OSS commands.
    #
    # Default: `false`
    member auth_token_enabled : ::Bool, "AuthTokenEnabled",
      xml_read: {name: "AuthTokenEnabled", kind: :read_bool}

    # The date the auth token was last modified
    member auth_token_last_modified_date : ::Time, "AuthTokenLastModifiedDate",
      xml_read: {name: "AuthTokenLastModifiedDate", kind: :read_time}

    # A flag that enables in-transit encryption when set to `true`.
    #
    # **Required:** Only available when creating a replication group in an
    # Amazon VPC using Redis OSS version `3.2.6`, `4.x` or later.
    #
    # Default: `false`
    member transit_encryption_enabled : ::Bool, "TransitEncryptionEnabled",
      xml_read: {name: "TransitEncryptionEnabled", kind: :read_bool}

    # A flag that enables encryption at-rest on the cluster when set to
    # `true`. In some cases, encryption at-rest may be enabled even when
    # this value is false. Use `StorageEncryptionType` to view the effective
    # encryption state of a cluster.
    #
    # You cannot modify the value of `AtRestEncryptionEnabled` after the
    # cluster is created.
    #
    # Default: `true` when using Valkey, `false` when using Redis OSS
    member at_rest_encryption_enabled : ::Bool, "AtRestEncryptionEnabled",
      xml_read: {name: "AtRestEncryptionEnabled", kind: :read_bool}

    # The outpost ARNs of the replication group's member clusters.
    member member_clusters_outpost_arns : ::Array(::String), "MemberClustersOutpostArns",
      xml_read: {name: "MemberClustersOutpostArns", kind: :list, elem: :read_text}

    # The ID of the KMS key used to encrypt the disk in the cluster.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # Indicates the type of encryption for data stored at rest in the
    # replication group. The value is `none` if at-rest encryption is not
    # enabled, `sse-elasticache` if an ElastiCache service-managed key is
    # used, or `sse-kms` if a customer-managed KMS key is used.
    member storage_encryption_type : (AWS::ElastiCache::StorageEncryptionType | ::String), "StorageEncryptionType",
      xml_read: {name: "StorageEncryptionType", kind: :enum}

    # The ARN (Amazon Resource Name) of the replication group.
    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    # The ID of the user group associated to the replication group.
    member user_group_ids : ::Array(::String), "UserGroupIds",
      xml_read: {name: "UserGroupIds", kind: :list, elem: :read_text}

    # Returns the destination, format and type of the logs.
    member log_delivery_configurations : ::Array(AWS::ElastiCache::LogDeliveryConfiguration), "LogDeliveryConfigurations",
      xml_read: {name: "LogDeliveryConfigurations", kind: :list, elem: :struct}

    # The date and time when the cluster was created.
    member replication_group_create_time : ::Time, "ReplicationGroupCreateTime",
      xml_read: {name: "ReplicationGroupCreateTime", kind: :read_time}

    # Enables data tiering. Data tiering is only supported for replication
    # groups using the r6gd node type. This parameter must be set to true
    # when using r6gd nodes. For more information, see [Data
    # tiering](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/data-tiering.html).
    member data_tiering : (AWS::ElastiCache::DataTieringStatus | ::String), "DataTiering",
      xml_read: {name: "DataTiering", kind: :enum}

    # If you are running Valkey 7.2 and above, or Redis OSS engine version
    # 6.0 and above, set this parameter to yes if you want to opt-in to the
    # next auto minor version upgrade campaign. This parameter is disabled
    # for previous versions.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      xml_read: {name: "AutoMinorVersionUpgrade", kind: :read_bool}

    # Must be either `ipv4` | `ipv6` | `dual_stack`. IPv6 is supported for
    # workloads using Valkey 7.2 and above, Redis OSS engine version 6.2 to
    # 7.1 or Memcached engine version 1.6.6 and above on all instances built
    # on the [Nitro system](http://aws.amazon.com/ec2/nitro/).
    member network_type : (AWS::ElastiCache::NetworkType | ::String), "NetworkType",
      xml_read: {name: "NetworkType", kind: :enum}

    # The network type you choose when modifying a cluster, either `ipv4` |
    # `ipv6`. IPv6 is supported for workloads using Valkey 7.2 and above,
    # Redis OSS engine version 6.2 to 7.1 or Memcached engine version 1.6.6
    # and above on all instances built on the [Nitro
    # system](http://aws.amazon.com/ec2/nitro/).
    member ip_discovery : (AWS::ElastiCache::IpDiscovery | ::String), "IpDiscovery",
      xml_read: {name: "IpDiscovery", kind: :enum}

    # A setting that allows you to migrate your clients to use in-transit
    # encryption, with no downtime.
    member transit_encryption_mode : (AWS::ElastiCache::TransitEncryptionMode | ::String), "TransitEncryptionMode",
      xml_read: {name: "TransitEncryptionMode", kind: :enum}

    # Enabled or Disabled. To modify cluster mode from Disabled to Enabled,
    # you must first set the cluster mode to Compatible. Compatible mode
    # allows your Valkey or Redis OSS clients to connect using both cluster
    # mode enabled and cluster mode disabled. After you migrate all Valkey
    # or Redis OSS clients to use cluster mode enabled, you can then
    # complete cluster mode configuration and set the cluster mode to
    # Enabled.
    member cluster_mode : (AWS::ElastiCache::ClusterMode | ::String), "ClusterMode",
      xml_read: {name: "ClusterMode", kind: :enum}

    # The engine used in a replication group. The options are valkey,
    # memcached or redis.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The durability setting of the replication group. For more information,
    # see
    # [Durability](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/durability.html).
    member durability : (AWS::ElastiCache::Durability | ::String), "Durability",
      xml_read: {name: "Durability", kind: :enum}

    # The effective durability of the replication group. When `Durability`
    # is set to `default`, the service resolves the actual durability based
    # on the engine version, cluster mode, and other parameters. This field
    # reflects the resolved value. For more information, see [Configuring
    # Durability](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/Durability.Configuring.html).
    member effective_durability : (AWS::ElastiCache::EffectiveDurability | ::String), "EffectiveDurability",
      xml_read: {name: "EffectiveDurability", kind: :enum}

    define_shape_methods
  end

  # The specified replication group already exists.
  class ReplicationGroupAlreadyExistsFault < ServiceError
    query_error
  end

  # The targeted replication group is not available.
  class ReplicationGroupAlreadyUnderMigrationFault < ServiceError
    query_error
  end

  # Represents the output of a `DescribeReplicationGroups` operation.
  class ReplicationGroupMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides an identifier to allow retrieval of paginated results.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of replication groups. Each item in the list contains detailed
    # information about one replication group.
    member replication_groups : ::Array(AWS::ElastiCache::ReplicationGroup), "ReplicationGroups",
      xml_read: {name: "ReplicationGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The specified replication group does not exist.
  class ReplicationGroupNotFoundFault < ServiceError
    query_error
  end

  # The designated replication group is not available for data migration.
  class ReplicationGroupNotUnderMigrationFault < ServiceError
    query_error
  end

  # The settings to be applied to the Valkey or Redis OSS replication group,
  # either immediately or during the next maintenance window.
  class ReplicationGroupPendingModifiedValues
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The primary cluster ID that is applied immediately (if
    # `--apply-immediately` was specified), or during the next maintenance
    # window.
    member primary_cluster_id : ::String, "PrimaryClusterId",
      xml_read: {name: "PrimaryClusterId", kind: :read_text}

    # Indicates the status of automatic failover for this Valkey or Redis
    # OSS replication group.
    member automatic_failover_status : (AWS::ElastiCache::PendingAutomaticFailoverStatus | ::String), "AutomaticFailoverStatus",
      xml_read: {name: "AutomaticFailoverStatus", kind: :enum}

    # The status of an online resharding operation.
    member resharding : AWS::ElastiCache::ReshardingStatus, "Resharding",
      xml_read: {name: "Resharding", kind: :struct}

    # The auth token status
    member auth_token_status : (AWS::ElastiCache::AuthTokenUpdateStatus | ::String), "AuthTokenStatus",
      xml_read: {name: "AuthTokenStatus", kind: :enum}

    # The user group being modified.
    member user_groups : AWS::ElastiCache::UserGroupsUpdateStatus, "UserGroups",
      xml_read: {name: "UserGroups", kind: :struct}

    # The log delivery configurations being modified
    member log_delivery_configurations : ::Array(AWS::ElastiCache::PendingLogDeliveryConfiguration), "LogDeliveryConfigurations",
      xml_read: {name: "LogDeliveryConfigurations", kind: :list, elem: :struct}

    # A flag that enables in-transit encryption when set to true.
    member transit_encryption_enabled : ::Bool, "TransitEncryptionEnabled",
      xml_read: {name: "TransitEncryptionEnabled", kind: :read_bool}

    # A setting that allows you to migrate your clients to use in-transit
    # encryption, with no downtime.
    member transit_encryption_mode : (AWS::ElastiCache::TransitEncryptionMode | ::String), "TransitEncryptionMode",
      xml_read: {name: "TransitEncryptionMode", kind: :enum}

    # Enabled or Disabled. To modify cluster mode from Disabled to Enabled,
    # you must first set the cluster mode to Compatible. Compatible mode
    # allows your Valkey or Redis OSS clients to connect using both cluster
    # mode enabled and cluster mode disabled. After you migrate all Valkey
    # or Redis OSS clients to use cluster mode enabled, you can then
    # complete cluster mode configuration and set the cluster mode to
    # Enabled.
    member cluster_mode : (AWS::ElastiCache::ClusterMode | ::String), "ClusterMode",
      xml_read: {name: "ClusterMode", kind: :enum}

    define_shape_methods
  end

  # Represents the output of a `PurchaseReservedCacheNodesOffering`
  # operation.
  class ReservedCacheNode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier for the reservation.
    member reserved_cache_node_id : ::String, "ReservedCacheNodeId",
      xml_read: {name: "ReservedCacheNodeId", kind: :read_text}

    # The offering identifier.
    member reserved_cache_nodes_offering_id : ::String, "ReservedCacheNodesOfferingId",
      xml_read: {name: "ReservedCacheNodesOfferingId", kind: :read_text}

    # The cache node type for the reserved cache nodes.
    #
    # The following node types are supported by ElastiCache. Generally
    # speaking, the current generation types provide more memory and
    # computational power at lower cost when compared to their equivalent
    # previous generation counterparts.
    #
    # - General purpose: Current generation: **M7g node types**:
    #   `cache.m7g.large`, `cache.m7g.xlarge`, `cache.m7g.2xlarge`,
    #   `cache.m7g.4xlarge`, `cache.m7g.8xlarge`, `cache.m7g.12xlarge`,
    #   `cache.m7g.16xlarge` For region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **M6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.m6g.large`, `cache.m6g.xlarge`, `cache.m6g.2xlarge`,
    #   `cache.m6g.4xlarge`, `cache.m6g.8xlarge`, `cache.m6g.12xlarge`,
    #   `cache.m6g.16xlarge` **M5 node types:** `cache.m5.large`,
    #   `cache.m5.xlarge`, `cache.m5.2xlarge`, `cache.m5.4xlarge`,
    #   `cache.m5.12xlarge`, `cache.m5.24xlarge` **M4 node types:**
    #   `cache.m4.large`, `cache.m4.xlarge`, `cache.m4.2xlarge`,
    #   `cache.m4.4xlarge`, `cache.m4.10xlarge` **T4g node types**
    #   (available only for Redis OSS engine version 5.0.6 onward and
    #   Memcached engine version 1.5.16 onward): `cache.t4g.micro`,
    #   `cache.t4g.small`, `cache.t4g.medium` **T3 node types:**
    #   `cache.t3.micro`, `cache.t3.small`, `cache.t3.medium` **T2 node
    #   types:** `cache.t2.micro`, `cache.t2.small`, `cache.t2.medium`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **T1 node types:** `cache.t1.micro` **M1 node types:**
    #   `cache.m1.small`, `cache.m1.medium`, `cache.m1.large`,
    #   `cache.m1.xlarge` **M3 node types:** `cache.m3.medium`,
    #   `cache.m3.large`, `cache.m3.xlarge`, `cache.m3.2xlarge`
    #
    # Compute optimized:
    #
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **C1 node types:** `cache.c1.xlarge`
    #
    # Memory optimized:
    #
    # - Current generation: **R7g node types**: `cache.r7g.large`,
    #   `cache.r7g.xlarge`, `cache.r7g.2xlarge`, `cache.r7g.4xlarge`,
    #   `cache.r7g.8xlarge`, `cache.r7g.12xlarge`, `cache.r7g.16xlarge` For
    #   region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **R6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.r6g.large`, `cache.r6g.xlarge`, `cache.r6g.2xlarge`,
    #   `cache.r6g.4xlarge`, `cache.r6g.8xlarge`, `cache.r6g.12xlarge`,
    #   `cache.r6g.16xlarge` **R5 node types:** `cache.r5.large`,
    #   `cache.r5.xlarge`, `cache.r5.2xlarge`, `cache.r5.4xlarge`,
    #   `cache.r5.12xlarge`, `cache.r5.24xlarge` **R4 node types:**
    #   `cache.r4.large`, `cache.r4.xlarge`, `cache.r4.2xlarge`,
    #   `cache.r4.4xlarge`, `cache.r4.8xlarge`, `cache.r4.16xlarge`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **M2 node types:** `cache.m2.xlarge`, `cache.m2.2xlarge`,
    #   `cache.m2.4xlarge` **R3 node types:** `cache.r3.large`,
    #   `cache.r3.xlarge`, `cache.r3.2xlarge`, `cache.r3.4xlarge`,
    #   `cache.r3.8xlarge`
    #
    # **Additional node type info**
    #
    # - All current generation instance types are created in Amazon VPC by
    #   default.
    # - Valkey or Redis OSS append-only files (AOF) are not supported for T1
    #   or T2 instances.
    # - Valkey or Redis OSS Multi-AZ with automatic failover is not
    #   supported on T1 instances.
    # - The configuration variables `appendonly` and `appendfsync` are not
    #   supported on Valkey, or on Redis OSS version 2.8.22 and later.
    member cache_node_type : ::String, "CacheNodeType",
      xml_read: {name: "CacheNodeType", kind: :read_text}

    # The time the reservation started.
    member start_time : ::Time, "StartTime",
      xml_read: {name: "StartTime", kind: :read_time}

    # The duration of the reservation in seconds.
    member duration : ::Int32, "Duration",
      xml_read: {name: "Duration", kind: :read_i32}

    # The fixed price charged for this reserved cache node.
    member fixed_price : ::Float64, "FixedPrice",
      xml_read: {name: "FixedPrice", kind: :read_f64}

    # The hourly price charged for this reserved cache node.
    member usage_price : ::Float64, "UsagePrice",
      xml_read: {name: "UsagePrice", kind: :read_f64}

    # The number of cache nodes that have been reserved.
    member cache_node_count : ::Int32, "CacheNodeCount",
      xml_read: {name: "CacheNodeCount", kind: :read_i32}

    # The description of the reserved cache node.
    member product_description : ::String, "ProductDescription",
      xml_read: {name: "ProductDescription", kind: :read_text}

    # The offering type of this reserved cache node.
    member offering_type : ::String, "OfferingType",
      xml_read: {name: "OfferingType", kind: :read_text}

    # The state of the reserved cache node.
    member state : ::String, "State",
      xml_read: {name: "State", kind: :read_text}

    # The recurring price charged to run this reserved cache node.
    member recurring_charges : ::Array(AWS::ElastiCache::RecurringCharge), "RecurringCharges",
      xml_read: {name: "RecurringCharges", kind: :list, elem: :struct}

    # The Amazon Resource Name (ARN) of the reserved cache node.
    #
    # Example:
    # `arn:aws:elasticache:us-east-1:123456789012:reserved-instance:ri-2017-03-27-08-33-25-582`
    member reservation_arn : ::String, "ReservationARN",
      xml_read: {name: "ReservationARN", kind: :read_text}

    define_shape_methods
  end

  # You already have a reservation with the given identifier.
  class ReservedCacheNodeAlreadyExistsFault < ServiceError
    query_error
  end

  # Represents the output of a `DescribeReservedCacheNodes` operation.
  class ReservedCacheNodeMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides an identifier to allow retrieval of paginated results.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of reserved cache nodes. Each element in the list contains
    # detailed information about one node.
    member reserved_cache_nodes : ::Array(AWS::ElastiCache::ReservedCacheNode), "ReservedCacheNodes",
      xml_read: {name: "ReservedCacheNodes", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The requested reserved cache node was not found.
  class ReservedCacheNodeNotFoundFault < ServiceError
    query_error
  end

  # The request cannot be processed because it would exceed the user's cache
  # node quota.
  class ReservedCacheNodeQuotaExceededFault < ServiceError
    query_error
  end

  # Describes all of the attributes of a reserved cache node offering.
  class ReservedCacheNodesOffering
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique identifier for the reserved cache node offering.
    member reserved_cache_nodes_offering_id : ::String, "ReservedCacheNodesOfferingId",
      xml_read: {name: "ReservedCacheNodesOfferingId", kind: :read_text}

    # The cache node type for the reserved cache node.
    #
    # The following node types are supported by ElastiCache. Generally
    # speaking, the current generation types provide more memory and
    # computational power at lower cost when compared to their equivalent
    # previous generation counterparts.
    #
    # - General purpose: Current generation: **M7g node types**:
    #   `cache.m7g.large`, `cache.m7g.xlarge`, `cache.m7g.2xlarge`,
    #   `cache.m7g.4xlarge`, `cache.m7g.8xlarge`, `cache.m7g.12xlarge`,
    #   `cache.m7g.16xlarge` For region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **M6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.m6g.large`, `cache.m6g.xlarge`, `cache.m6g.2xlarge`,
    #   `cache.m6g.4xlarge`, `cache.m6g.8xlarge`, `cache.m6g.12xlarge`,
    #   `cache.m6g.16xlarge` **M5 node types:** `cache.m5.large`,
    #   `cache.m5.xlarge`, `cache.m5.2xlarge`, `cache.m5.4xlarge`,
    #   `cache.m5.12xlarge`, `cache.m5.24xlarge` **M4 node types:**
    #   `cache.m4.large`, `cache.m4.xlarge`, `cache.m4.2xlarge`,
    #   `cache.m4.4xlarge`, `cache.m4.10xlarge` **T4g node types**
    #   (available only for Redis OSS engine version 5.0.6 onward and
    #   Memcached engine version 1.5.16 onward): `cache.t4g.micro`,
    #   `cache.t4g.small`, `cache.t4g.medium` **T3 node types:**
    #   `cache.t3.micro`, `cache.t3.small`, `cache.t3.medium` **T2 node
    #   types:** `cache.t2.micro`, `cache.t2.small`, `cache.t2.medium`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **T1 node types:** `cache.t1.micro` **M1 node types:**
    #   `cache.m1.small`, `cache.m1.medium`, `cache.m1.large`,
    #   `cache.m1.xlarge` **M3 node types:** `cache.m3.medium`,
    #   `cache.m3.large`, `cache.m3.xlarge`, `cache.m3.2xlarge`
    #
    # Compute optimized:
    #
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **C1 node types:** `cache.c1.xlarge`
    #
    # Memory optimized:
    #
    # - Current generation: **R7g node types**: `cache.r7g.large`,
    #   `cache.r7g.xlarge`, `cache.r7g.2xlarge`, `cache.r7g.4xlarge`,
    #   `cache.r7g.8xlarge`, `cache.r7g.12xlarge`, `cache.r7g.16xlarge` For
    #   region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **R6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.r6g.large`, `cache.r6g.xlarge`, `cache.r6g.2xlarge`,
    #   `cache.r6g.4xlarge`, `cache.r6g.8xlarge`, `cache.r6g.12xlarge`,
    #   `cache.r6g.16xlarge` **R5 node types:** `cache.r5.large`,
    #   `cache.r5.xlarge`, `cache.r5.2xlarge`, `cache.r5.4xlarge`,
    #   `cache.r5.12xlarge`, `cache.r5.24xlarge` **R4 node types:**
    #   `cache.r4.large`, `cache.r4.xlarge`, `cache.r4.2xlarge`,
    #   `cache.r4.4xlarge`, `cache.r4.8xlarge`, `cache.r4.16xlarge`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **M2 node types:** `cache.m2.xlarge`, `cache.m2.2xlarge`,
    #   `cache.m2.4xlarge` **R3 node types:** `cache.r3.large`,
    #   `cache.r3.xlarge`, `cache.r3.2xlarge`, `cache.r3.4xlarge`,
    #   `cache.r3.8xlarge`
    #
    # **Additional node type info**
    #
    # - All current generation instance types are created in Amazon VPC by
    #   default.
    # - Valkey or Redis OSS append-only files (AOF) are not supported for T1
    #   or T2 instances.
    # - Valkey or Redis OSS Multi-AZ with automatic failover is not
    #   supported on T1 instances.
    # - The configuration variables `appendonly` and `appendfsync` are not
    #   supported on Valkey, or on Redis OSS version 2.8.22 and later.
    member cache_node_type : ::String, "CacheNodeType",
      xml_read: {name: "CacheNodeType", kind: :read_text}

    # The duration of the offering. in seconds.
    member duration : ::Int32, "Duration",
      xml_read: {name: "Duration", kind: :read_i32}

    # The fixed price charged for this offering.
    member fixed_price : ::Float64, "FixedPrice",
      xml_read: {name: "FixedPrice", kind: :read_f64}

    # The hourly price charged for this offering.
    member usage_price : ::Float64, "UsagePrice",
      xml_read: {name: "UsagePrice", kind: :read_f64}

    # The cache engine used by the offering.
    member product_description : ::String, "ProductDescription",
      xml_read: {name: "ProductDescription", kind: :read_text}

    # The offering type.
    member offering_type : ::String, "OfferingType",
      xml_read: {name: "OfferingType", kind: :read_text}

    # The recurring price charged to run this reserved cache node.
    member recurring_charges : ::Array(AWS::ElastiCache::RecurringCharge), "RecurringCharges",
      xml_read: {name: "RecurringCharges", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents the output of a `DescribeReservedCacheNodesOfferings`
  # operation.
  class ReservedCacheNodesOfferingMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides an identifier to allow retrieval of paginated results.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of reserved cache node offerings. Each element in the list
    # contains detailed information about one offering.
    member reserved_cache_nodes_offerings : ::Array(AWS::ElastiCache::ReservedCacheNodesOffering), "ReservedCacheNodesOfferings",
      xml_read: {name: "ReservedCacheNodesOfferings", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The requested cache node offering does not exist.
  class ReservedCacheNodesOfferingNotFoundFault < ServiceError
    query_error
  end

  # Represents the input of a `ResetCacheParameterGroup` operation.
  class ResetCacheParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cache parameter group to reset.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName", required: true,
      query: {key: "CacheParameterGroupName", kind: :scalar}

    # If `true`, all parameters in the cache parameter group are reset to
    # their default values. If `false`, only the parameters listed by
    # `ParameterNameValues` are reset to their default values.
    #
    # Valid values: `true` | `false`
    member reset_all_parameters : ::Bool, "ResetAllParameters",
      query: {key: "ResetAllParameters", kind: :scalar}

    # An array of parameter names to reset to their default values. If
    # `ResetAllParameters` is `true`, do not use `ParameterNameValues`. If
    # `ResetAllParameters` is `false`, you must specify the name of at least
    # one parameter to reset.
    member parameter_name_values : ::Array(AWS::ElastiCache::ParameterNameValue), "ParameterNameValues",
      query: {key: "ParameterNameValues", kind: :list, member_name: "ParameterNameValue"}

    define_shape_methods
  end

  # A list of `PreferredAvailabilityZones` objects that specifies the
  # configuration of a node group in the resharded cluster.
  class ReshardingConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Either the ElastiCache supplied 4-digit id or a user supplied id for
    # the node group these configuration values apply to.
    member node_group_id : ::String, "NodeGroupId",
      query: {key: "NodeGroupId", kind: :scalar}

    # A list of preferred availability zones for the nodes in this cluster.
    member preferred_availability_zones : ::Array(::String), "PreferredAvailabilityZones",
      query: {key: "PreferredAvailabilityZones", kind: :list, member_name: "AvailabilityZone"}

    define_shape_methods
  end

  # The status of an online resharding operation.
  class ReshardingStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Represents the progress of an online resharding operation.
    member slot_migration : AWS::ElastiCache::SlotMigration, "SlotMigration",
      xml_read: {name: "SlotMigration", kind: :struct}

    define_shape_methods
  end

  # Represents the input of a `RevokeCacheSecurityGroupIngress` operation.
  class RevokeCacheSecurityGroupIngressMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cache security group to revoke ingress from.
    member cache_security_group_name : ::String, "CacheSecurityGroupName", required: true,
      query: {key: "CacheSecurityGroupName", kind: :scalar}

    # **Required.**
    # The name of the Amazon EC2 security group to revoke access from.
    member ec2_security_group_name : ::String, "EC2SecurityGroupName", required: true,
      query: {key: "EC2SecurityGroupName", kind: :scalar}

    # **Required.**
    # The Amazon account number of the Amazon EC2 security group owner. Note
    # that this is not the same thing as an Amazon access key ID - you must
    # provide a valid Amazon account number for this parameter.
    member ec2_security_group_owner_id : ::String, "EC2SecurityGroupOwnerId", required: true,
      query: {key: "EC2SecurityGroupOwnerId", kind: :scalar}

    define_shape_methods
  end

  class RevokeCacheSecurityGroupIngressResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member cache_security_group : AWS::ElastiCache::CacheSecurityGroup, "CacheSecurityGroup",
      xml_read: {name: "CacheSecurityGroup", kind: :struct}

    define_shape_methods
  end

  # Configuration settings for horizontal or vertical scaling operations on
  # Memcached clusters.
  class ScaleConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The percentage by which to scale the Memcached cluster, either
    # horizontally by adding nodes or vertically by increasing resources.
    member scale_percentage : ::Int32, "ScalePercentage",
      query: {key: "ScalePercentage", kind: :scalar},
      xml_read: {name: "ScalePercentage", kind: :read_i32}

    # The time interval in seconds between scaling operations when
    # performing gradual scaling for a Memcached cluster.
    member scale_interval_minutes : ::Int32, "ScaleIntervalMinutes",
      query: {key: "ScaleIntervalMinutes", kind: :scalar},
      xml_read: {name: "ScaleIntervalMinutes", kind: :read_i32}

    define_shape_methods
  end

  # Configuration for authenticating with the source using Secrets Manager
  # during migration.
  class SecretManagerAuthConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ARN of the secret in Secrets Manager that contains the credentials
    # for authenticating with the source.
    member secret_arn : ::String, "SecretArn",
      query: {key: "SecretArn", kind: :scalar}

    define_shape_methods
  end

  # Represents a single cache security group and its status.
  class SecurityGroupMembership
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of the cache security group.
    member security_group_id : ::String, "SecurityGroupId",
      xml_read: {name: "SecurityGroupId", kind: :read_text}

    # The status of the cache security group membership. The status changes
    # whenever a cache security group is modified, or when the cache
    # security groups assigned to a cluster are modified.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end

  # The resource representing a serverless cache.
  class ServerlessCache
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier of the serverless cache.
    member serverless_cache_name : ::String, "ServerlessCacheName",
      xml_read: {name: "ServerlessCacheName", kind: :read_text}

    # A description of the serverless cache.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # When the serverless cache was created.
    member create_time : ::Time, "CreateTime",
      xml_read: {name: "CreateTime", kind: :read_time}

    # The current status of the serverless cache. The allowed values are
    # CREATING, AVAILABLE, DELETING, CREATE-FAILED and MODIFYING.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The engine the serverless cache is compatible with.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The version number of the engine the serverless cache is compatible
    # with.
    member major_engine_version : ::String, "MajorEngineVersion",
      xml_read: {name: "MajorEngineVersion", kind: :read_text}

    # The name and version number of the engine the serverless cache is
    # compatible with.
    member full_engine_version : ::String, "FullEngineVersion",
      xml_read: {name: "FullEngineVersion", kind: :read_text}

    # The cache usage limit for the serverless cache.
    member cache_usage_limits : AWS::ElastiCache::CacheUsageLimits, "CacheUsageLimits",
      xml_read: {name: "CacheUsageLimits", kind: :struct}

    # The ID of the Amazon Web Services Key Management Service (KMS) key
    # that is used to encrypt data at rest in the serverless cache.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # Indicates the type of encryption for data stored at rest in the
    # serverless cache. Serverless caches are always encrypted at rest. The
    # value is `sse-elasticache` if an ElastiCache service-managed key is
    # used, or `sse-kms` if a customer-managed KMS key is used.
    member storage_encryption_type : (AWS::ElastiCache::StorageEncryptionType | ::String), "StorageEncryptionType",
      xml_read: {name: "StorageEncryptionType", kind: :enum}

    # The IDs of the EC2 security groups associated with the serverless
    # cache.
    member security_group_ids : ::Array(::String), "SecurityGroupIds",
      xml_read: {name: "SecurityGroupIds", kind: :list, elem: :read_text}

    member endpoint : AWS::ElastiCache::Endpoint, "Endpoint",
      xml_read: {name: "Endpoint", kind: :struct}

    member reader_endpoint : AWS::ElastiCache::Endpoint, "ReaderEndpoint",
      xml_read: {name: "ReaderEndpoint", kind: :struct}

    # The Amazon Resource Name (ARN) of the serverless cache.
    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    # The identifier of the user group associated with the serverless cache.
    # Available for Valkey and Redis OSS only. Default is NULL.
    member user_group_id : ::String, "UserGroupId",
      xml_read: {name: "UserGroupId", kind: :read_text}

    # If no subnet IDs are given and your VPC is in us-west-1, then
    # ElastiCache will select 2 default subnets across AZs in your VPC. For
    # all other Regions, if no subnet IDs are given then ElastiCache will
    # select 3 default subnets across AZs in your default VPC.
    member subnet_ids : ::Array(::String), "SubnetIds",
      xml_read: {name: "SubnetIds", kind: :list, elem: :read_text}

    # The number of days for which ElastiCache retains automatic snapshots
    # before deleting them. Available for Valkey, Redis OSS and Serverless
    # Memcached only. The maximum value allowed is 35 days.
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit",
      xml_read: {name: "SnapshotRetentionLimit", kind: :read_i32}

    # The daily time that a cache snapshot will be created. Default is NULL,
    # i.e. snapshots will not be created at a specific time on a daily
    # basis. Available for Valkey, Redis OSS and Serverless Memcached only.
    member daily_snapshot_time : ::String, "DailySnapshotTime",
      xml_read: {name: "DailySnapshotTime", kind: :read_text}

    # The type of IP address protocol used by the serverless cache. Must be
    # either `ipv4` | `ipv6` | `dual_stack`. `ipv6` is only supported with
    # IPv6-only subnets. If not specified, defaults to `ipv4`, unless all
    # provided subnets are IPv6-only, in which case it defaults to `ipv6`.
    member network_type : (AWS::ElastiCache::NetworkType | ::String), "NetworkType",
      xml_read: {name: "NetworkType", kind: :enum}

    # The connection type for the serverless cache. Must be either `vpc` |
    # `public`. If not specified, defaults to `vpc`.
    member connection_type : (AWS::ElastiCache::ConnectionType | ::String), "ConnectionType",
      xml_read: {name: "ConnectionType", kind: :enum}

    # Provides a summary of the migration status for the serverless cache.
    member migration : AWS::ElastiCache::MigrationSummary, "Migration",
      xml_read: {name: "Migration", kind: :struct}

    # Configured integrations and their status.
    member integrations : ::Array(AWS::ElastiCache::Integration), "Integrations",
      xml_read: {name: "Integrations", kind: :list, elem: :struct}

    define_shape_methods
  end

  # A serverless cache with this name already exists.
  class ServerlessCacheAlreadyExistsFault < ServiceError
    query_error
  end

  # A migration is already in progress for this serverless cache. You cannot
  # start another migration until the current one completes.
  class ServerlessCacheAlreadyUnderMigrationFault < ServiceError
    query_error
  end

  # The configuration settings for a specific serverless cache.
  class ServerlessCacheConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of a serverless cache.
    member serverless_cache_name : ::String, "ServerlessCacheName",
      xml_read: {name: "ServerlessCacheName", kind: :read_text}

    # The engine that the serverless cache is configured with.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The engine version number that the serverless cache is configured
    # with.
    member major_engine_version : ::String, "MajorEngineVersion",
      xml_read: {name: "MajorEngineVersion", kind: :read_text}

    define_shape_methods
  end

  # The serverless cache was not found or does not exist.
  class ServerlessCacheNotFoundFault < ServiceError
    query_error
  end

  # The serverless cache is not currently under migration.
  class ServerlessCacheNotUnderMigrationFault < ServiceError
    query_error
  end

  # The number of serverless caches exceeds the customer quota.
  class ServerlessCacheQuotaForCustomerExceededFault < ServiceError
    query_error
  end

  # The resource representing a serverless cache snapshot. Available for
  # Valkey, Redis OSS and Serverless Memcached only.
  class ServerlessCacheSnapshot
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of a serverless cache snapshot. Available for Valkey,
    # Redis OSS and Serverless Memcached only.
    member serverless_cache_snapshot_name : ::String, "ServerlessCacheSnapshotName",
      xml_read: {name: "ServerlessCacheSnapshotName", kind: :read_text}

    # The Amazon Resource Name (ARN) of a serverless cache snapshot.
    # Available for Valkey, Redis OSS and Serverless Memcached only.
    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    # The ID of the Amazon Web Services Key Management Service (KMS) key of
    # a serverless cache snapshot. Available for Valkey, Redis OSS and
    # Serverless Memcached only.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # The type of snapshot of serverless cache. Available for Valkey, Redis
    # OSS and Serverless Memcached only.
    member snapshot_type : ::String, "SnapshotType",
      xml_read: {name: "SnapshotType", kind: :read_text}

    # The current status of the serverless cache. Available for Valkey,
    # Redis OSS and Serverless Memcached only.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The date and time that the source serverless cache's metadata and
    # cache data set was obtained for the snapshot. Available for Valkey,
    # Redis OSS and Serverless Memcached only.
    member create_time : ::Time, "CreateTime",
      xml_read: {name: "CreateTime", kind: :read_time}

    # The time that the serverless cache snapshot will expire. Available for
    # Valkey, Redis OSS and Serverless Memcached only.
    member expiry_time : ::Time, "ExpiryTime",
      xml_read: {name: "ExpiryTime", kind: :read_time}

    # The total size of a serverless cache snapshot, in bytes. Available for
    # Valkey, Redis OSS and Serverless Memcached only.
    member bytes_used_for_cache : ::String, "BytesUsedForCache",
      xml_read: {name: "BytesUsedForCache", kind: :read_text}

    # The configuration of the serverless cache, at the time the snapshot
    # was taken. Available for Valkey, Redis OSS and Serverless Memcached
    # only.
    member serverless_cache_configuration : AWS::ElastiCache::ServerlessCacheConfiguration, "ServerlessCacheConfiguration",
      xml_read: {name: "ServerlessCacheConfiguration", kind: :struct}

    define_shape_methods
  end

  # A serverless cache snapshot with this name already exists. Available for
  # Valkey, Redis OSS and Serverless Memcached only.
  class ServerlessCacheSnapshotAlreadyExistsFault < ServiceError
    query_error
  end

  # This serverless cache snapshot could not be found or does not exist.
  # Available for Valkey, Redis OSS and Serverless Memcached only.
  class ServerlessCacheSnapshotNotFoundFault < ServiceError
    query_error
  end

  # The number of serverless cache snapshots exceeds the customer snapshot
  # quota. Available for Valkey, Redis OSS and Serverless Memcached only.
  class ServerlessCacheSnapshotQuotaExceededFault < ServiceError
    query_error
  end

  # The specified service linked role (SLR) was not found.
  class ServiceLinkedRoleNotFoundFault < ServiceError
    query_error
  end

  # An update that you can apply to your Valkey or Redis OSS clusters.
  class ServiceUpdate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique ID of the service update
    member service_update_name : ::String, "ServiceUpdateName",
      xml_read: {name: "ServiceUpdateName", kind: :read_text}

    # The date when the service update is initially available
    member service_update_release_date : ::Time, "ServiceUpdateReleaseDate",
      xml_read: {name: "ServiceUpdateReleaseDate", kind: :read_time}

    # The date after which the service update is no longer available
    member service_update_end_date : ::Time, "ServiceUpdateEndDate",
      xml_read: {name: "ServiceUpdateEndDate", kind: :read_time}

    # The severity of the service update
    member service_update_severity : (AWS::ElastiCache::ServiceUpdateSeverity | ::String), "ServiceUpdateSeverity",
      xml_read: {name: "ServiceUpdateSeverity", kind: :enum}

    # The recommendend date to apply the service update in order to ensure
    # compliance. For information on compliance, see [Self-Service Security
    # Updates for
    # Compliance](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/elasticache-compliance.html#elasticache-compliance-self-service).
    member service_update_recommended_apply_by_date : ::Time, "ServiceUpdateRecommendedApplyByDate",
      xml_read: {name: "ServiceUpdateRecommendedApplyByDate", kind: :read_time}

    # The status of the service update
    member service_update_status : (AWS::ElastiCache::ServiceUpdateStatus | ::String), "ServiceUpdateStatus",
      xml_read: {name: "ServiceUpdateStatus", kind: :enum}

    # Provides details of the service update
    member service_update_description : ::String, "ServiceUpdateDescription",
      xml_read: {name: "ServiceUpdateDescription", kind: :read_text}

    # Reflects the nature of the service update
    member service_update_type : (AWS::ElastiCache::ServiceUpdateType | ::String), "ServiceUpdateType",
      xml_read: {name: "ServiceUpdateType", kind: :enum}

    # The Elasticache engine to which the update applies. Either Valkey,
    # Redis OSS or Memcached.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The Elasticache engine version to which the update applies. Either
    # Valkey, Redis OSS or Memcached engine version.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # Indicates whether the service update will be automatically applied
    # once the recommended apply-by date has expired.
    member auto_update_after_recommended_apply_by_date : ::Bool, "AutoUpdateAfterRecommendedApplyByDate",
      xml_read: {name: "AutoUpdateAfterRecommendedApplyByDate", kind: :read_bool}

    # The estimated length of time the service update will take
    member estimated_update_time : ::String, "EstimatedUpdateTime",
      xml_read: {name: "EstimatedUpdateTime", kind: :read_text}

    define_shape_methods
  end

  # The service update doesn't exist
  class ServiceUpdateNotFoundFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::ServiceUpdateSeverity, ServiceUpdateSeverity,
    {Critical, "critical", ""},
    {Important, "important", ""},
    {Medium, "medium", ""},
    {Low, "low", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::ServiceUpdateStatus, ServiceUpdateStatus,
    {Available, "available", ""},
    {Cancelled, "cancelled", ""},
    {Expired, "expired", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::ServiceUpdateType, ServiceUpdateType,
    {SecurityUpdate, "security-update", ""},
  )

  class ServiceUpdatesMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of service updates
    member service_updates : ::Array(AWS::ElastiCache::ServiceUpdate), "ServiceUpdates",
      xml_read: {name: "ServiceUpdates", kind: :list, elem: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::SlaMet, SlaMet,
    {Yes, "yes", ""},
    {No, "no", ""},
    {Na, "n/a", ""},
  )

  # Represents the progress of an online resharding operation.
  class SlotMigration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The percentage of the slot migration that is complete.
    member progress_percentage : ::Float64, "ProgressPercentage",
      xml_read: {name: "ProgressPercentage", kind: :read_f64}

    define_shape_methods
  end

  # Represents a copy of an entire Valkey or Redis OSS cluster as of the
  # time when the snapshot was taken.
  class Snapshot
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of a snapshot. For an automatic snapshot, the name is
    # system-generated. For a manual snapshot, this is the user-provided
    # name.
    member snapshot_name : ::String, "SnapshotName",
      xml_read: {name: "SnapshotName", kind: :read_text}

    # The unique identifier of the source replication group.
    member replication_group_id : ::String, "ReplicationGroupId",
      xml_read: {name: "ReplicationGroupId", kind: :read_text}

    # A description of the source replication group.
    member replication_group_description : ::String, "ReplicationGroupDescription",
      xml_read: {name: "ReplicationGroupDescription", kind: :read_text}

    # The user-supplied identifier of the source cluster.
    member cache_cluster_id : ::String, "CacheClusterId",
      xml_read: {name: "CacheClusterId", kind: :read_text}

    # The status of the snapshot. Valid values: `creating` | `available` |
    # `restoring` | `copying` | `deleting`.
    member snapshot_status : ::String, "SnapshotStatus",
      xml_read: {name: "SnapshotStatus", kind: :read_text}

    # Indicates whether the snapshot is from an automatic backup
    # (`automated`) or was created manually (`manual`).
    member snapshot_source : ::String, "SnapshotSource",
      xml_read: {name: "SnapshotSource", kind: :read_text}

    # The name of the compute and memory capacity node type for the source
    # cluster.
    #
    # The following node types are supported by ElastiCache. Generally
    # speaking, the current generation types provide more memory and
    # computational power at lower cost when compared to their equivalent
    # previous generation counterparts.
    #
    # - General purpose: Current generation: **M7g node types**:
    #   `cache.m7g.large`, `cache.m7g.xlarge`, `cache.m7g.2xlarge`,
    #   `cache.m7g.4xlarge`, `cache.m7g.8xlarge`, `cache.m7g.12xlarge`,
    #   `cache.m7g.16xlarge` For region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **M6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.m6g.large`, `cache.m6g.xlarge`, `cache.m6g.2xlarge`,
    #   `cache.m6g.4xlarge`, `cache.m6g.8xlarge`, `cache.m6g.12xlarge`,
    #   `cache.m6g.16xlarge` **M5 node types:** `cache.m5.large`,
    #   `cache.m5.xlarge`, `cache.m5.2xlarge`, `cache.m5.4xlarge`,
    #   `cache.m5.12xlarge`, `cache.m5.24xlarge` **M4 node types:**
    #   `cache.m4.large`, `cache.m4.xlarge`, `cache.m4.2xlarge`,
    #   `cache.m4.4xlarge`, `cache.m4.10xlarge` **T4g node types**
    #   (available only for Redis OSS engine version 5.0.6 onward and
    #   Memcached engine version 1.5.16 onward): `cache.t4g.micro`,
    #   `cache.t4g.small`, `cache.t4g.medium` **T3 node types:**
    #   `cache.t3.micro`, `cache.t3.small`, `cache.t3.medium` **T2 node
    #   types:** `cache.t2.micro`, `cache.t2.small`, `cache.t2.medium`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **T1 node types:** `cache.t1.micro` **M1 node types:**
    #   `cache.m1.small`, `cache.m1.medium`, `cache.m1.large`,
    #   `cache.m1.xlarge` **M3 node types:** `cache.m3.medium`,
    #   `cache.m3.large`, `cache.m3.xlarge`, `cache.m3.2xlarge`
    #
    # Compute optimized:
    #
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **C1 node types:** `cache.c1.xlarge`
    #
    # Memory optimized:
    #
    # - Current generation: **R7g node types**: `cache.r7g.large`,
    #   `cache.r7g.xlarge`, `cache.r7g.2xlarge`, `cache.r7g.4xlarge`,
    #   `cache.r7g.8xlarge`, `cache.r7g.12xlarge`, `cache.r7g.16xlarge` For
    #   region availability, see [Supported Node
    #   Types](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/CacheNodes.SupportedTypes.html#CacheNodes.SupportedTypesByRegion)
    #   **R6g node types** (available only for Redis OSS engine version
    #   5.0.6 onward and for Memcached engine version 1.5.16 onward):
    #   `cache.r6g.large`, `cache.r6g.xlarge`, `cache.r6g.2xlarge`,
    #   `cache.r6g.4xlarge`, `cache.r6g.8xlarge`, `cache.r6g.12xlarge`,
    #   `cache.r6g.16xlarge` **R5 node types:** `cache.r5.large`,
    #   `cache.r5.xlarge`, `cache.r5.2xlarge`, `cache.r5.4xlarge`,
    #   `cache.r5.12xlarge`, `cache.r5.24xlarge` **R4 node types:**
    #   `cache.r4.large`, `cache.r4.xlarge`, `cache.r4.2xlarge`,
    #   `cache.r4.4xlarge`, `cache.r4.8xlarge`, `cache.r4.16xlarge`
    # - Previous generation: (not recommended. Existing clusters are still
    #   supported but creation of new clusters is not supported for these
    #   types.) **M2 node types:** `cache.m2.xlarge`, `cache.m2.2xlarge`,
    #   `cache.m2.4xlarge` **R3 node types:** `cache.r3.large`,
    #   `cache.r3.xlarge`, `cache.r3.2xlarge`, `cache.r3.4xlarge`,
    #   `cache.r3.8xlarge`
    #
    # **Additional node type info**
    #
    # - All current generation instance types are created in Amazon VPC by
    #   default.
    # - Valkey or Redis OSS append-only files (AOF) are not supported for T1
    #   or T2 instances.
    # - Valkey or Redis OSS Multi-AZ with automatic failover is not
    #   supported on T1 instances.
    # - The configuration variables `appendonly` and `appendfsync` are not
    #   supported on Valkey, or on Redis OSS version 2.8.22 and later.
    member cache_node_type : ::String, "CacheNodeType",
      xml_read: {name: "CacheNodeType", kind: :read_text}

    # The name of the cache engine (`memcached` or `redis`) used by the
    # source cluster.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The version of the cache engine version that is used by the source
    # cluster.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The number of cache nodes in the source cluster.
    #
    # For clusters running Valkey or Redis OSS, this value must be 1. For
    # clusters running Memcached, this value must be between 1 and 40.
    member num_cache_nodes : ::Int32, "NumCacheNodes",
      xml_read: {name: "NumCacheNodes", kind: :read_i32}

    # The name of the Availability Zone in which the source cluster is
    # located.
    member preferred_availability_zone : ::String, "PreferredAvailabilityZone",
      xml_read: {name: "PreferredAvailabilityZone", kind: :read_text}

    # The ARN (Amazon Resource Name) of the preferred outpost.
    member preferred_outpost_arn : ::String, "PreferredOutpostArn",
      xml_read: {name: "PreferredOutpostArn", kind: :read_text}

    # The date and time when the source cluster was created.
    member cache_cluster_create_time : ::Time, "CacheClusterCreateTime",
      xml_read: {name: "CacheClusterCreateTime", kind: :read_time}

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
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      xml_read: {name: "PreferredMaintenanceWindow", kind: :read_text}

    # The Amazon Resource Name (ARN) for the topic used by the source
    # cluster for publishing notifications.
    member topic_arn : ::String, "TopicArn",
      xml_read: {name: "TopicArn", kind: :read_text}

    # The port number used by each cache nodes in the source cluster.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    # The cache parameter group that is associated with the source cluster.
    member cache_parameter_group_name : ::String, "CacheParameterGroupName",
      xml_read: {name: "CacheParameterGroupName", kind: :read_text}

    # The name of the cache subnet group associated with the source cluster.
    member cache_subnet_group_name : ::String, "CacheSubnetGroupName",
      xml_read: {name: "CacheSubnetGroupName", kind: :read_text}

    # The Amazon Virtual Private Cloud identifier (VPC ID) of the cache
    # subnet group for the source cluster.
    member vpc_id : ::String, "VpcId",
      xml_read: {name: "VpcId", kind: :read_text}

    # If you are running Valkey 7.2 and above or Redis OSS engine version
    # 6.0 and above, set this parameter to yes if you want to opt-in to the
    # next auto minor version upgrade campaign. This parameter is disabled
    # for previous versions.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      xml_read: {name: "AutoMinorVersionUpgrade", kind: :read_bool}

    # For an automatic snapshot, the number of days for which ElastiCache
    # retains the snapshot before deleting it.
    #
    # For manual snapshots, this field reflects the `SnapshotRetentionLimit`
    # for the source cluster when the snapshot was created. This field is
    # otherwise ignored: Manual snapshots do not expire, and can only be
    # deleted using the `DeleteSnapshot` operation.
    #
    # **Important** If the value of SnapshotRetentionLimit is set to zero
    # (0), backups are turned off.
    member snapshot_retention_limit : ::Int32, "SnapshotRetentionLimit",
      xml_read: {name: "SnapshotRetentionLimit", kind: :read_i32}

    # The daily time range during which ElastiCache takes daily snapshots of
    # the source cluster.
    member snapshot_window : ::String, "SnapshotWindow",
      xml_read: {name: "SnapshotWindow", kind: :read_text}

    # The number of node groups (shards) in this snapshot. When restoring
    # from a snapshot, the number of node groups (shards) in the snapshot
    # and in the restored replication group must be the same.
    member num_node_groups : ::Int32, "NumNodeGroups",
      xml_read: {name: "NumNodeGroups", kind: :read_i32}

    # Indicates the status of automatic failover for the source Valkey or
    # Redis OSS replication group.
    member automatic_failover : (AWS::ElastiCache::AutomaticFailoverStatus | ::String), "AutomaticFailover",
      xml_read: {name: "AutomaticFailover", kind: :enum}

    # A list of the cache nodes in the source cluster.
    member node_snapshots : ::Array(AWS::ElastiCache::NodeSnapshot), "NodeSnapshots",
      xml_read: {name: "NodeSnapshots", kind: :list, elem: :struct}

    # The ID of the KMS key used to encrypt the snapshot.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # The ARN (Amazon Resource Name) of the snapshot.
    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    # Enables data tiering. Data tiering is only supported for replication
    # groups using the r6gd node type. This parameter must be set to true
    # when using r6gd nodes. For more information, see [Data
    # tiering](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/data-tiering.html).
    member data_tiering : (AWS::ElastiCache::DataTieringStatus | ::String), "DataTiering",
      xml_read: {name: "DataTiering", kind: :enum}

    # The durability setting of the cluster when the snapshot was taken.
    # When restoring from this snapshot, the cluster uses this durability
    # setting unless overridden in the restore request. For more
    # information, see
    # [Durability](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/durability.html).
    member durability : (AWS::ElastiCache::Durability | ::String), "Durability",
      xml_read: {name: "Durability", kind: :enum}

    define_shape_methods
  end

  # You already have a snapshot with the given name.
  class SnapshotAlreadyExistsFault < ServiceError
    query_error
  end

  # You attempted one of the following operations:
  #
  # - Creating a snapshot of a Valkey or Redis OSS cluster running on a
  #   `cache.t1.micro` cache node.
  # - Creating a snapshot of a cluster that is running Memcached rather than
  #   Valkey or Redis OSS.
  #
  # Neither of these are supported by ElastiCache.
  class SnapshotFeatureNotSupportedFault < ServiceError
    query_error
  end

  # The requested snapshot name does not refer to an existing snapshot.
  class SnapshotNotFoundFault < ServiceError
    query_error
  end

  # The request cannot be processed because it would exceed the maximum
  # number of snapshots.
  class SnapshotQuotaExceededFault < ServiceError
    query_error
  end

  # The authentication configuration for connecting to the source during
  # migration.
  class SourceAuthenticationConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Secrets Manager configuration used for authenticating with the
    # source during migration.
    member secret_manager_config : AWS::ElastiCache::SecretManagerAuthConfig, "SecretManagerConfig",
      query: {key: "SecretManagerConfig", kind: :nested}

    define_shape_methods
  end

  # The TLS configuration for connecting to the source during migration.
  class SourceTlsConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The TLS mode to use when connecting to the source. Valid values are
    # `none` and `verify-ca`.
    member source_tls_mode : (AWS::ElastiCache::TlsMode | ::String), "SourceTlsMode",
      query: {key: "SourceTlsMode", kind: :scalar}

    # The TLS certificate used to verify the identity of the source during
    # migration.
    member source_tls_certificate : ::String, "SourceTlsCertificate",
      query: {key: "SourceTlsCertificate", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::SourceType, SourceType,
    {CacheCluster, "cache-cluster", ""},
    {CacheParameterGroup, "cache-parameter-group", ""},
    {CacheSecurityGroup, "cache-security-group", ""},
    {CacheSubnetGroup, "cache-subnet-group", ""},
    {ReplicationGroup, "replication-group", ""},
    {ServerlessCache, "serverless-cache", ""},
    {ServerlessCacheSnapshot, "serverless-cache-snapshot", ""},
    {User, "user", ""},
    {UserGroup, "user-group", ""},
  )

  class StartMigrationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the serverless cache to which data is being migrated.
    member serverless_cache_name : ::String, "ServerlessCacheName",
      query: {key: "ServerlessCacheName", kind: :scalar}

    # The ID of the replication group to which data should be migrated.
    member replication_group_id : ::String, "ReplicationGroupId",
      query: {key: "ReplicationGroupId", kind: :scalar}

    # The list of endpoints from which to migrate data. For Valkey or Redis
    # OSS (cluster mode disabled), the list should have only one element.
    # For serverless cache migrations, ElastiCache uses the endpoint that
    # you provided in `PrepareMigration`.
    member customer_node_endpoint_list : ::Array(AWS::ElastiCache::CustomerNodeEndpoint), "CustomerNodeEndpointList",
      query: {key: "CustomerNodeEndpointList", kind: :list}

    # Specifies whether ElastiCache automatically attempts to complete the
    # migration after data sync is established.
    member auto_cutover : ::Bool, "AutoCutover",
      query: {key: "AutoCutover", kind: :scalar}

    # Specifies whether ElastiCache deletes existing data in the serverless
    # cache before migration begins. After `StopMigration`, `StartMigration`
    # requires this option to restart the data sync.
    member clear_target_cache_data : ::Bool, "ClearTargetCacheData",
      query: {key: "ClearTargetCacheData", kind: :scalar}

    define_shape_methods
  end

  class StartMigrationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member replication_group : AWS::ElastiCache::ReplicationGroup, "ReplicationGroup",
      xml_read: {name: "ReplicationGroup", kind: :struct}

    # Provides the details of the serverless cache to which ElastiCache is
    # migrating data.
    member serverless_cache : AWS::ElastiCache::ServerlessCache, "ServerlessCache",
      xml_read: {name: "ServerlessCache", kind: :struct}

    define_shape_methods
  end

  class StopMigrationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the serverless cache for which to stop the data sync.
    member serverless_cache_name : ::String, "ServerlessCacheName", required: true,
      query: {key: "ServerlessCacheName", kind: :scalar}

    define_shape_methods
  end

  class StopMigrationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides the details of the serverless cache for which the data sync
    # stopped.
    member serverless_cache : AWS::ElastiCache::ServerlessCache, "ServerlessCache",
      xml_read: {name: "ServerlessCache", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::StorageEncryptionType, StorageEncryptionType,
    {None, "none", ""},
    {SseElasticache, "sse-elasticache", ""},
    {SseKms, "sse-kms", ""},
  )

  # Represents the subnet associated with a cluster. This parameter refers
  # to subnets defined in Amazon Virtual Private Cloud (Amazon VPC) and used
  # with ElastiCache.
  class Subnet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier for the subnet.
    member subnet_identifier : ::String, "SubnetIdentifier",
      xml_read: {name: "SubnetIdentifier", kind: :read_text}

    # The Availability Zone associated with the subnet.
    member subnet_availability_zone : AWS::ElastiCache::AvailabilityZone, "SubnetAvailabilityZone",
      xml_read: {name: "SubnetAvailabilityZone", kind: :struct}

    # The outpost ARN of the subnet.
    member subnet_outpost : AWS::ElastiCache::SubnetOutpost, "SubnetOutpost",
      xml_read: {name: "SubnetOutpost", kind: :struct}

    # Either `ipv4` | `ipv6` | `dual_stack`. IPv6 is supported for workloads
    # using Valkey 7.2 and above, Redis OSS engine version 6.2 to 7.1 or
    # Memcached engine version 1.6.6 and above on all instances built on the
    # [Nitro system](http://aws.amazon.com/ec2/nitro/).
    member supported_network_types : ::Array((AWS::ElastiCache::NetworkType | ::String)), "SupportedNetworkTypes",
      xml_read: {name: "SupportedNetworkTypes", kind: :list, elem: :enum}

    define_shape_methods
  end

  # The requested subnet is being used by another cache subnet group.
  class SubnetInUse < ServiceError
    query_error
  end

  # At least one subnet ID does not match the other subnet IDs. This
  # mismatch typically occurs when a user sets one subnet ID to a regional
  # Availability Zone and a different one to an outpost. Or when a user sets
  # the subnet ID to an Outpost when not subscribed on this service.
  class SubnetNotAllowedFault < ServiceError
    query_error
  end

  # The ID of the outpost subnet.
  class SubnetOutpost
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The outpost ARN of the subnet.
    member subnet_outpost_arn : ::String, "SubnetOutpostArn",
      xml_read: {name: "SubnetOutpostArn", kind: :read_text}

    define_shape_methods
  end

  # A tag that can be added to an ElastiCache cluster or replication group.
  # Tags are composed of a Key/Value pair. You can use tags to categorize
  # and track all your ElastiCache resources. When you add or remove tags on
  # replication groups, those actions will be replicated to all nodes in the
  # replication group. A tag with a null Value is permitted.
  class Tag
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The key for the tag. May not be null.
    member key : ::String, "Key",
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # The tag's value. May be null.
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # Represents the output from the `AddTagsToResource`,
  # `ListTagsForResource`, and `RemoveTagsFromResource` operations.
  class TagListMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of tags as key-value pairs.
    member tag_list : ::Array(AWS::ElastiCache::Tag), "TagList",
      xml_read: {name: "TagList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The requested tag was not found on this resource.
  class TagNotFoundFault < ServiceError
    query_error
  end

  # The request cannot be processed because it would cause the resource to
  # have more than the allowed number of tags. The maximum number of tags
  # permitted on a resource is 50.
  class TagQuotaPerResourceExceeded < ServiceError
    query_error
  end

  class TestFailoverMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the replication group (console: cluster) whose automatic
    # failover is being tested by this operation.
    member replication_group_id : ::String, "ReplicationGroupId", required: true,
      query: {key: "ReplicationGroupId", kind: :scalar}

    # **Required.**
    # The name of the node group (called shard in the console) in this
    # replication group on which automatic failover is to be tested. You may
    # test automatic failover on up to 15 node groups in any rolling 24-hour
    # period.
    member node_group_id : ::String, "NodeGroupId", required: true,
      query: {key: "NodeGroupId", kind: :scalar}

    define_shape_methods
  end

  # The `TestFailover` action is not available.
  class TestFailoverNotAvailableFault < ServiceError
    query_error
  end

  class TestFailoverResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member replication_group : AWS::ElastiCache::ReplicationGroup, "ReplicationGroup",
      xml_read: {name: "ReplicationGroup", kind: :struct}

    define_shape_methods
  end

  class TestMigrationMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID of the replication group to which data is to be migrated.
    member replication_group_id : ::String, "ReplicationGroupId", required: true,
      query: {key: "ReplicationGroupId", kind: :scalar}

    # **Required.**
    # List of endpoints from which data should be migrated. List should have
    # only one element.
    member customer_node_endpoint_list : ::Array(AWS::ElastiCache::CustomerNodeEndpoint), "CustomerNodeEndpointList", required: true,
      query: {key: "CustomerNodeEndpointList", kind: :list}

    define_shape_methods
  end

  class TestMigrationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member replication_group : AWS::ElastiCache::ReplicationGroup, "ReplicationGroup",
      xml_read: {name: "ReplicationGroup", kind: :struct}

    define_shape_methods
  end

  # Filters update actions from the service updates that are in available
  # status during the time range.
  class TimeRangeFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The start time of the time range filter
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # The end time of the time range filter
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::TlsMode, TlsMode,
    {None, "none", ""},
    {VerifyCa, "verify-ca", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::TransitEncryptionMode, TransitEncryptionMode,
    {Preferred, "preferred", ""},
    {Required, "required", ""},
  )

  # Update action that has failed to be processed for the corresponding
  # apply/stop request
  class UnprocessedUpdateAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The replication group ID
    member replication_group_id : ::String, "ReplicationGroupId",
      xml_read: {name: "ReplicationGroupId", kind: :read_text}

    # The ID of the cache cluster
    member cache_cluster_id : ::String, "CacheClusterId",
      xml_read: {name: "CacheClusterId", kind: :read_text}

    # The unique ID of the service update
    member service_update_name : ::String, "ServiceUpdateName",
      xml_read: {name: "ServiceUpdateName", kind: :read_text}

    # The error type for requests that are not processed
    member error_type : ::String, "ErrorType",
      xml_read: {name: "ErrorType", kind: :read_text}

    # The error message that describes the reason the request was not
    # processed
    member error_message : ::String, "ErrorMessage",
      xml_read: {name: "ErrorMessage", kind: :read_text}

    define_shape_methods
  end

  # The status of the service update for a specific replication group
  class UpdateAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the replication group
    member replication_group_id : ::String, "ReplicationGroupId",
      xml_read: {name: "ReplicationGroupId", kind: :read_text}

    # The ID of the cache cluster
    member cache_cluster_id : ::String, "CacheClusterId",
      xml_read: {name: "CacheClusterId", kind: :read_text}

    # The unique ID of the service update
    member service_update_name : ::String, "ServiceUpdateName",
      xml_read: {name: "ServiceUpdateName", kind: :read_text}

    # The date the update is first available
    member service_update_release_date : ::Time, "ServiceUpdateReleaseDate",
      xml_read: {name: "ServiceUpdateReleaseDate", kind: :read_time}

    # The severity of the service update
    member service_update_severity : (AWS::ElastiCache::ServiceUpdateSeverity | ::String), "ServiceUpdateSeverity",
      xml_read: {name: "ServiceUpdateSeverity", kind: :enum}

    # The status of the service update
    member service_update_status : (AWS::ElastiCache::ServiceUpdateStatus | ::String), "ServiceUpdateStatus",
      xml_read: {name: "ServiceUpdateStatus", kind: :enum}

    # The recommended date to apply the service update to ensure compliance.
    # For information on compliance, see [Self-Service Security Updates for
    # Compliance](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/elasticache-compliance.html#elasticache-compliance-self-service).
    member service_update_recommended_apply_by_date : ::Time, "ServiceUpdateRecommendedApplyByDate",
      xml_read: {name: "ServiceUpdateRecommendedApplyByDate", kind: :read_time}

    # Reflects the nature of the service update
    member service_update_type : (AWS::ElastiCache::ServiceUpdateType | ::String), "ServiceUpdateType",
      xml_read: {name: "ServiceUpdateType", kind: :enum}

    # The date that the service update is available to a replication group
    member update_action_available_date : ::Time, "UpdateActionAvailableDate",
      xml_read: {name: "UpdateActionAvailableDate", kind: :read_time}

    # The status of the update action
    member update_action_status : (AWS::ElastiCache::UpdateActionStatus | ::String), "UpdateActionStatus",
      xml_read: {name: "UpdateActionStatus", kind: :enum}

    # The progress of the service update on the replication group
    member nodes_updated : ::String, "NodesUpdated",
      xml_read: {name: "NodesUpdated", kind: :read_text}

    # The date when the UpdateActionStatus was last modified
    member update_action_status_modified_date : ::Time, "UpdateActionStatusModifiedDate",
      xml_read: {name: "UpdateActionStatusModifiedDate", kind: :read_time}

    # If yes, all nodes in the replication group have been updated by the
    # recommended apply-by date. If no, at least one node in the replication
    # group have not been updated by the recommended apply-by date. If N/A,
    # the replication group was created after the recommended apply-by date.
    member sla_met : (AWS::ElastiCache::SlaMet | ::String), "SlaMet",
      xml_read: {name: "SlaMet", kind: :enum}

    # The status of the service update on the node group
    member node_group_update_status : ::Array(AWS::ElastiCache::NodeGroupUpdateStatus), "NodeGroupUpdateStatus",
      xml_read: {name: "NodeGroupUpdateStatus", kind: :list, elem: :struct}

    # The status of the service update on the cache node
    member cache_node_update_status : ::Array(AWS::ElastiCache::CacheNodeUpdateStatus), "CacheNodeUpdateStatus",
      xml_read: {name: "CacheNodeUpdateStatus", kind: :list, elem: :struct}

    # The estimated length of time for the update to complete
    member estimated_update_time : ::String, "EstimatedUpdateTime",
      xml_read: {name: "EstimatedUpdateTime", kind: :read_text}

    # The Elasticache engine to which the update applies. Either Valkey,
    # Redis OSS or Memcached.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    define_shape_methods
  end

  class UpdateActionResultsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Update actions that have been processed successfully
    member processed_update_actions : ::Array(AWS::ElastiCache::ProcessedUpdateAction), "ProcessedUpdateActions",
      xml_read: {name: "ProcessedUpdateActions", kind: :list, elem: :struct}

    # Update actions that haven't been processed successfully
    member unprocessed_update_actions : ::Array(AWS::ElastiCache::UnprocessedUpdateAction), "UnprocessedUpdateActions",
      xml_read: {name: "UnprocessedUpdateActions", kind: :list, elem: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElastiCache::UpdateActionStatus, UpdateActionStatus,
    {NotApplied, "not-applied", ""},
    {WaitingToStart, "waiting-to-start", ""},
    {InProgress, "in-progress", ""},
    {Stopping, "stopping", ""},
    {Stopped, "stopped", ""},
    {Complete, "complete", ""},
    {Scheduling, "scheduling", ""},
    {Scheduled, "scheduled", ""},
    {NotApplicable, "not-applicable", ""},
  )

  class UpdateActionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional marker returned from a prior request. Use this marker for
    # pagination of results from this operation. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Returns a list of update actions
    member update_actions : ::Array(AWS::ElastiCache::UpdateAction), "UpdateActions",
      xml_read: {name: "UpdateActions", kind: :list, elem: :struct}

    define_shape_methods
  end

  class User
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the user.
    member user_id : ::String, "UserId",
      xml_read: {name: "UserId", kind: :read_text}

    # The username of the user.
    member user_name : ::String, "UserName",
      xml_read: {name: "UserName", kind: :read_text}

    # Indicates the user status. Can be "active", "modifying" or "deleting".
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The options are valkey or redis.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The minimum engine version required, which is Redis OSS 6.0
    member minimum_engine_version : ::String, "MinimumEngineVersion",
      xml_read: {name: "MinimumEngineVersion", kind: :read_text}

    # Access permissions string used for this user.
    member access_string : ::String, "AccessString",
      xml_read: {name: "AccessString", kind: :read_text}

    # Returns a list of the user group IDs the user belongs to.
    member user_group_ids : ::Array(::String), "UserGroupIds",
      xml_read: {name: "UserGroupIds", kind: :list, elem: :read_text}

    # Denotes whether the user requires a password to authenticate.
    member authentication : AWS::ElastiCache::Authentication, "Authentication",
      xml_read: {name: "Authentication", kind: :struct}

    # The Amazon Resource Name (ARN) of the user.
    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    define_shape_methods
  end

  # A user with this ID already exists.
  class UserAlreadyExistsFault < ServiceError
    query_error
  end

  class UserGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the user group.
    member user_group_id : ::String, "UserGroupId",
      xml_read: {name: "UserGroupId", kind: :read_text}

    # Indicates user group status. Can be "creating", "active", "modifying",
    # "deleting".
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The options are valkey or redis.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The list of user IDs that belong to the user group.
    member user_ids : ::Array(::String), "UserIds",
      xml_read: {name: "UserIds", kind: :list, elem: :read_text}

    # The minimum engine version required, which is Redis OSS 6.0
    member minimum_engine_version : ::String, "MinimumEngineVersion",
      xml_read: {name: "MinimumEngineVersion", kind: :read_text}

    # A list of updates being applied to the user group.
    member pending_changes : AWS::ElastiCache::UserGroupPendingChanges, "PendingChanges",
      xml_read: {name: "PendingChanges", kind: :struct}

    # A list of replication groups that the user group can access.
    member replication_groups : ::Array(::String), "ReplicationGroups",
      xml_read: {name: "ReplicationGroups", kind: :list, elem: :read_text}

    # Indicates which serverless caches the specified user group is
    # associated with. Available for Valkey, Redis OSS and Serverless
    # Memcached only.
    member serverless_caches : ::Array(::String), "ServerlessCaches",
      xml_read: {name: "ServerlessCaches", kind: :list, elem: :read_text}

    # The Amazon Resource Name (ARN) of the user group.
    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    define_shape_methods
  end

  # The user group with this ID already exists.
  class UserGroupAlreadyExistsFault < ServiceError
    query_error
  end

  # The user group was not found or does not exist
  class UserGroupNotFoundFault < ServiceError
    query_error
  end

  # Returns the updates being applied to the user group.
  class UserGroupPendingChanges
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The list of user IDs to remove.
    member user_ids_to_remove : ::Array(::String), "UserIdsToRemove",
      xml_read: {name: "UserIdsToRemove", kind: :list, elem: :read_text}

    # The list of user IDs to add.
    member user_ids_to_add : ::Array(::String), "UserIdsToAdd",
      xml_read: {name: "UserIdsToAdd", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # The number of users exceeds the user group limit.
  class UserGroupQuotaExceededFault < ServiceError
    query_error
  end

  # The status of the user group update.
  class UserGroupsUpdateStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the user group to add.
    member user_group_ids_to_add : ::Array(::String), "UserGroupIdsToAdd",
      xml_read: {name: "UserGroupIdsToAdd", kind: :list, elem: :read_text}

    # The ID of the user group to remove.
    member user_group_ids_to_remove : ::Array(::String), "UserGroupIdsToRemove",
      xml_read: {name: "UserGroupIdsToRemove", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # The user does not exist or could not be found.
  class UserNotFoundFault < ServiceError
    query_error
  end

  # The quota of users has been exceeded.
  class UserQuotaExceededFault < ServiceError
    query_error
  end
end
