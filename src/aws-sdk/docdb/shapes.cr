require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DocDB
  # Represents the input to AddSourceIdentifierToSubscription.
  class AddSourceIdentifierToSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Amazon DocumentDB event notification subscription that
    # you want to add a source identifier to.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    # **Required.**
    # The identifier of the event source to be added:
    #
    # - If the source type is an instance, a `DBInstanceIdentifier` must be
    #   provided.
    # - If the source type is a security group, a `DBSecurityGroupName` must
    #   be provided.
    # - If the source type is a parameter group, a `DBParameterGroupName`
    #   must be provided.
    # - If the source type is a snapshot, a `DBSnapshotIdentifier` must be
    #   provided.
    member source_identifier : ::String, "SourceIdentifier", required: true,
      query: {key: "SourceIdentifier", kind: :scalar}

    define_shape_methods
  end

  class AddSourceIdentifierToSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member event_subscription : AWS::DocDB::EventSubscription, "EventSubscription",
      xml_read: {name: "EventSubscription", kind: :struct}

    define_shape_methods
  end

  # Represents the input to AddTagsToResource.
  class AddTagsToResourceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon DocumentDB resource that the tags are added to. This value
    # is an Amazon Resource Name .
    member resource_name : ::String, "ResourceName", required: true,
      query: {key: "ResourceName", kind: :scalar}

    # **Required.**
    # The tags to be assigned to the Amazon DocumentDB resource.
    member tags : ::Array(AWS::DocDB::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DocDB::ApplyMethod, ApplyMethod,
    {Immediate, "immediate", ""},
    {PendingReboot, "pending-reboot", ""},
  )

  # Represents the input to ApplyPendingMaintenanceAction.
  class ApplyPendingMaintenanceActionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that the pending
    # maintenance action applies to.
    member resource_identifier : ::String, "ResourceIdentifier", required: true,
      query: {key: "ResourceIdentifier", kind: :scalar}

    # **Required.**
    # The pending maintenance action to apply to this resource.
    #
    # Valid values: `system-update`, `db-upgrade`,
    # `serverless-platform-version-update`
    member apply_action : ::String, "ApplyAction", required: true,
      query: {key: "ApplyAction", kind: :scalar}

    # **Required.**
    # A value that specifies the type of opt-in request or undoes an opt-in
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

    member resource_pending_maintenance_actions : AWS::DocDB::ResourcePendingMaintenanceActions, "ResourcePendingMaintenanceActions",
      xml_read: {name: "ResourcePendingMaintenanceActions", kind: :struct}

    define_shape_methods
  end

  # The specified CIDR IP or Amazon EC2 security group isn't authorized for
  # the specified security group.
  #
  # Amazon DocumentDB also might not be authorized to perform necessary
  # actions on your behalf using IAM.
  class AuthorizationNotFoundFault < ServiceError
    query_error
  end

  # Information about an Availability Zone.
  class AvailabilityZone
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Availability Zone.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  # A certificate authority (CA) certificate for an Amazon Web Services
  # account.
  class Certificate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique key that identifies a certificate.
    #
    # Example: `rds-ca-2019`
    member certificate_identifier : ::String, "CertificateIdentifier",
      xml_read: {name: "CertificateIdentifier", kind: :read_text}

    # The type of the certificate.
    #
    # Example: `CA`
    member certificate_type : ::String, "CertificateType",
      xml_read: {name: "CertificateType", kind: :read_text}

    # The thumbprint of the certificate.
    member thumbprint : ::String, "Thumbprint",
      xml_read: {name: "Thumbprint", kind: :read_text}

    # The starting date-time from which the certificate is valid.
    #
    # Example: `2019-07-31T17:57:09Z`
    member valid_from : ::Time, "ValidFrom",
      xml_read: {name: "ValidFrom", kind: :read_time}

    # The date-time after which the certificate is no longer valid.
    #
    # Example: `2024-07-31T17:57:09Z`
    member valid_till : ::Time, "ValidTill",
      xml_read: {name: "ValidTill", kind: :read_time}

    # The Amazon Resource Name (ARN) for the certificate.
    #
    # Example: `arn:aws:rds:us-east-1::cert:rds-ca-2019`
    member certificate_arn : ::String, "CertificateArn",
      xml_read: {name: "CertificateArn", kind: :read_text}

    define_shape_methods
  end

  # Returns the details of the DB instance’s server certificate.
  #
  # For more information, see [Updating Your Amazon DocumentDB TLS
  # Certificates](https://docs.aws.amazon.com/documentdb/latest/devguide/ca_cert_rotation.html)
  # and [Encrypting Data in
  # Transit](https://docs.aws.amazon.com/documentdb/latest/devguide/security.encryption.ssl.html)
  # in the *Amazon DocumentDB Developer Guide*.
  class CertificateDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The CA identifier of the CA certificate used for the DB instance's
    # server certificate.
    member ca_identifier : ::String, "CAIdentifier",
      xml_read: {name: "CAIdentifier", kind: :read_text}

    # The expiration date of the DB instance’s server certificate.
    member valid_till : ::Time, "ValidTill",
      xml_read: {name: "ValidTill", kind: :read_time}

    define_shape_methods
  end

  class CertificateMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of certificates for this Amazon Web Services account.
    member certificates : ::Array(AWS::DocDB::Certificate), "Certificates",
      xml_read: {name: "Certificates", kind: :list, elem: :struct}

    # An optional pagination token provided if the number of records
    # retrieved is greater than `MaxRecords`. If this parameter is
    # specified, the marker specifies the next record in the list. Including
    # the value of `Marker` in the next call to `DescribeCertificates`
    # results in the next page of certificates.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # `CertificateIdentifier` doesn't refer to an existing certificate.
  class CertificateNotFoundFault < ServiceError
    query_error
  end

  # The configuration setting for the log types to be enabled for export to
  # Amazon CloudWatch Logs for a specific instance or cluster.
  #
  # The `EnableLogTypes` and `DisableLogTypes` arrays determine which logs
  # are exported (or not exported) to CloudWatch Logs. The values within
  # these arrays depend on the engine that is being used.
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

  # Contains the secret managed by Amazon DocumentDB in Amazon Web Services
  # Secrets Manager for the master user password.
  class ClusterMasterUserSecret
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the secret.
    member secret_arn : ::String, "SecretArn",
      xml_read: {name: "SecretArn", kind: :read_text}

    # The status of the secret.
    #
    # The possible status values include the following:
    #
    # - creating - The secret is being created.
    # - active - The secret is available for normal use and rotation.
    # - rotating - The secret is being rotated.
    # - impaired - The secret can be used to access database credentials,
    #   but it can't be rotated. A secret might have this status if, for
    #   example, permissions are changed so that Amazon DocumentDB can no
    #   longer access either the secret or the KMS key for the secret. When
    #   a secret has this status, you can correct the condition that caused
    #   the status. Alternatively, modify the instance to turn off automatic
    #   management of database credentials, and then modify the instance
    #   again to turn on automatic management of database credentials.
    member secret_status : ::String, "SecretStatus",
      xml_read: {name: "SecretStatus", kind: :read_text}

    # The Amazon Web Services KMS key identifier that is used to encrypt the
    # secret.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    define_shape_methods
  end

  # Represents the input to CopyDBClusterParameterGroup.
  class CopyDBClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier or Amazon Resource Name (ARN) for the source cluster
    # parameter group.
    #
    # Constraints:
    #
    # - Must specify a valid cluster parameter group.
    # - If the source cluster parameter group is in the same Amazon Web
    #   Services Region as the copy, specify a valid parameter group
    #   identifier; for example, `my-db-cluster-param-group`, or a valid
    #   ARN.
    # - If the source parameter group is in a different Amazon Web Services
    #   Region than the copy, specify a valid cluster parameter group ARN;
    #   for example,
    #   `arn:aws:rds:us-east-1:123456789012:sample-cluster:sample-parameter-group`.
    member source_db_cluster_parameter_group_identifier : ::String, "SourceDBClusterParameterGroupIdentifier", required: true,
      query: {key: "SourceDBClusterParameterGroupIdentifier", kind: :scalar}

    # **Required.**
    # The identifier for the copied cluster parameter group.
    #
    # Constraints:
    #
    # - Cannot be null, empty, or blank.
    # - Must contain from 1 to 255 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `my-cluster-param-group1`
    member target_db_cluster_parameter_group_identifier : ::String, "TargetDBClusterParameterGroupIdentifier", required: true,
      query: {key: "TargetDBClusterParameterGroupIdentifier", kind: :scalar}

    # **Required.**
    # A description for the copied cluster parameter group.
    member target_db_cluster_parameter_group_description : ::String, "TargetDBClusterParameterGroupDescription", required: true,
      query: {key: "TargetDBClusterParameterGroupDescription", kind: :scalar}

    # The tags that are to be assigned to the parameter group.
    member tags : ::Array(AWS::DocDB::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CopyDBClusterParameterGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_parameter_group : AWS::DocDB::DBClusterParameterGroup, "DBClusterParameterGroup",
      xml_read: {name: "DBClusterParameterGroup", kind: :struct}

    define_shape_methods
  end

  # Represents the input to CopyDBClusterSnapshot.
  class CopyDBClusterSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the cluster snapshot to copy. This parameter is not
    # case sensitive.
    #
    # Constraints:
    #
    # - Must specify a valid cluster snapshot in the *available* state.
    # - If the source cluster snapshot is in the same Amazon Web Services
    #   Region as the copy, specify a valid snapshot identifier.
    # - If the source cluster snapshot is in a different Amazon Web Services
    #   Region or owned by another Amazon Web Services account, specify the
    #   snapshot ARN.
    #
    # Example: `my-cluster-snapshot1`
    member source_db_cluster_snapshot_identifier : ::String, "SourceDBClusterSnapshotIdentifier", required: true,
      query: {key: "SourceDBClusterSnapshotIdentifier", kind: :scalar}

    # **Required.**
    # The identifier of the new cluster snapshot to create from the source
    # cluster snapshot. This parameter is not case sensitive.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `my-cluster-snapshot2`
    member target_db_cluster_snapshot_identifier : ::String, "TargetDBClusterSnapshotIdentifier", required: true,
      query: {key: "TargetDBClusterSnapshotIdentifier", kind: :scalar}

    # The KMS key ID for an encrypted cluster snapshot. The KMS key ID is
    # the Amazon Resource Name (ARN), KMS key identifier, or the KMS key
    # alias for the KMS encryption key.
    #
    # If you copy an encrypted cluster snapshot from your Amazon Web
    # Services account, you can specify a value for `KmsKeyId` to encrypt
    # the copy with a new KMS encryption key. If you don't specify a value
    # for `KmsKeyId`, then the copy of the cluster snapshot is encrypted
    # with the same KMS key as the source cluster snapshot.
    #
    # If you copy an encrypted cluster snapshot that is shared from another
    # Amazon Web Services account, then you must specify a value for
    # `KmsKeyId`.
    #
    # To copy an encrypted cluster snapshot to another Amazon Web Services
    # Region, set `KmsKeyId` to the KMS key ID that you want to use to
    # encrypt the copy of the cluster snapshot in the destination Region.
    # KMS encryption keys are specific to the Amazon Web Services Region
    # that they are created in, and you can't use encryption keys from one
    # Amazon Web Services Region in another Amazon Web Services Region.
    #
    # If you copy an unencrypted cluster snapshot and specify a value for
    # the `KmsKeyId` parameter, an error is returned.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # The URL that contains a Signature Version 4 signed request for
    # the`CopyDBClusterSnapshot` API action in the Amazon Web Services
    # Region that contains the source cluster snapshot to copy. You must use
    # the `PreSignedUrl` parameter when copying a cluster snapshot from
    # another Amazon Web Services Region.
    #
    # If you are using an Amazon Web Services SDK tool or the CLI, you can
    # specify `SourceRegion` (or `--source-region` for the CLI) instead of
    # specifying `PreSignedUrl` manually. Specifying `SourceRegion`
    # autogenerates a pre-signed URL that is a valid request for the
    # operation that can be executed in the source Amazon Web Services
    # Region.
    #
    # The presigned URL must be a valid request for the
    # `CopyDBClusterSnapshot` API action that can be executed in the source
    # Amazon Web Services Region that contains the cluster snapshot to be
    # copied. The presigned URL request must contain the following parameter
    # values:
    #
    # - `SourceRegion` - The ID of the region that contains the snapshot to
    #   be copied.
    # - `SourceDBClusterSnapshotIdentifier` - The identifier for the the
    #   encrypted cluster snapshot to be copied. This identifier must be in
    #   the Amazon Resource Name (ARN) format for the source Amazon Web
    #   Services Region. For example, if you are copying an encrypted
    #   cluster snapshot from the us-east-1 Amazon Web Services Region, then
    #   your `SourceDBClusterSnapshotIdentifier` looks something like the
    #   following:
    #   `arn:aws:rds:us-east-1:12345678012:sample-cluster:sample-cluster-snapshot`.
    # - `TargetDBClusterSnapshotIdentifier` - The identifier for the new
    #   cluster snapshot to be created. This parameter isn't case sensitive.
    member pre_signed_url : ::String, "PreSignedUrl",
      query: {key: "PreSignedUrl", kind: :scalar}

    # Set to `true` to copy all tags from the source cluster snapshot to the
    # target cluster snapshot, and otherwise `false`. The default is
    # `false`.
    member copy_tags : ::Bool, "CopyTags",
      query: {key: "CopyTags", kind: :scalar}

    # The tags to be assigned to the cluster snapshot.
    member tags : ::Array(AWS::DocDB::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CopyDBClusterSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_snapshot : AWS::DocDB::DBClusterSnapshot, "DBClusterSnapshot",
      xml_read: {name: "DBClusterSnapshot", kind: :struct}

    define_shape_methods
  end

  # Represents the input to CreateDBCluster.
  class CreateDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A list of Amazon EC2 Availability Zones that instances in the cluster
    # can be created in.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      query: {key: "AvailabilityZones", kind: :list, member_name: "AvailabilityZone"}

    # The number of days for which automated backups are retained. You must
    # specify a minimum value of 1.
    #
    # Default: 1
    #
    # Constraints:
    #
    # - Must be a value from 1 to 35.
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      query: {key: "BackupRetentionPeriod", kind: :scalar}

    # **Required.**
    # The cluster identifier. This parameter is stored as a lowercase
    # string.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `my-cluster`
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # The name of the cluster parameter group to associate with this
    # cluster.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # A list of EC2 VPC security groups to associate with this cluster.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # A subnet group to associate with this cluster.
    #
    # Constraints: Must match the name of an existing `DBSubnetGroup`. Must
    # not be default.
    #
    # Example: `mySubnetgroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # **Required.**
    # The name of the database engine to be used for this cluster.
    #
    # Valid values: `docdb`
    member engine : ::String, "Engine", required: true,
      query: {key: "Engine", kind: :scalar}

    # The version number of the database engine to use. Amazon DocumentDB
    # resolves the value of this parameter as follows:
    #
    # - If you omit this parameter or specify `8.0`, Amazon DocumentDB uses
    #   the newest available 8.0 minor version in the Amazon Web Services
    #   Region.
    # - If you specify `5.0`, Amazon DocumentDB uses the 5.0 long-term
    #   support (LTS) minor version. This resolution moves only when a new
    #   5.0 LTS minor version is declared.
    # - If you specify a fully qualified version, such as `8.0.1` or
    #   `5.0.2`, Amazon DocumentDB uses exactly that version.
    #
    # For production workloads, explicitly declare this parameter with a
    # fully qualified engine version rather than relying on resolution. A
    # fully qualified version keeps the engine version of the cluster
    # independent of the Amazon Web Services Region in which you create it
    # and of the minor versions that are available when the request is made.
    # This matters most for requests issued by scripts, automation,
    # infrastructure-as-code templates, and pinned SDK clients.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The port number on which the instances in the cluster accept
    # connections.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # The name of the master user for the cluster.
    #
    # Constraints:
    #
    # - Must be from 1 to 63 letters or numbers.
    # - The first character must be a letter.
    # - Cannot be a reserved word for the chosen database engine.
    member master_username : ::String, "MasterUsername",
      query: {key: "MasterUsername", kind: :scalar}

    # The password for the master database user. This password can contain
    # any printable ASCII character except forward slash (/), double quote
    # ("), or the "at" symbol (@).
    #
    # Constraints: Must contain from 8 to 100 characters.
    member master_user_password : ::String, "MasterUserPassword",
      query: {key: "MasterUserPassword", kind: :scalar}

    # The daily time range during which automated backups are created if
    # automated backups are enabled using the `BackupRetentionPeriod`
    # parameter.
    #
    # The default is a 30-minute window selected at random from an 8-hour
    # block of time for each Amazon Web Services Region.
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
    # block of time for each Amazon Web Services Region, occurring on a
    # random day of the week.
    #
    # Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun
    #
    # Constraints: Minimum 30-minute window.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # The tags to be assigned to the cluster.
    member tags : ::Array(AWS::DocDB::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # Specifies whether the cluster is encrypted.
    member storage_encrypted : ::Bool, "StorageEncrypted",
      query: {key: "StorageEncrypted", kind: :scalar}

    # The KMS key identifier for an encrypted cluster.
    #
    # The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
    # encryption key. If you are creating a cluster using the same Amazon
    # Web Services account that owns the KMS encryption key that is used to
    # encrypt the new cluster, you can use the KMS key alias instead of the
    # ARN for the KMS encryption key.
    #
    # If an encryption key is not specified in `KmsKeyId`:
    #
    # - If the `StorageEncrypted` parameter is `true`, Amazon DocumentDB
    #   uses your default encryption key.
    #
    # KMS creates the default encryption key for your Amazon Web Services
    # account. Your Amazon Web Services account has a different default
    # encryption key for each Amazon Web Services Regions.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # Not currently supported.
    member pre_signed_url : ::String, "PreSignedUrl",
      query: {key: "PreSignedUrl", kind: :scalar}

    # A list of log types that need to be enabled for exporting to Amazon
    # CloudWatch Logs. You can enable audit logs or profiler logs. For more
    # information, see [Auditing Amazon DocumentDB
    # Events](https://docs.aws.amazon.com/documentdb/latest/devguide/event-auditing.html)
    # and [Profiling Amazon DocumentDB
    # Operations](https://docs.aws.amazon.com/documentdb/latest/devguide/profiling.html).
    member enable_cloudwatch_logs_exports : ::Array(::String), "EnableCloudwatchLogsExports",
      query: {key: "EnableCloudwatchLogsExports", kind: :list}

    # Specifies whether this cluster can be deleted. If `DeletionProtection`
    # is enabled, the cluster cannot be deleted unless it is modified and
    # `DeletionProtection` is disabled. `DeletionProtection` protects
    # clusters from being accidentally deleted.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    # The cluster identifier of the new global cluster.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier",
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # The storage type to associate with the DB cluster.
    #
    # For information on storage types for Amazon DocumentDB clusters, see
    # Cluster storage configurations in the *Amazon DocumentDB Developer
    # Guide*.
    #
    # Valid values for storage type - `standard | iopt1`
    #
    # Default value is `standard`
    #
    # **Note:**
    #
    # When you create an Amazon DocumentDB cluster with the storage type set
    # to `iopt1`, the storage type is returned in the response. The storage
    # type isn't returned when you set it to `standard`.
    member storage_type : ::String, "StorageType",
      query: {key: "StorageType", kind: :scalar}

    # Contains the scaling configuration of an Amazon DocumentDB Serverless
    # cluster.
    member serverless_v2_scaling_configuration : AWS::DocDB::ServerlessV2ScalingConfiguration, "ServerlessV2ScalingConfiguration",
      query: {key: "ServerlessV2ScalingConfiguration", kind: :nested}

    # Specifies whether to manage the master user password with Amazon Web
    # Services Secrets Manager.
    #
    # Constraint: You can't manage the master user password with Amazon Web
    # Services Secrets Manager if `MasterUserPassword` is specified.
    member manage_master_user_password : ::Bool, "ManageMasterUserPassword",
      query: {key: "ManageMasterUserPassword", kind: :scalar}

    # The Amazon Web Services KMS key identifier to encrypt a secret that is
    # automatically generated and managed in Amazon Web Services Secrets
    # Manager. This setting is valid only if the master user password is
    # managed by Amazon DocumentDB in Amazon Web Services Secrets Manager
    # for the DB cluster.
    #
    # The Amazon Web Services KMS key identifier is the key ARN, key ID,
    # alias ARN, or alias name for the KMS key. To use a KMS key in a
    # different Amazon Web Services account, specify the key ARN or alias
    # ARN.
    #
    # If you don't specify `MasterUserSecretKmsKeyId`, then the
    # `aws/secretsmanager` KMS key is used to encrypt the secret. If the
    # secret is in a different Amazon Web Services account, then you can't
    # use the `aws/secretsmanager` KMS key to encrypt the secret, and you
    # must use a customer managed KMS key.
    #
    # There is a default KMS key for your Amazon Web Services account. Your
    # Amazon Web Services account has a different default KMS key for each
    # Amazon Web Services Region.
    member master_user_secret_kms_key_id : ::String, "MasterUserSecretKmsKeyId",
      query: {key: "MasterUserSecretKmsKeyId", kind: :scalar}

    # The network type of the cluster.
    #
    # The network type is determined by the `DBSubnetGroup` specified for
    # the cluster. A `DBSubnetGroup` can support only the IPv4 protocol or
    # the IPv4 and the IPv6 protocols (`DUAL`).
    #
    # For more information, see [DocumentDB clusters in a
    # VPC](https://docs.aws.amazon.com/documentdb/latest/devguide/vpc-clusters.html)
    # in the Amazon DocumentDB Developer Guide.
    #
    # Valid Values: `IPV4` | `DUAL`
    member network_type : ::String, "NetworkType",
      query: {key: "NetworkType", kind: :scalar}

    # Specifies whether to copy all tags from the DB cluster to snapshots of
    # the DB cluster. The default is not to copy them.
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      query: {key: "CopyTagsToSnapshot", kind: :scalar}

    define_shape_methods
  end

  # Represents the input of CreateDBClusterParameterGroup.
  class CreateDBClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cluster parameter group.
    #
    # Constraints:
    #
    # - Must not match the name of an existing `DBClusterParameterGroup`.
    #
    # **Note:**
    #
    # This value is stored as a lowercase string.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName", required: true,
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # **Required.**
    # The cluster parameter group family name.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily", required: true,
      query: {key: "DBParameterGroupFamily", kind: :scalar}

    # **Required.**
    # The description for the cluster parameter group.
    member description : ::String, "Description", required: true,
      query: {key: "Description", kind: :scalar}

    # The tags to be assigned to the cluster parameter group.
    member tags : ::Array(AWS::DocDB::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateDBClusterParameterGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_parameter_group : AWS::DocDB::DBClusterParameterGroup, "DBClusterParameterGroup",
      xml_read: {name: "DBClusterParameterGroup", kind: :struct}

    define_shape_methods
  end

  class CreateDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::DocDB::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  # Represents the input of CreateDBClusterSnapshot.
  class CreateDBClusterSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the cluster snapshot. This parameter is stored as a
    # lowercase string.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `my-cluster-snapshot1`
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier", required: true,
      query: {key: "DBClusterSnapshotIdentifier", kind: :scalar}

    # **Required.**
    # The identifier of the cluster to create a snapshot for. This parameter
    # is not case sensitive.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing `DBCluster`.
    #
    # Example: `my-cluster`
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # The tags to be assigned to the cluster snapshot.
    member tags : ::Array(AWS::DocDB::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateDBClusterSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_snapshot : AWS::DocDB::DBClusterSnapshot, "DBClusterSnapshot",
      xml_read: {name: "DBClusterSnapshot", kind: :struct}

    define_shape_methods
  end

  # Represents the input to CreateDBInstance.
  class CreateDBInstanceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The instance identifier. This parameter is stored as a lowercase
    # string.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `mydbinstance`
    member db_instance_identifier : ::String, "DBInstanceIdentifier", required: true,
      query: {key: "DBInstanceIdentifier", kind: :scalar}

    # **Required.**
    # The compute and memory capacity of the instance; for example,
    # `db.r5.large`.
    member db_instance_class : ::String, "DBInstanceClass", required: true,
      query: {key: "DBInstanceClass", kind: :scalar}

    # **Required.**
    # The name of the database engine to be used for this instance.
    #
    # Valid value: `docdb`
    member engine : ::String, "Engine", required: true,
      query: {key: "Engine", kind: :scalar}

    # The Amazon EC2 Availability Zone that the instance is created in.
    #
    # Default: A random, system-chosen Availability Zone in the endpoint's
    # Amazon Web Services Region.
    #
    # Example: `us-east-1d`
    member availability_zone : ::String, "AvailabilityZone",
      query: {key: "AvailabilityZone", kind: :scalar}

    # The time range each week during which system maintenance can occur, in
    # Universal Coordinated Time (UTC).
    #
    # Format: `ddd:hh24:mi-ddd:hh24:mi`
    #
    # The default is a 30-minute window selected at random from an 8-hour
    # block of time for each Amazon Web Services Region, occurring on a
    # random day of the week.
    #
    # Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun
    #
    # Constraints: Minimum 30-minute window.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # This parameter does not apply to Amazon DocumentDB. Amazon DocumentDB
    # does not perform minor version upgrades regardless of the value set.
    #
    # Default: `false`
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      query: {key: "AutoMinorVersionUpgrade", kind: :scalar}

    # The tags to be assigned to the instance. You can assign up to 10 tags
    # to an instance.
    member tags : ::Array(AWS::DocDB::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # **Required.**
    # The identifier of the cluster that the instance will belong to.
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # A value that indicates whether to copy tags from the DB instance to
    # snapshots of the DB instance. By default, tags are not copied.
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      query: {key: "CopyTagsToSnapshot", kind: :scalar}

    # A value that specifies the order in which an Amazon DocumentDB replica
    # is promoted to the primary instance after a failure of the existing
    # primary instance.
    #
    # Default: 1
    #
    # Valid values: 0-15
    member promotion_tier : ::Int32, "PromotionTier",
      query: {key: "PromotionTier", kind: :scalar}

    # A value that indicates whether to enable Performance Insights for the
    # DB Instance. For more information, see [Using Amazon Performance
    # Insights](https://docs.aws.amazon.com/documentdb/latest/devguide/performance-insights.html).
    member enable_performance_insights : ::Bool, "EnablePerformanceInsights",
      query: {key: "EnablePerformanceInsights", kind: :scalar}

    # The KMS key identifier for encryption of Performance Insights data.
    #
    # The KMS key identifier is the key ARN, key ID, alias ARN, or alias
    # name for the KMS key.
    #
    # If you do not specify a value for PerformanceInsightsKMSKeyId, then
    # Amazon DocumentDB uses your default KMS key. There is a default KMS
    # key for your Amazon Web Services account. Your Amazon Web Services
    # account has a different default KMS key for each Amazon Web Services
    # region.
    member performance_insights_kms_key_id : ::String, "PerformanceInsightsKMSKeyId",
      query: {key: "PerformanceInsightsKMSKeyId", kind: :scalar}

    # The CA certificate identifier to use for the DB instance's server
    # certificate.
    #
    # For more information, see [Updating Your Amazon DocumentDB TLS
    # Certificates](https://docs.aws.amazon.com/documentdb/latest/devguide/ca_cert_rotation.html)
    # and [Encrypting Data in
    # Transit](https://docs.aws.amazon.com/documentdb/latest/devguide/security.encryption.ssl.html)
    # in the *Amazon DocumentDB Developer Guide*.
    member ca_certificate_identifier : ::String, "CACertificateIdentifier",
      query: {key: "CACertificateIdentifier", kind: :scalar}

    define_shape_methods
  end

  class CreateDBInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_instance : AWS::DocDB::DBInstance, "DBInstance",
      xml_read: {name: "DBInstance", kind: :struct}

    define_shape_methods
  end

  # Represents the input to CreateDBSubnetGroup.
  class CreateDBSubnetGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name for the subnet group. This value is stored as a lowercase
    # string.
    #
    # Constraints: Must contain no more than 255 letters, numbers, periods,
    # underscores, spaces, or hyphens. Must not be default.
    #
    # Example: `mySubnetgroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName", required: true,
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # **Required.**
    # The description for the subnet group.
    member db_subnet_group_description : ::String, "DBSubnetGroupDescription", required: true,
      query: {key: "DBSubnetGroupDescription", kind: :scalar}

    # **Required.**
    # The Amazon EC2 subnet IDs for the subnet group.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true,
      query: {key: "SubnetIds", kind: :list, member_name: "SubnetIdentifier"}

    # The tags to be assigned to the subnet group.
    member tags : ::Array(AWS::DocDB::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateDBSubnetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_subnet_group : AWS::DocDB::DBSubnetGroup, "DBSubnetGroup",
      xml_read: {name: "DBSubnetGroup", kind: :struct}

    define_shape_methods
  end

  # Represents the input to CreateEventSubscription.
  class CreateEventSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the subscription.
    #
    # Constraints: The name must be fewer than 255 characters.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the SNS topic created for event
    # notification. Amazon SNS creates the ARN when you create a topic and
    # subscribe to it.
    member sns_topic_arn : ::String, "SnsTopicArn", required: true,
      query: {key: "SnsTopicArn", kind: :scalar}

    # The type of source that is generating the events. For example, if you
    # want to be notified of events generated by an instance, you would set
    # this parameter to `db-instance`. If this value is not specified, all
    # events are returned.
    #
    # Valid values: `db-instance`, `db-cluster`, `db-parameter-group`,
    # `db-security-group`, `db-cluster-snapshot`
    member source_type : ::String, "SourceType",
      query: {key: "SourceType", kind: :scalar}

    # A list of event categories for a `SourceType` that you want to
    # subscribe to.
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
    # - If `SourceIds` are provided, `SourceType` must also be provided.
    # - If the source type is an instance, a `DBInstanceIdentifier` must be
    #   provided.
    # - If the source type is a security group, a `DBSecurityGroupName` must
    #   be provided.
    # - If the source type is a parameter group, a `DBParameterGroupName`
    #   must be provided.
    # - If the source type is a snapshot, a `DBSnapshotIdentifier` must be
    #   provided.
    member source_ids : ::Array(::String), "SourceIds",
      query: {key: "SourceIds", kind: :list, member_name: "SourceId"}

    # A Boolean value; set to `true` to activate the subscription, set to
    # `false` to create the subscription but not active it.
    member enabled : ::Bool, "Enabled",
      query: {key: "Enabled", kind: :scalar}

    # The tags to be assigned to the event subscription.
    member tags : ::Array(AWS::DocDB::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    define_shape_methods
  end

  class CreateEventSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member event_subscription : AWS::DocDB::EventSubscription, "EventSubscription",
      xml_read: {name: "EventSubscription", kind: :struct}

    define_shape_methods
  end

  # Represents the input to CreateGlobalCluster.
  class CreateGlobalClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The cluster identifier of the new global cluster.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier", required: true,
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # The Amazon Resource Name (ARN) to use as the primary cluster of the
    # global cluster. This parameter is optional.
    member source_db_cluster_identifier : ::String, "SourceDBClusterIdentifier",
      query: {key: "SourceDBClusterIdentifier", kind: :scalar}

    # The name of the database engine to be used for this cluster.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # The engine version of the global cluster.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The deletion protection setting for the new global cluster. The global
    # cluster can't be deleted when deletion protection is enabled.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    # The name for your database of up to 64 alpha-numeric characters. If
    # you do not provide a name, Amazon DocumentDB will not create a
    # database in the global cluster you are creating.
    member database_name : ::String, "DatabaseName",
      query: {key: "DatabaseName", kind: :scalar}

    # The storage encryption setting for the new global cluster.
    member storage_encrypted : ::Bool, "StorageEncrypted",
      query: {key: "StorageEncrypted", kind: :scalar}

    define_shape_methods
  end

  class CreateGlobalClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_cluster : AWS::DocDB::GlobalCluster, "GlobalCluster",
      xml_read: {name: "GlobalCluster", kind: :struct}

    define_shape_methods
  end

  # Detailed information about a cluster.
  class DBCluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides the list of Amazon EC2 Availability Zones that instances in
    # the cluster can be created in.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :read_text}

    # Specifies the number of days for which automatic snapshots are
    # retained.
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      xml_read: {name: "BackupRetentionPeriod", kind: :read_i32}

    # Contains a user-supplied cluster identifier. This identifier is the
    # unique key that identifies a cluster.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      xml_read: {name: "DBClusterIdentifier", kind: :read_text}

    # Specifies the name of the cluster parameter group for the cluster.
    member db_cluster_parameter_group : ::String, "DBClusterParameterGroup",
      xml_read: {name: "DBClusterParameterGroup", kind: :read_text}

    # Specifies information on the subnet group that is associated with the
    # cluster, including the name, description, and subnets in the subnet
    # group.
    member db_subnet_group : ::String, "DBSubnetGroup",
      xml_read: {name: "DBSubnetGroup", kind: :read_text}

    # Specifies the current state of this cluster.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # Specifies the progress of the operation as a percentage.
    member percent_progress : ::String, "PercentProgress",
      xml_read: {name: "PercentProgress", kind: :read_text}

    # The earliest time to which a database can be restored with
    # point-in-time restore.
    member earliest_restorable_time : ::Time, "EarliestRestorableTime",
      xml_read: {name: "EarliestRestorableTime", kind: :read_time}

    # Specifies the connection endpoint for the primary instance of the
    # cluster.
    member endpoint : ::String, "Endpoint",
      xml_read: {name: "Endpoint", kind: :read_text}

    # The reader endpoint for the cluster. The reader endpoint for a cluster
    # load balances connections across the Amazon DocumentDB replicas that
    # are available in a cluster. As clients request new connections to the
    # reader endpoint, Amazon DocumentDB distributes the connection requests
    # among the Amazon DocumentDB replicas in the cluster. This
    # functionality can help balance your read workload across multiple
    # Amazon DocumentDB replicas in your cluster.
    #
    # If a failover occurs, and the Amazon DocumentDB replica that you are
    # connected to is promoted to be the primary instance, your connection
    # is dropped. To continue sending your read workload to other Amazon
    # DocumentDB replicas in the cluster, you can then reconnect to the
    # reader endpoint.
    member reader_endpoint : ::String, "ReaderEndpoint",
      xml_read: {name: "ReaderEndpoint", kind: :read_text}

    # Specifies whether the cluster has instances in multiple Availability
    # Zones.
    member multi_az : ::Bool, "MultiAZ",
      xml_read: {name: "MultiAZ", kind: :read_bool}

    # Provides the name of the database engine to be used for this cluster.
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

    # Contains the master user name for the cluster.
    member master_username : ::String, "MasterUsername",
      xml_read: {name: "MasterUsername", kind: :read_text}

    # Specifies the daily time range during which automated backups are
    # created if automated backups are enabled, as determined by the
    # `BackupRetentionPeriod`.
    member preferred_backup_window : ::String, "PreferredBackupWindow",
      xml_read: {name: "PreferredBackupWindow", kind: :read_text}

    # Specifies the weekly time range during which system maintenance can
    # occur, in Universal Coordinated Time (UTC).
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      xml_read: {name: "PreferredMaintenanceWindow", kind: :read_text}

    # Contains the identifier of the source cluster if this cluster is a
    # secondary cluster.
    member replication_source_identifier : ::String, "ReplicationSourceIdentifier",
      xml_read: {name: "ReplicationSourceIdentifier", kind: :read_text}

    # Contains one or more identifiers of the secondary clusters that are
    # associated with this cluster.
    member read_replica_identifiers : ::Array(::String), "ReadReplicaIdentifiers",
      xml_read: {name: "ReadReplicaIdentifiers", kind: :list, elem: :read_text}

    # Provides the list of instances that make up the cluster.
    member db_cluster_members : ::Array(AWS::DocDB::DBClusterMember), "DBClusterMembers",
      xml_read: {name: "DBClusterMembers", kind: :list, elem: :struct}

    # Provides a list of virtual private cloud (VPC) security groups that
    # the cluster belongs to.
    member vpc_security_groups : ::Array(AWS::DocDB::VpcSecurityGroupMembership), "VpcSecurityGroups",
      xml_read: {name: "VpcSecurityGroups", kind: :list, elem: :struct}

    # Specifies the ID that Amazon Route 53 assigns when you create a hosted
    # zone.
    member hosted_zone_id : ::String, "HostedZoneId",
      xml_read: {name: "HostedZoneId", kind: :read_text}

    # Specifies whether the cluster is encrypted.
    member storage_encrypted : ::Bool, "StorageEncrypted",
      xml_read: {name: "StorageEncrypted", kind: :read_bool}

    # If `StorageEncrypted` is `true`, the KMS key identifier for the
    # encrypted cluster.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # The Amazon Web Services Region-unique, immutable identifier for the
    # cluster. This identifier is found in CloudTrail log entries whenever
    # the KMS key for the cluster is accessed.
    member db_cluster_resource_id : ::String, "DbClusterResourceId",
      xml_read: {name: "DbClusterResourceId", kind: :read_text}

    # The Amazon Resource Name (ARN) for the cluster.
    member db_cluster_arn : ::String, "DBClusterArn",
      xml_read: {name: "DBClusterArn", kind: :read_text}

    # Provides a list of the Identity and Access Management (IAM) roles that
    # are associated with the cluster. (IAM) roles that are associated with
    # a cluster grant permission for the cluster to access other Amazon Web
    # Services services on your behalf.
    member associated_roles : ::Array(AWS::DocDB::DBClusterRole), "AssociatedRoles",
      xml_read: {name: "AssociatedRoles", kind: :list, elem: :struct}

    # Identifies the clone group to which the DB cluster is associated.
    member clone_group_id : ::String, "CloneGroupId",
      xml_read: {name: "CloneGroupId", kind: :read_text}

    # Specifies the time when the cluster was created, in Universal
    # Coordinated Time (UTC).
    member cluster_create_time : ::Time, "ClusterCreateTime",
      xml_read: {name: "ClusterCreateTime", kind: :read_time}

    # A list of log types that this cluster is configured to export to
    # Amazon CloudWatch Logs.
    member enabled_cloudwatch_logs_exports : ::Array(::String), "EnabledCloudwatchLogsExports",
      xml_read: {name: "EnabledCloudwatchLogsExports", kind: :list, elem: :read_text}

    # Specifies whether this cluster can be deleted. If `DeletionProtection`
    # is enabled, the cluster cannot be deleted unless it is modified and
    # `DeletionProtection` is disabled. `DeletionProtection` protects
    # clusters from being accidentally deleted.
    member deletion_protection : ::Bool, "DeletionProtection",
      xml_read: {name: "DeletionProtection", kind: :read_bool}

    # The next time you can modify the Amazon DocumentDB cluster to use the
    # iopt1 storage type.
    member io_optimized_next_allowed_modification_time : ::Time, "IOOptimizedNextAllowedModificationTime",
      xml_read: {name: "IOOptimizedNextAllowedModificationTime", kind: :read_time}

    # Storage type associated with your cluster
    #
    # For information on storage types for Amazon DocumentDB clusters, see
    # Cluster storage configurations in the *Amazon DocumentDB Developer
    # Guide*.
    #
    # Valid values for storage type - `standard | iopt1`
    #
    # Default value is `standard`
    member storage_type : ::String, "StorageType",
      xml_read: {name: "StorageType", kind: :read_text}

    # The scaling configuration of an Amazon DocumentDB Serverless cluster.
    member serverless_v2_scaling_configuration : AWS::DocDB::ServerlessV2ScalingConfigurationInfo, "ServerlessV2ScalingConfiguration",
      xml_read: {name: "ServerlessV2ScalingConfiguration", kind: :struct}

    # The version of the Amazon DocumentDB Serverless platform used by the
    # cluster.
    member serverless_v2_platform_version : ::String, "ServerlessV2PlatformVersion",
      xml_read: {name: "ServerlessV2PlatformVersion", kind: :read_text}

    # The secret managed by Amazon DocumentDB in Amazon Web Services Secrets
    # Manager for the master user password.
    member master_user_secret : AWS::DocDB::ClusterMasterUserSecret, "MasterUserSecret",
      xml_read: {name: "MasterUserSecret", kind: :struct}

    # The network type of the cluster.
    #
    # The network type is determined by the `DBSubnetGroup` specified for
    # the cluster. A `DBSubnetGroup` can support only the IPv4 protocol or
    # the IPv4 and the IPv6 protocols (`DUAL`).
    #
    # For more information, see [DocumentDB clusters in a
    # VPC](https://docs.aws.amazon.com/documentdb/latest/devguide/vpc-clusters.html)
    # in the Amazon DocumentDB Developer Guide.
    #
    # Valid Values: `IPV4` | `DUAL`
    member network_type : ::String, "NetworkType",
      xml_read: {name: "NetworkType", kind: :read_text}

    # Specifies whether to copy all tags from the DB cluster to snapshots of
    # the DB cluster. The default is not to copy them.
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      xml_read: {name: "CopyTagsToSnapshot", kind: :read_bool}

    define_shape_methods
  end

  # You already have a cluster with the given identifier.
  class DBClusterAlreadyExistsFault < ServiceError
    query_error
  end

  # Contains information about an instance that is part of a cluster.
  class DBClusterMember
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the instance identifier for this member of the cluster.
    member db_instance_identifier : ::String, "DBInstanceIdentifier",
      xml_read: {name: "DBInstanceIdentifier", kind: :read_text}

    # A value that is `true` if the cluster member is the primary instance
    # for the cluster and `false` otherwise.
    member is_cluster_writer : ::Bool, "IsClusterWriter",
      xml_read: {name: "IsClusterWriter", kind: :read_bool}

    # Specifies the status of the cluster parameter group for this member of
    # the DB cluster.
    member db_cluster_parameter_group_status : ::String, "DBClusterParameterGroupStatus",
      xml_read: {name: "DBClusterParameterGroupStatus", kind: :read_text}

    # A value that specifies the order in which an Amazon DocumentDB replica
    # is promoted to the primary instance after a failure of the existing
    # primary instance.
    member promotion_tier : ::Int32, "PromotionTier",
      xml_read: {name: "PromotionTier", kind: :read_i32}

    define_shape_methods
  end

  # Represents the output of DescribeDBClusters.
  class DBClusterMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of clusters.
    member db_clusters : ::Array(AWS::DocDB::DBCluster), "DBClusters",
      xml_read: {name: "DBClusters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # `DBClusterIdentifier` doesn't refer to an existing cluster.
  class DBClusterNotFoundFault < ServiceError
    query_error
  end

  # Detailed information about a cluster parameter group.
  class DBClusterParameterGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides the name of the cluster parameter group.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      xml_read: {name: "DBClusterParameterGroupName", kind: :read_text}

    # Provides the name of the parameter group family that this cluster
    # parameter group is compatible with.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily",
      xml_read: {name: "DBParameterGroupFamily", kind: :read_text}

    # Provides the customer-specified description for this cluster parameter
    # group.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The Amazon Resource Name (ARN) for the cluster parameter group.
    member db_cluster_parameter_group_arn : ::String, "DBClusterParameterGroupArn",
      xml_read: {name: "DBClusterParameterGroupArn", kind: :read_text}

    define_shape_methods
  end

  # Represents the output of DBClusterParameterGroup.
  class DBClusterParameterGroupDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides a list of parameters for the cluster parameter group.
    member parameters : ::Array(AWS::DocDB::Parameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # Contains the name of a cluster parameter group.
  class DBClusterParameterGroupNameMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of a cluster parameter group.
    #
    # Constraints:
    #
    # - Must be from 1 to 255 letters or numbers.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # **Note:**
    #
    # This value is stored as a lowercase string.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      xml_read: {name: "DBClusterParameterGroupName", kind: :read_text}

    define_shape_methods
  end

  # `DBClusterParameterGroupName` doesn't refer to an existing cluster
  # parameter group.
  class DBClusterParameterGroupNotFoundFault < ServiceError
    query_error
  end

  # Represents the output of DBClusterParameterGroups.
  class DBClusterParameterGroupsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of cluster parameter groups.
    member db_cluster_parameter_groups : ::Array(AWS::DocDB::DBClusterParameterGroup), "DBClusterParameterGroups",
      xml_read: {name: "DBClusterParameterGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The cluster can't be created because you have reached the maximum
  # allowed quota of clusters.
  class DBClusterQuotaExceededFault < ServiceError
    query_error
  end

  # Describes an Identity and Access Management (IAM) role that is
  # associated with a cluster.
  class DBClusterRole
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the IAMrole that is associated with
    # the DB cluster.
    member role_arn : ::String, "RoleArn",
      xml_read: {name: "RoleArn", kind: :read_text}

    # Describes the state of association between the IAMrole and the
    # cluster. The `Status` property returns one of the following values:
    #
    # - `ACTIVE` - The IAMrole ARN is associated with the cluster and can be
    #   used to access other Amazon Web Services services on your behalf.
    # - `PENDING` - The IAMrole ARN is being associated with the cluster.
    # - `INVALID` - The IAMrole ARN is associated with the cluster, but the
    #   cluster cannot assume the IAMrole to access other Amazon Web
    #   Services services on your behalf.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    define_shape_methods
  end

  # Detailed information about a cluster snapshot.
  class DBClusterSnapshot
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides the list of Amazon EC2 Availability Zones that instances in
    # the cluster snapshot can be restored in.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :read_text}

    # Specifies the identifier for the cluster snapshot.
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier",
      xml_read: {name: "DBClusterSnapshotIdentifier", kind: :read_text}

    # Specifies the cluster identifier of the cluster that this cluster
    # snapshot was created from.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      xml_read: {name: "DBClusterIdentifier", kind: :read_text}

    # Provides the time when the snapshot was taken, in UTC.
    member snapshot_create_time : ::Time, "SnapshotCreateTime",
      xml_read: {name: "SnapshotCreateTime", kind: :read_time}

    # Specifies the name of the database engine.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # Specifies the status of this cluster snapshot.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # Specifies the port that the cluster was listening on at the time of
    # the snapshot.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    # Provides the virtual private cloud (VPC) ID that is associated with
    # the cluster snapshot.
    member vpc_id : ::String, "VpcId",
      xml_read: {name: "VpcId", kind: :read_text}

    # Specifies the time when the cluster was created, in Universal
    # Coordinated Time (UTC).
    member cluster_create_time : ::Time, "ClusterCreateTime",
      xml_read: {name: "ClusterCreateTime", kind: :read_time}

    # Provides the master user name for the cluster snapshot.
    member master_username : ::String, "MasterUsername",
      xml_read: {name: "MasterUsername", kind: :read_text}

    # Provides the version of the database engine for this cluster snapshot.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # Provides the type of the cluster snapshot.
    member snapshot_type : ::String, "SnapshotType",
      xml_read: {name: "SnapshotType", kind: :read_text}

    # Specifies the percentage of the estimated data that has been
    # transferred.
    member percent_progress : ::Int32, "PercentProgress",
      xml_read: {name: "PercentProgress", kind: :read_i32}

    # Specifies whether the cluster snapshot is encrypted.
    member storage_encrypted : ::Bool, "StorageEncrypted",
      xml_read: {name: "StorageEncrypted", kind: :read_bool}

    # If `StorageEncrypted` is `true`, the KMS key identifier for the
    # encrypted cluster snapshot.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # The Amazon Resource Name (ARN) for the cluster snapshot.
    member db_cluster_snapshot_arn : ::String, "DBClusterSnapshotArn",
      xml_read: {name: "DBClusterSnapshotArn", kind: :read_text}

    # If the cluster snapshot was copied from a source cluster snapshot, the
    # ARN for the source cluster snapshot; otherwise, a null value.
    member source_db_cluster_snapshot_arn : ::String, "SourceDBClusterSnapshotArn",
      xml_read: {name: "SourceDBClusterSnapshotArn", kind: :read_text}

    # Storage type associated with your cluster snapshot
    #
    # For information on storage types for Amazon DocumentDB clusters, see
    # Cluster storage configurations in the *Amazon DocumentDB Developer
    # Guide*.
    #
    # Valid values for storage type - `standard | iopt1`
    #
    # Default value is `standard`
    member storage_type : ::String, "StorageType",
      xml_read: {name: "StorageType", kind: :read_text}

    define_shape_methods
  end

  # You already have a cluster snapshot with the given identifier.
  class DBClusterSnapshotAlreadyExistsFault < ServiceError
    query_error
  end

  # Contains the name and values of a manual cluster snapshot attribute.
  #
  # Manual cluster snapshot attributes are used to authorize other Amazon
  # Web Services accounts to restore a manual cluster snapshot.
  class DBClusterSnapshotAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the manual cluster snapshot attribute.
    #
    # The attribute named `restore` refers to the list of Amazon Web
    # Services accounts that have permission to copy or restore the manual
    # cluster snapshot.
    member attribute_name : ::String, "AttributeName",
      xml_read: {name: "AttributeName", kind: :read_text}

    # The values for the manual cluster snapshot attribute.
    #
    # If the `AttributeName` field is set to `restore`, then this element
    # returns a list of IDs of the Amazon Web Services accounts that are
    # authorized to copy or restore the manual cluster snapshot. If a value
    # of `all` is in the list, then the manual cluster snapshot is public
    # and available for any Amazon Web Services account to copy or restore.
    member attribute_values : ::Array(::String), "AttributeValues",
      xml_read: {name: "AttributeValues", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Detailed information about the attributes that are associated with a
  # cluster snapshot.
  class DBClusterSnapshotAttributesResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of the cluster snapshot that the attributes apply to.
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier",
      xml_read: {name: "DBClusterSnapshotIdentifier", kind: :read_text}

    # The list of attributes and values for the cluster snapshot.
    member db_cluster_snapshot_attributes : ::Array(AWS::DocDB::DBClusterSnapshotAttribute), "DBClusterSnapshotAttributes",
      xml_read: {name: "DBClusterSnapshotAttributes", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents the output of DescribeDBClusterSnapshots.
  class DBClusterSnapshotMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Provides a list of cluster snapshots.
    member db_cluster_snapshots : ::Array(AWS::DocDB::DBClusterSnapshot), "DBClusterSnapshots",
      xml_read: {name: "DBClusterSnapshots", kind: :list, elem: :struct}

    define_shape_methods
  end

  # `DBClusterSnapshotIdentifier` doesn't refer to an existing cluster
  # snapshot.
  class DBClusterSnapshotNotFoundFault < ServiceError
    query_error
  end

  # Detailed information about an engine version.
  class DBEngineVersion
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the database engine.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The version number of the database engine.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The name of the parameter group family for the database engine.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily",
      xml_read: {name: "DBParameterGroupFamily", kind: :read_text}

    # The description of the database engine.
    member db_engine_description : ::String, "DBEngineDescription",
      xml_read: {name: "DBEngineDescription", kind: :read_text}

    # The description of the database engine version.
    member db_engine_version_description : ::String, "DBEngineVersionDescription",
      xml_read: {name: "DBEngineVersionDescription", kind: :read_text}

    # A list of engine versions that this database engine version can be
    # upgraded to.
    member valid_upgrade_target : ::Array(AWS::DocDB::UpgradeTarget), "ValidUpgradeTarget",
      xml_read: {name: "ValidUpgradeTarget", kind: :list, elem: :struct}

    # The types of logs that the database engine has available for export to
    # Amazon CloudWatch Logs.
    member exportable_log_types : ::Array(::String), "ExportableLogTypes",
      xml_read: {name: "ExportableLogTypes", kind: :list, elem: :read_text}

    # A value that indicates whether the engine version supports exporting
    # the log types specified by `ExportableLogTypes` to CloudWatch Logs.
    member supports_log_exports_to_cloudwatch_logs : ::Bool, "SupportsLogExportsToCloudwatchLogs",
      xml_read: {name: "SupportsLogExportsToCloudwatchLogs", kind: :read_bool}

    # A list of the supported CA certificate identifiers.
    #
    # For more information, see [Updating Your Amazon DocumentDB TLS
    # Certificates](https://docs.aws.amazon.com/documentdb/latest/devguide/ca_cert_rotation.html)
    # and [Encrypting Data in
    # Transit](https://docs.aws.amazon.com/documentdb/latest/devguide/security.encryption.ssl.html)
    # in the *Amazon DocumentDB Developer Guide*.
    member supported_ca_certificate_identifiers : ::Array(::String), "SupportedCACertificateIdentifiers",
      xml_read: {name: "SupportedCACertificateIdentifiers", kind: :list, elem: :read_text}

    # Indicates whether the engine version supports rotating the server
    # certificate without rebooting the DB instance.
    member supports_certificate_rotation_without_restart : ::Bool, "SupportsCertificateRotationWithoutRestart",
      xml_read: {name: "SupportsCertificateRotationWithoutRestart", kind: :read_bool}

    # Specifies any Amazon DocumentDB Serverless properties or limits that
    # differ between Amazon DocumentDB engine versions. You can test the
    # values of this attribute when deciding which Amazon DocumentDB version
    # to use in a new or upgraded cluster. You can also retrieve the version
    # of an existing cluster and check whether that version supports certain
    # Amazon DocumentDB Serverless features before you attempt to use those
    # features.
    member serverless_v2_features_support : AWS::DocDB::ServerlessV2FeaturesSupport, "ServerlessV2FeaturesSupport",
      xml_read: {name: "ServerlessV2FeaturesSupport", kind: :struct}

    define_shape_methods
  end

  # Represents the output of DescribeDBEngineVersions.
  class DBEngineVersionMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Detailed information about one or more engine versions.
    member db_engine_versions : ::Array(AWS::DocDB::DBEngineVersion), "DBEngineVersions",
      xml_read: {name: "DBEngineVersions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Detailed information about an instance.
  class DBInstance
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Contains a user-provided database identifier. This identifier is the
    # unique key that identifies an instance.
    member db_instance_identifier : ::String, "DBInstanceIdentifier",
      xml_read: {name: "DBInstanceIdentifier", kind: :read_text}

    # Contains the name of the compute and memory capacity class of the
    # instance.
    member db_instance_class : ::String, "DBInstanceClass",
      xml_read: {name: "DBInstanceClass", kind: :read_text}

    # Provides the name of the database engine to be used for this instance.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # Specifies the current state of this database.
    member db_instance_status : ::String, "DBInstanceStatus",
      xml_read: {name: "DBInstanceStatus", kind: :read_text}

    # Specifies the connection endpoint.
    member endpoint : AWS::DocDB::Endpoint, "Endpoint",
      xml_read: {name: "Endpoint", kind: :struct}

    # Provides the date and time that the instance was created.
    member instance_create_time : ::Time, "InstanceCreateTime",
      xml_read: {name: "InstanceCreateTime", kind: :read_time}

    # Specifies the daily time range during which automated backups are
    # created if automated backups are enabled, as determined by the
    # `BackupRetentionPeriod`.
    member preferred_backup_window : ::String, "PreferredBackupWindow",
      xml_read: {name: "PreferredBackupWindow", kind: :read_text}

    # Specifies the number of days for which automatic snapshots are
    # retained.
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      xml_read: {name: "BackupRetentionPeriod", kind: :read_i32}

    # Provides a list of VPC security group elements that the instance
    # belongs to.
    member vpc_security_groups : ::Array(AWS::DocDB::VpcSecurityGroupMembership), "VpcSecurityGroups",
      xml_read: {name: "VpcSecurityGroups", kind: :list, elem: :struct}

    # Specifies the name of the Availability Zone that the instance is
    # located in.
    member availability_zone : ::String, "AvailabilityZone",
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # Specifies information on the subnet group that is associated with the
    # instance, including the name, description, and subnets in the subnet
    # group.
    member db_subnet_group : AWS::DocDB::DBSubnetGroup, "DBSubnetGroup",
      xml_read: {name: "DBSubnetGroup", kind: :struct}

    # Specifies the weekly time range during which system maintenance can
    # occur, in Universal Coordinated Time (UTC).
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      xml_read: {name: "PreferredMaintenanceWindow", kind: :read_text}

    # Specifies that changes to the instance are pending. This element is
    # included only when changes are pending. Specific changes are
    # identified by subelements.
    member pending_modified_values : AWS::DocDB::PendingModifiedValues, "PendingModifiedValues",
      xml_read: {name: "PendingModifiedValues", kind: :struct}

    # Specifies the latest time to which a database can be restored with
    # point-in-time restore.
    member latest_restorable_time : ::Time, "LatestRestorableTime",
      xml_read: {name: "LatestRestorableTime", kind: :read_time}

    # Indicates the database engine version.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # Does not apply. This parameter does not apply to Amazon DocumentDB.
    # Amazon DocumentDB does not perform minor version upgrades regardless
    # of the value set.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      xml_read: {name: "AutoMinorVersionUpgrade", kind: :read_bool}

    # Not supported. Amazon DocumentDB does not currently support public
    # endpoints. The value of `PubliclyAccessible` is always `false`.
    member publicly_accessible : ::Bool, "PubliclyAccessible",
      xml_read: {name: "PubliclyAccessible", kind: :read_bool}

    # The status of a read replica. If the instance is not a read replica,
    # this is blank.
    member status_infos : ::Array(AWS::DocDB::DBInstanceStatusInfo), "StatusInfos",
      xml_read: {name: "StatusInfos", kind: :list, elem: :struct}

    # Contains the name of the cluster that the instance is a member of if
    # the instance is a member of a cluster.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      xml_read: {name: "DBClusterIdentifier", kind: :read_text}

    # Specifies whether or not the instance is encrypted.
    member storage_encrypted : ::Bool, "StorageEncrypted",
      xml_read: {name: "StorageEncrypted", kind: :read_bool}

    # If `StorageEncrypted` is `true`, the KMS key identifier for the
    # encrypted instance.
    member kms_key_id : ::String, "KmsKeyId",
      xml_read: {name: "KmsKeyId", kind: :read_text}

    # The Amazon Web Services Region-unique, immutable identifier for the
    # instance. This identifier is found in CloudTrail log entries whenever
    # the KMS key for the instance is accessed.
    member dbi_resource_id : ::String, "DbiResourceId",
      xml_read: {name: "DbiResourceId", kind: :read_text}

    # The identifier of the CA certificate for this DB instance.
    member ca_certificate_identifier : ::String, "CACertificateIdentifier",
      xml_read: {name: "CACertificateIdentifier", kind: :read_text}

    # A value that indicates whether to copy tags from the DB instance to
    # snapshots of the DB instance. By default, tags are not copied.
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      xml_read: {name: "CopyTagsToSnapshot", kind: :read_bool}

    # A value that specifies the order in which an Amazon DocumentDB replica
    # is promoted to the primary instance after a failure of the existing
    # primary instance.
    member promotion_tier : ::Int32, "PromotionTier",
      xml_read: {name: "PromotionTier", kind: :read_i32}

    # The Amazon Resource Name (ARN) for the instance.
    member db_instance_arn : ::String, "DBInstanceArn",
      xml_read: {name: "DBInstanceArn", kind: :read_text}

    # A list of log types that this instance is configured to export to
    # CloudWatch Logs.
    member enabled_cloudwatch_logs_exports : ::Array(::String), "EnabledCloudwatchLogsExports",
      xml_read: {name: "EnabledCloudwatchLogsExports", kind: :list, elem: :read_text}

    # The details of the DB instance's server certificate.
    member certificate_details : AWS::DocDB::CertificateDetails, "CertificateDetails",
      xml_read: {name: "CertificateDetails", kind: :struct}

    # Set to `true` if Amazon RDS Performance Insights is enabled for the DB
    # instance, and otherwise `false`.
    member performance_insights_enabled : ::Bool, "PerformanceInsightsEnabled",
      xml_read: {name: "PerformanceInsightsEnabled", kind: :read_bool}

    # The KMS key identifier for encryption of Performance Insights data.
    # The KMS key ID is the Amazon Resource Name (ARN), KMS key identifier,
    # or the KMS key alias for the KMS encryption key.
    member performance_insights_kms_key_id : ::String, "PerformanceInsightsKMSKeyId",
      xml_read: {name: "PerformanceInsightsKMSKeyId", kind: :read_text}

    define_shape_methods
  end

  # You already have a instance with the given identifier.
  class DBInstanceAlreadyExistsFault < ServiceError
    query_error
  end

  # Represents the output of DescribeDBInstances.
  class DBInstanceMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Detailed information about one or more instances.
    member db_instances : ::Array(AWS::DocDB::DBInstance), "DBInstances",
      xml_read: {name: "DBInstances", kind: :list, elem: :struct}

    define_shape_methods
  end

  # `DBInstanceIdentifier` doesn't refer to an existing instance.
  class DBInstanceNotFoundFault < ServiceError
    query_error
  end

  # Provides a list of status information for an instance.
  class DBInstanceStatusInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # This value is currently "`read replication`."
    member status_type : ::String, "StatusType",
      xml_read: {name: "StatusType", kind: :read_text}

    # A Boolean value that is `true` if the instance is operating normally,
    # or `false` if the instance is in an error state.
    member normal : ::Bool, "Normal",
      xml_read: {name: "Normal", kind: :read_bool}

    # Status of the instance. For a `StatusType` of read replica, the values
    # can be `replicating`, error, `stopped`, or `terminated`.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # Details of the error if there is an error for the instance. If the
    # instance is not in an error state, this value is blank.
    member message : ::String, "Message",
      xml_read: {name: "Message", kind: :read_text}

    define_shape_methods
  end

  # A parameter group with the same name already exists.
  class DBParameterGroupAlreadyExistsFault < ServiceError
    query_error
  end

  # `DBParameterGroupName` doesn't refer to an existing parameter group.
  class DBParameterGroupNotFoundFault < ServiceError
    query_error
  end

  # This request would cause you to exceed the allowed number of parameter
  # groups.
  class DBParameterGroupQuotaExceededFault < ServiceError
    query_error
  end

  # `DBSecurityGroupName` doesn't refer to an existing security group.
  class DBSecurityGroupNotFoundFault < ServiceError
    query_error
  end

  # `DBSnapshotIdentifier` is already being used by an existing snapshot.
  class DBSnapshotAlreadyExistsFault < ServiceError
    query_error
  end

  # `DBSnapshotIdentifier` doesn't refer to an existing snapshot.
  class DBSnapshotNotFoundFault < ServiceError
    query_error
  end

  # Detailed information about a subnet group.
  class DBSubnetGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the subnet group.
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      xml_read: {name: "DBSubnetGroupName", kind: :read_text}

    # Provides the description of the subnet group.
    member db_subnet_group_description : ::String, "DBSubnetGroupDescription",
      xml_read: {name: "DBSubnetGroupDescription", kind: :read_text}

    # Provides the virtual private cloud (VPC) ID of the subnet group.
    member vpc_id : ::String, "VpcId",
      xml_read: {name: "VpcId", kind: :read_text}

    # Provides the status of the subnet group.
    member subnet_group_status : ::String, "SubnetGroupStatus",
      xml_read: {name: "SubnetGroupStatus", kind: :read_text}

    # Detailed information about one or more subnets within a subnet group.
    member subnets : ::Array(AWS::DocDB::Subnet), "Subnets",
      xml_read: {name: "Subnets", kind: :list, elem: :struct}

    # The Amazon Resource Name (ARN) for the DB subnet group.
    member db_subnet_group_arn : ::String, "DBSubnetGroupArn",
      xml_read: {name: "DBSubnetGroupArn", kind: :read_text}

    # The network type of the DB subnet group.
    #
    # Valid Values: `IPV4` | `DUAL`
    #
    # A `DBSubnetGroup` can support only the IPv4 protocol or the IPv4 and
    # the IPv6 protocols (DUAL).
    member supported_network_types : ::Array(::String), "SupportedNetworkTypes",
      xml_read: {name: "SupportedNetworkTypes", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # `DBSubnetGroupName` is already being used by an existing subnet group.
  class DBSubnetGroupAlreadyExistsFault < ServiceError
    query_error
  end

  # Subnets in the subnet group should cover at least two Availability Zones
  # unless there is only one Availability Zone.
  class DBSubnetGroupDoesNotCoverEnoughAZs < ServiceError
    query_error
  end

  # Represents the output of DescribeDBSubnetGroups.
  class DBSubnetGroupMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Detailed information about one or more subnet groups.
    member db_subnet_groups : ::Array(AWS::DocDB::DBSubnetGroup), "DBSubnetGroups",
      xml_read: {name: "DBSubnetGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  # `DBSubnetGroupName` doesn't refer to an existing subnet group.
  class DBSubnetGroupNotFoundFault < ServiceError
    query_error
  end

  # The request would cause you to exceed the allowed number of subnet
  # groups.
  class DBSubnetGroupQuotaExceededFault < ServiceError
    query_error
  end

  # The request would cause you to exceed the allowed number of subnets in a
  # subnet group.
  class DBSubnetQuotaExceededFault < ServiceError
    query_error
  end

  # The upgrade failed because a resource that the depends on can't be
  # modified.
  class DBUpgradeDependencyFailureFault < ServiceError
    query_error
  end

  # Represents the input to DeleteDBCluster.
  class DeleteDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The cluster identifier for the cluster to be deleted. This parameter
    # isn't case sensitive.
    #
    # Constraints:
    #
    # - Must match an existing `DBClusterIdentifier`.
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # Determines whether a final cluster snapshot is created before the
    # cluster is deleted. If `true` is specified, no cluster snapshot is
    # created. If `false` is specified, a cluster snapshot is created before
    # the DB cluster is deleted.
    #
    # **Note:**
    #
    # If `SkipFinalSnapshot` is `false`, you must specify a
    # `FinalDBSnapshotIdentifier` parameter.
    #
    # Default: `false`
    member skip_final_snapshot : ::Bool, "SkipFinalSnapshot",
      query: {key: "SkipFinalSnapshot", kind: :scalar}

    # The cluster snapshot identifier of the new cluster snapshot created
    # when `SkipFinalSnapshot` is set to `false`.
    #
    # **Note:**
    #
    # Specifying this parameter and also setting the `SkipFinalShapshot`
    # parameter to `true` results in an error.
    #
    # Constraints:
    #
    # - Must be from 1 to 255 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    member final_db_snapshot_identifier : ::String, "FinalDBSnapshotIdentifier",
      query: {key: "FinalDBSnapshotIdentifier", kind: :scalar}

    define_shape_methods
  end

  # Represents the input to DeleteDBClusterParameterGroup.
  class DeleteDBClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cluster parameter group.
    #
    # Constraints:
    #
    # - Must be the name of an existing cluster parameter group.
    # - You can't delete a default cluster parameter group.
    # - Cannot be associated with any clusters.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName", required: true,
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    define_shape_methods
  end

  class DeleteDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::DocDB::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  # Represents the input to DeleteDBClusterSnapshot.
  class DeleteDBClusterSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the cluster snapshot to delete.
    #
    # Constraints: Must be the name of an existing cluster snapshot in the
    # `available` state.
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier", required: true,
      query: {key: "DBClusterSnapshotIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DeleteDBClusterSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_snapshot : AWS::DocDB::DBClusterSnapshot, "DBClusterSnapshot",
      xml_read: {name: "DBClusterSnapshot", kind: :struct}

    define_shape_methods
  end

  # Represents the input to DeleteDBInstance.
  class DeleteDBInstanceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The instance identifier for the instance to be deleted. This parameter
    # isn't case sensitive.
    #
    # Constraints:
    #
    # - Must match the name of an existing instance.
    member db_instance_identifier : ::String, "DBInstanceIdentifier", required: true,
      query: {key: "DBInstanceIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DeleteDBInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_instance : AWS::DocDB::DBInstance, "DBInstance",
      xml_read: {name: "DBInstance", kind: :struct}

    define_shape_methods
  end

  # Represents the input to DeleteDBSubnetGroup.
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
    # Must match the name of an existing `DBSubnetGroup`. Must not be
    # default.
    #
    # Example: `mySubnetgroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName", required: true,
      query: {key: "DBSubnetGroupName", kind: :scalar}

    define_shape_methods
  end

  # Represents the input to DeleteEventSubscription.
  class DeleteEventSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Amazon DocumentDB event notification subscription that
    # you want to delete.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    define_shape_methods
  end

  class DeleteEventSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member event_subscription : AWS::DocDB::EventSubscription, "EventSubscription",
      xml_read: {name: "EventSubscription", kind: :struct}

    define_shape_methods
  end

  # Represents the input to DeleteGlobalCluster.
  class DeleteGlobalClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The cluster identifier of the global cluster being deleted.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier", required: true,
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DeleteGlobalClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_cluster : AWS::DocDB::GlobalCluster, "GlobalCluster",
      xml_read: {name: "GlobalCluster", kind: :struct}

    define_shape_methods
  end

  class DescribeCertificatesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The user-supplied certificate identifier. If this parameter is
    # specified, information for only the specified certificate is returned.
    # If this parameter is omitted, a list of up to `MaxRecords`
    # certificates is returned. This parameter is not case sensitive.
    #
    # Constraints
    #
    # - Must match an existing `CertificateIdentifier`.
    member certificate_identifier : ::String, "CertificateIdentifier",
      query: {key: "CertificateIdentifier", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints:
    #
    # - Minimum: 20
    # - Maximum: 100
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeCertificates` request. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # Represents the input to DescribeDBClusterParameterGroups.
  class DescribeDBClusterParameterGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of a specific cluster parameter group to return details for.
    #
    # Constraints:
    #
    # - If provided, must match the name of an existing
    #   `DBClusterParameterGroup`.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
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

    define_shape_methods
  end

  # Represents the input to DescribeDBClusterParameters.
  class DescribeDBClusterParametersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of a specific cluster parameter group to return parameter
    # details for.
    #
    # Constraints:
    #
    # - If provided, must match the name of an existing
    #   `DBClusterParameterGroup`.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName", required: true,
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # A value that indicates to return only parameters for a specific
    # source. Parameter sources can be `engine`, `service`, or `customer`.
    member source : ::String, "Source",
      query: {key: "Source", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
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

    define_shape_methods
  end

  # Represents the input to DescribeDBClusterSnapshotAttributes.
  class DescribeDBClusterSnapshotAttributesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier for the cluster snapshot to describe the attributes
    # for.
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier", required: true,
      query: {key: "DBClusterSnapshotIdentifier", kind: :scalar}

    define_shape_methods
  end

  class DescribeDBClusterSnapshotAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_snapshot_attributes_result : AWS::DocDB::DBClusterSnapshotAttributesResult, "DBClusterSnapshotAttributesResult",
      xml_read: {name: "DBClusterSnapshotAttributesResult", kind: :struct}

    define_shape_methods
  end

  # Represents the input to DescribeDBClusterSnapshots.
  class DescribeDBClusterSnapshotsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the cluster to retrieve the list of cluster snapshots for.
    # This parameter can't be used with the `DBClusterSnapshotIdentifier`
    # parameter. This parameter is not case sensitive.
    #
    # Constraints:
    #
    # - If provided, must match the identifier of an existing `DBCluster`.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # A specific cluster snapshot identifier to describe. This parameter
    # can't be used with the `DBClusterIdentifier` parameter. This value is
    # stored as a lowercase string.
    #
    # Constraints:
    #
    # - If provided, must match the identifier of an existing
    #   `DBClusterSnapshot`.
    # - If this identifier is for an automated snapshot, the `SnapshotType`
    #   parameter must also be specified.
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier",
      query: {key: "DBClusterSnapshotIdentifier", kind: :scalar}

    # The type of cluster snapshots to be returned. You can specify one of
    # the following values:
    #
    # - `automated` - Return all cluster snapshots that Amazon DocumentDB
    #   has automatically created for your Amazon Web Services account.
    # - `manual` - Return all cluster snapshots that you have manually
    #   created for your Amazon Web Services account.
    # - `shared` - Return all manual cluster snapshots that have been shared
    #   to your Amazon Web Services account.
    # - `public` - Return all cluster snapshots that have been marked as
    #   public.
    #
    # If you don't specify a `SnapshotType` value, then both automated and
    # manual cluster snapshots are returned. You can include shared cluster
    # snapshots with these results by setting the `IncludeShared` parameter
    # to `true`. You can include public cluster snapshots with these results
    # by setting the`IncludePublic` parameter to `true`.
    #
    # The `IncludeShared` and `IncludePublic` parameters don't apply for
    # `SnapshotType` values of `manual` or `automated`. The `IncludePublic`
    # parameter doesn't apply when `SnapshotType` is set to `shared`. The
    # `IncludeShared` parameter doesn't apply when `SnapshotType` is set to
    # `public`.
    member snapshot_type : ::String, "SnapshotType",
      query: {key: "SnapshotType", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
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

    # Set to `true` to include shared manual cluster snapshots from other
    # Amazon Web Services accounts that this Amazon Web Services account has
    # been given permission to copy or restore, and otherwise `false`. The
    # default is `false`.
    member include_shared : ::Bool, "IncludeShared",
      query: {key: "IncludeShared", kind: :scalar}

    # Set to `true` to include manual cluster snapshots that are public and
    # can be copied or restored by any Amazon Web Services account, and
    # otherwise `false`. The default is `false`.
    member include_public : ::Bool, "IncludePublic",
      query: {key: "IncludePublic", kind: :scalar}

    define_shape_methods
  end

  # Represents the input to DescribeDBClusters.
  class DescribeDBClustersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The user-provided cluster identifier. If this parameter is specified,
    # information from only the specific cluster is returned. This parameter
    # isn't case sensitive.
    #
    # Constraints:
    #
    # - If provided, must match an existing `DBClusterIdentifier`.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # A filter that specifies one or more clusters to describe.
    #
    # Supported filters:
    #
    # - `db-cluster-id` - Accepts cluster identifiers and cluster Amazon
    #   Resource Names (ARNs). The results list only includes information
    #   about the clusters identified by these ARNs.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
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

    define_shape_methods
  end

  # Represents the input to DescribeDBEngineVersions.
  class DescribeDBEngineVersionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The database engine to return.
    member engine : ::String, "Engine",
      query: {key: "Engine", kind: :scalar}

    # The database engine version to return.
    #
    # Example: `3.6.0`
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The name of a specific parameter group family to return details for.
    #
    # Constraints:
    #
    # - If provided, must match an existing `DBParameterGroupFamily`.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily",
      query: {key: "DBParameterGroupFamily", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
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

  # Represents the input to DescribeDBInstances.
  class DescribeDBInstancesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The user-provided instance identifier. If this parameter is specified,
    # information from only the specific instance is returned. This
    # parameter isn't case sensitive.
    #
    # Constraints:
    #
    # - If provided, must match the identifier of an existing `DBInstance`.
    member db_instance_identifier : ::String, "DBInstanceIdentifier",
      query: {key: "DBInstanceIdentifier", kind: :scalar}

    # A filter that specifies one or more instances to describe.
    #
    # Supported filters:
    #
    # - `db-cluster-id` - Accepts cluster identifiers and cluster Amazon
    #   Resource Names (ARNs). The results list includes only the
    #   information about the instances that are associated with the
    #   clusters that are identified by these ARNs.
    # - `db-instance-id` - Accepts instance identifiers and instance ARNs.
    #   The results list includes only the information about the instances
    #   that are identified by these ARNs.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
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

    define_shape_methods
  end

  # Represents the input to DescribeDBSubnetGroups.
  class DescribeDBSubnetGroupsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the subnet group to return details for.
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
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

    define_shape_methods
  end

  # Represents the input to DescribeEngineDefaultClusterParameters.
  class DescribeEngineDefaultClusterParametersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cluster parameter group family to return the engine
    # parameter information for.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily", required: true,
      query: {key: "DBParameterGroupFamily", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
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

    define_shape_methods
  end

  class DescribeEngineDefaultClusterParametersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member engine_defaults : AWS::DocDB::EngineDefaults, "EngineDefaults",
      xml_read: {name: "EngineDefaults", kind: :struct}

    define_shape_methods
  end

  # Represents the input to DescribeEventCategories.
  class DescribeEventCategoriesMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The type of source that is generating the events.
    #
    # Valid values: `db-instance`, `db-parameter-group`, `db-security-group`
    member source_type : ::String, "SourceType",
      query: {key: "SourceType", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    define_shape_methods
  end

  # Represents the input to DescribeEventSubscriptions.
  class DescribeEventSubscriptionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the Amazon DocumentDB event notification subscription that
    # you want to describe.
    member subscription_name : ::String, "SubscriptionName",
      query: {key: "SubscriptionName", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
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

    define_shape_methods
  end

  # Represents the input to DescribeEvents.
  class DescribeEventsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identifier of the event source for which events are returned. If
    # not specified, then all sources are included in the response.
    #
    # Constraints:
    #
    # - If `SourceIdentifier` is provided, `SourceType` must also be
    #   provided.
    # - If the source type is `DBInstance`, a `DBInstanceIdentifier` must be
    #   provided.
    # - If the source type is `DBSecurityGroup`, a `DBSecurityGroupName`
    #   must be provided.
    # - If the source type is `DBParameterGroup`, a `DBParameterGroupName`
    #   must be provided.
    # - If the source type is `DBSnapshot`, a `DBSnapshotIdentifier` must be
    #   provided.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    member source_identifier : ::String, "SourceIdentifier",
      query: {key: "SourceIdentifier", kind: :scalar}

    # The event source to retrieve events for. If no value is specified, all
    # events are returned.
    member source_type : (AWS::DocDB::SourceType | ::String), "SourceType",
      query: {key: "SourceType", kind: :scalar}

    # The beginning of the time interval to retrieve events for, specified
    # in ISO 8601 format.
    #
    # Example: 2009-07-08T18:00Z
    member start_time : ::Time, "StartTime",
      query: {key: "StartTime", kind: :scalar}

    # The end of the time interval for which to retrieve events, specified
    # in ISO 8601 format.
    #
    # Example: 2009-07-08T18:00Z
    member end_time : ::Time, "EndTime",
      query: {key: "EndTime", kind: :scalar}

    # The number of minutes to retrieve events for.
    #
    # Default: 60
    member duration : ::Int32, "Duration",
      query: {key: "Duration", kind: :scalar}

    # A list of event categories that trigger notifications for an event
    # notification subscription.
    member event_categories : ::Array(::String), "EventCategories",
      query: {key: "EventCategories", kind: :list, member_name: "EventCategory"}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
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

    define_shape_methods
  end

  class DescribeGlobalClustersMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The user-supplied cluster identifier. If this parameter is specified,
    # information from only the specific cluster is returned. This parameter
    # isn't case-sensitive.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier",
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # A filter that specifies one or more global DB clusters to describe.
    #
    # Supported filters: `db-cluster-id` accepts cluster identifiers and
    # cluster Amazon Resource Names (ARNs). The results list will only
    # include information about the clusters identified by these ARNs.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that you can
    # retrieve the remaining results.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    # An optional pagination token provided by a previous
    # `DescribeGlobalClusters` request. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # Represents the input to DescribeOrderableDBInstanceOptions.
  class DescribeOrderableDBInstanceOptionsMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the engine to retrieve instance options for.
    member engine : ::String, "Engine", required: true,
      query: {key: "Engine", kind: :scalar}

    # The engine version filter value. Specify this parameter to show only
    # the available offerings that match the specified engine version.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The instance class filter value. Specify this parameter to show only
    # the available offerings that match the specified instance class.
    member db_instance_class : ::String, "DBInstanceClass",
      query: {key: "DBInstanceClass", kind: :scalar}

    # The license model filter value. Specify this parameter to show only
    # the available offerings that match the specified license model.
    member license_model : ::String, "LicenseModel",
      query: {key: "LicenseModel", kind: :scalar}

    # The virtual private cloud (VPC) filter value. Specify this parameter
    # to show only the available VPC or non-VPC offerings.
    member vpc : ::Bool, "Vpc",
      query: {key: "Vpc", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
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

    define_shape_methods
  end

  # Represents the input to DescribePendingMaintenanceActions.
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
    # - `db-cluster-id` - Accepts cluster identifiers and cluster Amazon
    #   Resource Names (ARNs). The results list includes only pending
    #   maintenance actions for the clusters identified by these ARNs.
    # - `db-instance-id` - Accepts instance identifiers and instance ARNs.
    #   The results list includes only pending maintenance actions for the
    #   DB instances identified by these ARNs.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords",
      query: {key: "MaxRecords", kind: :scalar}

    define_shape_methods
  end

  # The input for the `DescribeServerlessV2PlatformVersions` operation.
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
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    # Specifies whether to return only the default platform versions for
    # each engine. The default platform version is the version used for new
    # DB clusters.
    member default_only : ::Bool, "DefaultOnly",
      query: {key: "DefaultOnly", kind: :scalar}

    # Specifies whether to also include platform versions that are no longer
    # in use. If you don't specify a value, the response includes only
    # active platform versions.
    member include_all : ::Bool, "IncludeAll",
      query: {key: "IncludeAll", kind: :scalar}

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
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

    define_shape_methods
  end

  # Network information for accessing a cluster or instance. Client programs
  # must specify a valid endpoint to access these Amazon DocumentDB
  # resources.
  class Endpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the DNS address of the instance.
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
  # `DescribeEngineDefaultClusterParameters` operation.
  class EngineDefaults
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cluster parameter group family to return the engine
    # parameter information for.
    member db_parameter_group_family : ::String, "DBParameterGroupFamily",
      xml_read: {name: "DBParameterGroupFamily", kind: :read_text}

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # The parameters of a particular cluster parameter group family.
    member parameters : ::Array(AWS::DocDB::Parameter), "Parameters",
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Detailed information about an event.
  class Event
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Provides the identifier for the source of the event.
    member source_identifier : ::String, "SourceIdentifier",
      xml_read: {name: "SourceIdentifier", kind: :read_text}

    # Specifies the source type for this event.
    member source_type : (AWS::DocDB::SourceType | ::String), "SourceType",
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

  # An event source type, accompanied by one or more event category names.
  class EventCategoriesMap
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The source type that the returned categories belong to.
    member source_type : ::String, "SourceType",
      xml_read: {name: "SourceType", kind: :read_text}

    # The event categories for the specified source type.
    member event_categories : ::Array(::String), "EventCategories",
      xml_read: {name: "EventCategories", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Represents the output of DescribeEventCategories.
  class EventCategoriesMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of event category maps.
    member event_categories_map_list : ::Array(AWS::DocDB::EventCategoriesMap), "EventCategoriesMapList",
      xml_read: {name: "EventCategoriesMapList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Detailed information about an event to which you have subscribed.
  class EventSubscription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Web Services customer account that is associated with the
    # Amazon DocumentDB event notification subscription.
    member customer_aws_id : ::String, "CustomerAwsId",
      xml_read: {name: "CustomerAwsId", kind: :read_text}

    # The Amazon DocumentDB event notification subscription ID.
    member cust_subscription_id : ::String, "CustSubscriptionId",
      xml_read: {name: "CustSubscriptionId", kind: :read_text}

    # The topic ARN of the Amazon DocumentDB event notification
    # subscription.
    member sns_topic_arn : ::String, "SnsTopicArn",
      xml_read: {name: "SnsTopicArn", kind: :read_text}

    # The status of the Amazon DocumentDB event notification subscription.
    #
    # Constraints:
    #
    # Can be one of the following: `creating`, `modifying`, `deleting`,
    # `active`, `no-permission`, `topic-not-exist`
    #
    # The `no-permission` status indicates that Amazon DocumentDB no longer
    # has permission to post to the SNS topic. The `topic-not-exist` status
    # indicates that the topic was deleted after the subscription was
    # created.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The time at which the Amazon DocumentDB event notification
    # subscription was created.
    member subscription_creation_time : ::String, "SubscriptionCreationTime",
      xml_read: {name: "SubscriptionCreationTime", kind: :read_text}

    # The source type for the Amazon DocumentDB event notification
    # subscription.
    member source_type : ::String, "SourceType",
      xml_read: {name: "SourceType", kind: :read_text}

    # A list of source IDs for the Amazon DocumentDB event notification
    # subscription.
    member source_ids_list : ::Array(::String), "SourceIdsList",
      xml_read: {name: "SourceIdsList", kind: :list, elem: :read_text}

    # A list of event categories for the Amazon DocumentDB event
    # notification subscription.
    member event_categories_list : ::Array(::String), "EventCategoriesList",
      xml_read: {name: "EventCategoriesList", kind: :list, elem: :read_text}

    # A Boolean value indicating whether the subscription is enabled. A
    # value of `true` indicates that the subscription is enabled.
    member enabled : ::Bool, "Enabled",
      xml_read: {name: "Enabled", kind: :read_bool}

    # The Amazon Resource Name (ARN) for the event subscription.
    member event_subscription_arn : ::String, "EventSubscriptionArn",
      xml_read: {name: "EventSubscriptionArn", kind: :read_text}

    define_shape_methods
  end

  # You have reached the maximum number of event subscriptions.
  class EventSubscriptionQuotaExceededFault < ServiceError
    query_error
  end

  # Represents the output of DescribeEventSubscriptions.
  class EventSubscriptionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of event subscriptions.
    member event_subscriptions_list : ::Array(AWS::DocDB::EventSubscription), "EventSubscriptionsList",
      xml_read: {name: "EventSubscriptionsList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents the output of DescribeEvents.
  class EventsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # Detailed information about one or more events.
    member events : ::Array(AWS::DocDB::Event), "Events",
      xml_read: {name: "Events", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents the input to FailoverDBCluster.
  class FailoverDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A cluster identifier to force a failover for. This parameter is not
    # case sensitive.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing `DBCluster`.
    member db_cluster_identifier : ::String, "DBClusterIdentifier",
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # The name of the instance to promote to the primary instance.
    #
    # You must specify the instance identifier for an Amazon DocumentDB
    # replica in the cluster. For example, `mydbcluster-replica1`.
    member target_db_instance_identifier : ::String, "TargetDBInstanceIdentifier",
      query: {key: "TargetDBInstanceIdentifier", kind: :scalar}

    define_shape_methods
  end

  class FailoverDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::DocDB::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  class FailoverGlobalClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the Amazon DocumentDB global cluster to apply this
    # operation. The identifier is the unique key assigned by the user when
    # the cluster is created. In other words, it's the name of the global
    # cluster.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing global cluster.
    # - Minimum length of 1. Maximum length of 255.
    #
    # Pattern: `[A-Za-z][0-9A-Za-z-:._]*`
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier", required: true,
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # **Required.**
    # The identifier of the secondary Amazon DocumentDB cluster that you
    # want to promote to the primary for the global cluster. Use the Amazon
    # Resource Name (ARN) for the identifier so that Amazon DocumentDB can
    # locate the cluster in its Amazon Web Services region.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing secondary cluster.
    # - Minimum length of 1. Maximum length of 255.
    #
    # Pattern: `[A-Za-z][0-9A-Za-z-:._]*`
    member target_db_cluster_identifier : ::String, "TargetDbClusterIdentifier", required: true,
      query: {key: "TargetDbClusterIdentifier", kind: :scalar}

    # Specifies whether to allow data loss for this global cluster
    # operation. Allowing data loss triggers a global failover operation.
    #
    # If you don't specify `AllowDataLoss`, the global cluster operation
    # defaults to a switchover.
    #
    # Constraints:
    #
    # - Can't be specified together with the `Switchover` parameter.
    member allow_data_loss : ::Bool, "AllowDataLoss",
      query: {key: "AllowDataLoss", kind: :scalar}

    # Specifies whether to switch over this global database cluster.
    #
    # Constraints:
    #
    # - Can't be specified together with the `AllowDataLoss` parameter.
    member switchover : ::Bool, "Switchover",
      query: {key: "Switchover", kind: :scalar}

    define_shape_methods
  end

  class FailoverGlobalClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_cluster : AWS::DocDB::GlobalCluster, "GlobalCluster",
      xml_read: {name: "GlobalCluster", kind: :struct}

    define_shape_methods
  end

  # Contains the state of scheduled or in-process operations on an Amazon
  # DocumentDB global cluster. This data type is empty unless a switchover
  # or failover operation is scheduled or is in progress on the global
  # cluster.
  class FailoverState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The current status of the global cluster. Possible values are as
    # follows:
    #
    # - **pending** – The service received a request to switch over or
    #   fail over the global cluster. The global cluster's primary cluster
    #   and the specified secondary cluster are being verified before the
    #   operation starts.
    # - **failing-over** – The chosen secondary cluster is being promoted
    #   to become the new primary cluster to fail over the global cluster.
    # - **cancelling** – The request to switch over or fail over the
    #   global cluster was cancelled and the primary cluster and the
    #   selected secondary cluster are returning to their previous states.
    member status : (AWS::DocDB::FailoverStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The Amazon Resource Name (ARN) of the Amazon DocumentDB cluster that
    # is currently being demoted, and which is associated with this state.
    member from_db_cluster_arn : ::String, "FromDbClusterArn",
      xml_read: {name: "FromDbClusterArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Amazon DocumentDB cluster that
    # is currently being promoted, and which is associated with this state.
    member to_db_cluster_arn : ::String, "ToDbClusterArn",
      xml_read: {name: "ToDbClusterArn", kind: :read_text}

    # Indicates whether the operation is a global switchover or a global
    # failover. If data loss is allowed, then the operation is a global
    # failover. Otherwise, it's a switchover.
    member is_data_loss_allowed : ::Bool, "IsDataLossAllowed",
      xml_read: {name: "IsDataLossAllowed", kind: :read_bool}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DocDB::FailoverStatus, FailoverStatus,
    {Pending, "pending", ""},
    {FailingOver, "failing-over", ""},
    {Cancelling, "cancelling", ""},
  )

  # A named set of filter values, used to return a more specific list of
  # results. You can use a filter to match a set of resources by specific
  # criteria, such as IDs.
  #
  # Wildcards are not supported in filters.
  class Filter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the filter. Filter names are case sensitive.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar}

    # **Required.**
    # One or more filter values. Filter values are case sensitive.
    member values : ::Array(::String), "Values", required: true,
      query: {key: "Values", kind: :list, member_name: "Value"}

    define_shape_methods
  end

  # A data type representing an Amazon DocumentDB global cluster.
  class GlobalCluster
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Contains a user-supplied global cluster identifier. This identifier is
    # the unique key that identifies a global cluster.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier",
      xml_read: {name: "GlobalClusterIdentifier", kind: :read_text}

    # The Amazon Web Services RegionRegion-unique, immutable identifier for
    # the global database cluster. This identifier is found in CloudTrail
    # log entries whenever the KMS customer master key (CMK) for the cluster
    # is accessed.
    member global_cluster_resource_id : ::String, "GlobalClusterResourceId",
      xml_read: {name: "GlobalClusterResourceId", kind: :read_text}

    # The Amazon Resource Name (ARN) for the global cluster.
    member global_cluster_arn : ::String, "GlobalClusterArn",
      xml_read: {name: "GlobalClusterArn", kind: :read_text}

    # Specifies the current state of this global cluster.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # The Amazon DocumentDB database engine used by the global cluster.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # Indicates the database engine version.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The default database name within the new global cluster.
    member database_name : ::String, "DatabaseName",
      xml_read: {name: "DatabaseName", kind: :read_text}

    # The storage encryption setting for the global cluster.
    member storage_encrypted : ::Bool, "StorageEncrypted",
      xml_read: {name: "StorageEncrypted", kind: :read_bool}

    # The deletion protection setting for the new global cluster.
    member deletion_protection : ::Bool, "DeletionProtection",
      xml_read: {name: "DeletionProtection", kind: :read_bool}

    # The list of cluster IDs for secondary clusters within the global
    # cluster. Currently limited to one item.
    member global_cluster_members : ::Array(AWS::DocDB::GlobalClusterMember), "GlobalClusterMembers",
      xml_read: {name: "GlobalClusterMembers", kind: :list, elem: :struct}

    # A data object containing all properties for the current state of an
    # in-process or pending switchover or failover process for this global
    # cluster. This object is empty unless the `SwitchoverGlobalCluster` or
    # `FailoverGlobalCluster` operation was called on this global cluster.
    member failover_state : AWS::DocDB::FailoverState, "FailoverState",
      xml_read: {name: "FailoverState", kind: :struct}

    # A list of global cluster tags.
    member tag_list : ::Array(AWS::DocDB::Tag), "TagList",
      xml_read: {name: "TagList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The `GlobalClusterIdentifier` already exists. Choose a new global
  # cluster identifier (unique name) to create a new global cluster.
  class GlobalClusterAlreadyExistsFault < ServiceError
    query_error
  end

  # A data structure with information about any primary and secondary
  # clusters associated with an Amazon DocumentDB global clusters.
  class GlobalClusterMember
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) for each Amazon DocumentDB cluster.
    member db_cluster_arn : ::String, "DBClusterArn",
      xml_read: {name: "DBClusterArn", kind: :read_text}

    # The Amazon Resource Name (ARN) for each read-only secondary cluster
    # associated with the Amazon DocumentDB global cluster.
    member readers : ::Array(::String), "Readers",
      xml_read: {name: "Readers", kind: :list, elem: :read_text}

    # Specifies whether the Amazon DocumentDB cluster is the primary cluster
    # (that is, has read-write capability) for the Amazon DocumentDB global
    # cluster with which it is associated.
    member is_writer : ::Bool, "IsWriter",
      xml_read: {name: "IsWriter", kind: :read_bool}

    # The status of synchronization of each Amazon DocumentDB cluster in the
    # global cluster.
    member synchronization_status : (AWS::DocDB::GlobalClusterMemberSynchronizationStatus | ::String), "SynchronizationStatus",
      xml_read: {name: "SynchronizationStatus", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DocDB::GlobalClusterMemberSynchronizationStatus, GlobalClusterMemberSynchronizationStatus,
    {Connected, "connected", ""},
    {PendingResync, "pending-resync", ""},
  )

  # The `GlobalClusterIdentifier` doesn't refer to an existing global
  # cluster.
  class GlobalClusterNotFoundFault < ServiceError
    query_error
  end

  # The number of global clusters for this account is already at the maximum
  # allowed.
  class GlobalClusterQuotaExceededFault < ServiceError
    query_error
  end

  class GlobalClustersMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    member global_clusters : ::Array(AWS::DocDB::GlobalCluster), "GlobalClusters",
      xml_read: {name: "GlobalClusters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The request would cause you to exceed the allowed number of instances.
  class InstanceQuotaExceededFault < ServiceError
    query_error
  end

  # The cluster doesn't have enough capacity for the current operation.
  class InsufficientDBClusterCapacityFault < ServiceError
    query_error
  end

  # The specified instance class isn't available in the specified
  # Availability Zone.
  class InsufficientDBInstanceCapacityFault < ServiceError
    query_error
  end

  # There is not enough storage available for the current action. You might
  # be able to resolve this error by updating your subnet group to use
  # different Availability Zones that have more storage available.
  class InsufficientStorageClusterCapacityFault < ServiceError
    query_error
  end

  # The provided value isn't a valid cluster snapshot state.
  class InvalidDBClusterSnapshotStateFault < ServiceError
    query_error
  end

  # The cluster isn't in a valid state.
  class InvalidDBClusterStateFault < ServiceError
    query_error
  end

  # The specified instance isn't in the *available* state.
  class InvalidDBInstanceStateFault < ServiceError
    query_error
  end

  # The parameter group is in use, or it is in a state that is not valid. If
  # you are trying to delete the parameter group, you can't delete it when
  # the parameter group is in this state.
  class InvalidDBParameterGroupStateFault < ServiceError
    query_error
  end

  # The state of the security group doesn't allow deletion.
  class InvalidDBSecurityGroupStateFault < ServiceError
    query_error
  end

  # The state of the snapshot doesn't allow deletion.
  class InvalidDBSnapshotStateFault < ServiceError
    query_error
  end

  # The subnet group can't be deleted because it's in use.
  class InvalidDBSubnetGroupStateFault < ServiceError
    query_error
  end

  # The subnet isn't in the *available* state.
  class InvalidDBSubnetStateFault < ServiceError
    query_error
  end

  # Someone else might be modifying a subscription. Wait a few seconds, and
  # try again.
  class InvalidEventSubscriptionStateFault < ServiceError
    query_error
  end

  # The requested operation can't be performed while the cluster is in this
  # state.
  class InvalidGlobalClusterStateFault < ServiceError
    query_error
  end

  # You cannot restore from a virtual private cloud (VPC) backup to a
  # non-VPC DB instance.
  class InvalidRestoreFault < ServiceError
    query_error
  end

  # The requested subnet is not valid, or multiple subnets were requested
  # that are not all in a common virtual private cloud (VPC).
  class InvalidSubnet < ServiceError
    query_error
  end

  # The subnet group doesn't cover all Availability Zones after it is
  # created because of changes that were made.
  class InvalidVPCNetworkStateFault < ServiceError
    query_error
  end

  # An error occurred when accessing an KMS key.
  class KMSKeyNotAccessibleFault < ServiceError
    query_error
  end

  # Represents the input to ListTagsForResource.
  class ListTagsForResourceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon DocumentDB resource with tags to be listed. This value is
    # an Amazon Resource Name (ARN).
    member resource_name : ::String, "ResourceName", required: true,
      query: {key: "ResourceName", kind: :scalar}

    # This parameter is not currently supported.
    member filters : ::Array(AWS::DocDB::Filter), "Filters",
      query: {key: "Filters", kind: :list, member_name: "Filter"}

    define_shape_methods
  end

  # Represents the input to ModifyDBCluster.
  class ModifyDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The cluster identifier for the cluster that is being modified. This
    # parameter is not case sensitive.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing `DBCluster`.
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # The new cluster identifier for the cluster when renaming a cluster.
    # This value is stored as a lowercase string.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `my-cluster2`
    member new_db_cluster_identifier : ::String, "NewDBClusterIdentifier",
      query: {key: "NewDBClusterIdentifier", kind: :scalar}

    # A value that specifies whether the changes in this request and any
    # pending changes are asynchronously applied as soon as possible,
    # regardless of the `PreferredMaintenanceWindow` setting for the
    # cluster. If this parameter is set to `false`, changes to the cluster
    # are applied during the next maintenance window.
    #
    # The `ApplyImmediately` parameter affects only the
    # `NewDBClusterIdentifier` and `MasterUserPassword` values. If you set
    # this parameter value to `false`, the changes to the
    # `NewDBClusterIdentifier` and `MasterUserPassword` values are applied
    # during the next maintenance window. All other changes are applied
    # immediately, regardless of the value of the `ApplyImmediately`
    # parameter.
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
    # - Must be a value from 1 to 35.
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      query: {key: "BackupRetentionPeriod", kind: :scalar}

    # The name of the cluster parameter group to use for the cluster.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # A list of virtual private cloud (VPC) security groups that the cluster
    # will belong to.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # The port number on which the cluster accepts connections.
    #
    # Constraints: Must be a value from `1150` to `65535`.
    #
    # Default: The same port as the original cluster.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # The password for the master database user. This password can contain
    # any printable ASCII character except forward slash (/), double quote
    # ("), or the "at" symbol (@).
    #
    # Constraints: Must contain from 8 to 100 characters.
    member master_user_password : ::String, "MasterUserPassword",
      query: {key: "MasterUserPassword", kind: :scalar}

    # The daily time range during which automated backups are created if
    # automated backups are enabled, using the `BackupRetentionPeriod`
    # parameter.
    #
    # The default is a 30-minute window selected at random from an 8-hour
    # block of time for each Amazon Web Services Region.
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
    # block of time for each Amazon Web Services Region, occurring on a
    # random day of the week.
    #
    # Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun
    #
    # Constraints: Minimum 30-minute window.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # The configuration setting for the log types to be enabled for export
    # to Amazon CloudWatch Logs for a specific instance or cluster. The
    # `EnableLogTypes` and `DisableLogTypes` arrays determine which logs are
    # exported (or not exported) to CloudWatch Logs.
    member cloudwatch_logs_export_configuration : AWS::DocDB::CloudwatchLogsExportConfiguration, "CloudwatchLogsExportConfiguration",
      query: {key: "CloudwatchLogsExportConfiguration", kind: :nested}

    # The version number of the database engine to which you want to
    # upgrade. Changing this parameter results in an outage. The change is
    # applied during the next maintenance window unless `ApplyImmediately`
    # is enabled.
    #
    # To list all of the available engine versions for Amazon DocumentDB use
    # the following command:
    #
    # `aws docdb describe-db-engine-versions --engine docdb --query
    # "DBEngineVersions[].EngineVersion"`
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # A value that indicates whether major version upgrades are allowed.
    #
    # Constraints:
    #
    # - You must allow major version upgrades when specifying a value for
    #   the `EngineVersion` parameter that is a different major version than
    #   the cluster's current version.
    # - Since some parameters are version specific, changing them requires
    #   executing a new `ModifyDBCluster` API call after the in-place MVU
    #   completes.
    #
    # **Note:**
    #
    # Performing an MVU directly impacts the following parameters:
    #
    # - `MasterUserPassword`
    # - `NewDBClusterIdentifier`
    # - `VpcSecurityGroupIds`
    # - `Port`
    member allow_major_version_upgrade : ::Bool, "AllowMajorVersionUpgrade",
      query: {key: "AllowMajorVersionUpgrade", kind: :scalar}

    # Specifies whether this cluster can be deleted. If `DeletionProtection`
    # is enabled, the cluster cannot be deleted unless it is modified and
    # `DeletionProtection` is disabled. `DeletionProtection` protects
    # clusters from being accidentally deleted.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    # The storage type to associate with the DB cluster.
    #
    # For information on storage types for Amazon DocumentDB clusters, see
    # Cluster storage configurations in the *Amazon DocumentDB Developer
    # Guide*.
    #
    # Valid values for storage type - `standard | iopt1`
    #
    # Default value is `standard`
    member storage_type : ::String, "StorageType",
      query: {key: "StorageType", kind: :scalar}

    # Contains the scaling configuration of an Amazon DocumentDB Serverless
    # cluster.
    member serverless_v2_scaling_configuration : AWS::DocDB::ServerlessV2ScalingConfiguration, "ServerlessV2ScalingConfiguration",
      query: {key: "ServerlessV2ScalingConfiguration", kind: :nested}

    # Specifies whether to manage the master user password with Amazon Web
    # Services Secrets Manager. If the cluster doesn't manage the master
    # user password with Amazon Web Services Secrets Manager, you can turn
    # on this management. In this case, you can't specify
    # `MasterUserPassword`. If the cluster already manages the master user
    # password with Amazon Web Services Secrets Manager, and you specify
    # that the master user password is not managed with Amazon Web Services
    # Secrets Manager, then you must specify `MasterUserPassword`. In this
    # case, Amazon DocumentDB deletes the secret and uses the new password
    # for the master user specified by `MasterUserPassword`.
    member manage_master_user_password : ::Bool, "ManageMasterUserPassword",
      query: {key: "ManageMasterUserPassword", kind: :scalar}

    # The Amazon Web Services KMS key identifier to encrypt a secret that is
    # automatically generated and managed in Amazon Web Services Secrets
    # Manager.
    #
    # This setting is valid only if both of the following conditions are
    # met:
    #
    # - The cluster doesn't manage the master user password in Amazon Web
    #   Services Secrets Manager. If the cluster already manages the master
    #   user password in Amazon Web Services Secrets Manager, you can't
    #   change the KMS key that is used to encrypt the secret.
    # - You are enabling `ManageMasterUserPassword` to manage the master
    #   user password in Amazon Web Services Secrets Manager. If you are
    #   turning on `ManageMasterUserPassword` and don't specify
    #   `MasterUserSecretKmsKeyId`, then the `aws/secretsmanager` KMS key is
    #   used to encrypt the secret. If the secret is in a different Amazon
    #   Web Services account, then you can't use the `aws/secretsmanager`
    #   KMS key to encrypt the secret, and you must use a customer managed
    #   KMS key.
    #
    # The Amazon Web Services KMS key identifier is the key ARN, key ID,
    # alias ARN, or alias name for the KMS key. To use a KMS key in a
    # different Amazon Web Services account, specify the key ARN or alias
    # ARN.
    #
    # There is a default KMS key for your Amazon Web Services account. Your
    # Amazon Web Services account has a different default KMS key for each
    # Amazon Web Services Region.
    member master_user_secret_kms_key_id : ::String, "MasterUserSecretKmsKeyId",
      query: {key: "MasterUserSecretKmsKeyId", kind: :scalar}

    # Specifies whether to rotate the secret managed by Amazon Web Services
    # Secrets Manager for the master user password.
    #
    # This setting is valid only if the master user password is managed by
    # Amazon DocumentDB in Amazon Web Services Secrets Manager for the
    # cluster. The secret value contains the updated password.
    #
    # Constraint: You must apply the change immediately when rotating the
    # master user password.
    member rotate_master_user_password : ::Bool, "RotateMasterUserPassword",
      query: {key: "RotateMasterUserPassword", kind: :scalar}

    # The network type of the cluster.
    #
    # The network type is determined by the `DBSubnetGroup` specified for
    # the cluster. A `DBSubnetGroup` can support only the IPv4 protocol or
    # the IPv4 and the IPv6 protocols (`DUAL`).
    #
    # For more information, see [DocumentDB clusters in a
    # VPC](https://docs.aws.amazon.com/documentdb/latest/devguide/vpc-clusters.html)
    # in the Amazon DocumentDB Developer Guide.
    #
    # Valid Values: `IPV4` | `DUAL`
    member network_type : ::String, "NetworkType",
      query: {key: "NetworkType", kind: :scalar}

    # Specifies whether to copy all tags from the DB cluster to snapshots of
    # the DB cluster. The default is not to copy them.
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      query: {key: "CopyTagsToSnapshot", kind: :scalar}

    define_shape_methods
  end

  # Represents the input to ModifyDBClusterParameterGroup.
  class ModifyDBClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cluster parameter group to modify.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName", required: true,
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # **Required.**
    # A list of parameters in the cluster parameter group to modify.
    member parameters : ::Array(AWS::DocDB::Parameter), "Parameters", required: true,
      query: {key: "Parameters", kind: :list, member_name: "Parameter"}

    define_shape_methods
  end

  class ModifyDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::DocDB::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  # Represents the input to ModifyDBClusterSnapshotAttribute.
  class ModifyDBClusterSnapshotAttributeMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier for the cluster snapshot to modify the attributes for.
    member db_cluster_snapshot_identifier : ::String, "DBClusterSnapshotIdentifier", required: true,
      query: {key: "DBClusterSnapshotIdentifier", kind: :scalar}

    # **Required.**
    # The name of the cluster snapshot attribute to modify.
    #
    # To manage authorization for other Amazon Web Services accounts to copy
    # or restore a manual cluster snapshot, set this value to `restore`.
    member attribute_name : ::String, "AttributeName", required: true,
      query: {key: "AttributeName", kind: :scalar}

    # A list of cluster snapshot attributes to add to the attribute
    # specified by `AttributeName`.
    #
    # To authorize other Amazon Web Services accounts to copy or restore a
    # manual cluster snapshot, set this list to include one or more Amazon
    # Web Services account IDs. To make the manual cluster snapshot
    # restorable by any Amazon Web Services account, set it to `all`. Do not
    # add the `all` value for any manual cluster snapshots that contain
    # private information that you don't want to be available to all Amazon
    # Web Services accounts.
    member values_to_add : ::Array(::String), "ValuesToAdd",
      query: {key: "ValuesToAdd", kind: :list, member_name: "AttributeValue"}

    # A list of cluster snapshot attributes to remove from the attribute
    # specified by `AttributeName`.
    #
    # To remove authorization for other Amazon Web Services accounts to copy
    # or restore a manual cluster snapshot, set this list to include one or
    # more Amazon Web Services account identifiers. To remove authorization
    # for any Amazon Web Services account to copy or restore the cluster
    # snapshot, set it to `all` . If you specify `all`, an Amazon Web
    # Services account whose account ID is explicitly added to the `restore`
    # attribute can still copy or restore a manual cluster snapshot.
    member values_to_remove : ::Array(::String), "ValuesToRemove",
      query: {key: "ValuesToRemove", kind: :list, member_name: "AttributeValue"}

    define_shape_methods
  end

  class ModifyDBClusterSnapshotAttributeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster_snapshot_attributes_result : AWS::DocDB::DBClusterSnapshotAttributesResult, "DBClusterSnapshotAttributesResult",
      xml_read: {name: "DBClusterSnapshotAttributesResult", kind: :struct}

    define_shape_methods
  end

  # Represents the input to ModifyDBInstance.
  class ModifyDBInstanceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The instance identifier. This value is stored as a lowercase string.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing `DBInstance`.
    member db_instance_identifier : ::String, "DBInstanceIdentifier", required: true,
      query: {key: "DBInstanceIdentifier", kind: :scalar}

    # The new compute and memory capacity of the instance; for example,
    # `db.r5.large`. Not all instance classes are available in all Amazon
    # Web Services Regions.
    #
    # If you modify the instance class, an outage occurs during the change.
    # The change is applied during the next maintenance window, unless
    # `ApplyImmediately` is specified as `true` for this request.
    #
    # Default: Uses existing setting.
    member db_instance_class : ::String, "DBInstanceClass",
      query: {key: "DBInstanceClass", kind: :scalar}

    # Specifies whether the modifications in this request and any pending
    # modifications are asynchronously applied as soon as possible,
    # regardless of the `PreferredMaintenanceWindow` setting for the
    # instance.
    #
    # If this parameter is set to `false`, changes to the instance are
    # applied during the next maintenance window. Some parameter changes can
    # cause an outage and are applied on the next reboot.
    #
    # Default: `false`
    member apply_immediately : ::Bool, "ApplyImmediately",
      query: {key: "ApplyImmediately", kind: :scalar}

    # The weekly time range (in UTC) during which system maintenance can
    # occur, which might result in an outage. Changing this parameter
    # doesn't result in an outage except in the following situation, and the
    # change is asynchronously applied as soon as possible. If there are
    # pending actions that cause a reboot, and the maintenance window is
    # changed to include the current time, changing this parameter causes a
    # reboot of the instance. If you are moving this window to the current
    # time, there must be at least 30 minutes between the current time and
    # end of the window to ensure that pending changes are applied.
    #
    # Default: Uses existing setting.
    #
    # Format: `ddd:hh24:mi-ddd:hh24:mi`
    #
    # Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun
    #
    # Constraints: Must be at least 30 minutes.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow",
      query: {key: "PreferredMaintenanceWindow", kind: :scalar}

    # This parameter does not apply to Amazon DocumentDB. Amazon DocumentDB
    # does not perform minor version upgrades regardless of the value set.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade",
      query: {key: "AutoMinorVersionUpgrade", kind: :scalar}

    # The new instance identifier for the instance when renaming an
    # instance. When you change the instance identifier, an instance reboot
    # occurs immediately if you set `Apply Immediately` to `true`. It occurs
    # during the next maintenance window if you set `Apply Immediately` to
    # `false`. This value is stored as a lowercase string.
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

    # Indicates the certificate that needs to be associated with the
    # instance.
    member ca_certificate_identifier : ::String, "CACertificateIdentifier",
      query: {key: "CACertificateIdentifier", kind: :scalar}

    # A value that indicates whether to copy all tags from the DB instance
    # to snapshots of the DB instance. By default, tags are not copied.
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      query: {key: "CopyTagsToSnapshot", kind: :scalar}

    # A value that specifies the order in which an Amazon DocumentDB replica
    # is promoted to the primary instance after a failure of the existing
    # primary instance.
    #
    # Default: 1
    #
    # Valid values: 0-15
    member promotion_tier : ::Int32, "PromotionTier",
      query: {key: "PromotionTier", kind: :scalar}

    # A value that indicates whether to enable Performance Insights for the
    # DB Instance. For more information, see [Using Amazon Performance
    # Insights](https://docs.aws.amazon.com/documentdb/latest/devguide/performance-insights.html).
    member enable_performance_insights : ::Bool, "EnablePerformanceInsights",
      query: {key: "EnablePerformanceInsights", kind: :scalar}

    # The KMS key identifier for encryption of Performance Insights data.
    #
    # The KMS key identifier is the key ARN, key ID, alias ARN, or alias
    # name for the KMS key.
    #
    # If you do not specify a value for PerformanceInsightsKMSKeyId, then
    # Amazon DocumentDB uses your default KMS key. There is a default KMS
    # key for your Amazon Web Services account. Your Amazon Web Services
    # account has a different default KMS key for each Amazon Web Services
    # region.
    member performance_insights_kms_key_id : ::String, "PerformanceInsightsKMSKeyId",
      query: {key: "PerformanceInsightsKMSKeyId", kind: :scalar}

    # Specifies whether the DB instance is restarted when you rotate your
    # SSL/TLS certificate.
    #
    # By default, the DB instance is restarted when you rotate your SSL/TLS
    # certificate. The certificate is not updated until the DB instance is
    # restarted.
    #
    # **Important:**
    #
    # Set this parameter only if you are *not* using SSL/TLS to connect to
    # the DB instance.
    #
    # If you are using SSL/TLS to connect to the DB instance, see [Updating
    # Your Amazon DocumentDB TLS
    # Certificates](https://docs.aws.amazon.com/documentdb/latest/devguide/ca_cert_rotation.html)
    # and [Encrypting Data in
    # Transit](https://docs.aws.amazon.com/documentdb/latest/devguide/security.encryption.ssl.html)
    # in the *Amazon DocumentDB Developer Guide*.
    member certificate_rotation_restart : ::Bool, "CertificateRotationRestart",
      query: {key: "CertificateRotationRestart", kind: :scalar}

    define_shape_methods
  end

  class ModifyDBInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_instance : AWS::DocDB::DBInstance, "DBInstance",
      xml_read: {name: "DBInstance", kind: :struct}

    define_shape_methods
  end

  # Represents the input to ModifyDBSubnetGroup.
  class ModifyDBSubnetGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name for the subnet group. This value is stored as a lowercase
    # string. You can't modify the default subnet group.
    #
    # Constraints: Must match the name of an existing `DBSubnetGroup`. Must
    # not be default.
    #
    # Example: `mySubnetgroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName", required: true,
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # The description for the subnet group.
    member db_subnet_group_description : ::String, "DBSubnetGroupDescription",
      query: {key: "DBSubnetGroupDescription", kind: :scalar}

    # **Required.**
    # The Amazon EC2 subnet IDs for the subnet group.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true,
      query: {key: "SubnetIds", kind: :list, member_name: "SubnetIdentifier"}

    define_shape_methods
  end

  class ModifyDBSubnetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_subnet_group : AWS::DocDB::DBSubnetGroup, "DBSubnetGroup",
      xml_read: {name: "DBSubnetGroup", kind: :struct}

    define_shape_methods
  end

  # Represents the input to ModifyEventSubscription.
  class ModifyEventSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Amazon DocumentDB event notification subscription.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    # The Amazon Resource Name (ARN) of the SNS topic created for event
    # notification. The ARN is created by Amazon SNS when you create a topic
    # and subscribe to it.
    member sns_topic_arn : ::String, "SnsTopicArn",
      query: {key: "SnsTopicArn", kind: :scalar}

    # The type of source that is generating the events. For example, if you
    # want to be notified of events generated by an instance, set this
    # parameter to `db-instance`. If this value is not specified, all events
    # are returned.
    #
    # Valid values: `db-instance`, `db-parameter-group`, `db-security-group`
    member source_type : ::String, "SourceType",
      query: {key: "SourceType", kind: :scalar}

    # A list of event categories for a `SourceType` that you want to
    # subscribe to.
    member event_categories : ::Array(::String), "EventCategories",
      query: {key: "EventCategories", kind: :list, member_name: "EventCategory"}

    # A Boolean value; set to `true` to activate the subscription.
    member enabled : ::Bool, "Enabled",
      query: {key: "Enabled", kind: :scalar}

    define_shape_methods
  end

  class ModifyEventSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member event_subscription : AWS::DocDB::EventSubscription, "EventSubscription",
      xml_read: {name: "EventSubscription", kind: :struct}

    define_shape_methods
  end

  # Represents the input to ModifyGlobalCluster.
  class ModifyGlobalClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier for the global cluster being modified. This parameter
    # isn't case-sensitive.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing global cluster.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier", required: true,
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # The new identifier for a global cluster when you modify a global
    # cluster. This value is stored as a lowercase string.
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens The first
    #   character must be a letter Can't end with a hyphen or contain two
    #   consecutive hyphens
    #
    # Example: `my-cluster2`
    member new_global_cluster_identifier : ::String, "NewGlobalClusterIdentifier",
      query: {key: "NewGlobalClusterIdentifier", kind: :scalar}

    # Indicates if the global cluster has deletion protection enabled. The
    # global cluster can't be deleted when deletion protection is enabled.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    define_shape_methods
  end

  class ModifyGlobalClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_cluster : AWS::DocDB::GlobalCluster, "GlobalCluster",
      xml_read: {name: "GlobalCluster", kind: :struct}

    define_shape_methods
  end

  # The network type is not supported by either `DBSubnetGroup` or the DB
  # engine version.
  class NetworkTypeNotSupported < ServiceError
    query_error
  end

  # The options that are available for an instance.
  class OrderableDBInstanceOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The engine type of an instance.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The engine version of an instance.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The instance class for an instance.
    member db_instance_class : ::String, "DBInstanceClass",
      xml_read: {name: "DBInstanceClass", kind: :read_text}

    # The license model for an instance.
    member license_model : ::String, "LicenseModel",
      xml_read: {name: "LicenseModel", kind: :read_text}

    # A list of Availability Zones for an instance.
    member availability_zones : ::Array(AWS::DocDB::AvailabilityZone), "AvailabilityZones",
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :struct}

    # Indicates whether an instance is in a virtual private cloud (VPC).
    member vpc : ::Bool, "Vpc",
      xml_read: {name: "Vpc", kind: :read_bool}

    # The storage type to associate with the DB cluster
    member storage_type : ::String, "StorageType",
      xml_read: {name: "StorageType", kind: :read_text}

    define_shape_methods
  end

  # Represents the output of DescribeOrderableDBInstanceOptions.
  class OrderableDBInstanceOptionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The options that are available for a particular orderable instance.
    member orderable_db_instance_options : ::Array(AWS::DocDB::OrderableDBInstanceOption), "OrderableDBInstanceOptions",
      xml_read: {name: "OrderableDBInstanceOptions", kind: :list, elem: :struct}

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # Detailed information about an individual parameter.
  class Parameter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the name of the parameter.
    member parameter_name : ::String, "ParameterName",
      query: {key: "ParameterName", kind: :scalar},
      xml_read: {name: "ParameterName", kind: :read_text}

    # Specifies the value of the parameter. Must be one or more of the
    # cluster parameter's `AllowedValues` in CSV format:
    #
    # Valid values are:
    #
    # - `enabled`: The cluster accepts secure connections using TLS version
    #   1.0 through 1.3.
    # - `disabled`: The cluster does not accept secure connections using
    #   TLS.
    # - `fips-140-3`: The cluster only accepts secure connections per the
    #   requirements of the Federal Information Processing Standards (FIPS)
    #   publication 140-3. Only supported starting with Amazon DocumentDB
    #   5.0 (engine version 3.0.3727) clusters in these regions:
    #   ca-central-1, us-west-2, us-east-1, us-east-2, us-gov-east-1,
    #   us-gov-west-1.
    # - `tls1.2+`: The cluster accepts secure connections using TLS version
    #   1.2 and above. Only supported starting with Amazon DocumentDB 4.0
    #   (engine version 2.0.10980) and Amazon DocumentDB 5.0 (engine version
    #   3.0.11051).
    # - `tls1.3+`: The cluster accepts secure connections using TLS version
    #   1.3 and above. Only supported starting with Amazon DocumentDB 4.0
    #   (engine version 2.0.10980) and Amazon DocumentDB 5.0 (engine version
    #   3.0.11051).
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

    # Specifies the engine-specific parameters type.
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
    member apply_method : (AWS::DocDB::ApplyMethod | ::String), "ApplyMethod",
      query: {key: "ApplyMethod", kind: :scalar},
      xml_read: {name: "ApplyMethod", kind: :enum}

    define_shape_methods
  end

  # A list of the log types whose configuration is still pending. These log
  # types are in the process of being activated or deactivated.
  class PendingCloudwatchLogsExports
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Log types that are in the process of being deactivated. After they are
    # deactivated, these log types aren't exported to CloudWatch Logs.
    member log_types_to_enable : ::Array(::String), "LogTypesToEnable",
      xml_read: {name: "LogTypesToEnable", kind: :list, elem: :read_text}

    # Log types that are in the process of being enabled. After they are
    # enabled, these log types are exported to Amazon CloudWatch Logs.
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
    # the resource.
    member current_apply_date : ::Time, "CurrentApplyDate",
      xml_read: {name: "CurrentApplyDate", kind: :read_time}

    # A description providing more detail about the maintenance action.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    define_shape_methods
  end

  # Represents the output of DescribePendingMaintenanceActions.
  class PendingMaintenanceActionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The maintenance actions to be applied.
    member pending_maintenance_actions : ::Array(AWS::DocDB::ResourcePendingMaintenanceActions), "PendingMaintenanceActions",
      xml_read: {name: "PendingMaintenanceActions", kind: :list, elem: :struct}

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # One or more modified settings for an instance. These modified settings
  # have been requested, but haven't been applied yet.
  class PendingModifiedValues
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Contains the new `DBInstanceClass` for the instance that will be
    # applied or is currently being applied.
    member db_instance_class : ::String, "DBInstanceClass",
      xml_read: {name: "DBInstanceClass", kind: :read_text}

    # Contains the new `AllocatedStorage` size for then instance that will
    # be applied or is currently being applied.
    member allocated_storage : ::Int32, "AllocatedStorage",
      xml_read: {name: "AllocatedStorage", kind: :read_i32}

    # Contains the pending or currently in-progress change of the master
    # credentials for the instance.
    member master_user_password : ::String, "MasterUserPassword",
      xml_read: {name: "MasterUserPassword", kind: :read_text}

    # Specifies the pending port for the instance.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    # Specifies the pending number of days for which automated backups are
    # retained.
    member backup_retention_period : ::Int32, "BackupRetentionPeriod",
      xml_read: {name: "BackupRetentionPeriod", kind: :read_i32}

    # Indicates that the Single-AZ instance is to change to a Multi-AZ
    # deployment.
    member multi_az : ::Bool, "MultiAZ",
      xml_read: {name: "MultiAZ", kind: :read_bool}

    # Indicates the database engine version.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The license model for the instance.
    #
    # Valid values: `license-included`, `bring-your-own-license`,
    # `general-public-license`
    member license_model : ::String, "LicenseModel",
      xml_read: {name: "LicenseModel", kind: :read_text}

    # Specifies the new Provisioned IOPS value for the instance that will be
    # applied or is currently being applied.
    member iops : ::Int32, "Iops",
      xml_read: {name: "Iops", kind: :read_i32}

    # Contains the new `DBInstanceIdentifier` for the instance that will be
    # applied or is currently being applied.
    member db_instance_identifier : ::String, "DBInstanceIdentifier",
      xml_read: {name: "DBInstanceIdentifier", kind: :read_text}

    # Specifies the storage type to be associated with the instance.
    member storage_type : ::String, "StorageType",
      xml_read: {name: "StorageType", kind: :read_text}

    # Specifies the identifier of the certificate authority (CA) certificate
    # for the DB instance.
    member ca_certificate_identifier : ::String, "CACertificateIdentifier",
      xml_read: {name: "CACertificateIdentifier", kind: :read_text}

    # The new subnet group for the instance.
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      xml_read: {name: "DBSubnetGroupName", kind: :read_text}

    # A list of the log types whose configuration is still pending. These
    # log types are in the process of being activated or deactivated.
    member pending_cloudwatch_logs_exports : AWS::DocDB::PendingCloudwatchLogsExports, "PendingCloudwatchLogsExports",
      xml_read: {name: "PendingCloudwatchLogsExports", kind: :struct}

    define_shape_methods
  end

  # Represents the input to RebootDBInstance.
  class RebootDBInstanceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The instance identifier. This parameter is stored as a lowercase
    # string.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing `DBInstance`.
    member db_instance_identifier : ::String, "DBInstanceIdentifier", required: true,
      query: {key: "DBInstanceIdentifier", kind: :scalar}

    # When `true`, the reboot is conducted through a Multi-AZ failover.
    #
    # Constraint: You can't specify `true` if the instance is not configured
    # for Multi-AZ.
    member force_failover : ::Bool, "ForceFailover",
      query: {key: "ForceFailover", kind: :scalar}

    define_shape_methods
  end

  class RebootDBInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_instance : AWS::DocDB::DBInstance, "DBInstance",
      xml_read: {name: "DBInstance", kind: :struct}

    define_shape_methods
  end

  # Represents the input to RemoveFromGlobalCluster.
  class RemoveFromGlobalClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The cluster identifier to detach from the Amazon DocumentDB global
    # cluster.
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier", required: true,
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) identifying the cluster that was
    # detached from the Amazon DocumentDB global cluster.
    member db_cluster_identifier : ::String, "DbClusterIdentifier", required: true,
      query: {key: "DbClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class RemoveFromGlobalClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_cluster : AWS::DocDB::GlobalCluster, "GlobalCluster",
      xml_read: {name: "GlobalCluster", kind: :struct}

    define_shape_methods
  end

  # Represents the input to RemoveSourceIdentifierFromSubscription.
  class RemoveSourceIdentifierFromSubscriptionMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the Amazon DocumentDB event notification subscription that
    # you want to remove a source identifier from.
    member subscription_name : ::String, "SubscriptionName", required: true,
      query: {key: "SubscriptionName", kind: :scalar}

    # **Required.**
    # The source identifier to be removed from the subscription, such as the
    # instance identifier for an instance, or the name of a security group.
    member source_identifier : ::String, "SourceIdentifier", required: true,
      query: {key: "SourceIdentifier", kind: :scalar}

    define_shape_methods
  end

  class RemoveSourceIdentifierFromSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member event_subscription : AWS::DocDB::EventSubscription, "EventSubscription",
      xml_read: {name: "EventSubscription", kind: :struct}

    define_shape_methods
  end

  # Represents the input to RemoveTagsFromResource.
  class RemoveTagsFromResourceMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon DocumentDB resource that the tags are removed from. This
    # value is an Amazon Resource Name (ARN).
    member resource_name : ::String, "ResourceName", required: true,
      query: {key: "ResourceName", kind: :scalar}

    # **Required.**
    # The tag key (name) of the tag to be removed.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  # Represents the input to ResetDBClusterParameterGroup.
  class ResetDBClusterParameterGroupMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the cluster parameter group to reset.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName", required: true,
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # A value that is set to `true` to reset all parameters in the cluster
    # parameter group to their default values, and `false` otherwise. You
    # can't use this parameter if there is a list of parameter names
    # specified for the `Parameters` parameter.
    member reset_all_parameters : ::Bool, "ResetAllParameters",
      query: {key: "ResetAllParameters", kind: :scalar}

    # A list of parameter names in the cluster parameter group to reset to
    # the default values. You can't use this parameter if the
    # `ResetAllParameters` parameter is set to `true`.
    member parameters : ::Array(AWS::DocDB::Parameter), "Parameters",
      query: {key: "Parameters", kind: :list, member_name: "Parameter"}

    define_shape_methods
  end

  # The specified resource ID was not found.
  class ResourceNotFoundFault < ServiceError
    query_error
  end

  # Represents the output of ApplyPendingMaintenanceAction.
  class ResourcePendingMaintenanceActions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the resource that has pending
    # maintenance actions.
    member resource_identifier : ::String, "ResourceIdentifier",
      xml_read: {name: "ResourceIdentifier", kind: :read_text}

    # A list that provides details about the pending maintenance actions for
    # the resource.
    member pending_maintenance_action_details : ::Array(AWS::DocDB::PendingMaintenanceAction), "PendingMaintenanceActionDetails",
      xml_read: {name: "PendingMaintenanceActionDetails", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents the input to RestoreDBClusterFromSnapshot.
  class RestoreDBClusterFromSnapshotMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Provides the list of Amazon EC2 Availability Zones that instances in
    # the restored DB cluster can be created in.
    member availability_zones : ::Array(::String), "AvailabilityZones",
      query: {key: "AvailabilityZones", kind: :list, member_name: "AvailabilityZone"}

    # **Required.**
    # The name of the cluster to create from the snapshot or cluster
    # snapshot. This parameter isn't case sensitive.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `my-snapshot-id`
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    # **Required.**
    # The identifier for the snapshot or cluster snapshot to restore from.
    #
    # You can use either the name or the Amazon Resource Name (ARN) to
    # specify a cluster snapshot. However, you can use only the ARN to
    # specify a snapshot.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing snapshot.
    member snapshot_identifier : ::String, "SnapshotIdentifier", required: true,
      query: {key: "SnapshotIdentifier", kind: :scalar}

    # **Required.**
    # The database engine to use for the new cluster.
    #
    # Default: The same as source.
    #
    # Constraint: Must be compatible with the engine of the source.
    member engine : ::String, "Engine", required: true,
      query: {key: "Engine", kind: :scalar}

    # The version of the database engine to use for the new cluster.
    member engine_version : ::String, "EngineVersion",
      query: {key: "EngineVersion", kind: :scalar}

    # The port number on which the new cluster accepts connections.
    #
    # Constraints: Must be a value from `1150` to `65535`.
    #
    # Default: The same port as the original cluster.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # The name of the subnet group to use for the new cluster.
    #
    # Constraints: If provided, must match the name of an existing
    # `DBSubnetGroup`.
    #
    # Example: `mySubnetgroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # A list of virtual private cloud (VPC) security groups that the new
    # cluster will belong to.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # The tags to be assigned to the restored cluster.
    member tags : ::Array(AWS::DocDB::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # The KMS key identifier to use when restoring an encrypted cluster from
    # a DB snapshot or cluster snapshot.
    #
    # The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
    # encryption key. If you are restoring a cluster with the same Amazon
    # Web Services account that owns the KMS encryption key used to encrypt
    # the new cluster, then you can use the KMS key alias instead of the ARN
    # for the KMS encryption key.
    #
    # If you do not specify a value for the `KmsKeyId` parameter, then the
    # following occurs:
    #
    # - If the snapshot or cluster snapshot in `SnapshotIdentifier` is
    #   encrypted, then the restored cluster is encrypted using the KMS key
    #   that was used to encrypt the snapshot or the cluster snapshot.
    # - If the snapshot or the cluster snapshot in `SnapshotIdentifier` is
    #   not encrypted, then the restored DB cluster is not encrypted.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # A list of log types that must be enabled for exporting to Amazon
    # CloudWatch Logs.
    member enable_cloudwatch_logs_exports : ::Array(::String), "EnableCloudwatchLogsExports",
      query: {key: "EnableCloudwatchLogsExports", kind: :list}

    # Specifies whether this cluster can be deleted. If `DeletionProtection`
    # is enabled, the cluster cannot be deleted unless it is modified and
    # `DeletionProtection` is disabled. `DeletionProtection` protects
    # clusters from being accidentally deleted.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    # The name of the DB cluster parameter group to associate with this DB
    # cluster.
    #
    # *Type:* String.       *Required:* No.
    #
    # If this argument is omitted, the default DB cluster parameter group is
    # used. If supplied, must match the name of an existing default DB
    # cluster parameter group. The string must consist of from 1 to 255
    # letters, numbers or hyphens. Its first character must be a letter, and
    # it cannot end with a hyphen or contain two consecutive hyphens.
    member db_cluster_parameter_group_name : ::String, "DBClusterParameterGroupName",
      query: {key: "DBClusterParameterGroupName", kind: :scalar}

    # Contains the scaling configuration of an Amazon DocumentDB Serverless
    # cluster.
    member serverless_v2_scaling_configuration : AWS::DocDB::ServerlessV2ScalingConfiguration, "ServerlessV2ScalingConfiguration",
      query: {key: "ServerlessV2ScalingConfiguration", kind: :nested}

    # The storage type to associate with the DB cluster.
    #
    # For information on storage types for Amazon DocumentDB clusters, see
    # Cluster storage configurations in the *Amazon DocumentDB Developer
    # Guide*.
    #
    # Valid values for storage type - `standard | iopt1`
    #
    # Default value is `standard`
    member storage_type : ::String, "StorageType",
      query: {key: "StorageType", kind: :scalar}

    # The network type of the cluster.
    #
    # The network type is determined by the `DBSubnetGroup` specified for
    # the cluster. A `DBSubnetGroup` can support only the IPv4 protocol or
    # the IPv4 and the IPv6 protocols (`DUAL`).
    #
    # For more information, see [DocumentDB clusters in a
    # VPC](https://docs.aws.amazon.com/documentdb/latest/devguide/vpc-clusters.html)
    # in the Amazon DocumentDB Developer Guide.
    #
    # Valid Values: `IPV4` | `DUAL`
    member network_type : ::String, "NetworkType",
      query: {key: "NetworkType", kind: :scalar}

    # Specifies whether to copy all tags from the restored DB cluster to
    # snapshots of the restored DB cluster. The default is not to copy them.
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      query: {key: "CopyTagsToSnapshot", kind: :scalar}

    define_shape_methods
  end

  class RestoreDBClusterFromSnapshotResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::DocDB::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  # Represents the input to RestoreDBClusterToPointInTime.
  class RestoreDBClusterToPointInTimeMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the new cluster to be created.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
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
    # Constraints: You can't specify `copy-on-write` if the engine version
    # of the source DB cluster is earlier than 1.11.
    #
    # If you don't specify a `RestoreType` value, then the new DB cluster is
    # restored as a full copy of the source DB cluster.
    member restore_type : ::String, "RestoreType",
      query: {key: "RestoreType", kind: :scalar}

    # **Required.**
    # The identifier of the source cluster from which to restore.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing `DBCluster`.
    member source_db_cluster_identifier : ::String, "SourceDBClusterIdentifier", required: true,
      query: {key: "SourceDBClusterIdentifier", kind: :scalar}

    # The date and time to restore the cluster to.
    #
    # Valid values: A time in Universal Coordinated Time (UTC) format.
    #
    # Constraints:
    #
    # - Must be before the latest restorable time for the instance.
    # - Must be specified if the `UseLatestRestorableTime` parameter is not
    #   provided.
    # - Cannot be specified if the `UseLatestRestorableTime` parameter is
    #   `true`.
    # - Cannot be specified if the `RestoreType` parameter is
    #   `copy-on-write`.
    #
    # Example: `2015-03-07T23:45:00Z`
    member restore_to_time : ::Time, "RestoreToTime",
      query: {key: "RestoreToTime", kind: :scalar}

    # A value that is set to `true` to restore the cluster to the latest
    # restorable backup time, and `false` otherwise.
    #
    # Default: `false`
    #
    # Constraints: Cannot be specified if the `RestoreToTime` parameter is
    # provided.
    member use_latest_restorable_time : ::Bool, "UseLatestRestorableTime",
      query: {key: "UseLatestRestorableTime", kind: :scalar}

    # The port number on which the new cluster accepts connections.
    #
    # Constraints: Must be a value from `1150` to `65535`.
    #
    # Default: The default port for the engine.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # The subnet group name to use for the new cluster.
    #
    # Constraints: If provided, must match the name of an existing
    # `DBSubnetGroup`.
    #
    # Example: `mySubnetgroup`
    member db_subnet_group_name : ::String, "DBSubnetGroupName",
      query: {key: "DBSubnetGroupName", kind: :scalar}

    # A list of VPC security groups that the new cluster belongs to.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds",
      query: {key: "VpcSecurityGroupIds", kind: :list, member_name: "VpcSecurityGroupId"}

    # The tags to be assigned to the restored cluster.
    member tags : ::Array(AWS::DocDB::Tag), "Tags",
      query: {key: "Tags", kind: :list, member_name: "Tag"}

    # The KMS key identifier to use when restoring an encrypted cluster from
    # an encrypted cluster.
    #
    # The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
    # encryption key. If you are restoring a cluster with the same Amazon
    # Web Services account that owns the KMS encryption key used to encrypt
    # the new cluster, then you can use the KMS key alias instead of the ARN
    # for the KMS encryption key.
    #
    # You can restore to a new cluster and encrypt the new cluster with an
    # KMS key that is different from the KMS key used to encrypt the source
    # cluster. The new DB cluster is encrypted with the KMS key identified
    # by the `KmsKeyId` parameter.
    #
    # If you do not specify a value for the `KmsKeyId` parameter, then the
    # following occurs:
    #
    # - If the cluster is encrypted, then the restored cluster is encrypted
    #   using the KMS key that was used to encrypt the source cluster.
    # - If the cluster is not encrypted, then the restored cluster is not
    #   encrypted.
    #
    # If `DBClusterIdentifier` refers to a cluster that is not encrypted,
    # then the restore request is rejected.
    member kms_key_id : ::String, "KmsKeyId",
      query: {key: "KmsKeyId", kind: :scalar}

    # A list of log types that must be enabled for exporting to Amazon
    # CloudWatch Logs.
    member enable_cloudwatch_logs_exports : ::Array(::String), "EnableCloudwatchLogsExports",
      query: {key: "EnableCloudwatchLogsExports", kind: :list}

    # Specifies whether this cluster can be deleted. If `DeletionProtection`
    # is enabled, the cluster cannot be deleted unless it is modified and
    # `DeletionProtection` is disabled. `DeletionProtection` protects
    # clusters from being accidentally deleted.
    member deletion_protection : ::Bool, "DeletionProtection",
      query: {key: "DeletionProtection", kind: :scalar}

    # Contains the scaling configuration of an Amazon DocumentDB Serverless
    # cluster.
    member serverless_v2_scaling_configuration : AWS::DocDB::ServerlessV2ScalingConfiguration, "ServerlessV2ScalingConfiguration",
      query: {key: "ServerlessV2ScalingConfiguration", kind: :nested}

    # The storage type to associate with the DB cluster.
    #
    # For information on storage types for Amazon DocumentDB clusters, see
    # Cluster storage configurations in the *Amazon DocumentDB Developer
    # Guide*.
    #
    # Valid values for storage type - `standard | iopt1`
    #
    # Default value is `standard`
    member storage_type : ::String, "StorageType",
      query: {key: "StorageType", kind: :scalar}

    # The network type of the cluster.
    #
    # The network type is determined by the `DBSubnetGroup` specified for
    # the cluster. A `DBSubnetGroup` can support only the IPv4 protocol or
    # the IPv4 and the IPv6 protocols (`DUAL`).
    #
    # For more information, see [DocumentDB clusters in a
    # VPC](https://docs.aws.amazon.com/documentdb/latest/devguide/vpc-clusters.html)
    # in the Amazon DocumentDB Developer Guide.
    #
    # Valid Values: `IPV4` | `DUAL`
    member network_type : ::String, "NetworkType",
      query: {key: "NetworkType", kind: :scalar}

    # Specifies whether to copy all tags from the restored DB cluster to
    # snapshots of the restored DB cluster. The default is not to copy them.
    member copy_tags_to_snapshot : ::Bool, "CopyTagsToSnapshot",
      query: {key: "CopyTagsToSnapshot", kind: :scalar}

    define_shape_methods
  end

  class RestoreDBClusterToPointInTimeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::DocDB::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  # Amazon SNS has responded that there is a problem with the specified
  # topic.
  class SNSInvalidTopicFault < ServiceError
    query_error
  end

  # You do not have permission to publish to the SNS topic Amazon Resource
  # Name (ARN).
  class SNSNoAuthorizationFault < ServiceError
    query_error
  end

  # The SNS topic Amazon Resource Name (ARN) does not exist.
  class SNSTopicArnNotFoundFault < ServiceError
    query_error
  end

  # Specifies any Amazon DocumentDB Serverless properties or limits that
  # differ between Amazon DocumentDB engine versions. You can test the
  # values of this attribute when deciding which Amazon DocumentDB version
  # to use in a new or upgraded cluster. You can also retrieve the version
  # of an existing cluster and check whether that version supports certain
  # Amazon DocumentDB Serverless features before you attempt to use those
  # features.
  class ServerlessV2FeaturesSupport
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The minimum number of Amazon DocumentDB capacity units (DCUs) for an
    # instance in an Amazon DocumentDB Serverless cluster. You can specify
    # DCU values in half-step increments, such as 8, 8.5, 9, and so on.
    member min_capacity : ::Float64, "MinCapacity",
      xml_read: {name: "MinCapacity", kind: :read_f64}

    # The maximum number of Amazon DocumentDB capacity units (DCUs) for an
    # instance in an Amazon DocumentDB Serverless cluster. You can specify
    # DCU values in half-step increments, such as 32, 32.5, 33, and so on.
    member max_capacity : ::Float64, "MaxCapacity",
      xml_read: {name: "MaxCapacity", kind: :read_f64}

    define_shape_methods
  end

  # Contains details about a specific Amazon DocumentDB Serverless platform
  # version, including its version number, status, engine, and supported
  # features.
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

    # Specifies any Amazon DocumentDB Serverless v2 properties or limits
    # that differ between platform versions. You can retrieve the platform
    # version of an existing cluster and check whether it supports specific
    # features before you use them.
    member serverless_v2_features_support : AWS::DocDB::ServerlessV2FeaturesSupport, "ServerlessV2FeaturesSupport",
      xml_read: {name: "ServerlessV2FeaturesSupport", kind: :struct}

    # The status of the serverless platform. Valid statuses are the
    # following:
    #
    # - `enabled` - The platform version is in use.
    # - `disabled` - The platform version is not in use.
    member status : ::String, "Status",
      xml_read: {name: "Status", kind: :read_text}

    # Specifies whether this platform version is the default version for the
    # engine. The default platform version is the version used for new DB
    # clusters.
    member is_default : ::Bool, "IsDefault",
      xml_read: {name: "IsDefault", kind: :read_bool}

    define_shape_methods
  end

  # Contains the result of a successful invocation of the
  # `DescribeServerlessV2PlatformVersions` operation.
  class ServerlessV2PlatformVersionsMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A list of `ServerlessV2PlatformVersionInfo` elements.
    member serverless_v2_platform_versions : ::Array(AWS::DocDB::ServerlessV2PlatformVersionInfo), "ServerlessV2PlatformVersions",
      xml_read: {name: "ServerlessV2PlatformVersions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Sets the scaling configuration of an Amazon DocumentDB Serverless
  # cluster.
  class ServerlessV2ScalingConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The minimum number of Amazon DocumentDB capacity units (DCUs) for an
    # instance in an Amazon DocumentDB Serverless cluster. You can specify
    # DCU values in half-step increments, such as 8, 8.5, 9, and so on.
    member min_capacity : ::Float64, "MinCapacity",
      query: {key: "MinCapacity", kind: :scalar}

    # The maximum number of Amazon DocumentDB capacity units (DCUs) for an
    # instance in an Amazon DocumentDB Serverless cluster. You can specify
    # DCU values in half-step increments, such as 32, 32.5, 33, and so on.
    member max_capacity : ::Float64, "MaxCapacity",
      query: {key: "MaxCapacity", kind: :scalar}

    define_shape_methods
  end

  # Retrieves the scaling configuration for an Amazon DocumentDB Serverless
  # cluster.
  class ServerlessV2ScalingConfigurationInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The minimum number of Amazon DocumentDB capacity units (DCUs) for an
    # instance in an Amazon DocumentDB Serverless cluster. You can specify
    # DCU values in half-step increments, such as 8, 8.5, 9, and so on.
    member min_capacity : ::Float64, "MinCapacity",
      xml_read: {name: "MinCapacity", kind: :read_f64}

    # The maximum number of Amazon DocumentDB capacity units (DCUs) for an
    # instance in an Amazon DocumentDB Serverless cluster. You can specify
    # DCU values in half-step increments, such as 32, 32.5, 33, and so on.
    member max_capacity : ::Float64, "MaxCapacity",
      xml_read: {name: "MaxCapacity", kind: :read_f64}

    define_shape_methods
  end

  # You have exceeded the maximum number of accounts that you can share a
  # manual DB snapshot with.
  class SharedSnapshotQuotaExceededFault < ServiceError
    query_error
  end

  # The request would cause you to exceed the allowed number of snapshots.
  class SnapshotQuotaExceededFault < ServiceError
    query_error
  end

  # The requested source could not be found.
  class SourceNotFoundFault < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::DocDB::SourceType, SourceType,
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
    # The identifier of the cluster to restart. Example:
    # `docdb-2019-05-28-15-24-52`
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class StartDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::DocDB::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  class StopDBClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the cluster to stop. Example:
    # `docdb-2019-05-28-15-24-52`
    member db_cluster_identifier : ::String, "DBClusterIdentifier", required: true,
      query: {key: "DBClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class StopDBClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member db_cluster : AWS::DocDB::DBCluster, "DBCluster",
      xml_read: {name: "DBCluster", kind: :struct}

    define_shape_methods
  end

  # The request would cause you to exceed the allowed amount of storage
  # available across all instances.
  class StorageQuotaExceededFault < ServiceError
    query_error
  end

  # Storage of the specified `StorageType` can't be associated with the DB
  # instance.
  class StorageTypeNotSupportedFault < ServiceError
    query_error
  end

  # Detailed information about a subnet.
  class Subnet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies the identifier of the subnet.
    member subnet_identifier : ::String, "SubnetIdentifier",
      xml_read: {name: "SubnetIdentifier", kind: :read_text}

    # Specifies the Availability Zone for the subnet.
    member subnet_availability_zone : AWS::DocDB::AvailabilityZone, "SubnetAvailabilityZone",
      xml_read: {name: "SubnetAvailabilityZone", kind: :struct}

    # Specifies the status of the subnet.
    member subnet_status : ::String, "SubnetStatus",
      xml_read: {name: "SubnetStatus", kind: :read_text}

    define_shape_methods
  end

  # The subnet is already in use in the Availability Zone.
  class SubnetAlreadyInUse < ServiceError
    query_error
  end

  # The provided subscription name already exists.
  class SubscriptionAlreadyExistFault < ServiceError
    query_error
  end

  # The provided category does not exist.
  class SubscriptionCategoryNotFoundFault < ServiceError
    query_error
  end

  # The subscription name does not exist.
  class SubscriptionNotFoundFault < ServiceError
    query_error
  end

  class SwitchoverGlobalClusterMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the Amazon DocumentDB global database cluster to
    # switch over. The identifier is the unique key assigned by the user
    # when the cluster is created. In other words, it's the name of the
    # global cluster. This parameter isn’t case-sensitive.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing global cluster (Amazon
    #   DocumentDB global database).
    # - Minimum length of 1. Maximum length of 255.
    #
    # Pattern: `[A-Za-z][0-9A-Za-z-:._]*`
    member global_cluster_identifier : ::String, "GlobalClusterIdentifier", required: true,
      query: {key: "GlobalClusterIdentifier", kind: :scalar}

    # **Required.**
    # The identifier of the secondary Amazon DocumentDB cluster to promote
    # to the new primary for the global database cluster. Use the Amazon
    # Resource Name (ARN) for the identifier so that Amazon DocumentDB can
    # locate the cluster in its Amazon Web Services region.
    #
    # Constraints:
    #
    # - Must match the identifier of an existing secondary cluster.
    # - Minimum length of 1. Maximum length of 255.
    #
    # Pattern: `[A-Za-z][0-9A-Za-z-:._]*`
    member target_db_cluster_identifier : ::String, "TargetDbClusterIdentifier", required: true,
      query: {key: "TargetDbClusterIdentifier", kind: :scalar}

    define_shape_methods
  end

  class SwitchoverGlobalClusterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member global_cluster : AWS::DocDB::GlobalCluster, "GlobalCluster",
      xml_read: {name: "GlobalCluster", kind: :struct}

    define_shape_methods
  end

  # Metadata assigned to an Amazon DocumentDB resource consisting of a
  # key-value pair.
  class Tag
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The required name of the tag. The string value can be from 1 to 128
    # Unicode characters in length and can't be prefixed with "`aws:`" or
    # "`rds:`". The string can contain only the set of Unicode letters,
    # digits, white space, '_', '.', '/', '=', '+', '-' (Java regex:
    # "^([\\p{L}\\p{Z}\\p{N}_.:/=+\\-]*)$").
    member key : ::String, "Key",
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # The optional value of the tag. The string value can be from 1 to 256
    # Unicode characters in length and can't be prefixed with "`aws:`" or
    # "`rds:`". The string can contain only the set of Unicode letters,
    # digits, white space, '_', '.', '/', '=', '+', '-' (Java regex:
    # "^([\\p{L}\\p{Z}\\p{N}_.:/=+\\-]*)$").
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # Represents the output of ListTagsForResource.
  class TagListMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of one or more tags.
    member tag_list : ::Array(AWS::DocDB::Tag), "TagList",
      xml_read: {name: "TagList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The version of the database engine that an instance can be upgraded to.
  class UpgradeTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the upgrade target database engine.
    member engine : ::String, "Engine",
      xml_read: {name: "Engine", kind: :read_text}

    # The version number of the upgrade target database engine.
    member engine_version : ::String, "EngineVersion",
      xml_read: {name: "EngineVersion", kind: :read_text}

    # The version of the database engine that an instance can be upgraded
    # to.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # A value that indicates whether the target version is applied to any
    # source DB instances that have `AutoMinorVersionUpgrade` set to `true`.
    member auto_upgrade : ::Bool, "AutoUpgrade",
      xml_read: {name: "AutoUpgrade", kind: :read_bool}

    # A value that indicates whether a database engine is upgraded to a
    # major version.
    member is_major_version_upgrade : ::Bool, "IsMajorVersionUpgrade",
      xml_read: {name: "IsMajorVersionUpgrade", kind: :read_bool}

    define_shape_methods
  end

  # Used as a response element for queries on virtual private cloud (VPC)
  # security group membership.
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
