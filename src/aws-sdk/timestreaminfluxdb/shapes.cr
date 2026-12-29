require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::TimestreamInfluxDB
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::AutomatedDbBackupType, AutomatedDbBackupType,
    {Hourly, "HOURLY", ""},
    {Daily, "DAILY", ""},
    {Weekly, "WEEKLY", ""},
    {Monthly, "MONTHLY", ""},
    {CustomSchedule, "CUSTOM_SCHEDULE", ""},
    {Continuous, "CONTINUOUS", ""},
  )

  # Configuration for node modes in the DbCluster.
  #
  # Deprecated. Use deploymentConfiguration to define the cluster topology
  # instead.
  class ClusterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of instances in the DbCluster which can both ingest and
    # query.
    member ingest_query_instances : ::Int32, "ingestQueryInstances"

    # The number of instances in the DbCluster which can only query.
    member query_only_instances : ::Int32, "queryOnlyInstances"

    # Indicates if the compactor instance is a standalone instance or not.
    member dedicated_compactor : ::Bool, "dedicatedCompactor"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::ClusterDeploymentType, ClusterDeploymentType,
    {MultiNodeReadReplicas, "MULTI_NODE_READ_REPLICAS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::ClusterStatus, ClusterStatus,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Available, "AVAILABLE", ""},
    {Failed, "FAILED", ""},
    {Deleted, "DELETED", ""},
    {Maintenance, "MAINTENANCE", ""},
    {UpdatingInstanceType, "UPDATING_INSTANCE_TYPE", ""},
    {Rebooting, "REBOOTING", ""},
    {RebootFailed, "REBOOT_FAILED", ""},
    {PartiallyAvailable, "PARTIALLY_AVAILABLE", ""},
    {Restoring, "RESTORING", ""},
    {RestoreFailed, "RESTORE_FAILED", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier for the Timestream for InfluxDB resource associated
    # with the request.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of Timestream for InfluxDB resource associated with the
    # request.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request conflicts with an existing resource in Timestream for
  # InfluxDB.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateDbBackupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the backup. Must be unique within the account and region.
    member name : ::String, "name", required: true

    # **Required.**
    # The id of the DB instance or DB cluster to back up.
    member db_resource_id : ::String, "dbResourceId", required: true

    # The number of days to retain the backup. Valid values are 1 to 3650.
    member retention_days : ::Int32, "retentionDays"

    # A list of key-value pairs to associate with the backup.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateDbBackupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Service-generated unique identifier of the backup.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the backup.
    member arn : ::String, "arn", required: true

    # The customer-provided name of the backup.
    member name : ::String, "name"

    # The current status of the backup.
    member status : (AWS::TimestreamInfluxDB::DbBackupStatus | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::DbBackupStatus

    # The time when the backup was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date after which the backup will be automatically deleted.
    member expires_after : ::String, "expiresAfter"

    # The identifier of the DB resource that the backup was created from.
    member db_resource_id : ::String, "dbResourceId"

    # The type of backup.
    member type_ : (AWS::TimestreamInfluxDB::DbBackupType | ::String), "type", converter: AWS::TimestreamInfluxDB::Converters::DbBackupType

    # The engine type of the resource that the backup was created from.
    member engine_type : (AWS::TimestreamInfluxDB::EngineType | ::String), "engineType", converter: AWS::TimestreamInfluxDB::Converters::EngineType

    # The deployment type of the resource that the backup was created from.
    member deployment_type : (AWS::TimestreamInfluxDB::ResourceDeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::ResourceDeploymentType

    # The Amazon Web Services KMS key ARN used for encryption of the
    # resource at the time of backup.
    member kms_key_id : ::String, "kmsKeyId"

    # **Deprecated since 2026-09-28.** Use deploymentConfiguration instead.
    #
    # The cluster configuration of the resource at the time of backup.
    #
    # Deprecated. Use deploymentConfiguration to view the cluster topology
    # instead.
    member cluster_configuration : AWS::TimestreamInfluxDB::ClusterConfiguration, "clusterConfiguration"

    # The deployment configuration of the resource at the time of backup.
    member deployment_configuration : AWS::TimestreamInfluxDB::DeploymentConfiguration::Type, "deploymentConfiguration", converter: AWS::TimestreamInfluxDB::DeploymentConfiguration

    # The identifier of the DB parameter group associated with the backup.
    member db_parameter_group_id : ::String, "dbParameterGroupId"

    # The DB instance type of the resource at the time of backup.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # The log delivery configuration of the resource at the time of backup.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # The failover mode of the resource at the time of backup.
    member failover_mode : (AWS::TimestreamInfluxDB::FailoverMode | ::String), "failoverMode", converter: AWS::TimestreamInfluxDB::Converters::FailoverMode

    # The storage type of the resource at the time of backup.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The allocated storage of the resource at the time of backup, in GiB.
    member allocated_storage : ::Int32, "allocatedStorage"

    # The VPC subnet IDs associated with the resource at the time of backup.
    member vpc_subnet_ids : ::Array(::String), "vpcSubnetIds"

    # The VPC security group IDs associated with the resource at the time of
    # backup.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # Indicates whether the resource was publicly accessible at the time of
    # backup.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # The port number of the resource at the time of backup.
    member port : ::Int32, "port"

    # The network type of the resource at the time of backup.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # The ARN of the Secrets Manager secret containing the InfluxDB auth
    # parameters.
    member influx_auth_parameters_secret_arn : ::String, "influxAuthParametersSecretArn"

    # The maintenance schedule of the resource at the time of backup.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    define_shape_methods
  end

  class CreateDbClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that uniquely identifies the DB cluster when interacting with
    # the Amazon Timestream for InfluxDB API and CLI commands. This name
    # will also be a prefix included in the endpoint. DB cluster names must
    # be unique per customer and per region.
    member name : ::String, "name", required: true

    # The username of the initial admin user created in InfluxDB. Must start
    # with a letter and can't end with a hyphen or contain two consecutive
    # hyphens. For example, my-user1. This username will allow you to access
    # the InfluxDB UI to perform various administrative tasks and also use
    # the InfluxDB CLI to create an operator token. These attributes will be
    # stored in a secret created in Secrets Manager in your account.
    member username : ::String, "username"

    # The password of the initial admin user created in InfluxDB. This
    # password will allow you to access the InfluxDB UI to perform various
    # administrative tasks and also use the InfluxDB CLI to create an
    # operator token. These attributes will be stored in a secret created in
    # Secrets Manager in your account.
    member password : ::String, "password"

    # The name of the initial organization for the initial admin user in
    # InfluxDB. An InfluxDB organization is a workspace for a group of
    # users.
    member organization : ::String, "organization"

    # The name of the initial InfluxDB bucket. All InfluxDB data is stored
    # in a bucket. A bucket combines the concept of a database and a
    # retention period (the duration of time that each data point persists).
    # A bucket belongs to an organization.
    member bucket : ::String, "bucket"

    # The port number on which InfluxDB accepts connections.
    #
    # Valid Values: 1024-65535
    #
    # Default: 8086 for InfluxDB v2, 8181 for InfluxDB v3
    #
    # Constraints: The value can't be 2375-2376, 7788-7799, 8090, or
    # 51678-51680
    member port : ::Int32, "port"

    # The ID of the DB parameter group to assign to your DB cluster. DB
    # parameter groups specify how the database is configured. For example,
    # DB parameter groups can specify the limit for query concurrency.
    member db_parameter_group_identifier : ::String, "dbParameterGroupIdentifier"

    # The Timestream for InfluxDB DB instance type to run InfluxDB on.
    #
    # Optional when you define the cluster topology with
    # deploymentConfiguration, because the instance type is then specified
    # per node group.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # The Timestream for InfluxDB DB storage type to read and write InfluxDB
    # data.
    #
    # You can choose between three different types of provisioned Influx
    # IOPS Included storage according to your workload requirements:
    #
    # - Influx I/O Included 3000 IOPS
    # - Influx I/O Included 12000 IOPS
    # - Influx I/O Included 16000 IOPS
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The amount of storage to allocate for your DB storage type in GiB
    # (gibibytes).
    member allocated_storage : ::Int32, "allocatedStorage"

    # Specifies whether the network type of the Timestream for InfluxDB
    # cluster is IPv4, which can communicate over IPv4 protocol only, or
    # DUAL, which can communicate over both IPv4 and IPv6 protocols.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # Configures the Timestream for InfluxDB cluster with a public IP to
    # facilitate access from outside the VPC.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # **Required.**
    # A list of VPC subnet IDs to associate with the DB cluster. Provide at
    # least two VPC subnet IDs in different Availability Zones when
    # deploying with a Multi-AZ standby.
    member vpc_subnet_ids : ::Array(::String), "vpcSubnetIds", required: true

    # **Required.**
    # A list of VPC security group IDs to associate with the Timestream for
    # InfluxDB cluster.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds", required: true

    # Specifies the type of cluster to create.
    member deployment_type : (AWS::TimestreamInfluxDB::ClusterDeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::ClusterDeploymentType

    # The compute topology for the cluster, defined as a set of node groups.
    # Use deploymentConfiguration to allocate compute per function: ingest,
    # query, compaction, and processing. A deployment configuration becomes
    # the source of truth for the cluster's topology. Timestream for
    # InfluxDB then ignores any node-count parameters in the associated DB
    # parameter group.
    member deployment_configuration : AWS::TimestreamInfluxDB::DeploymentConfiguration::Type, "deploymentConfiguration", converter: AWS::TimestreamInfluxDB::DeploymentConfiguration

    # Specifies the behavior of failure recovery when the primary node of
    # the cluster fails.
    member failover_mode : (AWS::TimestreamInfluxDB::FailoverMode | ::String), "failoverMode", converter: AWS::TimestreamInfluxDB::Converters::FailoverMode

    # Configuration for sending InfluxDB engine logs to a specified S3
    # bucket.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # Specifies the maintenance schedule for the DB cluster, including the
    # preferred maintenance window and timezone.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    # A list of backup configurations to enable automated backups for the DB
    # cluster.
    member db_backup_configurations : ::Array(AWS::TimestreamInfluxDB::DbBackupConfiguration), "dbBackupConfigurations"

    # The Amazon Web Services KMS key identifier to use for encryption of
    # the DB cluster. Can be a key ID, key ARN, alias name, or alias ARN.
    member kms_key_id : ::String, "kmsKeyId"

    # A list of key-value pairs to associate with the DB instance.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ", organization="
      @organization.inspect(io)
      io << ", bucket="
      @bucket.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", db_parameter_group_identifier="
      @db_parameter_group_identifier.inspect(io)
      io << ", db_instance_type="
      @db_instance_type.inspect(io)
      io << ", db_storage_type="
      @db_storage_type.inspect(io)
      io << ", allocated_storage="
      @allocated_storage.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ", publicly_accessible="
      @publicly_accessible.inspect(io)
      io << ", vpc_subnet_ids="
      @vpc_subnet_ids.inspect(io)
      io << ", vpc_security_group_ids="
      @vpc_security_group_ids.inspect(io)
      io << ", deployment_type="
      @deployment_type.inspect(io)
      io << ", deployment_configuration="
      @deployment_configuration.inspect(io)
      io << ", failover_mode="
      @failover_mode.inspect(io)
      io << ", log_delivery_configuration="
      @log_delivery_configuration.inspect(io)
      io << ", maintenance_schedule="
      @maintenance_schedule.inspect(io)
      io << ", db_backup_configurations="
      @db_backup_configurations.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateDbClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A service-generated unique identifier.
    member db_cluster_id : ::String, "dbClusterId"

    # The status of the DB cluster.
    member db_cluster_status : (AWS::TimestreamInfluxDB::ClusterStatus | ::String), "dbClusterStatus", converter: AWS::TimestreamInfluxDB::Converters::ClusterStatus

    define_shape_methods
  end

  class CreateDbInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that uniquely identifies the DB instance when interacting
    # with the Amazon Timestream for InfluxDB API and CLI commands. This
    # name will also be a prefix included in the endpoint. DB instance names
    # must be unique per customer and per region.
    member name : ::String, "name", required: true

    # The username of the initial admin user created in InfluxDB. Must start
    # with a letter and can't end with a hyphen or contain two consecutive
    # hyphens. For example, my-user1. This username will allow you to access
    # the InfluxDB UI to perform various administrative tasks and also use
    # the InfluxDB CLI to create an operator token. These attributes will be
    # stored in a Secret created in Amazon Secrets Manager in your account.
    member username : ::String, "username"

    # **Required.**
    # The password of the initial admin user created in InfluxDB v2. This
    # password will allow you to access the InfluxDB UI to perform various
    # administrative tasks and also use the InfluxDB CLI to create an
    # operator token. These attributes will be stored in a Secret created in
    # Secrets Manager in your account.
    member password : ::String, "password", required: true

    # The name of the initial organization for the initial admin user in
    # InfluxDB. An InfluxDB organization is a workspace for a group of
    # users.
    member organization : ::String, "organization"

    # The name of the initial InfluxDB bucket. All InfluxDB data is stored
    # in a bucket. A bucket combines the concept of a database and a
    # retention period (the duration of time that each data point persists).
    # A bucket belongs to an organization.
    member bucket : ::String, "bucket"

    # **Required.**
    # The Timestream for InfluxDB DB instance type to run InfluxDB on.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType, required: true

    # **Required.**
    # A list of VPC subnet IDs to associate with the DB instance. Provide at
    # least two VPC subnet IDs in different availability zones when
    # deploying with a Multi-AZ standby.
    member vpc_subnet_ids : ::Array(::String), "vpcSubnetIds", required: true

    # **Required.**
    # A list of VPC security group IDs to associate with the DB instance.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds", required: true

    # Configures the DB instance with a public IP to facilitate access.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # The Timestream for InfluxDB DB storage type to read and write InfluxDB
    # data.
    #
    # You can choose between 3 different types of provisioned Influx IOPS
    # included storage according to your workloads requirements:
    #
    # - Influx IO Included 3000 IOPS
    # - Influx IO Included 12000 IOPS
    # - Influx IO Included 16000 IOPS
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # **Required.**
    # The amount of storage to allocate for your DB storage type in GiB
    # (gibibytes).
    member allocated_storage : ::Int32, "allocatedStorage", required: true

    # The id of the DB parameter group to assign to your DB instance. DB
    # parameter groups specify how the database is configured. For example,
    # DB parameter groups can specify the limit for query concurrency.
    member db_parameter_group_identifier : ::String, "dbParameterGroupIdentifier"

    # Specifies whether the DB instance will be deployed as a standalone
    # instance or with a Multi-AZ standby for high availability.
    member deployment_type : (AWS::TimestreamInfluxDB::DeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::DeploymentType

    # Configuration for sending InfluxDB engine logs to a specified S3
    # bucket.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # Specifies the maintenance schedule for the DB instance, including the
    # preferred maintenance window and timezone.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    # A list of key-value pairs to associate with the DB instance.
    member tags : ::Hash(::String, ::String), "tags"

    # The port number on which InfluxDB accepts connections.
    #
    # Valid Values: 1024-65535
    #
    # Default: 8086
    #
    # Constraints: The value can't be 2375-2376, 7788-7799, 8090, or
    # 51678-51680
    member port : ::Int32, "port"

    # Specifies whether the networkType of the Timestream for InfluxDB
    # instance is IPV4, which can communicate over IPv4 protocol only, or
    # DUAL, which can communicate over both IPv4 and IPv6 protocols.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # A list of backup configurations to enable automated backups for the DB
    # instance.
    member db_backup_configurations : ::Array(AWS::TimestreamInfluxDB::DbBackupConfiguration), "dbBackupConfigurations"

    # The Amazon Web Services KMS key identifier to use for encryption of
    # the DB instance. Can be a key ID, key ARN, alias name, or alias ARN.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ", organization="
      @organization.inspect(io)
      io << ", bucket="
      @bucket.inspect(io)
      io << ", db_instance_type="
      @db_instance_type.inspect(io)
      io << ", vpc_subnet_ids="
      @vpc_subnet_ids.inspect(io)
      io << ", vpc_security_group_ids="
      @vpc_security_group_ids.inspect(io)
      io << ", publicly_accessible="
      @publicly_accessible.inspect(io)
      io << ", db_storage_type="
      @db_storage_type.inspect(io)
      io << ", allocated_storage="
      @allocated_storage.inspect(io)
      io << ", db_parameter_group_identifier="
      @db_parameter_group_identifier.inspect(io)
      io << ", deployment_type="
      @deployment_type.inspect(io)
      io << ", log_delivery_configuration="
      @log_delivery_configuration.inspect(io)
      io << ", maintenance_schedule="
      @maintenance_schedule.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ", db_backup_configurations="
      @db_backup_configurations.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ">"
    end
  end

  class CreateDbInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A service-generated unique identifier.
    member id : ::String, "id", required: true

    # **Required.**
    # The customer-supplied name that uniquely identifies the DB instance
    # when interacting with the Amazon Timestream for InfluxDB API and CLI
    # commands.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DB instance.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A list of VPC subnet IDs associated with the DB instance.
    member vpc_subnet_ids : ::Array(::String), "vpcSubnetIds", required: true

    # The status of the DB instance.
    member status : (AWS::TimestreamInfluxDB::Status | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::Status

    # The endpoint used to connect to InfluxDB. The default InfluxDB port is
    # 8086.
    member endpoint : ::String, "endpoint"

    # The port number on which InfluxDB accepts connections. The default
    # value is 8086.
    member port : ::Int32, "port"

    # Specifies whether the networkType of the Timestream for InfluxDB
    # instance is IPV4, which can communicate over IPv4 protocol only, or
    # DUAL, which can communicate over both IPv4 and IPv6 protocols.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # The Timestream for InfluxDB instance type that InfluxDB runs on.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # The Timestream for InfluxDB DB storage type that InfluxDB stores data
    # on.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The amount of storage allocated for your DB storage type (in
    # gibibytes).
    member allocated_storage : ::Int32, "allocatedStorage"

    # Specifies whether the Timestream for InfluxDB is deployed as Single-AZ
    # or with a MultiAZ Standby for High availability.
    member deployment_type : (AWS::TimestreamInfluxDB::DeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::DeploymentType

    # Indicates if the DB instance has a public IP to facilitate access.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # A list of VPC security group IDs associated with the DB instance.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # The id of the DB parameter group assigned to your DB instance.
    member db_parameter_group_identifier : ::String, "dbParameterGroupIdentifier"

    # The Availability Zone in which the DB instance resides.
    member availability_zone : ::String, "availabilityZone"

    # The Availability Zone in which the standby instance is located when
    # deploying with a MultiAZ standby instance.
    member secondary_availability_zone : ::String, "secondaryAvailabilityZone"

    # Configuration for sending InfluxDB engine logs to send to specified S3
    # bucket.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # The Amazon Resource Name (ARN) of the Secrets Manager secret
    # containing the initial InfluxDB authorization parameters. The secret
    # value is a JSON formatted key-value pair holding InfluxDB
    # authorization values: organization, bucket, username, and password.
    member influx_auth_parameters_secret_arn : ::String, "influxAuthParametersSecretArn"

    # Specifies the DbCluster to which this DbInstance belongs to.
    member db_cluster_id : ::String, "dbClusterId"

    # Specifies the DbInstance's role in the cluster.
    member instance_mode : (AWS::TimestreamInfluxDB::InstanceMode | ::String), "instanceMode", converter: AWS::TimestreamInfluxDB::Converters::InstanceMode

    # Specifies the DbInstance's roles in the cluster.
    member instance_modes : ::Array((AWS::TimestreamInfluxDB::InstanceMode | ::String)), "instanceModes", converter: ::JSON::ArrayConverter(AWS::TimestreamInfluxDB::Converters::InstanceMode)

    # The maintenance schedule for the DB instance.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    # The timestamp of the last completed maintenance operation on the DB
    # instance.
    member last_maintenance_time : ::Time, "lastMaintenanceTime", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of the next scheduled maintenance operation on the DB
    # instance.
    member next_maintenance_time : ::Time, "nextMaintenanceTime", converter: AWS::JSON::DateTimeStringConverter

    # The backup configurations for the DB instance.
    member db_backup_configurations : ::Array(AWS::TimestreamInfluxDB::DbBackupConfigurationOutput), "dbBackupConfigurations"

    # The Amazon Web Services KMS key ARN used for encryption of the DB
    # instance.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  class CreateDbParameterGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DB parameter group. The name must be unique per
    # customer and per region.
    member name : ::String, "name", required: true

    # A description of the DB parameter group.
    member description : ::String, "description"

    # A list of the parameters that comprise the DB parameter group.
    member parameters : AWS::TimestreamInfluxDB::Parameters::Type, "parameters", converter: AWS::TimestreamInfluxDB::Parameters

    # A list of key-value pairs to associate with the DB parameter group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateDbParameterGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A service-generated unique identifier.
    member id : ::String, "id", required: true

    # **Required.**
    # The customer-supplied name that uniquely identifies the DB parameter
    # group when interacting with the Amazon Timestream for InfluxDB API and
    # CLI commands.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARM) of the DB parameter group.
    member arn : ::String, "arn", required: true

    # The description of the DB parameter group.
    member description : ::String, "description"

    # A list of the parameters that comprise the DB parameter group.
    member parameters : AWS::TimestreamInfluxDB::Parameters::Type, "parameters", converter: AWS::TimestreamInfluxDB::Parameters

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::DataFusionRuntimeType, DataFusionRuntimeType,
    {MultiThread, "multi-thread", ""},
    {MultiThreadAlt, "multi-thread-alt", ""},
  )

  # Specifies the configuration for an automated backup schedule.
  class DbBackupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of automated backup schedule. Valid values are HOURLY, DAILY,
    # WEEKLY, MONTHLY, CUSTOM_SCHEDULE, and CONTINUOUS.
    member type_ : (AWS::TimestreamInfluxDB::AutomatedDbBackupType | ::String), "type", converter: AWS::TimestreamInfluxDB::Converters::AutomatedDbBackupType, required: true

    # **Required.**
    # The number of days to retain automated backups. Valid values are 1 to
    # 365.
    member retention_days : ::Int32, "retentionDays", required: true

    # **Required.**
    # Specifies whether this backup configuration is enabled.
    member enabled : ::Bool, "enabled", required: true

    # A custom cron schedule expression for the backup. Required when type
    # is CUSTOM_SCHEDULE.
    member custom_schedule : ::String, "customSchedule"

    define_shape_methods
  end

  # Contains the configuration and status for an automated backup schedule.
  class DbBackupConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of automated backup schedule.
    member type_ : (AWS::TimestreamInfluxDB::AutomatedDbBackupType | ::String), "type", converter: AWS::TimestreamInfluxDB::Converters::AutomatedDbBackupType, required: true

    # **Required.**
    # The number of days automated backups are retained.
    member retention_days : ::Int32, "retentionDays", required: true

    # **Required.**
    # Indicates whether this backup configuration is enabled.
    member enabled : ::Bool, "enabled", required: true

    # The custom cron schedule expression for the backup, if applicable.
    member custom_schedule : ::String, "customSchedule"

    # The next scheduled time for an automated backup to be taken.
    member next_automated_backup_time : ::Time, "nextAutomatedBackupTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::DbBackupStatus, DbBackupStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Contains a summary of a Timestream for InfluxDB backup.
  class DbBackupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Service-generated unique identifier of the backup.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the backup.
    member arn : ::String, "arn", required: true

    # The customer-provided name of the backup.
    member name : ::String, "name"

    # The status of the backup. Valid values are IN_PROGRESS, COMPLETED,
    # FAILED, DELETING, and DELETED.
    member status : (AWS::TimestreamInfluxDB::DbBackupStatus | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::DbBackupStatus

    # The time when the backup was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date after which the backup will be automatically deleted.
    member expires_after : ::String, "expiresAfter"

    # The identifier of the DB resource that the backup was created from.
    member db_resource_id : ::String, "dbResourceId"

    # The type of backup. Valid values are HOURLY, DAILY, WEEKLY, MONTHLY,
    # CUSTOM_SCHEDULE, ON_DEMAND, and CONTINUOUS.
    member type_ : (AWS::TimestreamInfluxDB::DbBackupType | ::String), "type", converter: AWS::TimestreamInfluxDB::Converters::DbBackupType

    # The engine type of the resource that the backup was created from.
    member engine_type : (AWS::TimestreamInfluxDB::EngineType | ::String), "engineType", converter: AWS::TimestreamInfluxDB::Converters::EngineType

    # The deployment type of the resource that the backup was created from.
    member deployment_type : (AWS::TimestreamInfluxDB::ResourceDeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::ResourceDeploymentType

    # The Amazon Web Services KMS key ARN used for encryption of the
    # resource at the time of backup.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::DbBackupType, DbBackupType,
    {Hourly, "HOURLY", ""},
    {Daily, "DAILY", ""},
    {Weekly, "WEEKLY", ""},
    {Monthly, "MONTHLY", ""},
    {CustomSchedule, "CUSTOM_SCHEDULE", ""},
    {OnDemand, "ON_DEMAND", ""},
    {Continuous, "CONTINUOUS", ""},
  )

  # Describes a summary of a Timestream for InfluxDB cluster.
  class DbClusterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Service-generated unique identifier of the DB cluster to retrieve.
    member id : ::String, "id", required: true

    # **Required.**
    # Customer supplied name of the Timestream for InfluxDB cluster.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DB cluster.
    member arn : ::String, "arn", required: true

    # The status of the DB cluster.
    member status : (AWS::TimestreamInfluxDB::ClusterStatus | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::ClusterStatus

    # The endpoint used to connect to the Timestream for InfluxDB cluster
    # for write and read operations.
    member endpoint : ::String, "endpoint"

    # The endpoint used to connect to the Timestream for InfluxDB cluster
    # for read-only operations.
    member reader_endpoint : ::String, "readerEndpoint"

    # The port number on which InfluxDB accepts connections.
    member port : ::Int32, "port"

    # Deployment type of the DB cluster
    member deployment_type : (AWS::TimestreamInfluxDB::ClusterDeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::ClusterDeploymentType

    # The Timestream for InfluxDB DB instance type that InfluxDB runs on.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # Specifies whether the network type of the Timestream for InfluxDB
    # Cluster is IPv4, which can communicate over IPv4 protocol only, or
    # DUAL, which can communicate over both IPv4 and IPv6 protocols.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # The Timestream for InfluxDB DB storage type that InfluxDB stores data
    # on.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The amount of storage allocated for your DB storage type (in
    # gibibytes).
    member allocated_storage : ::Int32, "allocatedStorage"

    # The engine type of your DB cluster.
    member engine_type : (AWS::TimestreamInfluxDB::EngineType | ::String), "engineType", converter: AWS::TimestreamInfluxDB::Converters::EngineType

    define_shape_methods
  end

  # Contains a summary of a DB instance belonging to a DB cluster.
  class DbInstanceForClusterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated unique identifier of the DB instance.
    member id : ::String, "id", required: true

    # **Required.**
    # A service-generated name for the DB instance based on the
    # customer-supplied name for the DB cluster.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DB instance.
    member arn : ::String, "arn", required: true

    # The status of the DB instance.
    member status : (AWS::TimestreamInfluxDB::Status | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::Status

    # The endpoint used to connect to InfluxDB. The default InfluxDB port is
    # 8086.
    member endpoint : ::String, "endpoint"

    # The port number on which InfluxDB accepts connections.
    member port : ::Int32, "port"

    # Specifies whether the network type of the Timestream for InfluxDB
    # instance is IPv4, which can communicate over IPv4 protocol only, or
    # DUAL, which can communicate over both IPv4 and IPv6 protocols.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # The Timestream for InfluxDB instance type to run InfluxDB on.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # The storage type for your DB instance.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The amount of storage allocated for your DB storage type in GiB
    # (gibibytes).
    member allocated_storage : ::Int32, "allocatedStorage"

    # Specifies the deployment type if applicable.
    member deployment_type : (AWS::TimestreamInfluxDB::DeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::DeploymentType

    # Specifies the DB instance's role in the cluster.
    member instance_mode : (AWS::TimestreamInfluxDB::InstanceMode | ::String), "instanceMode", converter: AWS::TimestreamInfluxDB::Converters::InstanceMode

    # Specifies the DB instance's roles in the cluster.
    member instance_modes : ::Array((AWS::TimestreamInfluxDB::InstanceMode | ::String)), "instanceModes", converter: ::JSON::ArrayConverter(AWS::TimestreamInfluxDB::Converters::InstanceMode)

    define_shape_methods
  end

  # Contains a summary of a DB instance.
  class DbInstanceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated unique identifier of the DB instance.
    member id : ::String, "id", required: true

    # **Required.**
    # This customer-supplied name uniquely identifies the DB instance when
    # interacting with the Amazon Timestream for InfluxDB API and CLI
    # commands.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DB instance.
    member arn : ::String, "arn", required: true

    # The status of the DB instance.
    member status : (AWS::TimestreamInfluxDB::Status | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::Status

    # The endpoint used to connect to InfluxDB. The default InfluxDB port is
    # 8086.
    member endpoint : ::String, "endpoint"

    # The port number on which InfluxDB accepts connections.
    member port : ::Int32, "port"

    # Specifies whether the networkType of the Timestream for InfluxDB
    # instance is IPV4, which can communicate over IPv4 protocol only, or
    # DUAL, which can communicate over both IPv4 and IPv6 protocols.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # The Timestream for InfluxDB instance type to run InfluxDB on.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # The storage type for your DB instance.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The amount of storage to allocate for your DbStorageType in GiB
    # (gibibytes).
    member allocated_storage : ::Int32, "allocatedStorage"

    # Single-Instance or with a MultiAZ Standby for High availability.
    member deployment_type : (AWS::TimestreamInfluxDB::DeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::DeploymentType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::DbInstanceType, DbInstanceType,
    {DbInfluxMedium, "db.influx.medium", ""},
    {DbInfluxLarge, "db.influx.large", ""},
    {DbInfluxXlarge, "db.influx.xlarge", ""},
    {DbInflux2Xlarge, "db.influx.2xlarge", ""},
    {DbInflux4Xlarge, "db.influx.4xlarge", ""},
    {DbInflux8Xlarge, "db.influx.8xlarge", ""},
    {DbInflux12Xlarge, "db.influx.12xlarge", ""},
    {DbInflux16Xlarge, "db.influx.16xlarge", ""},
    {DbInflux24Xlarge, "db.influx.24xlarge", ""},
  )

  # Contains a summary of a DB parameter group.
  class DbParameterGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A service-generated unique identifier.
    member id : ::String, "id", required: true

    # **Required.**
    # This customer-supplied name uniquely identifies the parameter group.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DB parameter group.
    member arn : ::String, "arn", required: true

    # A description of the DB parameter group.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::DbStorageType, DbStorageType,
    {InfluxIoIncludedT1, "InfluxIOIncludedT1", ""},
    {InfluxIoIncludedT2, "InfluxIOIncludedT2", ""},
    {InfluxIoIncludedT3, "InfluxIOIncludedT3", ""},
  )

  class DeleteDbBackupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the backup to delete.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class DeleteDbBackupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Service-generated unique identifier of the deleted backup.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted backup.
    member arn : ::String, "arn", required: true

    # The customer-provided name of the deleted backup.
    member name : ::String, "name"

    # The current status of the backup.
    member status : (AWS::TimestreamInfluxDB::DbBackupStatus | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::DbBackupStatus

    # The time when the backup was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date after which the backup was set to be automatically deleted.
    member expires_after : ::String, "expiresAfter"

    # The identifier of the DB resource that the backup was created from.
    member db_resource_id : ::String, "dbResourceId"

    # The type of backup.
    member type_ : (AWS::TimestreamInfluxDB::DbBackupType | ::String), "type", converter: AWS::TimestreamInfluxDB::Converters::DbBackupType

    # The engine type of the resource that the backup was created from.
    member engine_type : (AWS::TimestreamInfluxDB::EngineType | ::String), "engineType", converter: AWS::TimestreamInfluxDB::Converters::EngineType

    # The deployment type of the resource that the backup was created from.
    member deployment_type : (AWS::TimestreamInfluxDB::ResourceDeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::ResourceDeploymentType

    # The Amazon Web Services KMS key ARN used for encryption of the
    # resource at the time of backup.
    member kms_key_id : ::String, "kmsKeyId"

    # **Deprecated since 2026-09-28.** Use deploymentConfiguration instead.
    #
    # The cluster configuration of the resource at the time of backup.
    #
    # Deprecated. Use deploymentConfiguration to view the cluster topology
    # instead.
    member cluster_configuration : AWS::TimestreamInfluxDB::ClusterConfiguration, "clusterConfiguration"

    # The deployment configuration of the resource at the time of backup.
    member deployment_configuration : AWS::TimestreamInfluxDB::DeploymentConfiguration::Type, "deploymentConfiguration", converter: AWS::TimestreamInfluxDB::DeploymentConfiguration

    # The identifier of the DB parameter group associated with the backup.
    member db_parameter_group_id : ::String, "dbParameterGroupId"

    # The DB instance type of the resource at the time of backup.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # The log delivery configuration of the resource at the time of backup.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # The failover mode of the resource at the time of backup.
    member failover_mode : (AWS::TimestreamInfluxDB::FailoverMode | ::String), "failoverMode", converter: AWS::TimestreamInfluxDB::Converters::FailoverMode

    # The storage type of the resource at the time of backup.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The allocated storage of the resource at the time of backup, in GiB.
    member allocated_storage : ::Int32, "allocatedStorage"

    # The VPC subnet IDs associated with the resource at the time of backup.
    member vpc_subnet_ids : ::Array(::String), "vpcSubnetIds"

    # The VPC security group IDs associated with the resource at the time of
    # backup.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # Indicates whether the resource was publicly accessible at the time of
    # backup.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # The port number of the resource at the time of backup.
    member port : ::Int32, "port"

    # The network type of the resource at the time of backup.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # The ARN of the Secrets Manager secret containing the InfluxDB auth
    # parameters.
    member influx_auth_parameters_secret_arn : ::String, "influxAuthParametersSecretArn"

    # The maintenance schedule of the resource at the time of backup.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    define_shape_methods
  end

  class DeleteDbClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Service-generated unique identifier of the DB cluster.
    member db_cluster_id : ::String, "dbClusterId", required: true

    # Specifies whether to retain automated backups after the DB cluster is
    # deleted. If set to true, automated backups are not deleted and can be
    # restored later.
    member retain_automated_backups : ::Bool, "retainAutomatedBackups"

    define_shape_methods
  end

  class DeleteDbClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the DB cluster.
    member db_cluster_status : (AWS::TimestreamInfluxDB::ClusterStatus | ::String), "dbClusterStatus", converter: AWS::TimestreamInfluxDB::Converters::ClusterStatus

    define_shape_methods
  end

  class DeleteDbInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The id of the DB instance.
    member identifier : ::String, "identifier", required: true

    # Specifies whether to retain automated backups after the DB instance is
    # deleted. If set to true, automated backups are not deleted and can be
    # restored later.
    member retain_automated_backups : ::Bool, "retainAutomatedBackups"

    define_shape_methods
  end

  class DeleteDbInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A service-generated unique identifier.
    member id : ::String, "id", required: true

    # **Required.**
    # The customer-supplied name that uniquely identifies the DB instance
    # when interacting with the Amazon Timestream for InfluxDB API and CLI
    # commands.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DB instance.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A list of VPC subnet IDs associated with the DB instance.
    member vpc_subnet_ids : ::Array(::String), "vpcSubnetIds", required: true

    # The status of the DB instance.
    member status : (AWS::TimestreamInfluxDB::Status | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::Status

    # The endpoint used to connect to InfluxDB. The default InfluxDB port is
    # 8086.
    member endpoint : ::String, "endpoint"

    # The port number on which InfluxDB accepts connections.
    member port : ::Int32, "port"

    # Specifies whether the networkType of the Timestream for InfluxDB
    # instance is IPV4, which can communicate over IPv4 protocol only, or
    # DUAL, which can communicate over both IPv4 and IPv6 protocols.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # The Timestream for InfluxDB instance type that InfluxDB runs on.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # The Timestream for InfluxDB DB storage type that InfluxDB stores data
    # on.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The amount of storage allocated for your DB storage type (in
    # gibibytes).
    member allocated_storage : ::Int32, "allocatedStorage"

    # Specifies whether the Timestream for InfluxDB is deployed as Single-AZ
    # or with a MultiAZ Standby for High availability.
    member deployment_type : (AWS::TimestreamInfluxDB::DeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::DeploymentType

    # Indicates if the DB instance has a public IP to facilitate access.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # A list of VPC security group IDs associated with the DB instance.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # The id of the DB parameter group assigned to your DB instance.
    member db_parameter_group_identifier : ::String, "dbParameterGroupIdentifier"

    # The Availability Zone in which the DB instance resides.
    member availability_zone : ::String, "availabilityZone"

    # The Availability Zone in which the standby instance is located when
    # deploying with a MultiAZ standby instance.
    member secondary_availability_zone : ::String, "secondaryAvailabilityZone"

    # Configuration for sending InfluxDB engine logs to send to specified S3
    # bucket.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # The Amazon Resource Name (ARN) of the Secrets Manager secret
    # containing the initial InfluxDB authorization parameters. The secret
    # value is a JSON formatted key-value pair holding InfluxDB
    # authorization values: organization, bucket, username, and password.
    member influx_auth_parameters_secret_arn : ::String, "influxAuthParametersSecretArn"

    # Specifies the DbCluster to which this DbInstance belongs to.
    member db_cluster_id : ::String, "dbClusterId"

    # Specifies the DbInstance's role in the cluster.
    member instance_mode : (AWS::TimestreamInfluxDB::InstanceMode | ::String), "instanceMode", converter: AWS::TimestreamInfluxDB::Converters::InstanceMode

    # Specifies the DbInstance's roles in the cluster.
    member instance_modes : ::Array((AWS::TimestreamInfluxDB::InstanceMode | ::String)), "instanceModes", converter: ::JSON::ArrayConverter(AWS::TimestreamInfluxDB::Converters::InstanceMode)

    # The maintenance schedule for the DB instance.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    # The timestamp of the last completed maintenance operation on the DB
    # instance.
    member last_maintenance_time : ::Time, "lastMaintenanceTime", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of the next scheduled maintenance operation on the DB
    # instance.
    member next_maintenance_time : ::Time, "nextMaintenanceTime", converter: AWS::JSON::DateTimeStringConverter

    # The backup configurations that were associated with the deleted DB
    # instance.
    member db_backup_configurations : ::Array(AWS::TimestreamInfluxDB::DbBackupConfigurationOutput), "dbBackupConfigurations"

    # The Amazon Web Services KMS key ARN that was used for encryption of
    # the deleted DB instance.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  # Defines the compute topology of a Timestream for InfluxDB cluster as a set
  # of node groups for a specific database engine. For InfluxDB 3 Enterprise,
  # use the InfluxDBv3Enterprise member to allocate compute per function:
  # ingest, query, compaction, and processing.
  module DeploymentConfiguration
    module Readers
      define_variant_readers(
        {as_influx_d_bv3_enterprise, Variants::InfluxDBv3Enterprise, AWS::TimestreamInfluxDB::InfluxDBv3EnterpriseDeploymentConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The deployment configuration for an InfluxDB 3 Enterprise cluster.
      class InfluxDBv3Enterprise
        getter value : AWS::TimestreamInfluxDB::InfluxDBv3EnterpriseDeploymentConfiguration

        def initialize(@value : AWS::TimestreamInfluxDB::InfluxDBv3EnterpriseDeploymentConfiguration)
        end

        include Readers
        override_variant_reader(as_influx_d_bv3_enterprise, AWS::TimestreamInfluxDB::InfluxDBv3EnterpriseDeploymentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TimestreamInfluxDB::InfluxDBv3EnterpriseDeploymentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::InfluxDBv3Enterprise | Unknown

    define_variant_factories(
      {influx_d_bv3_enterprise, InfluxDBv3Enterprise, AWS::TimestreamInfluxDB::InfluxDBv3EnterpriseDeploymentConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "InfluxDBv3Enterprise" then Variants::InfluxDBv3Enterprise.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DeploymentConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DeploymentConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::InfluxDBv3Enterprise then "InfluxDBv3Enterprise"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("TimestreamInfluxDB::DeploymentConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::TimestreamInfluxDB::DeploymentConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::TimestreamInfluxDB::DeploymentConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::TimestreamInfluxDB::DeploymentConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::TimestreamInfluxDB::DeploymentConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::DeploymentType, DeploymentType,
    {SingleAz, "SINGLE_AZ", ""},
    {WithMultiazStandby, "WITH_MULTIAZ_STANDBY", ""},
  )

  # Duration for InfluxDB parameters in Timestream for InfluxDB.
  class Duration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of duration for InfluxDB parameters.
    member duration_type : (AWS::TimestreamInfluxDB::DurationType | ::String), "durationType", converter: AWS::TimestreamInfluxDB::Converters::DurationType, required: true

    # **Required.**
    # The value of duration for InfluxDB parameters.
    member value : ::Int64, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::DurationType, DurationType,
    {Hours, "hours", ""},
    {Minutes, "minutes", ""},
    {Seconds, "seconds", ""},
    {Milliseconds, "milliseconds", ""},
    {Days, "days", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::EngineType, EngineType,
    {InfluxdbV2, "INFLUXDB_V2", ""},
    {InfluxdbV3Core, "INFLUXDB_V3_CORE", ""},
    {InfluxdbV3Enterprise, "INFLUXDB_V3_ENTERPRISE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::FailoverMode, FailoverMode,
    {Automatic, "AUTOMATIC", ""},
    {NoFailover, "NO_FAILOVER", ""},
  )

  class GetDbBackupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the backup to retrieve information for.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetDbBackupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Service-generated unique identifier of the backup.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the backup.
    member arn : ::String, "arn", required: true

    # The customer-provided name of the backup.
    member name : ::String, "name"

    # The current status of the backup.
    member status : (AWS::TimestreamInfluxDB::DbBackupStatus | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::DbBackupStatus

    # The time when the backup was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date after which the backup will be automatically deleted.
    member expires_after : ::String, "expiresAfter"

    # The identifier of the DB resource that the backup was created from.
    member db_resource_id : ::String, "dbResourceId"

    # The type of backup.
    member type_ : (AWS::TimestreamInfluxDB::DbBackupType | ::String), "type", converter: AWS::TimestreamInfluxDB::Converters::DbBackupType

    # The engine type of the resource that the backup was created from.
    member engine_type : (AWS::TimestreamInfluxDB::EngineType | ::String), "engineType", converter: AWS::TimestreamInfluxDB::Converters::EngineType

    # The deployment type of the resource that the backup was created from.
    member deployment_type : (AWS::TimestreamInfluxDB::ResourceDeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::ResourceDeploymentType

    # The Amazon Web Services KMS key ARN used for encryption of the
    # resource at the time of backup.
    member kms_key_id : ::String, "kmsKeyId"

    # **Deprecated since 2026-09-28.** Use deploymentConfiguration instead.
    #
    # The cluster configuration of the resource at the time of backup.
    #
    # Deprecated. Use deploymentConfiguration to view the cluster topology
    # instead.
    member cluster_configuration : AWS::TimestreamInfluxDB::ClusterConfiguration, "clusterConfiguration"

    # The deployment configuration of the resource at the time of backup.
    member deployment_configuration : AWS::TimestreamInfluxDB::DeploymentConfiguration::Type, "deploymentConfiguration", converter: AWS::TimestreamInfluxDB::DeploymentConfiguration

    # The identifier of the DB parameter group associated with the backup.
    member db_parameter_group_id : ::String, "dbParameterGroupId"

    # The DB instance type of the resource at the time of backup.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # The log delivery configuration of the resource at the time of backup.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # The failover mode of the resource at the time of backup.
    member failover_mode : (AWS::TimestreamInfluxDB::FailoverMode | ::String), "failoverMode", converter: AWS::TimestreamInfluxDB::Converters::FailoverMode

    # The storage type of the resource at the time of backup.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The allocated storage of the resource at the time of backup, in GiB.
    member allocated_storage : ::Int32, "allocatedStorage"

    # The VPC subnet IDs associated with the resource at the time of backup.
    member vpc_subnet_ids : ::Array(::String), "vpcSubnetIds"

    # The VPC security group IDs associated with the resource at the time of
    # backup.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # Indicates whether the resource was publicly accessible at the time of
    # backup.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # The port number of the resource at the time of backup.
    member port : ::Int32, "port"

    # The network type of the resource at the time of backup.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # The ARN of the Secrets Manager secret containing the InfluxDB auth
    # parameters.
    member influx_auth_parameters_secret_arn : ::String, "influxAuthParametersSecretArn"

    # The maintenance schedule of the resource at the time of backup.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    define_shape_methods
  end

  class GetDbClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Service-generated unique identifier of the DB cluster to retrieve.
    member db_cluster_id : ::String, "dbClusterId", required: true

    define_shape_methods
  end

  class GetDbClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Service-generated unique identifier of the DB cluster to retrieve.
    member id : ::String, "id", required: true

    # **Required.**
    # Customer-supplied name of the Timestream for InfluxDB cluster.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DB cluster.
    member arn : ::String, "arn", required: true

    # The status of the DB cluster.
    member status : (AWS::TimestreamInfluxDB::ClusterStatus | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::ClusterStatus

    # The endpoint used to connect to the Timestream for InfluxDB cluster
    # for write and read operations.
    member endpoint : ::String, "endpoint"

    # The endpoint used to connect to the Timestream for InfluxDB cluster
    # for read-only operations.
    member reader_endpoint : ::String, "readerEndpoint"

    # The port number on which InfluxDB accepts connections.
    member port : ::Int32, "port"

    # Deployment type of the DB cluster.
    member deployment_type : (AWS::TimestreamInfluxDB::ClusterDeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::ClusterDeploymentType

    # The Timestream for InfluxDB instance type that InfluxDB runs on.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # Specifies whether the network type of the Timestream for InfluxDB
    # cluster is IPv4, which can communicate over IPv4 protocol only, or
    # DUAL, which can communicate over both IPv4 and IPv6 protocols.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # The Timestream for InfluxDB DB storage type that InfluxDB stores data
    # on.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The amount of storage allocated for your DB storage type (in
    # gibibytes).
    member allocated_storage : ::Int32, "allocatedStorage"

    # The engine type of your DB cluster.
    member engine_type : (AWS::TimestreamInfluxDB::EngineType | ::String), "engineType", converter: AWS::TimestreamInfluxDB::Converters::EngineType

    # Indicates if the DB cluster has a public IP to facilitate access from
    # outside the VPC.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # The ID of the DB parameter group assigned to your DB cluster.
    member db_parameter_group_identifier : ::String, "dbParameterGroupIdentifier"

    # The ID of the DB parameter group actually applied to your DB cluster.
    # When the service applies optimized defaults, it creates a
    # service-managed DB parameter group and this field reflects that group,
    # while dbParameterGroupIdentifier reflects the customer-provided DB
    # parameter group. When no service-managed DB parameter group is
    # applied, this value matches dbParameterGroupIdentifier.
    member effective_db_parameter_group_identifier : ::String, "effectiveDbParameterGroupIdentifier"

    # Configuration for sending InfluxDB engine logs to send to specified S3
    # bucket.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # The maintenance schedule for the DB cluster.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    # The timestamp of the last completed maintenance operation on the DB
    # cluster.
    member last_maintenance_time : ::Time, "lastMaintenanceTime", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of the next scheduled maintenance operation on the DB
    # cluster.
    member next_maintenance_time : ::Time, "nextMaintenanceTime", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Resource Name (ARN) of the Secrets Manager secret
    # containing the initial InfluxDB authorization parameters. The secret
    # value is a JSON formatted key-value pair holding InfluxDB
    # authorization values: organization, bucket, username, and password.
    member influx_auth_parameters_secret_arn : ::String, "influxAuthParametersSecretArn"

    # A list of VPC subnet IDs associated with the DB cluster.
    member vpc_subnet_ids : ::Array(::String), "vpcSubnetIds"

    # A list of VPC security group IDs associated with the DB cluster.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # The configured failover mode for the DB cluster.
    member failover_mode : (AWS::TimestreamInfluxDB::FailoverMode | ::String), "failoverMode", converter: AWS::TimestreamInfluxDB::Converters::FailoverMode

    # **Deprecated since 2026-09-28.** Use deploymentConfiguration instead.
    #
    # Configuration for node modes in the DbCluster.
    #
    # Deprecated. Use deploymentConfiguration to view the cluster topology
    # instead.
    member cluster_configuration : AWS::TimestreamInfluxDB::ClusterConfiguration, "clusterConfiguration"

    # The current compute topology of the cluster, as a set of node groups.
    # The returned topology reflects the cluster's actual provisioned nodes.
    member deployment_configuration : AWS::TimestreamInfluxDB::DeploymentConfiguration::Type, "deploymentConfiguration", converter: AWS::TimestreamInfluxDB::DeploymentConfiguration

    # The backup configurations for the DB cluster.
    member db_backup_configurations : ::Array(AWS::TimestreamInfluxDB::DbBackupConfigurationOutput), "dbBackupConfigurations"

    # The Amazon Web Services KMS key ARN used for encryption of the DB
    # cluster.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  class GetDbInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The id of the DB instance.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetDbInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A service-generated unique identifier.
    member id : ::String, "id", required: true

    # **Required.**
    # The customer-supplied name that uniquely identifies the DB instance
    # when interacting with the Amazon Timestream for InfluxDB API and CLI
    # commands.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DB instance.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A list of VPC subnet IDs associated with the DB instance.
    member vpc_subnet_ids : ::Array(::String), "vpcSubnetIds", required: true

    # The status of the DB instance.
    member status : (AWS::TimestreamInfluxDB::Status | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::Status

    # The endpoint used to connect to InfluxDB. The default InfluxDB port is
    # 8086.
    member endpoint : ::String, "endpoint"

    # The port number on which InfluxDB accepts connections.
    member port : ::Int32, "port"

    # Specifies whether the networkType of the Timestream for InfluxDB
    # instance is IPV4, which can communicate over IPv4 protocol only, or
    # DUAL, which can communicate over both IPv4 and IPv6 protocols.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # The Timestream for InfluxDB instance type that InfluxDB runs on.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # The Timestream for InfluxDB DB storage type that InfluxDB stores data
    # on.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The amount of storage allocated for your DB storage type (in
    # gibibytes).
    member allocated_storage : ::Int32, "allocatedStorage"

    # Specifies whether the Timestream for InfluxDB is deployed as Single-AZ
    # or with a MultiAZ Standby for High availability.
    member deployment_type : (AWS::TimestreamInfluxDB::DeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::DeploymentType

    # Indicates if the DB instance has a public IP to facilitate access.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # A list of VPC security group IDs associated with the DB instance.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # The id of the DB parameter group assigned to your DB instance.
    member db_parameter_group_identifier : ::String, "dbParameterGroupIdentifier"

    # The Availability Zone in which the DB instance resides.
    member availability_zone : ::String, "availabilityZone"

    # The Availability Zone in which the standby instance is located when
    # deploying with a MultiAZ standby instance.
    member secondary_availability_zone : ::String, "secondaryAvailabilityZone"

    # Configuration for sending InfluxDB engine logs to send to specified S3
    # bucket.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # The Amazon Resource Name (ARN) of the Secrets Manager secret
    # containing the initial InfluxDB authorization parameters. The secret
    # value is a JSON formatted key-value pair holding InfluxDB
    # authorization values: organization, bucket, username, and password.
    member influx_auth_parameters_secret_arn : ::String, "influxAuthParametersSecretArn"

    # Specifies the DbCluster to which this DbInstance belongs to.
    member db_cluster_id : ::String, "dbClusterId"

    # Specifies the DbInstance's role in the cluster.
    member instance_mode : (AWS::TimestreamInfluxDB::InstanceMode | ::String), "instanceMode", converter: AWS::TimestreamInfluxDB::Converters::InstanceMode

    # Specifies the DbInstance's roles in the cluster.
    member instance_modes : ::Array((AWS::TimestreamInfluxDB::InstanceMode | ::String)), "instanceModes", converter: ::JSON::ArrayConverter(AWS::TimestreamInfluxDB::Converters::InstanceMode)

    # The maintenance schedule for the DB instance.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    # The timestamp of the last completed maintenance operation on the DB
    # instance.
    member last_maintenance_time : ::Time, "lastMaintenanceTime", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of the next scheduled maintenance operation on the DB
    # instance.
    member next_maintenance_time : ::Time, "nextMaintenanceTime", converter: AWS::JSON::DateTimeStringConverter

    # The backup configurations for the DB instance.
    member db_backup_configurations : ::Array(AWS::TimestreamInfluxDB::DbBackupConfigurationOutput), "dbBackupConfigurations"

    # The Amazon Web Services KMS key ARN used for encryption of the DB
    # instance.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  class GetDbParameterGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The id of the DB parameter group.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetDbParameterGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A service-generated unique identifier.
    member id : ::String, "id", required: true

    # **Required.**
    # The customer-supplied name that uniquely identifies the DB parameter
    # group when interacting with the Amazon Timestream for InfluxDB API and
    # CLI commands.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DB parameter group.
    member arn : ::String, "arn", required: true

    # A description of the DB parameter group.
    member description : ::String, "description"

    # The parameters that comprise the DB parameter group.
    member parameters : AWS::TimestreamInfluxDB::Parameters::Type, "parameters", converter: AWS::TimestreamInfluxDB::Parameters

    define_shape_methods
  end

  # All the customer-modifiable InfluxDB v2 parameters in Timestream for
  # InfluxDB.
  class InfluxDBv2Parameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Include option to show detailed logs for Flux queries.
    #
    # Default: false
    member flux_log_enabled : ::Bool, "fluxLogEnabled"

    # Log output level. InfluxDB outputs log entries with severity levels
    # greater than or equal to the level specified.
    #
    # Default: info
    member log_level : (AWS::TimestreamInfluxDB::LogLevel | ::String), "logLevel", converter: AWS::TimestreamInfluxDB::Converters::LogLevel

    # Disable the task scheduler. If problematic tasks prevent InfluxDB from
    # starting, use this option to start InfluxDB without scheduling or
    # executing tasks.
    #
    # Default: false
    member no_tasks : ::Bool, "noTasks"

    # Number of queries allowed to execute concurrently. Setting to 0 allows
    # an unlimited number of concurrent queries.
    #
    # Default: 0
    member query_concurrency : ::Int32, "queryConcurrency"

    # Maximum number of queries allowed in execution queue. When queue limit
    # is reached, new queries are rejected. Setting to 0 allows an unlimited
    # number of queries in the queue.
    #
    # Default: 0
    member query_queue_size : ::Int32, "queryQueueSize"

    # Enable tracing in InfluxDB and specifies the tracing type. Tracing is
    # disabled by default.
    member tracing_type : (AWS::TimestreamInfluxDB::TracingType | ::String), "tracingType", converter: AWS::TimestreamInfluxDB::Converters::TracingType

    # Disable the HTTP /metrics endpoint which exposes [internal InfluxDB
    # metrics](https://docs.influxdata.com/influxdb/v2/reference/internals/metrics/).
    #
    # Default: false
    member metrics_disabled : ::Bool, "metricsDisabled"

    # Maximum duration the server should keep established connections alive
    # while waiting for new requests. Set to 0 for no timeout.
    #
    # Default: 3 minutes
    member http_idle_timeout : AWS::TimestreamInfluxDB::Duration, "httpIdleTimeout"

    # Maximum duration the server should try to read HTTP headers for new
    # requests. Set to 0 for no timeout.
    #
    # Default: 10 seconds
    member http_read_header_timeout : AWS::TimestreamInfluxDB::Duration, "httpReadHeaderTimeout"

    # Maximum duration the server should try to read the entirety of new
    # requests. Set to 0 for no timeout.
    #
    # Default: 0
    member http_read_timeout : AWS::TimestreamInfluxDB::Duration, "httpReadTimeout"

    # Maximum duration the server should spend processing and responding to
    # write requests. Set to 0 for no timeout.
    #
    # Default: 0
    member http_write_timeout : AWS::TimestreamInfluxDB::Duration, "httpWriteTimeout"

    # Maximum number of group by time buckets a SELECT statement can create.
    # 0 allows an unlimited number of buckets.
    #
    # Default: 0
    member influxql_max_select_buckets : ::Int64, "influxqlMaxSelectBuckets"

    # Maximum number of points a SELECT statement can process. 0 allows an
    # unlimited number of points. InfluxDB checks the point count every
    # second (so queries exceeding the maximum aren’t immediately
    # aborted).
    #
    # Default: 0
    member influxql_max_select_point : ::Int64, "influxqlMaxSelectPoint"

    # Maximum number of series a SELECT statement can return. 0 allows an
    # unlimited number of series.
    #
    # Default: 0
    member influxql_max_select_series : ::Int64, "influxqlMaxSelectSeries"

    # Disable the /debug/pprof HTTP endpoint. This endpoint provides runtime
    # profiling data and can be helpful when debugging.
    #
    # Default: true
    member pprof_disabled : ::Bool, "pprofDisabled"

    # Initial bytes of memory allocated for a query.
    #
    # Default: 0
    member query_initial_memory_bytes : ::Int64, "queryInitialMemoryBytes"

    # Maximum total bytes of memory allowed for all running queries. When
    # this limit is reached, new queries are rejected. Setting to 0 allows
    # unlimited memory usage.
    #
    # Default: 0
    member query_max_memory_bytes : ::Int64, "queryMaxMemoryBytes"

    # Maximum bytes of memory allowed for a single query. Must be greater or
    # equal to queryInitialMemoryBytes.
    #
    # Default: 0
    member query_memory_bytes : ::Int64, "queryMemoryBytes"

    # Specifies the Time to Live (TTL) in minutes for newly created user
    # sessions.
    #
    # Default: 60
    member session_length : ::Int32, "sessionLength"

    # Disables automatically extending a user’s session TTL on each
    # request. By default, every request sets the session’s expiration
    # time to five minutes from now. When disabled, sessions expire after
    # the specified [session
    # length](https://docs.influxdata.com/influxdb/v2/reference/config-options/#session-length)
    # and the user is redirected to the login page, even if recently active.
    #
    # Default: false
    member session_renew_disabled : ::Bool, "sessionRenewDisabled"

    # Maximum size (in bytes) a shard’s cache can reach before it starts
    # rejecting writes. Must be greater than storageCacheSnapShotMemorySize
    # and lower than instance’s total memory capacity. We recommend
    # setting it to below 15% of the total memory capacity.
    #
    # Default: 1073741824
    member storage_cache_max_memory_size : ::Int64, "storageCacheMaxMemorySize"

    # Size (in bytes) at which the storage engine will snapshot the cache
    # and write it to a TSM file to make more memory available. Must not be
    # greater than storageCacheMaxMemorySize.
    #
    # Default: 26214400
    member storage_cache_snapshot_memory_size : ::Int64, "storageCacheSnapshotMemorySize"

    # Duration at which the storage engine will snapshot the cache and write
    # it to a new TSM file if the shard hasn’t received writes or deletes.
    #
    # Default: 10 minutes
    member storage_cache_snapshot_write_cold_duration : AWS::TimestreamInfluxDB::Duration, "storageCacheSnapshotWriteColdDuration"

    # Duration at which the storage engine will compact all TSM files in a
    # shard if it hasn't received writes or deletes.
    #
    # Default: 4 hours
    member storage_compact_full_write_cold_duration : AWS::TimestreamInfluxDB::Duration, "storageCompactFullWriteColdDuration"

    # Rate limit (in bytes per second) that TSM compactions can write to
    # disk.
    #
    # Default: 50331648
    member storage_compact_throughput_burst : ::Int64, "storageCompactThroughputBurst"

    # Maximum number of full and level compactions that can run
    # concurrently. A value of 0 results in 50% of runtime.GOMAXPROCS(0)
    # used at runtime. Any number greater than zero limits compactions to
    # that value. This setting does not apply to cache snapshotting.
    #
    # Default: 0
    member storage_max_concurrent_compactions : ::Int32, "storageMaxConcurrentCompactions"

    # Size (in bytes) at which an index write-ahead log (WAL) file will
    # compact into an index file. Lower sizes will cause log files to be
    # compacted more quickly and result in lower heap usage at the expense
    # of write throughput.
    #
    # Default: 1048576
    member storage_max_index_log_file_size : ::Int64, "storageMaxIndexLogFileSize"

    # Skip field size validation on incoming write requests.
    #
    # Default: false
    member storage_no_validate_field_size : ::Bool, "storageNoValidateFieldSize"

    # Interval of retention policy enforcement checks. Must be greater than
    # 0.
    #
    # Default: 30 minutes
    member storage_retention_check_interval : AWS::TimestreamInfluxDB::Duration, "storageRetentionCheckInterval"

    # Maximum number of snapshot compactions that can run concurrently
    # across all series partitions in a database.
    #
    # Default: 0
    member storage_series_file_max_concurrent_snapshot_compactions : ::Int32, "storageSeriesFileMaxConcurrentSnapshotCompactions"

    # Size of the internal cache used in the TSI index to store previously
    # calculated series results. Cached results are returned quickly rather
    # than needing to be recalculated when a subsequent query with the same
    # tag key/value predicate is executed. Setting this value to 0 will
    # disable the cache and may decrease query performance.
    #
    # Default: 100
    member storage_series_id_set_cache_size : ::Int64, "storageSeriesIdSetCacheSize"

    # Maximum number writes to the WAL directory to attempt at the same
    # time. Setting this value to 0 results in number of processing units
    # available x2.
    #
    # Default: 0
    member storage_wal_max_concurrent_writes : ::Int32, "storageWalMaxConcurrentWrites"

    # Maximum amount of time a write request to the WAL directory will wait
    # when the [maximum number of concurrent active writes to the WAL
    # directory has been
    # met](https://docs.influxdata.com/influxdb/v2/reference/config-options/#storage-wal-max-concurrent-writes).
    # Set to 0 to disable the timeout.
    #
    # Default: 10 minutes
    member storage_wal_max_write_delay : AWS::TimestreamInfluxDB::Duration, "storageWalMaxWriteDelay"

    # Disable the InfluxDB user interface (UI). The UI is enabled by
    # default.
    #
    # Default: false
    member ui_disabled : ::Bool, "uiDisabled"

    define_shape_methods
  end

  # All the customer-modifiable InfluxDB v3 Core parameters in Timestream
  # for InfluxDB.
  class InfluxDBv3CoreParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Limits the number of Parquet files a query can access. If a query
    # attempts to read more than this limit, InfluxDB 3 returns an error.
    #
    # Default: 432
    member query_file_limit : ::Int32, "queryFileLimit"

    # Defines the size of the query log. Up to this many queries remain in
    # the log before older queries are evicted to make room for new ones.
    #
    # Default: 1000
    member query_log_size : ::Int32, "queryLogSize"

    # Sets the filter directive for logs.
    member log_filter : ::String, "logFilter"

    # Defines the message format for logs.
    #
    # Default: full
    member log_format : (AWS::TimestreamInfluxDB::LogFormats | ::String), "logFormat", converter: AWS::TimestreamInfluxDB::Converters::LogFormats

    # Sets the maximum number of DataFusion runtime threads to use.
    member data_fusion_num_threads : ::Int32, "dataFusionNumThreads"

    # Specifies the DataFusion tokio runtime type.
    #
    # Default: multi-thread
    member data_fusion_runtime_type : (AWS::TimestreamInfluxDB::DataFusionRuntimeType | ::String), "dataFusionRuntimeType", converter: AWS::TimestreamInfluxDB::Converters::DataFusionRuntimeType

    # Disables the LIFO slot of the DataFusion runtime.
    member data_fusion_runtime_disable_lifo_slot : ::Bool, "dataFusionRuntimeDisableLifoSlot"

    # Sets the number of scheduler ticks after which the scheduler of the
    # DataFusion tokio runtime polls for external events–for example:
    # timers, I/O.
    member data_fusion_runtime_event_interval : ::Int32, "dataFusionRuntimeEventInterval"

    # Sets the number of scheduler ticks after which the scheduler of the
    # DataFusion runtime polls the global task queue.
    member data_fusion_runtime_global_queue_interval : ::Int32, "dataFusionRuntimeGlobalQueueInterval"

    # Specifies the limit for additional threads spawned by the DataFusion
    # runtime.
    member data_fusion_runtime_max_blocking_threads : ::Int32, "dataFusionRuntimeMaxBlockingThreads"

    # Configures the maximum number of events processed per tick by the
    # tokio DataFusion runtime.
    member data_fusion_runtime_max_io_events_per_tick : ::Int32, "dataFusionRuntimeMaxIoEventsPerTick"

    # Sets a custom timeout for a thread in the blocking pool of the tokio
    # DataFusion runtime.
    member data_fusion_runtime_thread_keep_alive : AWS::TimestreamInfluxDB::Duration, "dataFusionRuntimeThreadKeepAlive"

    # Sets the thread priority for tokio DataFusion runtime workers.
    #
    # Default: 10
    member data_fusion_runtime_thread_priority : ::Int32, "dataFusionRuntimeThreadPriority"

    # When multiple parquet files are required in a sorted way
    # (deduplication for example), specifies the maximum fanout.
    #
    # Default: 1000
    member data_fusion_max_parquet_fanout : ::Int32, "dataFusionMaxParquetFanout"

    # Uses a cached parquet loader when reading parquet files from the
    # object store.
    member data_fusion_use_cached_parquet_loader : ::Bool, "dataFusionUseCachedParquetLoader"

    # Provides custom configuration to DataFusion as a comma-separated list
    # of key:value pairs.
    member data_fusion_config : ::String, "dataFusionConfig"

    # Specifies the maximum size of HTTP requests.
    #
    # Default: 10485760
    member max_http_request_size : ::Int64, "maxHttpRequestSize"

    # Specifies the threshold for the internal memory buffer. Supports
    # either a percentage (portion of available memory) or absolute value in
    # MB–for example: 70% or 100
    #
    # Default: 70%
    member force_snapshot_mem_threshold : AWS::TimestreamInfluxDB::PercentOrAbsoluteLong::Type, "forceSnapshotMemThreshold", converter: AWS::TimestreamInfluxDB::PercentOrAbsoluteLong

    # Defines the number of WAL files to attempt to remove in a snapshot.
    # This, multiplied by the interval, determines how often snapshots are
    # taken.
    #
    # Default: 600
    member wal_snapshot_size : ::Int32, "walSnapshotSize"

    # Specifies the maximum number of write requests that can be buffered
    # before a flush must be executed and succeed.
    #
    # Default: 100000
    member wal_max_write_buffer_size : ::Int32, "walMaxWriteBufferSize"

    # Specifies the number of snapshotted WAL files to retain in the object
    # store. Flushing the WAL files does not clear the WAL files
    # immediately; they are deleted when the number of snapshotted WAL files
    # exceeds this number.
    #
    # Default: 300
    member snapshotted_wal_files_to_keep : ::Int32, "snapshottedWalFilesToKeep"

    # Specifies the interval to prefetch into the Parquet cache during
    # compaction.
    #
    # Default: 3d
    member preemptive_cache_age : AWS::TimestreamInfluxDB::Duration, "preemptiveCacheAge"

    # Specifies the percentage of entries to prune during a prune operation
    # on the in-memory Parquet cache.
    #
    # Default: 0.1
    member parquet_mem_cache_prune_percentage : ::Float32, "parquetMemCachePrunePercentage", converter: AWS::JSON::Float32Converter

    # Sets the interval to check if the in-memory Parquet cache needs to be
    # pruned.
    #
    # Default: 1s
    member parquet_mem_cache_prune_interval : AWS::TimestreamInfluxDB::Duration, "parquetMemCachePruneInterval"

    # Disables the in-memory Parquet cache. By default, the cache is
    # enabled.
    member disable_parquet_mem_cache : ::Bool, "disableParquetMemCache"

    # Specifies the time window for caching recent Parquet files in memory.
    #
    # Default: 5h
    member parquet_mem_cache_query_path_duration : AWS::TimestreamInfluxDB::Duration, "parquetMemCacheQueryPathDuration"

    # Specifies the interval to evict expired entries from the Last-N-Value
    # cache, expressed as a human-readable duration–for example: 20s, 1m,
    # 1h.
    #
    # Default: 10s
    member last_cache_eviction_interval : AWS::TimestreamInfluxDB::Duration, "lastCacheEvictionInterval"

    # Specifies the interval to evict expired entries from the distinct
    # value cache, expressed as a human-readable duration–for example:
    # 20s, 1m, 1h.
    #
    # Default: 10s
    member distinct_cache_eviction_interval : AWS::TimestreamInfluxDB::Duration, "distinctCacheEvictionInterval"

    # Specifies the duration that Parquet files are arranged into. Data
    # timestamps land each row into a file of this duration. Supported
    # durations are 1m, 5m, and 10m. These files are known as “generation
    # 1” files that the compactor in InfluxDB 3 Enterprise can merge into
    # larger generations.
    #
    # Default: 10m
    member gen1_duration : AWS::TimestreamInfluxDB::Duration, "gen1Duration"

    # Specifies the size of memory pool used during query execution. Can be
    # given as absolute value in bytes or as a percentage of the total
    # available memory–for example: 8000000000 or 10%.
    #
    # Default: 20%
    member exec_mem_pool_bytes : AWS::TimestreamInfluxDB::PercentOrAbsoluteLong::Type, "execMemPoolBytes", converter: AWS::TimestreamInfluxDB::PercentOrAbsoluteLong

    # Specifies the size of the in-memory Parquet cache in megabytes or
    # percentage of total available memory.
    #
    # Default: 20%
    member parquet_mem_cache_size : AWS::TimestreamInfluxDB::PercentOrAbsoluteLong::Type, "parquetMemCacheSize", converter: AWS::TimestreamInfluxDB::PercentOrAbsoluteLong

    # Determines whether WAL replay should fail when encountering errors.
    #
    # Default: false
    member wal_replay_fail_on_error : ::Bool, "walReplayFailOnError"

    # Concurrency limit during WAL replay. Setting this number too high can
    # lead to OOM. The default is dynamically determined.
    #
    # Default: max(num_cpus, 10)
    member wal_replay_concurrency_limit : ::Int32, "walReplayConcurrencyLimit"

    # Specifies the maximum number of entries in the table index cache.
    #
    # Default: 1000
    member table_index_cache_max_entries : ::Int32, "tableIndexCacheMaxEntries"

    # Limits the concurrency level for table index cache operations.
    #
    # Default: 8
    member table_index_cache_concurrency_limit : ::Int32, "tableIndexCacheConcurrencyLimit"

    # Specifies how far back to look when creating generation 1 Parquet
    # files.
    #
    # Default: 24h
    member gen1_lookback_duration : AWS::TimestreamInfluxDB::Duration, "gen1LookbackDuration"

    # The interval at which retention policies are checked and enforced.
    # Enter as a human-readable time–for example: 30m or 1h.
    #
    # Default: 30m
    member retention_check_interval : AWS::TimestreamInfluxDB::Duration, "retentionCheckInterval"

    # Specifies the grace period before permanently deleting data.
    #
    # Default: 24h
    member delete_grace_period : AWS::TimestreamInfluxDB::Duration, "deleteGracePeriod"

    # Sets the default duration for hard deletion of data.
    #
    # Default: 90d
    member hard_delete_default_duration : AWS::TimestreamInfluxDB::Duration, "hardDeleteDefaultDuration"

    # Specifies the URL of the repository that InfluxDB downloads plugins
    # from.
    member plugin_repository_url : ::String, "pluginRepositoryUrl"

    # The Amazon Resource Name (ARN) of the Secrets Manager secret that
    # holds your repository access token.
    member plugin_repository_secret_arn : ::String, "pluginRepositorySecretArn"

    define_shape_methods
  end

  # The compute topology for an InfluxDB 3 Enterprise cluster, expressed as
  # a list of node groups.
  class InfluxDBv3EnterpriseDeploymentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The node groups that make up the cluster. Across all node groups, the
    # cluster must include 1 to 4 nodes with the INGEST mode, 0 to 14 nodes
    # with the QUERY mode, and exactly one node with the COMPACT mode.
    member node_groups : ::Array(AWS::TimestreamInfluxDB::NodeGroup), "nodeGroups", required: true

    define_shape_methods
  end

  # All the customer-modifiable InfluxDB v3 Enterprise parameters in
  # Timestream for InfluxDB.
  class InfluxDBv3EnterpriseParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Limits the number of Parquet files a query can access. If a query
    # attempts to read more than this limit, InfluxDB 3 returns an error.
    #
    # Default: 432
    member query_file_limit : ::Int32, "queryFileLimit"

    # Defines the size of the query log. Up to this many queries remain in
    # the log before older queries are evicted to make room for new ones.
    #
    # Default: 1000
    member query_log_size : ::Int32, "queryLogSize"

    # Sets the filter directive for logs.
    member log_filter : ::String, "logFilter"

    # Defines the message format for logs.
    #
    # Default: full
    member log_format : (AWS::TimestreamInfluxDB::LogFormats | ::String), "logFormat", converter: AWS::TimestreamInfluxDB::Converters::LogFormats

    # Sets the maximum number of DataFusion runtime threads to use.
    member data_fusion_num_threads : ::Int32, "dataFusionNumThreads"

    # Specifies the DataFusion tokio runtime type.
    #
    # Default: multi-thread
    member data_fusion_runtime_type : (AWS::TimestreamInfluxDB::DataFusionRuntimeType | ::String), "dataFusionRuntimeType", converter: AWS::TimestreamInfluxDB::Converters::DataFusionRuntimeType

    # Disables the LIFO slot of the DataFusion runtime.
    member data_fusion_runtime_disable_lifo_slot : ::Bool, "dataFusionRuntimeDisableLifoSlot"

    # Sets the number of scheduler ticks after which the scheduler of the
    # DataFusion tokio runtime polls for external events–for example:
    # timers, I/O.
    member data_fusion_runtime_event_interval : ::Int32, "dataFusionRuntimeEventInterval"

    # Sets the number of scheduler ticks after which the scheduler of the
    # DataFusion runtime polls the global task queue.
    member data_fusion_runtime_global_queue_interval : ::Int32, "dataFusionRuntimeGlobalQueueInterval"

    # Specifies the limit for additional threads spawned by the DataFusion
    # runtime.
    member data_fusion_runtime_max_blocking_threads : ::Int32, "dataFusionRuntimeMaxBlockingThreads"

    # Configures the maximum number of events processed per tick by the
    # tokio DataFusion runtime.
    member data_fusion_runtime_max_io_events_per_tick : ::Int32, "dataFusionRuntimeMaxIoEventsPerTick"

    # Sets a custom timeout for a thread in the blocking pool of the tokio
    # DataFusion runtime.
    member data_fusion_runtime_thread_keep_alive : AWS::TimestreamInfluxDB::Duration, "dataFusionRuntimeThreadKeepAlive"

    # Sets the thread priority for tokio DataFusion runtime workers.
    #
    # Default: 10
    member data_fusion_runtime_thread_priority : ::Int32, "dataFusionRuntimeThreadPriority"

    # When multiple parquet files are required in a sorted way
    # (deduplication for example), specifies the maximum fanout.
    #
    # Default: 1000
    member data_fusion_max_parquet_fanout : ::Int32, "dataFusionMaxParquetFanout"

    # Uses a cached parquet loader when reading parquet files from the
    # object store.
    member data_fusion_use_cached_parquet_loader : ::Bool, "dataFusionUseCachedParquetLoader"

    # Provides custom configuration to DataFusion as a comma-separated list
    # of key:value pairs.
    member data_fusion_config : ::String, "dataFusionConfig"

    # Specifies the maximum size of HTTP requests.
    #
    # Default: 10485760
    member max_http_request_size : ::Int64, "maxHttpRequestSize"

    # Specifies the threshold for the internal memory buffer. Supports
    # either a percentage (portion of available memory) or absolute value in
    # MB–for example: 70% or 100
    #
    # Default: 70%
    member force_snapshot_mem_threshold : AWS::TimestreamInfluxDB::PercentOrAbsoluteLong::Type, "forceSnapshotMemThreshold", converter: AWS::TimestreamInfluxDB::PercentOrAbsoluteLong

    # Defines the number of WAL files to attempt to remove in a snapshot.
    # This, multiplied by the interval, determines how often snapshots are
    # taken.
    #
    # Default: 600
    member wal_snapshot_size : ::Int32, "walSnapshotSize"

    # Specifies the maximum number of write requests that can be buffered
    # before a flush must be executed and succeed.
    #
    # Default: 100000
    member wal_max_write_buffer_size : ::Int32, "walMaxWriteBufferSize"

    # Specifies the number of snapshotted WAL files to retain in the object
    # store. Flushing the WAL files does not clear the WAL files
    # immediately; they are deleted when the number of snapshotted WAL files
    # exceeds this number.
    #
    # Default: 300
    member snapshotted_wal_files_to_keep : ::Int32, "snapshottedWalFilesToKeep"

    # Specifies the interval to prefetch into the Parquet cache during
    # compaction.
    #
    # Default: 3d
    member preemptive_cache_age : AWS::TimestreamInfluxDB::Duration, "preemptiveCacheAge"

    # Specifies the percentage of entries to prune during a prune operation
    # on the in-memory Parquet cache.
    #
    # Default: 0.1
    member parquet_mem_cache_prune_percentage : ::Float32, "parquetMemCachePrunePercentage", converter: AWS::JSON::Float32Converter

    # Sets the interval to check if the in-memory Parquet cache needs to be
    # pruned.
    #
    # Default: 1s
    member parquet_mem_cache_prune_interval : AWS::TimestreamInfluxDB::Duration, "parquetMemCachePruneInterval"

    # Disables the in-memory Parquet cache. By default, the cache is
    # enabled.
    member disable_parquet_mem_cache : ::Bool, "disableParquetMemCache"

    # Specifies the time window for caching recent Parquet files in memory.
    #
    # Default: 5h
    member parquet_mem_cache_query_path_duration : AWS::TimestreamInfluxDB::Duration, "parquetMemCacheQueryPathDuration"

    # Specifies the interval to evict expired entries from the Last-N-Value
    # cache, expressed as a human-readable duration–for example: 20s, 1m,
    # 1h.
    #
    # Default: 10s
    member last_cache_eviction_interval : AWS::TimestreamInfluxDB::Duration, "lastCacheEvictionInterval"

    # Specifies the interval to evict expired entries from the distinct
    # value cache, expressed as a human-readable duration–for example:
    # 20s, 1m, 1h.
    #
    # Default: 10s
    member distinct_cache_eviction_interval : AWS::TimestreamInfluxDB::Duration, "distinctCacheEvictionInterval"

    # Specifies the duration that Parquet files are arranged into. Data
    # timestamps land each row into a file of this duration. Supported
    # durations are 1m, 5m, and 10m. These files are known as “generation
    # 1” files, which the compactor can merge into larger generations.
    #
    # Default: 10m
    member gen1_duration : AWS::TimestreamInfluxDB::Duration, "gen1Duration"

    # Specifies the size of memory pool used during query execution. Can be
    # given as absolute value in bytes or as a percentage of the total
    # available memory–for example: 8000000000 or 10%.
    #
    # Default: 20%
    member exec_mem_pool_bytes : AWS::TimestreamInfluxDB::PercentOrAbsoluteLong::Type, "execMemPoolBytes", converter: AWS::TimestreamInfluxDB::PercentOrAbsoluteLong

    # Specifies the size of the in-memory Parquet cache in megabytes or
    # percentage of total available memory.
    #
    # Default: 20%
    member parquet_mem_cache_size : AWS::TimestreamInfluxDB::PercentOrAbsoluteLong::Type, "parquetMemCacheSize", converter: AWS::TimestreamInfluxDB::PercentOrAbsoluteLong

    # Determines whether WAL replay should fail when encountering errors.
    #
    # Default: false
    member wal_replay_fail_on_error : ::Bool, "walReplayFailOnError"

    # Concurrency limit during WAL replay. Setting this number too high can
    # lead to OOM. The default is dynamically determined.
    #
    # Default: max(num_cpus, 10)
    member wal_replay_concurrency_limit : ::Int32, "walReplayConcurrencyLimit"

    # Specifies the maximum number of entries in the table index cache.
    #
    # Default: 1000
    member table_index_cache_max_entries : ::Int32, "tableIndexCacheMaxEntries"

    # Limits the concurrency level for table index cache operations.
    #
    # Default: 8
    member table_index_cache_concurrency_limit : ::Int32, "tableIndexCacheConcurrencyLimit"

    # Specifies how far back to look when creating generation 1 Parquet
    # files.
    #
    # Default: 24h
    member gen1_lookback_duration : AWS::TimestreamInfluxDB::Duration, "gen1LookbackDuration"

    # The interval at which retention policies are checked and enforced.
    # Enter as a human-readable time–for example: 30m or 1h.
    #
    # Default: 30m
    member retention_check_interval : AWS::TimestreamInfluxDB::Duration, "retentionCheckInterval"

    # Specifies the grace period before permanently deleting data.
    #
    # Default: 24h
    member delete_grace_period : AWS::TimestreamInfluxDB::Duration, "deleteGracePeriod"

    # Sets the default duration for hard deletion of data.
    #
    # Default: 90d
    member hard_delete_default_duration : AWS::TimestreamInfluxDB::Duration, "hardDeleteDefaultDuration"

    # Specifies the URL of the repository that InfluxDB downloads plugins
    # from.
    member plugin_repository_url : ::String, "pluginRepositoryUrl"

    # The Amazon Resource Name (ARN) of the Secrets Manager secret that
    # holds your repository access token.
    member plugin_repository_secret_arn : ::String, "pluginRepositorySecretArn"

    # **Deprecated since 2026-09-28.** Use deploymentConfiguration instead.
    #
    # Specifies number of instances in the DbCluster which can both ingest
    # and query.
    #
    # Deprecated. Use deploymentConfiguration on CreateDbCluster or
    # UpdateDbCluster to define the cluster topology instead. When you
    # supply a deployment configuration, Timestream for InfluxDB ignores
    # this parameter.
    member ingest_query_instances : ::Int32, "ingestQueryInstances", default: 1

    # **Deprecated since 2026-09-28.** Use deploymentConfiguration instead.
    #
    # Specifies number of instances in the DbCluster which can only query.
    #
    # Deprecated. Use deploymentConfiguration on CreateDbCluster or
    # UpdateDbCluster to define the cluster topology instead. When you
    # supply a deployment configuration, Timestream for InfluxDB ignores
    # this parameter.
    member query_only_instances : ::Int32, "queryOnlyInstances", default: 0

    # **Deprecated since 2026-09-28.** Use deploymentConfiguration instead.
    #
    # Specifies if the compactor instance should be a standalone instance or
    # not.
    #
    # Deprecated. Use deploymentConfiguration on CreateDbCluster or
    # UpdateDbCluster to define the cluster topology instead. When you
    # supply a deployment configuration, Timestream for InfluxDB ignores
    # this parameter.
    member dedicated_compactor : ::Bool, "dedicatedCompactor", default: false

    # Specifies the soft limit for the number of rows per file that the
    # compactor writes. The compactor may write more rows than this limit.
    #
    # Default: 1000000
    member compaction_row_limit : ::Int32, "compactionRowLimit"

    # Sets the maximum number of files included in any compaction plan.
    #
    # Default: 500
    member compaction_max_num_files_per_plan : ::Int32, "compactionMaxNumFilesPerPlan"

    # Specifies the duration of the first level of compaction (gen2). Later
    # levels of compaction are multiples of this duration. This value should
    # be equal to or greater than the gen1 duration.
    #
    # Default: 20m
    member compaction_gen2_duration : AWS::TimestreamInfluxDB::Duration, "compactionGen2Duration"

    # Specifies a comma-separated list of multiples defining the duration of
    # each level of compaction. The number of elements in the list
    # determines the number of compaction levels. The first element
    # specifies the duration of the first level (gen3); subsequent levels
    # are multiples of the previous level.
    #
    # Default: 3,4,6,5
    member compaction_multipliers : ::String, "compactionMultipliers"

    # Specifies the amount of time that the compactor waits after finishing
    # a compaction run to delete files marked as needing deletion during
    # that compaction run.
    #
    # Default: 10m
    member compaction_cleanup_wait : AWS::TimestreamInfluxDB::Duration, "compactionCleanupWait"

    # Specifies how often the compactor checks for new compaction work to
    # perform.
    #
    # Default: 10s
    member compaction_check_interval : AWS::TimestreamInfluxDB::Duration, "compactionCheckInterval"

    # Disables populating the last-N-value cache from historical data. If
    # disabled, the cache is still populated with data from the write-ahead
    # log (WAL).
    member last_value_cache_disable_from_history : ::Bool, "lastValueCacheDisableFromHistory"

    # Disables populating the distinct value cache from historical data. If
    # disabled, the cache is still populated with data from the write-ahead
    # log (WAL).
    member distinct_value_cache_disable_from_history : ::Bool, "distinctValueCacheDisableFromHistory"

    # Specifies the interval at which data replication occurs between
    # cluster nodes.
    #
    # Default: 250ms
    member replication_interval : AWS::TimestreamInfluxDB::Duration, "replicationInterval"

    # Defines how often the catalog synchronizes across cluster nodes.
    #
    # Default: 10s
    member catalog_sync_interval : AWS::TimestreamInfluxDB::Duration, "catalogSyncInterval"

    # Specifies whether to migrate the cluster from the Parquet storage
    # engine to PachaTree. This action cannot be reversed. To create a new
    # cluster on Parquet, set this to false.
    member upgrade_pacha_tree : ::Bool, "upgradePachaTree"

    # The maximum size, in bytes, of the in-memory WAL buffer before a flush
    # is triggered regardless of the flush interval. Increase this value if
    # WAL files are flushed before the interval elapses.
    member wal_buffer_size : ::Int64, "walBufferSize"

    # The maximum size of the active snapshot bucket before it is rotated
    # for snapshotting.
    member snapshot_size : AWS::TimestreamInfluxDB::PercentOrAbsoluteLong::Type, "snapshotSize", converter: AWS::TimestreamInfluxDB::PercentOrAbsoluteLong

    # The time-based trigger that controls how often the ingester creates
    # snapshots. This value is also used on query nodes as the bucket
    # rotation interval for the replica buffer.
    member snapshot_duration : AWS::TimestreamInfluxDB::Duration, "snapshotDuration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::InstanceMode, InstanceMode,
    {Primary, "PRIMARY", ""},
    {Standby, "STANDBY", ""},
    {Replica, "REPLICA", ""},
    {Ingest, "INGEST", ""},
    {Query, "QUERY", ""},
    {Compact, "COMPACT", ""},
    {Process, "PROCESS", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListDbBackupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the DB instance or DB cluster to list backups for.
    # If not specified, returns all backups in the account and region.
    member db_resource_id : ::String, "dbResourceId"

    # The pagination token. To resume pagination, provide the nextToken
    # value as an argument of a subsequent API invocation.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in the output. If the total
    # number of items available is more than the value specified, a
    # nextToken is provided in the output. To resume pagination, provide the
    # nextToken value as an argument of a subsequent API invocation.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDbBackupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Timestream for InfluxDB backup summaries.
    member items : ::Array(AWS::TimestreamInfluxDB::DbBackupSummary), "items", required: true

    # Token from a previous call of the operation. When this value is
    # provided, the service returns results from where the previous response
    # left off.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDbClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token. To resume pagination, provide the nextToken
    # value as an argument of a subsequent API invocation.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in the output. If the total
    # number of items available is more than the value specified, a
    # nextToken is provided in the output. To resume pagination, provide the
    # nextToken value as an argument of a subsequent API invocation.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDbClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Timestream for InfluxDB cluster summaries.
    member items : ::Array(AWS::TimestreamInfluxDB::DbClusterSummary), "items", required: true

    # Token from a previous call of the operation. When this value is
    # provided, the service returns results from where the previous response
    # left off.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDbInstancesForClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Service-generated unique identifier of the DB cluster.
    member db_cluster_id : ::String, "dbClusterId", required: true

    # The pagination token. To resume pagination, provide the nextToken
    # value as an argument of a subsequent API invocation.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in the output. If the total
    # number of items available is more than the value specified, a
    # nextToken is provided in the output. To resume pagination, provide the
    # nextToken value as an argument of a subsequent API invocation.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDbInstancesForClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Timestream for InfluxDB instance summaries belonging to the
    # cluster.
    member items : ::Array(AWS::TimestreamInfluxDB::DbInstanceForClusterSummary), "items", required: true

    # Token from a previous call of the operation. When this value is
    # provided, the service returns results from where the previous response
    # left off.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDbInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token. To resume pagination, provide the NextToken
    # value as argument of a subsequent API invocation.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in the output. If the total
    # number of items available is more than the value specified, a
    # NextToken is provided in the output. To resume pagination, provide the
    # NextToken value as argument of a subsequent API invocation.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDbInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Timestream for InfluxDB DB instance summaries.
    member items : ::Array(AWS::TimestreamInfluxDB::DbInstanceSummary), "items", required: true

    # Token from a previous call of the operation. When this value is
    # provided, the service returns results from where the previous response
    # left off.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDbParameterGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token. To resume pagination, provide the NextToken
    # value as argument of a subsequent API invocation.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in the output. If the total
    # number of items available is more than the value specified, a
    # NextToken is provided in the output. To resume pagination, provide the
    # NextToken value as argument of a subsequent API invocation.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDbParameterGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Timestream for InfluxDB DB parameter group summaries.
    member items : ::Array(AWS::TimestreamInfluxDB::DbParameterGroupSummary), "items", required: true

    # Token from a previous call of the operation. When this value is
    # provided, the service returns results from where the previous response
    # left off.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the tagged resource.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags used to categorize and track resources.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Configuration for sending InfluxDB engine logs to send to specified S3
  # bucket.
  class LogDeliveryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configuration for S3 bucket log delivery.
    member s3_configuration : AWS::TimestreamInfluxDB::S3Configuration, "s3Configuration", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::LogFormats, LogFormats,
    {Full, "full", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::LogLevel, LogLevel,
    {Debug, "debug", ""},
    {Info, "info", ""},
    {Error, "error", ""},
  )

  # Specifies the maintenance schedule for a DB instance or cluster,
  # defining when maintenance operations such as patching can be performed.
  class MaintenanceSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IANA timezone identifier for the maintenance window. Format:
    # Region/City or UTC. For example, America/New_York or UTC.
    member timezone : ::String, "timezone", required: true

    # **Required.**
    # The preferred maintenance window in the format ddd:HH:MM-ddd:HH:MM
    # (UTC). Day must be one of: Mon, Tue, Wed, Thu, Fri, Sat, Sun. For
    # example, Sun:02:00-Sun:06:00. Provide an empty string to let the
    # system choose a window.
    member preferred_maintenance_window : ::String, "preferredMaintenanceWindow", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::NetworkType, NetworkType,
    {Ipv4, "IPV4", ""},
    {Dual, "DUAL", ""},
  )

  # A group of one or more nodes in a Timestream for InfluxDB cluster that
  # share the same instance modes and instance type. A cluster's compute
  # topology is defined as a list of node groups.
  class NodeGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The functions that the nodes in this group perform. Provide from 1 to
    # 4 unique modes. Valid modes:
    #
    # - INGEST – Nodes in this mode ingest data. Across all node groups,
    #   INGEST nodes must total between 1 and 4.
    # - QUERY – Nodes in this mode query data. Across all node groups,
    #   QUERY nodes must total between 0 and 14.
    # - COMPACT – Nodes in this mode compact data. Exactly one node across
    #   all node groups must have this mode. If the cluster has more than
    #   three non-compaction nodes, place the COMPACT node in its own
    #   dedicated node group.
    # - PROCESS – Nodes in this mode process data with the processing
    #   engine.
    member instance_modes : ::Array((AWS::TimestreamInfluxDB::InstanceMode | ::String)), "instanceModes", converter: ::JSON::ArrayConverter(AWS::TimestreamInfluxDB::Converters::InstanceMode), required: true

    # **Required.**
    # The Timestream for InfluxDB DB instance type to run InfluxDB on for
    # the nodes in this group.
    member instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "instanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType, required: true

    # **Required.**
    # The number of nodes in this group. Valid values are 1 to 13.
    member count : ::Int32, "count", required: true

    define_shape_methods
  end

  # The parameters that comprise the parameter group.
  module Parameters
    module Readers
      define_variant_readers(
        {as_influx_d_bv2, Variants::InfluxDBv2, AWS::TimestreamInfluxDB::InfluxDBv2Parameters},
        {as_influx_d_bv3_core, Variants::InfluxDBv3Core, AWS::TimestreamInfluxDB::InfluxDBv3CoreParameters},
        {as_influx_d_bv3_enterprise, Variants::InfluxDBv3Enterprise, AWS::TimestreamInfluxDB::InfluxDBv3EnterpriseParameters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # All the customer-modifiable InfluxDB v2 parameters in Timestream for
      # InfluxDB.
      class InfluxDBv2
        getter value : AWS::TimestreamInfluxDB::InfluxDBv2Parameters

        def initialize(@value : AWS::TimestreamInfluxDB::InfluxDBv2Parameters)
        end

        include Readers
        override_variant_reader(as_influx_d_bv2, AWS::TimestreamInfluxDB::InfluxDBv2Parameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TimestreamInfluxDB::InfluxDBv2Parameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # All the customer-modifiable InfluxDB v3 Core parameters in Timestream
      # for InfluxDB.
      class InfluxDBv3Core
        getter value : AWS::TimestreamInfluxDB::InfluxDBv3CoreParameters

        def initialize(@value : AWS::TimestreamInfluxDB::InfluxDBv3CoreParameters)
        end

        include Readers
        override_variant_reader(as_influx_d_bv3_core, AWS::TimestreamInfluxDB::InfluxDBv3CoreParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TimestreamInfluxDB::InfluxDBv3CoreParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # All the customer-modifiable InfluxDB v3 Enterprise parameters in
      # Timestream for InfluxDB.
      class InfluxDBv3Enterprise
        getter value : AWS::TimestreamInfluxDB::InfluxDBv3EnterpriseParameters

        def initialize(@value : AWS::TimestreamInfluxDB::InfluxDBv3EnterpriseParameters)
        end

        include Readers
        override_variant_reader(as_influx_d_bv3_enterprise, AWS::TimestreamInfluxDB::InfluxDBv3EnterpriseParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TimestreamInfluxDB::InfluxDBv3EnterpriseParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::InfluxDBv2 | Variants::InfluxDBv3Core | Variants::InfluxDBv3Enterprise | Unknown

    define_variant_factories(
      {influx_d_bv2, InfluxDBv2, AWS::TimestreamInfluxDB::InfluxDBv2Parameters},
      {influx_d_bv3_core, InfluxDBv3Core, AWS::TimestreamInfluxDB::InfluxDBv3CoreParameters},
      {influx_d_bv3_enterprise, InfluxDBv3Enterprise, AWS::TimestreamInfluxDB::InfluxDBv3EnterpriseParameters},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "InfluxDBv2"           then Variants::InfluxDBv2.new(pull)
                 when "InfluxDBv3Core"       then Variants::InfluxDBv3Core.new(pull)
                 when "InfluxDBv3Enterprise" then Variants::InfluxDBv3Enterprise.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Parameters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Parameters",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::InfluxDBv2           then "InfluxDBv2"
              in Variants::InfluxDBv3Core       then "InfluxDBv3Core"
              in Variants::InfluxDBv3Enterprise then "InfluxDBv3Enterprise"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("TimestreamInfluxDB::Parameters::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::TimestreamInfluxDB::Parameters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::TimestreamInfluxDB::Parameters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::TimestreamInfluxDB::Parameters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::TimestreamInfluxDB::Parameters.to_json(__v, json) } }
        end
      end
    end
  end

  # Percent or Absolute Long for InfluxDB parameters
  module PercentOrAbsoluteLong
    module Readers
      define_variant_readers(
        {as_percent, Variants::Percent, ::String},
        {as_absolute, Variants::Absolute, ::Int64},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Percent for InfluxDB parameters.
      class Percent
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_percent, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Absolute long for InfluxDB parameters.
      class Absolute
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_absolute, ::Int64)

        def self.new(pull : ::JSON::PullParser)
          new(::Int64.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Percent | Variants::Absolute | Unknown

    define_variant_factories(
      {percent, Percent, ::String},
      {absolute, Absolute, ::Int64},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "percent"  then Variants::Percent.new(pull)
                 when "absolute" then Variants::Absolute.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PercentOrAbsoluteLong",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PercentOrAbsoluteLong",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Percent  then "percent"
              in Variants::Absolute then "absolute"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("TimestreamInfluxDB::PercentOrAbsoluteLong::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::TimestreamInfluxDB::PercentOrAbsoluteLong.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::TimestreamInfluxDB::PercentOrAbsoluteLong.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::TimestreamInfluxDB::PercentOrAbsoluteLong.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::TimestreamInfluxDB::PercentOrAbsoluteLong.to_json(__v, json) } }
        end
      end
    end
  end

  class RebootDbClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Service-generated unique identifier of the DB cluster to reboot.
    member db_cluster_id : ::String, "dbClusterId", required: true

    # A list of service-generated unique DB Instance Ids belonging to the DB
    # Cluster to reboot.
    member instance_ids : ::Array(::String), "instanceIds"

    define_shape_methods
  end

  class RebootDbClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the DB Cluster.
    member db_cluster_status : (AWS::TimestreamInfluxDB::ClusterStatus | ::String), "dbClusterStatus", converter: AWS::TimestreamInfluxDB::Converters::ClusterStatus

    define_shape_methods
  end

  class RebootDbInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The id of the DB instance to reboot.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class RebootDbInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A service-generated unique identifier.
    member id : ::String, "id", required: true

    # **Required.**
    # The customer-supplied name that uniquely identifies the DB instance
    # when interacting with the Amazon Timestream for InfluxDB API and CLI
    # commands.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DB instance.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A list of VPC subnet IDs associated with the DB instance.
    member vpc_subnet_ids : ::Array(::String), "vpcSubnetIds", required: true

    # The status of the DB instance.
    member status : (AWS::TimestreamInfluxDB::Status | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::Status

    # The endpoint used to connect to InfluxDB. The default InfluxDB port is
    # 8086.
    member endpoint : ::String, "endpoint"

    # The port number on which InfluxDB accepts connections.
    member port : ::Int32, "port"

    # Specifies whether the networkType of the Timestream for InfluxDB
    # instance is IPV4, which can communicate over IPv4 protocol only, or
    # DUAL, which can communicate over both IPv4 and IPv6 protocols.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # The Timestream for InfluxDB instance type that InfluxDB runs on.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # The Timestream for InfluxDB DB storage type that InfluxDB stores data
    # on.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The amount of storage allocated for your DB storage type (in
    # gibibytes).
    member allocated_storage : ::Int32, "allocatedStorage"

    # Specifies whether the Timestream for InfluxDB is deployed as Single-AZ
    # or with a MultiAZ Standby for High availability.
    member deployment_type : (AWS::TimestreamInfluxDB::DeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::DeploymentType

    # Indicates if the DB instance has a public IP to facilitate access.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # A list of VPC security group IDs associated with the DB instance.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # The id of the DB parameter group assigned to your DB instance.
    member db_parameter_group_identifier : ::String, "dbParameterGroupIdentifier"

    # The Availability Zone in which the DB instance resides.
    member availability_zone : ::String, "availabilityZone"

    # The Availability Zone in which the standby instance is located when
    # deploying with a MultiAZ standby instance.
    member secondary_availability_zone : ::String, "secondaryAvailabilityZone"

    # Configuration for sending InfluxDB engine logs to send to specified S3
    # bucket.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # The Amazon Resource Name (ARN) of the Secrets Manager secret
    # containing the initial InfluxDB authorization parameters. The secret
    # value is a JSON formatted key-value pair holding InfluxDB
    # authorization values: organization, bucket, username, and password.
    member influx_auth_parameters_secret_arn : ::String, "influxAuthParametersSecretArn"

    # Specifies the DbCluster to which this DbInstance belongs to.
    member db_cluster_id : ::String, "dbClusterId"

    # Specifies the DbInstance's role in the cluster.
    member instance_mode : (AWS::TimestreamInfluxDB::InstanceMode | ::String), "instanceMode", converter: AWS::TimestreamInfluxDB::Converters::InstanceMode

    # Specifies the DbInstance's roles in the cluster.
    member instance_modes : ::Array((AWS::TimestreamInfluxDB::InstanceMode | ::String)), "instanceModes", converter: ::JSON::ArrayConverter(AWS::TimestreamInfluxDB::Converters::InstanceMode)

    # The maintenance schedule for the DB instance.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    # The timestamp of the last completed maintenance operation on the DB
    # instance.
    member last_maintenance_time : ::Time, "lastMaintenanceTime", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of the next scheduled maintenance operation on the DB
    # instance.
    member next_maintenance_time : ::Time, "nextMaintenanceTime", converter: AWS::JSON::DateTimeStringConverter

    # The backup configurations for the DB instance.
    member db_backup_configurations : ::Array(AWS::TimestreamInfluxDB::DbBackupConfigurationOutput), "dbBackupConfigurations"

    # The Amazon Web Services KMS key ARN used for encryption of the DB
    # instance.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::ResourceDeploymentType, ResourceDeploymentType,
    {SingleAz, "SINGLE_AZ", ""},
    {WithMultiazStandby, "WITH_MULTIAZ_STANDBY", ""},
    {MultiNodeReadReplicas, "MULTI_NODE_READ_REPLICAS", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier for the Timestream for InfluxDB resource associated
    # with the request.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of Timestream for InfluxDB resource associated with the
    # request.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The requested resource was not found or does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::ResourceType, ResourceType,
    {DbInstance, "DB_INSTANCE", ""},
    {DbCluster, "DB_CLUSTER", ""},
  )

  class RestoreFromDbBackupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the new resource to create from the restore. If restoring
    # to an existing resource, the name must match the existing resource
    # name.
    member name : ::String, "name", required: true

    # **Required.**
    # The identifier of the backup to restore from.
    member db_backup_id : ::String, "dbBackupId", required: true

    # The point in time to restore to, for continuous backups. Must be
    # within the backup's retention window.
    member restore_to_time : ::Time, "restoreToTime", converter: AWS::JSON::DateTimeStringConverter

    # Specifies whether to restore to a new resource or replace the existing
    # resource. Valid values are NEW_RESOURCE (default) and
    # REPLACE_EXISTING.
    member restore_mode : (AWS::TimestreamInfluxDB::RestoreMode | ::String), "restoreMode", converter: AWS::TimestreamInfluxDB::Converters::RestoreMode

    # A list of VPC subnet IDs for the restored resource. If not specified,
    # the restored resource uses the same subnets as the backup.
    member vpc_subnet_ids : ::Array(::String), "vpcSubnetIds"

    # A list of VPC security group IDs for the restored resource. If not
    # specified, the restored resource uses the same security groups as the
    # backup.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # Specifies whether the restored resource is publicly accessible.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # Configuration for sending InfluxDB engine logs to the specified S3
    # bucket for the restored resource.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # The maintenance schedule for the restored resource.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    # A list of key-value pairs to associate with the restored resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The port number on which the restored InfluxDB resource accepts
    # connections.
    member port : ::Int32, "port"

    # Specifies the network type of the restored resource. Valid values are
    # IPV4 and DUAL.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # Specifies the deployment type of the restored resource. Valid values
    # are SINGLE_AZ, WITH_MULTIAZ_STANDBY, and MULTI_NODE_READ_REPLICAS.
    member deployment_type : (AWS::TimestreamInfluxDB::ResourceDeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::ResourceDeploymentType

    # A list of backup configurations to apply to the restored resource.
    member db_backup_configurations : ::Array(AWS::TimestreamInfluxDB::DbBackupConfiguration), "dbBackupConfigurations"

    # The Amazon Web Services KMS key identifier to use for encryption of
    # the restored resource. Can be a key ID, key ARN, alias name, or alias
    # ARN.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  class RestoreFromDbBackupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the restored DB resource.
    member restored_db_resource_id : ::String, "restoredDbResourceId"

    # The status of the restore operation.
    member restore_status : (AWS::TimestreamInfluxDB::RestoreStatus | ::String), "restoreStatus", converter: AWS::TimestreamInfluxDB::Converters::RestoreStatus

    # The type of the restored resource. Valid values are DB_INSTANCE and
    # DB_CLUSTER.
    member resource_type : (AWS::TimestreamInfluxDB::ResourceType | ::String), "resourceType", converter: AWS::TimestreamInfluxDB::Converters::ResourceType

    # The engine type of the restored resource.
    member engine_type : (AWS::TimestreamInfluxDB::EngineType | ::String), "engineType", converter: AWS::TimestreamInfluxDB::Converters::EngineType

    # The deployment type of the restored resource.
    member deployment_type : (AWS::TimestreamInfluxDB::ResourceDeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::ResourceDeploymentType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::RestoreMode, RestoreMode,
    {NewResource, "NEW_RESOURCE", ""},
    {ReplaceExisting, "REPLACE_EXISTING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::RestoreStatus, RestoreStatus,
    {Restoring, "RESTORING", ""},
  )

  # Configuration for S3 bucket log delivery.
  class S3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the S3 bucket to deliver logs to.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # Indicates whether log delivery to the S3 bucket is enabled.
    member enabled : ::Bool, "enabled", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeds the service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::Status, Status,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Modifying, "MODIFYING", ""},
    {Updating, "UPDATING", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
    {UpdatingDeploymentType, "UPDATING_DEPLOYMENT_TYPE", ""},
    {UpdatingInstanceType, "UPDATING_INSTANCE_TYPE", ""},
    {Maintenance, "MAINTENANCE", ""},
    {Rebooting, "REBOOTING", ""},
    {RebootFailed, "REBOOT_FAILED", ""},
    {Restoring, "RESTORING", ""},
    {RestoreFailed, "RESTORE_FAILED", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the tagged resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of tags used to categorize and track resources.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The number of seconds the caller should wait before retrying.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::TracingType, TracingType,
    {Log, "log", ""},
    {Jaeger, "jaeger", ""},
    {Disabled, "disabled", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the tagged resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The keys used to identify the tags.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UpdateDbClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Service-generated unique identifier of the DB cluster to update.
    member db_cluster_id : ::String, "dbClusterId", required: true

    # The log delivery configuration to apply to the DB cluster.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # Update the DB cluster to use the specified DB parameter group.
    member db_parameter_group_identifier : ::String, "dbParameterGroupIdentifier"

    # Update the DB cluster to use the specified port.
    member port : ::Int32, "port"

    # Update the DB cluster to use the specified DB instance Type.
    #
    # You can't specify both dbInstanceType and deploymentConfiguration in
    # the same request. When you use deploymentConfiguration, the instance
    # type is specified per node group.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # The updated compute topology for the cluster, defined as a set of node
    # groups. Use deploymentConfiguration to change the cluster's topology
    # or scale its compute in a single call. You can't specify both
    # deploymentConfiguration and dbInstanceType in the same request. When
    # you provide a deployment configuration, Timestream for InfluxDB
    # ignores any node-count parameters in the associated DB parameter
    # group.
    member deployment_configuration : AWS::TimestreamInfluxDB::DeploymentConfiguration::Type, "deploymentConfiguration", converter: AWS::TimestreamInfluxDB::DeploymentConfiguration

    # Update the DB cluster's failover behavior.
    member failover_mode : (AWS::TimestreamInfluxDB::FailoverMode | ::String), "failoverMode", converter: AWS::TimestreamInfluxDB::Converters::FailoverMode

    # Specifies the maintenance schedule for the DB cluster, including the
    # preferred maintenance window and timezone.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    # A list of backup configurations to update for the DB cluster.
    member db_backup_configurations : ::Array(AWS::TimestreamInfluxDB::DbBackupConfiguration), "dbBackupConfigurations"

    define_shape_methods
  end

  class UpdateDbClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the DB cluster.
    member db_cluster_status : (AWS::TimestreamInfluxDB::ClusterStatus | ::String), "dbClusterStatus", converter: AWS::TimestreamInfluxDB::Converters::ClusterStatus

    define_shape_methods
  end

  class UpdateDbInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The id of the DB instance.
    member identifier : ::String, "identifier", required: true

    # Configuration for sending InfluxDB engine logs to send to specified S3
    # bucket.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # The id of the DB parameter group to assign to your DB instance. DB
    # parameter groups specify how the database is configured. For example,
    # DB parameter groups can specify the limit for query concurrency.
    member db_parameter_group_identifier : ::String, "dbParameterGroupIdentifier"

    # The port number on which InfluxDB accepts connections.
    #
    # If you change the Port value, your database restarts immediately.
    #
    # Valid Values: 1024-65535
    #
    # Default: 8086
    #
    # Constraints: The value can't be 2375-2376, 7788-7799, 8090, or
    # 51678-51680
    member port : ::Int32, "port"

    # The Timestream for InfluxDB DB instance type to run InfluxDB on.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # Specifies whether the DB instance will be deployed as a standalone
    # instance or with a Multi-AZ standby for high availability.
    member deployment_type : (AWS::TimestreamInfluxDB::DeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::DeploymentType

    # The Timestream for InfluxDB DB storage type that InfluxDB stores data
    # on.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The amount of storage to allocate for your DB storage type (in
    # gibibytes).
    member allocated_storage : ::Int32, "allocatedStorage"

    # Specifies the maintenance schedule for the DB instance, including the
    # preferred maintenance window and timezone.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    # A list of backup configurations to update for the DB instance.
    member db_backup_configurations : ::Array(AWS::TimestreamInfluxDB::DbBackupConfiguration), "dbBackupConfigurations"

    define_shape_methods
  end

  class UpdateDbInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A service-generated unique identifier.
    member id : ::String, "id", required: true

    # **Required.**
    # This customer-supplied name uniquely identifies the DB instance when
    # interacting with the Amazon Timestream for InfluxDB API and CLI
    # commands.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DB instance.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A list of VPC subnet IDs associated with the DB instance.
    member vpc_subnet_ids : ::Array(::String), "vpcSubnetIds", required: true

    # The status of the DB instance.
    member status : (AWS::TimestreamInfluxDB::Status | ::String), "status", converter: AWS::TimestreamInfluxDB::Converters::Status

    # The endpoint used to connect to InfluxDB. The default InfluxDB port is
    # 8086.
    member endpoint : ::String, "endpoint"

    # The port number on which InfluxDB accepts connections.
    member port : ::Int32, "port"

    # Specifies whether the networkType of the Timestream for InfluxDB
    # instance is IPV4, which can communicate over IPv4 protocol only, or
    # DUAL, which can communicate over both IPv4 and IPv6 protocols.
    member network_type : (AWS::TimestreamInfluxDB::NetworkType | ::String), "networkType", converter: AWS::TimestreamInfluxDB::Converters::NetworkType

    # The Timestream for InfluxDB instance type that InfluxDB runs on.
    member db_instance_type : (AWS::TimestreamInfluxDB::DbInstanceType | ::String), "dbInstanceType", converter: AWS::TimestreamInfluxDB::Converters::DbInstanceType

    # The Timestream for InfluxDB DB storage type that InfluxDB stores data
    # on.
    member db_storage_type : (AWS::TimestreamInfluxDB::DbStorageType | ::String), "dbStorageType", converter: AWS::TimestreamInfluxDB::Converters::DbStorageType

    # The amount of storage allocated for your DB storage type (in
    # gibibytes).
    member allocated_storage : ::Int32, "allocatedStorage"

    # Specifies whether the Timestream for InfluxDB is deployed as Single-AZ
    # or with a MultiAZ Standby for High availability.
    member deployment_type : (AWS::TimestreamInfluxDB::DeploymentType | ::String), "deploymentType", converter: AWS::TimestreamInfluxDB::Converters::DeploymentType

    # Indicates if the DB instance has a public IP to facilitate access.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # A list of VPC security group IDs associated with the DB instance.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # The id of the DB parameter group assigned to your DB instance.
    member db_parameter_group_identifier : ::String, "dbParameterGroupIdentifier"

    # The Availability Zone in which the DB instance resides.
    member availability_zone : ::String, "availabilityZone"

    # The Availability Zone in which the standby instance is located when
    # deploying with a MultiAZ standby instance.
    member secondary_availability_zone : ::String, "secondaryAvailabilityZone"

    # Configuration for sending InfluxDB engine logs to send to specified S3
    # bucket.
    member log_delivery_configuration : AWS::TimestreamInfluxDB::LogDeliveryConfiguration, "logDeliveryConfiguration"

    # The Amazon Resource Name (ARN) of the Secrets Manager secret
    # containing the initial InfluxDB authorization parameters. The secret
    # value is a JSON formatted key-value pair holding InfluxDB
    # authorization values: organization, bucket, username, and password.
    member influx_auth_parameters_secret_arn : ::String, "influxAuthParametersSecretArn"

    # Specifies the DbCluster to which this DbInstance belongs to.
    member db_cluster_id : ::String, "dbClusterId"

    # Specifies the DbInstance's role in the cluster.
    member instance_mode : (AWS::TimestreamInfluxDB::InstanceMode | ::String), "instanceMode", converter: AWS::TimestreamInfluxDB::Converters::InstanceMode

    # Specifies the DbInstance's roles in the cluster.
    member instance_modes : ::Array((AWS::TimestreamInfluxDB::InstanceMode | ::String)), "instanceModes", converter: ::JSON::ArrayConverter(AWS::TimestreamInfluxDB::Converters::InstanceMode)

    # The maintenance schedule for the DB instance.
    member maintenance_schedule : AWS::TimestreamInfluxDB::MaintenanceSchedule, "maintenanceSchedule"

    # The timestamp of the last completed maintenance operation on the DB
    # instance.
    member last_maintenance_time : ::Time, "lastMaintenanceTime", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of the next scheduled maintenance operation on the DB
    # instance.
    member next_maintenance_time : ::Time, "nextMaintenanceTime", converter: AWS::JSON::DateTimeStringConverter

    # The backup configurations for the DB instance.
    member db_backup_configurations : ::Array(AWS::TimestreamInfluxDB::DbBackupConfigurationOutput), "dbBackupConfigurations"

    # The Amazon Web Services KMS key ARN used for encryption of the DB
    # instance.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason that validation failed.
    member reason : (AWS::TimestreamInfluxDB::ValidationExceptionReason | ::String), "reason", converter: AWS::TimestreamInfluxDB::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by Timestream for
  # InfluxDB.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TimestreamInfluxDB::ValidationExceptionReason, ValidationExceptionReason,
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )
end
