require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Neptune
  class AddRoleToDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the DB cluster to associate the IAM role with.
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to associate with the
    # Neptune DB cluster, for example
    # `arn:aws:iam::123456789012:role/NeptuneAccessRole`.
    member role_arn : ::String, "RoleArn", required: true,
      query: {key: "RoleArn", kind: :scalar}

    # The name of the feature for the Neptune DB cluster that the IAM role
    # is to be associated with. For the list of supported feature names, see
    # DBEngineVersion.
    member feature_name : ::String, "FeatureName",
      query: {key: "FeatureName", kind: :scalar}

    define_shape_methods
  end

  class AddSourceIdentifierToSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the event notification subscription you want to add a
    # source identifier to.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    # **Required.**
    # The identifier of the event source to be added.
    #
    # Constraints:
    #
    # - If the source type is a DB instance, then a `DBInstanceIdentifier`
    #   must be supplied.
    # - If the source type is a DB security group, a `DBSecurityGroupName`
    #   must be supplied.
    # - If the source type is a DB parameter group, a `DBParameterGroupName`
    #   must be supplied.
    # - If the source type is a DB snapshot, a `DBSnapshotIdentifier` must
    #   be supplied.
    member source_identifier : ::String, "SourceIdentifier", required: true,
      query: {key: "SourceIdentifier", kind: :scalar}

    define_shape_methods
  end

  class AddSourceIdentifierToSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member event_subscription : AWS::Neptune::EventSubscription, "EventSubscription",
      xml_read: {name: "EventSubscription", kind: :struct}

    define_shape_methods
  end

  class AddTagsToResourceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Neptune resource that the tags are added to. This value is
    # an Amazon Resource Name (ARN). For information about creating an ARN,
    # see [Constructing an Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/neptune/latest/UserGuide/tagging.ARN.html#tagging.ARN.Constructing).
    member resource_name : ::String, "ResourceName", required: true,
      query: {key: "ResourceName", kind: :scalar}

    # **Required.**
    # The tags to be assigned to the Amazon Neptune resource.
    member tags : ::Array(AWS::Neptune::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Neptune::ApplyMethod, ApplyMethod,
    {Immediate, "immediate", ""},
    {PendingReboot, "pending-reboot", ""},
  )

  class ApplyPendingMaintenanceActionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that the pending
    # maintenance action applies to. For information about creating an ARN,
    # see [Constructing an Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/neptune/latest/UserGuide/tagging.ARN.html#tagging.ARN.Constructing).
    member resource_identifier : ::String, "ResourceIdentifier", required: true,
      query: {key: "ResourceIdentifier", kind: :scalar}

    # **Required.**
    # The pending maintenance action to apply to this resource.
    #
    # Valid values: `system-update`, `db-upgrade`
    member apply_action : ::String, "ApplyAction", required: true,
      query: {key: "ApplyAction", kind: :scalar}

    # **Required.**
    # A value that specifies the type of opt-in request, or undoes an opt-in
    # request. An opt-in request of type `immediate` can't be undone.
    #
    # Valid values:
    #
    # - `immediate` - Apply the maintenance action immediately.
    # - `next-maintenance` - Apply the maintenance action during the next
    #   maintenance window for the resource.
    # - `undo-opt-in` - Cancel any existing `next-maintenance` opt-in
    #   requests.
    member opt_in_type : ::String, "OptInType", required: true,
      query: {key: "OptInType", kind: :scalar}

    define_shape_methods
  end

  class ApplyPendingMaintenanceActionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member resource_pending_maintenance_actions : AWS::Neptune::ResourcePendingMaintenanceActions, "ResourcePendingMaintenanceActions",
      xml_read: {name: "ResourcePendingMaintenanceActions", kind: :struct}

    define_shape_methods
  end

  # Specified CIDRIP or EC2 security group is not authorized for the
  # specified DB security group.
  #
  # Neptune may not also be authorized via IAM to perform necessary actions
  # on your behalf.
  class AuthorizationNotFoundFault < ServiceError
    query_error
  end

  # Specifies an Availability Zone.
  class AvailabilityZone
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the availability zone.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  # *CertificateIdentifier* does not refer to an existing certificate.
  class CertificateNotFoundFault < ServiceError
    query_error
  end

  # Specifies a character set.
  class CharacterSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the character set.
    member character_set_name : ::String, "CharacterSetName",
      xml_read: {name: "CharacterSetName", kind: :read_text}

    # The description of the character set.
    member character_set_description : ::String, "CharacterSetDescription",
      xml_read: {name: "CharacterSetDescription", kind: :read_text}

    define_shape_methods
  end

  # The configuration setting for the log types to be enabled for export to
  # CloudWatch Logs for a specific DB instance or DB cluster.
  #
  # The `EnableLogTypes` and `DisableLogTypes` arrays determine which logs
  # will be exported (or not exported) to CloudWatch Logs.
  #
  # Valid log types are: `audit` (to publish audit logs) and `slowquery` (to
  # publish slow-query logs). See [Publishing Neptune logs to Amazon
  # CloudWatch
  # logs](https://docs.aws.amazon.com/neptune/latest/userguide/cloudwatch-logs.html).
  class CloudwatchLogsExportConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The list of log types to enable.
    member enable_log_types : ::Array(::String), "EnableLogTypes",
      query: {key: "EnableLogTypes", kind: :list}

    # The list of log types to disable.
    member disable_log_types : ::Array(::String), "DisableLogTypes",
      query: {key: "DisableLogTypes", kind: :list}

    define_shape_methods
  end

  # This data type is used as a response element in the `ModifyDBCluster`
  # operation and contains changes that will be applied during the next
  # maintenance window.
  class ClusterPendingModifiedValues
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # This `PendingCloudwatchLogsExports` structure specifies pending
    # changes to which CloudWatch logs are enabled and which are disabled.
    member pending_cloudwatch_logs_exports : AWS::Neptune::PendingCloudwatchLogsExports, "PendingCloudwatchLogsExports",
      xml_read: {name: "PendingCloudwatchLogsExports", kind: :struct}

    # The DBClusterIdentifier value for the DB cluster.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      xml_read: {name: "DBClusterIdentifier", kind: :read_text}

    # A value that indicates whether mapping of Amazon Web Services Identity
    # and Access Management (IAM) accounts to database accounts is enabled.
    member iam_database_authentication_enabled : ::Bool, "IAMDatabaseAuthenticationEnabled",
      xml_read: {name: "IAMDatabaseAuthenticationEnabled", kind: :read_bool}

    # The database engine version.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The number of days for which automatic DB snapshots are retained.
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      xml_read: {name: "BackupRetentionPeriod", kind: :read_i32}

    # The pending change in storage type for the DB cluster.   Valid
    # Values:
    #
    # - **`standard`** – ( *the default* ) Configures cost-effective
    #   database storage for applications with moderate to small I/O usage.
    # - **`iopt1`** – Enables [I/O-Optimized
    #   storage](https://docs.aws.amazon.com/neptune/latest/userguide/storage-types.html#provisioned-iops-storage)
    #   that's designed to meet the needs of I/O-intensive graph workloads
    #   that require predictable pricing with low I/O latency and consistent
    #   I/O throughput. Neptune I/O-Optimized storage is only available
    #   starting with engine release 1.3.0.0.
    member storage_type : ::String, "StorageType",
      xml_read: {name: "StorageType", kind: :read_text}

    # The allocated storage size in gibibytes (GiB) for database engines.
    # For Neptune, `AllocatedStorage` always returns 1, because Neptune DB
    # cluster storage size isn't fixed, but instead automatically adjusts as
    # needed.
    member allocated_storage : ::Int32, "AllocatedStorage",
      xml_read: {name: "AllocatedStorage", kind: :read_i32}

    # The Provisioned IOPS (I/O operations per second) value. This setting
    # is only for Multi-AZ DB clusters.
    member iops : ::Int32, "Iops",
      xml_read: {name: "Iops", kind: :read_i32}

    # The pending change in network type for the DB cluster.
    #
    # Valid Values: `IPV4`, `DUAL`
    member network_type : ::String, "NetworkType",
      xml_read: {name: "NetworkType", kind: :read_text}

    define_shape_methods
  end

  class CopyDBClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier or Amazon Resource Name (ARN) for the source DB cluster
    # parameter group. For information about creating an ARN, see
    # [Constructing an Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/neptune/latest/UserGuide/tagging.ARN.html#tagging.ARN.Constructing).
    #
    # Constraints:
    #
    # - Must specify a valid DB cluster parameter group.
    # - Must specify a valid DB cluster parameter group identifier, for
    #   example `my-db-cluster-param-group`, or a valid ARN.
    # - The source DB cluster parameter group must be in the same Amazon
    #   Region as the copy. Neptune does not support cross-Region copying of
    #   parameter groups.
    member source_db_cluster_parameter_group_identifier : ::String, "SourceDBClusterParameterGroupIdentifier", required: true,
      query: {key: "SourceDBClusterParameterGroupIdentifier", kind: :scalar}

    # **Required.**
    # The identifier for the copied DB cluster parameter group.
    #
    # Constraints:
    #
    # - Cannot be null, empty, or blank
    # - Must contain from 1 to 255 letters, numbers, or hyphens
    # - First character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    #
    # Example: `my-cluster-param-group1`
    member target_db_cluster_parameter_group_identifier : ::String, "TargetDBClusterParameterGroupIdentifier", required: true,
      query: {key: "TargetDBClusterParameterGroupIdentifier", kind: :scalar}

    # **Required.**
    # A description for the copied DB cluster parameter group.
    member target_db_cluster_parameter_group_description : ::String, "TargetDBClusterParameterGroupDescription", required: true,
      query: {key: "TargetDBClusterParameterGroupDescription", kind: :scalar}

    # The tags to be assigned to the copied DB cluster parameter group.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CopyDBClusterParameterGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_parameter_group : AWS::Neptune::DBClusterParameterGroup, "DBClusterParameterGroup",
      xml_read: {name: "DBClusterParameterGroup", kind: :struct}

    define_shape_methods
  end

  class CopyDBClusterSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the DB cluster snapshot to copy. This parameter is
    # not case-sensitive. If the source DB cluster snapshot is in a
    # different region or owned by another account, specify the snapshot
    # ARN.
    #
    # Constraints:
    #
    # - Must specify a valid system snapshot in the "available" state.
    # - Specify a valid DB snapshot identifier.
    #
    # Example: `my-cluster-snapshot1`
    member source_db_cluster_snapshot_identifier : ::String, "SourceDBClusterSnapshotIdentifier", required: true,
      query: {key: "SourceDBClusterSnapshotIdentifier", kind: :scalar}

    # **Required.**
    # The identifier of the new DB cluster snapshot to create from the
    # source DB cluster snapshot. This parameter is not case-sensitive.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `my-cluster-snapshot2`
    member target_db_cluster_snapshot_identifier : ::String, "TargetDBClusterSnapshotIdentifier", required: true,
      query: {key: "TargetDBClusterSnapshotIdentifier", kind: :scalar}

    # The Amazon KMS key ID for an encrypted DB cluster snapshot. The KMS
    # key ID is the Amazon Resource Name (ARN), KMS key identifier, or the
    # KMS key alias for the KMS encryption key.
    #
    # If you copy an encrypted DB cluster snapshot from your Amazon account,
    # you can specify a value for `KmsKeyId` to encrypt the copy with a new
    # KMS encryption key. If you don't specify a value for `KmsKeyId`, then
    # the copy of the DB cluster snapshot is encrypted with the same KMS key
    # as the source DB cluster snapshot.
    #
    # If you copy an encrypted DB cluster snapshot that is shared from
    # another Amazon account, then you must specify a value for `KmsKeyId`.
    #
    # KMS encryption keys are specific to the Amazon Region that they are
    # created in, and you can't use encryption keys from one Amazon Region
    # in another Amazon Region.
    #
    # You cannot encrypt an unencrypted DB cluster snapshot when you copy
    # it. If you try to copy an unencrypted DB cluster snapshot and specify
    # a value for the KmsKeyId parameter, an error is returned.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # Not currently supported.
    member pre_signed_url : ::String, "PreSignedUrl",
      query: {key: "PreSignedUrl", kind: :scalar}

    # True to copy all tags from the source DB cluster snapshot to the
    # target DB cluster snapshot, and otherwise false. The default is false.
    member copy_tags : ::Bool, "CopyTags",
      query: {key: "CopyTags", kind: :scalar}

    # The tags to assign to the new DB cluster snapshot copy.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CopyDBClusterSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_snapshot : AWS::Neptune::DBClusterSnapshot, "DBClusterSnapshot",
      xml_read: {name: "DBClusterSnapshot", kind: :struct}

    define_shape_methods
  end

  class CopyDBParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier or ARN for the source DB parameter group. For
    # information about creating an ARN, see [Constructing an Amazon
    # Resource Name
    # (ARN)](https://docs.aws.amazon.com/neptune/latest/UserGuide/tagging.ARN.html#tagging.ARN.Constructing).
    #
    # Constraints:
    #
    # - Must specify a valid DB parameter group.
    # - Must specify a valid DB parameter group identifier, for example
    #   `my-db-param-group`, or a valid ARN.
    # - The source DB parameter group must be in the same Amazon Region as
    #   the copy. Neptune does not support cross-Region copying of parameter
    #   groups.
    member source_db_parameter_group_identifier : ::String, "SourceDBParameterGroupIdentifier", required: true,
      query: {key: "SourceDBParameterGroupIdentifier", kind: :scalar}

    # **Required.**
    # The identifier for the copied DB parameter group.
    #
    # Constraints:
    #
    # - Cannot be null, empty, or blank.
    # - Must contain from 1 to 255 letters, numbers, or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `my-db-parameter-group`
    member target_db_parameter_group_identifier : ::String, "TargetDBParameterGroupIdentifier", required: true,
      query: {key: "TargetDBParameterGroupIdentifier", kind: :scalar}

    # **Required.**
    # A description for the copied DB parameter group.
    member target_db_parameter_group_description : ::String, "TargetDBParameterGroupDescription", required: true,
      query: {key: "TargetDBParameterGroupDescription", kind: :scalar}

    # The tags to be assigned to the copied DB parameter group.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CopyDBParameterGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_parameter_group : AWS::Neptune::DBParameterGroup, "DBParameterGroup",
      xml_read: {name: "DBParameterGroup", kind: :struct}

    define_shape_methods
  end

  class CreateDBClusterEndpointMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The DB cluster identifier of the DB cluster associated with the
    # endpoint. This parameter is stored as a lowercase string.
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # **Required.**
    # The identifier to use for the new endpoint. This parameter is stored
    # as a lowercase string.
    member db_cluster_endpoint_identifier : ::String, "DBClusterEndpointIdentifier", required: true,
      query: {key: "DBClusterEndpointIdentifier", kind: :scalar}

    # **Required.**
    # The type of the endpoint. One of: `READER`, `WRITER`, `ANY`.
    member endpoint_type : ::String, "EndpointType", required: true,
      query: {key: "EndpointType", kind: :scalar}

    # List of DB instance identifiers that are part of the custom endpoint
    # group.
    member static_members : ::Array(::String), "StaticMembers",
      query: {key: "StaticMembers", kind: :list}

    # List of DB instance identifiers that aren't part of the custom
    # endpoint group. All other eligible instances are reachable through the
    # custom endpoint. Only relevant if the list of static members is empty.
    member excluded_members : ::Array(::String), "ExcludedMembers",
      query: {key: "ExcludedMembers", kind: :list}

    # The tags to be assigned to the Amazon Neptune resource.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  # This data type represents the information you need to connect to an
  # Amazon Neptune DB cluster. This data type is used as a response element
  # in the following actions:
  #
  # - `CreateDBClusterEndpoint`
  # - `DescribeDBClusterEndpoints`
  # - `ModifyDBClusterEndpoint`
  # - `DeleteDBClusterEndpoint`
  #
  # For the data structure that represents Amazon Neptune DB instance
  # endpoints, see `Endpoint`.
  class CreateDBClusterEndpointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier associated with the endpoint. This parameter is stored
    # as a lowercase string.
    member db_cluster_endpoint_identifier : ::String, "DBClusterEndpointIdentifier",
      xml_read: {name: "DBClusterEndpointIdentifier", kind: :read_text}

    # The DB cluster identifier of the DB cluster associated with the
    # endpoint. This parameter is stored as a lowercase string.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      xml_read: {name: "DBClusterIdentifier", kind: :read_text}

    # A unique system-generated identifier for an endpoint. It remains the
    # same for the whole life of the endpoint.
    member db_cluster_endpoint_resource_identifier : ::String, "DBClusterEndpointResourceIdentifier",
      xml_read: {name: "DBClusterEndpointResourceIdentifier", kind: :read_text}

    # The DNS address of the endpoint.
    member endpoint : ::String, "Endpoint",
      xml_read: {name: "Endpoint", kind: :read_text}

    # The current status of the endpoint. One of: `creating`, `available`,
    # `deleting`, `inactive`, `modifying`. The `inactive` state applies to
    # an endpoint that cannot be used for a certain kind of cluster, such as
    # a `writer` endpoint for a read-only secondary cluster in a global
    # database.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The type of the endpoint. One of: `READER`, `WRITER`, `CUSTOM`.
    member endpoint_type : ::String, "EndpointType",
      xml_read: {name: "EndpointType", kind: :read_text}

    # The type associated with a custom endpoint. One of: `READER`,
    # `WRITER`, `ANY`.
    member custom_endpoint_type : ::String, "CustomEndpointType",
      xml_read: {name: "CustomEndpointType", kind: :read_text}

    # List of DB instance identifiers that are part of the custom endpoint
    # group.
    member static_members : ::Array(::String), "StaticMembers",
      xml_read: {name: "StaticMembers", kind: :list, elem: :read_text}

    # List of DB instance identifiers that aren't part of the custom
    # endpoint group. All other eligible instances are reachable through the
    # custom endpoint. Only relevant if the list of static members is empty.
    member excluded_members : ::Array(::String), "ExcludedMembers",
      xml_read: {name: "ExcludedMembers", kind: :list, elem: :read_text}

    # The Amazon Resource Name (ARN) for the endpoint.
    member db_cluster_endpoint_arn : ::String, "DBClusterEndpointArn",
      xml_read: {name: "DBClusterEndpointArn", kind: :read_text}

    define_shape_methods
  end

  class CreateDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A list of EC2 Availability Zones that instances in the DB cluster can
    # be created in.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      query: {key: "AvailabilityZones", kind: :list, member_name: "AvailabilityZone"}

    # The number of days for which automated backups are retained. You must
    # specify a minimum value of 1.
    #
    # Default: 1
    #
    # Constraints:
    #
    # - Must be a value from 1 to 35
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      query: {key: "BackupRetentionPeriod", kind: :scalar}

    # *(Not supported by Neptune)*
    member character_set_name : ::String, "CharacterSetName",
      query: {key: "CharacterSetName", kind: :scalar}

    # *If set to `true`, tags are copied to any snapshot of the DB cluster
    # that is created.*
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      query: {key: "CopyTagsToSnapshot", kind: :scalar}

    # Not supported by Neptune.
    member database_name : ::String, "DatabaseName",
      query: {key: "DatabaseName", kind: :scalar}

    # **Required.**
    # The DB cluster identifier. This parameter is stored as a lowercase
    # string.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `my-cluster1`
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # The name of the DB cluster parameter group to associate with this DB
    # cluster. If this argument is omitted, the default is used.
    #
    # Constraints:
    #
    # - If supplied, must match the name of an existing
    #   DBClusterParameterGroup.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # A list of EC2 VPC security groups to associate with this DB cluster.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # A DB subnet group to associate with this DB cluster.
    #
    # Constraints: Must match the name of an existing DBSubnetGroup. Must
    # not be default.
    #
    # Example: `mySubnetgroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # **Required.**
    # The name of the database engine to be used for this DB cluster.
    #
    # Valid Values: `neptune`
    member engine : ::String, "Engine", required: true,
      query: {key: "Engine", kind: :scalar}

    # The version number of the database engine to use for the new DB
    # cluster.
    #
    # Example: `1.2.1.0`
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The port number on which the instances in the DB cluster accept
    # connections.
    #
    # Default: `8182`
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # Not supported by Neptune.
    member master_username : ::String, "MasterUsername",
      query: {key: "MasterUsername", kind: :scalar}

    # Not supported by Neptune.
    member master_user_password : ::String, "MasterUserPassword",
      query: {key: "MasterUserPassword", kind: :scalar}

    # *(Not supported by Neptune)*
    member option_group_name : ::String, "OptionGroupName",
      query: {key: "OptionGroupName", kind: :scalar}

    # The daily time range during which automated backups are created if
    # automated backups are enabled using the `BackupRetentionPeriod`
    # parameter.
    #
    # The default is a 30-minute window selected at random from an 8-hour
    # block of time for each Amazon Region. To see the time blocks
    # available, see [Neptune Maintenance
    # Window](https://docs.aws.amazon.com/neptune/latest/userguide/manage-console-maintaining.html#manage-console-maintaining-window)
    # in the *Amazon Neptune User Guide.*
    #
    # Constraints:
    #
    # - Must be in the format `hh24:mi-hh24:mi`.
    # - Must be in Universal Coordinated Time (UTC).
    # - Must not conflict with the preferred maintenance window.
    # - Must be at least 30 minutes.
    member preferred_backup_window : ::String, "PreferredBackupWindow",
      query: {key: "PreferredBackupWindow", kind: :scalar}

    # The weekly time range during which system maintenance can occur, in
    # Universal Coordinated Time (UTC).
    #
    # Format: `ddd:hh24:mi-ddd:hh24:mi`
    #
    # The default is a 30-minute window selected at random from an 8-hour
    # block of time for each Amazon Region, occurring on a random day of the
    # week. To see the time blocks available, see [Neptune Maintenance
    # Window](https://docs.aws.amazon.com/neptune/latest/userguide/manage-console-maintaining.html#manage-console-maintaining-window)
    # in the *Amazon Neptune User Guide.*
    #
    # Valid Days: Mon, Tue, Wed, Thu, Fri, Sat, Sun.
    #
    # Constraints: Minimum 30-minute window.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # The Amazon Resource Name (ARN) of the source DB instance or DB cluster
    # if this DB cluster is created as a Read Replica.
    member replication_source_identifier : ::String, "ReplicationSourceIdentifier",
      query: {key: "ReplicationSourceIdentifier", kind: :scalar}

    # The tags to assign to the new DB cluster.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # Specifies whether the DB cluster is encrypted.
    member storage_encrypted : ::Bool, "StorageEncrypted",
      query: {key: "StorageEncrypted", kind: :scalar}

    # The Amazon KMS key identifier for an encrypted DB cluster.
    #
    # The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
    # encryption key. If you are creating a DB cluster with the same Amazon
    # account that owns the KMS encryption key used to encrypt the new DB
    # cluster, then you can use the KMS key alias instead of the ARN for the
    # KMS encryption key.
    #
    # If an encryption key is not specified in `KmsKeyId`:
    #
    # - If `ReplicationSourceIdentifier` identifies an encrypted source,
    #   then Amazon Neptune will use the encryption key used to encrypt the
    #   source. Otherwise, Amazon Neptune will use your default encryption
    #   key.
    # - If the `StorageEncrypted` parameter is true and
    #   `ReplicationSourceIdentifier` is not specified, then Amazon Neptune
    #   will use your default encryption key.
    #
    # Amazon KMS creates the default encryption key for your Amazon account.
    # Your Amazon account has a different default encryption key for each
    # Amazon Region.
    #
    # If you create a Read Replica of an encrypted DB cluster in another
    # Amazon Region, you must set `KmsKeyId` to a KMS key ID that is valid
    # in the destination Amazon Region. This key is used to encrypt the Read
    # Replica in that Amazon Region.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # This parameter is not currently supported.
    member pre_signed_url : ::String, "PreSignedUrl",
      query: {key: "PreSignedUrl", kind: :scalar}

    # If set to `true`, enables Amazon Identity and Access Management (IAM)
    # authentication for the entire DB cluster (this cannot be set at an
    # instance level).
    #
    # Default: `false`.
    member enable_iam_database_authentication : ::Bool, "EnableIAMDatabaseAuthentication",
      query: {key: "EnableIAMDatabaseAuthentication", kind: :scalar}

    # A list of the log types that this DB cluster should export to
    # CloudWatch Logs. Valid log types are: `audit` (to publish audit logs)
    # and `slowquery` (to publish slow-query logs). See [Publishing Neptune
    # logs to Amazon CloudWatch
    # logs](https://docs.aws.amazon.com/neptune/latest/userguide/cloudwatch-logs.html).
    member enable_cloudwatch_logs_exports : ::Array(::String), "EnableCloudwatchLogsExports",
      query: {key: "EnableCloudwatchLogsExports", kind: :list}

    # A value that indicates whether the DB cluster has deletion protection
    # enabled. The database can't be deleted when deletion protection is
    # enabled. By default, deletion protection is enabled.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    # Contains the scaling configuration of a Neptune Serverless DB cluster.
    #
    # For more information, see [Using Amazon Neptune
    # Serverless](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-serverless-using.html)
    # in the *Amazon Neptune User Guide*.
    member serverless_v2_scaling_configuration : AWS::Neptune::ServerlessV2ScalingConfiguration, "ServerlessV2ScalingConfiguration",
      query: {key: "ServerlessV2ScalingConfiguration", kind: :nested}

    # The ID of the Neptune global database to which this new DB cluster
    # should be added.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier",
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # The storage type for the new DB cluster.
    #
    # Valid Values:
    #
    # - **`standard`** – ( *the default* ) Configures cost-effective
    #   database storage for applications with moderate to small I/O usage.
    #   When set to `standard`, the storage type is not returned in the
    #   response.
    # - **`iopt1`** – Enables [I/O-Optimized
    #   storage](https://docs.aws.amazon.com/neptune/latest/userguide/storage-types.html#provisioned-iops-storage)
    #   that's designed to meet the needs of I/O-intensive graph workloads
    #   that require predictable pricing with low I/O latency and consistent
    #   I/O throughput. Neptune I/O-Optimized storage is only available
    #   starting with engine release 1.3.0.0.
    member storage_type : ::String, "StorageType",
      query: {key: "StorageType", kind: :scalar}

    # The network type of the DB cluster.
    #
    # Valid Values:
    #
    # - **`IPV4`** – ( *the default* ) The DB cluster uses only IPv4
    #   addresses for communication.
    # - **`DUAL`** – The DB cluster uses both IPv4 and IPv6 addresses for
    #   communication. The DB subnet group associated with the cluster must
    #   support IPv6.
    member network_type : ::String, "NetworkType",
      query: {key: "NetworkType", kind: :scalar}

    define_shape_methods
  end

  class CreateDBClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the DB cluster parameter group.
    #
    # Constraints:
    #
    # - Must match the name of an existing DBClusterParameterGroup.
    #
    # **Note:**
    #
    # This value is stored as a lowercase string.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName", required: true,
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # **Required.**
    # The DB cluster parameter group family name. A DB cluster parameter
    # group can be associated with one and only one DB cluster parameter
    # group family, and can be applied only to a DB cluster running a
    # database engine and engine version compatible with that DB cluster
    # parameter group family.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily", required: true,
      query: {key: "DBParameterGroupFamily", kind: :scalar}

    # **Required.**
    # The description for the DB cluster parameter group.
    member description : ::String, "Description", required: true,
      query: {key: "Description", kind: :scalar}

    # The tags to be assigned to the new DB cluster parameter group.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateDBClusterParameterGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_parameter_group : AWS::Neptune::DBClusterParameterGroup, "DBClusterParameterGroup",
      xml_read: {name: "DBClusterParameterGroup", kind: :struct}

    define_shape_methods
  end

  class CreateDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::Neptune::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  class CreateDBClusterSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the DB cluster snapshot. This parameter is stored as
    # a lowercase string.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `my-cluster1-snapshot1`
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier", required: true,
      query: {key: "DBClusterSnapshotIdentifier", kind: :scalar}

    # **Required.**
    # The identifier of the DB cluster to create a snapshot for. This
    # parameter is not case-sensitive.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing DBCluster.
    #
    # Example: `my-cluster1`
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # The tags to be assigned to the DB cluster snapshot.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateDBClusterSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_snapshot : AWS::Neptune::DBClusterSnapshot, "DBClusterSnapshot",
      xml_read: {name: "DBClusterSnapshot", kind: :struct}

    define_shape_methods
  end

  class CreateDBInstanceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Not supported.
    member db_name : ::String, "DBName",
      query: {key: "DBName", kind: :scalar}

    # **Required.**
    # The DB instance identifier. This parameter is stored as a lowercase
    # string.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `mydbinstance`
    member db_instance_identifier : ::String, "DBInstanceIdentifier", required: true,
      query: {key: "DBInstanceIdentifier", kind: :scalar}

    # Not supported by Neptune.
    member allocated_storage : ::Int32, "AllocatedStorage",
      query: {key: "AllocatedStorage", kind: :scalar}

    # **Required.**
    # The compute and memory capacity of the DB instance, for example,
    # `db.m4.large`. Not all DB instance classes are available in all Amazon
    # Regions.
    member db_instance_class : ::String, "DBInstanceClass", required: true,
      query: {key: "DBInstanceClass", kind: :scalar}

    # **Required.**
    # The name of the database engine to be used for this instance.
    #
    # Valid Values: `neptune`
    member engine : ::String, "Engine", required: true,
      query: {key: "Engine", kind: :scalar}

    # Not supported by Neptune.
    member master_username : ::String, "MasterUsername",
      query: {key: "MasterUsername", kind: :scalar}

    # Not supported by Neptune.
    member master_user_password : ::String, "MasterUserPassword",
      query: {key: "MasterUserPassword", kind: :scalar}

    # A list of DB security groups to associate with this DB instance.
    #
    # Default: The default DB security group for the database engine.
    member db_security_groups : ::Array(::String), "DBSecurityGroups",
      query: {key: "DBSecurityGroups", kind: :list, member_name: "DBSecurityGroupName"}

    # A list of EC2 VPC security groups to associate with this DB instance.
    #
    # Not applicable. The associated list of EC2 VPC security groups is
    # managed by the DB cluster. For more information, see CreateDBCluster.
    #
    # Default: The default EC2 VPC security group for the DB subnet group's
    # VPC.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # The EC2 Availability Zone that the DB instance is created in
    #
    # Default: A random, system-chosen Availability Zone in the endpoint's
    # Amazon Region.
    #
    # Example: `us-east-1d`
    #
    # Constraint: The AvailabilityZone parameter can't be specified if the
    # MultiAZ parameter is set to `true`. The specified Availability Zone
    # must be in the same Amazon Region as the current endpoint.
    member availability_zone : ::String, "AvailabilityZone",
      query: {key: "AvailabilityZone", kind: :scalar}

    # A DB subnet group to associate with this DB instance.
    #
    # If there is no DB subnet group, then it is a non-VPC DB instance.
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # The time range each week during which system maintenance can occur, in
    # Universal Coordinated Time (UTC).
    #
    # Format: `ddd:hh24:mi-ddd:hh24:mi`
    #
    # The default is a 30-minute window selected at random from an 8-hour
    # block of time for each Amazon Region, occurring on a random day of the
    # week.
    #
    # Valid Days: Mon, Tue, Wed, Thu, Fri, Sat, Sun.
    #
    # Constraints: Minimum 30-minute window.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # The name of the DB parameter group to associate with this DB instance.
    # If this argument is omitted, the default DBParameterGroup for the
    # specified engine is used.
    #
    # Constraints:
    #
    # - Must be 1 to 255 letters, numbers, or hyphens.
    # - First character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    member db_parameter_group_name : ::String, "DBParameterGroupName",
      query: {key: "DBParameterGroupName", kind: :scalar}

    # The number of days for which automated backups are retained.
    #
    # Not applicable. The retention period for automated backups is managed
    # by the DB cluster. For more information, see CreateDBCluster.
    #
    # Default: 1
    #
    # Constraints:
    #
    # - Must be a value from 0 to 35
    # - Cannot be set to 0 if the DB instance is a source to Read Replicas
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      query: {key: "BackupRetentionPeriod", kind: :scalar}

    # The daily time range during which automated backups are created.
    #
    # Not applicable. The daily time range for creating automated backups is
    # managed by the DB cluster. For more information, see CreateDBCluster.
    member preferred_backup_window : ::String, "PreferredBackupWindow",
      query: {key: "PreferredBackupWindow", kind: :scalar}

    # The port number on which the database accepts connections.
    #
    # Not applicable. The port is managed by the DB cluster. For more
    # information, see CreateDBCluster.
    #
    # Default: `8182`
    #
    # Type: Integer
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # Specifies if the DB instance is a Multi-AZ deployment. You can't set
    # the AvailabilityZone parameter if the MultiAZ parameter is set to
    # true.
    member multi_az : ::Bool, "MultiAZ",
      query: {key: "MultiAZ", kind: :scalar}

    # The version number of the database engine to use. Currently, setting
    # this parameter has no effect.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # Indicates that minor engine upgrades are applied automatically to the
    # DB instance during the maintenance window.
    #
    # Default: `true`
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      query: {key: "AutoMinorVersionUpgrade", kind: :scalar}

    # License model information for this DB instance.
    #
    # Valid values: `license-included` | `bring-your-own-license` |
    # `general-public-license`
    member license_model : ::String, "LicenseModel",
      query: {key: "LicenseModel", kind: :scalar}

    # The amount of Provisioned IOPS (input/output operations per second) to
    # be initially allocated for the DB instance.
    member iops : ::Int32, "Iops",
      query: {key: "Iops", kind: :scalar}

    # *(Not supported by Neptune)*
    member option_group_name : ::String, "OptionGroupName",
      query: {key: "OptionGroupName", kind: :scalar}

    # *(Not supported by Neptune)*
    member character_set_name : ::String, "CharacterSetName",
      query: {key: "CharacterSetName", kind: :scalar}

    # Indicates whether the DB instance is publicly accessible.
    #
    # When the DB instance is publicly accessible and you connect from
    # outside of the DB instance's virtual private cloud (VPC), its Domain
    # Name System (DNS) endpoint resolves to the public IP address. When you
    # connect from within the same VPC as the DB instance, the endpoint
    # resolves to the private IP address. Access to the DB instance is
    # ultimately controlled by the security group it uses. That public
    # access isn't permitted if the security group assigned to the DB
    # cluster doesn't permit it.
    #
    # When the DB instance isn't publicly accessible, it is an internal DB
    # instance with a DNS name that resolves to a private IP address.
    member publicly_accessible : ::Bool, "PubliclyAccessible",
      query: {key: "PubliclyAccessible", kind: :scalar}

    # The tags to assign to the new instance.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # **Required.**
    # The identifier of the DB cluster that the instance will belong to.
    #
    # For information on creating a DB cluster, see CreateDBCluster.
    #
    # Type: String
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # Not applicable. In Neptune the storage type is managed at the DB
    # Cluster level.
    member storage_type : ::String, "StorageType",
      query: {key: "StorageType", kind: :scalar}

    # The ARN from the key store with which to associate the instance for
    # TDE encryption.
    member tde_credential_arn : ::String, "TdeCredentialArn",
      query: {key: "TdeCredentialArn", kind: :scalar}

    # The password for the given ARN from the key store in order to access
    # the device.
    member tde_credential_password : ::String, "TdeCredentialPassword",
      query: {key: "TdeCredentialPassword", kind: :scalar}

    # Specifies whether the DB instance is encrypted.
    #
    # Not applicable. The encryption for DB instances is managed by the DB
    # cluster. For more information, see CreateDBCluster.
    #
    # Default: false
    member storage_encrypted : ::Bool, "StorageEncrypted",
      query: {key: "StorageEncrypted", kind: :scalar}

    # The Amazon KMS key identifier for an encrypted DB instance.
    #
    # The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
    # encryption key. If you are creating a DB instance with the same Amazon
    # account that owns the KMS encryption key used to encrypt the new DB
    # instance, then you can use the KMS key alias instead of the ARN for
    # the KMS encryption key.
    #
    # Not applicable. The KMS key identifier is managed by the DB cluster.
    # For more information, see CreateDBCluster.
    #
    # If the `StorageEncrypted` parameter is true, and you do not specify a
    # value for the `KmsKeyId` parameter, then Amazon Neptune will use your
    # default encryption key. Amazon KMS creates the default encryption key
    # for your Amazon account. Your Amazon account has a different default
    # encryption key for each Amazon Region.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # Specify the Active Directory Domain to create the instance in.
    member domain : ::String, "Domain",
      query: {key: "Domain", kind: :scalar}

    # True to copy all tags from the DB instance to snapshots of the DB
    # instance, and otherwise false. The default is false.
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      query: {key: "CopyTagsToSnapshot", kind: :scalar}

    # The interval, in seconds, between points when Enhanced Monitoring
    # metrics are collected for the DB instance. To disable collecting
    # Enhanced Monitoring metrics, specify 0. The default is 0.
    #
    # If `MonitoringRoleArn` is specified, then you must also set
    # `MonitoringInterval` to a value other than 0.
    #
    # Valid Values: `0, 1, 5, 10, 15, 30, 60`
    member monitoring_interval : ::Int32, "MonitoringInterval",
      query: {key: "MonitoringInterval", kind: :scalar}

    # The ARN for the IAM role that permits Neptune to send enhanced
    # monitoring metrics to Amazon CloudWatch Logs. For example,
    # `arn:aws:iam:123456789012:role/emaccess`.
    #
    # If `MonitoringInterval` is set to a value other than 0, then you must
    # supply a `MonitoringRoleArn` value.
    member monitoring_role_arn : ::String, "MonitoringRoleArn",
      query: {key: "MonitoringRoleArn", kind: :scalar}

    # Specify the name of the IAM role to be used when making API calls to
    # the Directory Service.
    member domain_iam_role_name : ::String, "DomainIAMRoleName",
      query: {key: "DomainIAMRoleName", kind: :scalar}

    # A value that specifies the order in which an Read Replica is promoted
    # to the primary instance after a failure of the existing primary
    # instance.
    #
    # Default: 1
    #
    # Valid Values: 0 - 15
    member promotion_tier : ::Int32, "PromotionTier",
      query: {key: "PromotionTier", kind: :scalar}

    # The time zone of the DB instance.
    member timezone : ::String, "Timezone",
      query: {key: "Timezone", kind: :scalar}

    # Not supported by Neptune (ignored).
    member enable_iam_database_authentication : ::Bool, "EnableIAMDatabaseAuthentication",
      query: {key: "EnableIAMDatabaseAuthentication", kind: :scalar}

    # *(Not supported by Neptune)*
    member enable_performance_insights : ::Bool, "EnablePerformanceInsights",
      query: {key: "EnablePerformanceInsights", kind: :scalar}

    # *(Not supported by Neptune)*
    member performance_insights_kms_key_id : ::String, "PerformanceInsightsKMSKeyId",
      query: {key: "PerformanceInsightsKMSKeyId", kind: :scalar}

    # The list of log types that need to be enabled for exporting to
    # CloudWatch Logs.
    member enable_cloudwatch_logs_exports : ::Array(::String), "EnableCloudwatchLogsExports",
      query: {key: "EnableCloudwatchLogsExports", kind: :list}

    # A value that indicates whether the DB instance has deletion protection
    # enabled. The database can't be deleted when deletion protection is
    # enabled. By default, deletion protection is disabled. See [Deleting a
    # DB
    # Instance](https://docs.aws.amazon.com/neptune/latest/userguide/manage-console-instances-delete.html).
    #
    # DB instances in a DB cluster can be deleted even when deletion
    # protection is enabled in their parent DB cluster.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " db_name="
      @db_name.inspect(io)
      io << ", db_instance_identifier="
      @db_instance_identifier.inspect(io)
      io << ", allocated_storage="
      @allocated_storage.inspect(io)
      io << ", db_instance_class="
      @db_instance_class.inspect(io)
      io << ", engine="
      @engine.inspect(io)
      io << ", master_username="
      @master_username.inspect(io)
      io << ", master_user_password="
      @master_user_password.inspect(io)
      io << ", db_security_groups="
      @db_security_groups.inspect(io)
      io << ", vpc_security_group_ids="
      @vpc_security_group_ids.inspect(io)
      io << ", availability_zone="
      @availability_zone.inspect(io)
      io << ", db_subnet_group_name="
      @db_subnet_group_name.inspect(io)
      io << ", preferred_maintenance_window="
      @preferred_maintenance_window.inspect(io)
      io << ", db_parameter_group_name="
      @db_parameter_group_name.inspect(io)
      io << ", backup_retention_period="
      @backup_retention_period.inspect(io)
      io << ", preferred_backup_window="
      @preferred_backup_window.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", multi_az="
      @multi_az.inspect(io)
      io << ", engine_version="
      @engine_version.inspect(io)
      io << ", auto_minor_version_upgrade="
      @auto_minor_version_upgrade.inspect(io)
      io << ", license_model="
      @license_model.inspect(io)
      io << ", iops="
      @iops.inspect(io)
      io << ", option_group_name="
      @option_group_name.inspect(io)
      io << ", character_set_name="
      @character_set_name.inspect(io)
      io << ", publicly_accessible="
      @publicly_accessible.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", db_cluster_identifier="
      @db_cluster_identifier.inspect(io)
      io << ", storage_type="
      @storage_type.inspect(io)
      io << ", tde_credential_arn="
      @tde_credential_arn.inspect(io)
      io << ", tde_credential_password="
      io << "[REDACTED]"
      io << ", storage_encrypted="
      @storage_encrypted.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", copy_tags_to_snapshot="
      @copy_tags_to_snapshot.inspect(io)
      io << ", monitoring_interval="
      @monitoring_interval.inspect(io)
      io << ", monitoring_role_arn="
      @monitoring_role_arn.inspect(io)
      io << ", domain_iam_role_name="
      @domain_iam_role_name.inspect(io)
      io << ", promotion_tier="
      @promotion_tier.inspect(io)
      io << ", timezone="
      @timezone.inspect(io)
      io << ", enable_iam_database_authentication="
      @enable_iam_database_authentication.inspect(io)
      io << ", enable_performance_insights="
      @enable_performance_insights.inspect(io)
      io << ", performance_insights_kms_key_id="
      @performance_insights_kms_key_id.inspect(io)
      io << ", enable_cloudwatch_logs_exports="
      @enable_cloudwatch_logs_exports.inspect(io)
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ">"
    end
  end

  class CreateDBInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_instance : AWS::Neptune::DBInstance, "DBInstance",
      xml_read: {name: "DBInstance", kind: :struct}

    define_shape_methods
  end

  class CreateDBParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the DB parameter group.
    #
    # Constraints:
    #
    # - Must be 1 to 255 letters, numbers, or hyphens.
    # - First character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    #
    # **Note:**
    #
    # This value is stored as a lowercase string.
    member db_parameter_group_name : ::String, "DBParameterGroupName", required: true,
      query: {key: "DBParameterGroupName", kind: :scalar}

    # **Required.**
    # The DB parameter group family name. A DB parameter group can be
    # associated with one and only one DB parameter group family, and can be
    # applied only to a DB instance running a database engine and engine
    # version compatible with that DB parameter group family.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily", required: true,
      query: {key: "DBParameterGroupFamily", kind: :scalar}

    # **Required.**
    # The description for the DB parameter group.
    member description : ::String, "Description", required: true,
      query: {key: "Description", kind: :scalar}

    # The tags to be assigned to the new DB parameter group.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateDBParameterGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_parameter_group : AWS::Neptune::DBParameterGroup, "DBParameterGroup",
      xml_read: {name: "DBParameterGroup", kind: :struct}

    define_shape_methods
  end

  class CreateDBSubnetGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name for the DB subnet group. This value is stored as a lowercase
    # string.
    #
    # Constraints: Must contain no more than 255 letters, numbers, periods,
    # underscores, spaces, or hyphens. Must not be default.
    #
    # Example: `mySubnetgroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName", required: true,
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # **Required.**
    # The description for the DB subnet group.
    member db_subnet_group_description : ::String, "DBSubnetGroupDescription", required: true,
      query: {key: "DBSubnetGroupDescription", kind: :scalar}

    # **Required.**
    # The EC2 Subnet IDs for the DB subnet group.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true,
      query: {key: "SubnetIds", kind: :list, member_name: "SubnetIdentifier"}

    # The tags to be assigned to the new DB subnet group.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateDBSubnetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_subnet_group : AWS::Neptune::DBSubnetGroup, "DBSubnetGroup",
      xml_read: {name: "DBSubnetGroup", kind: :struct}

    define_shape_methods
  end

  class CreateEventSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the subscription.
    #
    # Constraints: The name must be less than 255 characters.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the SNS topic created for event
    # notification. The ARN is created by Amazon SNS when you create a topic
    # and subscribe to it.
    member sns_topic_arn : ::String, "SnsTopicArn", required: true,
      query: {key: "SnsTopicArn", kind: :scalar}

    # The type of source that is generating the events. For example, if you
    # want to be notified of events generated by a DB instance, you would
    # set this parameter to db-instance. if this value is not specified, all
    # events are returned.
    #
    # Valid values: `db-instance` | `db-cluster` | `db-parameter-group` |
    # `db-security-group` | `db-snapshot` | `db-cluster-snapshot`
    member source_type : ::String, "SourceType",
      query: {key: "SourceType", kind: :scalar}

    # A list of event categories for a SourceType that you want to subscribe
    # to. You can see a list of the categories for a given SourceType by
    # using the **DescribeEventCategories** action.
    member event_categories : ::Array(::String), "EventCategories",
      query: {key: "EventCategories", kind: :list, member_name: "EventCategory"}

    # The list of identifiers of the event sources for which events are
    # returned. If not specified, then all sources are included in the
    # response. An identifier must begin with a letter and must contain only
    # ASCII letters, digits, and hyphens; it can't end with a hyphen or
    # contain two consecutive hyphens.
    #
    # Constraints:
    #
    # - If SourceIds are supplied, SourceType must also be provided.
    # - If the source type is a DB instance, then a `DBInstanceIdentifier`
    #   must be supplied.
    # - If the source type is a DB security group, a `DBSecurityGroupName`
    #   must be supplied.
    # - If the source type is a DB parameter group, a `DBParameterGroupName`
    #   must be supplied.
    # - If the source type is a DB snapshot, a `DBSnapshotIdentifier` must
    #   be supplied.
    member source_ids : ::Array(::String), "SourceIds",
      query: {key: "SourceIds", kind: :list, member_name: "SourceId"}

    # A Boolean value; set to **true** to activate the subscription, set to
    # **false** to create the subscription but not activate it.
    member enabled : ::Bool, "Enabled",
      query: {key: "Enabled", kind: :scalar}

    # The tags to be applied to the new event subscription.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateEventSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member event_subscription : AWS::Neptune::EventSubscription, "EventSubscription",
      xml_read: {name: "EventSubscription", kind: :struct}

    define_shape_methods
  end

  class CreateGlobalClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The cluster identifier of the new global database cluster.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier", required: true,
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # (*Optional*) The Amazon Resource Name (ARN) of an existing Neptune DB
    # cluster to use as the primary cluster of the new global database.
    member source_db_cluster_identifier : ::String, "SourceDBClusterIdentifier",
      query: {key: "SourceDBClusterIdentifier", kind: :scalar}

    # The name of the database engine to be used in the global database.
    #
    # Valid values: `neptune`
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # The Neptune engine version to be used by the global database.
    #
    # Valid values: `1.2.0.0` or above.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The deletion protection setting for the new global database. The
    # global database can't be deleted when deletion protection is enabled.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    # The name for the new global database (up to 64 alpha-numeric
    # characters).
    member database_name : ::String, "DatabaseName",
      query: {key: "DatabaseName", kind: :scalar}

    # Tags to assign to the global cluster.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # The storage encryption setting for the new global database cluster.
    member storage_encrypted : ::Bool, "StorageEncrypted",
      query: {key: "StorageEncrypted", kind: :scalar}

    define_shape_methods
  end

  class CreateGlobalClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_cluster : AWS::Neptune::GlobalCluster, "GlobalCluster",
      xml_read: {name: "GlobalCluster", kind: :struct}

    define_shape_methods
  end

  # Contains the details of an Amazon Neptune DB cluster.
  #
  # This data type is used as a response element in the DescribeDBClusters.
  class DBCluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # `AllocatedStorage` always returns 1, because Neptune DB cluster
    # storage size is not fixed, but instead automatically adjusts as
    # needed.
    member allocated_storage : ::Int32, "AllocatedStorage",
      xml_read: {name: "AllocatedStorage", kind: :read_i32}

    # Provides the list of EC2 Availability Zones that instances in the DB
    # cluster can be created in.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :read_text}

    # Specifies the number of days for which automatic DB snapshots are
    # retained.
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      xml_read: {name: "BackupRetentionPeriod", kind: :read_i32}

    # Not supported by Neptune.
    member character_set_name : ::String, "CharacterSetName",
      xml_read: {name: "CharacterSetName", kind: :read_text}

    # Contains the name of the initial database of this DB cluster that was
    # provided at create time, if one was specified when the DB cluster was
    # created. This same name is returned for the life of the DB cluster.
    member database_name : ::String, "DatabaseName",
      xml_read: {name: "DatabaseName", kind: :read_text}

    # Contains a user-supplied DB cluster identifier. This identifier is the
    # unique key that identifies a DB cluster.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      xml_read: {name: "DBClusterIdentifier", kind: :read_text}

    # Specifies the name of the DB cluster parameter group for the DB
    # cluster.
    member db_cluster_parameter_group : ::String, "DBClusterParameterGroup",
      xml_read: {name: "DBClusterParameterGroup", kind: :read_text}

    # Specifies information on the subnet group associated with the DB
    # cluster, including the name, description, and subnets in the subnet
    # group.
    member db_subnet_group : ::String, "DBSubnetGroup",
      xml_read: {name: "DBSubnetGroup", kind: :read_text}

    # Specifies the current state of this DB cluster.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # Specifies the progress of the operation as a percentage.
    member percent_progress : ::String, "PercentProgress",
      xml_read: {name: "PercentProgress", kind: :read_text}

    # Specifies the earliest time to which a database can be restored with
    # point-in-time restore.
    member earliest_restorable_time : ::Time, "EarliestRestorableTime",
      xml_read: {name: "EarliestRestorableTime", kind: :read_time}

    # Specifies the connection endpoint for the primary instance of the DB
    # cluster.
    member endpoint : ::String, "Endpoint",
      xml_read: {name: "Endpoint", kind: :read_text}

    # The reader endpoint for the DB cluster. The reader endpoint for a DB
    # cluster load-balances connections across the Read Replicas that are
    # available in a DB cluster. As clients request new connections to the
    # reader endpoint, Neptune distributes the connection requests among the
    # Read Replicas in the DB cluster. This functionality can help balance
    # your read workload across multiple Read Replicas in your DB cluster.
    #
    # If a failover occurs, and the Read Replica that you are connected to
    # is promoted to be the primary instance, your connection is dropped. To
    # continue sending your read workload to other Read Replicas in the
    # cluster, you can then reconnect to the reader endpoint.
    member reader_endpoint : ::String, "ReaderEndpoint",
      xml_read: {name: "ReaderEndpoint", kind: :read_text}

    # Specifies whether the DB cluster has instances in multiple
    # Availability Zones.
    member multi_az : ::Bool, "MultiAZ",
      xml_read: {name: "MultiAZ", kind: :read_bool}

    # Provides the name of the database engine to be used for this DB
    # cluster.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # Indicates the database engine version.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # Specifies the latest time to which a database can be restored with
    # point-in-time restore.
    member latest_restorable_time : ::Time, "LatestRestorableTime",
      xml_read: {name: "LatestRestorableTime", kind: :read_time}

    # Specifies the port that the database engine is listening on.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    # Not supported by Neptune.
    member master_username : ::String, "MasterUsername",
      xml_read: {name: "MasterUsername", kind: :read_text}

    # Not supported by Neptune.
    member db_cluster_option_group_memberships : ::Array(AWS::Neptune::DBClusterOptionGroupStatus), "DBClusterOptionGroupMemberships",
      xml_read: {name: "DBClusterOptionGroupMemberships", kind: :list, elem: :struct}

    # Specifies the daily time range during which automated backups are
    # created if automated backups are enabled, as determined by the
    # `BackupRetentionPeriod`.
    member preferred_backup_window : ::String, "PreferredBackupWindow",
      xml_read: {name: "PreferredBackupWindow", kind: :read_text}

    # Specifies the weekly time range during which system maintenance can
    # occur, in Universal Coordinated Time (UTC).
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      xml_read: {name: "PreferredMaintenanceWindow", kind: :read_text}

    # Not supported by Neptune.
    member replication_source_identifier : ::String, "ReplicationSourceIdentifier",
      xml_read: {name: "ReplicationSourceIdentifier", kind: :read_text}

    # Contains one or more identifiers of the Read Replicas associated with
    # this DB cluster.
    member read_replica_identifiers : ::Array(::String), "ReadReplicaIdentifiers",
      xml_read: {name: "ReadReplicaIdentifiers", kind: :list, elem: :read_text}

    # Provides the list of instances that make up the DB cluster.
    member db_cluster_members : ::Array(AWS::Neptune::DBClusterMember), "DBClusterMembers",
      xml_read: {name: "DBClusterMembers", kind: :list, elem: :struct}

    # Provides a list of VPC security groups that the DB cluster belongs to.
    member vpc_security_groups : ::Array(AWS::Neptune::VpcSecurityGroupMembership), "VpcSecurityGroups",
      xml_read: {name: "VpcSecurityGroups", kind: :list, elem: :struct}

    # Specifies the ID that Amazon Route 53 assigns when you create a hosted
    # zone.
    member hosted_zone_id : ::String, "HostedZoneId",
      xml_read: {name: "HostedZoneId", kind: :read_text}

    # Specifies whether the DB cluster is encrypted.
    member storage_encrypted : ::Bool, "StorageEncrypted",
      xml_read: {name: "StorageEncrypted", kind: :read_bool}

    # If `StorageEncrypted` is true, the Amazon KMS key identifier for the
    # encrypted DB cluster.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # The Amazon Region-unique, immutable identifier for the DB cluster.
    # This identifier is found in Amazon CloudTrail log entries whenever the
    # Amazon KMS key for the DB cluster is accessed.
    member db_cluster_resource_id : ::String, "DbClusterResourceId",
      xml_read: {name: "DbClusterResourceId", kind: :read_text}

    # The Amazon Resource Name (ARN) for the DB cluster.
    member db_cluster_arn : ::String, "DBClusterArn",
      xml_read: {name: "DBClusterArn", kind: :read_text}

    # Provides a list of the Amazon Identity and Access Management (IAM)
    # roles that are associated with the DB cluster. IAM roles that are
    # associated with a DB cluster grant permission for the DB cluster to
    # access other Amazon services on your behalf.
    member associated_roles : ::Array(AWS::Neptune::DBClusterRole), "AssociatedRoles",
      xml_read: {name: "AssociatedRoles", kind: :list, elem: :struct}

    # True if mapping of Amazon Identity and Access Management (IAM)
    # accounts to database accounts is enabled, and otherwise false.
    member iam_database_authentication_enabled : ::Bool, "IAMDatabaseAuthenticationEnabled",
      xml_read: {name: "IAMDatabaseAuthenticationEnabled", kind: :read_bool}

    # Identifies the clone group to which the DB cluster is associated.
    member clone_group_id : ::String, "CloneGroupId",
      xml_read: {name: "CloneGroupId", kind: :read_text}

    # Specifies the time when the DB cluster was created, in Universal
    # Coordinated Time (UTC).
    member cluster_create_time : ::Time, "ClusterCreateTime",
      xml_read: {name: "ClusterCreateTime", kind: :read_time}

    # *If set to `true`, tags are copied to any snapshot of the DB cluster
    # that is created.*
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      xml_read: {name: "CopyTagsToSnapshot", kind: :read_bool}

    # A list of the log types that this DB cluster is configured to export
    # to CloudWatch Logs. Valid log types are: `audit` (to publish audit
    # logs to CloudWatch) and slowquery (to publish slow-query logs to
    # CloudWatch). See [Publishing Neptune logs to Amazon CloudWatch
    # logs](https://docs.aws.amazon.com/neptune/latest/userguide/cloudwatch-logs.html).
    member enabled_cloudwatch_logs_exports : ::Array(::String), "EnabledCloudwatchLogsExports",
      xml_read: {name: "EnabledCloudwatchLogsExports", kind: :list, elem: :read_text}

    # This data type is used as a response element in the `ModifyDBCluster`
    # operation and contains changes that will be applied during the next
    # maintenance window.
    member pending_modified_values : AWS::Neptune::ClusterPendingModifiedValues, "PendingModifiedValues",
      xml_read: {name: "PendingModifiedValues", kind: :struct}

    # Indicates whether or not the DB cluster has deletion protection
    # enabled. The database can't be deleted when deletion protection is
    # enabled.
    member deletion_protection : ::Bool, "DeletionProtection",
      xml_read: {name: "DeletionProtection", kind: :read_bool}

    # If set to `true`, the DB cluster can be cloned across accounts.
    member cross_account_clone : ::Bool, "CrossAccountClone",
      xml_read: {name: "CrossAccountClone", kind: :read_bool}

    # Time at which the DB cluster will be automatically restarted.
    member automatic_restart_time : ::Time, "AutomaticRestartTime",
      xml_read: {name: "AutomaticRestartTime", kind: :read_time}

    # Shows the scaling configuration for a Neptune Serverless DB cluster.
    #
    # For more information, see [Using Amazon Neptune
    # Serverless](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-serverless-using.html)
    # in the *Amazon Neptune User Guide*.
    member serverless_v2_scaling_configuration : AWS::Neptune::ServerlessV2ScalingConfigurationInfo, "ServerlessV2ScalingConfiguration",
      xml_read: {name: "ServerlessV2ScalingConfiguration", kind: :struct}

    # The serverless platform version used by the Neptune Serverless DB
    # cluster.
    #
    # For more information, see [Using Amazon Neptune
    # Serverless](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-serverless-using.html)
    # in the *Amazon Neptune User Guide*.
    member serverless_v2_platform_version : ::String, "ServerlessV2PlatformVersion",
      xml_read: {name: "ServerlessV2PlatformVersion", kind: :read_text}

    # Contains a user-supplied global database cluster identifier. This
    # identifier is the unique key that identifies a global database.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier",
      xml_read: {name: "GlobalClusterIdentifier", kind: :read_text}

    # The next time you can modify the DB cluster to use the `iopt1` storage
    # type.
    member io_optimized_next_allowed_modification_time : ::Time, "IOOptimizedNextAllowedModificationTime",
      xml_read: {name: "IOOptimizedNextAllowedModificationTime", kind: :read_time}

    # The storage type used by the DB cluster.
    #
    # Valid Values:
    #
    # - **`standard`** – ( *the default* ) Provides cost-effective
    #   database storage for applications with moderate to small I/O usage.
    # - **`iopt1`** – Enables [I/O-Optimized
    #   storage](https://docs.aws.amazon.com/neptune/latest/userguide/storage-types.html#provisioned-iops-storage)
    #   that's designed to meet the needs of I/O-intensive graph workloads
    #   that require predictable pricing with low I/O latency and consistent
    #   I/O throughput. Neptune I/O-Optimized storage is only available
    #   starting with engine release 1.3.0.0.
    member storage_type : ::String, "StorageType",
      xml_read: {name: "StorageType", kind: :read_text}

    # The network type of the DB cluster.
    #
    # Valid Values:
    #
    # - **`IPV4`** – The DB cluster uses only IPv4 addresses for
    #   communication.
    # - **`DUAL`** – The DB cluster uses both IPv4 and IPv6 addresses for
    #   communication.
    member network_type : ::String, "NetworkType",
      xml_read: {name: "NetworkType", kind: :read_text}

    define_shape_methods
  end

  # User already has a DB cluster with the given identifier.
  class DBClusterAlreadyExistsFault < ServiceError
    query_error
  end

  # This data type represents the information you need to connect to an
  # Amazon Neptune DB cluster. This data type is used as a response element
  # in the following actions:
  #
  # - `CreateDBClusterEndpoint`
  # - `DescribeDBClusterEndpoints`
  # - `ModifyDBClusterEndpoint`
  # - `DeleteDBClusterEndpoint`
  #
  # For the data structure that represents Amazon Neptune DB instance
  # endpoints, see `Endpoint`.
  class DBClusterEndpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier associated with the endpoint. This parameter is stored
    # as a lowercase string.
    member db_cluster_endpoint_identifier : ::String, "DBClusterEndpointIdentifier",
      xml_read: {name: "DBClusterEndpointIdentifier", kind: :read_text}

    # The DB cluster identifier of the DB cluster associated with the
    # endpoint. This parameter is stored as a lowercase string.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      xml_read: {name: "DBClusterIdentifier", kind: :read_text}

    # A unique system-generated identifier for an endpoint. It remains the
    # same for the whole life of the endpoint.
    member db_cluster_endpoint_resource_identifier : ::String, "DBClusterEndpointResourceIdentifier",
      xml_read: {name: "DBClusterEndpointResourceIdentifier", kind: :read_text}

    # The DNS address of the endpoint.
    member endpoint : ::String, "Endpoint",
      xml_read: {name: "Endpoint", kind: :read_text}

    # The current status of the endpoint. One of: `creating`, `available`,
    # `deleting`, `inactive`, `modifying`. The `inactive` state applies to
    # an endpoint that cannot be used for a certain kind of cluster, such as
    # a `writer` endpoint for a read-only secondary cluster in a global
    # database.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The type of the endpoint. One of: `READER`, `WRITER`, `CUSTOM`.
    member endpoint_type : ::String, "EndpointType",
      xml_read: {name: "EndpointType", kind: :read_text}

    # The type associated with a custom endpoint. One of: `READER`,
    # `WRITER`, `ANY`.
    member custom_endpoint_type : ::String, "CustomEndpointType",
      xml_read: {name: "CustomEndpointType", kind: :read_text}

    # List of DB instance identifiers that are part of the custom endpoint
    # group.
    member static_members : ::Array(::String), "StaticMembers",
      xml_read: {name: "StaticMembers", kind: :list, elem: :read_text}

    # List of DB instance identifiers that aren't part of the custom
    # endpoint group. All other eligible instances are reachable through the
    # custom endpoint. Only relevant if the list of static members is empty.
    member excluded_members : ::Array(::String), "ExcludedMembers",
      xml_read: {name: "ExcludedMembers", kind: :list, elem: :read_text}

    # The Amazon Resource Name (ARN) for the endpoint.
    member db_cluster_endpoint_arn : ::String, "DBClusterEndpointArn",
      xml_read: {name: "DBClusterEndpointArn", kind: :read_text}

    define_shape_methods
  end

  # The specified custom endpoint cannot be created because it already
  # exists.
  class DBClusterEndpointAlreadyExistsFault < ServiceError
    query_error
  end

  class DBClusterEndpointMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous
    # `DescribeDBClusterEndpoints` request. If this parameter is specified,
    # the response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Contains the details of the endpoints associated with the cluster and
    # matching any filter conditions.
    member db_cluster_endpoints : ::Array(AWS::Neptune::DBClusterEndpoint), "DBClusterEndpoints",
      xml_read: {name: "DBClusterEndpoints", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The specified custom endpoint doesn't exist.
  class DBClusterEndpointNotFoundFault < ServiceError
    query_error
  end

  # The cluster already has the maximum number of custom endpoints.
  class DBClusterEndpointQuotaExceededFault < ServiceError
    query_error
  end

  # Contains information about an instance that is part of a DB cluster.
  class DBClusterMember
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the instance identifier for this member of the DB cluster.
    member db_instance_identifier : ::String, "DBInstanceIdentifier",
      xml_read: {name: "DBInstanceIdentifier", kind: :read_text}

    # Value that is `true` if the cluster member is the primary instance for
    # the DB cluster and `false` otherwise.
    member is_cluster_writer : ::Bool, "IsClusterWriter",
      xml_read: {name: "IsClusterWriter", kind: :read_bool}

    # Specifies the status of the DB cluster parameter group for this member
    # of the DB cluster.
    member db_cluster_parameter_group_status : ::String, "DBClusterParameterGroupStatus",
      xml_read: {name: "DBClusterParameterGroupStatus", kind: :read_text}

    # A value that specifies the order in which a Read Replica is promoted
    # to the primary instance after a failure of the existing primary
    # instance.
    member promotion_tier : ::Int32, "PromotionTier",
      xml_read: {name: "PromotionTier", kind: :read_i32}

    define_shape_methods
  end

  class DBClusterMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A pagination token that can be used in a subsequent DescribeDBClusters
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Contains a list of DB clusters for the user.
    member db_clusters : ::Array(AWS::Neptune::DBCluster), "DBClusters",
      xml_read: {name: "DBClusters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # *DBClusterIdentifier* does not refer to an existing DB cluster.
  class DBClusterNotFoundFault < ServiceError
    query_error
  end

  # Not supported by Neptune.
  class DBClusterOptionGroupStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Not supported by Neptune.
    member db_cluster_option_group_name : ::String, "DBClusterOptionGroupName",
      xml_read: {name: "DBClusterOptionGroupName", kind: :read_text}

    # Not supported by Neptune.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end

  # Contains the details of an Amazon Neptune DB cluster parameter group.
  #
  # This data type is used as a response element in the
  # DescribeDBClusterParameterGroups action.
  class DBClusterParameterGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides the name of the DB cluster parameter group.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      xml_read: {name: "DBClusterParameterGroupName", kind: :read_text}

    # Provides the name of the DB parameter group family that this DB
    # cluster parameter group is compatible with.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily",
      xml_read: {name: "DBParameterGroupFamily", kind: :read_text}

    # Provides the customer-specified description for this DB cluster
    # parameter group.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The Amazon Resource Name (ARN) for the DB cluster parameter group.
    member db_cluster_parameter_group_arn : ::String, "DBClusterParameterGroupArn",
      xml_read: {name: "DBClusterParameterGroupArn", kind: :read_text}

    define_shape_methods
  end

  class DBClusterParameterGroupDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides a list of parameters for the DB cluster parameter group.
    member parameters : ::Array(AWS::Neptune::Parameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    # An optional pagination token provided by a previous
    # DescribeDBClusterParameters request. If this parameter is specified,
    # the response includes only records beyond the marker, up to the value
    # specified by `MaxRecords` .
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class DBClusterParameterGroupNameMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the DB cluster parameter group.
    #
    # Constraints:
    #
    # - Must be 1 to 255 letters or numbers.
    # - First character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    #
    # **Note:**
    #
    # This value is stored as a lowercase string.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      xml_read: {name: "DBClusterParameterGroupName", kind: :read_text}

    define_shape_methods
  end

  # *DBClusterParameterGroupName* does not refer to an existing DB Cluster
  # parameter group.
  class DBClusterParameterGroupNotFoundFault < ServiceError
    query_error
  end

  class DBClusterParameterGroupsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous
    # `DescribeDBClusterParameterGroups` request. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of DB cluster parameter groups.
    member db_cluster_parameter_groups : ::Array(AWS::Neptune::DBClusterParameterGroup), "DBClusterParameterGroups",
      xml_read: {name: "DBClusterParameterGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # User attempted to create a new DB cluster and the user has already
  # reached the maximum allowed DB cluster quota.
  class DBClusterQuotaExceededFault < ServiceError
    query_error
  end

  # Describes an Amazon Identity and Access Management (IAM) role that is
  # associated with a DB cluster.
  class DBClusterRole
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the IAM role that is associated with
    # the DB cluster.
    member role_arn : ::String, "RoleArn",
      xml_read: {name: "RoleArn", kind: :read_text}

    # Describes the state of association between the IAM role and the DB
    # cluster. The Status property returns one of the following values:
    #
    # - `ACTIVE` - the IAM role ARN is associated with the DB cluster and
    #   can be used to access other Amazon services on your behalf.
    # - `PENDING` - the IAM role ARN is being associated with the DB
    #   cluster.
    # - `INVALID` - the IAM role ARN is associated with the DB cluster, but
    #   the DB cluster is unable to assume the IAM role in order to access
    #   other Amazon services on your behalf.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The name of the feature associated with the Amazon Identity and Access
    # Management (IAM) role. For the list of supported feature names, see
    # DescribeDBEngineVersions.
    member feature_name : ::String, "FeatureName",
      xml_read: {name: "FeatureName", kind: :read_text}

    define_shape_methods
  end

  # The specified IAM role Amazon Resource Name (ARN) is already associated
  # with the specified DB cluster.
  class DBClusterRoleAlreadyExistsFault < ServiceError
    query_error
  end

  # The specified IAM role Amazon Resource Name (ARN) is not associated with
  # the specified DB cluster.
  class DBClusterRoleNotFoundFault < ServiceError
    query_error
  end

  # You have exceeded the maximum number of IAM roles that can be associated
  # with the specified DB cluster.
  class DBClusterRoleQuotaExceededFault < ServiceError
    query_error
  end

  # Contains the details for an Amazon Neptune DB cluster snapshot
  #
  # This data type is used as a response element in the
  # DescribeDBClusterSnapshots action.
  class DBClusterSnapshot
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides the list of EC2 Availability Zones that instances in the DB
    # cluster snapshot can be restored in.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :read_text}

    # Specifies the identifier for a DB cluster snapshot. Must match the
    # identifier of an existing snapshot.
    #
    # After you restore a DB cluster using a `DBClusterSnapshotIdentifier`,
    # you must specify the same `DBClusterSnapshotIdentifier` for any future
    # updates to the DB cluster. When you specify this property for an
    # update, the DB cluster is not restored from the snapshot again, and
    # the data in the database is not changed.
    #
    # However, if you don't specify the `DBClusterSnapshotIdentifier`, an
    # empty DB cluster is created, and the original DB cluster is deleted.
    # If you specify a property that is different from the previous snapshot
    # restore property, the DB cluster is restored from the snapshot
    # specified by the `DBClusterSnapshotIdentifier`, and the original DB
    # cluster is deleted.
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier",
      xml_read: {name: "DBClusterSnapshotIdentifier", kind: :read_text}

    # Specifies the DB cluster identifier of the DB cluster that this DB
    # cluster snapshot was created from.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      xml_read: {name: "DBClusterIdentifier", kind: :read_text}

    # Provides the time when the snapshot was taken, in Universal
    # Coordinated Time (UTC).
    member snapshot_create_time : ::Time, "SnapshotCreateTime",
      xml_read: {name: "SnapshotCreateTime", kind: :read_time}

    # Specifies the name of the database engine.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # Specifies the allocated storage size in gibibytes (GiB).
    member allocated_storage : ::Int32, "AllocatedStorage",
      xml_read: {name: "AllocatedStorage", kind: :read_i32}

    # Specifies the status of this DB cluster snapshot.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # Specifies the port that the DB cluster was listening on at the time of
    # the snapshot.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    # Provides the VPC ID associated with the DB cluster snapshot.
    member vpc_id : ::String, "VpcId",
      xml_read: {name: "VpcId", kind: :read_text}

    # Specifies the time when the DB cluster was created, in Universal
    # Coordinated Time (UTC).
    member cluster_create_time : ::Time, "ClusterCreateTime",
      xml_read: {name: "ClusterCreateTime", kind: :read_time}

    # Not supported by Neptune.
    member master_username : ::String, "MasterUsername",
      xml_read: {name: "MasterUsername", kind: :read_text}

    # Provides the version of the database engine for this DB cluster
    # snapshot.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # Provides the license model information for this DB cluster snapshot.
    member license_model : ::String, "LicenseModel",
      xml_read: {name: "LicenseModel", kind: :read_text}

    # Provides the type of the DB cluster snapshot.
    member snapshot_type : ::String, "SnapshotType",
      xml_read: {name: "SnapshotType", kind: :read_text}

    # Specifies the percentage of the estimated data that has been
    # transferred.
    member percent_progress : ::Int32, "PercentProgress",
      xml_read: {name: "PercentProgress", kind: :read_i32}

    # Specifies whether the DB cluster snapshot is encrypted.
    member storage_encrypted : ::Bool, "StorageEncrypted",
      xml_read: {name: "StorageEncrypted", kind: :read_bool}

    # If `StorageEncrypted` is true, the Amazon KMS key identifier for the
    # encrypted DB cluster snapshot.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # The Amazon Resource Name (ARN) for the DB cluster snapshot.
    member db_cluster_snapshot_arn : ::String, "DBClusterSnapshotArn",
      xml_read: {name: "DBClusterSnapshotArn", kind: :read_text}

    # If the DB cluster snapshot was copied from a source DB cluster
    # snapshot, the Amazon Resource Name (ARN) for the source DB cluster
    # snapshot, otherwise, a null value.
    member source_db_cluster_snapshot_arn : ::String, "SourceDBClusterSnapshotArn",
      xml_read: {name: "SourceDBClusterSnapshotArn", kind: :read_text}

    # True if mapping of Amazon Identity and Access Management (IAM)
    # accounts to database accounts is enabled, and otherwise false.
    member iam_database_authentication_enabled : ::Bool, "IAMDatabaseAuthenticationEnabled",
      xml_read: {name: "IAMDatabaseAuthenticationEnabled", kind: :read_bool}

    # The storage type associated with the DB cluster snapshot.
    member storage_type : ::String, "StorageType",
      xml_read: {name: "StorageType", kind: :read_text}

    define_shape_methods
  end

  # User already has a DB cluster snapshot with the given identifier.
  class DBClusterSnapshotAlreadyExistsFault < ServiceError
    query_error
  end

  # Contains the name and values of a manual DB cluster snapshot attribute.
  #
  # Manual DB cluster snapshot attributes are used to authorize other Amazon
  # accounts to restore a manual DB cluster snapshot. For more information,
  # see the ModifyDBClusterSnapshotAttribute API action.
  class DBClusterSnapshotAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the manual DB cluster snapshot attribute.
    #
    # The attribute named `restore` refers to the list of Amazon accounts
    # that have permission to copy or restore the manual DB cluster
    # snapshot. For more information, see the
    # ModifyDBClusterSnapshotAttribute API action.
    member attribute_name : ::String, "AttributeName",
      xml_read: {name: "AttributeName", kind: :read_text}

    # The value(s) for the manual DB cluster snapshot attribute.
    #
    # If the `AttributeName` field is set to `restore`, then this element
    # returns a list of IDs of the Amazon accounts that are authorized to
    # copy or restore the manual DB cluster snapshot. If a value of `all` is
    # in the list, then the manual DB cluster snapshot is public and
    # available for any Amazon account to copy or restore.
    member attribute_values : ::Array(::String), "AttributeValues",
      xml_read: {name: "AttributeValues", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Contains the results of a successful call to the
  # DescribeDBClusterSnapshotAttributes API action.
  #
  # Manual DB cluster snapshot attributes are used to authorize other Amazon
  # accounts to copy or restore a manual DB cluster snapshot. For more
  # information, see the ModifyDBClusterSnapshotAttribute API action.
  class DBClusterSnapshotAttributesResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of the manual DB cluster snapshot that the attributes
    # apply to.
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier",
      xml_read: {name: "DBClusterSnapshotIdentifier", kind: :read_text}

    # The list of attributes and values for the manual DB cluster snapshot.
    member db_cluster_snapshot_attributes : ::Array(AWS::Neptune::DBClusterSnapshotAttribute), "DBClusterSnapshotAttributes",
      xml_read: {name: "DBClusterSnapshotAttributes", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DBClusterSnapshotMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous
    # DescribeDBClusterSnapshots request. If this parameter is specified,
    # the response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Provides a list of DB cluster snapshots for the user.
    member db_cluster_snapshots : ::Array(AWS::Neptune::DBClusterSnapshot), "DBClusterSnapshots",
      xml_read: {name: "DBClusterSnapshots", kind: :list, elem: :struct}

    define_shape_methods
  end

  # *DBClusterSnapshotIdentifier* does not refer to an existing DB cluster
  # snapshot.
  class DBClusterSnapshotNotFoundFault < ServiceError
    query_error
  end

  # This data type is used as a response element in the action
  # DescribeDBEngineVersions.
  class DBEngineVersion
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the database engine.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The version number of the database engine.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The name of the DB parameter group family for the database engine.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily",
      xml_read: {name: "DBParameterGroupFamily", kind: :read_text}

    # The description of the database engine.
    member db_engine_description : ::String, "DBEngineDescription",
      xml_read: {name: "DBEngineDescription", kind: :read_text}

    # The description of the database engine version.
    member db_engine_version_description : ::String, "DBEngineVersionDescription",
      xml_read: {name: "DBEngineVersionDescription", kind: :read_text}

    # *(Not supported by Neptune)*
    member default_character_set : AWS::Neptune::CharacterSet, "DefaultCharacterSet",
      xml_read: {name: "DefaultCharacterSet", kind: :struct}

    # *(Not supported by Neptune)*
    member supported_character_sets : ::Array(AWS::Neptune::CharacterSet), "SupportedCharacterSets",
      xml_read: {name: "SupportedCharacterSets", kind: :list, elem: :struct}

    # A list of engine versions that this database engine version can be
    # upgraded to.
    member valid_upgrade_target : ::Array(AWS::Neptune::UpgradeTarget), "ValidUpgradeTarget",
      xml_read: {name: "ValidUpgradeTarget", kind: :list, elem: :struct}

    # A list of the time zones supported by this engine for the `Timezone`
    # parameter of the `CreateDBInstance` action.
    member supported_timezones : ::Array(AWS::Neptune::Timezone), "SupportedTimezones",
      xml_read: {name: "SupportedTimezones", kind: :list, elem: :struct}

    # The types of logs that the database engine has available for export to
    # CloudWatch Logs.
    member exportable_log_types : ::Array(::String), "ExportableLogTypes",
      xml_read: {name: "ExportableLogTypes", kind: :list, elem: :read_text}

    # A value that indicates whether the engine version supports exporting
    # the log types specified by ExportableLogTypes to CloudWatch Logs.
    member supports_log_exports_to_cloudwatch_logs : ::Bool, "SupportsLogExportsToCloudwatchLogs",
      xml_read: {name: "SupportsLogExportsToCloudwatchLogs", kind: :read_bool}

    # Indicates whether the database engine version supports read replicas.
    member supports_read_replica : ::Bool, "SupportsReadReplica",
      xml_read: {name: "SupportsReadReplica", kind: :read_bool}

    # A value that indicates whether you can use Aurora global databases
    # with a specific DB engine version.
    member supports_global_databases : ::Bool, "SupportsGlobalDatabases",
      xml_read: {name: "SupportsGlobalDatabases", kind: :read_bool}

    define_shape_methods
  end

  class DBEngineVersionMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of `DBEngineVersion` elements.
    member db_engine_versions : ::Array(AWS::Neptune::DBEngineVersion), "DBEngineVersions",
      xml_read: {name: "DBEngineVersions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the details of an Amazon Neptune DB instance.
  #
  # This data type is used as a response element in the DescribeDBInstances
  # action.
  class DBInstance
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Contains a user-supplied database identifier. This identifier is the
    # unique key that identifies a DB instance.
    member db_instance_identifier : ::String, "DBInstanceIdentifier",
      xml_read: {name: "DBInstanceIdentifier", kind: :read_text}

    # Contains the name of the compute and memory capacity class of the DB
    # instance.
    member db_instance_class : ::String, "DBInstanceClass",
      xml_read: {name: "DBInstanceClass", kind: :read_text}

    # Provides the name of the database engine to be used for this DB
    # instance.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # Specifies the current state of this database.
    member db_instance_status : ::String, "DBInstanceStatus",
      xml_read: {name: "DBInstanceStatus", kind: :read_text}

    # Not supported by Neptune.
    member master_username : ::String, "MasterUsername",
      xml_read: {name: "MasterUsername", kind: :read_text}

    # The database name.
    member db_name : ::String, "DBName",
      xml_read: {name: "DBName", kind: :read_text}

    # Specifies the connection endpoint.
    member endpoint : AWS::Neptune::Endpoint, "Endpoint",
      xml_read: {name: "Endpoint", kind: :struct}

    # Not supported by Neptune.
    member allocated_storage : ::Int32, "AllocatedStorage",
      xml_read: {name: "AllocatedStorage", kind: :read_i32}

    # Provides the date and time the DB instance was created.
    member instance_create_time : ::Time, "InstanceCreateTime",
      xml_read: {name: "InstanceCreateTime", kind: :read_time}

    # Specifies the daily time range during which automated backups are
    # created if automated backups are enabled, as determined by the
    # `BackupRetentionPeriod`.
    member preferred_backup_window : ::String, "PreferredBackupWindow",
      xml_read: {name: "PreferredBackupWindow", kind: :read_text}

    # Specifies the number of days for which automatic DB snapshots are
    # retained.
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      xml_read: {name: "BackupRetentionPeriod", kind: :read_i32}

    # Provides List of DB security group elements containing only
    # `DBSecurityGroup.Name` and `DBSecurityGroup.Status` subelements.
    member db_security_groups : ::Array(AWS::Neptune::DBSecurityGroupMembership), "DBSecurityGroups",
      xml_read: {name: "DBSecurityGroups", kind: :list, elem: :struct}

    # Provides a list of VPC security group elements that the DB instance
    # belongs to.
    member vpc_security_groups : ::Array(AWS::Neptune::VpcSecurityGroupMembership), "VpcSecurityGroups",
      xml_read: {name: "VpcSecurityGroups", kind: :list, elem: :struct}

    # Provides the list of DB parameter groups applied to this DB instance.
    member db_parameter_groups : ::Array(AWS::Neptune::DBParameterGroupStatus), "DBParameterGroups",
      xml_read: {name: "DBParameterGroups", kind: :list, elem: :struct}

    # Specifies the name of the Availability Zone the DB instance is located
    # in.
    member availability_zone : ::String, "AvailabilityZone",
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # Specifies information on the subnet group associated with the DB
    # instance, including the name, description, and subnets in the subnet
    # group.
    member db_subnet_group : AWS::Neptune::DBSubnetGroup, "DBSubnetGroup",
      xml_read: {name: "DBSubnetGroup", kind: :struct}

    # Specifies the weekly time range during which system maintenance can
    # occur, in Universal Coordinated Time (UTC).
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      xml_read: {name: "PreferredMaintenanceWindow", kind: :read_text}

    # Specifies that changes to the DB instance are pending. This element is
    # only included when changes are pending. Specific changes are
    # identified by subelements.
    member pending_modified_values : AWS::Neptune::PendingModifiedValues, "PendingModifiedValues",
      xml_read: {name: "PendingModifiedValues", kind: :struct}

    # Specifies the latest time to which a database can be restored with
    # point-in-time restore.
    member latest_restorable_time : ::Time, "LatestRestorableTime",
      xml_read: {name: "LatestRestorableTime", kind: :read_time}

    # Specifies if the DB instance is a Multi-AZ deployment.
    member multi_az : ::Bool, "MultiAZ",
      xml_read: {name: "MultiAZ", kind: :read_bool}

    # Indicates the database engine version.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # Indicates that minor version patches are applied automatically.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      xml_read: {name: "AutoMinorVersionUpgrade", kind: :read_bool}

    # Contains the identifier of the source DB instance if this DB instance
    # is a Read Replica.
    member read_replica_source_db_instance_identifier : ::String, "ReadReplicaSourceDBInstanceIdentifier",
      xml_read: {name: "ReadReplicaSourceDBInstanceIdentifier", kind: :read_text}

    # Contains one or more identifiers of the Read Replicas associated with
    # this DB instance.
    member read_replica_db_instance_identifiers : ::Array(::String), "ReadReplicaDBInstanceIdentifiers",
      xml_read: {name: "ReadReplicaDBInstanceIdentifiers", kind: :list, elem: :read_text}

    # Contains one or more identifiers of DB clusters that are Read Replicas
    # of this DB instance.
    member read_replica_db_cluster_identifiers : ::Array(::String), "ReadReplicaDBClusterIdentifiers",
      xml_read: {name: "ReadReplicaDBClusterIdentifiers", kind: :list, elem: :read_text}

    # License model information for this DB instance.
    member license_model : ::String, "LicenseModel",
      xml_read: {name: "LicenseModel", kind: :read_text}

    # Specifies the Provisioned IOPS (I/O operations per second) value.
    member iops : ::Int32, "Iops",
      xml_read: {name: "Iops", kind: :read_i32}

    # *(Not supported by Neptune)*
    member option_group_memberships : ::Array(AWS::Neptune::OptionGroupMembership), "OptionGroupMemberships",
      xml_read: {name: "OptionGroupMemberships", kind: :list, elem: :struct}

    # *(Not supported by Neptune)*
    member character_set_name : ::String, "CharacterSetName",
      xml_read: {name: "CharacterSetName", kind: :read_text}

    # If present, specifies the name of the secondary Availability Zone for
    # a DB instance with multi-AZ support.
    member secondary_availability_zone : ::String, "SecondaryAvailabilityZone",
      xml_read: {name: "SecondaryAvailabilityZone", kind: :read_text}

    # Indicates whether the DB instance is publicly accessible.
    #
    # When the DB instance is publicly accessible and you connect from
    # outside of the DB instance's virtual private cloud (VPC), its Domain
    # Name System (DNS) endpoint resolves to the public IP address. When you
    # connect from within the same VPC as the DB instance, the endpoint
    # resolves to the private IP address. Access to the DB instance is
    # ultimately controlled by the security group it uses. That public
    # access isn't permitted if the security group assigned to the DB
    # cluster doesn't permit it.
    #
    # When the DB instance isn't publicly accessible, it is an internal DB
    # instance with a DNS name that resolves to a private IP address.
    member publicly_accessible : ::Bool, "PubliclyAccessible",
      xml_read: {name: "PubliclyAccessible", kind: :read_bool}

    # The status of a Read Replica. If the instance is not a Read Replica,
    # this is blank.
    member status_infos : ::Array(AWS::Neptune::DBInstanceStatusInfo), "StatusInfos",
      xml_read: {name: "StatusInfos", kind: :list, elem: :struct}

    # Specifies the storage type associated with the DB instance.
    member storage_type : ::String, "StorageType",
      xml_read: {name: "StorageType", kind: :read_text}

    # The ARN from the key store with which the instance is associated for
    # TDE encryption.
    member tde_credential_arn : ::String, "TdeCredentialArn",
      xml_read: {name: "TdeCredentialArn", kind: :read_text}

    # Specifies the port that the DB instance listens on. If the DB instance
    # is part of a DB cluster, this can be a different port than the DB
    # cluster port.
    member db_instance_port : ::Int32, "DbInstancePort",
      xml_read: {name: "DbInstancePort", kind: :read_i32}

    # If the DB instance is a member of a DB cluster, contains the name of
    # the DB cluster that the DB instance is a member of.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      xml_read: {name: "DBClusterIdentifier", kind: :read_text}

    # Not supported: The encryption for DB instances is managed by the DB
    # cluster.
    member storage_encrypted : ::Bool, "StorageEncrypted",
      xml_read: {name: "StorageEncrypted", kind: :read_bool}

    # Not supported: The encryption for DB instances is managed by the DB
    # cluster.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # The Amazon Region-unique, immutable identifier for the DB instance.
    # This identifier is found in Amazon CloudTrail log entries whenever the
    # Amazon KMS key for the DB instance is accessed.
    member dbi_resource_id : ::String, "DbiResourceId",
      xml_read: {name: "DbiResourceId", kind: :read_text}

    # The identifier of the CA certificate for this DB instance.
    member ca_certificate_identifier : ::String, "CACertificateIdentifier",
      xml_read: {name: "CACertificateIdentifier", kind: :read_text}

    # Not supported
    member domain_memberships : ::Array(AWS::Neptune::DomainMembership), "DomainMemberships",
      xml_read: {name: "DomainMemberships", kind: :list, elem: :struct}

    # Specifies whether tags are copied from the DB instance to snapshots of
    # the DB instance.
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      xml_read: {name: "CopyTagsToSnapshot", kind: :read_bool}

    # The interval, in seconds, between points when Enhanced Monitoring
    # metrics are collected for the DB instance.
    member monitoring_interval : ::Int32, "MonitoringInterval",
      xml_read: {name: "MonitoringInterval", kind: :read_i32}

    # The Amazon Resource Name (ARN) of the Amazon CloudWatch Logs log
    # stream that receives the Enhanced Monitoring metrics data for the DB
    # instance.
    member enhanced_monitoring_resource_arn : ::String, "EnhancedMonitoringResourceArn",
      xml_read: {name: "EnhancedMonitoringResourceArn", kind: :read_text}

    # The ARN for the IAM role that permits Neptune to send Enhanced
    # Monitoring metrics to Amazon CloudWatch Logs.
    member monitoring_role_arn : ::String, "MonitoringRoleArn",
      xml_read: {name: "MonitoringRoleArn", kind: :read_text}

    # A value that specifies the order in which a Read Replica is promoted
    # to the primary instance after a failure of the existing primary
    # instance.
    member promotion_tier : ::Int32, "PromotionTier",
      xml_read: {name: "PromotionTier", kind: :read_i32}

    # The Amazon Resource Name (ARN) for the DB instance.
    member db_instance_arn : ::String, "DBInstanceArn",
      xml_read: {name: "DBInstanceArn", kind: :read_text}

    # Not supported.
    member timezone : ::String, "Timezone",
      xml_read: {name: "Timezone", kind: :read_text}

    # True if Amazon Identity and Access Management (IAM) authentication is
    # enabled, and otherwise false.
    member iam_database_authentication_enabled : ::Bool, "IAMDatabaseAuthenticationEnabled",
      xml_read: {name: "IAMDatabaseAuthenticationEnabled", kind: :read_bool}

    # *(Not supported by Neptune)*
    member performance_insights_enabled : ::Bool, "PerformanceInsightsEnabled",
      xml_read: {name: "PerformanceInsightsEnabled", kind: :read_bool}

    # *(Not supported by Neptune)*
    member performance_insights_kms_key_id : ::String, "PerformanceInsightsKMSKeyId",
      xml_read: {name: "PerformanceInsightsKMSKeyId", kind: :read_text}

    # A list of log types that this DB instance is configured to export to
    # CloudWatch Logs.
    member enabled_cloudwatch_logs_exports : ::Array(::String), "EnabledCloudwatchLogsExports",
      xml_read: {name: "EnabledCloudwatchLogsExports", kind: :list, elem: :read_text}

    # Indicates whether or not the DB instance has deletion protection
    # enabled. The instance can't be deleted when deletion protection is
    # enabled. See [Deleting a DB
    # Instance](https://docs.aws.amazon.com/neptune/latest/userguide/manage-console-instances-delete.html).
    member deletion_protection : ::Bool, "DeletionProtection",
      xml_read: {name: "DeletionProtection", kind: :read_bool}

    # The network type of the DB instance. Inherited from the DB cluster.
    #
    # Valid Values: `IPV4`, `DUAL`
    member network_type : ::String, "NetworkType",
      xml_read: {name: "NetworkType", kind: :read_text}

    define_shape_methods
  end

  # User already has a DB instance with the given identifier.
  class DBInstanceAlreadyExistsFault < ServiceError
    query_error
  end

  class DBInstanceMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords` .
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of DBInstance instances.
    member db_instances : ::Array(AWS::Neptune::DBInstance), "DBInstances",
      xml_read: {name: "DBInstances", kind: :list, elem: :struct}

    define_shape_methods
  end

  # *DBInstanceIdentifier* does not refer to an existing DB instance.
  class DBInstanceNotFoundFault < ServiceError
    query_error
  end

  # Provides a list of status information for a DB instance.
  class DBInstanceStatusInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # This value is currently "read replication."
    member status_type : ::String, "StatusType",
      xml_read: {name: "StatusType", kind: :read_text}

    # Boolean value that is true if the instance is operating normally, or
    # false if the instance is in an error state.
    member normal : ::Bool, "Normal",
      xml_read: {name: "Normal", kind: :read_bool}

    # Status of the DB instance. For a StatusType of read replica, the
    # values can be replicating, error, stopped, or terminated.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # Details of the error if there is an error for the instance. If the
    # instance is not in an error state, this value is blank.
    member message : ::String, "Message",
      xml_read: {name: "Message", kind: :read_text}

    define_shape_methods
  end

  # Contains the details of an Amazon Neptune DB parameter group.
  #
  # This data type is used as a response element in the
  # DescribeDBParameterGroups action.
  class DBParameterGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides the name of the DB parameter group.
    member db_parameter_group_name : ::String, "DBParameterGroupName",
      xml_read: {name: "DBParameterGroupName", kind: :read_text}

    # Provides the name of the DB parameter group family that this DB
    # parameter group is compatible with.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily",
      xml_read: {name: "DBParameterGroupFamily", kind: :read_text}

    # Provides the customer-specified description for this DB parameter
    # group.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The Amazon Resource Name (ARN) for the DB parameter group.
    member db_parameter_group_arn : ::String, "DBParameterGroupArn",
      xml_read: {name: "DBParameterGroupArn", kind: :read_text}

    define_shape_methods
  end

  # A DB parameter group with the same name exists.
  class DBParameterGroupAlreadyExistsFault < ServiceError
    query_error
  end

  class DBParameterGroupDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of Parameter values.
    member parameters : ::Array(AWS::Neptune::Parameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class DBParameterGroupNameMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides the name of the DB parameter group.
    member db_parameter_group_name : ::String, "DBParameterGroupName",
      xml_read: {name: "DBParameterGroupName", kind: :read_text}

    define_shape_methods
  end

  # *DBParameterGroupName* does not refer to an existing DB parameter group.
  class DBParameterGroupNotFoundFault < ServiceError
    query_error
  end

  # Request would result in user exceeding the allowed number of DB
  # parameter groups.
  class DBParameterGroupQuotaExceededFault < ServiceError
    query_error
  end

  # The status of the DB parameter group.
  #
  # This data type is used as a response element in the following actions:
  #
  # - CreateDBInstance
  # - DeleteDBInstance
  # - ModifyDBInstance
  # - RebootDBInstance
  class DBParameterGroupStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the DB parameter group.
    member db_parameter_group_name : ::String, "DBParameterGroupName",
      xml_read: {name: "DBParameterGroupName", kind: :read_text}

    # The status of parameter updates.
    member parameter_apply_status : ::String, "ParameterApplyStatus",
      xml_read: {name: "ParameterApplyStatus", kind: :read_text}

    define_shape_methods
  end

  class DBParameterGroupsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of DBParameterGroup instances.
    member db_parameter_groups : ::Array(AWS::Neptune::DBParameterGroup), "DBParameterGroups",
      xml_read: {name: "DBParameterGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Specifies membership in a designated DB security group.
  class DBSecurityGroupMembership
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the DB security group.
    member db_security_group_name : ::String, "DBSecurityGroupName",
      xml_read: {name: "DBSecurityGroupName", kind: :read_text}

    # The status of the DB security group.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end

  # *DBSecurityGroupName* does not refer to an existing DB security group.
  class DBSecurityGroupNotFoundFault < ServiceError
    query_error
  end

  # *DBSnapshotIdentifier* is already used by an existing snapshot.
  class DBSnapshotAlreadyExistsFault < ServiceError
    query_error
  end

  # *DBSnapshotIdentifier* does not refer to an existing DB snapshot.
  class DBSnapshotNotFoundFault < ServiceError
    query_error
  end

  # Contains the details of an Amazon Neptune DB subnet group.
  #
  # This data type is used as a response element in the
  # DescribeDBSubnetGroups action.
  class DBSubnetGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the DB subnet group.
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      xml_read: {name: "DBSubnetGroupName", kind: :read_text}

    # Provides the description of the DB subnet group.
    member db_subnet_group_description : ::String, "DBSubnetGroupDescription",
      xml_read: {name: "DBSubnetGroupDescription", kind: :read_text}

    # Provides the VpcId of the DB subnet group.
    member vpc_id : ::String, "VpcId",
      xml_read: {name: "VpcId", kind: :read_text}

    # Provides the status of the DB subnet group.
    member subnet_group_status : ::String, "SubnetGroupStatus",
      xml_read: {name: "SubnetGroupStatus", kind: :read_text}

    # Contains a list of Subnet elements.
    member subnets : ::Array(AWS::Neptune::Subnet), "Subnets",
      xml_read: {name: "Subnets", kind: :list, elem: :struct}

    # The Amazon Resource Name (ARN) for the DB subnet group.
    member db_subnet_group_arn : ::String, "DBSubnetGroupArn",
      xml_read: {name: "DBSubnetGroupArn", kind: :read_text}

    # The network types supported by the DB subnet group.
    #
    # Valid network types include `IPV4` and `DUAL`. A DB subnet group
    # supports `DUAL` if all subnets in the group have both IPv4 and IPv6
    # CIDRs.
    member supported_network_types : ::Array(::String), "SupportedNetworkTypes",
      xml_read: {name: "SupportedNetworkTypes", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # *DBSubnetGroupName* is already used by an existing DB subnet group.
  class DBSubnetGroupAlreadyExistsFault < ServiceError
    query_error
  end

  # Subnets in the DB subnet group should cover at least two Availability
  # Zones unless there is only one Availability Zone.
  class DBSubnetGroupDoesNotCoverEnoughAZs < ServiceError
    query_error
  end

  class DBSubnetGroupMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of DBSubnetGroup instances.
    member db_subnet_groups : ::Array(AWS::Neptune::DBSubnetGroup), "DBSubnetGroups",
      xml_read: {name: "DBSubnetGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # *DBSubnetGroupName* does not refer to an existing DB subnet group.
  class DBSubnetGroupNotFoundFault < ServiceError
    query_error
  end

  # Request would result in user exceeding the allowed number of DB subnet
  # groups.
  class DBSubnetGroupQuotaExceededFault < ServiceError
    query_error
  end

  # Request would result in user exceeding the allowed number of subnets in
  # a DB subnet groups.
  class DBSubnetQuotaExceededFault < ServiceError
    query_error
  end

  # The DB upgrade failed because a resource the DB depends on could not be
  # modified.
  class DBUpgradeDependencyFailureFault < ServiceError
    query_error
  end

  class DeleteDBClusterEndpointMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier associated with the custom endpoint. This parameter is
    # stored as a lowercase string.
    member db_cluster_endpoint_identifier : ::String, "DBClusterEndpointIdentifier", required: true,
      query: {key: "DBClusterEndpointIdentifier", kind: :scalar}

    define_shape_methods
  end

  # This data type represents the information you need to connect to an
  # Amazon Neptune DB cluster. This data type is used as a response element
  # in the following actions:
  #
  # - `CreateDBClusterEndpoint`
  # - `DescribeDBClusterEndpoints`
  # - `ModifyDBClusterEndpoint`
  # - `DeleteDBClusterEndpoint`
  #
  # For the data structure that represents Amazon RDS DB instance endpoints,
  # see `Endpoint`.
  class DeleteDBClusterEndpointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier associated with the endpoint. This parameter is stored
    # as a lowercase string.
    member db_cluster_endpoint_identifier : ::String, "DBClusterEndpointIdentifier",
      xml_read: {name: "DBClusterEndpointIdentifier", kind: :read_text}

    # The DB cluster identifier of the DB cluster associated with the
    # endpoint. This parameter is stored as a lowercase string.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      xml_read: {name: "DBClusterIdentifier", kind: :read_text}

    # A unique system-generated identifier for an endpoint. It remains the
    # same for the whole life of the endpoint.
    member db_cluster_endpoint_resource_identifier : ::String, "DBClusterEndpointResourceIdentifier",
      xml_read: {name: "DBClusterEndpointResourceIdentifier", kind: :read_text}

    # The DNS address of the endpoint.
    member endpoint : ::String, "Endpoint",
      xml_read: {name: "Endpoint", kind: :read_text}

    # The current status of the endpoint. One of: `creating`, `available`,
    # `deleting`, `inactive`, `modifying`. The `inactive` state applies to
    # an endpoint that cannot be used for a certain kind of cluster, such as
    # a `writer` endpoint for a read-only secondary cluster in a global
    # database.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The type of the endpoint. One of: `READER`, `WRITER`, `CUSTOM`.
    member endpoint_type : ::String, "EndpointType",
      xml_read: {name: "EndpointType", kind: :read_text}

    # The type associated with a custom endpoint. One of: `READER`,
    # `WRITER`, `ANY`.
    member custom_endpoint_type : ::String, "CustomEndpointType",
      xml_read: {name: "CustomEndpointType", kind: :read_text}

    # List of DB instance identifiers that are part of the custom endpoint
    # group.
    member static_members : ::Array(::String), "StaticMembers",
      xml_read: {name: "StaticMembers", kind: :list, elem: :read_text}

    # List of DB instance identifiers that aren't part of the custom
    # endpoint group. All other eligible instances are reachable through the
    # custom endpoint. Only relevant if the list of static members is empty.
    member excluded_members : ::Array(::String), "ExcludedMembers",
      xml_read: {name: "ExcludedMembers", kind: :list, elem: :read_text}

    # The Amazon Resource Name (ARN) for the endpoint.
    member db_cluster_endpoint_arn : ::String, "DBClusterEndpointArn",
      xml_read: {name: "DBClusterEndpointArn", kind: :read_text}

    define_shape_methods
  end

  class DeleteDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The DB cluster identifier for the DB cluster to be deleted. This
    # parameter isn't case-sensitive.
    #
    # Constraints:
    #
    # - Must match an existing DBClusterIdentifier.
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # Determines whether a final DB cluster snapshot is created before the
    # DB cluster is deleted. If `true` is specified, no DB cluster snapshot
    # is created. If `false` is specified, a DB cluster snapshot is created
    # before the DB cluster is deleted.
    #
    # **Note:**
    #
    # You must specify a `FinalDBSnapshotIdentifier` parameter if
    # `SkipFinalSnapshot` is `false`.
    #
    # Default: `false`
    member skip_final_snapshot : ::Bool, "SkipFinalSnapshot",
      query: {key: "SkipFinalSnapshot", kind: :scalar}

    # The DB cluster snapshot identifier of the new DB cluster snapshot
    # created when `SkipFinalSnapshot` is set to `false`.
    #
    # **Note:**
    #
    # Specifying this parameter and also setting the `SkipFinalSnapshot`
    # parameter to true results in an error.
    #
    # Constraints:
    #
    # - Must be 1 to 255 letters, numbers, or hyphens.
    # - First character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    member final_db_snapshot_identifier : ::String, "FinalDBSnapshotIdentifier",
      query: {key: "FinalDBSnapshotIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DeleteDBClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the DB cluster parameter group.
    #
    # Constraints:
    #
    # - Must be the name of an existing DB cluster parameter group.
    # - You can't delete a default DB cluster parameter group.
    # - Cannot be associated with any DB clusters.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName", required: true,
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    define_shape_methods
  end

  class DeleteDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::Neptune::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  class DeleteDBClusterSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the DB cluster snapshot to delete.
    #
    # Constraints: Must be the name of an existing DB cluster snapshot in
    # the `available` state.
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier", required: true,
      query: {key: "DBClusterSnapshotIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DeleteDBClusterSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_snapshot : AWS::Neptune::DBClusterSnapshot, "DBClusterSnapshot",
      xml_read: {name: "DBClusterSnapshot", kind: :struct}

    define_shape_methods
  end

  class DeleteDBInstanceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The DB instance identifier for the DB instance to be deleted. This
    # parameter isn't case-sensitive.
    #
    # Constraints:
    #
    # - Must match the name of an existing DB instance.
    member db_instance_identifier : ::String, "DBInstanceIdentifier", required: true,
      query: {key: "DBInstanceIdentifier", kind: :scalar}

    # Determines whether a final DB snapshot is created before the DB
    # instance is deleted. If `true` is specified, no DBSnapshot is created.
    # If `false` is specified, a DB snapshot is created before the DB
    # instance is deleted.
    #
    # Note that when a DB instance is in a failure state and has a status of
    # 'failed', 'incompatible-restore', or 'incompatible-network', it can
    # only be deleted when the SkipFinalSnapshot parameter is set to "true".
    #
    # Specify `true` when deleting a Read Replica.
    #
    # **Note:**
    #
    # The FinalDBSnapshotIdentifier parameter must be specified if
    # SkipFinalSnapshot is `false`.
    #
    # Default: `false`
    member skip_final_snapshot : ::Bool, "SkipFinalSnapshot",
      query: {key: "SkipFinalSnapshot", kind: :scalar}

    # The DBSnapshotIdentifier of the new DBSnapshot created when
    # SkipFinalSnapshot is set to `false`.
    #
    # **Note:**
    #
    # Specifying this parameter and also setting the SkipFinalSnapshot
    # parameter to true results in an error.
    #
    # Constraints:
    #
    # - Must be 1 to 255 letters or numbers.
    # - First character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    # - Cannot be specified when deleting a Read Replica.
    member final_db_snapshot_identifier : ::String, "FinalDBSnapshotIdentifier",
      query: {key: "FinalDBSnapshotIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DeleteDBInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_instance : AWS::Neptune::DBInstance, "DBInstance",
      xml_read: {name: "DBInstance", kind: :struct}

    define_shape_methods
  end

  class DeleteDBParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the DB parameter group.
    #
    # Constraints:
    #
    # - Must be the name of an existing DB parameter group
    # - You can't delete a default DB parameter group
    # - Cannot be associated with any DB instances
    member db_parameter_group_name : ::String, "DBParameterGroupName", required: true,
      query: {key: "DBParameterGroupName", kind: :scalar}

    define_shape_methods
  end

  class DeleteDBSubnetGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the database subnet group to delete.
    #
    # **Note:**
    #
    # You can't delete the default subnet group.
    #
    # Constraints:
    #
    # Constraints: Must match the name of an existing DBSubnetGroup. Must
    # not be default.
    #
    # Example: `mySubnetgroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName", required: true,
      query: {key: "DBSubnetGroupName", kind: :scalar}

    define_shape_methods
  end

  class DeleteEventSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the event notification subscription you want to delete.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    define_shape_methods
  end

  class DeleteEventSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member event_subscription : AWS::Neptune::EventSubscription, "EventSubscription",
      xml_read: {name: "EventSubscription", kind: :struct}

    define_shape_methods
  end

  class DeleteGlobalClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The cluster identifier of the global database cluster being deleted.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier", required: true,
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DeleteGlobalClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_cluster : AWS::Neptune::GlobalCluster, "GlobalCluster",
      xml_read: {name: "GlobalCluster", kind: :struct}

    define_shape_methods
  end

  class DescribeDBClusterEndpointsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The DB cluster identifier of the DB cluster associated with the
    # endpoint. This parameter is stored as a lowercase string.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # The identifier of the endpoint to describe. This parameter is stored
    # as a lowercase string.
    member db_cluster_endpoint_identifier : ::String, "DBClusterEndpointIdentifier",
      query: {key: "DBClusterEndpointIdentifier", kind: :scalar}

    # A set of name-value pairs that define which endpoints to include in
    # the output. The filters are specified as name-value pairs, in the
    # format `Name=endpoint_type,Values=endpoint_type1,endpoint_type2,...`.
    # `Name` can be one of: `db-cluster-endpoint-type`,
    # `db-cluster-endpoint-custom-type`, `db-cluster-endpoint-id`,
    # `db-cluster-endpoint-status`. `Values` for the
    # `db-cluster-endpoint-type` filter can be one or more of: `reader`,
    # `writer`, `custom`. `Values` for the `db-cluster-endpoint-custom-type`
    # filter can be one or more of: `reader`, `any`. `Values` for the
    # `db-cluster-endpoint-status` filter can be one or more of:
    # `available`, `creating`, `deleting`, `inactive`, `modifying`.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so you can retrieve
    # the remaining results.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeDBClusterEndpoints` request. If this parameter is specified,
    # the response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeDBClusterParameterGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of a specific DB cluster parameter group to return details
    # for.
    #
    # Constraints:
    #
    # - If supplied, must match the name of an existing
    #   DBClusterParameterGroup.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeDBClusterParameterGroups` request. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeDBClusterParametersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of a specific DB cluster parameter group to return parameter
    # details for.
    #
    # Constraints:
    #
    # - If supplied, must match the name of an existing
    #   DBClusterParameterGroup.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName", required: true,
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # A value that indicates to return only parameters for a specific
    # source. Parameter sources can be `engine`, `service`, or `customer`.
    member source : ::String, "Source",
      query: {key: "Source", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeDBClusterParameters` request. If this parameter is specified,
    # the response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeDBClusterSnapshotAttributesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier for the DB cluster snapshot to describe the attributes
    # for.
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier", required: true,
      query: {key: "DBClusterSnapshotIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DescribeDBClusterSnapshotAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_snapshot_attributes_result : AWS::Neptune::DBClusterSnapshotAttributesResult, "DBClusterSnapshotAttributesResult",
      xml_read: {name: "DBClusterSnapshotAttributesResult", kind: :struct}

    define_shape_methods
  end

  class DescribeDBClusterSnapshotsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the DB cluster to retrieve the list of DB cluster snapshots
    # for. This parameter can't be used in conjunction with the
    # `DBClusterSnapshotIdentifier` parameter. This parameter is not
    # case-sensitive.
    #
    # Constraints:
    #
    # - If supplied, must match the identifier of an existing DBCluster.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # A specific DB cluster snapshot identifier to describe. This parameter
    # can't be used in conjunction with the `DBClusterIdentifier` parameter.
    # This value is stored as a lowercase string.
    #
    # Constraints:
    #
    # - If supplied, must match the identifier of an existing
    #   DBClusterSnapshot.
    # - If this identifier is for an automated snapshot, the `SnapshotType`
    #   parameter must also be specified.
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier",
      query: {key: "DBClusterSnapshotIdentifier", kind: :scalar}

    # The type of DB cluster snapshots to be returned. You can specify one
    # of the following values:
    #
    # - `automated` - Return all DB cluster snapshots that have been
    #   automatically taken by Amazon Neptune for my Amazon account.
    # - `manual` - Return all DB cluster snapshots that have been taken by
    #   my Amazon account.
    # - `shared` - Return all manual DB cluster snapshots that have been
    #   shared to my Amazon account.
    # - `public` - Return all DB cluster snapshots that have been marked as
    #   public.
    #
    # If you don't specify a `SnapshotType` value, then both automated and
    # manual DB cluster snapshots are returned. You can include shared DB
    # cluster snapshots with these results by setting the `IncludeShared`
    # parameter to `true`. You can include public DB cluster snapshots with
    # these results by setting the `IncludePublic` parameter to `true`.
    #
    # The `IncludeShared` and `IncludePublic` parameters don't apply for
    # `SnapshotType` values of `manual` or `automated`. The `IncludePublic`
    # parameter doesn't apply when `SnapshotType` is set to `shared`. The
    # `IncludeShared` parameter doesn't apply when `SnapshotType` is set to
    # `public`.
    member snapshot_type : ::String, "SnapshotType",
      query: {key: "SnapshotType", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeDBClusterSnapshots` request. If this parameter is specified,
    # the response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # True to include shared manual DB cluster snapshots from other Amazon
    # accounts that this Amazon account has been given permission to copy or
    # restore, and otherwise false. The default is `false`.
    #
    # You can give an Amazon account permission to restore a manual DB
    # cluster snapshot from another Amazon account by the
    # ModifyDBClusterSnapshotAttribute API action.
    member include_shared : ::Bool, "IncludeShared",
      query: {key: "IncludeShared", kind: :scalar}

    # True to include manual DB cluster snapshots that are public and can be
    # copied or restored by any Amazon account, and otherwise false. The
    # default is `false`. The default is false.
    #
    # You can share a manual DB cluster snapshot as public by using the
    # ModifyDBClusterSnapshotAttribute API action.
    member include_public : ::Bool, "IncludePublic",
      query: {key: "IncludePublic", kind: :scalar}

    define_shape_methods
  end

  class DescribeDBClustersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The user-supplied DB cluster identifier. If this parameter is
    # specified, information from only the specific DB cluster is returned.
    # This parameter isn't case-sensitive.
    #
    # Constraints:
    #
    # - If supplied, must match an existing DBClusterIdentifier.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # A filter that specifies one or more DB clusters to describe.
    #
    # Supported filters:
    #
    # - `db-cluster-id` - Accepts DB cluster identifiers and DB cluster
    #   Amazon Resource Names (ARNs). The results list will only include
    #   information about the DB clusters identified by these ARNs.
    # - `engine` - Accepts an engine name (such as `neptune`), and restricts
    #   the results list to DB clusters created by that engine.
    #
    # For example, to invoke this API from the Amazon CLI and filter so that
    # only Neptune DB clusters are returned, you could use the following
    # command:
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous DescribeDBClusters
    # request. If this parameter is specified, the response includes only
    # records beyond the marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeDBEngineVersionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The database engine to return.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # The database engine version to return.
    #
    # Example: `5.1.49`
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The name of a specific DB parameter group family to return details
    # for.
    #
    # Constraints:
    #
    # - If supplied, must match an existing DBParameterGroupFamily.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily",
      query: {key: "DBParameterGroupFamily", kind: :scalar}

    # Not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more than
    # the `MaxRecords` value is available, a pagination token called a
    # marker is included in the response so that the following results can
    # be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Indicates that only the default version of the specified engine or
    # engine and major version combination is returned.
    member default_only : ::Bool, "DefaultOnly",
      query: {key: "DefaultOnly", kind: :scalar}

    # If this parameter is specified and the requested engine supports the
    # `CharacterSetName` parameter for `CreateDBInstance`, the response
    # includes a list of supported character sets for each engine version.
    member list_supported_character_sets : ::Bool, "ListSupportedCharacterSets",
      query: {key: "ListSupportedCharacterSets", kind: :scalar}

    # If this parameter is specified and the requested engine supports the
    # `TimeZone` parameter for `CreateDBInstance`, the response includes a
    # list of supported time zones for each engine version.
    member list_supported_timezones : ::Bool, "ListSupportedTimezones",
      query: {key: "ListSupportedTimezones", kind: :scalar}

    define_shape_methods
  end

  class DescribeDBInstancesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The user-supplied instance identifier. If this parameter is specified,
    # information from only the specific DB instance is returned. This
    # parameter isn't case-sensitive.
    #
    # Constraints:
    #
    # - If supplied, must match the identifier of an existing DBInstance.
    member db_instance_identifier : ::String, "DBInstanceIdentifier",
      query: {key: "DBInstanceIdentifier", kind: :scalar}

    # A filter that specifies one or more DB instances to describe.
    #
    # Supported filters:
    #
    # - `db-cluster-id` - Accepts DB cluster identifiers and DB cluster
    #   Amazon Resource Names (ARNs). The results list will only include
    #   information about the DB instances associated with the DB clusters
    #   identified by these ARNs.
    # - `engine` - Accepts an engine name (such as `neptune`), and restricts
    #   the results list to DB instances created by that engine.
    #
    # For example, to invoke this API from the Amazon CLI and filter so that
    # only Neptune DB instances are returned, you could use the following
    # command:
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeDBInstances` request. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeDBParameterGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of a specific DB parameter group to return details for.
    #
    # Constraints:
    #
    # - If supplied, must match the name of an existing
    #   DBClusterParameterGroup.
    member db_parameter_group_name : ::String, "DBParameterGroupName",
      query: {key: "DBParameterGroupName", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeDBParameterGroups` request. If this parameter is specified,
    # the response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeDBParametersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of a specific DB parameter group to return details for.
    #
    # Constraints:
    #
    # - If supplied, must match the name of an existing DBParameterGroup.
    member db_parameter_group_name : ::String, "DBParameterGroupName", required: true,
      query: {key: "DBParameterGroupName", kind: :scalar}

    # The parameter types to return.
    #
    # Default: All parameter types returned
    #
    # Valid Values: `user | system | engine-default`
    member source : ::String, "Source",
      query: {key: "Source", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeDBParameters` request. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeDBSubnetGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the DB subnet group to return details for.
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # DescribeDBSubnetGroups request. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeEngineDefaultClusterParametersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the DB cluster parameter group family to return engine
    # parameter information for.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily", required: true,
      query: {key: "DBParameterGroupFamily", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeEngineDefaultClusterParameters` request. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeEngineDefaultClusterParametersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member engine_defaults : AWS::Neptune::EngineDefaults, "EngineDefaults",
      xml_read: {name: "EngineDefaults", kind: :struct}

    define_shape_methods
  end

  class DescribeEngineDefaultParametersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the DB parameter group family.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily", required: true,
      query: {key: "DBParameterGroupFamily", kind: :scalar}

    # Not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeEngineDefaultParameters` request. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeEngineDefaultParametersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member engine_defaults : AWS::Neptune::EngineDefaults, "EngineDefaults",
      xml_read: {name: "EngineDefaults", kind: :struct}

    define_shape_methods
  end

  class DescribeEventCategoriesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The type of source that is generating the events.
    #
    # Valid values: db-instance | db-parameter-group | db-security-group |
    # db-snapshot
    member source_type : ::String, "SourceType",
      query: {key: "SourceType", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    define_shape_methods
  end

  class DescribeEventSubscriptionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the event notification subscription you want to describe.
    member subscription_name : ::String, "SubscriptionName",
      query: {key: "SubscriptionName", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # DescribeOrderableDBInstanceOptions request. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords` .
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeEventsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of the event source for which events are returned. If
    # not specified, then all sources are included in the response.
    #
    # Constraints:
    #
    # - If SourceIdentifier is supplied, SourceType must also be provided.
    # - If the source type is `DBInstance`, then a `DBInstanceIdentifier`
    #   must be supplied.
    # - If the source type is `DBSecurityGroup`, a `DBSecurityGroupName`
    #   must be supplied.
    # - If the source type is `DBParameterGroup`, a `DBParameterGroupName`
    #   must be supplied.
    # - If the source type is `DBSnapshot`, a `DBSnapshotIdentifier` must be
    #   supplied.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    member source_identifier : ::String, "SourceIdentifier",
      query: {key: "SourceIdentifier", kind: :scalar}

    # The event source to retrieve events for. If no value is specified, all
    # events are returned.
    member source_type : (AWS::Neptune::SourceType | ::String), "SourceType",
      query: {key: "SourceType", kind: :scalar}

    # The beginning of the time interval to retrieve events for, specified
    # in ISO 8601 format. For more information about ISO 8601, go to the
    # [ISO8601 Wikipedia page.](http://en.wikipedia.org/wiki/ISO_8601)
    #
    # Example: 2009-07-08T18:00Z
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # The end of the time interval for which to retrieve events, specified
    # in ISO 8601 format. For more information about ISO 8601, go to the
    # [ISO8601 Wikipedia page.](http://en.wikipedia.org/wiki/ISO_8601)
    #
    # Example: 2009-07-08T18:00Z
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    # The number of minutes to retrieve events for.
    #
    # Default: 60
    member duration : ::Int32, "Duration",
      query: {key: "Duration", kind: :scalar}

    # A list of event categories that trigger notifications for a event
    # notification subscription.
    member event_categories : ::Array(::String), "EventCategories",
      query: {key: "EventCategories", kind: :list, member_name: "EventCategory"}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous DescribeEvents
    # request. If this parameter is specified, the response includes only
    # records beyond the marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeGlobalClustersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The user-supplied DB cluster identifier. If this parameter is
    # specified, only information about the specified DB cluster is
    # returned. This parameter is not case-sensitive.
    #
    # Constraints: If supplied, must match an existing DB cluster
    # identifier.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier",
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # marker token is included in the response that you can use to retrieve
    # the remaining results.
    #
    # Default: `100`
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # (*Optional*) A pagination token returned by a previous call to
    # `DescribeGlobalClusters`. If this parameter is specified, the response
    # will only include records beyond the marker, up to the number
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeOrderableDBInstanceOptionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the engine to retrieve DB instance options for.
    member engine : ::String, "Engine", required: true,
      query: {key: "Engine", kind: :scalar}

    # The engine version filter value. Specify this parameter to show only
    # the available offerings matching the specified engine version.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The DB instance class filter value. Specify this parameter to show
    # only the available offerings matching the specified DB instance class.
    member db_instance_class : ::String, "DBInstanceClass",
      query: {key: "DBInstanceClass", kind: :scalar}

    # The license model filter value. Specify this parameter to show only
    # the available offerings matching the specified license model.
    member license_model : ::String, "LicenseModel",
      query: {key: "LicenseModel", kind: :scalar}

    # The VPC filter value. Specify this parameter to show only the
    # available VPC or non-VPC offerings.
    member vpc : ::Bool, "Vpc",
      query: {key: "Vpc", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # DescribeOrderableDBInstanceOptions request. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords` .
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribePendingMaintenanceActionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ARN of a resource to return pending maintenance actions for.
    member resource_identifier : ::String, "ResourceIdentifier",
      query: {key: "ResourceIdentifier", kind: :scalar}

    # A filter that specifies one or more resources to return pending
    # maintenance actions for.
    #
    # Supported filters:
    #
    # - `db-cluster-id` - Accepts DB cluster identifiers and DB cluster
    #   Amazon Resource Names (ARNs). The results list will only include
    #   pending maintenance actions for the DB clusters identified by these
    #   ARNs.
    # - `db-instance-id` - Accepts DB instance identifiers and DB instance
    #   ARNs. The results list will only include pending maintenance actions
    #   for the DB instances identified by these ARNs.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # An optional pagination token provided by a previous
    # `DescribePendingMaintenanceActions` request. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # a number of records specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  class DescribeServerlessV2PlatformVersionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A specific platform version to return details for.
    #
    # Example: `3`
    member serverless_v2_platform_version : ::String, "ServerlessV2PlatformVersion",
      query: {key: "ServerlessV2PlatformVersion", kind: :scalar}

    # The database engine to return platform version details for.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # This parameter isn't currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # Specifies whether to return only the default platform versions for
    # each engine. The default platform version is the version used for new
    # DB clusters.
    member default_only : ::Bool, "DefaultOnly",
      query: {key: "DefaultOnly", kind: :scalar}

    # Specifies whether to also include platform versions which are no
    # longer in use.
    member include_all : ::Bool, "IncludeAll",
      query: {key: "IncludeAll", kind: :scalar}

    # The maximum number of records to include in the response. If more than
    # the `MaxRecords` value is available, a pagination token called a
    # marker is included in the response so you can retrieve the remaining
    # results.
    #
    # Default: 20
    #
    # Constraints: Minimum 1, maximum 200.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class DescribeValidDBInstanceModificationsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The customer identifier or the ARN of your DB instance.
    member db_instance_identifier : ::String, "DBInstanceIdentifier", required: true,
      query: {key: "DBInstanceIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DescribeValidDBInstanceModificationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member valid_db_instance_modifications_message : AWS::Neptune::ValidDBInstanceModificationsMessage, "ValidDBInstanceModificationsMessage",
      xml_read: {name: "ValidDBInstanceModificationsMessage", kind: :struct}

    define_shape_methods
  end

  # An Active Directory Domain membership record associated with a DB
  # instance.
  class DomainMembership
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of the Active Directory Domain.
    member domain : ::String, "Domain",
      xml_read: {name: "Domain", kind: :read_text}

    # The status of the DB instance's Active Directory Domain membership,
    # such as joined, pending-join, failed etc).
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The fully qualified domain name of the Active Directory Domain.
    member fqdn : ::String, "FQDN",
      xml_read: {name: "FQDN", kind: :read_text}

    # The name of the IAM role to be used when making API calls to the
    # Directory Service.
    member iam_role_name : ::String, "IAMRoleName",
      xml_read: {name: "IAMRoleName", kind: :read_text}

    define_shape_methods
  end

  # *Domain* does not refer to an existing Active Directory Domain.
  class DomainNotFoundFault < ServiceError
    query_error
  end

  # A range of double values.
  class DoubleRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The minimum value in the range.
    member from : ::Float64, "From",
      xml_read: {name: "From", kind: :read_f64}

    # The maximum value in the range.
    member to : ::Float64, "To",
      xml_read: {name: "To", kind: :read_f64}

    define_shape_methods
  end

  # Specifies a connection endpoint.
  #
  # For the data structure that represents Amazon Neptune DB cluster
  # endpoints, see `DBClusterEndpoint`.
  class Endpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the DNS address of the DB instance.
    member address : ::String, "Address",
      xml_read: {name: "Address", kind: :read_text}

    # Specifies the port that the database engine is listening on.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    # Specifies the ID that Amazon Route 53 assigns when you create a hosted
    # zone.
    member hosted_zone_id : ::String, "HostedZoneId",
      xml_read: {name: "HostedZoneId", kind: :read_text}

    define_shape_methods
  end

  # Contains the result of a successful invocation of the
  # DescribeEngineDefaultParameters action.
  class EngineDefaults
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the name of the DB parameter group family that the engine
    # default parameters apply to.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily",
      xml_read: {name: "DBParameterGroupFamily", kind: :read_text}

    # An optional pagination token provided by a previous EngineDefaults
    # request. If this parameter is specified, the response includes only
    # records beyond the marker, up to the value specified by `MaxRecords` .
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Contains a list of engine default parameters.
    member parameters : ::Array(AWS::Neptune::Parameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # This data type is used as a response element in the DescribeEvents
  # action.
  class Event
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides the identifier for the source of the event.
    member source_identifier : ::String, "SourceIdentifier",
      xml_read: {name: "SourceIdentifier", kind: :read_text}

    # Specifies the source type for this event.
    member source_type : (AWS::Neptune::SourceType | ::String), "SourceType",
      xml_read: {name: "SourceType", kind: :enum}

    # Provides the text of this event.
    member message : ::String, "Message",
      xml_read: {name: "Message", kind: :read_text}

    # Specifies the category for the event.
    member event_categories : ::Array(::String), "EventCategories",
      xml_read: {name: "EventCategories", kind: :list, elem: :read_text}

    # Specifies the date and time of the event.
    member date : ::Time, "Date",
      xml_read: {name: "Date", kind: :read_time}

    # The Amazon Resource Name (ARN) for the event.
    member source_arn : ::String, "SourceArn",
      xml_read: {name: "SourceArn", kind: :read_text}

    define_shape_methods
  end

  # Contains the results of a successful invocation of the
  # DescribeEventCategories action.
  class EventCategoriesMap
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The source type that the returned categories belong to
    member source_type : ::String, "SourceType",
      xml_read: {name: "SourceType", kind: :read_text}

    # The event categories for the specified source type
    member event_categories : ::Array(::String), "EventCategories",
      xml_read: {name: "EventCategories", kind: :list, elem: :read_text}

    define_shape_methods
  end

  class EventCategoriesMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of EventCategoriesMap data types.
    member event_categories_map_list : ::Array(AWS::Neptune::EventCategoriesMap), "EventCategoriesMapList",
      xml_read: {name: "EventCategoriesMapList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the results of a successful invocation of the
  # DescribeEventSubscriptions action.
  class EventSubscription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon customer account associated with the event notification
    # subscription.
    member customer_aws_id : ::String, "CustomerAwsId",
      xml_read: {name: "CustomerAwsId", kind: :read_text}

    # The event notification subscription Id.
    member cust_subscription_id : ::String, "CustSubscriptionId",
      xml_read: {name: "CustSubscriptionId", kind: :read_text}

    # The topic ARN of the event notification subscription.
    member sns_topic_arn : ::String, "SnsTopicArn",
      xml_read: {name: "SnsTopicArn", kind: :read_text}

    # The status of the event notification subscription.
    #
    # Constraints:
    #
    # Can be one of the following: creating | modifying | deleting | active
    # | no-permission | topic-not-exist
    #
    # The status "no-permission" indicates that Neptune no longer has
    # permission to post to the SNS topic. The status "topic-not-exist"
    # indicates that the topic was deleted after the subscription was
    # created.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The time the event notification subscription was created.
    member subscription_creation_time : ::String, "SubscriptionCreationTime",
      xml_read: {name: "SubscriptionCreationTime", kind: :read_text}

    # The source type for the event notification subscription.
    member source_type : ::String, "SourceType",
      xml_read: {name: "SourceType", kind: :read_text}

    # A list of source IDs for the event notification subscription.
    member source_ids_list : ::Array(::String), "SourceIdsList",
      xml_read: {name: "SourceIdsList", kind: :list, elem: :read_text}

    # A list of event categories for the event notification subscription.
    member event_categories_list : ::Array(::String), "EventCategoriesList",
      xml_read: {name: "EventCategoriesList", kind: :list, elem: :read_text}

    # A Boolean value indicating if the subscription is enabled. True
    # indicates the subscription is enabled.
    member enabled : ::Bool, "Enabled",
      xml_read: {name: "Enabled", kind: :read_bool}

    # The Amazon Resource Name (ARN) for the event subscription.
    member event_subscription_arn : ::String, "EventSubscriptionArn",
      xml_read: {name: "EventSubscriptionArn", kind: :read_text}

    define_shape_methods
  end

  # You have exceeded the number of events you can subscribe to.
  class EventSubscriptionQuotaExceededFault < ServiceError
    query_error
  end

  class EventSubscriptionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous
    # DescribeOrderableDBInstanceOptions request. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of EventSubscriptions data types.
    member event_subscriptions_list : ::Array(AWS::Neptune::EventSubscription), "EventSubscriptionsList",
      xml_read: {name: "EventSubscriptionsList", kind: :list, elem: :struct}

    define_shape_methods
  end

  class EventsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous Events request. If
    # this parameter is specified, the response includes only records beyond
    # the marker, up to the value specified by `MaxRecords` .
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of Event instances.
    member events : ::Array(AWS::Neptune::Event), "Events",
      xml_read: {name: "Events", kind: :list, elem: :struct}

    define_shape_methods
  end

  class FailoverDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A DB cluster identifier to force a failover for. This parameter is not
    # case-sensitive.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing DBCluster.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # The name of the instance to promote to the primary instance.
    #
    # You must specify the instance identifier for an Read Replica in the DB
    # cluster. For example, `mydbcluster-replica1`.
    member target_db_instance_identifier : ::String, "TargetDBInstanceIdentifier",
      query: {key: "TargetDBInstanceIdentifier", kind: :scalar}

    define_shape_methods
  end

  class FailoverDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::Neptune::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  class FailoverGlobalClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # Identifier of the Neptune global database that should be failed over.
    # The identifier is the unique key assigned by the user when the Neptune
    # global database was created. In other words, it's the name of the
    # global database that you want to fail over.
    #
    # Constraints: Must match the identifier of an existing Neptune global
    # database.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier", required: true,
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the secondary Neptune DB cluster
    # that you want to promote to primary for the global database.
    member target_db_cluster_identifier : ::String, "TargetDbClusterIdentifier", required: true,
      query: {key: "TargetDbClusterIdentifier", kind: :scalar}

    # Specifies whether to allow data loss for this global database cluster
    # operation. Allowing data loss triggers a global failover operation.
    #
    # If you don't specify `AllowDataLoss`, the global database cluster
    # operation defaults to a switchover.
    #
    # Constraints: Can't be specified together with the `Switchover`
    # parameter.
    member allow_data_loss : ::Bool, "AllowDataLoss",
      query: {key: "AllowDataLoss", kind: :scalar}

    # Specifies whether to switch over this global database cluster.
    #
    # Constraints: Can't be specified together with the `AllowDataLoss`
    # parameter.
    member switchover : ::Bool, "Switchover",
      query: {key: "Switchover", kind: :scalar}

    define_shape_methods
  end

  class FailoverGlobalClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_cluster : AWS::Neptune::GlobalCluster, "GlobalCluster",
      xml_read: {name: "GlobalCluster", kind: :struct}

    define_shape_methods
  end

  # Contains the state of scheduled or in-process operations on a global
  # cluster (Neptune global database). This data type is empty unless a
  # switchover or failover operation is scheduled or is in progress on the
  # Neptune global database.
  class FailoverState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The current status of the global cluster. Possible values are as
    # follows:
    #
    # - pending  The service received a request to switch over or fail
    #   over the global cluster. The global cluster's primary DB cluster and
    #   the specified secondary DB cluster are being verified before the
    #   operation starts.
    # - failing-over  Neptune is promoting the chosen secondary Neptune DB
    #   cluster to become the new primary DB cluster to fail over the global
    #   cluster.
    # - cancelling  The request to switch over or fail over the global
    #   cluster was cancelled and the primary Neptune DB cluster and the
    #   selected secondary Neptune DB cluster are returning to their
    #   previous states.
    # - switching-over  This status covers the range of Neptune internal
    #   operations that take place during the switchover process, such as
    #   demoting the primary Neptune DB cluster, promoting the secondary
    #   Neptune DB cluster, and synchronizing replicas.
    member status : (AWS::Neptune::FailoverStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The Amazon Resource Name (ARN) of the Neptune DB cluster that is
    # currently being demoted, and which is associated with this state.
    member from_db_cluster_arn : ::String, "FromDbClusterArn",
      xml_read: {name: "FromDbClusterArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Neptune DB cluster that is
    # currently being promoted, and which is associated with this state.
    member to_db_cluster_arn : ::String, "ToDbClusterArn",
      xml_read: {name: "ToDbClusterArn", kind: :read_text}

    # Indicates whether the operation is a global switchover or a global
    # failover. If data loss is allowed, then the operation is a global
    # failover. Otherwise, it's a switchover.
    member is_data_loss_allowed : ::Bool, "IsDataLossAllowed",
      xml_read: {name: "IsDataLossAllowed", kind: :read_bool}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Neptune::FailoverStatus, FailoverStatus,
    {Pending, "pending", ""},
    {FailingOver, "failing-over", ""},
    {Cancelling, "cancelling", ""},
  )

  # This type is not currently supported.
  class Filter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # This parameter is not currently supported.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar}

    # **Required.**
    # This parameter is not currently supported.
    member values : ::Array(::String), "Values", required: true,
      query: {key: "Values", kind: :list, member_name: "Value"}

    define_shape_methods
  end

  # Contains the details of an Amazon Neptune global database.
  #
  # This data type is used as a response element for the
  # CreateGlobalCluster, DescribeGlobalClusters, ModifyGlobalCluster,
  # DeleteGlobalCluster, FailoverGlobalCluster, and RemoveFromGlobalCluster
  # actions.
  class GlobalCluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Contains a user-supplied global database cluster identifier. This
    # identifier is the unique key that identifies a global database.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier",
      xml_read: {name: "GlobalClusterIdentifier", kind: :read_text}

    # An immutable identifier for the global database that is unique within
    # all regions. This identifier is found in CloudTrail log entries
    # whenever the KMS key for the DB cluster is accessed.
    member global_cluster_resource_id : ::String, "GlobalClusterResourceId",
      xml_read: {name: "GlobalClusterResourceId", kind: :read_text}

    # The Amazon Resource Name (ARN) for the global database.
    member global_cluster_arn : ::String, "GlobalClusterArn",
      xml_read: {name: "GlobalClusterArn", kind: :read_text}

    # Specifies the current state of this global database.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The Neptune database engine used by the global database (`"neptune"`).
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The Neptune engine version used by the global database.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The default database name within the new global database cluster.
    member database_name : ::String, "DatabaseName",
      xml_read: {name: "DatabaseName", kind: :read_text}

    # The storage encryption setting for the global database.
    member storage_encrypted : ::Bool, "StorageEncrypted",
      xml_read: {name: "StorageEncrypted", kind: :read_bool}

    # The deletion protection setting for the global database.
    member deletion_protection : ::Bool, "DeletionProtection",
      xml_read: {name: "DeletionProtection", kind: :read_bool}

    # A list of cluster ARNs and instance ARNs for all the DB clusters that
    # are part of the global database.
    member global_cluster_members : ::Array(AWS::Neptune::GlobalClusterMember), "GlobalClusterMembers",
      xml_read: {name: "GlobalClusterMembers", kind: :list, elem: :struct}

    # A data object containing all properties for the current state of an
    # in-process or pending switchover or failover process for this global
    # cluster (Neptune global database). This object is empty unless the
    # `SwitchoverGlobalCluster` or `FailoverGlobalCluster` operation was
    # called on this global cluster.
    member failover_state : AWS::Neptune::FailoverState, "FailoverState",
      xml_read: {name: "FailoverState", kind: :struct}

    # A list of global cluster tags.
    member tag_list : ::Array(AWS::Neptune::Tag), "TagList",
      xml_read: {name: "TagList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The `GlobalClusterIdentifier` already exists. Choose a new global
  # database identifier (unique name) to create a new global database
  # cluster.
  class GlobalClusterAlreadyExistsFault < ServiceError
    query_error
  end

  # A data structure with information about any primary and secondary
  # clusters associated with an Neptune global database.
  class GlobalClusterMember
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) for each Neptune cluster.
    member db_cluster_arn : ::String, "DBClusterArn",
      xml_read: {name: "DBClusterArn", kind: :read_text}

    # The Amazon Resource Name (ARN) for each read-only secondary cluster
    # associated with the Neptune global database.
    member readers : ::Array(::String), "Readers",
      xml_read: {name: "Readers", kind: :list, elem: :read_text}

    # Specifies whether the Neptune cluster is the primary cluster (that is,
    # has read-write capability) for the Neptune global database with which
    # it is associated.
    member is_writer : ::Bool, "IsWriter",
      xml_read: {name: "IsWriter", kind: :read_bool}

    define_shape_methods
  end

  # The `GlobalClusterIdentifier` doesn't refer to an existing global
  # database cluster.
  class GlobalClusterNotFoundFault < ServiceError
    query_error
  end

  # The number of global database clusters for this account is already at
  # the maximum allowed.
  class GlobalClusterQuotaExceededFault < ServiceError
    query_error
  end

  class GlobalClustersMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A pagination token. If this parameter is returned in the response,
    # more records are available, which can be retrieved by one or more
    # additional calls to `DescribeGlobalClusters`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # The list of global clusters and instances returned by this request.
    member global_clusters : ::Array(AWS::Neptune::GlobalCluster), "GlobalClusters",
      xml_read: {name: "GlobalClusters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Request would result in user exceeding the allowed number of DB
  # instances.
  class InstanceQuotaExceededFault < ServiceError
    query_error
  end

  # The DB cluster does not have enough capacity for the current operation.
  class InsufficientDBClusterCapacityFault < ServiceError
    query_error
  end

  # Specified DB instance class is not available in the specified
  # Availability Zone.
  class InsufficientDBInstanceCapacityFault < ServiceError
    query_error
  end

  # There is insufficient storage available for the current action. You may
  # be able to resolve this error by updating your subnet group to use
  # different Availability Zones that have more storage available.
  class InsufficientStorageClusterCapacityFault < ServiceError
    query_error
  end

  # The requested operation cannot be performed on the endpoint while the
  # endpoint is in this state.
  class InvalidDBClusterEndpointStateFault < ServiceError
    query_error
  end

  # The supplied value is not a valid DB cluster snapshot state.
  class InvalidDBClusterSnapshotStateFault < ServiceError
    query_error
  end

  # The DB cluster is not in a valid state.
  class InvalidDBClusterStateFault < ServiceError
    query_error
  end

  # The specified DB instance is not in the *available* state.
  class InvalidDBInstanceStateFault < ServiceError
    query_error
  end

  # The DB parameter group is in use or is in an invalid state. If you are
  # attempting to delete the parameter group, you cannot delete it when the
  # parameter group is in this state.
  class InvalidDBParameterGroupStateFault < ServiceError
    query_error
  end

  # The state of the DB security group does not allow deletion.
  class InvalidDBSecurityGroupStateFault < ServiceError
    query_error
  end

  # The state of the DB snapshot does not allow deletion.
  class InvalidDBSnapshotStateFault < ServiceError
    query_error
  end

  # The DB subnet group cannot be deleted because it is in use.
  class InvalidDBSubnetGroupStateFault < ServiceError
    query_error
  end

  # The DB subnet is not in the *available* state.
  class InvalidDBSubnetStateFault < ServiceError
    query_error
  end

  # The event subscription is in an invalid state.
  class InvalidEventSubscriptionStateFault < ServiceError
    query_error
  end

  # The global cluster is in an invalid state and can't perform the
  # requested operation.
  class InvalidGlobalClusterStateFault < ServiceError
    query_error
  end

  # Cannot restore from vpc backup to non-vpc DB instance.
  class InvalidRestoreFault < ServiceError
    query_error
  end

  # The requested subnet is invalid, or multiple subnets were requested that
  # are not all in a common VPC.
  class InvalidSubnet < ServiceError
    query_error
  end

  # DB subnet group does not cover all Availability Zones after it is
  # created because users' change.
  class InvalidVPCNetworkStateFault < ServiceError
    query_error
  end

  # Error accessing KMS key.
  class KMSKeyNotAccessibleFault < ServiceError
    query_error
  end

  class ListTagsForResourceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Neptune resource with tags to be listed. This value is an
    # Amazon Resource Name (ARN). For information about creating an ARN, see
    # [Constructing an Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/neptune/latest/UserGuide/tagging.ARN.html#tagging.ARN.Constructing).
    member resource_name : ::String, "ResourceName", required: true,
      query: {key: "ResourceName", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::Neptune::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    define_shape_methods
  end

  class ModifyDBClusterEndpointMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the endpoint to modify. This parameter is stored as
    # a lowercase string.
    member db_cluster_endpoint_identifier : ::String, "DBClusterEndpointIdentifier", required: true,
      query: {key: "DBClusterEndpointIdentifier", kind: :scalar}

    # The type of the endpoint. One of: `READER`, `WRITER`, `ANY`.
    member endpoint_type : ::String, "EndpointType",
      query: {key: "EndpointType", kind: :scalar}

    # List of DB instance identifiers that are part of the custom endpoint
    # group.
    member static_members : ::Array(::String), "StaticMembers",
      query: {key: "StaticMembers", kind: :list}

    # List of DB instance identifiers that aren't part of the custom
    # endpoint group. All other eligible instances are reachable through the
    # custom endpoint. Only relevant if the list of static members is empty.
    member excluded_members : ::Array(::String), "ExcludedMembers",
      query: {key: "ExcludedMembers", kind: :list}

    define_shape_methods
  end

  # This data type represents the information you need to connect to an
  # Amazon Neptune DB cluster. This data type is used as a response element
  # in the following actions:
  #
  # - `CreateDBClusterEndpoint`
  # - `DescribeDBClusterEndpoints`
  # - `ModifyDBClusterEndpoint`
  # - `DeleteDBClusterEndpoint`
  #
  # For the data structure that represents Amazon RDS DB instance endpoints,
  # see `Endpoint`.
  class ModifyDBClusterEndpointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier associated with the endpoint. This parameter is stored
    # as a lowercase string.
    member db_cluster_endpoint_identifier : ::String, "DBClusterEndpointIdentifier",
      xml_read: {name: "DBClusterEndpointIdentifier", kind: :read_text}

    # The DB cluster identifier of the DB cluster associated with the
    # endpoint. This parameter is stored as a lowercase string.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      xml_read: {name: "DBClusterIdentifier", kind: :read_text}

    # A unique system-generated identifier for an endpoint. It remains the
    # same for the whole life of the endpoint.
    member db_cluster_endpoint_resource_identifier : ::String, "DBClusterEndpointResourceIdentifier",
      xml_read: {name: "DBClusterEndpointResourceIdentifier", kind: :read_text}

    # The DNS address of the endpoint.
    member endpoint : ::String, "Endpoint",
      xml_read: {name: "Endpoint", kind: :read_text}

    # The current status of the endpoint. One of: `creating`, `available`,
    # `deleting`, `inactive`, `modifying`. The `inactive` state applies to
    # an endpoint that cannot be used for a certain kind of cluster, such as
    # a `writer` endpoint for a read-only secondary cluster in a global
    # database.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The type of the endpoint. One of: `READER`, `WRITER`, `CUSTOM`.
    member endpoint_type : ::String, "EndpointType",
      xml_read: {name: "EndpointType", kind: :read_text}

    # The type associated with a custom endpoint. One of: `READER`,
    # `WRITER`, `ANY`.
    member custom_endpoint_type : ::String, "CustomEndpointType",
      xml_read: {name: "CustomEndpointType", kind: :read_text}

    # List of DB instance identifiers that are part of the custom endpoint
    # group.
    member static_members : ::Array(::String), "StaticMembers",
      xml_read: {name: "StaticMembers", kind: :list, elem: :read_text}

    # List of DB instance identifiers that aren't part of the custom
    # endpoint group. All other eligible instances are reachable through the
    # custom endpoint. Only relevant if the list of static members is empty.
    member excluded_members : ::Array(::String), "ExcludedMembers",
      xml_read: {name: "ExcludedMembers", kind: :list, elem: :read_text}

    # The Amazon Resource Name (ARN) for the endpoint.
    member db_cluster_endpoint_arn : ::String, "DBClusterEndpointArn",
      xml_read: {name: "DBClusterEndpointArn", kind: :read_text}

    define_shape_methods
  end

  class ModifyDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The DB cluster identifier for the cluster being modified. This
    # parameter is not case-sensitive.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing DBCluster.
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # The new DB cluster identifier for the DB cluster when renaming a DB
    # cluster. This value is stored as a lowercase string.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens
    # - The first character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    #
    # Example: `my-cluster2`
    member new_db_cluster_identifier : ::String, "NewDBClusterIdentifier",
      query: {key: "NewDBClusterIdentifier", kind: :scalar}

    # A value that specifies whether the modifications in this request and
    # any pending modifications are asynchronously applied as soon as
    # possible, regardless of the `PreferredMaintenanceWindow` setting for
    # the DB cluster. If this parameter is set to `false`, changes to the DB
    # cluster are applied during the next maintenance window.
    #
    # The `ApplyImmediately` parameter only affects `NewDBClusterIdentifier`
    # values. If you set the `ApplyImmediately` parameter value to false,
    # then changes to `NewDBClusterIdentifier` values are applied during the
    # next maintenance window. All other changes are applied immediately,
    # regardless of the value of the `ApplyImmediately` parameter.
    #
    # Default: `false`
    member apply_immediately : ::Bool, "ApplyImmediately",
      query: {key: "ApplyImmediately", kind: :scalar}

    # The number of days for which automated backups are retained. You must
    # specify a minimum value of 1.
    #
    # Default: 1
    #
    # Constraints:
    #
    # - Must be a value from 1 to 35
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      query: {key: "BackupRetentionPeriod", kind: :scalar}

    # The name of the DB cluster parameter group to use for the DB cluster.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # A list of VPC security groups that the DB cluster will belong to.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # The port number on which the DB cluster accepts connections.
    #
    # Constraints: Value must be `1150-65535`
    #
    # Default: The same port as the original DB cluster.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # Not supported by Neptune.
    member master_user_password : ::String, "MasterUserPassword",
      query: {key: "MasterUserPassword", kind: :scalar}

    # *Not supported by Neptune.*
    member option_group_name : ::String, "OptionGroupName",
      query: {key: "OptionGroupName", kind: :scalar}

    # The daily time range during which automated backups are created if
    # automated backups are enabled, using the `BackupRetentionPeriod`
    # parameter.
    #
    # The default is a 30-minute window selected at random from an 8-hour
    # block of time for each Amazon Region.
    #
    # Constraints:
    #
    # - Must be in the format `hh24:mi-hh24:mi`.
    # - Must be in Universal Coordinated Time (UTC).
    # - Must not conflict with the preferred maintenance window.
    # - Must be at least 30 minutes.
    member preferred_backup_window : ::String, "PreferredBackupWindow",
      query: {key: "PreferredBackupWindow", kind: :scalar}

    # The weekly time range during which system maintenance can occur, in
    # Universal Coordinated Time (UTC).
    #
    # Format: `ddd:hh24:mi-ddd:hh24:mi`
    #
    # The default is a 30-minute window selected at random from an 8-hour
    # block of time for each Amazon Region, occurring on a random day of the
    # week.
    #
    # Valid Days: Mon, Tue, Wed, Thu, Fri, Sat, Sun.
    #
    # Constraints: Minimum 30-minute window.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # True to enable mapping of Amazon Identity and Access Management (IAM)
    # accounts to database accounts, and otherwise false.
    #
    # Default: `false`
    member enable_iam_database_authentication : ::Bool, "EnableIAMDatabaseAuthentication",
      query: {key: "EnableIAMDatabaseAuthentication", kind: :scalar}

    # The configuration setting for the log types to be enabled for export
    # to CloudWatch Logs for a specific DB cluster. See [Using the CLI to
    # publish Neptune audit logs to CloudWatch
    # Logs](https://docs.aws.amazon.com/neptune/latest/userguide/cloudwatch-logs.html#cloudwatch-logs-cli).
    member cloudwatch_logs_export_configuration : AWS::Neptune::CloudwatchLogsExportConfiguration, "CloudwatchLogsExportConfiguration",
      query: {key: "CloudwatchLogsExportConfiguration", kind: :nested}

    # The version number of the database engine to which you want to
    # upgrade. Changing this parameter results in an outage. The change is
    # applied during the next maintenance window unless the
    # `ApplyImmediately` parameter is set to true.
    #
    # For a list of valid engine versions, see [Engine Releases for Amazon
    # Neptune](https://docs.aws.amazon.com/neptune/latest/userguide/engine-releases.html),
    # or call DescribeDBEngineVersions.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # A value that indicates whether upgrades between different major
    # versions are allowed.
    #
    # Constraints: You must set the allow-major-version-upgrade flag when
    # providing an `EngineVersion` parameter that uses a different major
    # version than the DB cluster's current version.
    member allow_major_version_upgrade : ::Bool, "AllowMajorVersionUpgrade",
      query: {key: "AllowMajorVersionUpgrade", kind: :scalar}

    # The name of the DB parameter group to apply to all instances of the DB
    # cluster.
    #
    # **Note:**
    #
    # When you apply a parameter group using `DBInstanceParameterGroupName`,
    # parameter changes aren't applied during the next maintenance window
    # but instead are applied immediately.
    #
    # Default: The existing name setting
    #
    # Constraints:
    #
    # - The DB parameter group must be in the same DB parameter group family
    #   as the target DB cluster version.
    # - The `DBInstanceParameterGroupName` parameter is only valid in
    #   combination with the `AllowMajorVersionUpgrade` parameter.
    member db_instance_parameter_group_name : ::String, "DBInstanceParameterGroupName",
      query: {key: "DBInstanceParameterGroupName", kind: :scalar}

    # A value that indicates whether the DB cluster has deletion protection
    # enabled. The database can't be deleted when deletion protection is
    # enabled. By default, deletion protection is disabled.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    # *If set to `true`, tags are copied to any snapshot of the DB cluster
    # that is created.*
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      query: {key: "CopyTagsToSnapshot", kind: :scalar}

    # Contains the scaling configuration of a Neptune Serverless DB cluster.
    #
    # For more information, see [Using Amazon Neptune
    # Serverless](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-serverless-using.html)
    # in the *Amazon Neptune User Guide*.
    member serverless_v2_scaling_configuration : AWS::Neptune::ServerlessV2ScalingConfiguration, "ServerlessV2ScalingConfiguration",
      query: {key: "ServerlessV2ScalingConfiguration", kind: :nested}

    # The storage type to associate with the DB cluster.
    #
    # Valid Values:
    #
    # - **`standard`** – ( *the default* ) Configures cost-effective
    #   database storage for applications with moderate to small I/O usage.
    # - **`iopt1`** – Enables [I/O-Optimized
    #   storage](https://docs.aws.amazon.com/neptune/latest/userguide/storage-types.html#provisioned-iops-storage)
    #   that's designed to meet the needs of I/O-intensive graph workloads
    #   that require predictable pricing with low I/O latency and consistent
    #   I/O throughput. Neptune I/O-Optimized storage is only available
    #   starting with engine release 1.3.0.0.
    member storage_type : ::String, "StorageType",
      query: {key: "StorageType", kind: :scalar}

    # The network type of the DB cluster.
    #
    # Valid Values:
    #
    # - **`IPV4`** – The DB cluster uses only IPv4 addresses for
    #   communication.
    # - **`DUAL`** – The DB cluster uses both IPv4 and IPv6 addresses for
    #   communication. The DB subnet group associated with the cluster must
    #   support IPv6.
    member network_type : ::String, "NetworkType",
      query: {key: "NetworkType", kind: :scalar}

    define_shape_methods
  end

  class ModifyDBClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the DB cluster parameter group to modify.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName", required: true,
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # **Required.**
    # A list of parameters in the DB cluster parameter group to modify.
    member parameters : ::Array(AWS::Neptune::Parameter), "Parameters", required: true,
      query: {key: "Parameters", kind: :list, member_name: "Parameter"}

    define_shape_methods
  end

  class ModifyDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::Neptune::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  class ModifyDBClusterSnapshotAttributeMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier for the DB cluster snapshot to modify the attributes
    # for.
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier", required: true,
      query: {key: "DBClusterSnapshotIdentifier", kind: :scalar}

    # **Required.**
    # The name of the DB cluster snapshot attribute to modify.
    #
    # To manage authorization for other Amazon accounts to copy or restore a
    # manual DB cluster snapshot, set this value to `restore`.
    member attribute_name : ::String, "AttributeName", required: true,
      query: {key: "AttributeName", kind: :scalar}

    # A list of DB cluster snapshot attributes to add to the attribute
    # specified by `AttributeName`.
    #
    # To authorize other Amazon accounts to copy or restore a manual DB
    # cluster snapshot, set this list to include one or more Amazon account
    # IDs, or `all` to make the manual DB cluster snapshot restorable by any
    # Amazon account. Do not add the `all` value for any manual DB cluster
    # snapshots that contain private information that you don't want
    # available to all Amazon accounts.
    member values_to_add : ::Array(::String), "ValuesToAdd",
      query: {key: "ValuesToAdd", kind: :list, member_name: "AttributeValue"}

    # A list of DB cluster snapshot attributes to remove from the attribute
    # specified by `AttributeName`.
    #
    # To remove authorization for other Amazon accounts to copy or restore a
    # manual DB cluster snapshot, set this list to include one or more
    # Amazon account identifiers, or `all` to remove authorization for any
    # Amazon account to copy or restore the DB cluster snapshot. If you
    # specify `all`, an Amazon account whose account ID is explicitly added
    # to the `restore` attribute can still copy or restore a manual DB
    # cluster snapshot.
    member values_to_remove : ::Array(::String), "ValuesToRemove",
      query: {key: "ValuesToRemove", kind: :list, member_name: "AttributeValue"}

    define_shape_methods
  end

  class ModifyDBClusterSnapshotAttributeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_snapshot_attributes_result : AWS::Neptune::DBClusterSnapshotAttributesResult, "DBClusterSnapshotAttributesResult",
      xml_read: {name: "DBClusterSnapshotAttributesResult", kind: :struct}

    define_shape_methods
  end

  class ModifyDBInstanceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The DB instance identifier. This value is stored as a lowercase
    # string.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing DBInstance.
    member db_instance_identifier : ::String, "DBInstanceIdentifier", required: true,
      query: {key: "DBInstanceIdentifier", kind: :scalar}

    # Not supported by Neptune.
    member allocated_storage : ::Int32, "AllocatedStorage",
      query: {key: "AllocatedStorage", kind: :scalar}

    # The new compute and memory capacity of the DB instance, for example,
    # `db.m4.large`. Not all DB instance classes are available in all Amazon
    # Regions.
    #
    # If you modify the DB instance class, an outage occurs during the
    # change. The change is applied during the next maintenance window,
    # unless `ApplyImmediately` is specified as `true` for this request.
    #
    # Default: Uses existing setting
    member db_instance_class : ::String, "DBInstanceClass",
      query: {key: "DBInstanceClass", kind: :scalar}

    # The new DB subnet group for the DB instance. You can use this
    # parameter to move your DB instance to a different VPC.
    #
    # Changing the subnet group causes an outage during the change. The
    # change is applied during the next maintenance window, unless you
    # specify `true` for the `ApplyImmediately` parameter.
    #
    # Constraints: If supplied, must match the name of an existing
    # DBSubnetGroup.
    #
    # Example: `mySubnetGroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # A list of DB security groups to authorize on this DB instance.
    # Changing this setting doesn't result in an outage and the change is
    # asynchronously applied as soon as possible.
    #
    # Constraints:
    #
    # - If supplied, must match existing DBSecurityGroups.
    member db_security_groups : ::Array(::String), "DBSecurityGroups",
      query: {key: "DBSecurityGroups", kind: :list, member_name: "DBSecurityGroupName"}

    # A list of EC2 VPC security groups to authorize on this DB instance.
    # This change is asynchronously applied as soon as possible.
    #
    # Not applicable. The associated list of EC2 VPC security groups is
    # managed by the DB cluster. For more information, see ModifyDBCluster.
    #
    # Constraints:
    #
    # - If supplied, must match existing VpcSecurityGroupIds.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # Specifies whether the modifications in this request and any pending
    # modifications are asynchronously applied as soon as possible,
    # regardless of the `PreferredMaintenanceWindow` setting for the DB
    # instance.
    #
    # If this parameter is set to `false`, changes to the DB instance are
    # applied during the next maintenance window. Some parameter changes can
    # cause an outage and are applied on the next call to RebootDBInstance,
    # or the next failure reboot.
    #
    # Default: `false`
    member apply_immediately : ::Bool, "ApplyImmediately",
      query: {key: "ApplyImmediately", kind: :scalar}

    # Not supported by Neptune.
    member master_user_password : ::String, "MasterUserPassword",
      query: {key: "MasterUserPassword", kind: :scalar}

    # The name of the DB parameter group to apply to the DB instance.
    # Changing this setting doesn't result in an outage. The parameter group
    # name itself is changed immediately, but the actual parameter changes
    # are not applied until you reboot the instance without failover. The db
    # instance will NOT be rebooted automatically and the parameter changes
    # will NOT be applied during the next maintenance window.
    #
    # Default: Uses existing setting
    #
    # Constraints: The DB parameter group must be in the same DB parameter
    # group family as this DB instance.
    member db_parameter_group_name : ::String, "DBParameterGroupName",
      query: {key: "DBParameterGroupName", kind: :scalar}

    # Not applicable. The retention period for automated backups is managed
    # by the DB cluster. For more information, see ModifyDBCluster.
    #
    # Default: Uses existing setting
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      query: {key: "BackupRetentionPeriod", kind: :scalar}

    # The daily time range during which automated backups are created if
    # automated backups are enabled.
    #
    # Not applicable. The daily time range for creating automated backups is
    # managed by the DB cluster. For more information, see ModifyDBCluster.
    #
    # Constraints:
    #
    # - Must be in the format hh24:mi-hh24:mi
    # - Must be in Universal Time Coordinated (UTC)
    # - Must not conflict with the preferred maintenance window
    # - Must be at least 30 minutes
    member preferred_backup_window : ::String, "PreferredBackupWindow",
      query: {key: "PreferredBackupWindow", kind: :scalar}

    # The weekly time range (in UTC) during which system maintenance can
    # occur, which might result in an outage. Changing this parameter
    # doesn't result in an outage, except in the following situation, and
    # the change is asynchronously applied as soon as possible. If there are
    # pending actions that cause a reboot, and the maintenance window is
    # changed to include the current time, then changing this parameter will
    # cause a reboot of the DB instance. If moving this window to the
    # current time, there must be at least 30 minutes between the current
    # time and end of the window to ensure pending changes are applied.
    #
    # Default: Uses existing setting
    #
    # Format: ddd:hh24:mi-ddd:hh24:mi
    #
    # Valid Days: Mon | Tue | Wed | Thu | Fri | Sat | Sun
    #
    # Constraints: Must be at least 30 minutes
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # Specifies if the DB instance is a Multi-AZ deployment. Changing this
    # parameter doesn't result in an outage and the change is applied during
    # the next maintenance window unless the `ApplyImmediately` parameter is
    # set to `true` for this request.
    member multi_az : ::Bool, "MultiAZ",
      query: {key: "MultiAZ", kind: :scalar}

    # The version number of the database engine to upgrade to. Currently,
    # setting this parameter has no effect. To upgrade your database engine
    # to the most recent release, use the ApplyPendingMaintenanceAction API.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # Indicates that major version upgrades are allowed. Changing this
    # parameter doesn't result in an outage and the change is asynchronously
    # applied as soon as possible.
    member allow_major_version_upgrade : ::Bool, "AllowMajorVersionUpgrade",
      query: {key: "AllowMajorVersionUpgrade", kind: :scalar}

    # Indicates that minor version upgrades are applied automatically to the
    # DB instance during the maintenance window. Changing this parameter
    # doesn't result in an outage except in the following case and the
    # change is asynchronously applied as soon as possible. An outage will
    # result if this parameter is set to `true` during the maintenance
    # window, and a newer minor version is available, and Neptune has
    # enabled auto patching for that engine version.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      query: {key: "AutoMinorVersionUpgrade", kind: :scalar}

    # Not supported by Neptune.
    member license_model : ::String, "LicenseModel",
      query: {key: "LicenseModel", kind: :scalar}

    # The new Provisioned IOPS (I/O operations per second) value for the
    # instance.
    #
    # Changing this setting doesn't result in an outage and the change is
    # applied during the next maintenance window unless the
    # `ApplyImmediately` parameter is set to `true` for this request.
    #
    # Default: Uses existing setting
    member iops : ::Int32, "Iops",
      query: {key: "Iops", kind: :scalar}

    # *(Not supported by Neptune)*
    member option_group_name : ::String, "OptionGroupName",
      query: {key: "OptionGroupName", kind: :scalar}

    # The new DB instance identifier for the DB instance when renaming a DB
    # instance. When you change the DB instance identifier, an instance
    # reboot will occur immediately if you set `Apply Immediately` to true,
    # or will occur during the next maintenance window if `Apply
    # Immediately` to false. This value is stored as a lowercase string.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `mydbinstance`
    member new_db_instance_identifier : ::String, "NewDBInstanceIdentifier",
      query: {key: "NewDBInstanceIdentifier", kind: :scalar}

    # Not applicable. In Neptune the storage type is managed at the DB
    # Cluster level.
    member storage_type : ::String, "StorageType",
      query: {key: "StorageType", kind: :scalar}

    # The ARN from the key store with which to associate the instance for
    # TDE encryption.
    member tde_credential_arn : ::String, "TdeCredentialArn",
      query: {key: "TdeCredentialArn", kind: :scalar}

    # The password for the given ARN from the key store in order to access
    # the device.
    member tde_credential_password : ::String, "TdeCredentialPassword",
      query: {key: "TdeCredentialPassword", kind: :scalar}

    # Indicates the certificate that needs to be associated with the
    # instance.
    member ca_certificate_identifier : ::String, "CACertificateIdentifier",
      query: {key: "CACertificateIdentifier", kind: :scalar}

    # Not supported.
    member domain : ::String, "Domain",
      query: {key: "Domain", kind: :scalar}

    # True to copy all tags from the DB instance to snapshots of the DB
    # instance, and otherwise false. The default is false.
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      query: {key: "CopyTagsToSnapshot", kind: :scalar}

    # The interval, in seconds, between points when Enhanced Monitoring
    # metrics are collected for the DB instance. To disable collecting
    # Enhanced Monitoring metrics, specify 0. The default is 0.
    #
    # If `MonitoringRoleArn` is specified, then you must also set
    # `MonitoringInterval` to a value other than 0.
    #
    # Valid Values: `0, 1, 5, 10, 15, 30, 60`
    member monitoring_interval : ::Int32, "MonitoringInterval",
      query: {key: "MonitoringInterval", kind: :scalar}

    # The port number on which the database accepts connections.
    #
    # The value of the `DBPortNumber` parameter must not match any of the
    # port values specified for options in the option group for the DB
    # instance.
    #
    # Your database will restart when you change the `DBPortNumber` value
    # regardless of the value of the `ApplyImmediately` parameter.
    #
    # Default: `8182`
    member db_port_number : ::Int32, "DBPortNumber",
      query: {key: "DBPortNumber", kind: :scalar}

    # Indicates whether the DB instance is publicly accessible.
    #
    # When the DB instance is publicly accessible and you connect from
    # outside of the DB instance's virtual private cloud (VPC), its Domain
    # Name System (DNS) endpoint resolves to the public IP address. When you
    # connect from within the same VPC as the DB instance, the endpoint
    # resolves to the private IP address. Access to the DB instance is
    # ultimately controlled by the security group it uses. That public
    # access isn't permitted if the security group assigned to the DB
    # cluster doesn't permit it.
    #
    # When the DB instance isn't publicly accessible, it is an internal DB
    # instance with a DNS name that resolves to a private IP address.
    member publicly_accessible : ::Bool, "PubliclyAccessible",
      query: {key: "PubliclyAccessible", kind: :scalar}

    # The ARN for the IAM role that permits Neptune to send enhanced
    # monitoring metrics to Amazon CloudWatch Logs. For example,
    # `arn:aws:iam:123456789012:role/emaccess`.
    #
    # If `MonitoringInterval` is set to a value other than 0, then you must
    # supply a `MonitoringRoleArn` value.
    member monitoring_role_arn : ::String, "MonitoringRoleArn",
      query: {key: "MonitoringRoleArn", kind: :scalar}

    # Not supported
    member domain_iam_role_name : ::String, "DomainIAMRoleName",
      query: {key: "DomainIAMRoleName", kind: :scalar}

    # A value that specifies the order in which a Read Replica is promoted
    # to the primary instance after a failure of the existing primary
    # instance.
    #
    # Default: 1
    #
    # Valid Values: 0 - 15
    member promotion_tier : ::Int32, "PromotionTier",
      query: {key: "PromotionTier", kind: :scalar}

    # True to enable mapping of Amazon Identity and Access Management (IAM)
    # accounts to database accounts, and otherwise false.
    #
    # You can enable IAM database authentication for the following database
    # engines
    #
    # Not applicable. Mapping Amazon IAM accounts to database accounts is
    # managed by the DB cluster. For more information, see ModifyDBCluster.
    #
    # Default: `false`
    member enable_iam_database_authentication : ::Bool, "EnableIAMDatabaseAuthentication",
      query: {key: "EnableIAMDatabaseAuthentication", kind: :scalar}

    # *(Not supported by Neptune)*
    member enable_performance_insights : ::Bool, "EnablePerformanceInsights",
      query: {key: "EnablePerformanceInsights", kind: :scalar}

    # *(Not supported by Neptune)*
    member performance_insights_kms_key_id : ::String, "PerformanceInsightsKMSKeyId",
      query: {key: "PerformanceInsightsKMSKeyId", kind: :scalar}

    # The configuration setting for the log types to be enabled for export
    # to CloudWatch Logs for a specific DB instance or DB cluster.
    member cloudwatch_logs_export_configuration : AWS::Neptune::CloudwatchLogsExportConfiguration, "CloudwatchLogsExportConfiguration",
      query: {key: "CloudwatchLogsExportConfiguration", kind: :nested}

    # A value that indicates whether the DB instance has deletion protection
    # enabled. The database can't be deleted when deletion protection is
    # enabled. By default, deletion protection is disabled. See [Deleting a
    # DB
    # Instance](https://docs.aws.amazon.com/neptune/latest/userguide/manage-console-instances-delete.html).
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " db_instance_identifier="
      @db_instance_identifier.inspect(io)
      io << ", allocated_storage="
      @allocated_storage.inspect(io)
      io << ", db_instance_class="
      @db_instance_class.inspect(io)
      io << ", db_subnet_group_name="
      @db_subnet_group_name.inspect(io)
      io << ", db_security_groups="
      @db_security_groups.inspect(io)
      io << ", vpc_security_group_ids="
      @vpc_security_group_ids.inspect(io)
      io << ", apply_immediately="
      @apply_immediately.inspect(io)
      io << ", master_user_password="
      @master_user_password.inspect(io)
      io << ", db_parameter_group_name="
      @db_parameter_group_name.inspect(io)
      io << ", backup_retention_period="
      @backup_retention_period.inspect(io)
      io << ", preferred_backup_window="
      @preferred_backup_window.inspect(io)
      io << ", preferred_maintenance_window="
      @preferred_maintenance_window.inspect(io)
      io << ", multi_az="
      @multi_az.inspect(io)
      io << ", engine_version="
      @engine_version.inspect(io)
      io << ", allow_major_version_upgrade="
      @allow_major_version_upgrade.inspect(io)
      io << ", auto_minor_version_upgrade="
      @auto_minor_version_upgrade.inspect(io)
      io << ", license_model="
      @license_model.inspect(io)
      io << ", iops="
      @iops.inspect(io)
      io << ", option_group_name="
      @option_group_name.inspect(io)
      io << ", new_db_instance_identifier="
      @new_db_instance_identifier.inspect(io)
      io << ", storage_type="
      @storage_type.inspect(io)
      io << ", tde_credential_arn="
      @tde_credential_arn.inspect(io)
      io << ", tde_credential_password="
      io << "[REDACTED]"
      io << ", ca_certificate_identifier="
      @ca_certificate_identifier.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", copy_tags_to_snapshot="
      @copy_tags_to_snapshot.inspect(io)
      io << ", monitoring_interval="
      @monitoring_interval.inspect(io)
      io << ", db_port_number="
      @db_port_number.inspect(io)
      io << ", publicly_accessible="
      @publicly_accessible.inspect(io)
      io << ", monitoring_role_arn="
      @monitoring_role_arn.inspect(io)
      io << ", domain_iam_role_name="
      @domain_iam_role_name.inspect(io)
      io << ", promotion_tier="
      @promotion_tier.inspect(io)
      io << ", enable_iam_database_authentication="
      @enable_iam_database_authentication.inspect(io)
      io << ", enable_performance_insights="
      @enable_performance_insights.inspect(io)
      io << ", performance_insights_kms_key_id="
      @performance_insights_kms_key_id.inspect(io)
      io << ", cloudwatch_logs_export_configuration="
      @cloudwatch_logs_export_configuration.inspect(io)
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ">"
    end
  end

  class ModifyDBInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_instance : AWS::Neptune::DBInstance, "DBInstance",
      xml_read: {name: "DBInstance", kind: :struct}

    define_shape_methods
  end

  class ModifyDBParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the DB parameter group.
    #
    # Constraints:
    #
    # - If supplied, must match the name of an existing DBParameterGroup.
    member db_parameter_group_name : ::String, "DBParameterGroupName", required: true,
      query: {key: "DBParameterGroupName", kind: :scalar}

    # **Required.**
    # An array of parameter names, values, and the apply method for the
    # parameter update. At least one parameter name, value, and apply method
    # must be supplied; subsequent arguments are optional. A maximum of 20
    # parameters can be modified in a single request.
    #
    # Valid Values (for the application method): `immediate |
    # pending-reboot`
    #
    # **Note:**
    #
    # You can use the immediate value with dynamic parameters only. You can
    # use the pending-reboot value for both dynamic and static parameters,
    # and changes are applied when you reboot the DB instance without
    # failover.
    member parameters : ::Array(AWS::Neptune::Parameter), "Parameters", required: true,
      query: {key: "Parameters", kind: :list, member_name: "Parameter"}

    define_shape_methods
  end

  class ModifyDBSubnetGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name for the DB subnet group. This value is stored as a lowercase
    # string. You can't modify the default subnet group.
    #
    # Constraints: Must match the name of an existing DBSubnetGroup. Must
    # not be default.
    #
    # Example: `mySubnetgroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName", required: true,
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # The description for the DB subnet group.
    member db_subnet_group_description : ::String, "DBSubnetGroupDescription",
      query: {key: "DBSubnetGroupDescription", kind: :scalar}

    # **Required.**
    # The EC2 subnet IDs for the DB subnet group.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true,
      query: {key: "SubnetIds", kind: :list, member_name: "SubnetIdentifier"}

    define_shape_methods
  end

  class ModifyDBSubnetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_subnet_group : AWS::Neptune::DBSubnetGroup, "DBSubnetGroup",
      xml_read: {name: "DBSubnetGroup", kind: :struct}

    define_shape_methods
  end

  class ModifyEventSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the event notification subscription.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    # The Amazon Resource Name (ARN) of the SNS topic created for event
    # notification. The ARN is created by Amazon SNS when you create a topic
    # and subscribe to it.
    member sns_topic_arn : ::String, "SnsTopicArn",
      query: {key: "SnsTopicArn", kind: :scalar}

    # The type of source that is generating the events. For example, if you
    # want to be notified of events generated by a DB instance, you would
    # set this parameter to db-instance. if this value is not specified, all
    # events are returned.
    #
    # Valid values: db-instance | db-parameter-group | db-security-group |
    # db-snapshot
    member source_type : ::String, "SourceType",
      query: {key: "SourceType", kind: :scalar}

    # A list of event categories for a SourceType that you want to subscribe
    # to. You can see a list of the categories for a given SourceType
    #
    # by using the **DescribeEventCategories** action.
    member event_categories : ::Array(::String), "EventCategories",
      query: {key: "EventCategories", kind: :list, member_name: "EventCategory"}

    # A Boolean value; set to **true** to activate the subscription.
    member enabled : ::Bool, "Enabled",
      query: {key: "Enabled", kind: :scalar}

    define_shape_methods
  end

  class ModifyEventSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member event_subscription : AWS::Neptune::EventSubscription, "EventSubscription",
      xml_read: {name: "EventSubscription", kind: :struct}

    define_shape_methods
  end

  class ModifyGlobalClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The DB cluster identifier for the global cluster being modified. This
    # parameter is not case-sensitive.
    #
    # Constraints: Must match the identifier of an existing global database
    # cluster.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier", required: true,
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # A new cluster identifier to assign to the global database. This value
    # is stored as a lowercase string.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Can't end with a hyphen or contain two consecutive hyphens
    #
    # Example: `my-cluster2`
    member new_global_cluster_identifier : ::String, "NewGlobalClusterIdentifier",
      query: {key: "NewGlobalClusterIdentifier", kind: :scalar}

    # Indicates whether the global database has deletion protection enabled.
    # The global database cannot be deleted when deletion protection is
    # enabled.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    # The version number of the database engine to which you want to
    # upgrade. Changing this parameter will result in an outage. The change
    # is applied during the next maintenance window unless
    # `ApplyImmediately` is enabled.
    #
    # To list all of the available Neptune engine versions, use the
    # following command:
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # A value that indicates whether major version upgrades are allowed.
    #
    # Constraints: You must allow major version upgrades if you specify a
    # value for the `EngineVersion` parameter that is a different major
    # version than the DB cluster's current version.
    #
    # If you upgrade the major version of a global database, the cluster and
    # DB instance parameter groups are set to the default parameter groups
    # for the new version, so you will need to apply any custom parameter
    # groups after completing the upgrade.
    member allow_major_version_upgrade : ::Bool, "AllowMajorVersionUpgrade",
      query: {key: "AllowMajorVersionUpgrade", kind: :scalar}

    define_shape_methods
  end

  class ModifyGlobalClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_cluster : AWS::Neptune::GlobalCluster, "GlobalCluster",
      xml_read: {name: "GlobalCluster", kind: :struct}

    define_shape_methods
  end

  # The specified *NetworkType* is not supported for the DB cluster, DB
  # subnet group, or orderable DB instance option.
  class NetworkTypeNotSupportedFault < ServiceError
    query_error
  end

  # Not supported by Neptune.
  class OptionGroupMembership
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Not supported by Neptune.
    member option_group_name : ::String, "OptionGroupName",
      xml_read: {name: "OptionGroupName", kind: :read_text}

    # Not supported by Neptune.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end

  # The designated option group could not be found.
  class OptionGroupNotFoundFault < ServiceError
    query_error
  end

  # Contains a list of available options for a DB instance.
  #
  # This data type is used as a response element in the
  # DescribeOrderableDBInstanceOptions action.
  class OrderableDBInstanceOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The engine type of a DB instance.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The engine version of a DB instance.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The DB instance class for a DB instance.
    member db_instance_class : ::String, "DBInstanceClass",
      xml_read: {name: "DBInstanceClass", kind: :read_text}

    # The license model for a DB instance.
    member license_model : ::String, "LicenseModel",
      xml_read: {name: "LicenseModel", kind: :read_text}

    # A list of Availability Zones for a DB instance.
    member availability_zones : ::Array(AWS::Neptune::AvailabilityZone), "AvailabilityZones",
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :struct}

    # Indicates whether a DB instance is Multi-AZ capable.
    member multi_az_capable : ::Bool, "MultiAZCapable",
      xml_read: {name: "MultiAZCapable", kind: :read_bool}

    # Indicates whether a DB instance can have a Read Replica.
    member read_replica_capable : ::Bool, "ReadReplicaCapable",
      xml_read: {name: "ReadReplicaCapable", kind: :read_bool}

    # Indicates whether a DB instance is in a VPC.
    member vpc : ::Bool, "Vpc",
      xml_read: {name: "Vpc", kind: :read_bool}

    # Indicates whether a DB instance supports encrypted storage.
    member supports_storage_encryption : ::Bool, "SupportsStorageEncryption",
      xml_read: {name: "SupportsStorageEncryption", kind: :read_bool}

    # Not applicable. In Neptune the storage type is managed at the DB
    # Cluster level.
    member storage_type : ::String, "StorageType",
      xml_read: {name: "StorageType", kind: :read_text}

    # Indicates whether a DB instance supports provisioned IOPS.
    member supports_iops : ::Bool, "SupportsIops",
      xml_read: {name: "SupportsIops", kind: :read_bool}

    # Indicates whether a DB instance supports Enhanced Monitoring at
    # intervals from 1 to 60 seconds.
    member supports_enhanced_monitoring : ::Bool, "SupportsEnhancedMonitoring",
      xml_read: {name: "SupportsEnhancedMonitoring", kind: :read_bool}

    # Indicates whether a DB instance supports IAM database authentication.
    member supports_iam_database_authentication : ::Bool, "SupportsIAMDatabaseAuthentication",
      xml_read: {name: "SupportsIAMDatabaseAuthentication", kind: :read_bool}

    # *(Not supported by Neptune)*
    member supports_performance_insights : ::Bool, "SupportsPerformanceInsights",
      xml_read: {name: "SupportsPerformanceInsights", kind: :read_bool}

    # Minimum storage size for a DB instance.
    member min_storage_size : ::Int32, "MinStorageSize",
      xml_read: {name: "MinStorageSize", kind: :read_i32}

    # Maximum storage size for a DB instance.
    member max_storage_size : ::Int32, "MaxStorageSize",
      xml_read: {name: "MaxStorageSize", kind: :read_i32}

    # Minimum total provisioned IOPS for a DB instance.
    member min_iops_per_db_instance : ::Int32, "MinIopsPerDbInstance",
      xml_read: {name: "MinIopsPerDbInstance", kind: :read_i32}

    # Maximum total provisioned IOPS for a DB instance.
    member max_iops_per_db_instance : ::Int32, "MaxIopsPerDbInstance",
      xml_read: {name: "MaxIopsPerDbInstance", kind: :read_i32}

    # Minimum provisioned IOPS per GiB for a DB instance.
    member min_iops_per_gib : ::Float64, "MinIopsPerGib",
      xml_read: {name: "MinIopsPerGib", kind: :read_f64}

    # Maximum provisioned IOPS per GiB for a DB instance.
    member max_iops_per_gib : ::Float64, "MaxIopsPerGib",
      xml_read: {name: "MaxIopsPerGib", kind: :read_f64}

    # A value that indicates whether you can use Neptune global databases
    # with a specific combination of other DB engine attributes.
    member supports_global_databases : ::Bool, "SupportsGlobalDatabases",
      xml_read: {name: "SupportsGlobalDatabases", kind: :read_bool}

    # The network types supported by the orderable DB instance option.
    member supported_network_types : ::Array(::String), "SupportedNetworkTypes",
      xml_read: {name: "SupportedNetworkTypes", kind: :list, elem: :read_text}

    define_shape_methods
  end

  class OrderableDBInstanceOptionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An OrderableDBInstanceOption structure containing information about
    # orderable options for the DB instance.
    member orderable_db_instance_options : ::Array(AWS::Neptune::OrderableDBInstanceOption), "OrderableDBInstanceOptions",
      xml_read: {name: "OrderableDBInstanceOptions", kind: :list, elem: :struct}

    # An optional pagination token provided by a previous
    # OrderableDBInstanceOptions request. If this parameter is specified,
    # the response includes only records beyond the marker, up to the value
    # specified by `MaxRecords` .
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # Specifies a parameter.
  class Parameter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the name of the parameter.
    member parameter_name : ::String, "ParameterName",
      query: {key: "ParameterName", kind: :scalar},
      xml_read: {name: "ParameterName", kind: :read_text}

    # Specifies the value of the parameter.
    member parameter_value : ::String, "ParameterValue",
      query: {key: "ParameterValue", kind: :scalar},
      xml_read: {name: "ParameterValue", kind: :read_text}

    # Provides a description of the parameter.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar},
      xml_read: {name: "Description", kind: :read_text}

    # Indicates the source of the parameter value.
    member source : ::String, "Source",
      query: {key: "Source", kind: :scalar},
      xml_read: {name: "Source", kind: :read_text}

    # Specifies the engine specific parameters type.
    member apply_type : ::String, "ApplyType",
      query: {key: "ApplyType", kind: :scalar},
      xml_read: {name: "ApplyType", kind: :read_text}

    # Specifies the valid data type for the parameter.
    member data_type : ::String, "DataType",
      query: {key: "DataType", kind: :scalar},
      xml_read: {name: "DataType", kind: :read_text}

    # Specifies the valid range of values for the parameter.
    member allowed_values : ::String, "AllowedValues",
      query: {key: "AllowedValues", kind: :scalar},
      xml_read: {name: "AllowedValues", kind: :read_text}

    # Indicates whether (`true`) or not (`false`) the parameter can be
    # modified. Some parameters have security or operational implications
    # that prevent them from being changed.
    member is_modifiable : ::Bool, "IsModifiable",
      query: {key: "IsModifiable", kind: :scalar},
      xml_read: {name: "IsModifiable", kind: :read_bool}

    # The earliest engine version to which the parameter can apply.
    member minimum_engine_version : ::String, "MinimumEngineVersion",
      query: {key: "MinimumEngineVersion", kind: :scalar},
      xml_read: {name: "MinimumEngineVersion", kind: :read_text}

    # Indicates when to apply parameter updates.
    member apply_method : (AWS::Neptune::ApplyMethod | ::String), "ApplyMethod",
      query: {key: "ApplyMethod", kind: :scalar},
      xml_read: {name: "ApplyMethod", kind: :enum}

    define_shape_methods
  end

  # A list of the log types whose configuration is still pending. In other
  # words, these log types are in the process of being activated or
  # deactivated.
  #
  # Valid log types are: `audit` (to publish audit logs) and `slowquery` (to
  # publish slow-query logs). See [Publishing Neptune logs to Amazon
  # CloudWatch
  # logs](https://docs.aws.amazon.com/neptune/latest/userguide/cloudwatch-logs.html).
  class PendingCloudwatchLogsExports
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Log types that are in the process of being deactivated. After they are
    # deactivated, these log types aren't exported to CloudWatch Logs.
    member log_types_to_enable : ::Array(::String), "LogTypesToEnable",
      xml_read: {name: "LogTypesToEnable", kind: :list, elem: :read_text}

    # Log types that are in the process of being enabled. After they are
    # enabled, these log types are exported to CloudWatch Logs.
    member log_types_to_disable : ::Array(::String), "LogTypesToDisable",
      xml_read: {name: "LogTypesToDisable", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Provides information about a pending maintenance action for a resource.
  class PendingMaintenanceAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The type of pending maintenance action that is available for the
    # resource.
    member action : ::String, "Action",
      xml_read: {name: "Action", kind: :read_text}

    # The date of the maintenance window when the action is applied. The
    # maintenance action is applied to the resource during its first
    # maintenance window after this date. If this date is specified, any
    # `next-maintenance` opt-in requests are ignored.
    member auto_applied_after_date : ::Time, "AutoAppliedAfterDate",
      xml_read: {name: "AutoAppliedAfterDate", kind: :read_time}

    # The date when the maintenance action is automatically applied. The
    # maintenance action is applied to the resource on this date regardless
    # of the maintenance window for the resource. If this date is specified,
    # any `immediate` opt-in requests are ignored.
    member forced_apply_date : ::Time, "ForcedApplyDate",
      xml_read: {name: "ForcedApplyDate", kind: :read_time}

    # Indicates the type of opt-in request that has been received for the
    # resource.
    member opt_in_status : ::String, "OptInStatus",
      xml_read: {name: "OptInStatus", kind: :read_text}

    # The effective date when the pending maintenance action is applied to
    # the resource. This date takes into account opt-in requests received
    # from the ApplyPendingMaintenanceAction API, the
    # `AutoAppliedAfterDate`, and the `ForcedApplyDate`. This value is blank
    # if an opt-in request has not been received and nothing has been
    # specified as `AutoAppliedAfterDate` or `ForcedApplyDate`.
    member current_apply_date : ::Time, "CurrentApplyDate",
      xml_read: {name: "CurrentApplyDate", kind: :read_time}

    # A description providing more detail about the maintenance action.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    define_shape_methods
  end

  class PendingMaintenanceActionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of the pending maintenance actions for the resource.
    member pending_maintenance_actions : ::Array(AWS::Neptune::ResourcePendingMaintenanceActions), "PendingMaintenanceActions",
      xml_read: {name: "PendingMaintenanceActions", kind: :list, elem: :struct}

    # An optional pagination token provided by a previous
    # `DescribePendingMaintenanceActions` request. If this parameter is
    # specified, the response includes only records beyond the marker, up to
    # a number of records specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # This data type is used as a response element in the ModifyDBInstance
  # action.
  class PendingModifiedValues
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Contains the new `DBInstanceClass` for the DB instance that will be
    # applied or is currently being applied.
    member db_instance_class : ::String, "DBInstanceClass",
      xml_read: {name: "DBInstanceClass", kind: :read_text}

    # Contains the new `AllocatedStorage` size for the DB instance that will
    # be applied or is currently being applied.
    member allocated_storage : ::Int32, "AllocatedStorage",
      xml_read: {name: "AllocatedStorage", kind: :read_i32}

    # Not supported by Neptune.
    member master_user_password : ::String, "MasterUserPassword",
      xml_read: {name: "MasterUserPassword", kind: :read_text}

    # Specifies the pending port for the DB instance.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    # Specifies the pending number of days for which automated backups are
    # retained.
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      xml_read: {name: "BackupRetentionPeriod", kind: :read_i32}

    # Indicates that the Single-AZ DB instance is to change to a Multi-AZ
    # deployment.
    member multi_az : ::Bool, "MultiAZ",
      xml_read: {name: "MultiAZ", kind: :read_bool}

    # Indicates the database engine version.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # Not supported by Neptune.
    member license_model : ::String, "LicenseModel",
      xml_read: {name: "LicenseModel", kind: :read_text}

    # Specifies the new Provisioned IOPS value for the DB instance that will
    # be applied or is currently being applied.
    member iops : ::Int32, "Iops",
      xml_read: {name: "Iops", kind: :read_i32}

    # Contains the new `DBInstanceIdentifier` for the DB instance that will
    # be applied or is currently being applied.
    member db_instance_identifier : ::String, "DBInstanceIdentifier",
      xml_read: {name: "DBInstanceIdentifier", kind: :read_text}

    # Not applicable. In Neptune the storage type is managed at the DB
    # Cluster level.
    member storage_type : ::String, "StorageType",
      xml_read: {name: "StorageType", kind: :read_text}

    # Specifies the identifier of the CA certificate for the DB instance.
    member ca_certificate_identifier : ::String, "CACertificateIdentifier",
      xml_read: {name: "CACertificateIdentifier", kind: :read_text}

    # The new DB subnet group for the DB instance.
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      xml_read: {name: "DBSubnetGroupName", kind: :read_text}

    # This `PendingCloudwatchLogsExports` structure specifies pending
    # changes to which CloudWatch logs are enabled and which are disabled.
    member pending_cloudwatch_logs_exports : AWS::Neptune::PendingCloudwatchLogsExports, "PendingCloudwatchLogsExports",
      xml_read: {name: "PendingCloudwatchLogsExports", kind: :struct}

    define_shape_methods
  end

  class PromoteReadReplicaDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # Not supported.
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class PromoteReadReplicaDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::Neptune::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  # Provisioned IOPS not available in the specified Availability Zone.
  class ProvisionedIopsNotAvailableInAZFault < ServiceError
    query_error
  end

  # A range of integer values.
  class Range
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The minimum value in the range.
    member from : ::Int32, "From",
      xml_read: {name: "From", kind: :read_i32}

    # The maximum value in the range.
    member to : ::Int32, "To",
      xml_read: {name: "To", kind: :read_i32}

    # The step value for the range. For example, if you have a range of
    # 5,000 to 10,000, with a step value of 1,000, the valid values start at
    # 5,000 and step up by 1,000. Even though 7,500 is within the range, it
    # isn't a valid value for the range. The valid values are 5,000, 6,000,
    # 7,000, 8,000...
    member step : ::Int32, "Step",
      xml_read: {name: "Step", kind: :read_i32}

    define_shape_methods
  end

  class RebootDBInstanceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The DB instance identifier. This parameter is stored as a lowercase
    # string.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing DBInstance.
    member db_instance_identifier : ::String, "DBInstanceIdentifier", required: true,
      query: {key: "DBInstanceIdentifier", kind: :scalar}

    # When `true`, the reboot is conducted through a MultiAZ failover.
    #
    # Constraint: You can't specify `true` if the instance is not configured
    # for MultiAZ.
    member force_failover : ::Bool, "ForceFailover",
      query: {key: "ForceFailover", kind: :scalar}

    define_shape_methods
  end

  class RebootDBInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_instance : AWS::Neptune::DBInstance, "DBInstance",
      xml_read: {name: "DBInstance", kind: :struct}

    define_shape_methods
  end

  class RemoveFromGlobalClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the Neptune global database from which to detach the
    # specified Neptune DB cluster.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier", required: true,
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) identifying the cluster to be detached
    # from the Neptune global database cluster.
    member db_cluster_identifier : ::String, "DbClusterIdentifier", required: true,
      query: {key: "DbClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class RemoveFromGlobalClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_cluster : AWS::Neptune::GlobalCluster, "GlobalCluster",
      xml_read: {name: "GlobalCluster", kind: :struct}

    define_shape_methods
  end

  class RemoveRoleFromDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the DB cluster to disassociate the IAM role from.
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to disassociate from
    # the DB cluster, for example
    # `arn:aws:iam::123456789012:role/NeptuneAccessRole`.
    member role_arn : ::String, "RoleArn", required: true,
      query: {key: "RoleArn", kind: :scalar}

    # The name of the feature for the DB cluster that the IAM role is to be
    # disassociated from. For the list of supported feature names, see
    # DescribeDBEngineVersions.
    member feature_name : ::String, "FeatureName",
      query: {key: "FeatureName", kind: :scalar}

    define_shape_methods
  end

  class RemoveSourceIdentifierFromSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the event notification subscription you want to remove a
    # source identifier from.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    # **Required.**
    # The source identifier to be removed from the subscription, such as the
    # **DB instance identifier** for a DB instance or the name of a security
    # group.
    member source_identifier : ::String, "SourceIdentifier", required: true,
      query: {key: "SourceIdentifier", kind: :scalar}

    define_shape_methods
  end

  class RemoveSourceIdentifierFromSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member event_subscription : AWS::Neptune::EventSubscription, "EventSubscription",
      xml_read: {name: "EventSubscription", kind: :struct}

    define_shape_methods
  end

  class RemoveTagsFromResourceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Neptune resource that the tags are removed from. This value
    # is an Amazon Resource Name (ARN). For information about creating an
    # ARN, see [Constructing an Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/neptune/latest/UserGuide/tagging.ARN.html#tagging.ARN.Constructing).
    member resource_name : ::String, "ResourceName", required: true,
      query: {key: "ResourceName", kind: :scalar}

    # **Required.**
    # The tag key (name) of the tag to be removed.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  class ResetDBClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the DB cluster parameter group to reset.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName", required: true,
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # A value that is set to `true` to reset all parameters in the DB
    # cluster parameter group to their default values, and `false`
    # otherwise. You can't use this parameter if there is a list of
    # parameter names specified for the `Parameters` parameter.
    member reset_all_parameters : ::Bool, "ResetAllParameters",
      query: {key: "ResetAllParameters", kind: :scalar}

    # A list of parameter names in the DB cluster parameter group to reset
    # to the default values. You can't use this parameter if the
    # `ResetAllParameters` parameter is set to `true`.
    member parameters : ::Array(AWS::Neptune::Parameter), "Parameters",
      query: {key: "Parameters", kind: :list, member_name: "Parameter"}

    define_shape_methods
  end

  class ResetDBParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the DB parameter group.
    #
    # Constraints:
    #
    # - Must match the name of an existing DBParameterGroup.
    member db_parameter_group_name : ::String, "DBParameterGroupName", required: true,
      query: {key: "DBParameterGroupName", kind: :scalar}

    # Specifies whether (`true`) or not (`false`) to reset all parameters in
    # the DB parameter group to default values.
    #
    # Default: `true`
    member reset_all_parameters : ::Bool, "ResetAllParameters",
      query: {key: "ResetAllParameters", kind: :scalar}

    # To reset the entire DB parameter group, specify the `DBParameterGroup`
    # name and `ResetAllParameters` parameters. To reset specific
    # parameters, provide a list of the following: `ParameterName` and
    # `ApplyMethod`. A maximum of 20 parameters can be modified in a single
    # request.
    #
    # Valid Values (for Apply method): `pending-reboot`
    member parameters : ::Array(AWS::Neptune::Parameter), "Parameters",
      query: {key: "Parameters", kind: :list, member_name: "Parameter"}

    define_shape_methods
  end

  # The specified resource ID was not found.
  class ResourceNotFoundFault < ServiceError
    query_error
  end

  # Describes the pending maintenance actions for a resource.
  class ResourcePendingMaintenanceActions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ARN of the resource that has pending maintenance actions.
    member resource_identifier : ::String, "ResourceIdentifier",
      xml_read: {name: "ResourceIdentifier", kind: :read_text}

    # A list that provides details about the pending maintenance actions for
    # the resource.
    member pending_maintenance_action_details : ::Array(AWS::Neptune::PendingMaintenanceAction), "PendingMaintenanceActionDetails",
      xml_read: {name: "PendingMaintenanceActionDetails", kind: :list, elem: :struct}

    define_shape_methods
  end

  class RestoreDBClusterFromSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Provides the list of EC2 Availability Zones that instances in the
    # restored DB cluster can be created in.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      query: {key: "AvailabilityZones", kind: :list, member_name: "AvailabilityZone"}

    # **Required.**
    # The name of the DB cluster to create from the DB snapshot or DB
    # cluster snapshot. This parameter isn't case-sensitive.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens
    # - First character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    #
    # Example: `my-snapshot-id`
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # **Required.**
    # The identifier for the DB snapshot or DB cluster snapshot to restore
    # from.
    #
    # You can use either the name or the Amazon Resource Name (ARN) to
    # specify a DB cluster snapshot. However, you can use only the ARN to
    # specify a DB snapshot.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing Snapshot.
    member snapshot_identifier : ::String, "SnapshotIdentifier", required: true,
      query: {key: "SnapshotIdentifier", kind: :scalar}

    # **Required.**
    # The database engine to use for the new DB cluster.
    #
    # Default: The same as source
    #
    # Constraint: Must be compatible with the engine of the source
    member engine : ::String, "Engine", required: true,
      query: {key: "Engine", kind: :scalar}

    # The version of the database engine to use for the new DB cluster.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The port number on which the new DB cluster accepts connections.
    #
    # Constraints: Value must be `1150-65535`
    #
    # Default: The same port as the original DB cluster.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # The name of the DB subnet group to use for the new DB cluster.
    #
    # Constraints: If supplied, must match the name of an existing
    # DBSubnetGroup.
    #
    # Example: `mySubnetgroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # Not supported.
    member database_name : ::String, "DatabaseName",
      query: {key: "DatabaseName", kind: :scalar}

    # *(Not supported by Neptune)*
    member option_group_name : ::String, "OptionGroupName",
      query: {key: "OptionGroupName", kind: :scalar}

    # A list of VPC security groups that the new DB cluster will belong to.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # The tags to be assigned to the restored DB cluster.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # The Amazon KMS key identifier to use when restoring an encrypted DB
    # cluster from a DB snapshot or DB cluster snapshot.
    #
    # The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
    # encryption key. If you are restoring a DB cluster with the same Amazon
    # account that owns the KMS encryption key used to encrypt the new DB
    # cluster, then you can use the KMS key alias instead of the ARN for the
    # KMS encryption key.
    #
    # If you do not specify a value for the `KmsKeyId` parameter, then the
    # following will occur:
    #
    # - If the DB snapshot or DB cluster snapshot in `SnapshotIdentifier` is
    #   encrypted, then the restored DB cluster is encrypted using the KMS
    #   key that was used to encrypt the DB snapshot or DB cluster snapshot.
    # - If the DB snapshot or DB cluster snapshot in `SnapshotIdentifier` is
    #   not encrypted, then the restored DB cluster is not encrypted.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # True to enable mapping of Amazon Identity and Access Management (IAM)
    # accounts to database accounts, and otherwise false.
    #
    # Default: `false`
    member enable_iam_database_authentication : ::Bool, "EnableIAMDatabaseAuthentication",
      query: {key: "EnableIAMDatabaseAuthentication", kind: :scalar}

    # The list of logs that the restored DB cluster is to export to Amazon
    # CloudWatch Logs.
    member enable_cloudwatch_logs_exports : ::Array(::String), "EnableCloudwatchLogsExports",
      query: {key: "EnableCloudwatchLogsExports", kind: :list}

    # The name of the DB cluster parameter group to associate with the new
    # DB cluster.
    #
    # Constraints:
    #
    # - If supplied, must match the name of an existing
    #   DBClusterParameterGroup.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # A value that indicates whether the DB cluster has deletion protection
    # enabled. The database can't be deleted when deletion protection is
    # enabled. By default, deletion protection is disabled.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    # *If set to `true`, tags are copied to any snapshot of the restored DB
    # cluster that is created.*
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      query: {key: "CopyTagsToSnapshot", kind: :scalar}

    # Contains the scaling configuration of a Neptune Serverless DB cluster.
    #
    # For more information, see [Using Amazon Neptune
    # Serverless](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-serverless-using.html)
    # in the *Amazon Neptune User Guide*.
    member serverless_v2_scaling_configuration : AWS::Neptune::ServerlessV2ScalingConfiguration, "ServerlessV2ScalingConfiguration",
      query: {key: "ServerlessV2ScalingConfiguration", kind: :nested}

    # Specifies the storage type to be associated with the DB cluster.
    #
    # Valid values: `standard`, `iopt1`
    #
    # Default: `standard`
    member storage_type : ::String, "StorageType",
      query: {key: "StorageType", kind: :scalar}

    # The network type of the DB cluster.
    #
    # Valid Values:
    #
    # - **`IPV4`** – ( *the default* ) The DB cluster uses only IPv4
    #   addresses for communication.
    # - **`DUAL`** – The DB cluster uses both IPv4 and IPv6 addresses for
    #   communication. The DB subnet group associated with the cluster must
    #   support IPv6.
    member network_type : ::String, "NetworkType",
      query: {key: "NetworkType", kind: :scalar}

    define_shape_methods
  end

  class RestoreDBClusterFromSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::Neptune::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  class RestoreDBClusterToPointInTimeMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the new DB cluster to be created.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens
    # - First character must be a letter
    # - Cannot end with a hyphen or contain two consecutive hyphens
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # The type of restore to be performed. You can specify one of the
    # following values:
    #
    # - `full-copy` - The new DB cluster is restored as a full copy of the
    #   source DB cluster.
    # - `copy-on-write` - The new DB cluster is restored as a clone of the
    #   source DB cluster.
    #
    # If you don't specify a `RestoreType` value, then the new DB cluster is
    # restored as a full copy of the source DB cluster.
    member restore_type : ::String, "RestoreType",
      query: {key: "RestoreType", kind: :scalar}

    # **Required.**
    # The identifier of the source DB cluster from which to restore.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing DBCluster.
    member source_db_cluster_identifier : ::String, "SourceDBClusterIdentifier", required: true,
      query: {key: "SourceDBClusterIdentifier", kind: :scalar}

    # The date and time to restore the DB cluster to.
    #
    # Valid Values: Value must be a time in Universal Coordinated Time (UTC)
    # format
    #
    # Constraints:
    #
    # - Must be before the latest restorable time for the DB instance
    # - Must be specified if `UseLatestRestorableTime` parameter is not
    #   provided
    # - Cannot be specified if `UseLatestRestorableTime` parameter is true
    # - Cannot be specified if `RestoreType` parameter is `copy-on-write`
    #
    # Example: `2015-03-07T23:45:00Z`
    member restore_to_time : ::Time, "RestoreToTime",
      query: {key: "RestoreToTime", kind: :scalar}

    # A value that is set to `true` to restore the DB cluster to the latest
    # restorable backup time, and `false` otherwise.
    #
    # Default: `false`
    #
    # Constraints: Cannot be specified if `RestoreToTime` parameter is
    # provided.
    member use_latest_restorable_time : ::Bool, "UseLatestRestorableTime",
      query: {key: "UseLatestRestorableTime", kind: :scalar}

    # The port number on which the new DB cluster accepts connections.
    #
    # Constraints: Value must be `1150-65535`
    #
    # Default: The same port as the original DB cluster.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # The DB subnet group name to use for the new DB cluster.
    #
    # Constraints: If supplied, must match the name of an existing
    # DBSubnetGroup.
    #
    # Example: `mySubnetgroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # *(Not supported by Neptune)*
    member option_group_name : ::String, "OptionGroupName",
      query: {key: "OptionGroupName", kind: :scalar}

    # A list of VPC security groups that the new DB cluster belongs to.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # The tags to be applied to the restored DB cluster.
    member tags : ::Array(AWS::Neptune::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # The Amazon KMS key identifier to use when restoring an encrypted DB
    # cluster from an encrypted DB cluster.
    #
    # The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
    # encryption key. If you are restoring a DB cluster with the same Amazon
    # account that owns the KMS encryption key used to encrypt the new DB
    # cluster, then you can use the KMS key alias instead of the ARN for the
    # KMS encryption key.
    #
    # You can restore to a new DB cluster and encrypt the new DB cluster
    # with a KMS key that is different than the KMS key used to encrypt the
    # source DB cluster. The new DB cluster is encrypted with the KMS key
    # identified by the `KmsKeyId` parameter.
    #
    # If you do not specify a value for the `KmsKeyId` parameter, then the
    # following will occur:
    #
    # - If the DB cluster is encrypted, then the restored DB cluster is
    #   encrypted using the KMS key that was used to encrypt the source DB
    #   cluster.
    # - If the DB cluster is not encrypted, then the restored DB cluster is
    #   not encrypted.
    #
    # If `DBClusterIdentifier` refers to a DB cluster that is not encrypted,
    # then the restore request is rejected.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # True to enable mapping of Amazon Identity and Access Management (IAM)
    # accounts to database accounts, and otherwise false.
    #
    # Default: `false`
    member enable_iam_database_authentication : ::Bool, "EnableIAMDatabaseAuthentication",
      query: {key: "EnableIAMDatabaseAuthentication", kind: :scalar}

    # The list of logs that the restored DB cluster is to export to
    # CloudWatch Logs.
    member enable_cloudwatch_logs_exports : ::Array(::String), "EnableCloudwatchLogsExports",
      query: {key: "EnableCloudwatchLogsExports", kind: :list}

    # The name of the DB cluster parameter group to associate with the new
    # DB cluster.
    #
    # Constraints:
    #
    # - If supplied, must match the name of an existing
    #   DBClusterParameterGroup.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # A value that indicates whether the DB cluster has deletion protection
    # enabled. The database can't be deleted when deletion protection is
    # enabled. By default, deletion protection is disabled.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    # Contains the scaling configuration of a Neptune Serverless DB cluster.
    #
    # For more information, see [Using Amazon Neptune
    # Serverless](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-serverless-using.html)
    # in the *Amazon Neptune User Guide*.
    member serverless_v2_scaling_configuration : AWS::Neptune::ServerlessV2ScalingConfiguration, "ServerlessV2ScalingConfiguration",
      query: {key: "ServerlessV2ScalingConfiguration", kind: :nested}

    # Specifies the storage type to be associated with the DB cluster.
    #
    # Valid values: `standard`, `iopt1`
    #
    # Default: `standard`
    member storage_type : ::String, "StorageType",
      query: {key: "StorageType", kind: :scalar}

    # The network type of the DB cluster.
    #
    # Valid Values:
    #
    # - **`IPV4`** – ( *the default* ) The DB cluster uses only IPv4
    #   addresses for communication.
    # - **`DUAL`** – The DB cluster uses both IPv4 and IPv6 addresses for
    #   communication. The DB subnet group associated with the cluster must
    #   support IPv6.
    member network_type : ::String, "NetworkType",
      query: {key: "NetworkType", kind: :scalar}

    define_shape_methods
  end

  class RestoreDBClusterToPointInTimeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::Neptune::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  # The SNS topic is invalid.
  class SNSInvalidTopicFault < ServiceError
    query_error
  end

  # There is no SNS authorization.
  class SNSNoAuthorizationFault < ServiceError
    query_error
  end

  # The ARN of the SNS topic could not be found.
  class SNSTopicArnNotFoundFault < ServiceError
    query_error
  end

  # Specifies any Neptune Serverless properties or limits that differ
  # between serverless platform versions.
  class ServerlessV2FeaturesSupport
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the lower Neptune capacity unit (NCU) limit that a
    # serverless platform version supports.
    member min_capacity : ::Float64, "MinCapacity",
      xml_read: {name: "MinCapacity", kind: :read_f64}

    # Specifies the upper Neptune capacity unit (NCU) limit that a
    # serverless platform version supports.
    member max_capacity : ::Float64, "MaxCapacity",
      xml_read: {name: "MaxCapacity", kind: :read_f64}

    define_shape_methods
  end

  # This data type is used as a response element in the
  # `DescribeServerlessV2PlatformVersions` action. It describes the
  # properties of a specific Neptune Serverless platform version.
  #
  # For more information, see [Using Amazon Neptune
  # Serverless](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-serverless-using.html)
  # in the *Amazon Neptune User Guide*.
  class ServerlessV2PlatformVersionInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The version number of the serverless platform.
    member serverless_v2_platform_version : ::String, "ServerlessV2PlatformVersion",
      xml_read: {name: "ServerlessV2PlatformVersion", kind: :read_text}

    # The description of the serverless platform.
    member serverless_v2_platform_version_description : ::String, "ServerlessV2PlatformVersionDescription",
      xml_read: {name: "ServerlessV2PlatformVersionDescription", kind: :read_text}

    # The name of the database engine.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # Specifies any Neptune Serverless properties or limits that differ
    # between serverless platform versions. You can retrieve the platform
    # version of an existing DB cluster and check whether that version
    # supports certain serverless features before you attempt to use those
    # features.
    member serverless_v2_features_support : AWS::Neptune::ServerlessV2FeaturesSupport, "ServerlessV2FeaturesSupport",
      xml_read: {name: "ServerlessV2FeaturesSupport", kind: :struct}

    # The status of the serverless platform version. Valid statuses are the
    # following:
    #
    # - `enabled` - The platform version is in use.
    # - `disabled` - The platform version is not in use.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # Indicates whether this platform version is the default version for the
    # engine. The default platform version is the version used for new DB
    # clusters.
    member is_default : ::Bool, "IsDefault",
      xml_read: {name: "IsDefault", kind: :read_bool}

    define_shape_methods
  end

  # Contains the result of a successful invocation of the
  # `DescribeServerlessV2PlatformVersions` action.
  class ServerlessV2PlatformVersionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of ServerlessV2PlatformVersionInfo elements.
    member serverless_v2_platform_versions : ::Array(AWS::Neptune::ServerlessV2PlatformVersionInfo), "ServerlessV2PlatformVersions",
      xml_read: {name: "ServerlessV2PlatformVersions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the scaling configuration of a Neptune Serverless DB cluster.
  #
  # For more information, see [Using Amazon Neptune
  # Serverless](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-serverless-using.html)
  # in the *Amazon Neptune User Guide*.
  class ServerlessV2ScalingConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The minimum number of Neptune capacity units (NCUs) for a DB instance
    # in a Neptune Serverless cluster. You can specify NCU values in
    # half-step increments, such as 8, 8.5, 9, and so on.
    member min_capacity : ::Float64, "MinCapacity",
      query: {key: "MinCapacity", kind: :scalar}

    # The maximum number of Neptune capacity units (NCUs) for a DB instance
    # in a Neptune Serverless cluster. You can specify NCU values in
    # half-step increments, such as 40, 40.5, 41, and so on.
    member max_capacity : ::Float64, "MaxCapacity",
      query: {key: "MaxCapacity", kind: :scalar}

    define_shape_methods
  end

  # Shows the scaling configuration for a Neptune Serverless DB cluster.
  #
  # For more information, see [Using Amazon Neptune
  # Serverless](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-serverless-using.html)
  # in the *Amazon Neptune User Guide*.
  class ServerlessV2ScalingConfigurationInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The minimum number of Neptune capacity units (NCUs) for a DB instance
    # in a Neptune Serverless cluster. You can specify NCU values in
    # half-step increments, such as 8, 8.5, 9, and so on.
    member min_capacity : ::Float64, "MinCapacity",
      xml_read: {name: "MinCapacity", kind: :read_f64}

    # The maximum number of Neptune capacity units (NCUs) for a DB instance
    # in a Neptune Serverless cluster. You can specify NCU values in
    # half-step increments, such as 40, 40.5, 41, and so on.
    member max_capacity : ::Float64, "MaxCapacity",
      xml_read: {name: "MaxCapacity", kind: :read_f64}

    define_shape_methods
  end

  # You have exceeded the maximum number of accounts that you can share a
  # manual DB snapshot with.
  class SharedSnapshotQuotaExceededFault < ServiceError
    query_error
  end

  # Request would result in user exceeding the allowed number of DB
  # snapshots.
  class SnapshotQuotaExceededFault < ServiceError
    query_error
  end

  # The source could not be found.
  class SourceNotFoundFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::Neptune::SourceType, SourceType,
    {DbInstance, "db-instance", ""},
    {DbParameterGroup, "db-parameter-group", ""},
    {DbSecurityGroup, "db-security-group", ""},
    {DbSnapshot, "db-snapshot", ""},
    {DbCluster, "db-cluster", ""},
    {DbClusterSnapshot, "db-cluster-snapshot", ""},
  )

  class StartDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The DB cluster identifier of the Neptune DB cluster to be started.
    # This parameter is stored as a lowercase string.
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class StartDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::Neptune::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  class StopDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The DB cluster identifier of the Neptune DB cluster to be stopped.
    # This parameter is stored as a lowercase string.
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class StopDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::Neptune::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  # Request would result in user exceeding the allowed amount of storage
  # available across all DB instances.
  class StorageQuotaExceededFault < ServiceError
    query_error
  end

  # *StorageType* specified cannot be associated with the DB Instance.
  class StorageTypeNotSupportedFault < ServiceError
    query_error
  end

  # Specifies a subnet.
  #
  # This data type is used as a response element in the
  # DescribeDBSubnetGroups action.
  class Subnet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the identifier of the subnet.
    member subnet_identifier : ::String, "SubnetIdentifier",
      xml_read: {name: "SubnetIdentifier", kind: :read_text}

    # Specifies the EC2 Availability Zone that the subnet is in.
    member subnet_availability_zone : AWS::Neptune::AvailabilityZone, "SubnetAvailabilityZone",
      xml_read: {name: "SubnetAvailabilityZone", kind: :struct}

    # Specifies the status of the subnet.
    member subnet_status : ::String, "SubnetStatus",
      xml_read: {name: "SubnetStatus", kind: :read_text}

    define_shape_methods
  end

  # The DB subnet is already in use in the Availability Zone.
  class SubnetAlreadyInUse < ServiceError
    query_error
  end

  # This subscription already exists.
  class SubscriptionAlreadyExistFault < ServiceError
    query_error
  end

  # The designated subscription category could not be found.
  class SubscriptionCategoryNotFoundFault < ServiceError
    query_error
  end

  # The designated subscription could not be found.
  class SubscriptionNotFoundFault < ServiceError
    query_error
  end

  class SwitchoverGlobalClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the global database cluster to switch over. This
    # parameter isn't case-sensitive.
    #
    # Constraints: Must match the identifier of an existing global database
    # cluster.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier", required: true,
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the secondary Neptune DB cluster
    # that you want to promote to primary for the global database.
    member target_db_cluster_identifier : ::String, "TargetDbClusterIdentifier", required: true,
      query: {key: "TargetDbClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class SwitchoverGlobalClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_cluster : AWS::Neptune::GlobalCluster, "GlobalCluster",
      xml_read: {name: "GlobalCluster", kind: :struct}

    define_shape_methods
  end

  # Metadata assigned to an Amazon Neptune resource consisting of a
  # key-value pair.
  class Tag
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A key is the required name of the tag. The string value can be from 1
    # to 128 Unicode characters in length and can't be prefixed with `aws:`
    # or `rds:`. The string can only contain the set of Unicode letters,
    # digits, white-space, '_', '.', '/', '=', '+', '-' (Java regex:
    # "^([\\p{L}\\p{Z}\\p{N}_.:/=+\\-]*)$").
    member key : ::String, "Key",
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # A value is the optional value of the tag. The string value can be from
    # 1 to 256 Unicode characters in length and can't be prefixed with
    # `aws:` or `rds:`. The string can only contain the set of Unicode
    # letters, digits, white-space, '_', '.', '/', '=', '+', '-' (Java
    # regex: "^([\\p{L}\\p{Z}\\p{N}_.:/=+\\-]*)$").
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  class TagListMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # List of tags returned by the ListTagsForResource operation.
    member tag_list : ::Array(AWS::Neptune::Tag), "TagList",
      xml_read: {name: "TagList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # A time zone associated with a DBInstance.
  class Timezone
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the time zone.
    member timezone_name : ::String, "TimezoneName",
      xml_read: {name: "TimezoneName", kind: :read_text}

    define_shape_methods
  end

  # The version of the database engine that a DB instance can be upgraded
  # to.
  class UpgradeTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the upgrade target database engine.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The version number of the upgrade target database engine.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The version of the database engine that a DB instance can be upgraded
    # to.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # A value that indicates whether the target version is applied to any
    # source DB instances that have AutoMinorVersionUpgrade set to true.
    member auto_upgrade : ::Bool, "AutoUpgrade",
      xml_read: {name: "AutoUpgrade", kind: :read_bool}

    # A value that indicates whether a database engine is upgraded to a
    # major version.
    member is_major_version_upgrade : ::Bool, "IsMajorVersionUpgrade",
      xml_read: {name: "IsMajorVersionUpgrade", kind: :read_bool}

    # A value that indicates whether you can use Neptune global databases
    # with the target engine version.
    member supports_global_databases : ::Bool, "SupportsGlobalDatabases",
      xml_read: {name: "SupportsGlobalDatabases", kind: :read_bool}

    define_shape_methods
  end

  # Information about valid modifications that you can make to your DB
  # instance. Contains the result of a successful call to the
  # DescribeValidDBInstanceModifications action. You can use this
  # information when you call ModifyDBInstance.
  class ValidDBInstanceModificationsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Valid storage options for your DB instance.
    member storage : ::Array(AWS::Neptune::ValidStorageOptions), "Storage",
      xml_read: {name: "Storage", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Not applicable. In Neptune the storage type is managed at the DB Cluster
  # level.
  class ValidStorageOptions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Not applicable. In Neptune the storage type is managed at the DB
    # Cluster level.
    member storage_type : ::String, "StorageType",
      xml_read: {name: "StorageType", kind: :read_text}

    # Not applicable. In Neptune the storage type is managed at the DB
    # Cluster level.
    member storage_size : ::Array(AWS::Neptune::Range), "StorageSize",
      xml_read: {name: "StorageSize", kind: :list, elem: :struct}

    # Not applicable. In Neptune the storage type is managed at the DB
    # Cluster level.
    member provisioned_iops : ::Array(AWS::Neptune::Range), "ProvisionedIops",
      xml_read: {name: "ProvisionedIops", kind: :list, elem: :struct}

    # Not applicable. In Neptune the storage type is managed at the DB
    # Cluster level.
    member iops_to_storage_ratio : ::Array(AWS::Neptune::DoubleRange), "IopsToStorageRatio",
      xml_read: {name: "IopsToStorageRatio", kind: :list, elem: :struct}

    define_shape_methods
  end

  # This data type is used as a response element for queries on VPC security
  # group membership.
  class VpcSecurityGroupMembership
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the VPC security group.
    member vpc_security_group_id : ::String, "VpcSecurityGroupId",
      xml_read: {name: "VpcSecurityGroupId", kind: :read_text}

    # The status of the VPC security group.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end
end
