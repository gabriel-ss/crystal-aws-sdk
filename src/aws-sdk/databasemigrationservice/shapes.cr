require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DatabaseMigrationService
  struct AccessDeniedFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # DMS was denied access to the endpoint. Check that the role is correctly
  # configured.
  class AccessDeniedFault < ServiceError
    json_error AccessDeniedFaultPayload, message: message, message_key: "message"
  end

  # Describes a quota for an Amazon Web Services account, for example the
  # number of replication instances allowed.
  class AccountQuota
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the DMS quota for this Amazon Web Services account.
    member account_quota_name : ::String, "AccountQuotaName"

    # The amount currently used toward the quota maximum.
    member used : ::Int64, "Used", default: 0_i64

    # The maximum allowed value for the quota.
    member max : ::Int64, "Max", default: 0_i64

    define_shape_methods
  end

  # Associates a set of tags with an DMS resource.
  class AddTagsToResourceMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifies the DMS resource to which tags should be added. The value
    # for this parameter is an Amazon Resource Name (ARN).
    #
    # For DMS, you can tag a replication instance, an endpoint, or a
    # replication task.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # One or more tags to be assigned to the resource.
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags", required: true

    define_shape_methods
  end

  class AddTagsToResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class ApplyPendingMaintenanceActionMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the DMS resource that the pending
    # maintenance action applies to.
    member replication_instance_arn : ::String, "ReplicationInstanceArn", required: true

    # **Required.**
    # The pending maintenance action to apply to this resource.
    #
    # Valid values: `os-upgrade`, `system-update`, `db-upgrade`, `os-patch`
    member apply_action : ::String, "ApplyAction", required: true

    # **Required.**
    # A value that specifies the type of opt-in request, or undoes an opt-in
    # request. You can't undo an opt-in request of type `immediate`.
    #
    # Valid values:
    #
    # - `immediate` - Apply the maintenance action immediately.
    # - `next-maintenance` - Apply the maintenance action during the next
    #   maintenance window for the resource.
    # - `undo-opt-in` - Cancel any existing `next-maintenance` opt-in
    #   requests.
    member opt_in_type : ::String, "OptInType", required: true

    define_shape_methods
  end

  class ApplyPendingMaintenanceActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DMS resource that the pending maintenance action will be applied
    # to.
    member resource_pending_maintenance_actions : AWS::DatabaseMigrationService::ResourcePendingMaintenanceActions, "ResourcePendingMaintenanceActions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::AssessmentReportType, AssessmentReportType,
    {Pdf, "pdf", ""},
    {Csv, "csv", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::AuthMechanismValue, AuthMechanismValue,
    {Default, "default", ""},
    {MongodbCr, "mongodb_cr", ""},
    {ScramSha1, "scram_sha_1", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::AuthTypeValue, AuthTypeValue,
    {No, "no", ""},
    {Password, "password", ""},
  )

  # The name of an Availability Zone for use during database migration.
  # `AvailabilityZone` is an optional parameter to the
  # [`CreateReplicationInstance`](https://docs.aws.amazon.com/dms/latest/APIReference/API_CreateReplicationInstance.html)
  # operation, and it’s value relates to the Amazon Web Services Region of
  # an endpoint. For example, the availability zone of an endpoint in the
  # us-east-1 region might be us-east-1a, us-east-1b, us-east-1c, or
  # us-east-1d.
  class AvailabilityZone
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Availability Zone.
    member name : ::String, "Name"

    define_shape_methods
  end

  # Provides information about the errors that occurred during the analysis
  # of the source database.
  class BatchStartRecommendationsErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the source database.
    member database_id : ::String, "DatabaseId"

    # The information about the error.
    member message : ::String, "Message"

    # The code of an error that occurred during the analysis of the source
    # database.
    member code : ::String, "Code"

    define_shape_methods
  end

  class BatchStartRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides information about source databases to analyze. After this
    # analysis, Fleet Advisor recommends target engines for each source
    # database.
    member data : ::Array(AWS::DatabaseMigrationService::StartRecommendationsRequestEntry), "Data"

    define_shape_methods
  end

  class BatchStartRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list with error details about the analysis of each source database.
    member error_entries : ::Array(AWS::DatabaseMigrationService::BatchStartRecommendationsErrorEntry), "ErrorEntries"

    define_shape_methods
  end

  class CancelMetadataModelConversionMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # The identifier for the metadata model conversion operation to cancel.
    # This operation was initiated by StartMetadataModelConversion.
    member request_identifier : ::String, "RequestIdentifier", required: true

    define_shape_methods
  end

  class CancelMetadataModelConversionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata model conversion request.
    #
    # **Note:**
    #
    # DMS never populates the `ExportSqlDetails` field for this operation.
    member request : AWS::DatabaseMigrationService::SchemaConversionRequest, "Request"

    define_shape_methods
  end

  class CancelMetadataModelCreationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # The identifier for the metadata model creation operation to cancel.
    # This operation was initiated by `StartMetadataModelCreation`.
    member request_identifier : ::String, "RequestIdentifier", required: true

    define_shape_methods
  end

  class CancelMetadataModelCreationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata model creation request.
    #
    # **Note:**
    #
    # DMS never populates the `ExportSqlDetails` field for this operation.
    member request : AWS::DatabaseMigrationService::SchemaConversionRequest, "Request"

    define_shape_methods
  end

  class CancelReplicationTaskAssessmentRunMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the premigration assessment run to be
    # canceled.
    member replication_task_assessment_run_arn : ::String, "ReplicationTaskAssessmentRunArn", required: true

    define_shape_methods
  end

  class CancelReplicationTaskAssessmentRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ReplicationTaskAssessmentRun` object for the canceled assessment
    # run.
    member replication_task_assessment_run : AWS::DatabaseMigrationService::ReplicationTaskAssessmentRun, "ReplicationTaskAssessmentRun"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::CannedAclForObjectsValue, CannedAclForObjectsValue,
    {None, "none", ""},
    {Private, "private", ""},
    {PublicRead, "public-read", ""},
    {PublicReadWrite, "public-read-write", ""},
    {AuthenticatedRead, "authenticated-read", ""},
    {AwsExecRead, "aws-exec-read", ""},
    {BucketOwnerRead, "bucket-owner-read", ""},
    {BucketOwnerFullControl, "bucket-owner-full-control", ""},
  )

  # The SSL certificate that can be used to encrypt connections between the
  # endpoints and the replication instance.
  class Certificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A customer-assigned name for the certificate. Identifiers must begin
    # with a letter and must contain only ASCII letters, digits, and
    # hyphens. They can't end with a hyphen or contain two consecutive
    # hyphens.
    member certificate_identifier : ::String, "CertificateIdentifier"

    # The date that the certificate was created.
    member certificate_creation_date : ::Time, "CertificateCreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The contents of a `.pem` file, which contains an X.509 certificate.
    member certificate_pem : ::String, "CertificatePem"

    # The location of an imported Oracle Wallet certificate for use with
    # SSL. Example: `filebase64("${path.root}/rds-ca-2019-root.sso")`
    member certificate_wallet : ::Bytes, "CertificateWallet", converter: AWS::JSON::Base64Converter

    # The Amazon Resource Name (ARN) for the certificate.
    member certificate_arn : ::String, "CertificateArn"

    # The owner of the certificate.
    member certificate_owner : ::String, "CertificateOwner"

    # The beginning date that the certificate is valid.
    member valid_from_date : ::Time, "ValidFromDate", converter: AWS::JSON::EpochSecondsConverter

    # The final date that the certificate is valid.
    member valid_to_date : ::Time, "ValidToDate", converter: AWS::JSON::EpochSecondsConverter

    # The signing algorithm for the certificate.
    member signing_algorithm : ::String, "SigningAlgorithm"

    # The key length of the cryptographic algorithm being used.
    member key_length : ::Int32, "KeyLength"

    # An KMS key identifier that is used to encrypt the certificate.
    #
    # If you don't specify a value for the `KmsKeyId` parameter, then DMS
    # uses your default encryption key.
    #
    # KMS creates the default encryption key for your Amazon Web Services
    # account. Your Amazon Web Services account has a different default
    # encryption key for each Amazon Web Services Region.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::CharLengthSemantics, CharLengthSemantics,
    {Default, "default", ""},
    {Char, "char", ""},
    {Byte, "byte", ""},
  )

  # Describes the last Fleet Advisor collector health check.
  class CollectorHealthCheck
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the Fleet Advisor collector.
    member collector_status : (AWS::DatabaseMigrationService::CollectorStatus | ::String), "CollectorStatus", converter: AWS::DatabaseMigrationService::Converters::CollectorStatus

    # Whether the local collector can access its Amazon S3 bucket.
    member local_collector_s3_access : ::Bool, "LocalCollectorS3Access"

    # Whether the web collector can access its Amazon S3 bucket.
    member web_collector_s3_access : ::Bool, "WebCollectorS3Access"

    # Whether the role that you provided when creating the Fleet Advisor
    # collector has sufficient permissions to access the Fleet Advisor web
    # collector.
    member web_collector_granted_role_based_access : ::Bool, "WebCollectorGrantedRoleBasedAccess"

    define_shape_methods
  end

  struct CollectorNotFoundFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified collector doesn't exist.
  class CollectorNotFoundFault < ServiceError
    json_error CollectorNotFoundFaultPayload, message: message, message_key: "message"
  end

  # Describes a Fleet Advisor collector.
  class CollectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reference ID of the Fleet Advisor collector.
    member collector_referenced_id : ::String, "CollectorReferencedId"

    # The name of the Fleet Advisor collector .
    member collector_name : ::String, "CollectorName"

    # The version of your Fleet Advisor collector, in semantic versioning
    # format, for example `1.0.2`
    member collector_version : ::String, "CollectorVersion"

    # Whether the collector version is up to date.
    member version_status : (AWS::DatabaseMigrationService::VersionStatus | ::String), "VersionStatus", converter: AWS::DatabaseMigrationService::Converters::VersionStatus

    # A summary description of the Fleet Advisor collector.
    member description : ::String, "Description"

    # The Amazon S3 bucket that the Fleet Advisor collector uses to store
    # inventory metadata.
    member s3_bucket_name : ::String, "S3BucketName"

    # The IAM role that grants permissions to access the specified Amazon S3
    # bucket.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    member collector_health_check : AWS::DatabaseMigrationService::CollectorHealthCheck, "CollectorHealthCheck"

    # The timestamp of the last time the collector received data, in the
    # following format: `2022-01-24T19:04:02.596113Z`
    member last_data_received : ::String, "LastDataReceived"

    # The timestamp when DMS registered the collector, in the following
    # format: `2022-01-24T19:04:02.596113Z`
    member registered_date : ::String, "RegisteredDate"

    # The timestamp when you created the collector, in the following format:
    # `2022-01-24T19:04:02.596113Z`
    member created_date : ::String, "CreatedDate"

    # The timestamp when DMS last modified the collector, in the following
    # format: `2022-01-24T19:04:02.596113Z`
    member modified_date : ::String, "ModifiedDate"

    member inventory_data : AWS::DatabaseMigrationService::InventoryData, "InventoryData"

    define_shape_methods
  end

  # Briefly describes a Fleet Advisor collector.
  class CollectorShortInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reference ID of the Fleet Advisor collector.
    member collector_referenced_id : ::String, "CollectorReferencedId"

    # The name of the Fleet Advisor collector.
    member collector_name : ::String, "CollectorName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::CollectorStatus, CollectorStatus,
    {Unregistered, "UNREGISTERED", ""},
    {Active, "ACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::CompressionTypeValue, CompressionTypeValue,
    {None, "none", ""},
    {Gzip, "gzip", ""},
  )

  # Configuration parameters for provisioning an DMS Serverless replication.
  class ComputeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Availability Zone where the DMS Serverless replication using this
    # configuration will run. The default value is a random, system-chosen
    # Availability Zone in the configuration's Amazon Web Services Region,
    # for example, `"us-west-2"`. You can't set this parameter if the
    # `MultiAZ` parameter is set to `true`.
    member availability_zone : ::String, "AvailabilityZone"

    # A list of custom DNS name servers supported for the DMS Serverless
    # replication to access your source or target database. This list
    # overrides the default name servers supported by the DMS Serverless
    # replication. You can specify a comma-separated list of internet
    # addresses for up to four DNS name servers. For example:
    # `"1.1.1.1,2.2.2.2,3.3.3.3,4.4.4.4"`
    member dns_name_servers : ::String, "DnsNameServers"

    # An Key Management Service (KMS) key Amazon Resource Name (ARN) that is
    # used to encrypt the data during DMS Serverless replication.
    #
    # If you don't specify a value for the `KmsKeyId` parameter, DMS uses
    # your default encryption key.
    #
    # KMS creates the default encryption key for your Amazon Web Services
    # account. Your Amazon Web Services account has a different default
    # encryption key for each Amazon Web Services Region.
    member kms_key_id : ::String, "KmsKeyId"

    # Specifies the maximum value of the DMS capacity units (DCUs) for which
    # a given DMS Serverless replication can be provisioned. A single DCU is
    # 2GB of RAM, with 1 DCU as the minimum value allowed. The list of valid
    # DCU values includes 1, 2, 4, 8, 16, 32, 64, 128, 192, 256, and 384.
    # So, the maximum value that you can specify for DMS Serverless is 384.
    # The `MaxCapacityUnits` parameter is the only DCU parameter you are
    # required to specify.
    member max_capacity_units : ::Int32, "MaxCapacityUnits"

    # Specifies the minimum value of the DMS capacity units (DCUs) for which
    # a given DMS Serverless replication can be provisioned. A single DCU is
    # 2GB of RAM, with 1 DCU as the minimum value allowed. The list of valid
    # DCU values includes 1, 2, 4, 8, 16, 32, 64, 128, 192, 256, and 384.
    # So, the minimum DCU value that you can specify for DMS Serverless is
    # 1. If you don't set this value, DMS sets this parameter to the minimum
    # DCU value allowed, 1. If there is no current source activity, DMS
    # scales down your replication until it reaches the value specified in
    # `MinCapacityUnits`.
    member min_capacity_units : ::Int32, "MinCapacityUnits"

    # Specifies whether the DMS Serverless replication is a Multi-AZ
    # deployment. You can't set the `AvailabilityZone` parameter if the
    # `MultiAZ` parameter is set to `true`.
    member multi_az : ::Bool, "MultiAZ"

    # The weekly time range during which system maintenance can occur for
    # the DMS Serverless replication, in Universal Coordinated Time (UTC).
    # The format is `ddd:hh24:mi-ddd:hh24:mi`.
    #
    # The default is a 30-minute window selected at random from an 8-hour
    # block of time per Amazon Web Services Region. This maintenance occurs
    # on a random day of the week. Valid values for days of the week include
    # `Mon`, `Tue`, `Wed`, `Thu`, `Fri`, `Sat`, and `Sun`.
    #
    # Constraints include a minimum 30-minute window.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow"

    # Specifies a subnet group identifier to associate with the DMS
    # Serverless replication.
    member replication_subnet_group_id : ::String, "ReplicationSubnetGroupId"

    # Specifies the virtual private cloud (VPC) security group to use with
    # the DMS Serverless replication. The VPC security group must work with
    # the VPC containing the replication.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds"

    define_shape_methods
  end

  # Status of the connection between an endpoint and a replication instance,
  # including Amazon Resource Names (ARNs) and the last error message
  # issued.
  class Connection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn"

    # The ARN string that uniquely identifies the endpoint.
    member endpoint_arn : ::String, "EndpointArn"

    # The connection status. This parameter can return one of the following
    # values:
    #
    # - `"successful"`
    # - `"testing"`
    # - `"failed"`
    # - `"deleting"`
    member status : ::String, "Status"

    # The error message when the connection last failed.
    member last_failure_message : ::String, "LastFailureMessage"

    # The identifier of the endpoint. Identifiers must begin with a letter
    # and must contain only ASCII letters, digits, and hyphens. They can't
    # end with a hyphen or contain two consecutive hyphens.
    member endpoint_identifier : ::String, "EndpointIdentifier"

    # The replication instance identifier. This parameter is stored as a
    # lowercase string.
    member replication_instance_identifier : ::String, "ReplicationInstanceIdentifier"

    define_shape_methods
  end

  class CreateDataMigrationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-friendly name for the data migration. Data migration names have
    # the following constraints:
    #
    # - Must begin with a letter, and can only contain ASCII letters,
    #   digits, and hyphens.
    # - Can't end with a hyphen or contain two consecutive hyphens.
    # - Length must be from 1 to 255 characters.
    member data_migration_name : ::String, "DataMigrationName"

    # **Required.**
    # An identifier for the migration project.
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # Specifies if the data migration is full-load only, change data capture
    # (CDC) only, or full-load and CDC.
    member data_migration_type : (AWS::DatabaseMigrationService::MigrationTypeValue | ::String), "DataMigrationType", converter: AWS::DatabaseMigrationService::Converters::MigrationTypeValue, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the service access role that you
    # want to use to create the data migration.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn", required: true

    # Specifies whether to enable CloudWatch logs for the data migration.
    member enable_cloudwatch_logs : ::Bool, "EnableCloudwatchLogs"

    # Specifies information about the source data provider.
    member source_data_settings : ::Array(AWS::DatabaseMigrationService::SourceDataSetting), "SourceDataSettings"

    # Specifies information about the target data provider.
    member target_data_settings : ::Array(AWS::DatabaseMigrationService::TargetDataSetting), "TargetDataSettings"

    # The number of parallel jobs that trigger parallel threads to unload
    # the tables from the source, and then load them to the target.
    member number_of_jobs : ::Int32, "NumberOfJobs"

    # One or more tags to be assigned to the data migration.
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags"

    # An optional JSON string specifying what tables, views, and schemas to
    # include or exclude from the migration.
    member selection_rules : ::String, "SelectionRules"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_migration_name="
      @data_migration_name.inspect(io)
      io << ", migration_project_identifier="
      @migration_project_identifier.inspect(io)
      io << ", data_migration_type="
      @data_migration_type.inspect(io)
      io << ", service_access_role_arn="
      @service_access_role_arn.inspect(io)
      io << ", enable_cloudwatch_logs="
      @enable_cloudwatch_logs.inspect(io)
      io << ", source_data_settings="
      @source_data_settings.inspect(io)
      io << ", target_data_settings="
      @target_data_settings.inspect(io)
      io << ", number_of_jobs="
      @number_of_jobs.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", selection_rules="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateDataMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the created data migration.
    member data_migration : AWS::DatabaseMigrationService::DataMigration, "DataMigration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_migration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateDataProviderMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-friendly name for the data provider.
    member data_provider_name : ::String, "DataProviderName"

    # A user-friendly description of the data provider.
    member description : ::String, "Description"

    # **Required.**
    # The type of database engine for the data provider.
    #
    # Valid values: `aurora`, `aurora-postgresql`, `db2`, `db2-zos`,
    # `docdb`, `mariadb`, `mongodb`, `mysql`, `oracle`, `postgres`,
    # `redshift`, `sqlserver`, and `sybase`. A value of `aurora` represents
    # Amazon Aurora MySQL-Compatible Edition.
    member engine : ::String, "Engine", required: true

    # Indicates whether the data provider is virtual.
    member virtual : ::Bool, "Virtual"

    # **Required.**
    # The settings in JSON format for a data provider.
    member settings : AWS::DatabaseMigrationService::DataProviderSettings::Type, "Settings", converter: AWS::DatabaseMigrationService::DataProviderSettings, required: true

    # One or more tags to be assigned to the data provider.
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags"

    define_shape_methods
  end

  class CreateDataProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data provider that was created.
    member data_provider : AWS::DatabaseMigrationService::DataProvider, "DataProvider"

    define_shape_methods
  end

  class CreateEndpointMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The database endpoint identifier. Identifiers must begin with a letter
    # and must contain only ASCII letters, digits, and hyphens. They can't
    # end with a hyphen, or contain two consecutive hyphens.
    member endpoint_identifier : ::String, "EndpointIdentifier", required: true

    # **Required.**
    # The type of endpoint. Valid values are `source` and `target`.
    member endpoint_type : (AWS::DatabaseMigrationService::ReplicationEndpointTypeValue | ::String), "EndpointType", converter: AWS::DatabaseMigrationService::Converters::ReplicationEndpointTypeValue, required: true

    # **Required.**
    # The type of engine for the endpoint. Valid values, depending on the
    # `EndpointType` value, include `"mysql"`, `"oracle"`, `"postgres"`,
    # `"mariadb"`, `"aurora"`, `"aurora-postgresql"`, `"opensearch"`,
    # `"redshift"`, `"s3"`, `"db2"`, `"db2-zos"`, `"azuredb"`, `"sybase"`,
    # `"dynamodb"`, `"mongodb"`, `"kinesis"`, `"kafka"`, `"elasticsearch"`,
    # `"docdb"`, `"sqlserver"`, `"neptune"`, `"babelfish"`,
    # `redshift-serverless`, `aurora-serverless`,
    # `aurora-postgresql-serverless`, `gcp-mysql`,
    # `azure-sql-managed-instance`, `redis`, `dms-transfer`.
    member engine_name : ::String, "EngineName", required: true

    # The user name to be used to log in to the endpoint database.
    member username : ::String, "Username"

    # The password to be used to log in to the endpoint database.
    member password : ::String, "Password"

    # The name of the server where the endpoint database resides.
    member server_name : ::String, "ServerName"

    # The port used by the endpoint database.
    member port : ::Int32, "Port"

    # The name of the endpoint database. For a MySQL source or target
    # endpoint, do not specify DatabaseName. To migrate to a specific
    # database, use this setting and `targetDbType`.
    member database_name : ::String, "DatabaseName"

    # Additional attributes associated with the connection. Each attribute
    # is specified as a name-value pair associated by an equal sign (=).
    # Multiple attributes are separated by a semicolon (;) with no
    # additional white space. For information on the attributes available
    # for connecting your source or target endpoint, see [Working with DMS
    # Endpoints](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Endpoints.html)
    # in the *Database Migration Service User Guide.*
    member extra_connection_attributes : ::String, "ExtraConnectionAttributes"

    # An KMS key identifier that is used to encrypt the connection
    # parameters for the endpoint.
    #
    # If you don't specify a value for the `KmsKeyId` parameter, then DMS
    # uses your default encryption key.
    #
    # KMS creates the default encryption key for your Amazon Web Services
    # account. Your Amazon Web Services account has a different default
    # encryption key for each Amazon Web Services Region.
    member kms_key_id : ::String, "KmsKeyId"

    # One or more tags to be assigned to the endpoint.
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags"

    # The Amazon Resource Name (ARN) for the certificate.
    member certificate_arn : ::String, "CertificateArn"

    # The Secure Sockets Layer (SSL) mode to use for the SSL connection. The
    # default is `none`
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # The Amazon Resource Name (ARN) for the service access role that you
    # want to use to create the endpoint. The role must allow the
    # `iam:PassRole` action.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # The external table definition.
    member external_table_definition : ::String, "ExternalTableDefinition"

    # Settings in JSON format for the target Amazon DynamoDB endpoint. For
    # information about other available settings, see [Using Object Mapping
    # to Migrate Data to
    # DynamoDB](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.DynamoDB.html#CHAP_Target.DynamoDB.ObjectMapping)
    # in the *Database Migration Service User Guide.*
    member dynamo_db_settings : AWS::DatabaseMigrationService::DynamoDbSettings, "DynamoDbSettings"

    # Settings in JSON format for the target Amazon S3 endpoint. For more
    # information about the available settings, see [Extra Connection
    # Attributes When Using Amazon S3 as a Target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.S3.html#CHAP_Target.S3.Configuring)
    # in the *Database Migration Service User Guide.*
    member s3_settings : AWS::DatabaseMigrationService::S3Settings, "S3Settings"

    # The settings in JSON format for the DMS transfer type of source
    # endpoint.
    #
    # Possible settings include the following:
    #
    # - `ServiceAccessRoleArn` - The Amazon Resource Name (ARN) used by the
    #   service access IAM role. The role must allow the `iam:PassRole`
    #   action.
    # - `BucketName` - The name of the S3 bucket to use.
    #
    # Shorthand syntax for these settings is as follows:
    # `ServiceAccessRoleArn=string,BucketName=string`
    #
    # JSON syntax for these settings is as follows: `{
    # "ServiceAccessRoleArn": "string", "BucketName": "string", }`
    member dms_transfer_settings : AWS::DatabaseMigrationService::DmsTransferSettings, "DmsTransferSettings"

    # Settings in JSON format for the source MongoDB endpoint. For more
    # information about the available settings, see [Endpoint configuration
    # settings when using MongoDB as a source for Database Migration
    # Service](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.MongoDB.html#CHAP_Source.MongoDB.Configuration)
    # in the *Database Migration Service User Guide.*
    member mongo_db_settings : AWS::DatabaseMigrationService::MongoDbSettings, "MongoDbSettings"

    # Settings in JSON format for the target endpoint for Amazon Kinesis
    # Data Streams. For more information about the available settings, see
    # [Using object mapping to migrate data to a Kinesis data
    # stream](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.Kinesis.html#CHAP_Target.Kinesis.ObjectMapping)
    # in the *Database Migration Service User Guide.*
    member kinesis_settings : AWS::DatabaseMigrationService::KinesisSettings, "KinesisSettings"

    # Settings in JSON format for the target Apache Kafka endpoint. For more
    # information about the available settings, see [Using object mapping to
    # migrate data to a Kafka
    # topic](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.Kafka.html#CHAP_Target.Kafka.ObjectMapping)
    # in the *Database Migration Service User Guide.*
    member kafka_settings : AWS::DatabaseMigrationService::KafkaSettings, "KafkaSettings"

    # Settings in JSON format for the target OpenSearch endpoint. For more
    # information about the available settings, see [Extra Connection
    # Attributes When Using OpenSearch as a Target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.Elasticsearch.html#CHAP_Target.Elasticsearch.Configuration)
    # in the *Database Migration Service User Guide*.
    member elasticsearch_settings : AWS::DatabaseMigrationService::ElasticsearchSettings, "ElasticsearchSettings"

    # Settings in JSON format for the target Amazon Neptune endpoint. For
    # more information about the available settings, see [Specifying
    # graph-mapping rules using Gremlin and R2RML for Amazon Neptune as a
    # target](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.Neptune.html#CHAP_Target.Neptune.EndpointSettings)
    # in the *Database Migration Service User Guide.*
    member neptune_settings : AWS::DatabaseMigrationService::NeptuneSettings, "NeptuneSettings"

    member redshift_settings : AWS::DatabaseMigrationService::RedshiftSettings, "RedshiftSettings"

    # Settings in JSON format for the source and target PostgreSQL endpoint.
    # For information about other available settings, see [Extra connection
    # attributes when using PostgreSQL as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.PostgreSQL.html#CHAP_Source.PostgreSQL.ConnectionAttrib)
    # and [Extra connection attributes when using PostgreSQL as a target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.PostgreSQL.html#CHAP_Target.PostgreSQL.ConnectionAttrib)
    # in the *Database Migration Service User Guide.*
    member postgre_sql_settings : AWS::DatabaseMigrationService::PostgreSQLSettings, "PostgreSQLSettings"

    # Settings in JSON format for the source and target MySQL endpoint. For
    # information about other available settings, see [Extra connection
    # attributes when using MySQL as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.MySQL.html#CHAP_Source.MySQL.ConnectionAttrib)
    # and [Extra connection attributes when using a MySQL-compatible
    # database as a target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.MySQL.html#CHAP_Target.MySQL.ConnectionAttrib)
    # in the *Database Migration Service User Guide.*
    member my_sql_settings : AWS::DatabaseMigrationService::MySQLSettings, "MySQLSettings"

    # Settings in JSON format for the source and target Oracle endpoint. For
    # information about other available settings, see [Extra connection
    # attributes when using Oracle as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.Oracle.html#CHAP_Source.Oracle.ConnectionAttrib)
    # and [Extra connection attributes when using Oracle as a target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.Oracle.html#CHAP_Target.Oracle.ConnectionAttrib)
    # in the *Database Migration Service User Guide.*
    member oracle_settings : AWS::DatabaseMigrationService::OracleSettings, "OracleSettings"

    # Settings in JSON format for the source and target SAP ASE endpoint.
    # For information about other available settings, see [Extra connection
    # attributes when using SAP ASE as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.SAP.html#CHAP_Source.SAP.ConnectionAttrib)
    # and [Extra connection attributes when using SAP ASE as a target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.SAP.html#CHAP_Target.SAP.ConnectionAttrib)
    # in the *Database Migration Service User Guide.*
    member sybase_settings : AWS::DatabaseMigrationService::SybaseSettings, "SybaseSettings"

    # Settings in JSON format for the source and target Microsoft SQL Server
    # endpoint. For information about other available settings, see [Extra
    # connection attributes when using SQL Server as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.SQLServer.html#CHAP_Source.SQLServer.ConnectionAttrib)
    # and [Extra connection attributes when using SQL Server as a target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.SQLServer.html#CHAP_Target.SQLServer.ConnectionAttrib)
    # in the *Database Migration Service User Guide.*
    member microsoft_sql_server_settings : AWS::DatabaseMigrationService::MicrosoftSQLServerSettings, "MicrosoftSQLServerSettings"

    # Settings in JSON format for the source IBM Db2 LUW endpoint. For
    # information about other available settings, see [Extra connection
    # attributes when using Db2 LUW as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.DB2.html#CHAP_Source.DB2.ConnectionAttrib)
    # in the *Database Migration Service User Guide.*
    member ibm_db2_settings : AWS::DatabaseMigrationService::IBMDb2Settings, "IBMDb2Settings"

    # A friendly name for the resource identifier at the end of the
    # `EndpointArn` response parameter that is returned in the created
    # `Endpoint` object. The value for this parameter can have up to 31
    # characters. It can contain only ASCII letters, digits, and hyphen
    # ('-'). Also, it can't end with a hyphen or contain two consecutive
    # hyphens, and can only begin with a letter, such as `Example-App-ARN1`.
    # For example, this value might result in the `EndpointArn` value
    # `arn:aws:dms:eu-west-1:012345678901:rep:Example-App-ARN1`. If you
    # don't specify a `ResourceIdentifier` value, DMS generates a default
    # identifier value for the end of `EndpointArn`.
    member resource_identifier : ::String, "ResourceIdentifier"

    member doc_db_settings : AWS::DatabaseMigrationService::DocDbSettings, "DocDbSettings"

    # Settings in JSON format for the target Redis endpoint.
    member redis_settings : AWS::DatabaseMigrationService::RedisSettings, "RedisSettings"

    # Settings in JSON format for the source GCP MySQL endpoint.
    member gcp_my_sql_settings : AWS::DatabaseMigrationService::GcpMySQLSettings, "GcpMySQLSettings"

    # Settings in JSON format for the target Amazon Timestream endpoint.
    member timestream_settings : AWS::DatabaseMigrationService::TimestreamSettings, "TimestreamSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_identifier="
      @endpoint_identifier.inspect(io)
      io << ", endpoint_type="
      @endpoint_type.inspect(io)
      io << ", engine_name="
      @engine_name.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", server_name="
      @server_name.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", database_name="
      @database_name.inspect(io)
      io << ", extra_connection_attributes="
      @extra_connection_attributes.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", certificate_arn="
      @certificate_arn.inspect(io)
      io << ", ssl_mode="
      @ssl_mode.inspect(io)
      io << ", service_access_role_arn="
      @service_access_role_arn.inspect(io)
      io << ", external_table_definition="
      @external_table_definition.inspect(io)
      io << ", dynamo_db_settings="
      @dynamo_db_settings.inspect(io)
      io << ", s3_settings="
      @s3_settings.inspect(io)
      io << ", dms_transfer_settings="
      @dms_transfer_settings.inspect(io)
      io << ", mongo_db_settings="
      io << "[REDACTED]"
      io << ", kinesis_settings="
      @kinesis_settings.inspect(io)
      io << ", kafka_settings="
      io << "[REDACTED]"
      io << ", elasticsearch_settings="
      @elasticsearch_settings.inspect(io)
      io << ", neptune_settings="
      @neptune_settings.inspect(io)
      io << ", redshift_settings="
      io << "[REDACTED]"
      io << ", postgre_sql_settings="
      io << "[REDACTED]"
      io << ", my_sql_settings="
      io << "[REDACTED]"
      io << ", oracle_settings="
      io << "[REDACTED]"
      io << ", sybase_settings="
      io << "[REDACTED]"
      io << ", microsoft_sql_server_settings="
      io << "[REDACTED]"
      io << ", ibm_db2_settings="
      io << "[REDACTED]"
      io << ", resource_identifier="
      @resource_identifier.inspect(io)
      io << ", doc_db_settings="
      io << "[REDACTED]"
      io << ", redis_settings="
      io << "[REDACTED]"
      io << ", gcp_my_sql_settings="
      io << "[REDACTED]"
      io << ", timestream_settings="
      @timestream_settings.inspect(io)
      io << ">"
    end
  end

  class CreateEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint that was created.
    member endpoint : AWS::DatabaseMigrationService::Endpoint, "Endpoint"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateEventSubscriptionMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DMS event notification subscription. This name must be
    # less than 255 characters.
    member subscription_name : ::String, "SubscriptionName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SNS topic created for
    # event notification. The ARN is created by Amazon SNS when you create a
    # topic and subscribe to it.
    member sns_topic_arn : ::String, "SnsTopicArn", required: true

    # The type of DMS resource that generates the events. For example, if
    # you want to be notified of events generated by a replication instance,
    # you set this parameter to `replication-instance`. If this value isn't
    # specified, all events are returned.
    #
    # Valid values: `replication-instance` | `replication-task`
    member source_type : ::String, "SourceType"

    # A list of event categories for a source type that you want to
    # subscribe to. For more information, see [Working with Events and
    # Notifications](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Events.html)
    # in the *Database Migration Service User Guide.*
    member event_categories : ::Array(::String), "EventCategories"

    # A list of identifiers for which DMS provides notification events.
    #
    # If you don't specify a value, notifications are provided for all
    # sources.
    #
    # If you specify multiple values, they must be of the same type. For
    # example, if you specify a database instance ID, then all of the other
    # values must be database instance IDs.
    member source_ids : ::Array(::String), "SourceIds"

    # A Boolean value; set to `true` to activate the subscription, or set to
    # `false` to create the subscription but not activate it.
    member enabled : ::Bool, "Enabled"

    # One or more tags to be assigned to the event subscription.
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags"

    define_shape_methods
  end

  class CreateEventSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event subscription that was created.
    member event_subscription : AWS::DatabaseMigrationService::EventSubscription, "EventSubscription"

    define_shape_methods
  end

  class CreateFleetAdvisorCollectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your Fleet Advisor collector (for example,
    # `sample-collector`).
    member collector_name : ::String, "CollectorName", required: true

    # A summary description of your Fleet Advisor collector.
    member description : ::String, "Description"

    # **Required.**
    # The IAM role that grants permissions to access the specified Amazon S3
    # bucket.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn", required: true

    # **Required.**
    # The Amazon S3 bucket that the Fleet Advisor collector uses to store
    # inventory metadata.
    member s3_bucket_name : ::String, "S3BucketName", required: true

    define_shape_methods
  end

  class CreateFleetAdvisorCollectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the new Fleet Advisor collector, for example:
    # `22fda70c-40d5-4acf-b233-a495bd8eb7f5`
    member collector_referenced_id : ::String, "CollectorReferencedId"

    # The name of the new Fleet Advisor collector.
    member collector_name : ::String, "CollectorName"

    # A summary description of the Fleet Advisor collector.
    member description : ::String, "Description"

    # The IAM role that grants permissions to access the specified Amazon S3
    # bucket.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # The Amazon S3 bucket that the collector uses to store inventory
    # metadata.
    member s3_bucket_name : ::String, "S3BucketName"

    define_shape_methods
  end

  class CreateInstanceProfileMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Availability Zone where the instance profile will be created. The
    # default value is a random, system-chosen Availability Zone in the
    # Amazon Web Services Region where your data provider is created, for
    # examplem `us-east-1d`.
    member availability_zone : ::String, "AvailabilityZone"

    # The Amazon Resource Name (ARN) of the KMS key that is used to encrypt
    # the connection parameters for the instance profile.
    #
    # If you don't specify a value for the `KmsKeyArn` parameter, then DMS
    # uses an Amazon Web Services owned encryption key to encrypt your
    # resources.
    member kms_key_arn : ::String, "KmsKeyArn"

    # Specifies the accessibility options for the instance profile. A value
    # of `true` represents an instance profile with a public IP address. A
    # value of `false` represents an instance profile with a private IP
    # address. The default value is `true`.
    member publicly_accessible : ::Bool, "PubliclyAccessible"

    # One or more tags to be assigned to the instance profile.
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags"

    # Specifies the network type for the instance profile. A value of `IPV4`
    # represents an instance profile with IPv4 network type and only
    # supports IPv4 addressing. A value of `IPV6` represents an instance
    # profile with IPv6 network type and only supports IPv6 addressing. A
    # value of `DUAL` represents an instance profile with dual network type
    # that supports IPv4 and IPv6 addressing.
    member network_type : ::String, "NetworkType"

    # A user-friendly name for the instance profile.
    member instance_profile_name : ::String, "InstanceProfileName"

    # A user-friendly description of the instance profile.
    member description : ::String, "Description"

    # A subnet group to associate with the instance profile.
    member subnet_group_identifier : ::String, "SubnetGroupIdentifier"

    # Specifies the VPC security group names to be used with the instance
    # profile. The VPC security group must work with the VPC containing the
    # instance profile.
    member vpc_security_groups : ::Array(::String), "VpcSecurityGroups"

    define_shape_methods
  end

  class CreateInstanceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The instance profile that was created.
    member instance_profile : AWS::DatabaseMigrationService::InstanceProfile, "InstanceProfile"

    define_shape_methods
  end

  class CreateMigrationProjectMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-friendly name for the migration project.
    member migration_project_name : ::String, "MigrationProjectName"

    # **Required.**
    # Information about the source data provider, including the name, ARN,
    # and Secrets Manager parameters.
    member source_data_provider_descriptors : ::Array(AWS::DatabaseMigrationService::DataProviderDescriptorDefinition), "SourceDataProviderDescriptors", required: true

    # **Required.**
    # Information about the target data provider, including the name, ARN,
    # and Amazon Web Services Secrets Manager parameters.
    member target_data_provider_descriptors : ::Array(AWS::DatabaseMigrationService::DataProviderDescriptorDefinition), "TargetDataProviderDescriptors", required: true

    # **Required.**
    # The identifier of the associated instance profile. Identifiers must
    # begin with a letter and must contain only ASCII letters, digits, and
    # hyphens. They can't end with a hyphen, or contain two consecutive
    # hyphens.
    member instance_profile_identifier : ::String, "InstanceProfileIdentifier", required: true

    # A JSON string that specifies the transformation rules for the
    # migration project. Transformation rules let you customize how DMS
    # Schema Conversion converts your source database objects, including
    # renaming, adding prefixes or suffixes, and changing data types. For
    # the transformation rule format and examples, see [Transformation rules
    # in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-transformation-rules.html).
    #
    # **Note:**
    #
    # Homogeneous data migrations do not support transformation rules.
    member transformation_rules : ::String, "TransformationRules"

    # A user-friendly description of the migration project.
    member description : ::String, "Description"

    # One or more tags to be assigned to the migration project.
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags"

    # The schema conversion application attributes, including the Amazon S3
    # bucket name and Amazon S3 role ARN.
    member schema_conversion_application_attributes : AWS::DatabaseMigrationService::SCApplicationAttributes, "SchemaConversionApplicationAttributes"

    define_shape_methods
  end

  class CreateMigrationProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The migration project that was created.
    member migration_project : AWS::DatabaseMigrationService::MigrationProject, "MigrationProject"

    define_shape_methods
  end

  class CreateReplicationConfigMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier that you want to use to create a
    # `ReplicationConfigArn` that is returned as part of the output from
    # this action. You can then pass this output `ReplicationConfigArn` as
    # the value of the `ReplicationConfigArn` option for other actions to
    # identify both DMS Serverless replications and replication
    # configurations that you want those actions to operate on. For some
    # actions, you can also use either this unique identifier or a
    # corresponding ARN in action filters to identify the specific
    # replication and replication configuration to operate on.
    member replication_config_identifier : ::String, "ReplicationConfigIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the source endpoint for this DMS
    # Serverless replication configuration.
    member source_endpoint_arn : ::String, "SourceEndpointArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the target endpoint for this DMS
    # serverless replication configuration.
    member target_endpoint_arn : ::String, "TargetEndpointArn", required: true

    # **Required.**
    # Configuration parameters for provisioning an DMS Serverless
    # replication.
    member compute_config : AWS::DatabaseMigrationService::ComputeConfig, "ComputeConfig", required: true

    # **Required.**
    # The type of DMS Serverless replication to provision using this
    # replication configuration.
    #
    # Possible values:
    #
    # - `"full-load"`
    # - `"cdc"`
    # - `"full-load-and-cdc"`
    member replication_type : (AWS::DatabaseMigrationService::MigrationTypeValue | ::String), "ReplicationType", converter: AWS::DatabaseMigrationService::Converters::MigrationTypeValue, required: true

    # **Required.**
    # JSON table mappings for DMS Serverless replications that are
    # provisioned using this replication configuration. For more
    # information, see [Specifying table selection and transformations rules
    # using
    # JSON](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.CustomizingTasks.TableMapping.SelectionTransformation.html).
    member table_mappings : ::String, "TableMappings", required: true

    # Optional JSON settings for DMS Serverless replications that are
    # provisioned using this replication configuration. For example, see
    # [Change processing tuning
    # settings](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.CustomizingTasks.TaskSettings.ChangeProcessingTuning.html).
    member replication_settings : ::String, "ReplicationSettings"

    # Optional JSON settings for specifying supplemental data. For more
    # information, see [Specifying supplemental data for task
    # settings](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.TaskData.html).
    member supplemental_settings : ::String, "SupplementalSettings"

    # Optional unique value or name that you set for a given resource that
    # can be used to construct an Amazon Resource Name (ARN) for that
    # resource. For more information, see [Fine-grained access control using
    # resource names and
    # tags](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#CHAP_Security.FineGrainedAccess).
    member resource_identifier : ::String, "ResourceIdentifier"

    # One or more optional tags associated with resources used by the DMS
    # Serverless replication. For more information, see [Tagging resources
    # in Database Migration
    # Service](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tagging.html).
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags"

    define_shape_methods
  end

  class CreateReplicationConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration parameters returned from the DMS Serverless replication
    # after it is created.
    member replication_config : AWS::DatabaseMigrationService::ReplicationConfig, "ReplicationConfig"

    define_shape_methods
  end

  class CreateReplicationInstanceMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The replication instance identifier. This parameter is stored as a
    # lowercase string.
    #
    # Constraints:
    #
    # - Must contain 1-63 alphanumeric characters or hyphens.
    # - First character must be a letter.
    # - Can't end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `myrepinstance`
    member replication_instance_identifier : ::String, "ReplicationInstanceIdentifier", required: true

    # The amount of storage (in gigabytes) to be initially allocated for the
    # replication instance.
    member allocated_storage : ::Int32, "AllocatedStorage"

    # **Required.**
    # The compute and memory capacity of the replication instance as defined
    # for the specified replication instance class. For example to specify
    # the instance class dms.c4.large, set this parameter to
    # `"dms.c4.large"`.
    #
    # For more information on the settings and capacities for the available
    # replication instance classes, see [Choosing the right DMS replication
    # instance](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_ReplicationInstance.Types.html
    # ); and, [Selecting the best size for a replication
    # instance](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_BestPractices.SizingReplicationInstance.html).
    member replication_instance_class : ::String, "ReplicationInstanceClass", required: true

    # Specifies the VPC security group to be used with the replication
    # instance. The VPC security group must work with the VPC containing the
    # replication instance.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds"

    # The Availability Zone where the replication instance will be created.
    # The default value is a random, system-chosen Availability Zone in the
    # endpoint's Amazon Web Services Region, for example: `us-east-1d`.
    member availability_zone : ::String, "AvailabilityZone"

    # A subnet group to associate with the replication instance.
    member replication_subnet_group_identifier : ::String, "ReplicationSubnetGroupIdentifier"

    # The weekly time range during which system maintenance can occur, in
    # Universal Coordinated Time (UTC).
    #
    # Format: `ddd:hh24:mi-ddd:hh24:mi`
    #
    # Default: A 30-minute window selected at random from an 8-hour block of
    # time per Amazon Web Services Region, occurring on a random day of the
    # week.
    #
    # Valid Days: Mon, Tue, Wed, Thu, Fri, Sat, Sun
    #
    # Constraints: Minimum 30-minute window.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow"

    # Specifies whether the replication instance is a Multi-AZ deployment.
    # You can't set the `AvailabilityZone` parameter if the Multi-AZ
    # parameter is set to `true`.
    member multi_az : ::Bool, "MultiAZ"

    # The engine version number of the replication instance.
    #
    # If an engine version number is not specified when a replication
    # instance is created, the default is the latest engine version
    # available.
    member engine_version : ::String, "EngineVersion"

    # A value that indicates whether minor engine upgrades are applied
    # automatically to the replication instance during the maintenance
    # window. This parameter defaults to `true`.
    #
    # Default: `true`
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade"

    # One or more tags to be assigned to the replication instance.
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags"

    # An KMS key identifier that is used to encrypt the data on the
    # replication instance.
    #
    # If you don't specify a value for the `KmsKeyId` parameter, then DMS
    # uses your default encryption key.
    #
    # KMS creates the default encryption key for your Amazon Web Services
    # account. Your Amazon Web Services account has a different default
    # encryption key for each Amazon Web Services Region.
    member kms_key_id : ::String, "KmsKeyId"

    # Specifies the accessibility options for the replication instance. A
    # value of `true` represents an instance with a public IP address. A
    # value of `false` represents an instance with a private IP address. The
    # default value is `true`.
    member publicly_accessible : ::Bool, "PubliclyAccessible"

    # A list of custom DNS name servers supported for the replication
    # instance to access your on-premise source or target database. This
    # list overrides the default name servers supported by the replication
    # instance. You can specify a comma-separated list of internet addresses
    # for up to four on-premise DNS name servers. For example:
    # `"1.1.1.1,2.2.2.2,3.3.3.3,4.4.4.4"`
    member dns_name_servers : ::String, "DnsNameServers"

    # A friendly name for the resource identifier at the end of the
    # `EndpointArn` response parameter that is returned in the created
    # `Endpoint` object. The value for this parameter can have up to 31
    # characters. It can contain only ASCII letters, digits, and hyphen
    # ('-'). Also, it can't end with a hyphen or contain two consecutive
    # hyphens, and can only begin with a letter, such as `Example-App-ARN1`.
    # For example, this value might result in the `EndpointArn` value
    # `arn:aws:dms:eu-west-1:012345678901:rep:Example-App-ARN1`. If you
    # don't specify a `ResourceIdentifier` value, DMS generates a default
    # identifier value for the end of `EndpointArn`.
    member resource_identifier : ::String, "ResourceIdentifier"

    # The type of IP address protocol used by a replication instance, such
    # as IPv4 only or Dual-stack that supports both IPv4 and IPv6
    # addressing. IPv6 only is not yet supported.
    member network_type : ::String, "NetworkType"

    # Specifies the settings required for kerberos authentication when
    # creating the replication instance.
    member kerberos_authentication_settings : AWS::DatabaseMigrationService::KerberosAuthenticationSettings, "KerberosAuthenticationSettings"

    define_shape_methods
  end

  class CreateReplicationInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication instance that was created.
    member replication_instance : AWS::DatabaseMigrationService::ReplicationInstance, "ReplicationInstance"

    define_shape_methods
  end

  class CreateReplicationSubnetGroupMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the replication subnet group. This value is stored as a
    # lowercase string.
    #
    # Constraints: Must contain no more than 255 alphanumeric characters,
    # periods, underscores, or hyphens. Must not be "default".
    #
    # Example: `mySubnetgroup`
    member replication_subnet_group_identifier : ::String, "ReplicationSubnetGroupIdentifier", required: true

    # **Required.**
    # The description for the subnet group.
    #
    # Constraints: This parameter Must not contain non-printable control
    # characters.
    member replication_subnet_group_description : ::String, "ReplicationSubnetGroupDescription", required: true

    # **Required.**
    # Two or more subnet IDs to be assigned to the subnet group.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # One or more tags to be assigned to the subnet group.
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags"

    define_shape_methods
  end

  class CreateReplicationSubnetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication subnet group that was created.
    member replication_subnet_group : AWS::DatabaseMigrationService::ReplicationSubnetGroup, "ReplicationSubnetGroup"

    define_shape_methods
  end

  class CreateReplicationTaskMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An identifier for the replication task.
    #
    # Constraints:
    #
    # - Must contain 1-255 alphanumeric characters or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    member replication_task_identifier : ::String, "ReplicationTaskIdentifier", required: true

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies the source
    # endpoint.
    member source_endpoint_arn : ::String, "SourceEndpointArn", required: true

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies the target
    # endpoint.
    member target_endpoint_arn : ::String, "TargetEndpointArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of a replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn", required: true

    # **Required.**
    # The migration type. Valid values: `full-load` | `cdc` |
    # `full-load-and-cdc`
    member migration_type : (AWS::DatabaseMigrationService::MigrationTypeValue | ::String), "MigrationType", converter: AWS::DatabaseMigrationService::Converters::MigrationTypeValue, required: true

    # **Required.**
    # The table mappings for the task, in JSON format. For more information,
    # see [Using Table Mapping to Specify Task
    # Settings](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.CustomizingTasks.TableMapping.html)
    # in the *Database Migration Service User Guide.*
    member table_mappings : ::String, "TableMappings", required: true

    # Overall settings for the task, in JSON format. For more information,
    # see [Specifying Task Settings for Database Migration Service
    # Tasks](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.CustomizingTasks.TaskSettings.html)
    # in the *Database Migration Service User Guide.*
    member replication_task_settings : ::String, "ReplicationTaskSettings"

    # Indicates the start time for a change data capture (CDC) operation.
    # Use either CdcStartTime or CdcStartPosition to specify when you want a
    # CDC operation to start. Specifying both values results in an error.
    #
    # Timestamp Example: --cdc-start-time “2018-03-08T12:12:12”
    member cdc_start_time : ::Time, "CdcStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates when you want a change data capture (CDC) operation to
    # start. Use either CdcStartPosition or CdcStartTime to specify when you
    # want a CDC operation to start. Specifying both values results in an
    # error.
    #
    # The value can be in date, checkpoint, or LSN/SCN format.
    #
    # Date Example: --cdc-start-position “2018-03-08T12:12:12”
    #
    # Checkpoint Example: --cdc-start-position
    # "checkpoint:V1#27#mysql-bin-changelog.157832:1975:-1:2002:677883278264080:mysql-bin-changelog.157832:1876#0#0#*#0#93"
    #
    # LSN Example: --cdc-start-position “mysql-bin-changelog.000024:373”
    #
    # **Note:**
    #
    # When you use this task setting with a source PostgreSQL database, a
    # logical replication slot should already be created and associated with
    # the source endpoint. You can verify this by setting the `slotName`
    # extra connection attribute to the name of this logical replication
    # slot. For more information, see [Extra Connection Attributes When
    # Using PostgreSQL as a Source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.PostgreSQL.html#CHAP_Source.PostgreSQL.ConnectionAttrib).
    member cdc_start_position : ::String, "CdcStartPosition"

    # Indicates when you want a change data capture (CDC) operation to stop.
    # The value can be either server time or commit time.
    #
    # Server time example: --cdc-stop-position
    # “server_time:2018-02-09T12:12:12”
    #
    # Commit time example: --cdc-stop-position
    # “commit_time:2018-02-09T12:12:12“
    member cdc_stop_position : ::String, "CdcStopPosition"

    # One or more tags to be assigned to the replication task.
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags"

    # Supplemental information that the task requires to migrate the data
    # for certain source and target endpoints. For more information, see
    # [Specifying Supplemental Data for Task
    # Settings](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.TaskData.html)
    # in the *Database Migration Service User Guide.*
    member task_data : ::String, "TaskData"

    # A friendly name for the resource identifier at the end of the
    # `EndpointArn` response parameter that is returned in the created
    # `Endpoint` object. The value for this parameter can have up to 31
    # characters. It can contain only ASCII letters, digits, and hyphen
    # ('-'). Also, it can't end with a hyphen or contain two consecutive
    # hyphens, and can only begin with a letter, such as `Example-App-ARN1`.
    # For example, this value might result in the `EndpointArn` value
    # `arn:aws:dms:eu-west-1:012345678901:rep:Example-App-ARN1`. If you
    # don't specify a `ResourceIdentifier` value, DMS generates a default
    # identifier value for the end of `EndpointArn`.
    member resource_identifier : ::String, "ResourceIdentifier"

    define_shape_methods
  end

  class CreateReplicationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication task that was created.
    member replication_task : AWS::DatabaseMigrationService::ReplicationTask, "ReplicationTask"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::DataFormatValue, DataFormatValue,
    {Csv, "csv", ""},
    {Parquet, "parquet", ""},
  )

  # This object provides information about a DMS data migration.
  class DataMigration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user-friendly name for the data migration.
    member data_migration_name : ::String, "DataMigrationName"

    # The Amazon Resource Name (ARN) that identifies this replication.
    member data_migration_arn : ::String, "DataMigrationArn"

    # The UTC time when DMS created the data migration.
    member data_migration_create_time : ::Time, "DataMigrationCreateTime", converter: AWS::JSON::DateTimeStringConverter

    # The UTC time when DMS started the data migration.
    member data_migration_start_time : ::Time, "DataMigrationStartTime", converter: AWS::JSON::DateTimeStringConverter

    # The UTC time when data migration ended.
    member data_migration_end_time : ::Time, "DataMigrationEndTime", converter: AWS::JSON::DateTimeStringConverter

    # The IAM role that the data migration uses to access Amazon Web
    # Services resources.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # The Amazon Resource Name (ARN) of the data migration's associated
    # migration project.
    member migration_project_arn : ::String, "MigrationProjectArn"

    # Specifies whether the data migration is full-load only, change data
    # capture (CDC) only, or full-load and CDC.
    member data_migration_type : (AWS::DatabaseMigrationService::MigrationTypeValue | ::String), "DataMigrationType", converter: AWS::DatabaseMigrationService::Converters::MigrationTypeValue

    # Specifies CloudWatch settings and selection rules for the data
    # migration.
    member data_migration_settings : AWS::DatabaseMigrationService::DataMigrationSettings, "DataMigrationSettings"

    # Specifies information about the data migration's source data provider.
    member source_data_settings : ::Array(AWS::DatabaseMigrationService::SourceDataSetting), "SourceDataSettings"

    # Specifies information about the data migration's target data provider.
    member target_data_settings : ::Array(AWS::DatabaseMigrationService::TargetDataSetting), "TargetDataSettings"

    # Provides information about the data migration's run, including start
    # and stop time, latency, and data migration progress.
    member data_migration_statistics : AWS::DatabaseMigrationService::DataMigrationStatistics, "DataMigrationStatistics"

    # The current status of the data migration.
    member data_migration_status : ::String, "DataMigrationStatus"

    # The IP addresses of the endpoints for the data migration.
    member public_ip_addresses : ::Array(::String), "PublicIpAddresses"

    # The CIDR blocks of the endpoints for the data migration.
    member data_migration_cidr_blocks : ::Array(::String), "DataMigrationCidrBlocks"

    # Information about the data migration's most recent error or failure.
    member last_failure_message : ::String, "LastFailureMessage"

    # The reason the data migration last stopped.
    member stop_reason : ::String, "StopReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_migration_name="
      @data_migration_name.inspect(io)
      io << ", data_migration_arn="
      @data_migration_arn.inspect(io)
      io << ", data_migration_create_time="
      @data_migration_create_time.inspect(io)
      io << ", data_migration_start_time="
      @data_migration_start_time.inspect(io)
      io << ", data_migration_end_time="
      @data_migration_end_time.inspect(io)
      io << ", service_access_role_arn="
      @service_access_role_arn.inspect(io)
      io << ", migration_project_arn="
      @migration_project_arn.inspect(io)
      io << ", data_migration_type="
      @data_migration_type.inspect(io)
      io << ", data_migration_settings="
      io << "[REDACTED]"
      io << ", source_data_settings="
      @source_data_settings.inspect(io)
      io << ", target_data_settings="
      @target_data_settings.inspect(io)
      io << ", data_migration_statistics="
      @data_migration_statistics.inspect(io)
      io << ", data_migration_status="
      @data_migration_status.inspect(io)
      io << ", public_ip_addresses="
      io << "[REDACTED]"
      io << ", data_migration_cidr_blocks="
      @data_migration_cidr_blocks.inspect(io)
      io << ", last_failure_message="
      @last_failure_message.inspect(io)
      io << ", stop_reason="
      @stop_reason.inspect(io)
      io << ">"
    end
  end

  # Options for configuring a data migration, including whether to enable
  # CloudWatch logs, and the selection rules to use to include or exclude
  # database objects from the migration.
  class DataMigrationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of parallel jobs that trigger parallel threads to unload
    # the tables from the source, and then load them to the target.
    member number_of_jobs : ::Int32, "NumberOfJobs"

    # Whether to enable CloudWatch logging for the data migration.
    member cloudwatch_logs_enabled : ::Bool, "CloudwatchLogsEnabled"

    # A JSON-formatted string that defines what objects to include and
    # exclude from the migration.
    member selection_rules : ::String, "SelectionRules"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " number_of_jobs="
      @number_of_jobs.inspect(io)
      io << ", cloudwatch_logs_enabled="
      @cloudwatch_logs_enabled.inspect(io)
      io << ", selection_rules="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about the data migration run, including start and stop time,
  # latency, and migration progress.
  class DataMigrationStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of tables loaded in the current data migration run.
    member tables_loaded : ::Int32, "TablesLoaded", default: 0

    # The elapsed duration of the data migration run.
    member elapsed_time_millis : ::Int64, "ElapsedTimeMillis", default: 0_i64

    # The data migration's table loading progress.
    member tables_loading : ::Int32, "TablesLoading", default: 0

    # The data migration's progress in the full-load migration phase.
    member full_load_percentage : ::Int32, "FullLoadPercentage", default: 0

    # The current latency of the change data capture (CDC) operation.
    member cdc_latency : ::Int32, "CDCLatency", default: 0

    # The number of tables that are waiting for processing.
    member tables_queued : ::Int32, "TablesQueued", default: 0

    # The number of tables that DMS failed to process.
    member tables_errored : ::Int32, "TablesErrored", default: 0

    # The time when the migration started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter

    # The time when the migration stopped or failed.
    member stop_time : ::Time, "StopTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Provides information that defines a data provider.
  class DataProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the data provider.
    member data_provider_name : ::String, "DataProviderName"

    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # data provider.
    member data_provider_arn : ::String, "DataProviderArn"

    # The time the data provider was created.
    member data_provider_creation_time : ::Time, "DataProviderCreationTime", converter: AWS::JSON::DateTimeStringConverter

    # A description of the data provider. Descriptions can have up to 31
    # characters. A description can contain only ASCII letters, digits, and
    # hyphens ('-'). Also, it can't end with a hyphen or contain two
    # consecutive hyphens, and can only begin with a letter.
    member description : ::String, "Description"

    # The type of database engine for the data provider.
    #
    # Valid values: `aurora`, `aurora-postgresql`, `db2`, `db2-zos`,
    # `docdb`, `mariadb`, `mongodb`, `mysql`, `oracle`, `postgres`,
    # `redshift`, `sqlserver`, and `sybase`. A value of `aurora` represents
    # Amazon Aurora MySQL-Compatible Edition.
    member engine : ::String, "Engine"

    # Indicates whether the data provider is virtual.
    member virtual : ::Bool, "Virtual"

    # The settings in JSON format for a data provider.
    member settings : AWS::DatabaseMigrationService::DataProviderSettings::Type, "Settings", converter: AWS::DatabaseMigrationService::DataProviderSettings

    define_shape_methods
  end

  # Information about a data provider.
  class DataProviderDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Web Services Secrets Manager Secret used
    # to store access credentials for the data provider.
    member secrets_manager_secret_id : ::String, "SecretsManagerSecretId"

    # The ARN of the role used to access Amazon Web Services Secrets
    # Manager.
    member secrets_manager_access_role_arn : ::String, "SecretsManagerAccessRoleArn"

    # The user-friendly name of the data provider.
    member data_provider_name : ::String, "DataProviderName"

    # The Amazon Resource Name (ARN) of the data provider.
    member data_provider_arn : ::String, "DataProviderArn"

    define_shape_methods
  end

  # Information about a data provider.
  class DataProviderDescriptorDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the data provider.
    member data_provider_identifier : ::String, "DataProviderIdentifier", required: true

    # The identifier of the Amazon Web Services Secrets Manager Secret used
    # to store access credentials for the data provider.
    member secrets_manager_secret_id : ::String, "SecretsManagerSecretId"

    # The ARN of the role used to access Amazon Web Services Secrets
    # Manager.
    member secrets_manager_access_role_arn : ::String, "SecretsManagerAccessRoleArn"

    define_shape_methods
  end

  # Provides information that defines a data provider.
  module DataProviderSettings
    module Readers
      define_variant_readers(
        {as_redshift_settings, Variants::RedshiftSettings, AWS::DatabaseMigrationService::RedshiftDataProviderSettings},
        {as_postgre_sql_settings, Variants::PostgreSqlSettings, AWS::DatabaseMigrationService::PostgreSqlDataProviderSettings},
        {as_my_sql_settings, Variants::MySqlSettings, AWS::DatabaseMigrationService::MySqlDataProviderSettings},
        {as_oracle_settings, Variants::OracleSettings, AWS::DatabaseMigrationService::OracleDataProviderSettings},
        {as_sybase_ase_settings, Variants::SybaseAseSettings, AWS::DatabaseMigrationService::SybaseAseDataProviderSettings},
        {as_microsoft_sql_server_settings, Variants::MicrosoftSqlServerSettings, AWS::DatabaseMigrationService::MicrosoftSqlServerDataProviderSettings},
        {as_doc_db_settings, Variants::DocDbSettings, AWS::DatabaseMigrationService::DocDbDataProviderSettings},
        {as_maria_db_settings, Variants::MariaDbSettings, AWS::DatabaseMigrationService::MariaDbDataProviderSettings},
        {as_ibm_db2_luw_settings, Variants::IbmDb2LuwSettings, AWS::DatabaseMigrationService::IbmDb2LuwDataProviderSettings},
        {as_ibm_db2z_os_settings, Variants::IbmDb2zOsSettings, AWS::DatabaseMigrationService::IbmDb2zOsDataProviderSettings},
        {as_mongo_db_settings, Variants::MongoDbSettings, AWS::DatabaseMigrationService::MongoDbDataProviderSettings},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class RedshiftSettings
        getter value : AWS::DatabaseMigrationService::RedshiftDataProviderSettings

        def initialize(@value : AWS::DatabaseMigrationService::RedshiftDataProviderSettings)
        end

        include Readers
        override_variant_reader(as_redshift_settings, AWS::DatabaseMigrationService::RedshiftDataProviderSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::RedshiftDataProviderSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class PostgreSqlSettings
        getter value : AWS::DatabaseMigrationService::PostgreSqlDataProviderSettings

        def initialize(@value : AWS::DatabaseMigrationService::PostgreSqlDataProviderSettings)
        end

        include Readers
        override_variant_reader(as_postgre_sql_settings, AWS::DatabaseMigrationService::PostgreSqlDataProviderSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::PostgreSqlDataProviderSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class MySqlSettings
        getter value : AWS::DatabaseMigrationService::MySqlDataProviderSettings

        def initialize(@value : AWS::DatabaseMigrationService::MySqlDataProviderSettings)
        end

        include Readers
        override_variant_reader(as_my_sql_settings, AWS::DatabaseMigrationService::MySqlDataProviderSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::MySqlDataProviderSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class OracleSettings
        getter value : AWS::DatabaseMigrationService::OracleDataProviderSettings

        def initialize(@value : AWS::DatabaseMigrationService::OracleDataProviderSettings)
        end

        include Readers
        override_variant_reader(as_oracle_settings, AWS::DatabaseMigrationService::OracleDataProviderSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::OracleDataProviderSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class SybaseAseSettings
        getter value : AWS::DatabaseMigrationService::SybaseAseDataProviderSettings

        def initialize(@value : AWS::DatabaseMigrationService::SybaseAseDataProviderSettings)
        end

        include Readers
        override_variant_reader(as_sybase_ase_settings, AWS::DatabaseMigrationService::SybaseAseDataProviderSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::SybaseAseDataProviderSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class MicrosoftSqlServerSettings
        getter value : AWS::DatabaseMigrationService::MicrosoftSqlServerDataProviderSettings

        def initialize(@value : AWS::DatabaseMigrationService::MicrosoftSqlServerDataProviderSettings)
        end

        include Readers
        override_variant_reader(as_microsoft_sql_server_settings, AWS::DatabaseMigrationService::MicrosoftSqlServerDataProviderSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::MicrosoftSqlServerDataProviderSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class DocDbSettings
        getter value : AWS::DatabaseMigrationService::DocDbDataProviderSettings

        def initialize(@value : AWS::DatabaseMigrationService::DocDbDataProviderSettings)
        end

        include Readers
        override_variant_reader(as_doc_db_settings, AWS::DatabaseMigrationService::DocDbDataProviderSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::DocDbDataProviderSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Provides information that defines a MariaDB data provider.
      class MariaDbSettings
        getter value : AWS::DatabaseMigrationService::MariaDbDataProviderSettings

        def initialize(@value : AWS::DatabaseMigrationService::MariaDbDataProviderSettings)
        end

        include Readers
        override_variant_reader(as_maria_db_settings, AWS::DatabaseMigrationService::MariaDbDataProviderSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::MariaDbDataProviderSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Provides information that defines an IBM DB2 LUW data provider.
      class IbmDb2LuwSettings
        getter value : AWS::DatabaseMigrationService::IbmDb2LuwDataProviderSettings

        def initialize(@value : AWS::DatabaseMigrationService::IbmDb2LuwDataProviderSettings)
        end

        include Readers
        override_variant_reader(as_ibm_db2_luw_settings, AWS::DatabaseMigrationService::IbmDb2LuwDataProviderSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::IbmDb2LuwDataProviderSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Provides information that defines an IBM DB2 for z/OS data provider.
      class IbmDb2zOsSettings
        getter value : AWS::DatabaseMigrationService::IbmDb2zOsDataProviderSettings

        def initialize(@value : AWS::DatabaseMigrationService::IbmDb2zOsDataProviderSettings)
        end

        include Readers
        override_variant_reader(as_ibm_db2z_os_settings, AWS::DatabaseMigrationService::IbmDb2zOsDataProviderSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::IbmDb2zOsDataProviderSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Provides information that defines a MongoDB data provider.
      class MongoDbSettings
        getter value : AWS::DatabaseMigrationService::MongoDbDataProviderSettings

        def initialize(@value : AWS::DatabaseMigrationService::MongoDbDataProviderSettings)
        end

        include Readers
        override_variant_reader(as_mongo_db_settings, AWS::DatabaseMigrationService::MongoDbDataProviderSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::MongoDbDataProviderSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RedshiftSettings | Variants::PostgreSqlSettings | Variants::MySqlSettings | Variants::OracleSettings | Variants::SybaseAseSettings | Variants::MicrosoftSqlServerSettings | Variants::DocDbSettings | Variants::MariaDbSettings | Variants::IbmDb2LuwSettings | Variants::IbmDb2zOsSettings | Variants::MongoDbSettings | Unknown

    define_variant_factories(
      {redshift_settings, RedshiftSettings, AWS::DatabaseMigrationService::RedshiftDataProviderSettings},
      {postgre_sql_settings, PostgreSqlSettings, AWS::DatabaseMigrationService::PostgreSqlDataProviderSettings},
      {my_sql_settings, MySqlSettings, AWS::DatabaseMigrationService::MySqlDataProviderSettings},
      {oracle_settings, OracleSettings, AWS::DatabaseMigrationService::OracleDataProviderSettings},
      {sybase_ase_settings, SybaseAseSettings, AWS::DatabaseMigrationService::SybaseAseDataProviderSettings},
      {microsoft_sql_server_settings, MicrosoftSqlServerSettings, AWS::DatabaseMigrationService::MicrosoftSqlServerDataProviderSettings},
      {doc_db_settings, DocDbSettings, AWS::DatabaseMigrationService::DocDbDataProviderSettings},
      {maria_db_settings, MariaDbSettings, AWS::DatabaseMigrationService::MariaDbDataProviderSettings},
      {ibm_db2_luw_settings, IbmDb2LuwSettings, AWS::DatabaseMigrationService::IbmDb2LuwDataProviderSettings},
      {ibm_db2z_os_settings, IbmDb2zOsSettings, AWS::DatabaseMigrationService::IbmDb2zOsDataProviderSettings},
      {mongo_db_settings, MongoDbSettings, AWS::DatabaseMigrationService::MongoDbDataProviderSettings},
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
                 when "RedshiftSettings"           then Variants::RedshiftSettings.new(pull)
                 when "PostgreSqlSettings"         then Variants::PostgreSqlSettings.new(pull)
                 when "MySqlSettings"              then Variants::MySqlSettings.new(pull)
                 when "OracleSettings"             then Variants::OracleSettings.new(pull)
                 when "SybaseAseSettings"          then Variants::SybaseAseSettings.new(pull)
                 when "MicrosoftSqlServerSettings" then Variants::MicrosoftSqlServerSettings.new(pull)
                 when "DocDbSettings"              then Variants::DocDbSettings.new(pull)
                 when "MariaDbSettings"            then Variants::MariaDbSettings.new(pull)
                 when "IbmDb2LuwSettings"          then Variants::IbmDb2LuwSettings.new(pull)
                 when "IbmDb2zOsSettings"          then Variants::IbmDb2zOsSettings.new(pull)
                 when "MongoDbSettings"            then Variants::MongoDbSettings.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DataProviderSettings",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DataProviderSettings",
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
              in Variants::RedshiftSettings           then "RedshiftSettings"
              in Variants::PostgreSqlSettings         then "PostgreSqlSettings"
              in Variants::MySqlSettings              then "MySqlSettings"
              in Variants::OracleSettings             then "OracleSettings"
              in Variants::SybaseAseSettings          then "SybaseAseSettings"
              in Variants::MicrosoftSqlServerSettings then "MicrosoftSqlServerSettings"
              in Variants::DocDbSettings              then "DocDbSettings"
              in Variants::MariaDbSettings            then "MariaDbSettings"
              in Variants::IbmDb2LuwSettings          then "IbmDb2LuwSettings"
              in Variants::IbmDb2zOsSettings          then "IbmDb2zOsSettings"
              in Variants::MongoDbSettings            then "MongoDbSettings"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DatabaseMigrationService::DataProviderSettings::Unknown"))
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
        pull.read_array { arr << ::AWS::DatabaseMigrationService::DataProviderSettings.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DatabaseMigrationService::DataProviderSettings.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DatabaseMigrationService::DataProviderSettings.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DatabaseMigrationService::DataProviderSettings.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes an inventory database instance for a Fleet Advisor collector.
  class DatabaseInstanceSoftwareDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The database engine of a database in a Fleet Advisor collector
    # inventory, for example `Microsoft SQL Server`.
    member engine : ::String, "Engine"

    # The database engine version of a database in a Fleet Advisor collector
    # inventory, for example `2019`.
    member engine_version : ::String, "EngineVersion"

    # The database engine edition of a database in a Fleet Advisor collector
    # inventory, for example `Express`.
    member engine_edition : ::String, "EngineEdition"

    # The service pack level of the database.
    member service_pack : ::String, "ServicePack"

    # The support level of the database, for example `Mainstream support`.
    member support_level : ::String, "SupportLevel"

    # The operating system architecture of the database.
    member os_architecture : ::Int32, "OsArchitecture"

    # Information about the database engine software, for example
    # `Mainstream support ends on November 14th, 2024`.
    member tooltip : ::String, "Tooltip"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::DatabaseMode, DatabaseMode,
    {Default, "default", ""},
    {Babelfish, "babelfish", ""},
  )

  # Describes a database in a Fleet Advisor collector inventory.
  class DatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a database in a Fleet Advisor collector inventory.
    member database_id : ::String, "DatabaseId"

    # The name of a database in a Fleet Advisor collector inventory.
    member database_name : ::String, "DatabaseName"

    # The IP address of a database in a Fleet Advisor collector inventory.
    member ip_address : ::String, "IpAddress"

    # The number of schemas in a Fleet Advisor collector inventory database.
    member number_of_schemas : ::Int64, "NumberOfSchemas"

    # The server name of a database in a Fleet Advisor collector inventory.
    member server : AWS::DatabaseMigrationService::ServerShortInfoResponse, "Server"

    # The software details of a database in a Fleet Advisor collector
    # inventory, such as database engine and version.
    member software_details : AWS::DatabaseMigrationService::DatabaseInstanceSoftwareDetailsResponse, "SoftwareDetails"

    # A list of collectors associated with the database.
    member collectors : ::Array(AWS::DatabaseMigrationService::CollectorShortInfoResponse), "Collectors"

    define_shape_methods
  end

  # Describes a database in a Fleet Advisor collector inventory.
  class DatabaseShortInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a database in a Fleet Advisor collector inventory.
    member database_id : ::String, "DatabaseId"

    # The name of a database in a Fleet Advisor collector inventory.
    member database_name : ::String, "DatabaseName"

    # The IP address of a database in a Fleet Advisor collector inventory.
    member database_ip_address : ::String, "DatabaseIpAddress"

    # The database engine of a database in a Fleet Advisor collector
    # inventory, for example `PostgreSQL`.
    member database_engine : ::String, "DatabaseEngine"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::DatePartitionDelimiterValue, DatePartitionDelimiterValue,
    {Slash, "SLASH", ""},
    {Underscore, "UNDERSCORE", ""},
    {Dash, "DASH", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::DatePartitionSequenceValue, DatePartitionSequenceValue,
    {Yyyymmdd, "YYYYMMDD", ""},
    {Yyyymmddhh, "YYYYMMDDHH", ""},
    {Yyyymm, "YYYYMM", ""},
    {Mmyyyydd, "MMYYYYDD", ""},
    {Ddmmyyyy, "DDMMYYYY", ""},
  )

  # Provides error information about a schema conversion operation.
  class DefaultErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message.
    member message : ::String, "Message"

    define_shape_methods
  end

  class DeleteCertificateMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the certificate.
    member certificate_arn : ::String, "CertificateArn", required: true

    define_shape_methods
  end

  class DeleteCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Secure Sockets Layer (SSL) certificate.
    member certificate : AWS::DatabaseMigrationService::Certificate, "Certificate"

    define_shape_methods
  end

  class DeleteCollectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reference ID of the Fleet Advisor collector to delete.
    member collector_referenced_id : ::String, "CollectorReferencedId", required: true

    define_shape_methods
  end

  class DeleteConnectionMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # endpoint.
    member endpoint_arn : ::String, "EndpointArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn", required: true

    define_shape_methods
  end

  class DeleteConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connection that is being deleted.
    member connection : AWS::DatabaseMigrationService::Connection, "Connection"

    define_shape_methods
  end

  class DeleteDataMigrationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier (name or ARN) of the data migration to delete.
    member data_migration_identifier : ::String, "DataMigrationIdentifier", required: true

    define_shape_methods
  end

  class DeleteDataMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deleted data migration.
    member data_migration : AWS::DatabaseMigrationService::DataMigration, "DataMigration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_migration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteDataProviderMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the data provider to delete.
    member data_provider_identifier : ::String, "DataProviderIdentifier", required: true

    define_shape_methods
  end

  class DeleteDataProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data provider that was deleted.
    member data_provider : AWS::DatabaseMigrationService::DataProvider, "DataProvider"

    define_shape_methods
  end

  class DeleteEndpointMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # endpoint.
    member endpoint_arn : ::String, "EndpointArn", required: true

    define_shape_methods
  end

  class DeleteEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint that was deleted.
    member endpoint : AWS::DatabaseMigrationService::Endpoint, "Endpoint"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteEventSubscriptionMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DMS event notification subscription to be deleted.
    member subscription_name : ::String, "SubscriptionName", required: true

    define_shape_methods
  end

  class DeleteEventSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event subscription that was deleted.
    member event_subscription : AWS::DatabaseMigrationService::EventSubscription, "EventSubscription"

    define_shape_methods
  end

  class DeleteFleetAdvisorDatabasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the Fleet Advisor collector databases to delete.
    member database_ids : ::Array(::String), "DatabaseIds", required: true

    define_shape_methods
  end

  class DeleteFleetAdvisorDatabasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of the databases that the operation deleted.
    member database_ids : ::Array(::String), "DatabaseIds"

    define_shape_methods
  end

  class DeleteInstanceProfileMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the instance profile to delete.
    member instance_profile_identifier : ::String, "InstanceProfileIdentifier", required: true

    define_shape_methods
  end

  class DeleteInstanceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The instance profile that was deleted.
    member instance_profile : AWS::DatabaseMigrationService::InstanceProfile, "InstanceProfile"

    define_shape_methods
  end

  class DeleteMigrationProjectMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the migration project to
    # delete.
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    define_shape_methods
  end

  class DeleteMigrationProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The migration project that was deleted.
    member migration_project : AWS::DatabaseMigrationService::MigrationProject, "MigrationProject"

    define_shape_methods
  end

  class DeleteReplicationConfigMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The replication config to delete.
    member replication_config_arn : ::String, "ReplicationConfigArn", required: true

    define_shape_methods
  end

  class DeleteReplicationConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration parameters returned for the DMS Serverless replication
    # after it is deleted.
    member replication_config : AWS::DatabaseMigrationService::ReplicationConfig, "ReplicationConfig"

    define_shape_methods
  end

  class DeleteReplicationInstanceMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication instance to be
    # deleted.
    member replication_instance_arn : ::String, "ReplicationInstanceArn", required: true

    define_shape_methods
  end

  class DeleteReplicationInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication instance that was deleted.
    member replication_instance : AWS::DatabaseMigrationService::ReplicationInstance, "ReplicationInstance"

    define_shape_methods
  end

  class DeleteReplicationSubnetGroupMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The subnet group name of the replication instance.
    member replication_subnet_group_identifier : ::String, "ReplicationSubnetGroupIdentifier", required: true

    define_shape_methods
  end

  class DeleteReplicationSubnetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteReplicationTaskAssessmentRunMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the premigration assessment run to be
    # deleted.
    member replication_task_assessment_run_arn : ::String, "ReplicationTaskAssessmentRunArn", required: true

    define_shape_methods
  end

  class DeleteReplicationTaskAssessmentRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ReplicationTaskAssessmentRun` object for the deleted assessment
    # run.
    member replication_task_assessment_run : AWS::DatabaseMigrationService::ReplicationTaskAssessmentRun, "ReplicationTaskAssessmentRun"

    define_shape_methods
  end

  class DeleteReplicationTaskMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication task to be deleted.
    member replication_task_arn : ::String, "ReplicationTaskArn", required: true

    define_shape_methods
  end

  class DeleteReplicationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deleted replication task.
    member replication_task : AWS::DatabaseMigrationService::ReplicationTask, "ReplicationTask"

    define_shape_methods
  end

  class DescribeAccountAttributesMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeAccountAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Account quota information.
    member account_quotas : ::Array(AWS::DatabaseMigrationService::AccountQuota), "AccountQuotas"

    # A unique DMS identifier for an account in a particular Amazon Web
    # Services Region. The value of this identifier has the following
    # format: `c99999999999`. DMS uses this identifier to name artifacts.
    # For example, DMS uses this identifier to name the default Amazon S3
    # bucket for storing task assessment reports in a given Amazon Web
    # Services Region. The format of this S3 bucket name is the following:
    # `dms-AccountNumber-UniqueAccountIdentifier.` Here is an example name
    # for this default S3 bucket: `dms-111122223333-c44445555666`.
    #
    # **Note:**
    #
    # DMS supports the `UniqueAccountIdentifier` parameter in versions 3.1.4
    # and later.
    member unique_account_identifier : ::String, "UniqueAccountIdentifier"

    define_shape_methods
  end

  class DescribeApplicableIndividualAssessmentsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of a migration task on which you want to
    # base the default list of individual assessments.
    member replication_task_arn : ::String, "ReplicationTaskArn"

    # ARN of a replication instance on which you want to base the default
    # list of individual assessments.
    member replication_instance_arn : ::String, "ReplicationInstanceArn"

    # Amazon Resource Name (ARN) of a serverless replication on which you
    # want to base the default list of individual assessments.
    member replication_config_arn : ::String, "ReplicationConfigArn"

    # Name of a database engine that the specified replication instance
    # supports as a source.
    member source_engine_name : ::String, "SourceEngineName"

    # Name of a database engine that the specified replication instance
    # supports as a target.
    member target_engine_name : ::String, "TargetEngineName"

    # Name of the migration type that each provided individual assessment
    # must support.
    member migration_type : (AWS::DatabaseMigrationService::MigrationTypeValue | ::String), "MigrationType", converter: AWS::DatabaseMigrationService::Converters::MigrationTypeValue

    # Maximum number of records to include in the response. If more records
    # exist than the specified `MaxRecords` value, a pagination token called
    # a marker is included in the response so that the remaining results can
    # be retrieved.
    member max_records : ::Int32, "MaxRecords"

    # Optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeApplicableIndividualAssessmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of names for the individual assessments supported by the
    # premigration assessment run that you start based on the specified
    # request parameters. For more information on the available individual
    # assessments, including compatibility with different migration task
    # configurations, see [Working with premigration assessment
    # runs](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.AssessmentReport.html)
    # in the *Database Migration Service User Guide.*
    member individual_assessment_names : ::Array(::String), "IndividualAssessmentNames"

    # Pagination token returned for you to pass to a subsequent request. If
    # you pass this token as the `Marker` value in a subsequent request, the
    # response includes only records beyond the marker, up to the value
    # specified in the request by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeCertificatesMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to the certificates described in the form of key-value
    # pairs. Valid values are `certificate-arn` and `certificate-id`.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 10
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeCertificatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token.
    member marker : ::String, "Marker"

    # The Secure Sockets Layer (SSL) certificates associated with the
    # replication instance.
    member certificates : ::Array(AWS::DatabaseMigrationService::Certificate), "Certificates"

    define_shape_methods
  end

  class DescribeConnectionsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The filters applied to the connection.
    #
    # Valid filter names: endpoint-arn | replication-instance-arn
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # A description of the connections.
    member connections : ::Array(AWS::DatabaseMigrationService::Connection), "Connections"

    define_shape_methods
  end

  class DescribeConversionConfigurationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) for the schema conversion
    # project to describe.
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    define_shape_methods
  end

  class DescribeConversionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name or Amazon Resource Name (ARN) for the schema conversion
    # project.
    member migration_project_identifier : ::String, "MigrationProjectIdentifier"

    # A JSON string that contains the schema conversion settings for the
    # migration project. For the format and available settings, see
    # [Specifying schema conversion settings for migration
    # projects](https://docs.aws.amazon.com/dms/latest/userguide/schema-conversion-settings.html).
    member conversion_configuration : ::String, "ConversionConfiguration"

    define_shape_methods
  end

  class DescribeDataMigrationsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to the data migrations.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # An option to set to avoid returning information about settings. Use
    # this to reduce overhead when setting information is too large. To use
    # this option, choose `true`; otherwise, choose `false` (the default).
    member without_settings : ::Bool, "WithoutSettings"

    # An option to set to avoid returning information about statistics. Use
    # this to reduce overhead when statistics information is too large. To
    # use this option, choose `true`; otherwise, choose `false` (the
    # default).
    member without_statistics : ::Bool, "WithoutStatistics"

    define_shape_methods
  end

  class DescribeDataMigrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns information about the data migrations used in the project.
    member data_migrations : ::Array(AWS::DatabaseMigrationService::DataMigration), "DataMigrations"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_migrations="
      io << "[REDACTED]"
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class DescribeDataProvidersMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The filters to apply to the data providers.
    #
    # The following filter names are supported:
    #
    # - `data-provider-identifier` – The data provider name or ARN.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, DMS includes a
    # pagination token in the response so that you can retrieve the
    # remaining results.
    member max_records : ::Int32, "MaxRecords"

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeDataProvidersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # A description of data providers.
    member data_providers : ::Array(AWS::DatabaseMigrationService::DataProvider), "DataProviders"

    define_shape_methods
  end

  class DescribeEndpointSettingsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The database engine used for your source or target endpoint.
    member engine_name : ::String, "EngineName", required: true

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeEndpointSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # Descriptions of the endpoint settings available for your source or
    # target database engine.
    member endpoint_settings : ::Array(AWS::DatabaseMigrationService::EndpointSetting), "EndpointSettings"

    define_shape_methods
  end

  class DescribeEndpointTypesMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to the endpoint types.
    #
    # Valid filter names: engine-name | endpoint-type
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeEndpointTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # The types of endpoints that are supported.
    member supported_endpoint_types : ::Array(AWS::DatabaseMigrationService::SupportedEndpointType), "SupportedEndpointTypes"

    define_shape_methods
  end

  class DescribeEndpointsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to the endpoints.
    #
    # Valid filter names: endpoint-arn | endpoint-type | endpoint-id |
    # engine-name
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # Endpoint description.
    member endpoints : ::Array(AWS::DatabaseMigrationService::Endpoint), "Endpoints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " marker="
      @marker.inspect(io)
      io << ", endpoints="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeEngineVersionsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeEngineVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returned `EngineVersion` objects that describe the replication
    # instance engine versions used in the project.
    member engine_versions : ::Array(AWS::DatabaseMigrationService::EngineVersion), "EngineVersions"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeEventCategoriesMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of DMS resource that generates events.
    #
    # Valid values: replication-instance | replication-task
    member source_type : ::String, "SourceType"

    # Filters applied to the event categories.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    define_shape_methods
  end

  class DescribeEventCategoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of event categories.
    member event_category_group_list : ::Array(AWS::DatabaseMigrationService::EventCategoryGroup), "EventCategoryGroupList"

    define_shape_methods
  end

  class DescribeEventSubscriptionsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the DMS event subscription to be described.
    member subscription_name : ::String, "SubscriptionName"

    # Filters applied to event subscriptions.
    #
    # Valid filter names: `event-subscription-arn` | `event-subscription-id`
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeEventSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # A list of event subscriptions.
    member event_subscriptions_list : ::Array(AWS::DatabaseMigrationService::EventSubscription), "EventSubscriptionsList"

    define_shape_methods
  end

  class DescribeEventsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of an event source.
    member source_identifier : ::String, "SourceIdentifier"

    # The type of DMS resource that generates events.
    #
    # Valid values: replication-instance | replication-task
    member source_type : (AWS::DatabaseMigrationService::SourceType | ::String), "SourceType", converter: AWS::DatabaseMigrationService::Converters::SourceType

    # The start time for the events to be listed.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time for the events to be listed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The duration of the events to be listed.
    member duration : ::Int32, "Duration"

    # A list of event categories for the source type that you've chosen.
    member event_categories : ::Array(::String), "EventCategories"

    # Filters applied to events. The only valid filter is
    # `replication-instance-id`.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # The events described.
    member events : ::Array(AWS::DatabaseMigrationService::Event), "Events"

    define_shape_methods
  end

  class DescribeExtensionPackAssociationsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # The filters to apply to the extension pack installation requests.
    #
    # The following filter names are supported:
    #
    # - `request-id` – The request identifier.
    # - `status` – The request status. Valid values: `RECEIVED`,
    #   `IN_PROGRESS`, `SUCCESS`, `FAILED`.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, DMS includes a
    # pagination token in the response so that you can retrieve the
    # remaining results.
    member max_records : ::Int32, "MaxRecords"

    define_shape_methods
  end

  class DescribeExtensionPackAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # A paginated list of extension pack installation requests.
    #
    # **Note:**
    #
    # DMS never populates the `ExportSqlDetails` field for this operation.
    member requests : ::Array(AWS::DatabaseMigrationService::SchemaConversionRequest), "Requests"

    define_shape_methods
  end

  class DescribeFleetAdvisorCollectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify any of the following filters, the output includes
    # information for only those collectors that meet the filter criteria:
    #
    # - `collector-referenced-id` – The ID of the collector agent, for
    #   example `d4610ac5-e323-4ad9-bc50-eaf7249dfe9d`.
    # - `collector-name` – The name of the collector agent.
    #
    # An example is: `describe-fleet-advisor-collectors --filter
    # Name="collector-referenced-id",Values="d4610ac5-e323-4ad9-bc50-eaf7249dfe9d"`
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # Sets the maximum number of records returned in the response.
    member max_records : ::Int32, "MaxRecords"

    # If `NextToken` is returned by a previous response, there are more
    # results available. The value of `NextToken` is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetAdvisorCollectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides descriptions of the Fleet Advisor collectors, including the
    # collectors' name and ID, and the latest inventory data.
    member collectors : ::Array(AWS::DatabaseMigrationService::CollectorResponse), "Collectors"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetAdvisorDatabasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify any of the following filters, the output includes
    # information for only those databases that meet the filter criteria:
    #
    # - `database-id` – The ID of the database.
    # - `database-name` – The name of the database.
    # - `database-engine` – The name of the database engine.
    # - `server-ip-address` – The IP address of the database server.
    # - `database-ip-address` – The IP address of the database.
    # - `collector-name` – The name of the associated Fleet Advisor
    #   collector.
    #
    # An example is: `describe-fleet-advisor-databases --filter
    # Name="database-id",Values="45"`
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # Sets the maximum number of records returned in the response.
    member max_records : ::Int32, "MaxRecords"

    # If `NextToken` is returned by a previous response, there are more
    # results available. The value of `NextToken` is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetAdvisorDatabasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides descriptions of the Fleet Advisor collector databases,
    # including the database's collector, ID, and name.
    member databases : ::Array(AWS::DatabaseMigrationService::DatabaseResponse), "Databases"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetAdvisorLsaAnalysisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Sets the maximum number of records returned in the response.
    member max_records : ::Int32, "MaxRecords"

    # If `NextToken` is returned by a previous response, there are more
    # results available. The value of `NextToken` is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetAdvisorLsaAnalysisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `FleetAdvisorLsaAnalysisResponse` objects.
    member analysis : ::Array(AWS::DatabaseMigrationService::FleetAdvisorLsaAnalysisResponse), "Analysis"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetAdvisorSchemaObjectSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify any of the following filters, the output includes
    # information for only those schema objects that meet the filter
    # criteria:
    #
    # - `schema-id` – The ID of the schema, for example
    #   `d4610ac5-e323-4ad9-bc50-eaf7249dfe9d`.
    #
    # Example: `describe-fleet-advisor-schema-object-summary --filter
    # Name="schema-id",Values="50"`
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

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
    # Sets the maximum number of records returned in the response.
    member max_records : ::Int32, "MaxRecords"

    # If `NextToken` is returned by a previous response, there are more
    # results available. The value of `NextToken` is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetAdvisorSchemaObjectSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of `FleetAdvisorSchemaObjectResponse` objects.
    member fleet_advisor_schema_objects : ::Array(AWS::DatabaseMigrationService::FleetAdvisorSchemaObjectResponse), "FleetAdvisorSchemaObjects"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetAdvisorSchemasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify any of the following filters, the output includes
    # information for only those schemas that meet the filter criteria:
    #
    # - `complexity` – The schema's complexity, for example `Simple`.
    # - `database-id` – The ID of the schema's database.
    # - `database-ip-address` – The IP address of the schema's database.
    # - `database-name` – The name of the schema's database.
    # - `database-engine` – The name of the schema database's engine.
    # - `original-schema-name` – The name of the schema's database's main
    #   schema.
    # - `schema-id` – The ID of the schema, for example `15`.
    # - `schema-name` – The name of the schema.
    # - `server-ip-address` – The IP address of the schema database's
    #   server.
    #
    # An example is: `describe-fleet-advisor-schemas --filter
    # Name="schema-id",Values="50"`
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # Sets the maximum number of records returned in the response.
    member max_records : ::Int32, "MaxRecords"

    # If `NextToken` is returned by a previous response, there are more
    # results available. The value of `NextToken` is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeFleetAdvisorSchemasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of `SchemaResponse` objects.
    member fleet_advisor_schemas : ::Array(AWS::DatabaseMigrationService::SchemaResponse), "FleetAdvisorSchemas"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeInstanceProfilesMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The filters to apply to the instance profiles.
    #
    # The following filter names are supported:
    #
    # - `instance-profile-identifier` – The instance profile name or ARN.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, DMS includes a
    # pagination token in the response so that you can retrieve the
    # remaining results.
    member max_records : ::Int32, "MaxRecords"

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeInstanceProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # A description of instance profiles.
    member instance_profiles : ::Array(AWS::DatabaseMigrationService::InstanceProfile), "InstanceProfiles"

    define_shape_methods
  end

  class DescribeMetadataModelAssessmentsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # The filters to apply to the metadata model assessment requests.
    #
    # The following filter names are supported:
    #
    # - `request-id` – The request identifier.
    # - `status` – The request status. Valid values: `RECEIVED`,
    #   `IN_PROGRESS`, `SUCCESS`, `FAILED`.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, DMS includes a
    # pagination token in the response so that you can retrieve the
    # remaining results.
    member max_records : ::Int32, "MaxRecords"

    define_shape_methods
  end

  class DescribeMetadataModelAssessmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # A paginated list of metadata model assessment requests.
    #
    # **Note:**
    #
    # DMS never populates the `ExportSqlDetails` field for this operation.
    member requests : ::Array(AWS::DatabaseMigrationService::SchemaConversionRequest), "Requests"

    define_shape_methods
  end

  class DescribeMetadataModelChildrenMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A JSON string that identifies the metadata model whose children to
    # retrieve. For the selection rule format and examples, see [Selection
    # rules in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-selection-rules.html).
    #
    # Usage:
    #
    # - Accepts source or target selection rules depending on the `Origin`
    #   parameter. The `server-name` in the object locator must match the
    #   corresponding data provider.
    # - Supports only `explicit` rule actions.
    # - Exactly one rule is allowed.
    member selection_rules : ::String, "SelectionRules", required: true

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # Specifies whether to retrieve metadata from the source or target tree.
    # Valid values: SOURCE | TARGET
    member origin : (AWS::DatabaseMigrationService::OriginTypeValue | ::String), "Origin", converter: AWS::DatabaseMigrationService::Converters::OriginTypeValue, required: true

    # Specifies the unique pagination token that indicates where the next
    # page should start. If this parameter is specified, the response
    # includes only records beyond the marker, up to the value specified by
    # MaxRecords.
    member marker : ::String, "Marker"

    # The maximum number of metadata model children to include in the
    # response. If more items exist than the specified MaxRecords value, a
    # marker is included in the response so that the remaining results can
    # be retrieved.
    member max_records : ::Int32, "MaxRecords"

    define_shape_methods
  end

  class DescribeMetadataModelChildrenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique pagination token that makes it possible to
    # display the next page of metadata model children. If a marker is
    # returned, there are more metadata model children available.
    member marker : ::String, "Marker"

    # A list of child metadata models.
    member metadata_model_children : ::Array(AWS::DatabaseMigrationService::MetadataModelReference), "MetadataModelChildren"

    define_shape_methods
  end

  class DescribeMetadataModelConversionsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # The filters to apply to the metadata model conversion requests.
    #
    # The following filter names are supported:
    #
    # - `request-id` – The request identifier.
    # - `status` – The request status. Valid values: `RECEIVED`,
    #   `IN_PROGRESS`, `SUCCESS`, `FAILED`, `CANCELING`, `CANCELED`.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, DMS includes a
    # pagination token in the response so that you can retrieve the
    # remaining results.
    member max_records : ::Int32, "MaxRecords"

    define_shape_methods
  end

  class DescribeMetadataModelConversionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # A paginated list of metadata model conversion requests.
    #
    # **Note:**
    #
    # DMS never populates the `ExportSqlDetails` field for this operation.
    member requests : ::Array(AWS::DatabaseMigrationService::SchemaConversionRequest), "Requests"

    define_shape_methods
  end

  class DescribeMetadataModelCreationsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The filters to apply to the metadata model creation requests.
    #
    # The following filter names are supported:
    #
    # - `request-id` – The request identifier.
    # - `status` – The request status. Valid values: `RECEIVED`,
    #   `IN_PROGRESS`, `SUCCESS`, `FAILED`, `CANCELING`, `CANCELED`.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, DMS includes a
    # pagination token in the response so that you can retrieve the
    # remaining results.
    member max_records : ::Int32, "MaxRecords"

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    define_shape_methods
  end

  class DescribeMetadataModelCreationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # A paginated list of metadata model creation requests.
    #
    # **Note:**
    #
    # DMS never populates the `ExportSqlDetails` field for this operation.
    member requests : ::Array(AWS::DatabaseMigrationService::SchemaConversionRequest), "Requests"

    define_shape_methods
  end

  class DescribeMetadataModelExportsAsScriptMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # The filters to apply to the metadata model export requests.
    #
    # The following filter names are supported:
    #
    # - `request-id` – The request identifier.
    # - `status` – The request status. Valid values: `RECEIVED`,
    #   `IN_PROGRESS`, `SUCCESS`, `FAILED`.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, DMS includes a
    # pagination token in the response so that you can retrieve the
    # remaining results.
    member max_records : ::Int32, "MaxRecords"

    define_shape_methods
  end

  class DescribeMetadataModelExportsAsScriptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # A paginated list of metadata model export requests.
    member requests : ::Array(AWS::DatabaseMigrationService::SchemaConversionRequest), "Requests"

    define_shape_methods
  end

  class DescribeMetadataModelExportsToTargetMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # The filters to apply to the metadata model export requests.
    #
    # The following filter names are supported:
    #
    # - `request-id` – The request identifier.
    # - `status` – The request status. Valid values: `RECEIVED`,
    #   `IN_PROGRESS`, `SUCCESS`, `FAILED`.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, DMS includes a
    # pagination token in the response so that you can retrieve the
    # remaining results.
    member max_records : ::Int32, "MaxRecords"

    define_shape_methods
  end

  class DescribeMetadataModelExportsToTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # A paginated list of metadata model export requests.
    #
    # **Note:**
    #
    # DMS never populates the `ExportSqlDetails` field for this operation.
    member requests : ::Array(AWS::DatabaseMigrationService::SchemaConversionRequest), "Requests"

    define_shape_methods
  end

  class DescribeMetadataModelImportsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # The filters to apply to the metadata model import requests.
    #
    # The following filter names are supported:
    #
    # - `request-id` – The request identifier.
    # - `status` – The request status. Valid values: `RECEIVED`,
    #   `IN_PROGRESS`, `SUCCESS`, `FAILED`.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, DMS includes a
    # pagination token in the response so that you can retrieve the
    # remaining results.
    member max_records : ::Int32, "MaxRecords"

    define_shape_methods
  end

  class DescribeMetadataModelImportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # A paginated list of metadata model import requests.
    #
    # **Note:**
    #
    # DMS never populates the `ExportSqlDetails` field for this operation.
    member requests : ::Array(AWS::DatabaseMigrationService::SchemaConversionRequest), "Requests"

    define_shape_methods
  end

  class DescribeMetadataModelMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A JSON string that identifies the metadata model to retrieve. For the
    # selection rule format and examples, see [Selection rules in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-selection-rules.html).
    #
    # Usage:
    #
    # - Accepts source or target selection rules depending on the `Origin`
    #   parameter. The `server-name` in the object locator must match the
    #   corresponding data provider.
    # - Supports only `explicit` rule actions.
    # - Exactly one rule is allowed.
    member selection_rules : ::String, "SelectionRules", required: true

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # Specifies whether to retrieve metadata from the source or target tree.
    # Valid values: SOURCE | TARGET
    member origin : (AWS::DatabaseMigrationService::OriginTypeValue | ::String), "Origin", converter: AWS::DatabaseMigrationService::Converters::OriginTypeValue, required: true

    define_shape_methods
  end

  class DescribeMetadataModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the metadata model.
    member metadata_model_name : ::String, "MetadataModelName"

    # The type of the metadata model.
    member metadata_model_type : ::String, "MetadataModelType"

    # A list of counterpart metadata models in the target. This field is
    # populated only when Origin is SOURCE and after the object has been
    # converted by DMS Schema Conversion.
    member target_metadata_models : ::Array(AWS::DatabaseMigrationService::MetadataModelReference), "TargetMetadataModels"

    # The SQL text of the metadata model. This field might not be populated
    # for some metadata models.
    member definition : ::String, "Definition"

    define_shape_methods
  end

  class DescribeMigrationProjectsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The filters to apply to the migration projects.
    #
    # The following filter names are supported:
    #
    # - `migration-project-identifier` – The migration project name or
    #   ARN.
    # - `instance-profile-identifier` – The instance profile name or ARN.
    # - `data-provider-identifier` – The source or target data provider
    #   name or ARN.
    # - `source-data-provider-identifier` – The source data provider name
    #   or ARN.
    # - `target-data-provider-identifier` – The target data provider name
    #   or ARN.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, DMS includes a
    # pagination token in the response so that you can retrieve the
    # remaining results.
    member max_records : ::Int32, "MaxRecords"

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeMigrationProjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `Marker` is returned by a previous response, there are more results
    # available. The value of `Marker` is a unique pagination token for each
    # page. To retrieve the next page, make the call again using the
    # returned token and keeping all other arguments unchanged.
    member marker : ::String, "Marker"

    # A description of migration projects.
    member migration_projects : ::Array(AWS::DatabaseMigrationService::MigrationProject), "MigrationProjects"

    define_shape_methods
  end

  class DescribeOrderableReplicationInstancesMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeOrderableReplicationInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The order-able replication instances available.
    member orderable_replication_instances : ::Array(AWS::DatabaseMigrationService::OrderableReplicationInstance), "OrderableReplicationInstances"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribePendingMaintenanceActionsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn"

    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    define_shape_methods
  end

  class DescribePendingMaintenanceActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pending maintenance action.
    member pending_maintenance_actions : ::Array(AWS::DatabaseMigrationService::ResourcePendingMaintenanceActions), "PendingMaintenanceActions"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeRecommendationLimitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to the limitations described in the form of key-value
    # pairs.
    #
    # Valid filter names: `database-id` | `engine-name`
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, Fleet Advisor
    # includes a pagination token in the response so that you can retrieve
    # the remaining results.
    member max_records : ::Int32, "MaxRecords"

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `NextToken` is returned by a previous response, there are more
    # results available. The value of `NextToken` is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRecommendationLimitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique pagination token returned for you to pass to a subsequent
    # request. Fleet Advisor returns this token when the number of records
    # in the response is greater than the `MaxRecords` value. To retrieve
    # the next page, make the call again using the returned token and
    # keeping all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # The list of limitations for recommendations of target Amazon Web
    # Services engines.
    member limitations : ::Array(AWS::DatabaseMigrationService::Limitation), "Limitations"

    define_shape_methods
  end

  class DescribeRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to the target engine recommendations described in the
    # form of key-value pairs.
    #
    # Valid filter names: `database-id` | `engine-name`
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, Fleet Advisor
    # includes a pagination token in the response so that you can retrieve
    # the remaining results.
    member max_records : ::Int32, "MaxRecords"

    # Specifies the unique pagination token that makes it possible to
    # display the next page of results. If this parameter is specified, the
    # response includes only records beyond the marker, up to the value
    # specified by `MaxRecords`.
    #
    # If `NextToken` is returned by a previous response, there are more
    # results available. The value of `NextToken` is a unique pagination
    # token for each page. Make the call again using the returned token to
    # retrieve the next page. Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique pagination token returned for you to pass to a subsequent
    # request. Fleet Advisor returns this token when the number of records
    # in the response is greater than the `MaxRecords` value. To retrieve
    # the next page, make the call again using the returned token and
    # keeping all other arguments unchanged.
    member next_token : ::String, "NextToken"

    # The list of recommendations of target engines that Fleet Advisor
    # created for the source database.
    member recommendations : ::Array(AWS::DatabaseMigrationService::Recommendation), "Recommendations"

    define_shape_methods
  end

  class DescribeRefreshSchemasStatusMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # endpoint.
    member endpoint_arn : ::String, "EndpointArn", required: true

    define_shape_methods
  end

  class DescribeRefreshSchemasStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the schema.
    member refresh_schemas_status : AWS::DatabaseMigrationService::RefreshSchemasStatus, "RefreshSchemasStatus"

    define_shape_methods
  end

  class DescribeReplicationConfigsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to the replication configs.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeReplicationConfigsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # Returned configuration parameters that describe each provisioned DMS
    # Serverless replication.
    member replication_configs : ::Array(AWS::DatabaseMigrationService::ReplicationConfig), "ReplicationConfigs"

    define_shape_methods
  end

  class DescribeReplicationInstanceTaskLogsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn", required: true

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeReplicationInstanceTaskLogsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn"

    # An array of replication task log metadata. Each member of the array
    # contains the replication task name, ARN, and task log size (in bytes).
    member replication_instance_task_logs : ::Array(AWS::DatabaseMigrationService::ReplicationInstanceTaskLog), "ReplicationInstanceTaskLogs"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeReplicationInstancesMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to replication instances.
    #
    # Valid filter names: replication-instance-arn | replication-instance-id
    # | replication-instance-class | engine-version
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeReplicationInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # The replication instances described.
    member replication_instances : ::Array(AWS::DatabaseMigrationService::ReplicationInstance), "ReplicationInstances"

    define_shape_methods
  end

  class DescribeReplicationSubnetGroupsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to replication subnet groups.
    #
    # Valid filter names: replication-subnet-group-id
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeReplicationSubnetGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # A description of the replication subnet groups.
    member replication_subnet_groups : ::Array(AWS::DatabaseMigrationService::ReplicationSubnetGroup), "ReplicationSubnetGroups"

    define_shape_methods
  end

  class DescribeReplicationTableStatisticsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The replication config to describe.
    member replication_config_arn : ::String, "ReplicationConfigArn", required: true

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # Filters applied to the replication table statistics.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    define_shape_methods
  end

  class DescribeReplicationTableStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the replication config.
    member replication_config_arn : ::String, "ReplicationConfigArn"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # Returns table statistics on the replication, including table name,
    # rows inserted, rows updated, and rows deleted.
    member replication_table_statistics : ::Array(AWS::DatabaseMigrationService::TableStatistics), "ReplicationTableStatistics"

    define_shape_methods
  end

  class DescribeReplicationTaskAssessmentResultsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # task. When this input parameter is specified, the API returns only one
    # result and ignore the values of the `MaxRecords` and `Marker`
    # parameters.
    member replication_task_arn : ::String, "ReplicationTaskArn"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeReplicationTaskAssessmentResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # - The Amazon S3 bucket where the task assessment report is located.
    member bucket_name : ::String, "BucketName"

    # The task assessment report.
    member replication_task_assessment_results : ::Array(AWS::DatabaseMigrationService::ReplicationTaskAssessmentResult), "ReplicationTaskAssessmentResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " marker="
      @marker.inspect(io)
      io << ", bucket_name="
      @bucket_name.inspect(io)
      io << ", replication_task_assessment_results="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeReplicationTaskAssessmentRunsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to the premigration assessment runs described in the
    # form of key-value pairs.
    #
    # Valid filter names: `replication-task-assessment-run-arn`,
    # `replication-task-arn`, `replication-instance-arn`, `status`
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeReplicationTaskAssessmentRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token returned for you to pass to a subsequent request.
    # If you pass this token as the `Marker` value in a subsequent request,
    # the response includes only records beyond the marker, up to the value
    # specified in the request by `MaxRecords`.
    member marker : ::String, "Marker"

    # One or more premigration assessment runs as specified by `Filters`.
    member replication_task_assessment_runs : ::Array(AWS::DatabaseMigrationService::ReplicationTaskAssessmentRun), "ReplicationTaskAssessmentRuns"

    define_shape_methods
  end

  class DescribeReplicationTaskIndividualAssessmentsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to the individual assessments described in the form of
    # key-value pairs.
    #
    # Valid filter names: `replication-task-assessment-run-arn`,
    # `replication-task-arn`, `status`
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeReplicationTaskIndividualAssessmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token returned for you to pass to a subsequent request.
    # If you pass this token as the `Marker` value in a subsequent request,
    # the response includes only records beyond the marker, up to the value
    # specified in the request by `MaxRecords`.
    member marker : ::String, "Marker"

    # One or more individual assessments as specified by `Filters`.
    member replication_task_individual_assessments : ::Array(AWS::DatabaseMigrationService::ReplicationTaskIndividualAssessment), "ReplicationTaskIndividualAssessments"

    define_shape_methods
  end

  class DescribeReplicationTasksMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to replication tasks.
    #
    # Valid filter names: replication-task-arn | replication-task-id |
    # migration-type | endpoint-arn | replication-instance-arn
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # An option to set to avoid returning information about settings. Use
    # this to reduce overhead when setting information is too large. To use
    # this option, choose `true`; otherwise, choose `false` (the default).
    member without_settings : ::Bool, "WithoutSettings"

    define_shape_methods
  end

  class DescribeReplicationTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # A description of the replication tasks.
    member replication_tasks : ::Array(AWS::DatabaseMigrationService::ReplicationTask), "ReplicationTasks"

    define_shape_methods
  end

  class DescribeReplicationsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters applied to the replications.
    #
    # Valid filter names: `replication-config-arn` | `replication-config-id`
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeReplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # The replication descriptions.
    member replications : ::Array(AWS::DatabaseMigrationService::Replication), "Replications"

    define_shape_methods
  end

  class DescribeSchemasMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # endpoint.
    member endpoint_arn : ::String, "EndpointArn", required: true

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 100.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeSchemasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # The described schema.
    member schemas : ::Array(::String), "Schemas"

    define_shape_methods
  end

  class DescribeTableStatisticsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication task.
    member replication_task_arn : ::String, "ReplicationTaskArn", required: true

    # The maximum number of records to include in the response. If more
    # records exist than the specified `MaxRecords` value, a pagination
    # token called a marker is included in the response so that the
    # remaining results can be retrieved.
    #
    # Default: 100
    #
    # Constraints: Minimum 20, maximum 500.
    member max_records : ::Int32, "MaxRecords"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    # Filters applied to table statistics.
    #
    # Valid filter names: schema-name | table-name | table-state
    #
    # A combination of filters creates an AND condition where each record
    # matches all specified filters.
    member filters : ::Array(AWS::DatabaseMigrationService::Filter), "Filters"

    define_shape_methods
  end

  class DescribeTableStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the replication task.
    member replication_task_arn : ::String, "ReplicationTaskArn"

    # The table statistics.
    member table_statistics : ::Array(AWS::DatabaseMigrationService::TableStatistics), "TableStatistics"

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `MaxRecords`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::DmsSslModeValue, DmsSslModeValue,
    {None, "none", ""},
    {Require, "require", ""},
    {VerifyCa, "verify-ca", ""},
    {VerifyFull, "verify-full", ""},
  )

  # The settings in JSON format for the DMS Transfer type source endpoint.
  class DmsTransferSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) used by the service access IAM role.
    # The role must allow the `iam:PassRole` action.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # The name of the S3 bucket to use.
    member bucket_name : ::String, "BucketName"

    define_shape_methods
  end

  # Provides information that defines a DocumentDB data provider.
  class DocDbDataProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the source DocumentDB server.
    member server_name : ::String, "ServerName"

    # The port value for the DocumentDB data provider.
    member port : ::Int32, "Port"

    # The database name on the DocumentDB data provider.
    member database_name : ::String, "DatabaseName"

    # The SSL mode used to connect to the DocumentDB data provider. The
    # default value is `none`.
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # The Amazon Resource Name (ARN) of the certificate used for SSL
    # connection.
    member certificate_arn : ::String, "CertificateArn"

    define_shape_methods
  end

  # Provides information that defines a DocumentDB endpoint.
  class DocDbSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user name you use to access the DocumentDB source endpoint.
    member username : ::String, "Username"

    # The password for the user account you use to access the DocumentDB
    # source endpoint.
    member password : ::String, "Password"

    # The name of the server on the DocumentDB source endpoint.
    member server_name : ::String, "ServerName"

    # The port value for the DocumentDB source endpoint.
    member port : ::Int32, "Port"

    # The database name on the DocumentDB source endpoint.
    member database_name : ::String, "DatabaseName"

    # Specifies either document or table mode.
    #
    # Default value is `"none"`. Specify `"none"` to use document mode.
    # Specify `"one"` to use table mode.
    member nesting_level : (AWS::DatabaseMigrationService::NestingLevelValue | ::String), "NestingLevel", converter: AWS::DatabaseMigrationService::Converters::NestingLevelValue

    # Specifies whether the document ID is added to the target table. Use
    # this setting when `NestingLevel` is set to `"none"`.
    #
    # Set `ExtractDocId` to `true` when using [multi-document
    # transactions](https://www.mongodb.com/docs/manual/reference/method/Session.startTransaction/#mongodb-method-Session.startTransaction)
    # with CDC.
    #
    # Default value is `false`.
    member extract_doc_id : ::Bool, "ExtractDocId"

    # Indicates the number of documents to preview to determine the document
    # organization. Use this setting when `NestingLevel` is set to `"one"`.
    #
    # Must be a positive value greater than `0`. Default value is `1000`.
    member docs_to_investigate : ::Int32, "DocsToInvestigate"

    # The KMS key identifier that is used to encrypt the content on the
    # replication instance. If you don't specify a value for the `KmsKeyId`
    # parameter, then DMS uses your default encryption key. KMS creates the
    # default encryption key for your Amazon Web Services account. Your
    # Amazon Web Services account has a different default encryption key for
    # each Amazon Web Services Region.
    member kms_key_id : ::String, "KmsKeyId"

    # The full Amazon Resource Name (ARN) of the IAM role that specifies DMS
    # as the trusted entity and grants the required permissions to access
    # the value in `SecretsManagerSecret`. The role must allow the
    # `iam:PassRole` action. `SecretsManagerSecret` has the value of the
    # Amazon Web Services Secrets Manager secret that allows access to the
    # DocumentDB endpoint.
    #
    # **Note:**
    #
    # You can specify one of two sets of values for these permissions. You
    # can specify the values for this setting and `SecretsManagerSecretId`.
    # Or you can specify clear-text values for `UserName`, `Password`,
    # `ServerName`, and `Port`. You can't specify both. For more information
    # on creating this `SecretsManagerSecret` and the
    # `SecretsManagerAccessRoleArn` and `SecretsManagerSecretId` required to
    # access it, see [Using secrets to access Database Migration Service
    # resources](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#security-iam-secretsmanager)
    # in the *Database Migration Service User Guide*.
    member secrets_manager_access_role_arn : ::String, "SecretsManagerAccessRoleArn"

    # The full ARN, partial ARN, or friendly name of the
    # `SecretsManagerSecret` that contains the DocumentDB endpoint
    # connection details.
    member secrets_manager_secret_id : ::String, "SecretsManagerSecretId"

    # If `true`, DMS retrieves the entire document from the DocumentDB
    # source during migration. This may cause a migration failure if the
    # server response exceeds bandwidth limits. To fetch only updates and
    # deletes during migration, set this parameter to `false`.
    member use_update_look_up : ::Bool, "UseUpdateLookUp"

    # If `true`, DMS replicates data to shard collections. DMS only uses
    # this setting if the target endpoint is a DocumentDB elastic cluster.
    #
    # When this setting is `true`, note the following:
    #
    # - You must set `TargetTablePrepMode` to `nothing`.
    # - DMS automatically sets `useUpdateLookup` to `false`.
    member replicate_shard_collections : ::Bool, "ReplicateShardCollections"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", server_name="
      @server_name.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", database_name="
      @database_name.inspect(io)
      io << ", nesting_level="
      @nesting_level.inspect(io)
      io << ", extract_doc_id="
      @extract_doc_id.inspect(io)
      io << ", docs_to_investigate="
      @docs_to_investigate.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", secrets_manager_access_role_arn="
      @secrets_manager_access_role_arn.inspect(io)
      io << ", secrets_manager_secret_id="
      @secrets_manager_secret_id.inspect(io)
      io << ", use_update_look_up="
      @use_update_look_up.inspect(io)
      io << ", replicate_shard_collections="
      @replicate_shard_collections.inspect(io)
      io << ">"
    end
  end

  # Provides the Amazon Resource Name (ARN) of the Identity and Access
  # Management (IAM) role used to define an Amazon DynamoDB target endpoint.
  class DynamoDbSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) used by the service to access the IAM
    # role. The role must allow the `iam:PassRole` action.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn", required: true

    define_shape_methods
  end

  # Provides information that defines an OpenSearch endpoint.
  class ElasticsearchSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) used by the service to access the IAM
    # role. The role must allow the `iam:PassRole` action.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn", required: true

    # **Required.**
    # The endpoint for the OpenSearch cluster. DMS uses HTTPS if a transport
    # protocol (http/https) is not specified.
    member endpoint_uri : ::String, "EndpointUri", required: true

    # The maximum percentage of records that can fail to be written before a
    # full load operation stops.
    #
    # To avoid early failure, this counter is only effective after 1000
    # records are transferred. OpenSearch also has the concept of error
    # monitoring during the last 10 minutes of an Observation Window. If
    # transfer of all records fail in the last 10 minutes, the full load
    # operation stops.
    member full_load_error_percentage : ::Int32, "FullLoadErrorPercentage"

    # The maximum number of seconds for which DMS retries failed API
    # requests to the OpenSearch cluster.
    member error_retry_duration : ::Int32, "ErrorRetryDuration"

    # Set this option to `true` for DMS to migrate documentation using the
    # documentation type `_doc`. OpenSearch and an Elasticsearch cluster
    # only support the _doc documentation type in versions 7. x and later.
    # The default value is `false`.
    member use_new_mapping_type : ::Bool, "UseNewMappingType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::EncodingTypeValue, EncodingTypeValue,
    {Plain, "plain", ""},
    {PlainDictionary, "plain-dictionary", ""},
    {RleDictionary, "rle-dictionary", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::EncryptionModeValue, EncryptionModeValue,
    {SseS3, "sse-s3", ""},
    {SseKms, "sse-kms", ""},
  )

  # Describes an endpoint of a database instance in response to operations
  # such as the following:
  #
  # - `CreateEndpoint`
  # - `DescribeEndpoint`
  # - `ModifyEndpoint`
  class Endpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The database endpoint identifier. Identifiers must begin with a letter
    # and must contain only ASCII letters, digits, and hyphens. They can't
    # end with a hyphen or contain two consecutive hyphens.
    member endpoint_identifier : ::String, "EndpointIdentifier"

    # The type of endpoint. Valid values are `source` and `target`.
    member endpoint_type : (AWS::DatabaseMigrationService::ReplicationEndpointTypeValue | ::String), "EndpointType", converter: AWS::DatabaseMigrationService::Converters::ReplicationEndpointTypeValue

    # The database engine name. Valid values, depending on the EndpointType,
    # include `"mysql"`, `"oracle"`, `"postgres"`, `"mariadb"`, `"aurora"`,
    # `"aurora-postgresql"`, `"redshift"`, `"redshift-serverless"`, `"s3"`,
    # `"db2"`, `"db2-zos"`, `"azuredb"`, `"sybase"`, `"dynamodb"`,
    # `"mongodb"`, `"kinesis"`, `"kafka"`, `"elasticsearch"`,
    # `"documentdb"`, `"sqlserver"`, `"neptune"`, and `"babelfish"`.
    member engine_name : ::String, "EngineName"

    # The expanded name for the engine name. For example, if the
    # `EngineName` parameter is "aurora", this value would be "Amazon Aurora
    # MySQL".
    member engine_display_name : ::String, "EngineDisplayName"

    # The user name used to connect to the endpoint.
    member username : ::String, "Username"

    # The name of the server at the endpoint.
    member server_name : ::String, "ServerName"

    # The port value used to access the endpoint.
    member port : ::Int32, "Port"

    # The name of the database at the endpoint.
    member database_name : ::String, "DatabaseName"

    # Additional connection attributes used to connect to the endpoint.
    member extra_connection_attributes : ::String, "ExtraConnectionAttributes"

    # The status of the endpoint.
    member status : ::String, "Status"

    # An KMS key identifier that is used to encrypt the connection
    # parameters for the endpoint.
    #
    # If you don't specify a value for the `KmsKeyId` parameter, then DMS
    # uses your default encryption key.
    #
    # KMS creates the default encryption key for your Amazon Web Services
    # account. Your Amazon Web Services account has a different default
    # encryption key for each Amazon Web Services Region.
    member kms_key_id : ::String, "KmsKeyId"

    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # endpoint.
    member endpoint_arn : ::String, "EndpointArn"

    # The Amazon Resource Name (ARN) used for SSL connection to the
    # endpoint.
    member certificate_arn : ::String, "CertificateArn"

    # The SSL mode used to connect to the endpoint. The default value is
    # `none`.
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # The Amazon Resource Name (ARN) used by the service to access the IAM
    # role. The role must allow the `iam:PassRole` action.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # The external table definition.
    member external_table_definition : ::String, "ExternalTableDefinition"

    # Value returned by a call to CreateEndpoint that can be used for
    # cross-account validation. Use it on a subsequent call to
    # CreateEndpoint to create the endpoint with a cross-account.
    member external_id : ::String, "ExternalId"

    # Indicates whether the endpoint is read-only. When set to `true`, this
    # endpoint is managed by DMS as part of a zero-ETL integration and
    # cannot be modified or deleted directly. You can only modify or delete
    # read-only endpoints through their associated zero-ETL integration.
    member is_read_only : ::Bool, "IsReadOnly"

    # The settings for the DynamoDB target endpoint. For more information,
    # see the `DynamoDBSettings` structure.
    member dynamo_db_settings : AWS::DatabaseMigrationService::DynamoDbSettings, "DynamoDbSettings"

    # The settings for the S3 target endpoint. For more information, see the
    # `S3Settings` structure.
    member s3_settings : AWS::DatabaseMigrationService::S3Settings, "S3Settings"

    # The settings for the DMS Transfer type source. For more information,
    # see the DmsTransferSettings structure.
    member dms_transfer_settings : AWS::DatabaseMigrationService::DmsTransferSettings, "DmsTransferSettings"

    # The settings for the MongoDB source endpoint. For more information,
    # see the `MongoDbSettings` structure.
    member mongo_db_settings : AWS::DatabaseMigrationService::MongoDbSettings, "MongoDbSettings"

    # The settings for the Amazon Kinesis target endpoint. For more
    # information, see the `KinesisSettings` structure.
    member kinesis_settings : AWS::DatabaseMigrationService::KinesisSettings, "KinesisSettings"

    # The settings for the Apache Kafka target endpoint. For more
    # information, see the `KafkaSettings` structure.
    member kafka_settings : AWS::DatabaseMigrationService::KafkaSettings, "KafkaSettings"

    # The settings for the OpenSearch source endpoint. For more information,
    # see the `ElasticsearchSettings` structure.
    member elasticsearch_settings : AWS::DatabaseMigrationService::ElasticsearchSettings, "ElasticsearchSettings"

    # The settings for the Amazon Neptune target endpoint. For more
    # information, see the `NeptuneSettings` structure.
    member neptune_settings : AWS::DatabaseMigrationService::NeptuneSettings, "NeptuneSettings"

    # Settings for the Amazon Redshift endpoint.
    member redshift_settings : AWS::DatabaseMigrationService::RedshiftSettings, "RedshiftSettings"

    # The settings for the PostgreSQL source and target endpoint. For more
    # information, see the `PostgreSQLSettings` structure.
    member postgre_sql_settings : AWS::DatabaseMigrationService::PostgreSQLSettings, "PostgreSQLSettings"

    # The settings for the MySQL source and target endpoint. For more
    # information, see the `MySQLSettings` structure.
    member my_sql_settings : AWS::DatabaseMigrationService::MySQLSettings, "MySQLSettings"

    # The settings for the Oracle source and target endpoint. For more
    # information, see the `OracleSettings` structure.
    member oracle_settings : AWS::DatabaseMigrationService::OracleSettings, "OracleSettings"

    # The settings for the SAP ASE source and target endpoint. For more
    # information, see the `SybaseSettings` structure.
    member sybase_settings : AWS::DatabaseMigrationService::SybaseSettings, "SybaseSettings"

    # The settings for the Microsoft SQL Server source and target endpoint.
    # For more information, see the `MicrosoftSQLServerSettings` structure.
    member microsoft_sql_server_settings : AWS::DatabaseMigrationService::MicrosoftSQLServerSettings, "MicrosoftSQLServerSettings"

    # The settings for the IBM Db2 LUW source endpoint. For more
    # information, see the `IBMDb2Settings` structure.
    member ibm_db2_settings : AWS::DatabaseMigrationService::IBMDb2Settings, "IBMDb2Settings"

    member doc_db_settings : AWS::DatabaseMigrationService::DocDbSettings, "DocDbSettings"

    # The settings for the Redis target endpoint. For more information, see
    # the `RedisSettings` structure.
    member redis_settings : AWS::DatabaseMigrationService::RedisSettings, "RedisSettings"

    # Settings in JSON format for the source GCP MySQL endpoint.
    member gcp_my_sql_settings : AWS::DatabaseMigrationService::GcpMySQLSettings, "GcpMySQLSettings"

    # The settings for the Amazon Timestream target endpoint. For more
    # information, see the `TimestreamSettings` structure.
    member timestream_settings : AWS::DatabaseMigrationService::TimestreamSettings, "TimestreamSettings"

    # Settings in JSON format for the target Lakehouse endpoint. This
    # parameter applies to endpoints that are automatically created by DMS
    # for a Lakehouse data warehouse as part of a zero-ETL integration.
    member lakehouse_settings : AWS::DatabaseMigrationService::LakehouseSettings, "LakehouseSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_identifier="
      @endpoint_identifier.inspect(io)
      io << ", endpoint_type="
      @endpoint_type.inspect(io)
      io << ", engine_name="
      @engine_name.inspect(io)
      io << ", engine_display_name="
      @engine_display_name.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", server_name="
      @server_name.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", database_name="
      @database_name.inspect(io)
      io << ", extra_connection_attributes="
      @extra_connection_attributes.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", endpoint_arn="
      @endpoint_arn.inspect(io)
      io << ", certificate_arn="
      @certificate_arn.inspect(io)
      io << ", ssl_mode="
      @ssl_mode.inspect(io)
      io << ", service_access_role_arn="
      @service_access_role_arn.inspect(io)
      io << ", external_table_definition="
      @external_table_definition.inspect(io)
      io << ", external_id="
      @external_id.inspect(io)
      io << ", is_read_only="
      @is_read_only.inspect(io)
      io << ", dynamo_db_settings="
      @dynamo_db_settings.inspect(io)
      io << ", s3_settings="
      @s3_settings.inspect(io)
      io << ", dms_transfer_settings="
      @dms_transfer_settings.inspect(io)
      io << ", mongo_db_settings="
      io << "[REDACTED]"
      io << ", kinesis_settings="
      @kinesis_settings.inspect(io)
      io << ", kafka_settings="
      io << "[REDACTED]"
      io << ", elasticsearch_settings="
      @elasticsearch_settings.inspect(io)
      io << ", neptune_settings="
      @neptune_settings.inspect(io)
      io << ", redshift_settings="
      io << "[REDACTED]"
      io << ", postgre_sql_settings="
      io << "[REDACTED]"
      io << ", my_sql_settings="
      io << "[REDACTED]"
      io << ", oracle_settings="
      io << "[REDACTED]"
      io << ", sybase_settings="
      io << "[REDACTED]"
      io << ", microsoft_sql_server_settings="
      io << "[REDACTED]"
      io << ", ibm_db2_settings="
      io << "[REDACTED]"
      io << ", doc_db_settings="
      io << "[REDACTED]"
      io << ", redis_settings="
      io << "[REDACTED]"
      io << ", gcp_my_sql_settings="
      io << "[REDACTED]"
      io << ", timestream_settings="
      @timestream_settings.inspect(io)
      io << ", lakehouse_settings="
      @lakehouse_settings.inspect(io)
      io << ">"
    end
  end

  # Endpoint settings.
  class EndpointSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name that you want to give the endpoint settings.
    member name : ::String, "Name"

    # The type of endpoint. Valid values are `source` and `target`.
    member type_ : (AWS::DatabaseMigrationService::EndpointSettingTypeValue | ::String), "Type", converter: AWS::DatabaseMigrationService::Converters::EndpointSettingTypeValue

    # Enumerated values to use for this endpoint.
    member enum_values : ::Array(::String), "EnumValues"

    # A value that marks this endpoint setting as sensitive.
    member sensitive : ::Bool, "Sensitive"

    # The unit of measure for this endpoint setting.
    member units : ::String, "Units"

    # The relevance or validity of an endpoint setting for an engine name
    # and its endpoint type.
    member applicability : ::String, "Applicability"

    # The minimum value of an endpoint setting that is of type `int`.
    member int_value_min : ::Int32, "IntValueMin"

    # The maximum value of an endpoint setting that is of type `int`.
    member int_value_max : ::Int32, "IntValueMax"

    # The default value of the endpoint setting if no value is specified
    # using `CreateEndpoint` or `ModifyEndpoint`.
    member default_value : ::String, "DefaultValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::EndpointSettingTypeValue, EndpointSettingTypeValue,
    {String, "string", ""},
    {Boolean, "boolean", ""},
    {Integer, "integer", ""},
    {Enum, "enum", ""},
  )

  # Provides information about a replication instance version.
  class EngineVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version number of the replication instance.
    member version : ::String, "Version"

    # The lifecycle status of the replication instance version. Valid values
    # are `DEPRECATED`, `DEFAULT_VERSION`, and `ACTIVE`.
    member lifecycle : ::String, "Lifecycle"

    # The release status of the replication instance version.
    member release_status : (AWS::DatabaseMigrationService::ReleaseStatusValues | ::String), "ReleaseStatus", converter: AWS::DatabaseMigrationService::Converters::ReleaseStatusValues

    # The date when the replication instance version became publicly
    # available.
    member launch_date : ::Time, "LaunchDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the replication instance will be automatically upgraded.
    # This setting only applies if the `auto-minor-version` setting is
    # enabled.
    member auto_upgrade_date : ::Time, "AutoUpgradeDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the replication instance version will be deprecated and
    # can no longer be requested.
    member deprecation_date : ::Time, "DeprecationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the replication instance will have a version upgrade
    # forced.
    member force_upgrade_date : ::Time, "ForceUpgradeDate", converter: AWS::JSON::EpochSecondsConverter

    # The list of valid replication instance versions that you can upgrade
    # to.
    member available_upgrades : ::Array(::String), "AvailableUpgrades"

    define_shape_methods
  end

  # Provides error information about a project.
  module ErrorDetails
    module Readers
      define_variant_readers(
        {as_default_error_details, Variants::DefaultErrorDetails, AWS::DatabaseMigrationService::DefaultErrorDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Error information about a project.
      class DefaultErrorDetails
        getter value : AWS::DatabaseMigrationService::DefaultErrorDetails

        def initialize(@value : AWS::DatabaseMigrationService::DefaultErrorDetails)
        end

        include Readers
        override_variant_reader(as_default_error_details, AWS::DatabaseMigrationService::DefaultErrorDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::DefaultErrorDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DefaultErrorDetails | Unknown

    define_variant_factories(
      {default_error_details, DefaultErrorDetails, AWS::DatabaseMigrationService::DefaultErrorDetails},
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
                 when "defaultErrorDetails" then Variants::DefaultErrorDetails.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ErrorDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ErrorDetails",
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
              in Variants::DefaultErrorDetails then "defaultErrorDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DatabaseMigrationService::ErrorDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::DatabaseMigrationService::ErrorDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DatabaseMigrationService::ErrorDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DatabaseMigrationService::ErrorDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DatabaseMigrationService::ErrorDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes an identifiable significant activity that affects a
  # replication instance or task. This object can provide the message, the
  # available event categories, the date and source of the event, and the
  # DMS resource type.
  class Event
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of an event source.
    member source_identifier : ::String, "SourceIdentifier"

    # The type of DMS resource that generates events.
    #
    # Valid values: replication-instance | endpoint | replication-task
    member source_type : (AWS::DatabaseMigrationService::SourceType | ::String), "SourceType", converter: AWS::DatabaseMigrationService::Converters::SourceType

    # The event message.
    member message : ::String, "Message"

    # The event categories available for the specified source type.
    member event_categories : ::Array(::String), "EventCategories"

    # The date of the event.
    member date : ::Time, "Date", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Lists categories of events subscribed to, and generated by, the
  # applicable DMS resource type. This data type appears in response to the
  # [`DescribeEventCategories`](https://docs.aws.amazon.com/dms/latest/APIReference/API_EventCategoryGroup.html)
  # action.
  class EventCategoryGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of DMS resource that generates events.
    #
    # Valid values: replication-instance | replication-server |
    # security-group | replication-task
    member source_type : ::String, "SourceType"

    # A list of event categories from a source type that you've chosen.
    member event_categories : ::Array(::String), "EventCategories"

    define_shape_methods
  end

  # Describes an event notification subscription created by the
  # `CreateEventSubscription` operation.
  class EventSubscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services customer account associated with the DMS event
    # notification subscription.
    member customer_aws_id : ::String, "CustomerAwsId"

    # The DMS event notification subscription Id.
    member cust_subscription_id : ::String, "CustSubscriptionId"

    # The topic ARN of the DMS event notification subscription.
    member sns_topic_arn : ::String, "SnsTopicArn"

    # The status of the DMS event notification subscription.
    #
    # Constraints:
    #
    # Can be one of the following: creating | modifying | deleting | active
    # | no-permission | topic-not-exist
    #
    # The status "no-permission" indicates that DMS no longer has permission
    # to post to the SNS topic. The status "topic-not-exist" indicates that
    # the topic was deleted after the subscription was created.
    member status : ::String, "Status"

    # The time the DMS event notification subscription was created.
    member subscription_creation_time : ::String, "SubscriptionCreationTime"

    # The type of DMS resource that generates events.
    #
    # Valid values: replication-instance | replication-server |
    # security-group | replication-task
    member source_type : ::String, "SourceType"

    # A list of source Ids for the event subscription.
    member source_ids_list : ::Array(::String), "SourceIdsList"

    # A lists of event categories.
    member event_categories_list : ::Array(::String), "EventCategoriesList"

    # Boolean value that indicates if the event subscription is enabled.
    member enabled : ::Bool, "Enabled", default: false

    define_shape_methods
  end

  class ExportMetadataModelAssessmentMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # A JSON string that identifies the metadata models to export a
    # conversion assessment report for. For the selection rule format and
    # examples, see [Selection rules in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-selection-rules.html).
    #
    # Usage:
    #
    # - Accepts only source selection rules, where `server-name` in the
    #   object locator matches the source data provider.
    # - Supports only `explicit` rule actions.
    member selection_rules : ::String, "SelectionRules", required: true

    # The name of the assessment file to create in your Amazon S3 bucket.
    member file_name : ::String, "FileName"

    # The file format of the assessment file.
    member assessment_report_types : ::Array((AWS::DatabaseMigrationService::AssessmentReportType | ::String)), "AssessmentReportTypes", converter: ::JSON::ArrayConverter(AWS::DatabaseMigrationService::Converters::AssessmentReportType)

    define_shape_methods
  end

  class ExportMetadataModelAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 details for an assessment exported in PDF format.
    member pdf_report : AWS::DatabaseMigrationService::ExportMetadataModelAssessmentResultEntry, "PdfReport"

    # The Amazon S3 details for an assessment exported in CSV format.
    member csv_report : AWS::DatabaseMigrationService::ExportMetadataModelAssessmentResultEntry, "CsvReport"

    define_shape_methods
  end

  # Provides information about an exported metadata model assessment.
  class ExportMetadataModelAssessmentResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The object key for the object containing the exported metadata model
    # assessment.
    member s3_object_key : ::String, "S3ObjectKey"

    # The URL for the object containing the exported metadata model
    # assessment.
    member object_url : ::String, "ObjectURL"

    define_shape_methods
  end

  # The Amazon S3 location of the ZIP archive that contains the exported
  # data definition language (DDL) scripts.
  class ExportSqlDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 URI of the object that contains the ZIP archive with
    # exported DDL scripts.
    member s3_object_key : ::String, "S3ObjectKey"

    # The URL of the Amazon S3 object that contains the ZIP archive with
    # exported DDL scripts.
    member object_url : ::String, "ObjectURL"

    define_shape_methods
  end

  struct FailedDependencyFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A dependency threw an exception.
  class FailedDependencyFault < ServiceError
    json_error FailedDependencyFaultPayload, message: message, message_key: "message"
  end

  # Identifies the name and value of a filter object. This filter is used to
  # limit the number and type of DMS objects that are returned for a
  # particular `Describe*` call or similar operation. Filters are used as an
  # optional parameter for certain API operations.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter as specified for a `Describe*` or similar
    # operation.
    member name : ::String, "Name", required: true

    # **Required.**
    # The filter value, which can specify one or more values used to narrow
    # the returned results.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # Describes a large-scale assessment (LSA) analysis run by a Fleet Advisor
  # collector.
  class FleetAdvisorLsaAnalysisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of an LSA analysis run by a Fleet Advisor collector.
    member lsa_analysis_id : ::String, "LsaAnalysisId"

    # The status of an LSA analysis run by a Fleet Advisor collector.
    member status : ::String, "Status"

    define_shape_methods
  end

  # Describes a schema object in a Fleet Advisor collector inventory.
  class FleetAdvisorSchemaObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a schema object in a Fleet Advisor collector inventory.
    member schema_id : ::String, "SchemaId"

    # The type of the schema object, as reported by the database engine.
    # Examples include the following:
    #
    # - `function`
    # - `trigger`
    # - `SYSTEM_TABLE`
    # - `QUEUE`
    member object_type : ::String, "ObjectType"

    # The number of objects in a schema object in a Fleet Advisor collector
    # inventory.
    member number_of_objects : ::Int64, "NumberOfObjects"

    # The number of lines of code in a schema object in a Fleet Advisor
    # collector inventory.
    member code_line_count : ::Int64, "CodeLineCount"

    # The size level of the code in a schema object in a Fleet Advisor
    # collector inventory.
    member code_size : ::Int64, "CodeSize"

    define_shape_methods
  end

  # Settings in JSON format for the source GCP MySQL endpoint.
  class GcpMySQLSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies a script to run immediately after DMS connects to the
    # endpoint. The migration task continues running regardless if the SQL
    # statement succeeds or fails.
    #
    # For this parameter, provide the code of the script itself, not the
    # name of a file containing the script.
    member after_connect_script : ::String, "AfterConnectScript"

    # Cleans and recreates table metadata information on the replication
    # instance when a mismatch occurs. For example, in a situation where
    # running an alter DDL on the table could result in different
    # information about the table cached in the replication instance.
    member clean_source_metadata_on_mismatch : ::Bool, "CleanSourceMetadataOnMismatch"

    # Database name for the endpoint. For a MySQL source or target endpoint,
    # don't explicitly specify the database using the `DatabaseName` request
    # parameter on either the `CreateEndpoint` or `ModifyEndpoint` API call.
    # Specifying `DatabaseName` when you create or modify a MySQL endpoint
    # replicates all the task tables to this single database. For MySQL
    # endpoints, you specify the database only when you specify the schema
    # in the table-mapping rules of the DMS task.
    member database_name : ::String, "DatabaseName"

    # Specifies how often to check the binary log for new changes/events
    # when the database is idle. The default is five seconds.
    #
    # Example: `eventsPollInterval=5;`
    #
    # In the example, DMS checks for changes in the binary logs every five
    # seconds.
    member events_poll_interval : ::Int32, "EventsPollInterval"

    # Specifies where to migrate source tables on the target, either to a
    # single database or multiple databases.
    #
    # Example: `targetDbType=MULTIPLE_DATABASES`
    member target_db_type : (AWS::DatabaseMigrationService::TargetDbType | ::String), "TargetDbType", converter: AWS::DatabaseMigrationService::Converters::TargetDbType

    # Specifies the maximum size (in KB) of any .csv file used to transfer
    # data to a MySQL-compatible database.
    #
    # Example: `maxFileSize=512`
    member max_file_size : ::Int32, "MaxFileSize"

    # Improves performance when loading data into the MySQL-compatible
    # target database. Specifies how many threads to use to load the data
    # into the MySQL-compatible target database. Setting a large number of
    # threads can have an adverse effect on database performance, because a
    # separate connection is required for each thread. The default is one.
    #
    # Example: `parallelLoadThreads=1`
    member parallel_load_threads : ::Int32, "ParallelLoadThreads"

    # Endpoint connection password.
    member password : ::String, "Password"

    # Endpoint TCP port.
    member port : ::Int32, "Port"

    # The MySQL host name.
    member server_name : ::String, "ServerName"

    # Specifies the time zone for the source MySQL database.
    #
    # Example: `serverTimezone=US/Pacific;`
    #
    # Note: Do not enclose time zones in single quotes.
    member server_timezone : ::String, "ServerTimezone"

    # Endpoint connection user name.
    member username : ::String, "Username"

    # The full Amazon Resource Name (ARN) of the IAM role that specifies DMS
    # as the trusted entity and grants the required permissions to access
    # the value in `SecretsManagerSecret.` The role must allow the
    # `iam:PassRole` action. `SecretsManagerSecret` has the value of the
    # Amazon Web Services Secrets Manager secret that allows access to the
    # MySQL endpoint.
    #
    # **Note:**
    #
    # You can specify one of two sets of values for these permissions. You
    # can specify the values for this setting and `SecretsManagerSecretId`.
    # Or you can specify clear-text values for `UserName`, `Password`,
    # `ServerName`, and `Port`. You can't specify both. For more information
    # on creating this `SecretsManagerSecret` and the
    # `SecretsManagerAccessRoleArn` and `SecretsManagerSecretId` required to
    # access it, see [Using secrets to access Database Migration Service
    # resources](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#security-iam-secretsmanager)
    # in the Database Migration Service User Guide.
    member secrets_manager_access_role_arn : ::String, "SecretsManagerAccessRoleArn"

    # The full ARN, partial ARN, or friendly name of the
    # `SecretsManagerSecret` that contains the MySQL endpoint connection
    # details.
    member secrets_manager_secret_id : ::String, "SecretsManagerSecretId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " after_connect_script="
      @after_connect_script.inspect(io)
      io << ", clean_source_metadata_on_mismatch="
      @clean_source_metadata_on_mismatch.inspect(io)
      io << ", database_name="
      @database_name.inspect(io)
      io << ", events_poll_interval="
      @events_poll_interval.inspect(io)
      io << ", target_db_type="
      @target_db_type.inspect(io)
      io << ", max_file_size="
      @max_file_size.inspect(io)
      io << ", parallel_load_threads="
      @parallel_load_threads.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", port="
      @port.inspect(io)
      io << ", server_name="
      @server_name.inspect(io)
      io << ", server_timezone="
      @server_timezone.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", secrets_manager_access_role_arn="
      @secrets_manager_access_role_arn.inspect(io)
      io << ", secrets_manager_secret_id="
      @secrets_manager_secret_id.inspect(io)
      io << ">"
    end
  end

  class GetTargetSelectionRulesMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # A JSON string that contains the source selection rules to convert into
    # their target counterparts. For the selection rule format and examples,
    # see [Selection rules in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-selection-rules.html).
    #
    # Usage:
    #
    # - Accepts only source selection rules, where `server-name` in the
    #   object locator matches the source data provider.
    # - Supports only `explicit` rule actions.
    # - Does not support `category-name` in the object locator.
    # - Up to 10 rules are allowed.
    member selection_rules : ::String, "SelectionRules", required: true

    define_shape_methods
  end

  class GetTargetSelectionRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON string representing the counterpart selection rules in the
    # target.
    member target_selection_rules : ::String, "TargetSelectionRules"

    define_shape_methods
  end

  # Provides information that defines an IBM Db2 LUW endpoint.
  class IBMDb2Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Database name for the endpoint.
    member database_name : ::String, "DatabaseName"

    # Endpoint connection password.
    member password : ::String, "Password"

    # Endpoint TCP port. The default value is 50000.
    member port : ::Int32, "Port"

    # Fully qualified domain name of the endpoint.
    member server_name : ::String, "ServerName"

    # Enables ongoing replication (CDC) as a BOOLEAN value. The default is
    # true.
    member set_data_capture_changes : ::Bool, "SetDataCaptureChanges"

    # For ongoing replication (CDC), use CurrentLSN to specify a log
    # sequence number (LSN) where you want the replication to start.
    member current_lsn : ::String, "CurrentLsn"

    # Maximum number of bytes per read, as a NUMBER value. The default is 64
    # KB.
    member max_k_bytes_per_read : ::Int32, "MaxKBytesPerRead"

    # Endpoint connection user name.
    member username : ::String, "Username"

    # The full Amazon Resource Name (ARN) of the IAM role that specifies DMS
    # as the trusted entity and grants the required permissions to access
    # the value in `SecretsManagerSecret`. The role must allow the
    # `iam:PassRole` action. `SecretsManagerSecret` has the value of the
    # Amazon Web Services Secrets Manager secret that allows access to the
    # Db2 LUW endpoint.
    #
    # **Note:**
    #
    # You can specify one of two sets of values for these permissions. You
    # can specify the values for this setting and `SecretsManagerSecretId`.
    # Or you can specify clear-text values for `UserName`, `Password`,
    # `ServerName`, and `Port`. You can't specify both. For more information
    # on creating this `SecretsManagerSecret` and the
    # `SecretsManagerAccessRoleArn` and `SecretsManagerSecretId` required to
    # access it, see [Using secrets to access Database Migration Service
    # resources](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#security-iam-secretsmanager)
    # in the *Database Migration Service User Guide*.
    member secrets_manager_access_role_arn : ::String, "SecretsManagerAccessRoleArn"

    # The full ARN, partial ARN, or friendly name of the
    # `SecretsManagerSecret` that contains the Db2 LUW endpoint connection
    # details.
    member secrets_manager_secret_id : ::String, "SecretsManagerSecretId"

    # The amount of time (in milliseconds) before DMS times out operations
    # performed by DMS on the Db2 target. The default value is 1200 (20
    # minutes).
    member load_timeout : ::Int32, "LoadTimeout"

    # The size (in KB) of the in-memory file write buffer used when
    # generating .csv files on the local disk on the DMS replication
    # instance. The default value is 1024 (1 MB).
    member write_buffer_size : ::Int32, "WriteBufferSize"

    # Specifies the maximum size (in KB) of .csv files used to transfer data
    # to Db2 LUW.
    member max_file_size : ::Int32, "MaxFileSize"

    # If true, DMS saves any .csv files to the Db2 LUW target that were used
    # to replicate data. DMS uses these files for analysis and
    # troubleshooting.
    #
    # The default value is false.
    member keep_csv_files : ::Bool, "KeepCsvFiles"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " database_name="
      @database_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", port="
      @port.inspect(io)
      io << ", server_name="
      @server_name.inspect(io)
      io << ", set_data_capture_changes="
      @set_data_capture_changes.inspect(io)
      io << ", current_lsn="
      @current_lsn.inspect(io)
      io << ", max_k_bytes_per_read="
      @max_k_bytes_per_read.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", secrets_manager_access_role_arn="
      @secrets_manager_access_role_arn.inspect(io)
      io << ", secrets_manager_secret_id="
      @secrets_manager_secret_id.inspect(io)
      io << ", load_timeout="
      @load_timeout.inspect(io)
      io << ", write_buffer_size="
      @write_buffer_size.inspect(io)
      io << ", max_file_size="
      @max_file_size.inspect(io)
      io << ", keep_csv_files="
      @keep_csv_files.inspect(io)
      io << ">"
    end
  end

  # Provides information about an IBM DB2 LUW data provider.
  class IbmDb2LuwDataProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the DB2 LUW server.
    member server_name : ::String, "ServerName"

    # The port value for the DB2 LUW data provider.
    member port : ::Int32, "Port"

    # The database name on the DB2 LUW data provider.
    member database_name : ::String, "DatabaseName"

    # The SSL mode used to connect to the DB2 LUW data provider. The default
    # value is `none`. Valid Values: `none` and `verify-ca`.
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # The Amazon Resource Name (ARN) of the certificate used for SSL
    # connection.
    member certificate_arn : ::String, "CertificateArn"

    # The encryption algorithm used for securing the connection to the IBM
    # DB2 LUW database server. You can provide an integer value
    # corresponding to a specific encryption algorithm, or leave this
    # parameter empty to use the default behavior.
    member encryption_algorithm : ::Int32, "EncryptionAlgorithm"

    # The security mechanism used for authenticating the connection to the
    # IBM DB2 LUW database server. You can provide an integer value
    # corresponding to a specific security mechanism, or leave this
    # parameter empty to use the default behavior.
    member security_mechanism : ::Int32, "SecurityMechanism"

    # The path for the Amazon S3 bucket that the application uses for
    # accessing the user-defined schema.
    member s3_path : ::String, "S3Path"

    # The ARN for the role the application uses to access its Amazon S3
    # bucket.
    member s3_access_role_arn : ::String, "S3AccessRoleArn"

    define_shape_methods
  end

  # Provides information about an IBM DB2 for z/OS data provider.
  class IbmDb2zOsDataProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the DB2 for z/OS server.
    member server_name : ::String, "ServerName"

    # The port value for the DB2 for z/OS data provider.
    member port : ::Int32, "Port"

    # The database name on the DB2 for z/OS data provider.
    member database_name : ::String, "DatabaseName"

    # The SSL mode used to connect to the DB2 for z/OS data provider. The
    # default value is `none`. Valid Values: `none` and `verify-ca`.
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # The Amazon Resource Name (ARN) of the certificate used for SSL
    # connection.
    member certificate_arn : ::String, "CertificateArn"

    # The path for the Amazon S3 bucket that the application uses for
    # accessing the user-defined schema.
    member s3_path : ::String, "S3Path"

    # The ARN for the role the application uses to access its Amazon S3
    # bucket.
    member s3_access_role_arn : ::String, "S3AccessRoleArn"

    define_shape_methods
  end

  class ImportCertificateMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A customer-assigned name for the certificate. Identifiers must begin
    # with a letter and must contain only ASCII letters, digits, and
    # hyphens. They can't end with a hyphen or contain two consecutive
    # hyphens.
    member certificate_identifier : ::String, "CertificateIdentifier", required: true

    # The contents of a `.pem` file, which contains an X.509 certificate.
    member certificate_pem : ::String, "CertificatePem"

    # The location of an imported Oracle Wallet certificate for use with
    # SSL. Provide the name of a `.sso` file using the `fileb://` prefix.
    # You can't provide the certificate inline.
    #
    # Example: `filebase64("${path.root}/rds-ca-2019-root.sso")`
    member certificate_wallet : ::Bytes, "CertificateWallet", converter: AWS::JSON::Base64Converter

    # The tags associated with the certificate.
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags"

    # An KMS key identifier that is used to encrypt the certificate.
    #
    # If you don't specify a value for the `KmsKeyId` parameter, then DMS
    # uses your default encryption key.
    #
    # KMS creates the default encryption key for your Amazon Web Services
    # account. Your Amazon Web Services account has a different default
    # encryption key for each Amazon Web Services Region.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate_identifier="
      @certificate_identifier.inspect(io)
      io << ", certificate_pem="
      io << "[REDACTED]"
      io << ", certificate_wallet="
      @certificate_wallet.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ">"
    end
  end

  class ImportCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The certificate to be uploaded.
    member certificate : AWS::DatabaseMigrationService::Certificate, "Certificate"

    define_shape_methods
  end

  # Provides information that defines an instance profile.
  class InstanceProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # instance profile.
    member instance_profile_arn : ::String, "InstanceProfileArn"

    # The Availability Zone where the instance profile runs.
    member availability_zone : ::String, "AvailabilityZone"

    # The Amazon Resource Name (ARN) of the KMS key that is used to encrypt
    # the connection parameters for the instance profile.
    #
    # If you don't specify a value for the `KmsKeyArn` parameter, then DMS
    # uses an Amazon Web Services owned encryption key to encrypt your
    # resources.
    member kms_key_arn : ::String, "KmsKeyArn"

    # Specifies the accessibility options for the instance profile. A value
    # of `true` represents an instance profile with a public IP address. A
    # value of `false` represents an instance profile with a private IP
    # address. The default value is `true`.
    member publicly_accessible : ::Bool, "PubliclyAccessible"

    # Specifies the network type for the instance profile. A value of `IPV4`
    # represents an instance profile with IPv4 network type and only
    # supports IPv4 addressing. A value of `IPV6` represents an instance
    # profile with IPv6 network type and only supports IPv6 addressing. A
    # value of `DUAL` represents an instance profile with dual network type
    # that supports IPv4 and IPv6 addressing.
    member network_type : ::String, "NetworkType"

    # The user-friendly name for the instance profile.
    member instance_profile_name : ::String, "InstanceProfileName"

    # A description of the instance profile. Descriptions can have up to 31
    # characters. A description can contain only ASCII letters, digits, and
    # hyphens ('-'). Also, it can't end with a hyphen or contain two
    # consecutive hyphens, and can only begin with a letter.
    member description : ::String, "Description"

    # The time the instance profile was created.
    member instance_profile_creation_time : ::Time, "InstanceProfileCreationTime", converter: AWS::JSON::DateTimeStringConverter

    # The identifier of the subnet group that is associated with the
    # instance profile.
    member subnet_group_identifier : ::String, "SubnetGroupIdentifier"

    # The VPC security groups that are used with the instance profile. The
    # VPC security group must work with the VPC containing the instance
    # profile.
    member vpc_security_groups : ::Array(::String), "VpcSecurityGroups"

    define_shape_methods
  end

  struct InsufficientResourceCapacityFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There are not enough resources allocated to the database migration.
  class InsufficientResourceCapacityFault < ServiceError
    json_error InsufficientResourceCapacityFaultPayload, message: message, message_key: "message"
  end

  struct InvalidCertificateFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The certificate was not valid.
  class InvalidCertificateFault < ServiceError
    json_error InvalidCertificateFaultPayload, message: message, message_key: "message"
  end

  struct InvalidOperationFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The action or operation requested isn't valid.
  class InvalidOperationFault < ServiceError
    json_error InvalidOperationFaultPayload, message: message, message_key: "message"
  end

  struct InvalidResourceStateFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource is in a state that prevents it from being used for database
  # migration.
  class InvalidResourceStateFault < ServiceError
    json_error InvalidResourceStateFaultPayload, message: message, message_key: "message"
  end

  struct InvalidSubnetPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The subnet provided isn't valid.
  class InvalidSubnet < ServiceError
    json_error InvalidSubnetPayload, message: message, message_key: "message"
  end

  # Describes a Fleet Advisor collector inventory.
  class InventoryData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of databases in the Fleet Advisor collector inventory.
    member number_of_databases : ::Int32, "NumberOfDatabases"

    # The number of schemas in the Fleet Advisor collector inventory.
    member number_of_schemas : ::Int32, "NumberOfSchemas"

    define_shape_methods
  end

  struct KMSAccessDeniedFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The ciphertext references a key that doesn't exist or that the DMS
  # account doesn't have access to.
  class KMSAccessDeniedFault < ServiceError
    json_error KMSAccessDeniedFaultPayload, message: message, message_key: "message"
  end

  struct KMSDisabledFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified KMS key isn't enabled.
  class KMSDisabledFault < ServiceError
    json_error KMSDisabledFaultPayload, message: message, message_key: "message"
  end

  struct KMSFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An Key Management Service (KMS) error is preventing access to KMS.
  class KMSFault < ServiceError
    json_error KMSFaultPayload, message: message, message_key: "message"
  end

  struct KMSInvalidStateFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The state of the specified KMS resource isn't valid for this request.
  class KMSInvalidStateFault < ServiceError
    json_error KMSInvalidStateFaultPayload, message: message, message_key: "message"
  end

  struct KMSKeyNotAccessibleFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # DMS cannot access the KMS key.
  class KMSKeyNotAccessibleFault < ServiceError
    json_error KMSKeyNotAccessibleFaultPayload, message: message, message_key: "message"
  end

  struct KMSNotFoundFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified KMS entity or resource can't be found.
  class KMSNotFoundFault < ServiceError
    json_error KMSNotFoundFaultPayload, message: message, message_key: "message"
  end

  struct KMSThrottlingFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This request triggered KMS request throttling.
  class KMSThrottlingFault < ServiceError
    json_error KMSThrottlingFaultPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::KafkaSaslMechanism, KafkaSaslMechanism,
    {ScramSha512, "scram-sha-512", ""},
    {Plain, "plain", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::KafkaSecurityProtocol, KafkaSecurityProtocol,
    {Plaintext, "plaintext", ""},
    {SslAuthentication, "ssl-authentication", ""},
    {SslEncryption, "ssl-encryption", ""},
    {SaslSsl, "sasl-ssl", ""},
  )

  # Provides information that describes an Apache Kafka endpoint. This
  # information includes the output format of records applied to the
  # endpoint and details of transaction and control table data information.
  class KafkaSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A comma-separated list of one or more broker locations in your Kafka
    # cluster that host your Kafka instance. Specify each broker location in
    # the form `broker-hostname-or-ip:port`. For example,
    # `"ec2-12-345-678-901.compute-1.amazonaws.com:2345"`. For more
    # information and examples of specifying a list of broker locations, see
    # [Using Apache Kafka as a target for Database Migration
    # Service](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.Kafka.html)
    # in the *Database Migration Service User Guide*.
    member broker : ::String, "Broker"

    # The topic to which you migrate the data. If you don't specify a topic,
    # DMS specifies `"kafka-default-topic"` as the migration topic.
    member topic : ::String, "Topic"

    # The output format for the records created on the endpoint. The message
    # format is `JSON` (default) or `JSON_UNFORMATTED` (a single line with
    # no tab).
    member message_format : (AWS::DatabaseMigrationService::MessageFormatValue | ::String), "MessageFormat", converter: AWS::DatabaseMigrationService::Converters::MessageFormatValue

    # Provides detailed transaction information from the source database.
    # This information includes a commit timestamp, a log position, and
    # values for `transaction_id`, previous `transaction_id`, and
    # `transaction_record_id` (the record offset within a transaction). The
    # default is `false`.
    member include_transaction_details : ::Bool, "IncludeTransactionDetails"

    # Shows the partition value within the Kafka message output unless the
    # partition type is `schema-table-type`. The default is `false`.
    member include_partition_value : ::Bool, "IncludePartitionValue"

    # Prefixes schema and table names to partition values, when the
    # partition type is `primary-key-type`. Doing this increases data
    # distribution among Kafka partitions. For example, suppose that a
    # SysBench schema has thousands of tables and each table has only
    # limited range for a primary key. In this case, the same primary key is
    # sent from thousands of tables to the same partition, which causes
    # throttling. The default is `false`.
    member partition_include_schema_table : ::Bool, "PartitionIncludeSchemaTable"

    # Includes any data definition language (DDL) operations that change the
    # table in the control data, such as `rename-table`, `drop-table`,
    # `add-column`, `drop-column`, and `rename-column`. The default is
    # `false`.
    member include_table_alter_operations : ::Bool, "IncludeTableAlterOperations"

    # Shows detailed control information for table definition, column
    # definition, and table and column changes in the Kafka message output.
    # The default is `false`.
    member include_control_details : ::Bool, "IncludeControlDetails"

    # The maximum size in bytes for records created on the endpoint The
    # default is 1,000,000.
    member message_max_bytes : ::Int32, "MessageMaxBytes"

    # Include NULL and empty columns for records migrated to the endpoint.
    # The default is `false`.
    member include_null_and_empty : ::Bool, "IncludeNullAndEmpty"

    # Set secure connection to a Kafka target endpoint using Transport Layer
    # Security (TLS). Options include `ssl-encryption`,
    # `ssl-authentication`, and `sasl-ssl`. `sasl-ssl` requires
    # `SaslUsername` and `SaslPassword`.
    member security_protocol : (AWS::DatabaseMigrationService::KafkaSecurityProtocol | ::String), "SecurityProtocol", converter: AWS::DatabaseMigrationService::Converters::KafkaSecurityProtocol

    # The Amazon Resource Name (ARN) of the client certificate used to
    # securely connect to a Kafka target endpoint.
    member ssl_client_certificate_arn : ::String, "SslClientCertificateArn"

    # The Amazon Resource Name (ARN) for the client private key used to
    # securely connect to a Kafka target endpoint.
    member ssl_client_key_arn : ::String, "SslClientKeyArn"

    # The password for the client private key used to securely connect to a
    # Kafka target endpoint.
    member ssl_client_key_password : ::String, "SslClientKeyPassword"

    # The Amazon Resource Name (ARN) for the private certificate authority
    # (CA) cert that DMS uses to securely connect to your Kafka target
    # endpoint.
    member ssl_ca_certificate_arn : ::String, "SslCaCertificateArn"

    # The secure user name you created when you first set up your MSK
    # cluster to validate a client identity and make an encrypted connection
    # between server and client using SASL-SSL authentication.
    member sasl_username : ::String, "SaslUsername"

    # The secure password you created when you first set up your MSK cluster
    # to validate a client identity and make an encrypted connection between
    # server and client using SASL-SSL authentication.
    member sasl_password : ::String, "SaslPassword"

    # Set this optional parameter to `true` to avoid adding a '0x' prefix to
    # raw data in hexadecimal format. For example, by default, DMS adds a
    # '0x' prefix to the LOB column type in hexadecimal format moving from
    # an Oracle source to a Kafka target. Use the `NoHexPrefix` endpoint
    # setting to enable migration of RAW data type columns without adding
    # the '0x' prefix.
    member no_hex_prefix : ::Bool, "NoHexPrefix"

    # For SASL/SSL authentication, DMS supports the `SCRAM-SHA-512`
    # mechanism by default. DMS versions 3.5.0 and later also support the
    # `PLAIN` mechanism. To use the `PLAIN` mechanism, set this parameter to
    # `PLAIN.`
    member sasl_mechanism : (AWS::DatabaseMigrationService::KafkaSaslMechanism | ::String), "SaslMechanism", converter: AWS::DatabaseMigrationService::Converters::KafkaSaslMechanism

    # Sets hostname verification for the certificate. This setting is
    # supported in DMS version 3.5.1 and later.
    member ssl_endpoint_identification_algorithm : (AWS::DatabaseMigrationService::KafkaSslEndpointIdentificationAlgorithm | ::String), "SslEndpointIdentificationAlgorithm", converter: AWS::DatabaseMigrationService::Converters::KafkaSslEndpointIdentificationAlgorithm

    # Specifies using the large integer value with Kafka.
    member use_large_integer_value : ::Bool, "UseLargeIntegerValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " broker="
      @broker.inspect(io)
      io << ", topic="
      @topic.inspect(io)
      io << ", message_format="
      @message_format.inspect(io)
      io << ", include_transaction_details="
      @include_transaction_details.inspect(io)
      io << ", include_partition_value="
      @include_partition_value.inspect(io)
      io << ", partition_include_schema_table="
      @partition_include_schema_table.inspect(io)
      io << ", include_table_alter_operations="
      @include_table_alter_operations.inspect(io)
      io << ", include_control_details="
      @include_control_details.inspect(io)
      io << ", message_max_bytes="
      @message_max_bytes.inspect(io)
      io << ", include_null_and_empty="
      @include_null_and_empty.inspect(io)
      io << ", security_protocol="
      @security_protocol.inspect(io)
      io << ", ssl_client_certificate_arn="
      @ssl_client_certificate_arn.inspect(io)
      io << ", ssl_client_key_arn="
      @ssl_client_key_arn.inspect(io)
      io << ", ssl_client_key_password="
      io << "[REDACTED]"
      io << ", ssl_ca_certificate_arn="
      @ssl_ca_certificate_arn.inspect(io)
      io << ", sasl_username="
      @sasl_username.inspect(io)
      io << ", sasl_password="
      io << "[REDACTED]"
      io << ", no_hex_prefix="
      @no_hex_prefix.inspect(io)
      io << ", sasl_mechanism="
      @sasl_mechanism.inspect(io)
      io << ", ssl_endpoint_identification_algorithm="
      @ssl_endpoint_identification_algorithm.inspect(io)
      io << ", use_large_integer_value="
      @use_large_integer_value.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::KafkaSslEndpointIdentificationAlgorithm, KafkaSslEndpointIdentificationAlgorithm,
    {None, "none", ""},
    {Https, "https", ""},
  )

  # Specifies the settings required for kerberos authentication when
  # creating the replication instance.
  class KerberosAuthenticationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the ID of the secret that stores the key cache file required
    # for kerberos authentication.
    member key_cache_secret_id : ::String, "KeyCacheSecretId"

    # Specifies the Amazon Resource Name (ARN) of the IAM role that grants
    # Amazon Web Services DMS access to the secret containing key cache file
    # for the kerberos authentication.
    member key_cache_secret_iam_arn : ::String, "KeyCacheSecretIamArn"

    # Specifies the contents of krb5 configuration file required for
    # kerberos authentication.
    member krb5_file_contents : ::String, "Krb5FileContents"

    define_shape_methods
  end

  # Provides information that describes an Amazon Kinesis Data Stream
  # endpoint. This information includes the output format of records applied
  # to the endpoint and details of transaction and control table data
  # information.
  class KinesisSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the Amazon Kinesis Data Streams
    # endpoint.
    member stream_arn : ::String, "StreamArn"

    # The output format for the records created on the endpoint. The message
    # format is `JSON` (default) or `JSON_UNFORMATTED` (a single line with
    # no tab).
    member message_format : (AWS::DatabaseMigrationService::MessageFormatValue | ::String), "MessageFormat", converter: AWS::DatabaseMigrationService::Converters::MessageFormatValue

    # The Amazon Resource Name (ARN) for the IAM role that DMS uses to write
    # to the Kinesis data stream. The role must allow the `iam:PassRole`
    # action.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # Provides detailed transaction information from the source database.
    # This information includes a commit timestamp, a log position, and
    # values for `transaction_id`, previous `transaction_id`, and
    # `transaction_record_id` (the record offset within a transaction). The
    # default is `false`.
    member include_transaction_details : ::Bool, "IncludeTransactionDetails"

    # Shows the partition value within the Kinesis message output, unless
    # the partition type is `schema-table-type`. The default is `false`.
    member include_partition_value : ::Bool, "IncludePartitionValue"

    # Prefixes schema and table names to partition values, when the
    # partition type is `primary-key-type`. Doing this increases data
    # distribution among Kinesis shards. For example, suppose that a
    # SysBench schema has thousands of tables and each table has only
    # limited range for a primary key. In this case, the same primary key is
    # sent from thousands of tables to the same shard, which causes
    # throttling. The default is `false`.
    member partition_include_schema_table : ::Bool, "PartitionIncludeSchemaTable"

    # Includes any data definition language (DDL) operations that change the
    # table in the control data, such as `rename-table`, `drop-table`,
    # `add-column`, `drop-column`, and `rename-column`. The default is
    # `false`.
    member include_table_alter_operations : ::Bool, "IncludeTableAlterOperations"

    # Shows detailed control information for table definition, column
    # definition, and table and column changes in the Kinesis message
    # output. The default is `false`.
    member include_control_details : ::Bool, "IncludeControlDetails"

    # Include NULL and empty columns for records migrated to the endpoint.
    # The default is `false`.
    member include_null_and_empty : ::Bool, "IncludeNullAndEmpty"

    # Set this optional parameter to `true` to avoid adding a '0x' prefix to
    # raw data in hexadecimal format. For example, by default, DMS adds a
    # '0x' prefix to the LOB column type in hexadecimal format moving from
    # an Oracle source to an Amazon Kinesis target. Use the `NoHexPrefix`
    # endpoint setting to enable migration of RAW data type columns without
    # adding the '0x' prefix.
    member no_hex_prefix : ::Bool, "NoHexPrefix"

    # Specifies using the large integer value with Kinesis.
    member use_large_integer_value : ::Bool, "UseLargeIntegerValue"

    define_shape_methods
  end

  # Provides information that defines a Lakehouse endpoint. This endpoint
  # type is used for zero-ETL integrations with Lakehouse data warehouses.
  class LakehouseSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lakehouse resource that serves
    # as the target for this endpoint.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  # Provides information about the limitations of target Amazon Web Services
  # engines.
  #
  # Your source database might include features that the target Amazon Web
  # Services engine doesn't support. Fleet Advisor lists these features as
  # limitations. You should consider these limitations during database
  # migration. For each limitation, Fleet Advisor recommends an action that
  # you can take to address or avoid this limitation.
  class Limitation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the source database.
    member database_id : ::String, "DatabaseId"

    # The name of the target engine that Fleet Advisor should use in the
    # target engine recommendation. Valid values include
    # `"rds-aurora-mysql"`, `"rds-aurora-postgresql"`, `"rds-mysql"`,
    # `"rds-oracle"`, `"rds-sql-server"`, and `"rds-postgresql"`.
    member engine_name : ::String, "EngineName"

    # The name of the limitation. Describes unsupported database features,
    # migration action items, and other limitations.
    member name : ::String, "Name"

    # A description of the limitation. Provides additional information about
    # the limitation, and includes recommended actions that you can take to
    # address or avoid this limitation.
    member description : ::String, "Description"

    # The impact of the limitation. You can use this parameter to prioritize
    # limitations that you want to address. Valid values include
    # `"Blocker"`, `"High"`, `"Medium"`, and `"Low"`.
    member impact : ::String, "Impact"

    # The type of the limitation, such as action required, upgrade required,
    # and limited feature.
    member type_ : ::String, "Type"

    define_shape_methods
  end

  class ListTagsForResourceMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) string that uniquely identifies the DMS
    # resource to list tags for. This returns a list of keys (names of tags)
    # created for the resource and their associated tag values.
    member resource_arn : ::String, "ResourceArn"

    # List of ARNs that identify multiple DMS resources that you want to
    # list tags for. This returns a list of keys (tag names) and their
    # associated tag values. It also returns each tag's associated
    # `ResourceArn` value, which is the ARN of the resource for which each
    # listed tag is created.
    member resource_arn_list : ::Array(::String), "ResourceArnList"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags for the resource.
    member tag_list : ::Array(AWS::DatabaseMigrationService::Tag), "TagList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::LongVarcharMappingType, LongVarcharMappingType,
    {Wstring, "wstring", ""},
    {Clob, "clob", ""},
    {Nclob, "nclob", ""},
  )

  # Provides information that defines a MariaDB data provider.
  class MariaDbDataProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the MariaDB server.
    member server_name : ::String, "ServerName"

    # The port value for the MariaDB data provider
    member port : ::Int32, "Port"

    # The SSL mode used to connect to the MariaDB data provider. The default
    # value is `none`.
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # The Amazon Resource Name (ARN) of the certificate used for SSL
    # connection.
    member certificate_arn : ::String, "CertificateArn"

    # The path for the Amazon S3 bucket that the application uses for
    # accessing the user-defined schema.
    member s3_path : ::String, "S3Path"

    # The ARN for the role the application uses to access its Amazon S3
    # bucket.
    member s3_access_role_arn : ::String, "S3AccessRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::MessageFormatValue, MessageFormatValue,
    {Json, "json", ""},
    {JsonUnformatted, "json-unformatted", ""},
  )

  # The properties of the metadata model.
  module MetadataModelProperties
    module Readers
      define_variant_readers(
        {as_statement_properties, Variants::StatementProperties, AWS::DatabaseMigrationService::StatementProperties},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The properties of the SQL statement.
      class StatementProperties
        getter value : AWS::DatabaseMigrationService::StatementProperties

        def initialize(@value : AWS::DatabaseMigrationService::StatementProperties)
        end

        include Readers
        override_variant_reader(as_statement_properties, AWS::DatabaseMigrationService::StatementProperties)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DatabaseMigrationService::StatementProperties.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StatementProperties | Unknown

    define_variant_factories(
      {statement_properties, StatementProperties, AWS::DatabaseMigrationService::StatementProperties},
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
                 when "StatementProperties" then Variants::StatementProperties.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MetadataModelProperties",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MetadataModelProperties",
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
              in Variants::StatementProperties then "StatementProperties"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DatabaseMigrationService::MetadataModelProperties::Unknown"))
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
        pull.read_array { arr << ::AWS::DatabaseMigrationService::MetadataModelProperties.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DatabaseMigrationService::MetadataModelProperties.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DatabaseMigrationService::MetadataModelProperties.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DatabaseMigrationService::MetadataModelProperties.to_json(__v, json) } }
        end
      end
    end
  end

  # A reference to a metadata model, including its name and selection rules
  # for location identification.
  class MetadataModelReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the metadata model.
    member metadata_model_name : ::String, "MetadataModelName"

    # A JSON string that identifies this metadata model in the metadata
    # tree. For the selection rule format, see [Selection rules in DMS
    # Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-selection-rules.html).
    #
    # Usage:
    #
    # - You can pass this value as the `SelectionRules` parameter to any
    #   operation that accepts selection rules, such as
    #   `DescribeMetadataModel`, `StartMetadataModelConversion`, and others.
    member selection_rules : ::String, "SelectionRules"

    define_shape_methods
  end

  # Provides information that defines a Microsoft SQL Server endpoint.
  class MicrosoftSQLServerSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Endpoint TCP port.
    member port : ::Int32, "Port"

    # The maximum size of the packets (in bytes) used to transfer data using
    # BCP.
    member bcp_packet_size : ::Int32, "BcpPacketSize"

    # Database name for the endpoint.
    member database_name : ::String, "DatabaseName"

    # Specifies a file group for the DMS internal tables. When the
    # replication task starts, all the internal DMS control tables (awsdms_
    # apply_exception, awsdms_apply, awsdms_changes) are created for the
    # specified file group.
    member control_tables_file_group : ::String, "ControlTablesFileGroup"

    # Endpoint connection password.
    member password : ::String, "Password"

    # Cleans and recreates table metadata information on the replication
    # instance when a mismatch occurs. An example is a situation where
    # running an alter DDL statement on a table might result in different
    # information about the table cached in the replication instance.
    member query_single_always_on_node : ::Bool, "QuerySingleAlwaysOnNode"

    # When this attribute is set to `Y`, DMS only reads changes from
    # transaction log backups and doesn't read from the active transaction
    # log file during ongoing replication. Setting this parameter to `Y`
    # enables you to control active transaction log file growth during full
    # load and ongoing replication tasks. However, it can add some source
    # latency to ongoing replication.
    member read_backup_only : ::Bool, "ReadBackupOnly"

    # Use this attribute to minimize the need to access the backup log and
    # enable DMS to prevent truncation using one of the following two
    # methods.
    #
    # *Start transactions in the database:* This is the default method. When
    # this method is used, DMS prevents TLOG truncation by mimicking a
    # transaction in the database. As long as such a transaction is open,
    # changes that appear after the transaction started aren't truncated. If
    # you need Microsoft Replication to be enabled in your database, then
    # you must choose this method.
    #
    # *Exclusively use sp_repldone within a single task*: When this method
    # is used, DMS reads the changes and then uses sp_repldone to mark the
    # TLOG transactions as ready for truncation. Although this method
    # doesn't involve any transactional activities, it can only be used when
    # Microsoft Replication isn't running. Also, when using this method,
    # only one DMS task can access the database at any given time.
    # Therefore, if you need to run parallel DMS tasks against the same
    # database, use the default method.
    member safeguard_policy : (AWS::DatabaseMigrationService::SafeguardPolicy | ::String), "SafeguardPolicy", converter: AWS::DatabaseMigrationService::Converters::SafeguardPolicy

    # Fully qualified domain name of the endpoint. For an Amazon RDS SQL
    # Server instance, this is the output of
    # [DescribeDBInstances](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeDBInstances.html),
    # in the `Endpoint.Address` field.
    member server_name : ::String, "ServerName"

    # Endpoint connection user name.
    member username : ::String, "Username"

    # Use this to attribute to transfer data for full-load operations using
    # BCP. When the target table contains an identity column that does not
    # exist in the source table, you must disable the use BCP for loading
    # table option.
    member use_bcp_full_load : ::Bool, "UseBcpFullLoad"

    # When this attribute is set to `Y`, DMS processes third-party
    # transaction log backups if they are created in native format.
    member use_third_party_backup_device : ::Bool, "UseThirdPartyBackupDevice"

    # The full Amazon Resource Name (ARN) of the IAM role that specifies DMS
    # as the trusted entity and grants the required permissions to access
    # the value in `SecretsManagerSecret`. The role must allow the
    # `iam:PassRole` action. `SecretsManagerSecret` has the value of the
    # Amazon Web Services Secrets Manager secret that allows access to the
    # SQL Server endpoint.
    #
    # **Note:**
    #
    # You can specify one of two sets of values for these permissions. You
    # can specify the values for this setting and `SecretsManagerSecretId`.
    # Or you can specify clear-text values for `UserName`, `Password`,
    # `ServerName`, and `Port`. You can't specify both. For more information
    # on creating this `SecretsManagerSecret` and the
    # `SecretsManagerAccessRoleArn` and `SecretsManagerSecretId` required to
    # access it, see [Using secrets to access Database Migration Service
    # resources](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#security-iam-secretsmanager)
    # in the *Database Migration Service User Guide*.
    member secrets_manager_access_role_arn : ::String, "SecretsManagerAccessRoleArn"

    # The full ARN, partial ARN, or friendly name of the
    # `SecretsManagerSecret` that contains the SQL Server endpoint
    # connection details.
    member secrets_manager_secret_id : ::String, "SecretsManagerSecretId"

    # Use the `TrimSpaceInChar` source endpoint setting to right-trim data
    # on CHAR and NCHAR data types during migration. Setting
    # `TrimSpaceInChar` does not left-trim data. The default value is
    # `true`.
    member trim_space_in_char : ::Bool, "TrimSpaceInChar"

    # Indicates the mode used to fetch CDC data.
    member tlog_access_mode : (AWS::DatabaseMigrationService::TlogAccessMode | ::String), "TlogAccessMode", converter: AWS::DatabaseMigrationService::Converters::TlogAccessMode

    # Forces LOB lookup on inline LOB.
    member force_lob_lookup : ::Bool, "ForceLobLookup"

    # Specifies the authentication method to be used with Microsoft SQL
    # Server.
    member authentication_method : (AWS::DatabaseMigrationService::SqlServerAuthenticationMethod | ::String), "AuthenticationMethod", converter: AWS::DatabaseMigrationService::Converters::SqlServerAuthenticationMethod

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " port="
      @port.inspect(io)
      io << ", bcp_packet_size="
      @bcp_packet_size.inspect(io)
      io << ", database_name="
      @database_name.inspect(io)
      io << ", control_tables_file_group="
      @control_tables_file_group.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", query_single_always_on_node="
      @query_single_always_on_node.inspect(io)
      io << ", read_backup_only="
      @read_backup_only.inspect(io)
      io << ", safeguard_policy="
      @safeguard_policy.inspect(io)
      io << ", server_name="
      @server_name.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", use_bcp_full_load="
      @use_bcp_full_load.inspect(io)
      io << ", use_third_party_backup_device="
      @use_third_party_backup_device.inspect(io)
      io << ", secrets_manager_access_role_arn="
      @secrets_manager_access_role_arn.inspect(io)
      io << ", secrets_manager_secret_id="
      @secrets_manager_secret_id.inspect(io)
      io << ", trim_space_in_char="
      @trim_space_in_char.inspect(io)
      io << ", tlog_access_mode="
      @tlog_access_mode.inspect(io)
      io << ", force_lob_lookup="
      @force_lob_lookup.inspect(io)
      io << ", authentication_method="
      @authentication_method.inspect(io)
      io << ">"
    end
  end

  # Provides information that defines a Microsoft SQL Server data provider.
  class MicrosoftSqlServerDataProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Microsoft SQL Server server.
    member server_name : ::String, "ServerName"

    # The port value for the Microsoft SQL Server data provider.
    member port : ::Int32, "Port"

    # The database name on the Microsoft SQL Server data provider.
    member database_name : ::String, "DatabaseName"

    # The SSL mode used to connect to the Microsoft SQL Server data
    # provider. The default value is `none`.
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # The Amazon Resource Name (ARN) of the certificate used for SSL
    # connection.
    member certificate_arn : ::String, "CertificateArn"

    # The path for the Amazon S3 bucket that the application uses for
    # accessing the user-defined schema.
    member s3_path : ::String, "S3Path"

    # The ARN for the role the application uses to access its Amazon S3
    # bucket.
    member s3_access_role_arn : ::String, "S3AccessRoleArn"

    define_shape_methods
  end

  # Provides information that defines a migration project.
  class MigrationProject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the migration project.
    member migration_project_name : ::String, "MigrationProjectName"

    # The ARN string that uniquely identifies the migration project.
    member migration_project_arn : ::String, "MigrationProjectArn"

    # The time when the migration project was created.
    member migration_project_creation_time : ::Time, "MigrationProjectCreationTime", converter: AWS::JSON::DateTimeStringConverter

    # Information about the source data provider, including the name or ARN,
    # and Secrets Manager parameters.
    member source_data_provider_descriptors : ::Array(AWS::DatabaseMigrationService::DataProviderDescriptor), "SourceDataProviderDescriptors"

    # Information about the target data provider, including the name or ARN,
    # and Secrets Manager parameters.
    member target_data_provider_descriptors : ::Array(AWS::DatabaseMigrationService::DataProviderDescriptor), "TargetDataProviderDescriptors"

    # The Amazon Resource Name (ARN) of the instance profile for your
    # migration project.
    member instance_profile_arn : ::String, "InstanceProfileArn"

    # The name of the associated instance profile.
    member instance_profile_name : ::String, "InstanceProfileName"

    # The transformation rules for the migration project in JSON format.
    # Transformation rules let you customize how DMS Schema Conversion
    # converts your source database objects, including renaming, adding
    # prefixes or suffixes, and changing data types. For the transformation
    # rule format and examples, see [Transformation rules in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-transformation-rules.html).
    #
    # **Note:**
    #
    # Homogeneous data migrations do not support transformation rules.
    member transformation_rules : ::String, "TransformationRules"

    # A user-friendly description of the migration project.
    member description : ::String, "Description"

    # The schema conversion application attributes, including the Amazon S3
    # bucket name and Amazon S3 role ARN.
    member schema_conversion_application_attributes : AWS::DatabaseMigrationService::SCApplicationAttributes, "SchemaConversionApplicationAttributes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::MigrationTypeValue, MigrationTypeValue,
    {FullLoad, "full-load", ""},
    {Cdc, "cdc", ""},
    {FullLoadAndCdc, "full-load-and-cdc", ""},
  )

  class ModifyConversionConfigurationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # A JSON string that contains the schema conversion settings to update.
    # For the format and available settings, see [Specifying schema
    # conversion settings for migration
    # projects](https://docs.aws.amazon.com/dms/latest/userguide/schema-conversion-settings.html).
    #
    # Usage:
    #
    # - Include only the sections and keys to change. The operation merges
    #   supplied values with the existing configuration.
    member conversion_configuration : ::String, "ConversionConfiguration", required: true

    define_shape_methods
  end

  class ModifyConversionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name or Amazon Resource Name (ARN) of the modified configuration.
    member migration_project_identifier : ::String, "MigrationProjectIdentifier"

    define_shape_methods
  end

  class ModifyDataMigrationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier (name or ARN) of the data migration to modify.
    member data_migration_identifier : ::String, "DataMigrationIdentifier", required: true

    # The new name for the data migration.
    member data_migration_name : ::String, "DataMigrationName"

    # Whether to enable Cloudwatch logs for the data migration.
    member enable_cloudwatch_logs : ::Bool, "EnableCloudwatchLogs"

    # The new service access role ARN for the data migration.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # The new migration type for the data migration.
    member data_migration_type : (AWS::DatabaseMigrationService::MigrationTypeValue | ::String), "DataMigrationType", converter: AWS::DatabaseMigrationService::Converters::MigrationTypeValue

    # The new information about the source data provider for the data
    # migration.
    member source_data_settings : ::Array(AWS::DatabaseMigrationService::SourceDataSetting), "SourceDataSettings"

    # The new information about the target data provider for the data
    # migration.
    member target_data_settings : ::Array(AWS::DatabaseMigrationService::TargetDataSetting), "TargetDataSettings"

    # The number of parallel jobs that trigger parallel threads to unload
    # the tables from the source, and then load them to the target.
    member number_of_jobs : ::Int32, "NumberOfJobs"

    # A JSON-formatted string that defines what objects to include and
    # exclude from the migration.
    member selection_rules : ::String, "SelectionRules"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_migration_identifier="
      @data_migration_identifier.inspect(io)
      io << ", data_migration_name="
      @data_migration_name.inspect(io)
      io << ", enable_cloudwatch_logs="
      @enable_cloudwatch_logs.inspect(io)
      io << ", service_access_role_arn="
      @service_access_role_arn.inspect(io)
      io << ", data_migration_type="
      @data_migration_type.inspect(io)
      io << ", source_data_settings="
      @source_data_settings.inspect(io)
      io << ", target_data_settings="
      @target_data_settings.inspect(io)
      io << ", number_of_jobs="
      @number_of_jobs.inspect(io)
      io << ", selection_rules="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ModifyDataMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the modified data migration.
    member data_migration : AWS::DatabaseMigrationService::DataMigration, "DataMigration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_migration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ModifyDataProviderMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the data provider. Identifiers must begin with a
    # letter and must contain only ASCII letters, digits, and hyphens. They
    # can't end with a hyphen, or contain two consecutive hyphens.
    member data_provider_identifier : ::String, "DataProviderIdentifier", required: true

    # The name of the data provider.
    member data_provider_name : ::String, "DataProviderName"

    # A user-friendly description of the data provider.
    member description : ::String, "Description"

    # The type of database engine for the data provider.
    #
    # Valid values: `aurora`, `aurora-postgresql`, `db2`, `db2-zos`,
    # `docdb`, `mariadb`, `mongodb`, `mysql`, `oracle`, `postgres`,
    # `redshift`, `sqlserver`, and `sybase`. A value of `aurora` represents
    # Amazon Aurora MySQL-Compatible Edition.
    member engine : ::String, "Engine"

    # Indicates whether the data provider is virtual.
    member virtual : ::Bool, "Virtual"

    # If this attribute is Y, the current call to `ModifyDataProvider`
    # replaces all existing data provider settings with the exact settings
    # that you specify in this call. If this attribute is N, the current
    # call to `ModifyDataProvider` does two things:
    #
    # - It replaces any data provider settings that already exist with new
    #   values, for settings with the same names.
    # - It creates new data provider settings that you specify in the call,
    #   for settings with different names.
    member exact_settings : ::Bool, "ExactSettings"

    # The settings in JSON format for a data provider.
    member settings : AWS::DatabaseMigrationService::DataProviderSettings::Type, "Settings", converter: AWS::DatabaseMigrationService::DataProviderSettings

    define_shape_methods
  end

  class ModifyDataProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data provider that was modified.
    member data_provider : AWS::DatabaseMigrationService::DataProvider, "DataProvider"

    define_shape_methods
  end

  class ModifyEndpointMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # endpoint.
    member endpoint_arn : ::String, "EndpointArn", required: true

    # The database endpoint identifier. Identifiers must begin with a letter
    # and must contain only ASCII letters, digits, and hyphens. They can't
    # end with a hyphen or contain two consecutive hyphens.
    member endpoint_identifier : ::String, "EndpointIdentifier"

    # The type of endpoint. Valid values are `source` and `target`.
    member endpoint_type : (AWS::DatabaseMigrationService::ReplicationEndpointTypeValue | ::String), "EndpointType", converter: AWS::DatabaseMigrationService::Converters::ReplicationEndpointTypeValue

    # The database engine name. Valid values, depending on the EndpointType,
    # include `"mysql"`, `"oracle"`, `"postgres"`, `"mariadb"`, `"aurora"`,
    # `"aurora-postgresql"`, `"redshift"`, `"s3"`, `"db2"`, `"db2-zos"`,
    # `"azuredb"`, `"sybase"`, `"dynamodb"`, `"mongodb"`, `"kinesis"`,
    # `"kafka"`, `"elasticsearch"`, `"documentdb"`, `"sqlserver"`,
    # `"neptune"`, and `"babelfish"`.
    member engine_name : ::String, "EngineName"

    # The user name to be used to login to the endpoint database.
    member username : ::String, "Username"

    # The password to be used to login to the endpoint database.
    member password : ::String, "Password"

    # The name of the server where the endpoint database resides.
    member server_name : ::String, "ServerName"

    # The port used by the endpoint database.
    member port : ::Int32, "Port"

    # The name of the endpoint database. For a MySQL source or target
    # endpoint, do not specify DatabaseName.
    member database_name : ::String, "DatabaseName"

    # Additional attributes associated with the connection. To reset this
    # parameter, pass the empty string ("") as an argument.
    member extra_connection_attributes : ::String, "ExtraConnectionAttributes"

    # The Amazon Resource Name (ARN) of the certificate used for SSL
    # connection.
    member certificate_arn : ::String, "CertificateArn"

    # The SSL mode used to connect to the endpoint. The default value is
    # `none`.
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # The Amazon Resource Name (ARN) for the IAM role you want to use to
    # modify the endpoint. The role must allow the `iam:PassRole` action.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # The external table definition.
    member external_table_definition : ::String, "ExternalTableDefinition"

    # Settings in JSON format for the target Amazon DynamoDB endpoint. For
    # information about other available settings, see [Using Object Mapping
    # to Migrate Data to
    # DynamoDB](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.DynamoDB.html#CHAP_Target.DynamoDB.ObjectMapping)
    # in the *Database Migration Service User Guide.*
    member dynamo_db_settings : AWS::DatabaseMigrationService::DynamoDbSettings, "DynamoDbSettings"

    # Settings in JSON format for the target Amazon S3 endpoint. For more
    # information about the available settings, see [Extra Connection
    # Attributes When Using Amazon S3 as a Target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.S3.html#CHAP_Target.S3.Configuring)
    # in the *Database Migration Service User Guide.*
    member s3_settings : AWS::DatabaseMigrationService::S3Settings, "S3Settings"

    # The settings in JSON format for the DMS transfer type of source
    # endpoint.
    #
    # Attributes include the following:
    #
    # - serviceAccessRoleArn - The Amazon Resource Name (ARN) used by the
    #   service access IAM role. The role must allow the `iam:PassRole`
    #   action.
    # - BucketName - The name of the S3 bucket to use.
    #
    # Shorthand syntax for these settings is as follows:
    # `ServiceAccessRoleArn=string ,BucketName=string`
    #
    # JSON syntax for these settings is as follows: `{
    # "ServiceAccessRoleArn": "string", "BucketName": "string"}`
    member dms_transfer_settings : AWS::DatabaseMigrationService::DmsTransferSettings, "DmsTransferSettings"

    # Settings in JSON format for the source MongoDB endpoint. For more
    # information about the available settings, see the configuration
    # properties section in [Endpoint configuration settings when using
    # MongoDB as a source for Database Migration
    # Service](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.MongoDB.html#CHAP_Source.MongoDB.Configuration)
    # in the *Database Migration Service User Guide.*
    member mongo_db_settings : AWS::DatabaseMigrationService::MongoDbSettings, "MongoDbSettings"

    # Settings in JSON format for the target endpoint for Amazon Kinesis
    # Data Streams. For more information about the available settings, see
    # [Using object mapping to migrate data to a Kinesis data
    # stream](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.Kinesis.html#CHAP_Target.Kinesis.ObjectMapping)
    # in the *Database Migration Service User Guide.*
    member kinesis_settings : AWS::DatabaseMigrationService::KinesisSettings, "KinesisSettings"

    # Settings in JSON format for the target Apache Kafka endpoint. For more
    # information about the available settings, see [Using object mapping to
    # migrate data to a Kafka
    # topic](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.Kafka.html#CHAP_Target.Kafka.ObjectMapping)
    # in the *Database Migration Service User Guide.*
    member kafka_settings : AWS::DatabaseMigrationService::KafkaSettings, "KafkaSettings"

    # Settings in JSON format for the target OpenSearch endpoint. For more
    # information about the available settings, see [Extra Connection
    # Attributes When Using OpenSearch as a Target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.Elasticsearch.html#CHAP_Target.Elasticsearch.Configuration)
    # in the *Database Migration Service User Guide.*
    member elasticsearch_settings : AWS::DatabaseMigrationService::ElasticsearchSettings, "ElasticsearchSettings"

    # Settings in JSON format for the target Amazon Neptune endpoint. For
    # more information about the available settings, see [Specifying
    # graph-mapping rules using Gremlin and R2RML for Amazon Neptune as a
    # target](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.Neptune.html#CHAP_Target.Neptune.EndpointSettings)
    # in the *Database Migration Service User Guide.*
    member neptune_settings : AWS::DatabaseMigrationService::NeptuneSettings, "NeptuneSettings"

    member redshift_settings : AWS::DatabaseMigrationService::RedshiftSettings, "RedshiftSettings"

    # Settings in JSON format for the source and target PostgreSQL endpoint.
    # For information about other available settings, see [Extra connection
    # attributes when using PostgreSQL as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.PostgreSQL.html#CHAP_Source.PostgreSQL.ConnectionAttrib)
    # and [Extra connection attributes when using PostgreSQL as a target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.PostgreSQL.html#CHAP_Target.PostgreSQL.ConnectionAttrib)
    # in the *Database Migration Service User Guide.*
    member postgre_sql_settings : AWS::DatabaseMigrationService::PostgreSQLSettings, "PostgreSQLSettings"

    # Settings in JSON format for the source and target MySQL endpoint. For
    # information about other available settings, see [Extra connection
    # attributes when using MySQL as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.MySQL.html#CHAP_Source.MySQL.ConnectionAttrib)
    # and [Extra connection attributes when using a MySQL-compatible
    # database as a target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.MySQL.html#CHAP_Target.MySQL.ConnectionAttrib)
    # in the *Database Migration Service User Guide.*
    member my_sql_settings : AWS::DatabaseMigrationService::MySQLSettings, "MySQLSettings"

    # Settings in JSON format for the source and target Oracle endpoint. For
    # information about other available settings, see [Extra connection
    # attributes when using Oracle as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.Oracle.html#CHAP_Source.Oracle.ConnectionAttrib)
    # and [Extra connection attributes when using Oracle as a target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.Oracle.html#CHAP_Target.Oracle.ConnectionAttrib)
    # in the *Database Migration Service User Guide.*
    member oracle_settings : AWS::DatabaseMigrationService::OracleSettings, "OracleSettings"

    # Settings in JSON format for the source and target SAP ASE endpoint.
    # For information about other available settings, see [Extra connection
    # attributes when using SAP ASE as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.SAP.html#CHAP_Source.SAP.ConnectionAttrib)
    # and [Extra connection attributes when using SAP ASE as a target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.SAP.html#CHAP_Target.SAP.ConnectionAttrib)
    # in the *Database Migration Service User Guide.*
    member sybase_settings : AWS::DatabaseMigrationService::SybaseSettings, "SybaseSettings"

    # Settings in JSON format for the source and target Microsoft SQL Server
    # endpoint. For information about other available settings, see [Extra
    # connection attributes when using SQL Server as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.SQLServer.html#CHAP_Source.SQLServer.ConnectionAttrib)
    # and [Extra connection attributes when using SQL Server as a target for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.SQLServer.html#CHAP_Target.SQLServer.ConnectionAttrib)
    # in the *Database Migration Service User Guide.*
    member microsoft_sql_server_settings : AWS::DatabaseMigrationService::MicrosoftSQLServerSettings, "MicrosoftSQLServerSettings"

    # Settings in JSON format for the source IBM Db2 LUW endpoint. For
    # information about other available settings, see [Extra connection
    # attributes when using Db2 LUW as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.DB2.html#CHAP_Source.DB2.ConnectionAttrib)
    # in the *Database Migration Service User Guide.*
    member ibm_db2_settings : AWS::DatabaseMigrationService::IBMDb2Settings, "IBMDb2Settings"

    # Settings in JSON format for the source DocumentDB endpoint. For more
    # information about the available settings, see the configuration
    # properties section in [Using DocumentDB as a Target for Database
    # Migration
    # Service](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.DocumentDB.html)
    # in the *Database Migration Service User Guide.*
    member doc_db_settings : AWS::DatabaseMigrationService::DocDbSettings, "DocDbSettings"

    # Settings in JSON format for the Redis target endpoint.
    member redis_settings : AWS::DatabaseMigrationService::RedisSettings, "RedisSettings"

    # If this attribute is Y, the current call to `ModifyEndpoint` replaces
    # all existing endpoint settings with the exact settings that you
    # specify in this call. If this attribute is N, the current call to
    # `ModifyEndpoint` does two things:
    #
    # - It replaces any endpoint settings that already exist with new
    #   values, for settings with the same names.
    # - It creates new endpoint settings that you specify in the call, for
    #   settings with different names.
    #
    # For example, if you call `create-endpoint ... --endpoint-settings
    # '{"a":1}' ...`, the endpoint has the following endpoint settings:
    # `'{"a":1}'`. If you then call `modify-endpoint ... --endpoint-settings
    # '{"b":2}' ...` for the same endpoint, the endpoint has the following
    # settings: `'{"a":1,"b":2}'`.
    #
    # However, suppose that you follow this with a call to `modify-endpoint
    # ... --endpoint-settings '{"b":2}' --exact-settings ...` for that same
    # endpoint again. Then the endpoint has the following settings:
    # `'{"b":2}'`. All existing settings are replaced with the exact
    # settings that you specify.
    member exact_settings : ::Bool, "ExactSettings"

    # Settings in JSON format for the source GCP MySQL endpoint.
    member gcp_my_sql_settings : AWS::DatabaseMigrationService::GcpMySQLSettings, "GcpMySQLSettings"

    # Settings in JSON format for the target Amazon Timestream endpoint.
    member timestream_settings : AWS::DatabaseMigrationService::TimestreamSettings, "TimestreamSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_arn="
      @endpoint_arn.inspect(io)
      io << ", endpoint_identifier="
      @endpoint_identifier.inspect(io)
      io << ", endpoint_type="
      @endpoint_type.inspect(io)
      io << ", engine_name="
      @engine_name.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", server_name="
      @server_name.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", database_name="
      @database_name.inspect(io)
      io << ", extra_connection_attributes="
      @extra_connection_attributes.inspect(io)
      io << ", certificate_arn="
      @certificate_arn.inspect(io)
      io << ", ssl_mode="
      @ssl_mode.inspect(io)
      io << ", service_access_role_arn="
      @service_access_role_arn.inspect(io)
      io << ", external_table_definition="
      @external_table_definition.inspect(io)
      io << ", dynamo_db_settings="
      @dynamo_db_settings.inspect(io)
      io << ", s3_settings="
      @s3_settings.inspect(io)
      io << ", dms_transfer_settings="
      @dms_transfer_settings.inspect(io)
      io << ", mongo_db_settings="
      io << "[REDACTED]"
      io << ", kinesis_settings="
      @kinesis_settings.inspect(io)
      io << ", kafka_settings="
      io << "[REDACTED]"
      io << ", elasticsearch_settings="
      @elasticsearch_settings.inspect(io)
      io << ", neptune_settings="
      @neptune_settings.inspect(io)
      io << ", redshift_settings="
      io << "[REDACTED]"
      io << ", postgre_sql_settings="
      io << "[REDACTED]"
      io << ", my_sql_settings="
      io << "[REDACTED]"
      io << ", oracle_settings="
      io << "[REDACTED]"
      io << ", sybase_settings="
      io << "[REDACTED]"
      io << ", microsoft_sql_server_settings="
      io << "[REDACTED]"
      io << ", ibm_db2_settings="
      io << "[REDACTED]"
      io << ", doc_db_settings="
      io << "[REDACTED]"
      io << ", redis_settings="
      io << "[REDACTED]"
      io << ", exact_settings="
      @exact_settings.inspect(io)
      io << ", gcp_my_sql_settings="
      io << "[REDACTED]"
      io << ", timestream_settings="
      @timestream_settings.inspect(io)
      io << ">"
    end
  end

  class ModifyEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The modified endpoint.
    member endpoint : AWS::DatabaseMigrationService::Endpoint, "Endpoint"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ModifyEventSubscriptionMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DMS event notification subscription to be modified.
    member subscription_name : ::String, "SubscriptionName", required: true

    # The Amazon Resource Name (ARN) of the Amazon SNS topic created for
    # event notification. The ARN is created by Amazon SNS when you create a
    # topic and subscribe to it.
    member sns_topic_arn : ::String, "SnsTopicArn"

    # The type of DMS resource that generates the events you want to
    # subscribe to.
    #
    # Valid values: replication-instance | replication-task
    member source_type : ::String, "SourceType"

    # A list of event categories for a source type that you want to
    # subscribe to. Use the `DescribeEventCategories` action to see a list
    # of event categories.
    member event_categories : ::Array(::String), "EventCategories"

    # A Boolean value; set to **true** to activate the subscription.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  class ModifyEventSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The modified event subscription.
    member event_subscription : AWS::DatabaseMigrationService::EventSubscription, "EventSubscription"

    define_shape_methods
  end

  class ModifyInstanceProfileMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the instance profile. Identifiers must begin with a
    # letter and must contain only ASCII letters, digits, and hyphens. They
    # can't end with a hyphen, or contain two consecutive hyphens.
    member instance_profile_identifier : ::String, "InstanceProfileIdentifier", required: true

    # The Availability Zone where the instance profile runs.
    member availability_zone : ::String, "AvailabilityZone"

    # The Amazon Resource Name (ARN) of the KMS key that is used to encrypt
    # the connection parameters for the instance profile.
    #
    # If you don't specify a value for the `KmsKeyArn` parameter, then DMS
    # uses an Amazon Web Services owned encryption key to encrypt your
    # resources.
    member kms_key_arn : ::String, "KmsKeyArn"

    # Specifies the accessibility options for the instance profile. A value
    # of `true` represents an instance profile with a public IP address. A
    # value of `false` represents an instance profile with a private IP
    # address. The default value is `true`.
    member publicly_accessible : ::Bool, "PubliclyAccessible"

    # Specifies the network type for the instance profile. A value of `IPV4`
    # represents an instance profile with IPv4 network type and only
    # supports IPv4 addressing. A value of `IPV6` represents an instance
    # profile with IPv6 network type and only supports IPv6 addressing. A
    # value of `DUAL` represents an instance profile with dual network type
    # that supports IPv4 and IPv6 addressing.
    member network_type : ::String, "NetworkType"

    # A user-friendly name for the instance profile.
    member instance_profile_name : ::String, "InstanceProfileName"

    # A user-friendly description for the instance profile.
    member description : ::String, "Description"

    # A subnet group to associate with the instance profile.
    member subnet_group_identifier : ::String, "SubnetGroupIdentifier"

    # Specifies the VPC security groups to be used with the instance
    # profile. The VPC security group must work with the VPC containing the
    # instance profile.
    member vpc_security_groups : ::Array(::String), "VpcSecurityGroups"

    define_shape_methods
  end

  class ModifyInstanceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The instance profile that was modified.
    member instance_profile : AWS::DatabaseMigrationService::InstanceProfile, "InstanceProfile"

    define_shape_methods
  end

  class ModifyMigrationProjectMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the migration project. Identifiers must begin with a
    # letter and must contain only ASCII letters, digits, and hyphens. They
    # can't end with a hyphen, or contain two consecutive hyphens.
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # A user-friendly name for the migration project.
    member migration_project_name : ::String, "MigrationProjectName"

    # Information about the source data provider, including the name, ARN,
    # and Amazon Web Services Secrets Manager parameters.
    member source_data_provider_descriptors : ::Array(AWS::DatabaseMigrationService::DataProviderDescriptorDefinition), "SourceDataProviderDescriptors"

    # Information about the target data provider, including the name, ARN,
    # and Amazon Web Services Secrets Manager parameters.
    member target_data_provider_descriptors : ::Array(AWS::DatabaseMigrationService::DataProviderDescriptorDefinition), "TargetDataProviderDescriptors"

    # The name or Amazon Resource Name (ARN) for the instance profile.
    member instance_profile_identifier : ::String, "InstanceProfileIdentifier"

    # A JSON string that specifies the transformation rules for the
    # migration project. Transformation rules let you customize how DMS
    # Schema Conversion converts your source database objects, including
    # renaming, adding prefixes or suffixes, and changing data types. For
    # the transformation rule format and examples, see [Transformation rules
    # in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-transformation-rules.html).
    #
    # **Note:**
    #
    # Homogeneous data migrations do not support transformation rules.
    member transformation_rules : ::String, "TransformationRules"

    # A user-friendly description of the migration project.
    member description : ::String, "Description"

    # The schema conversion application attributes, including the Amazon S3
    # bucket name and Amazon S3 role ARN.
    member schema_conversion_application_attributes : AWS::DatabaseMigrationService::SCApplicationAttributes, "SchemaConversionApplicationAttributes"

    define_shape_methods
  end

  class ModifyMigrationProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The migration project that was modified.
    member migration_project : AWS::DatabaseMigrationService::MigrationProject, "MigrationProject"

    define_shape_methods
  end

  class ModifyReplicationConfigMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name of the replication to modify.
    member replication_config_arn : ::String, "ReplicationConfigArn", required: true

    # The new replication config to apply to the replication.
    member replication_config_identifier : ::String, "ReplicationConfigIdentifier"

    # The type of replication.
    member replication_type : (AWS::DatabaseMigrationService::MigrationTypeValue | ::String), "ReplicationType", converter: AWS::DatabaseMigrationService::Converters::MigrationTypeValue

    # Table mappings specified in the replication.
    member table_mappings : ::String, "TableMappings"

    # The settings for the replication.
    member replication_settings : ::String, "ReplicationSettings"

    # Additional settings for the replication.
    member supplemental_settings : ::String, "SupplementalSettings"

    # Configuration parameters for provisioning an DMS Serverless
    # replication.
    member compute_config : AWS::DatabaseMigrationService::ComputeConfig, "ComputeConfig"

    # The Amazon Resource Name (ARN) of the source endpoint for this DMS
    # serverless replication configuration.
    member source_endpoint_arn : ::String, "SourceEndpointArn"

    # The Amazon Resource Name (ARN) of the target endpoint for this DMS
    # serverless replication configuration.
    member target_endpoint_arn : ::String, "TargetEndpointArn"

    define_shape_methods
  end

  class ModifyReplicationConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the serverless replication config that was modified.
    member replication_config : AWS::DatabaseMigrationService::ReplicationConfig, "ReplicationConfig"

    define_shape_methods
  end

  class ModifyReplicationInstanceMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn", required: true

    # The amount of storage (in gigabytes) to be allocated for the
    # replication instance.
    member allocated_storage : ::Int32, "AllocatedStorage"

    # Indicates whether the changes should be applied immediately or during
    # the next maintenance window.
    member apply_immediately : ::Bool, "ApplyImmediately"

    # The compute and memory capacity of the replication instance as defined
    # for the specified replication instance class. For example to specify
    # the instance class dms.c4.large, set this parameter to
    # `"dms.c4.large"`.
    #
    # For more information on the settings and capacities for the available
    # replication instance classes, see [Selecting the right DMS replication
    # instance for your
    # migration](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_ReplicationInstance.html#CHAP_ReplicationInstance.InDepth).
    member replication_instance_class : ::String, "ReplicationInstanceClass"

    # Specifies the VPC security group to be used with the replication
    # instance. The VPC security group must work with the VPC containing the
    # replication instance.
    member vpc_security_group_ids : ::Array(::String), "VpcSecurityGroupIds"

    # The weekly time range (in UTC) during which system maintenance can
    # occur, which might result in an outage. Changing this parameter does
    # not result in an outage, except in the following situation, and the
    # change is asynchronously applied as soon as possible. If moving this
    # window to the current time, there must be at least 30 minutes between
    # the current time and end of the window to ensure pending changes are
    # applied.
    #
    # Default: Uses existing setting
    #
    # Format: ddd:hh24:mi-ddd:hh24:mi
    #
    # Valid Days: Mon | Tue | Wed | Thu | Fri | Sat | Sun
    #
    # Constraints: Must be at least 30 minutes
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow"

    # Specifies whether the replication instance is a Multi-AZ deployment.
    # You can't set the `AvailabilityZone` parameter if the Multi-AZ
    # parameter is set to `true`.
    member multi_az : ::Bool, "MultiAZ"

    # The engine version number of the replication instance.
    #
    # When modifying a major engine version of an instance, also set
    # `AllowMajorVersionUpgrade` to `true`.
    member engine_version : ::String, "EngineVersion"

    # Indicates that major version upgrades are allowed. Changing this
    # parameter does not result in an outage, and the change is
    # asynchronously applied as soon as possible.
    #
    # This parameter must be set to `true` when specifying a value for the
    # `EngineVersion` parameter that is a different major version than the
    # replication instance's current version.
    member allow_major_version_upgrade : ::Bool, "AllowMajorVersionUpgrade"

    # A value that indicates that minor version upgrades are applied
    # automatically to the replication instance during the maintenance
    # window. Changing this parameter doesn't result in an outage, except in
    # the case described following. The change is asynchronously applied as
    # soon as possible.
    #
    # An outage does result if these factors apply:
    #
    # - This parameter is set to `true` during the maintenance window.
    # - A newer minor version is available.
    # - DMS has enabled automatic patching for the given engine version.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade"

    # The replication instance identifier. This parameter is stored as a
    # lowercase string.
    member replication_instance_identifier : ::String, "ReplicationInstanceIdentifier"

    # The type of IP address protocol used by a replication instance, such
    # as IPv4 only or Dual-stack that supports both IPv4 and IPv6
    # addressing. IPv6 only is not yet supported.
    member network_type : ::String, "NetworkType"

    # Specifies the settings required for kerberos authentication when
    # modifying a replication instance.
    member kerberos_authentication_settings : AWS::DatabaseMigrationService::KerberosAuthenticationSettings, "KerberosAuthenticationSettings"

    define_shape_methods
  end

  class ModifyReplicationInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The modified replication instance.
    member replication_instance : AWS::DatabaseMigrationService::ReplicationInstance, "ReplicationInstance"

    define_shape_methods
  end

  class ModifyReplicationSubnetGroupMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the replication instance subnet group.
    member replication_subnet_group_identifier : ::String, "ReplicationSubnetGroupIdentifier", required: true

    # A description for the replication instance subnet group.
    member replication_subnet_group_description : ::String, "ReplicationSubnetGroupDescription"

    # **Required.**
    # A list of subnet IDs.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    define_shape_methods
  end

  class ModifyReplicationSubnetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The modified replication subnet group.
    member replication_subnet_group : AWS::DatabaseMigrationService::ReplicationSubnetGroup, "ReplicationSubnetGroup"

    define_shape_methods
  end

  class ModifyReplicationTaskMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication task.
    member replication_task_arn : ::String, "ReplicationTaskArn", required: true

    # The replication task identifier.
    #
    # Constraints:
    #
    # - Must contain 1-255 alphanumeric characters or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    member replication_task_identifier : ::String, "ReplicationTaskIdentifier"

    # The migration type. Valid values: `full-load` | `cdc` |
    # `full-load-and-cdc`
    member migration_type : (AWS::DatabaseMigrationService::MigrationTypeValue | ::String), "MigrationType", converter: AWS::DatabaseMigrationService::Converters::MigrationTypeValue

    # When using the CLI or boto3, provide the path of the JSON file that
    # contains the table mappings. Precede the path with `file://`. For
    # example, `--table-mappings file://mappingfile.json`. When working with
    # the DMS API, provide the JSON as the parameter value.
    member table_mappings : ::String, "TableMappings"

    # JSON file that contains settings for the task, such as task metadata
    # settings.
    member replication_task_settings : ::String, "ReplicationTaskSettings"

    # Indicates the start time for a change data capture (CDC) operation.
    # Use either CdcStartTime or CdcStartPosition to specify when you want a
    # CDC operation to start. Specifying both values results in an error.
    #
    # Timestamp Example: --cdc-start-time “2018-03-08T12:12:12”
    member cdc_start_time : ::Time, "CdcStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates when you want a change data capture (CDC) operation to
    # start. Use either CdcStartPosition or CdcStartTime to specify when you
    # want a CDC operation to start. Specifying both values results in an
    # error.
    #
    # The value can be in date, checkpoint, or LSN/SCN format.
    #
    # Date Example: --cdc-start-position “2018-03-08T12:12:12”
    #
    # Checkpoint Example: --cdc-start-position
    # "checkpoint:V1#27#mysql-bin-changelog.157832:1975:-1:2002:677883278264080:mysql-bin-changelog.157832:1876#0#0#*#0#93"
    #
    # LSN Example: --cdc-start-position “mysql-bin-changelog.000024:373”
    #
    # **Note:**
    #
    # When you use this task setting with a source PostgreSQL database, a
    # logical replication slot should already be created and associated with
    # the source endpoint. You can verify this by setting the `slotName`
    # extra connection attribute to the name of this logical replication
    # slot. For more information, see [Extra Connection Attributes When
    # Using PostgreSQL as a Source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.PostgreSQL.html#CHAP_Source.PostgreSQL.ConnectionAttrib).
    member cdc_start_position : ::String, "CdcStartPosition"

    # Indicates when you want a change data capture (CDC) operation to stop.
    # The value can be either server time or commit time.
    #
    # Server time example: --cdc-stop-position
    # “server_time:2018-02-09T12:12:12”
    #
    # Commit time example: --cdc-stop-position
    # “commit_time:2018-02-09T12:12:12“
    member cdc_stop_position : ::String, "CdcStopPosition"

    # Supplemental information that the task requires to migrate the data
    # for certain source and target endpoints. For more information, see
    # [Specifying Supplemental Data for Task
    # Settings](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.TaskData.html)
    # in the *Database Migration Service User Guide.*
    member task_data : ::String, "TaskData"

    define_shape_methods
  end

  class ModifyReplicationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication task that was modified.
    member replication_task : AWS::DatabaseMigrationService::ReplicationTask, "ReplicationTask"

    define_shape_methods
  end

  # Provides information that defines a MongoDB data provider.
  class MongoDbDataProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the MongoDB server.
    member server_name : ::String, "ServerName"

    # The port value for the MongoDB data provider.
    member port : ::Int32, "Port"

    # The database name on the MongoDB data provider.
    member database_name : ::String, "DatabaseName"

    # The SSL mode used to connect to the MongoDB data provider. The default
    # value is `none`.
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # The Amazon Resource Name (ARN) of the certificate used for SSL
    # connection.
    member certificate_arn : ::String, "CertificateArn"

    # The authentication type for the database connection. Valid values are
    # PASSWORD or NO.
    member auth_type : (AWS::DatabaseMigrationService::AuthTypeValue | ::String), "AuthType", converter: AWS::DatabaseMigrationService::Converters::AuthTypeValue

    # The MongoDB database name. This setting isn't used when `AuthType` is
    # set to `"no"`.
    #
    # The default is `"admin"`.
    member auth_source : ::String, "AuthSource"

    # The authentication method for connecting to the data provider. Valid
    # values are DEFAULT, MONGODB_CR, or SCRAM_SHA_1.
    member auth_mechanism : (AWS::DatabaseMigrationService::AuthMechanismValue | ::String), "AuthMechanism", converter: AWS::DatabaseMigrationService::Converters::AuthMechanismValue

    define_shape_methods
  end

  # Provides information that defines a MongoDB endpoint.
  class MongoDbSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user name you use to access the MongoDB source endpoint.
    member username : ::String, "Username"

    # The password for the user account you use to access the MongoDB source
    # endpoint.
    member password : ::String, "Password"

    # The name of the server on the MongoDB source endpoint. For MongoDB
    # Atlas, provide the server name for any of the servers in the
    # replication set.
    member server_name : ::String, "ServerName"

    # The port value for the MongoDB source endpoint.
    member port : ::Int32, "Port"

    # The database name on the MongoDB source endpoint.
    member database_name : ::String, "DatabaseName"

    # The authentication type you use to access the MongoDB source endpoint.
    #
    # When when set to `"no"`, user name and password parameters are not
    # used and can be empty.
    member auth_type : (AWS::DatabaseMigrationService::AuthTypeValue | ::String), "AuthType", converter: AWS::DatabaseMigrationService::Converters::AuthTypeValue

    # The authentication mechanism you use to access the MongoDB source
    # endpoint.
    #
    # For the default value, in MongoDB version 2.x, `"default"` is
    # `"mongodb_cr"`. For MongoDB version 3.x or later, `"default"` is
    # `"scram_sha_1"`. This setting isn't used when `AuthType` is set to
    # `"no"`.
    member auth_mechanism : (AWS::DatabaseMigrationService::AuthMechanismValue | ::String), "AuthMechanism", converter: AWS::DatabaseMigrationService::Converters::AuthMechanismValue

    # Specifies either document or table mode.
    #
    # Default value is `"none"`. Specify `"none"` to use document mode.
    # Specify `"one"` to use table mode.
    member nesting_level : (AWS::DatabaseMigrationService::NestingLevelValue | ::String), "NestingLevel", converter: AWS::DatabaseMigrationService::Converters::NestingLevelValue

    # Specifies whether the document ID is added to the target table. Use
    # this setting when `NestingLevel` is set to `"none"`.
    #
    # Set `ExtractDocId` to `"true"` when using [multi-document
    # transactions](https://www.mongodb.com/docs/manual/reference/method/Session.startTransaction/#mongodb-method-Session.startTransaction)
    # with CDC.
    #
    # Default value is `"false"`.
    member extract_doc_id : ::String, "ExtractDocId"

    # Indicates the number of documents to preview to determine the document
    # organization. Use this setting when `NestingLevel` is set to `"one"`.
    #
    # Must be a positive value greater than `0`. Default value is `1000`.
    member docs_to_investigate : ::String, "DocsToInvestigate"

    # The MongoDB database name. This setting isn't used when `AuthType` is
    # set to `"no"`.
    #
    # The default is `"admin"`.
    member auth_source : ::String, "AuthSource"

    # The KMS key identifier that is used to encrypt the content on the
    # replication instance. If you don't specify a value for the `KmsKeyId`
    # parameter, then DMS uses your default encryption key. KMS creates the
    # default encryption key for your Amazon Web Services account. Your
    # Amazon Web Services account has a different default encryption key for
    # each Amazon Web Services Region.
    member kms_key_id : ::String, "KmsKeyId"

    # The full Amazon Resource Name (ARN) of the IAM role that specifies DMS
    # as the trusted entity and grants the required permissions to access
    # the value in `SecretsManagerSecret`. The role must allow the
    # `iam:PassRole` action. `SecretsManagerSecret` has the value of the
    # Amazon Web Services Secrets Manager secret that allows access to the
    # MongoDB endpoint.
    #
    # **Note:**
    #
    # You can specify one of two sets of values for these permissions. You
    # can specify the values for this setting and `SecretsManagerSecretId`.
    # Or you can specify clear-text values for `UserName`, `Password`,
    # `ServerName`, and `Port`. You can't specify both. For more information
    # on creating this `SecretsManagerSecret` and the
    # `SecretsManagerAccessRoleArn` and `SecretsManagerSecretId` required to
    # access it, see [Using secrets to access Database Migration Service
    # resources](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#security-iam-secretsmanager)
    # in the *Database Migration Service User Guide*.
    member secrets_manager_access_role_arn : ::String, "SecretsManagerAccessRoleArn"

    # The full ARN, partial ARN, or friendly name of the
    # `SecretsManagerSecret` that contains the MongoDB endpoint connection
    # details.
    member secrets_manager_secret_id : ::String, "SecretsManagerSecretId"

    # If `true`, DMS retrieves the entire document from the MongoDB source
    # during migration. This may cause a migration failure if the server
    # response exceeds bandwidth limits. To fetch only updates and deletes
    # during migration, set this parameter to `false`.
    member use_update_look_up : ::Bool, "UseUpdateLookUp"

    # If `true`, DMS replicates data to shard collections. DMS only uses
    # this setting if the target endpoint is a DocumentDB elastic cluster.
    #
    # When this setting is `true`, note the following:
    #
    # - You must set `TargetTablePrepMode` to `nothing`.
    # - DMS automatically sets `useUpdateLookup` to `false`.
    member replicate_shard_collections : ::Bool, "ReplicateShardCollections"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", server_name="
      @server_name.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", database_name="
      @database_name.inspect(io)
      io << ", auth_type="
      @auth_type.inspect(io)
      io << ", auth_mechanism="
      @auth_mechanism.inspect(io)
      io << ", nesting_level="
      @nesting_level.inspect(io)
      io << ", extract_doc_id="
      @extract_doc_id.inspect(io)
      io << ", docs_to_investigate="
      @docs_to_investigate.inspect(io)
      io << ", auth_source="
      @auth_source.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", secrets_manager_access_role_arn="
      @secrets_manager_access_role_arn.inspect(io)
      io << ", secrets_manager_secret_id="
      @secrets_manager_secret_id.inspect(io)
      io << ", use_update_look_up="
      @use_update_look_up.inspect(io)
      io << ", replicate_shard_collections="
      @replicate_shard_collections.inspect(io)
      io << ">"
    end
  end

  class MoveReplicationTaskMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the task that you want to move.
    member replication_task_arn : ::String, "ReplicationTaskArn", required: true

    # **Required.**
    # The ARN of the replication instance where you want to move the task
    # to.
    member target_replication_instance_arn : ::String, "TargetReplicationInstanceArn", required: true

    define_shape_methods
  end

  class MoveReplicationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication task that was moved.
    member replication_task : AWS::DatabaseMigrationService::ReplicationTask, "ReplicationTask"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::MySQLAuthenticationMethod, MySQLAuthenticationMethod,
    {Password, "password", ""},
    {Iam, "iam", ""},
  )

  # Provides information that defines a MySQL endpoint.
  class MySQLSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies a script to run immediately after DMS connects to the
    # endpoint. The migration task continues running regardless if the SQL
    # statement succeeds or fails.
    #
    # For this parameter, provide the code of the script itself, not the
    # name of a file containing the script.
    member after_connect_script : ::String, "AfterConnectScript"

    # Cleans and recreates table metadata information on the replication
    # instance when a mismatch occurs. For example, in a situation where
    # running an alter DDL on the table could result in different
    # information about the table cached in the replication instance.
    member clean_source_metadata_on_mismatch : ::Bool, "CleanSourceMetadataOnMismatch"

    # Database name for the endpoint. For a MySQL source or target endpoint,
    # don't explicitly specify the database using the `DatabaseName` request
    # parameter on either the `CreateEndpoint` or `ModifyEndpoint` API call.
    # Specifying `DatabaseName` when you create or modify a MySQL endpoint
    # replicates all the task tables to this single database. For MySQL
    # endpoints, you specify the database only when you specify the schema
    # in the table-mapping rules of the DMS task.
    member database_name : ::String, "DatabaseName"

    # Specifies how often to check the binary log for new changes/events
    # when the database is idle. The default is five seconds.
    #
    # Example: `eventsPollInterval=5;`
    #
    # In the example, DMS checks for changes in the binary logs every five
    # seconds.
    member events_poll_interval : ::Int32, "EventsPollInterval"

    # Specifies where to migrate source tables on the target, either to a
    # single database or multiple databases. If you specify
    # `SPECIFIC_DATABASE`, specify the database name using the
    # `DatabaseName` parameter of the `Endpoint` object.
    #
    # Example: `targetDbType=MULTIPLE_DATABASES`
    member target_db_type : (AWS::DatabaseMigrationService::TargetDbType | ::String), "TargetDbType", converter: AWS::DatabaseMigrationService::Converters::TargetDbType

    # Specifies the maximum size (in KB) of any .csv file used to transfer
    # data to a MySQL-compatible database.
    #
    # Example: `maxFileSize=512`
    member max_file_size : ::Int32, "MaxFileSize"

    # Improves performance when loading data into the MySQL-compatible
    # target database. Specifies how many threads to use to load the data
    # into the MySQL-compatible target database. Setting a large number of
    # threads can have an adverse effect on database performance, because a
    # separate connection is required for each thread. The default is one.
    #
    # Example: `parallelLoadThreads=1`
    member parallel_load_threads : ::Int32, "ParallelLoadThreads"

    # Endpoint connection password.
    member password : ::String, "Password"

    # Endpoint TCP port.
    member port : ::Int32, "Port"

    # The host name of the endpoint database.
    #
    # For an Amazon RDS MySQL instance, this is the output of
    # [DescribeDBInstances](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeDBInstances.html),
    # in the `Endpoint.Address` field.
    #
    # For an Aurora MySQL instance, this is the output of
    # [DescribeDBClusters](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeDBClusters.html),
    # in the `Endpoint` field.
    member server_name : ::String, "ServerName"

    # Specifies the time zone for the source MySQL database.
    #
    # Example: `serverTimezone=US/Pacific;`
    #
    # Note: Do not enclose time zones in single quotes.
    member server_timezone : ::String, "ServerTimezone"

    # Endpoint connection user name.
    member username : ::String, "Username"

    # The full Amazon Resource Name (ARN) of the IAM role that specifies DMS
    # as the trusted entity and grants the required permissions to access
    # the value in `SecretsManagerSecret`. The role must allow the
    # `iam:PassRole` action. `SecretsManagerSecret` has the value of the
    # Amazon Web Services Secrets Manager secret that allows access to the
    # MySQL endpoint.
    #
    # **Note:**
    #
    # You can specify one of two sets of values for these permissions. You
    # can specify the values for this setting and `SecretsManagerSecretId`.
    # Or you can specify clear-text values for `UserName`, `Password`,
    # `ServerName`, and `Port`. You can't specify both. For more information
    # on creating this `SecretsManagerSecret` and the
    # `SecretsManagerAccessRoleArn` and `SecretsManagerSecretId` required to
    # access it, see [Using secrets to access Database Migration Service
    # resources](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#security-iam-secretsmanager)
    # in the *Database Migration Service User Guide*.
    member secrets_manager_access_role_arn : ::String, "SecretsManagerAccessRoleArn"

    # The full ARN, partial ARN, or friendly name of the
    # `SecretsManagerSecret` that contains the MySQL endpoint connection
    # details.
    member secrets_manager_secret_id : ::String, "SecretsManagerSecretId"

    # Sets the client statement timeout (in seconds) for a MySQL source
    # endpoint.
    member execute_timeout : ::Int32, "ExecuteTimeout"

    # The IAM role you can use to authenticate when connecting to your
    # endpoint. Ensure to include `iam:PassRole` and `rds-db:connect`
    # actions in permission policy.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # This attribute allows you to specify the authentication method as "iam
    # auth".
    member authentication_method : (AWS::DatabaseMigrationService::MySQLAuthenticationMethod | ::String), "AuthenticationMethod", converter: AWS::DatabaseMigrationService::Converters::MySQLAuthenticationMethod

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " after_connect_script="
      @after_connect_script.inspect(io)
      io << ", clean_source_metadata_on_mismatch="
      @clean_source_metadata_on_mismatch.inspect(io)
      io << ", database_name="
      @database_name.inspect(io)
      io << ", events_poll_interval="
      @events_poll_interval.inspect(io)
      io << ", target_db_type="
      @target_db_type.inspect(io)
      io << ", max_file_size="
      @max_file_size.inspect(io)
      io << ", parallel_load_threads="
      @parallel_load_threads.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", port="
      @port.inspect(io)
      io << ", server_name="
      @server_name.inspect(io)
      io << ", server_timezone="
      @server_timezone.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", secrets_manager_access_role_arn="
      @secrets_manager_access_role_arn.inspect(io)
      io << ", secrets_manager_secret_id="
      @secrets_manager_secret_id.inspect(io)
      io << ", execute_timeout="
      @execute_timeout.inspect(io)
      io << ", service_access_role_arn="
      @service_access_role_arn.inspect(io)
      io << ", authentication_method="
      @authentication_method.inspect(io)
      io << ">"
    end
  end

  # Provides information that defines a MySQL data provider.
  class MySqlDataProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the MySQL server.
    member server_name : ::String, "ServerName"

    # The port value for the MySQL data provider.
    member port : ::Int32, "Port"

    # The SSL mode used to connect to the MySQL data provider. The default
    # value is `none`.
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # The Amazon Resource Name (ARN) of the certificate used for SSL
    # connection.
    member certificate_arn : ::String, "CertificateArn"

    # The path for the Amazon S3 bucket that the application uses for
    # accessing the user-defined schema.
    member s3_path : ::String, "S3Path"

    # The ARN for the role the application uses to access its Amazon S3
    # bucket.
    member s3_access_role_arn : ::String, "S3AccessRoleArn"

    define_shape_methods
  end

  # Provides information that defines an Amazon Neptune endpoint.
  class NeptuneSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Amazon S3 bucket where DMS can temporarily store
    # migrated graph data in .csv files before bulk-loading it to the
    # Neptune target database. DMS maps the SQL source data to graph data
    # before storing it in these .csv files.
    member s3_bucket_name : ::String, "S3BucketName", required: true

    # **Required.**
    # A folder path where you want DMS to store migrated graph data in the
    # S3 bucket specified by `S3BucketName`
    member s3_bucket_folder : ::String, "S3BucketFolder", required: true

    # The Amazon Resource Name (ARN) of the service role that you created
    # for the Neptune target endpoint. The role must allow the
    # `iam:PassRole` action. For more information, see [Creating an IAM
    # Service Role for Accessing Amazon Neptune as a
    # Target](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.Neptune.html#CHAP_Target.Neptune.ServiceRole)
    # in the *Database Migration Service User Guide.*
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # The number of milliseconds for DMS to wait to retry a bulk-load of
    # migrated graph data to the Neptune target database before raising an
    # error. The default is 250.
    member error_retry_duration : ::Int32, "ErrorRetryDuration"

    # The maximum size in kilobytes of migrated graph data stored in a .csv
    # file before DMS bulk-loads the data to the Neptune target database.
    # The default is 1,048,576 KB. If the bulk load is successful, DMS
    # clears the bucket, ready to store the next batch of migrated graph
    # data.
    member max_file_size : ::Int32, "MaxFileSize"

    # The number of times for DMS to retry a bulk load of migrated graph
    # data to the Neptune target database before raising an error. The
    # default is 5.
    member max_retry_count : ::Int32, "MaxRetryCount"

    # If you want Identity and Access Management (IAM) authorization enabled
    # for this endpoint, set this parameter to `true`. Then attach the
    # appropriate IAM policy document to your service role specified by
    # `ServiceAccessRoleArn`. The default is `false`.
    member iam_auth_enabled : ::Bool, "IamAuthEnabled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::NestingLevelValue, NestingLevelValue,
    {None, "none", ""},
    {One, "one", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::OracleAuthenticationMethod, OracleAuthenticationMethod,
    {Password, "password", ""},
    {Kerberos, "kerberos", ""},
  )

  # Provides information that defines an Oracle data provider.
  class OracleDataProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Oracle server.
    member server_name : ::String, "ServerName"

    # The port value for the Oracle data provider.
    member port : ::Int32, "Port"

    # The database name on the Oracle data provider.
    member database_name : ::String, "DatabaseName"

    # The SSL mode used to connect to the Oracle data provider. The default
    # value is `none`.
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # The Amazon Resource Name (ARN) of the certificate used for SSL
    # connection.
    member certificate_arn : ::String, "CertificateArn"

    # The address of your Oracle Automatic Storage Management (ASM) server.
    # You can set this value from the `asm_server` value. You set
    # `asm_server` as part of the extra connection attribute string to
    # access an Oracle server with Binary Reader that uses ASM. For more
    # information, see [Configuration for change data capture (CDC) on an
    # Oracle source
    # database](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.Oracle.html#dms/latest/userguide/CHAP_Source.Oracle.html#CHAP_Source.Oracle.CDC.Configuration).
    member asm_server : ::String, "AsmServer"

    # The identifier of the secret in Secrets Manager that contains the
    # Oracle ASM connection details.
    #
    # Required only if your data provider uses the Oracle ASM server.
    member secrets_manager_oracle_asm_secret_id : ::String, "SecretsManagerOracleAsmSecretId"

    # The ARN of the IAM role that provides access to the secret in Secrets
    # Manager that contains the Oracle ASM connection details.
    member secrets_manager_oracle_asm_access_role_arn : ::String, "SecretsManagerOracleAsmAccessRoleArn"

    # The identifier of the secret in Secrets Manager that contains the
    # transparent data encryption (TDE) password. DMS requires this password
    # to access Oracle redo logs encrypted by TDE using Binary Reader.
    member secrets_manager_security_db_encryption_secret_id : ::String, "SecretsManagerSecurityDbEncryptionSecretId"

    # The ARN of the IAM role that provides access to the secret in Secrets
    # Manager that contains the TDE password.
    member secrets_manager_security_db_encryption_access_role_arn : ::String, "SecretsManagerSecurityDbEncryptionAccessRoleArn"

    # The path for the Amazon S3 bucket that the application uses for
    # accessing the user-defined schema.
    member s3_path : ::String, "S3Path"

    # The ARN for the role the application uses to access its Amazon S3
    # bucket.
    member s3_access_role_arn : ::String, "S3AccessRoleArn"

    define_shape_methods
  end

  # Provides information that defines an Oracle endpoint.
  class OracleSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Set this attribute to set up table-level supplemental logging for the
    # Oracle database. This attribute enables PRIMARY KEY supplemental
    # logging on all tables selected for a migration task.
    #
    # If you use this option, you still need to enable database-level
    # supplemental logging.
    member add_supplemental_logging : ::Bool, "AddSupplementalLogging"

    # Specifies the ID of the destination for the archived redo logs. This
    # value should be the same as a number in the dest_id column of the
    # v$archived_log view. If you work with an additional redo log
    # destination, use the `AdditionalArchivedLogDestId` option to specify
    # the additional destination ID. Doing this improves performance by
    # ensuring that the correct logs are accessed from the outset.
    member archived_log_dest_id : ::Int32, "ArchivedLogDestId"

    # Set this attribute with `ArchivedLogDestId` in a primary/ standby
    # setup. This attribute is useful in the case of a switchover. In this
    # case, DMS needs to know which destination to get archive redo logs
    # from to read changes. This need arises because the previous primary
    # instance is now a standby instance after switchover.
    #
    # Although DMS supports the use of the Oracle `RESETLOGS` option to open
    # the database, never use `RESETLOGS` unless necessary. For additional
    # information about `RESETLOGS`, see [RMAN Data Repair
    # Concepts](https://docs.oracle.com/en/database/oracle/oracle-database/19/bradv/rman-data-repair-concepts.html#GUID-1805CCF7-4AF2-482D-B65A-998192F89C2B)
    # in the *Oracle Database Backup and Recovery User's Guide*.
    member additional_archived_log_dest_id : ::Int32, "AdditionalArchivedLogDestId"

    # Specifies the IDs of one more destinations for one or more archived
    # redo logs. These IDs are the values of the `dest_id` column in the
    # `v$archived_log` view. Use this setting with the `archivedLogDestId`
    # extra connection attribute in a primary-to-single setup or a
    # primary-to-multiple-standby setup.
    #
    # This setting is useful in a switchover when you use an Oracle Data
    # Guard database as a source. In this case, DMS needs information about
    # what destination to get archive redo logs from to read changes. DMS
    # needs this because after the switchover the previous primary is a
    # standby instance. For example, in a primary-to-single standby setup
    # you might apply the following settings.
    #
    # `archivedLogDestId=1; ExtraArchivedLogDestIds=[2]`
    #
    # In a primary-to-multiple-standby setup, you might apply the following
    # settings.
    #
    # `archivedLogDestId=1; ExtraArchivedLogDestIds=[2,3,4]`
    #
    # Although DMS supports the use of the Oracle `RESETLOGS` option to open
    # the database, never use `RESETLOGS` unless it's necessary. For more
    # information about `RESETLOGS`, see [RMAN Data Repair
    # Concepts](https://docs.oracle.com/en/database/oracle/oracle-database/19/bradv/rman-data-repair-concepts.html#GUID-1805CCF7-4AF2-482D-B65A-998192F89C2B)
    # in the *Oracle Database Backup and Recovery User's Guide*.
    member extra_archived_log_dest_ids : ::Array(::Int32), "ExtraArchivedLogDestIds"

    # Set this attribute to `true` to enable replication of Oracle tables
    # containing columns that are nested tables or defined types.
    member allow_select_nested_tables : ::Bool, "AllowSelectNestedTables"

    # Set this attribute to change the number of threads that DMS configures
    # to perform a change data capture (CDC) load using Oracle Automatic
    # Storage Management (ASM). You can specify an integer value between 2
    # (the default) and 8 (the maximum). Use this attribute together with
    # the `readAheadBlocks` attribute.
    member parallel_asm_read_threads : ::Int32, "ParallelAsmReadThreads"

    # Set this attribute to change the number of read-ahead blocks that DMS
    # configures to perform a change data capture (CDC) load using Oracle
    # Automatic Storage Management (ASM). You can specify an integer value
    # between 1000 (the default) and 200,000 (the maximum).
    member read_ahead_blocks : ::Int32, "ReadAheadBlocks"

    # Set this attribute to `false` in order to use the Binary Reader to
    # capture change data for an Amazon RDS for Oracle as the source. This
    # tells the DMS instance to not access redo logs through any specified
    # path prefix replacement using direct file access.
    member access_alternate_directly : ::Bool, "AccessAlternateDirectly"

    # Set this attribute to `true` in order to use the Binary Reader to
    # capture change data for an Amazon RDS for Oracle as the source. This
    # tells the DMS instance to use any specified prefix replacement to
    # access all online redo logs.
    member use_alternate_folder_for_online : ::Bool, "UseAlternateFolderForOnline"

    # Set this string attribute to the required value in order to use the
    # Binary Reader to capture change data for an Amazon RDS for Oracle as
    # the source. This value specifies the default Oracle root used to
    # access the redo logs.
    member oracle_path_prefix : ::String, "OraclePathPrefix"

    # Set this string attribute to the required value in order to use the
    # Binary Reader to capture change data for an Amazon RDS for Oracle as
    # the source. This value specifies the path prefix used to replace the
    # default Oracle root to access the redo logs.
    member use_path_prefix : ::String, "UsePathPrefix"

    # Set this attribute to true in order to use the Binary Reader to
    # capture change data for an Amazon RDS for Oracle as the source. This
    # setting tells DMS instance to replace the default Oracle root with the
    # specified `usePathPrefix` setting to access the redo logs.
    member replace_path_prefix : ::Bool, "ReplacePathPrefix"

    # Set this attribute to enable homogenous tablespace replication and
    # create existing tables or indexes under the same tablespace on the
    # target.
    member enable_homogenous_tablespace : ::Bool, "EnableHomogenousTablespace"

    # When set to `true`, this attribute helps to increase the commit rate
    # on the Oracle target database by writing directly to tables and not
    # writing a trail to database logs.
    member direct_path_no_log : ::Bool, "DirectPathNoLog"

    # When this field is set to `True`, DMS only accesses the archived redo
    # logs. If the archived redo logs are stored on Automatic Storage
    # Management (ASM) only, the DMS user account needs to be granted ASM
    # privileges.
    member archived_logs_only : ::Bool, "ArchivedLogsOnly"

    # For an Oracle source endpoint, your Oracle Automatic Storage
    # Management (ASM) password. You can set this value from the
    # `asm_user_password` value. You set this value as part of the
    # comma-separated value that you set to the `Password` request parameter
    # when you create the endpoint to access transaction logs using Binary
    # Reader. For more information, see [Configuration for change data
    # capture (CDC) on an Oracle source
    # database](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.Oracle.html#dms/latest/userguide/CHAP_Source.Oracle.html#CHAP_Source.Oracle.CDC.Configuration).
    member asm_password : ::String, "AsmPassword"

    # For an Oracle source endpoint, your ASM server address. You can set
    # this value from the `asm_server` value. You set `asm_server` as part
    # of the extra connection attribute string to access an Oracle server
    # with Binary Reader that uses ASM. For more information, see
    # [Configuration for change data capture (CDC) on an Oracle source
    # database](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.Oracle.html#dms/latest/userguide/CHAP_Source.Oracle.html#CHAP_Source.Oracle.CDC.Configuration).
    member asm_server : ::String, "AsmServer"

    # For an Oracle source endpoint, your ASM user name. You can set this
    # value from the `asm_user` value. You set `asm_user` as part of the
    # extra connection attribute string to access an Oracle server with
    # Binary Reader that uses ASM. For more information, see [Configuration
    # for change data capture (CDC) on an Oracle source
    # database](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.Oracle.html#dms/latest/userguide/CHAP_Source.Oracle.html#CHAP_Source.Oracle.CDC.Configuration).
    member asm_user : ::String, "AsmUser"

    # Specifies whether the length of a character column is in bytes or in
    # characters. To indicate that the character column length is in
    # characters, set this attribute to `CHAR`. Otherwise, the character
    # column length is in bytes.
    #
    # Example: `charLengthSemantics=CHAR;`
    member char_length_semantics : (AWS::DatabaseMigrationService::CharLengthSemantics | ::String), "CharLengthSemantics", converter: AWS::DatabaseMigrationService::Converters::CharLengthSemantics

    # Database name for the endpoint.
    member database_name : ::String, "DatabaseName"

    # When set to `true`, this attribute specifies a parallel load when
    # `useDirectPathFullLoad` is set to `Y`. This attribute also only
    # applies when you use the DMS parallel load feature. Note that the
    # target table cannot have any constraints or indexes.
    member direct_path_parallel_load : ::Bool, "DirectPathParallelLoad"

    # When set to `true`, this attribute causes a task to fail if the actual
    # size of an LOB column is greater than the specified `LobMaxSize`.
    #
    # If a task is set to limited LOB mode and this option is set to `true`,
    # the task fails instead of truncating the LOB data.
    member fail_tasks_on_lob_truncation : ::Bool, "FailTasksOnLobTruncation"

    # Specifies the number scale. You can select a scale up to 38, or you
    # can select FLOAT. By default, the NUMBER data type is converted to
    # precision 38, scale 10.
    #
    # Example: `numberDataTypeScale=12`
    member number_datatype_scale : ::Int32, "NumberDatatypeScale"

    # Endpoint connection password.
    member password : ::String, "Password"

    # Endpoint TCP port.
    member port : ::Int32, "Port"

    # When set to `true`, this attribute supports tablespace replication.
    member read_table_space_name : ::Bool, "ReadTableSpaceName"

    # Specifies the number of seconds that the system waits before resending
    # a query.
    #
    # Example: `retryInterval=6;`
    member retry_interval : ::Int32, "RetryInterval"

    # For an Oracle source endpoint, the transparent data encryption (TDE)
    # password required by DMS to access Oracle redo logs encrypted by TDE
    # using Binary Reader. It is also the `TDE_Password` part of the
    # comma-separated value you set to the `Password` request parameter when
    # you create the endpoint. The `SecurityDbEncryption` setting is related
    # to this `SecurityDbEncryptionName` setting. For more information, see
    # [Supported encryption methods for using Oracle as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.Oracle.html#CHAP_Source.Oracle.Encryption)
    # in the *Database Migration Service User Guide*.
    member security_db_encryption : ::String, "SecurityDbEncryption"

    # For an Oracle source endpoint, the name of a key used for the
    # transparent data encryption (TDE) of the columns and tablespaces in an
    # Oracle source database that is encrypted using TDE. The key value is
    # the value of the `SecurityDbEncryption` setting. For more information
    # on setting the key name value of `SecurityDbEncryptionName`, see the
    # information and example for setting the `securityDbEncryptionName`
    # extra connection attribute in [Supported encryption methods for using
    # Oracle as a source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.Oracle.html#CHAP_Source.Oracle.Encryption)
    # in the *Database Migration Service User Guide*.
    member security_db_encryption_name : ::String, "SecurityDbEncryptionName"

    # Fully qualified domain name of the endpoint.
    #
    # For an Amazon RDS Oracle instance, this is the output of
    # [DescribeDBInstances](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeDBInstances.html),
    # in the `Endpoint.Address` field.
    member server_name : ::String, "ServerName"

    # Use this attribute to convert `SDO_GEOMETRY` to `GEOJSON` format. By
    # default, DMS calls the `SDO2GEOJSON` custom function if present and
    # accessible. Or you can create your own custom function that mimics the
    # operation of `SDOGEOJSON` and set
    # `SpatialDataOptionToGeoJsonFunctionName` to call it instead.
    member spatial_data_option_to_geo_json_function_name : ::String, "SpatialDataOptionToGeoJsonFunctionName"

    # Use this attribute to specify a time in minutes for the delay in
    # standby sync. If the source is an Oracle Active Data Guard standby
    # database, use this attribute to specify the time lag between primary
    # and standby databases.
    #
    # In DMS, you can create an Oracle CDC task that uses an Active Data
    # Guard standby instance as a source for replicating ongoing changes.
    # Doing this eliminates the need to connect to an active database that
    # might be in production.
    member standby_delay_time : ::Int32, "StandbyDelayTime"

    # Endpoint connection user name.
    member username : ::String, "Username"

    # Set this attribute to True to capture change data using the Binary
    # Reader utility. Set `UseLogminerReader` to False to set this attribute
    # to True. To use Binary Reader with Amazon RDS for Oracle as the
    # source, you set additional attributes. For more information about
    # using this setting with Oracle Automatic Storage Management (ASM), see
    # [Using Oracle LogMiner or DMS Binary Reader for
    # CDC](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.Oracle.html#CHAP_Source.Oracle.CDC).
    member use_b_file : ::Bool, "UseBFile"

    # Set this attribute to True to have DMS use a direct path full load.
    # Specify this value to use the direct path protocol in the Oracle Call
    # Interface (OCI). By using this OCI protocol, you can bulk-load Oracle
    # target tables during a full load.
    member use_direct_path_full_load : ::Bool, "UseDirectPathFullLoad"

    # Set this attribute to True to capture change data using the Oracle
    # LogMiner utility (the default). Set this attribute to False if you
    # want to access the redo logs as a binary file. When you set
    # `UseLogminerReader` to False, also set `UseBfile` to True. For more
    # information on this setting and using Oracle ASM, see [Using Oracle
    # LogMiner or DMS Binary Reader for
    # CDC](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.Oracle.html#CHAP_Source.Oracle.CDC)
    # in the *DMS User Guide*.
    member use_logminer_reader : ::Bool, "UseLogminerReader"

    # The full Amazon Resource Name (ARN) of the IAM role that specifies DMS
    # as the trusted entity and grants the required permissions to access
    # the value in `SecretsManagerSecret`. The role must allow the
    # `iam:PassRole` action. `SecretsManagerSecret` has the value of the
    # Amazon Web Services Secrets Manager secret that allows access to the
    # Oracle endpoint.
    #
    # **Note:**
    #
    # You can specify one of two sets of values for these permissions. You
    # can specify the values for this setting and `SecretsManagerSecretId`.
    # Or you can specify clear-text values for `UserName`, `Password`,
    # `ServerName`, and `Port`. You can't specify both. For more information
    # on creating this `SecretsManagerSecret` and the
    # `SecretsManagerAccessRoleArn` and `SecretsManagerSecretId` required to
    # access it, see [Using secrets to access Database Migration Service
    # resources](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#security-iam-secretsmanager)
    # in the *Database Migration Service User Guide*.
    member secrets_manager_access_role_arn : ::String, "SecretsManagerAccessRoleArn"

    # The full ARN, partial ARN, or friendly name of the
    # `SecretsManagerSecret` that contains the Oracle endpoint connection
    # details.
    member secrets_manager_secret_id : ::String, "SecretsManagerSecretId"

    # Required only if your Oracle endpoint uses Automatic Storage
    # Management (ASM). The full ARN of the IAM role that specifies DMS as
    # the trusted entity and grants the required permissions to access the
    # `SecretsManagerOracleAsmSecret`. This `SecretsManagerOracleAsmSecret`
    # has the secret value that allows access to the Oracle ASM of the
    # endpoint.
    #
    # **Note:**
    #
    # You can specify one of two sets of values for these permissions. You
    # can specify the values for this setting and
    # `SecretsManagerOracleAsmSecretId`. Or you can specify clear-text
    # values for `AsmUser`, `AsmPassword`, and `AsmServerName`. You can't
    # specify both. For more information on creating this
    # `SecretsManagerOracleAsmSecret` and the
    # `SecretsManagerOracleAsmAccessRoleArn` and
    # `SecretsManagerOracleAsmSecretId` required to access it, see [Using
    # secrets to access Database Migration Service
    # resources](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#security-iam-secretsmanager)
    # in the *Database Migration Service User Guide*.
    member secrets_manager_oracle_asm_access_role_arn : ::String, "SecretsManagerOracleAsmAccessRoleArn"

    # Required only if your Oracle endpoint uses Automatic Storage
    # Management (ASM). The full ARN, partial ARN, or friendly name of the
    # `SecretsManagerOracleAsmSecret` that contains the Oracle ASM
    # connection details for the Oracle endpoint.
    member secrets_manager_oracle_asm_secret_id : ::String, "SecretsManagerOracleAsmSecretId"

    # Use the `TrimSpaceInChar` source endpoint setting to trim data on CHAR
    # and NCHAR data types during migration. The default value is `true`.
    member trim_space_in_char : ::Bool, "TrimSpaceInChar"

    # When true, converts timestamps with the `timezone` datatype to their
    # UTC value.
    member convert_timestamp_with_zone_to_utc : ::Bool, "ConvertTimestampWithZoneToUTC"

    # The timeframe in minutes to check for open transactions for a CDC-only
    # task.
    #
    # You can specify an integer value between 0 (the default) and 240 (the
    # maximum).
    #
    # **Note:**
    #
    # This parameter is only valid in DMS version 3.5.0 and later.
    member open_transaction_window : ::Int32, "OpenTransactionWindow"

    # Specifies the authentication method to be used with Oracle.
    member authentication_method : (AWS::DatabaseMigrationService::OracleAuthenticationMethod | ::String), "AuthenticationMethod", converter: AWS::DatabaseMigrationService::Converters::OracleAuthenticationMethod

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " add_supplemental_logging="
      @add_supplemental_logging.inspect(io)
      io << ", archived_log_dest_id="
      @archived_log_dest_id.inspect(io)
      io << ", additional_archived_log_dest_id="
      @additional_archived_log_dest_id.inspect(io)
      io << ", extra_archived_log_dest_ids="
      @extra_archived_log_dest_ids.inspect(io)
      io << ", allow_select_nested_tables="
      @allow_select_nested_tables.inspect(io)
      io << ", parallel_asm_read_threads="
      @parallel_asm_read_threads.inspect(io)
      io << ", read_ahead_blocks="
      @read_ahead_blocks.inspect(io)
      io << ", access_alternate_directly="
      @access_alternate_directly.inspect(io)
      io << ", use_alternate_folder_for_online="
      @use_alternate_folder_for_online.inspect(io)
      io << ", oracle_path_prefix="
      @oracle_path_prefix.inspect(io)
      io << ", use_path_prefix="
      @use_path_prefix.inspect(io)
      io << ", replace_path_prefix="
      @replace_path_prefix.inspect(io)
      io << ", enable_homogenous_tablespace="
      @enable_homogenous_tablespace.inspect(io)
      io << ", direct_path_no_log="
      @direct_path_no_log.inspect(io)
      io << ", archived_logs_only="
      @archived_logs_only.inspect(io)
      io << ", asm_password="
      io << "[REDACTED]"
      io << ", asm_server="
      @asm_server.inspect(io)
      io << ", asm_user="
      @asm_user.inspect(io)
      io << ", char_length_semantics="
      @char_length_semantics.inspect(io)
      io << ", database_name="
      @database_name.inspect(io)
      io << ", direct_path_parallel_load="
      @direct_path_parallel_load.inspect(io)
      io << ", fail_tasks_on_lob_truncation="
      @fail_tasks_on_lob_truncation.inspect(io)
      io << ", number_datatype_scale="
      @number_datatype_scale.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", port="
      @port.inspect(io)
      io << ", read_table_space_name="
      @read_table_space_name.inspect(io)
      io << ", retry_interval="
      @retry_interval.inspect(io)
      io << ", security_db_encryption="
      io << "[REDACTED]"
      io << ", security_db_encryption_name="
      @security_db_encryption_name.inspect(io)
      io << ", server_name="
      @server_name.inspect(io)
      io << ", spatial_data_option_to_geo_json_function_name="
      @spatial_data_option_to_geo_json_function_name.inspect(io)
      io << ", standby_delay_time="
      @standby_delay_time.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", use_b_file="
      @use_b_file.inspect(io)
      io << ", use_direct_path_full_load="
      @use_direct_path_full_load.inspect(io)
      io << ", use_logminer_reader="
      @use_logminer_reader.inspect(io)
      io << ", secrets_manager_access_role_arn="
      @secrets_manager_access_role_arn.inspect(io)
      io << ", secrets_manager_secret_id="
      @secrets_manager_secret_id.inspect(io)
      io << ", secrets_manager_oracle_asm_access_role_arn="
      @secrets_manager_oracle_asm_access_role_arn.inspect(io)
      io << ", secrets_manager_oracle_asm_secret_id="
      @secrets_manager_oracle_asm_secret_id.inspect(io)
      io << ", trim_space_in_char="
      @trim_space_in_char.inspect(io)
      io << ", convert_timestamp_with_zone_to_utc="
      @convert_timestamp_with_zone_to_utc.inspect(io)
      io << ", open_transaction_window="
      @open_transaction_window.inspect(io)
      io << ", authentication_method="
      @authentication_method.inspect(io)
      io << ">"
    end
  end

  # In response to the `DescribeOrderableReplicationInstances` operation,
  # this object describes an available replication instance. This
  # description includes the replication instance's type, engine version,
  # and allocated storage.
  class OrderableReplicationInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the replication engine.
    member engine_version : ::String, "EngineVersion"

    # The compute and memory capacity of the replication instance as defined
    # for the specified replication instance class. For example to specify
    # the instance class dms.c4.large, set this parameter to
    # `"dms.c4.large"`.
    #
    # For more information on the settings and capacities for the available
    # replication instance classes, see [Selecting the right DMS replication
    # instance for your
    # migration](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_ReplicationInstance.html#CHAP_ReplicationInstance.InDepth).
    member replication_instance_class : ::String, "ReplicationInstanceClass"

    # The type of storage used by the replication instance.
    member storage_type : ::String, "StorageType"

    # The minimum amount of storage (in gigabytes) that can be allocated for
    # the replication instance.
    member min_allocated_storage : ::Int32, "MinAllocatedStorage", default: 0

    # The minimum amount of storage (in gigabytes) that can be allocated for
    # the replication instance.
    member max_allocated_storage : ::Int32, "MaxAllocatedStorage", default: 0

    # The default amount of storage (in gigabytes) that is allocated for the
    # replication instance.
    member default_allocated_storage : ::Int32, "DefaultAllocatedStorage", default: 0

    # The amount of storage (in gigabytes) that is allocated for the
    # replication instance.
    member included_allocated_storage : ::Int32, "IncludedAllocatedStorage", default: 0

    # List of Availability Zones for this replication instance.
    member availability_zones : ::Array(::String), "AvailabilityZones"

    # The value returned when the specified `EngineVersion` of the
    # replication instance is in Beta or test mode. This indicates some
    # features might not work as expected.
    #
    # **Note:**
    #
    # DMS supports the `ReleaseStatus` parameter in versions 3.1.4 and
    # later.
    member release_status : (AWS::DatabaseMigrationService::ReleaseStatusValues | ::String), "ReleaseStatus", converter: AWS::DatabaseMigrationService::Converters::ReleaseStatusValues

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::OriginTypeValue, OriginTypeValue,
    {Source, "SOURCE", ""},
    {Target, "TARGET", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::ParquetVersionValue, ParquetVersionValue,
    {Parquet10, "parquet-1-0", ""},
    {Parquet20, "parquet-2-0", ""},
  )

  # Describes a maintenance action pending for an DMS resource, including
  # when and how it will be applied. This data type is a response element to
  # the `DescribePendingMaintenanceActions` operation.
  class PendingMaintenanceAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of pending maintenance action that is available for the
    # resource.
    member action : ::String, "Action"

    # The date of the maintenance window when the action is to be applied.
    # The maintenance action is applied to the resource during its first
    # maintenance window after this date. If this date is specified, any
    # `next-maintenance` opt-in requests are ignored.
    member auto_applied_after_date : ::Time, "AutoAppliedAfterDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the maintenance action will be automatically applied.
    # The maintenance action is applied to the resource on this date
    # regardless of the maintenance window for the resource. If this date is
    # specified, any `immediate` opt-in requests are ignored.
    member forced_apply_date : ::Time, "ForcedApplyDate", converter: AWS::JSON::EpochSecondsConverter

    # The type of opt-in request that has been received for the resource.
    member opt_in_status : ::String, "OptInStatus"

    # The effective date when the pending maintenance action will be applied
    # to the resource. This date takes into account opt-in requests received
    # from the `ApplyPendingMaintenanceAction` API operation, and also the
    # `AutoAppliedAfterDate` and `ForcedApplyDate` parameter values. This
    # value is blank if an opt-in request has not been received and nothing
    # has been specified for `AutoAppliedAfterDate` or `ForcedApplyDate`.
    member current_apply_date : ::Time, "CurrentApplyDate", converter: AWS::JSON::EpochSecondsConverter

    # A description providing more detail about the maintenance action.
    member description : ::String, "Description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::PluginNameValue, PluginNameValue,
    {NoPreference, "no-preference", ""},
    {TestDecoding, "test-decoding", ""},
    {Pglogical, "pglogical", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::PostgreSQLAuthenticationMethod, PostgreSQLAuthenticationMethod,
    {Password, "password", ""},
    {Iam, "iam", ""},
  )

  # Provides information that defines a PostgreSQL endpoint.
  class PostgreSQLSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # For use with change data capture (CDC) only, this attribute has DMS
    # bypass foreign keys and user triggers to reduce the time it takes to
    # bulk load data.
    #
    # Example: `afterConnectScript=SET session_replication_role='replica'`
    member after_connect_script : ::String, "AfterConnectScript"

    # To capture DDL events, DMS creates various artifacts in the PostgreSQL
    # database when the task starts. You can later remove these artifacts.
    #
    # The default value is `true`.
    #
    # If this value is set to `N`, you don't have to create tables or
    # triggers on the source database.
    member capture_ddls : ::Bool, "CaptureDdls"

    # Specifies the maximum size (in KB) of any .csv file used to transfer
    # data to PostgreSQL.
    #
    # The default value is 32,768 KB (32 MB).
    #
    # Example: `maxFileSize=512`
    member max_file_size : ::Int32, "MaxFileSize"

    # Database name for the endpoint.
    member database_name : ::String, "DatabaseName"

    # The schema in which the operational DDL database artifacts are
    # created.
    #
    # The default value is `public`.
    #
    # Example: `ddlArtifactsSchema=xyzddlschema;`
    member ddl_artifacts_schema : ::String, "DdlArtifactsSchema"

    # Sets the client statement timeout for the PostgreSQL instance, in
    # seconds. The default value is 60 seconds.
    #
    # Example: `executeTimeout=100;`
    member execute_timeout : ::Int32, "ExecuteTimeout"

    # When set to `true`, this value causes a task to fail if the actual
    # size of a LOB column is greater than the specified `LobMaxSize`.
    #
    # The default value is `false`.
    #
    # If task is set to Limited LOB mode and this option is set to true, the
    # task fails instead of truncating the LOB data.
    member fail_tasks_on_lob_truncation : ::Bool, "FailTasksOnLobTruncation"

    # The write-ahead log (WAL) heartbeat feature mimics a dummy
    # transaction. By doing this, it prevents idle logical replication slots
    # from holding onto old WAL logs, which can result in storage full
    # situations on the source. This heartbeat keeps `restart_lsn` moving
    # and prevents storage full scenarios.
    #
    # The default value is `false`.
    member heartbeat_enable : ::Bool, "HeartbeatEnable"

    # Sets the schema in which the heartbeat artifacts are created.
    #
    # The default value is `public`.
    member heartbeat_schema : ::String, "HeartbeatSchema"

    # Sets the WAL heartbeat frequency (in minutes).
    #
    # The default value is 5 minutes.
    member heartbeat_frequency : ::Int32, "HeartbeatFrequency"

    # Endpoint connection password.
    member password : ::String, "Password"

    # Endpoint TCP port. The default is 5432.
    member port : ::Int32, "Port"

    # The host name of the endpoint database.
    #
    # For an Amazon RDS PostgreSQL instance, this is the output of
    # [DescribeDBInstances](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeDBInstances.html),
    # in the `Endpoint.Address` field.
    #
    # For an Aurora PostgreSQL instance, this is the output of
    # [DescribeDBClusters](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeDBClusters.html),
    # in the `Endpoint` field.
    member server_name : ::String, "ServerName"

    # Endpoint connection user name.
    member username : ::String, "Username"

    # Sets the name of a previously created logical replication slot for a
    # change data capture (CDC) load of the PostgreSQL source instance.
    #
    # When used with the `CdcStartPosition` request parameter for the DMS
    # API , this attribute also makes it possible to use native CDC start
    # points. DMS verifies that the specified logical replication slot
    # exists before starting the CDC load task. It also verifies that the
    # task was created with a valid setting of `CdcStartPosition`. If the
    # specified slot doesn't exist or the task doesn't have a valid
    # `CdcStartPosition` setting, DMS raises an error.
    #
    # For more information about setting the `CdcStartPosition` request
    # parameter, see [Determining a CDC native start
    # point](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Task.CDC.html#CHAP_Task.CDC.StartPoint.Native)
    # in the *Database Migration Service User Guide*. For more information
    # about using `CdcStartPosition`, see
    # [CreateReplicationTask](https://docs.aws.amazon.com/dms/latest/APIReference/API_CreateReplicationTask.html),
    # [StartReplicationTask](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartReplicationTask.html),
    # and
    # [ModifyReplicationTask](https://docs.aws.amazon.com/dms/latest/APIReference/API_ModifyReplicationTask.html).
    member slot_name : ::String, "SlotName"

    # Specifies the plugin to use to create a replication slot.
    #
    # The default value is `pglogical`.
    member plugin_name : (AWS::DatabaseMigrationService::PluginNameValue | ::String), "PluginName", converter: AWS::DatabaseMigrationService::Converters::PluginNameValue

    # The full Amazon Resource Name (ARN) of the IAM role that specifies DMS
    # as the trusted entity and grants the required permissions to access
    # the value in `SecretsManagerSecret`. The role must allow the
    # `iam:PassRole` action. `SecretsManagerSecret` has the value of the
    # Amazon Web Services Secrets Manager secret that allows access to the
    # PostgreSQL endpoint.
    #
    # **Note:**
    #
    # You can specify one of two sets of values for these permissions. You
    # can specify the values for this setting and `SecretsManagerSecretId`.
    # Or you can specify clear-text values for `UserName`, `Password`,
    # `ServerName`, and `Port`. You can't specify both. For more information
    # on creating this `SecretsManagerSecret` and the
    # `SecretsManagerAccessRoleArn` and `SecretsManagerSecretId` required to
    # access it, see [Using secrets to access Database Migration Service
    # resources](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#security-iam-secretsmanager)
    # in the *Database Migration Service User Guide*.
    member secrets_manager_access_role_arn : ::String, "SecretsManagerAccessRoleArn"

    # The full ARN, partial ARN, or friendly name of the
    # `SecretsManagerSecret` that contains the PostgreSQL endpoint
    # connection details.
    member secrets_manager_secret_id : ::String, "SecretsManagerSecretId"

    # Use the `TrimSpaceInChar` source endpoint setting to trim data on CHAR
    # and NCHAR data types during migration. The default value is `true`.
    member trim_space_in_char : ::Bool, "TrimSpaceInChar"

    # When true, lets PostgreSQL migrate the boolean type as boolean. By
    # default, PostgreSQL migrates booleans as `varchar(5)`. You must set
    # this setting on both the source and target endpoints for it to take
    # effect.
    #
    # The default value is `false`.
    member map_boolean_as_boolean : ::Bool, "MapBooleanAsBoolean"

    # When true, DMS migrates JSONB values as CLOB.
    #
    # The default value is `false`.
    member map_jsonb_as_clob : ::Bool, "MapJsonbAsClob"

    # Sets what datatype to map LONG values as.
    #
    # The default value is `wstring`.
    member map_long_varchar_as : (AWS::DatabaseMigrationService::LongVarcharMappingType | ::String), "MapLongVarcharAs", converter: AWS::DatabaseMigrationService::Converters::LongVarcharMappingType

    # Specifies the default behavior of the replication's handling of
    # PostgreSQL- compatible endpoints that require some additional
    # configuration, such as Babelfish endpoints.
    member database_mode : (AWS::DatabaseMigrationService::DatabaseMode | ::String), "DatabaseMode", converter: AWS::DatabaseMigrationService::Converters::DatabaseMode

    # The Babelfish for Aurora PostgreSQL database name for the endpoint.
    member babelfish_database_name : ::String, "BabelfishDatabaseName"

    # Disables the Unicode source filter with PostgreSQL, for values passed
    # into the Selection rule filter on Source Endpoint column values. By
    # default DMS performs source filter comparisons using a Unicode string
    # which can cause look ups to ignore the indexes in the text columns and
    # slow down migrations.
    #
    # Unicode support should only be disabled when using a selection rule
    # filter is on a text column in the Source database that is indexed.
    member disable_unicode_source_filter : ::Bool, "DisableUnicodeSourceFilter"

    # The IAM role arn you can use to authenticate the connection to your
    # endpoint. Ensure to include `iam:PassRole` and `rds-db:connect`
    # actions in permission policy.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # This attribute allows you to specify the authentication method as "iam
    # auth".
    member authentication_method : (AWS::DatabaseMigrationService::PostgreSQLAuthenticationMethod | ::String), "AuthenticationMethod", converter: AWS::DatabaseMigrationService::Converters::PostgreSQLAuthenticationMethod

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " after_connect_script="
      @after_connect_script.inspect(io)
      io << ", capture_ddls="
      @capture_ddls.inspect(io)
      io << ", max_file_size="
      @max_file_size.inspect(io)
      io << ", database_name="
      @database_name.inspect(io)
      io << ", ddl_artifacts_schema="
      @ddl_artifacts_schema.inspect(io)
      io << ", execute_timeout="
      @execute_timeout.inspect(io)
      io << ", fail_tasks_on_lob_truncation="
      @fail_tasks_on_lob_truncation.inspect(io)
      io << ", heartbeat_enable="
      @heartbeat_enable.inspect(io)
      io << ", heartbeat_schema="
      @heartbeat_schema.inspect(io)
      io << ", heartbeat_frequency="
      @heartbeat_frequency.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", port="
      @port.inspect(io)
      io << ", server_name="
      @server_name.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", slot_name="
      @slot_name.inspect(io)
      io << ", plugin_name="
      @plugin_name.inspect(io)
      io << ", secrets_manager_access_role_arn="
      @secrets_manager_access_role_arn.inspect(io)
      io << ", secrets_manager_secret_id="
      @secrets_manager_secret_id.inspect(io)
      io << ", trim_space_in_char="
      @trim_space_in_char.inspect(io)
      io << ", map_boolean_as_boolean="
      @map_boolean_as_boolean.inspect(io)
      io << ", map_jsonb_as_clob="
      @map_jsonb_as_clob.inspect(io)
      io << ", map_long_varchar_as="
      @map_long_varchar_as.inspect(io)
      io << ", database_mode="
      @database_mode.inspect(io)
      io << ", babelfish_database_name="
      @babelfish_database_name.inspect(io)
      io << ", disable_unicode_source_filter="
      @disable_unicode_source_filter.inspect(io)
      io << ", service_access_role_arn="
      @service_access_role_arn.inspect(io)
      io << ", authentication_method="
      @authentication_method.inspect(io)
      io << ">"
    end
  end

  # Provides information that defines a PostgreSQL data provider.
  class PostgreSqlDataProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the PostgreSQL server.
    member server_name : ::String, "ServerName"

    # The port value for the PostgreSQL data provider.
    member port : ::Int32, "Port"

    # The database name on the PostgreSQL data provider.
    member database_name : ::String, "DatabaseName"

    # The SSL mode used to connect to the PostgreSQL data provider. The
    # default value is `none`.
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # The Amazon Resource Name (ARN) of the certificate used for SSL
    # connection.
    member certificate_arn : ::String, "CertificateArn"

    # The path for the Amazon S3 bucket that the application uses for
    # accessing the user-defined schema.
    member s3_path : ::String, "S3Path"

    # The ARN for the role the application uses to access its Amazon S3
    # bucket.
    member s3_access_role_arn : ::String, "S3AccessRoleArn"

    define_shape_methods
  end

  # The results returned in `describe-replications` to display the results
  # of the premigration assessment from the replication configuration.
  class PremigrationAssessmentStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of this assessment run.
    member premigration_assessment_run_arn : ::String, "PremigrationAssessmentRunArn"

    # A configurable setting you can set to `true` (the defualt setting) or
    # `false`. Use this setting to to stop the replication from starting
    # automatically if the assessment fails. This can help you evaluate the
    # issue that is preventing the replication from running successfully.
    member fail_on_assessment_failure : ::Bool, "FailOnAssessmentFailure", default: false

    # This describes the assessment run status. The status can be one of the
    # following values:
    #
    # - `cancelling`: The assessment run was canceled.
    # - `deleting`: The assessment run was deleted.
    # - `failed`: At least one individual assessment completed with a failed
    #   status.
    # - `error-provisioning`: An internal error occurred while resources
    #   were provisioned (during the `provisioning` status).
    # - `error-executing` An internal error occurred while individual
    #   assessments ran (during the `running` status).
    # - `invalid state`: The assessment run is in an unknown state.
    # - `passed`: All individual assessments have completed and none have a
    #   failed status.
    # - `provisioning`: The resources required to run individual assessments
    #   are being provisioned.
    # - `running`: Individual assessments are being run.
    # - `starting`: The assessment run is starting, but resources are not
    #   yet being provisioned for individual assessments.
    # - `warning`: At least one individual assessment completed with a
    #   warning status.
    member status : ::String, "Status"

    # The date which the assessment run was created.
    member premigration_assessment_run_creation_date : ::Time, "PremigrationAssessmentRunCreationDate", converter: AWS::JSON::EpochSecondsConverter

    member assessment_progress : AWS::DatabaseMigrationService::ReplicationTaskAssessmentRunProgress, "AssessmentProgress"

    # The last message generated by an individual assessment failure.
    member last_failure_message : ::String, "LastFailureMessage"

    # The Amazon S3 bucket that Database Migration Service Serverless
    # created to store the results of this assessment run.
    member result_location_bucket : ::String, "ResultLocationBucket"

    # The folder within an Amazon S3 bucket where you want Database
    # Migration Service to store the results of this assessment run.
    member result_location_folder : ::String, "ResultLocationFolder"

    # The supported values are `SSE_KMS` and `SSE_S3`. If these values are
    # not provided, then the files are not encrypted at rest. For more
    # information, see [Creating Amazon Web Services KMS keys to encrypt
    # Amazon S3 target
    # objects](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.S3.html#CHAP_Target.S3.KMSKeys).
    member result_encryption_mode : ::String, "ResultEncryptionMode"

    # The ARN of a custom KMS encryption key that you specify when you set
    # `ResultEncryptionMode` to `SSE_KMS`.
    member result_kms_key_arn : ::String, "ResultKmsKeyArn"

    member result_statistic : AWS::DatabaseMigrationService::ReplicationTaskAssessmentRunResultStatistic, "ResultStatistic"

    define_shape_methods
  end

  # The database object that the schema conversion operation currently uses.
  class ProcessedObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the database object.
    member name : ::String, "Name"

    # The type of the database object. For example, a table, view,
    # procedure, and so on.
    member type_ : ::String, "Type"

    # The type of the data provider. This parameter can store one of the
    # following values: `"SOURCE"` or `"TARGET"`.
    member endpoint_type : ::String, "EndpointType"

    define_shape_methods
  end

  # Provides information about the progress of the schema conversion
  # operation.
  class Progress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The percent complete for the current step of the schema conversion
    # operation.
    member progress_percent : ::Float64, "ProgressPercent", converter: AWS::JSON::Float64Converter

    # The number of objects in this schema conversion operation.
    member total_objects : ::Int64, "TotalObjects", default: 0_i64

    # The step of the schema conversion operation. This parameter can store
    # one of the following values:
    #
    # - `IN_PROGRESS` – The operation is running.
    # - `LOADING_METADATA` – Loads metadata from the source database.
    # - `COUNTING_OBJECTS` – Determines the number of objects involved in
    #   the operation.
    # - `ANALYZING` – Analyzes the source database objects.
    # - `CONVERTING` – Converts the source database objects to a format
    #   compatible with the target database.
    # - `APPLYING` – Applies the converted code to the target database.
    # - `FINISHED` – The operation completed successfully.
    member progress_step : ::String, "ProgressStep"

    # The name of the database object that the schema conversion operation
    # currently uses.
    member processed_object : AWS::DatabaseMigrationService::ProcessedObject, "ProcessedObject"

    define_shape_methods
  end

  # Information about provisioning resources for an DMS serverless
  # replication.
  class ProvisionData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current provisioning state
    member provision_state : ::String, "ProvisionState"

    # The number of capacity units the replication is using.
    member provisioned_capacity_units : ::Int32, "ProvisionedCapacityUnits", default: 0

    # The timestamp when DMS provisioned replication resources.
    member date_provisioned : ::Time, "DateProvisioned", converter: AWS::JSON::EpochSecondsConverter

    # Whether the new provisioning is available to the replication.
    member is_new_provisioning_available : ::Bool, "IsNewProvisioningAvailable", default: false

    # The timestamp when provisioning became available.
    member date_new_provisioning_data_available : ::Time, "DateNewProvisioningDataAvailable", converter: AWS::JSON::EpochSecondsConverter

    # A message describing the reason that DMS provisioned new resources for
    # the serverless replication.
    member reason_for_new_provisioning_data : ::String, "ReasonForNewProvisioningData"

    define_shape_methods
  end

  # Provides information that describes the configuration of the recommended
  # target engine on Amazon RDS.
  class RdsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the recommended target Amazon RDS engine edition.
    member engine_edition : ::String, "EngineEdition"

    # Describes the recommended target Amazon RDS instance type.
    member instance_type : ::String, "InstanceType"

    # Describes the number of virtual CPUs (vCPU) on the recommended Amazon
    # RDS DB instance that meets your requirements.
    member instance_vcpu : ::Float64, "InstanceVcpu", converter: AWS::JSON::Float64Converter

    # Describes the memory on the recommended Amazon RDS DB instance that
    # meets your requirements.
    member instance_memory : ::Float64, "InstanceMemory", converter: AWS::JSON::Float64Converter

    # Describes the storage type of the recommended Amazon RDS DB instance
    # that meets your requirements.
    #
    # Amazon RDS provides three storage types: General Purpose SSD (also
    # known as gp2 and gp3), Provisioned IOPS SSD (also known as io1), and
    # magnetic (also known as standard).
    member storage_type : ::String, "StorageType"

    # Describes the storage size of the recommended Amazon RDS DB instance
    # that meets your requirements.
    member storage_size : ::Int32, "StorageSize"

    # Describes the number of I/O operations completed each second (IOPS) on
    # the recommended Amazon RDS DB instance that meets your requirements.
    member storage_iops : ::Int32, "StorageIops"

    # Describes the deployment option for the recommended Amazon RDS DB
    # instance. The deployment options include Multi-AZ and Single-AZ
    # deployments. Valid values include `"MULTI_AZ"` and `"SINGLE_AZ"`.
    member deployment_option : ::String, "DeploymentOption"

    # Describes the recommended target Amazon RDS engine version.
    member engine_version : ::String, "EngineVersion"

    define_shape_methods
  end

  # Provides information that describes a recommendation of a target engine
  # on Amazon RDS.
  class RdsRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Supplemental information about the requirements to the recommended
    # target database on Amazon RDS.
    member requirements_to_target : AWS::DatabaseMigrationService::RdsRequirements, "RequirementsToTarget"

    # Supplemental information about the configuration of the recommended
    # target database on Amazon RDS.
    member target_configuration : AWS::DatabaseMigrationService::RdsConfiguration, "TargetConfiguration"

    define_shape_methods
  end

  # Provides information that describes the requirements to the target
  # engine on Amazon RDS.
  class RdsRequirements
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The required target Amazon RDS engine edition.
    member engine_edition : ::String, "EngineEdition"

    # The required number of virtual CPUs (vCPU) on the Amazon RDS DB
    # instance.
    member instance_vcpu : ::Float64, "InstanceVcpu", converter: AWS::JSON::Float64Converter

    # The required memory on the Amazon RDS DB instance.
    member instance_memory : ::Float64, "InstanceMemory", converter: AWS::JSON::Float64Converter

    # The required Amazon RDS DB instance storage size.
    member storage_size : ::Int32, "StorageSize"

    # The required number of I/O operations completed each second (IOPS) on
    # your Amazon RDS DB instance.
    member storage_iops : ::Int32, "StorageIops"

    # The required deployment option for the Amazon RDS DB instance. Valid
    # values include `"MULTI_AZ"` for Multi-AZ deployments and `"SINGLE_AZ"`
    # for Single-AZ deployments.
    member deployment_option : ::String, "DeploymentOption"

    # The required target Amazon RDS engine version.
    member engine_version : ::String, "EngineVersion"

    define_shape_methods
  end

  class RebootReplicationInstanceMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn", required: true

    # If this parameter is `true`, the reboot is conducted through a
    # Multi-AZ failover. If the instance isn't configured for Multi-AZ, then
    # you can't specify `true`. ( `--force-planned-failover` and
    # `--force-failover` can't both be set to `true`.)
    member force_failover : ::Bool, "ForceFailover"

    # If this parameter is `true`, the reboot is conducted through a planned
    # Multi-AZ failover where resources are released and cleaned up prior to
    # conducting the failover. If the instance isn''t configured for
    # Multi-AZ, then you can't specify `true`. ( `--force-planned-failover`
    # and `--force-failover` can't both be set to `true`.)
    member force_planned_failover : ::Bool, "ForcePlannedFailover"

    define_shape_methods
  end

  class RebootReplicationInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication instance that is being rebooted.
    member replication_instance : AWS::DatabaseMigrationService::ReplicationInstance, "ReplicationInstance"

    define_shape_methods
  end

  # Provides information that describes a recommendation of a target engine.
  #
  # A *recommendation* is a set of possible Amazon Web Services target
  # engines that you can choose to migrate your source on-premises database.
  # In this set, Fleet Advisor suggests a single target engine as the right
  # sized migration destination. To determine this rightsized migration
  # destination, Fleet Advisor uses the inventory metadata and metrics from
  # data collector. You can use recommendations before the start of
  # migration to save costs and reduce risks.
  #
  # With recommendations, you can explore different target options and
  # compare metrics, so you can make an informed decision when you choose
  # the migration target.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the source database for which Fleet Advisor provided
    # this recommendation.
    member database_id : ::String, "DatabaseId"

    # The name of the target engine. Valid values include
    # `"rds-aurora-mysql"`, `"rds-aurora-postgresql"`, `"rds-mysql"`,
    # `"rds-oracle"`, `"rds-sql-server"`, and `"rds-postgresql"`.
    member engine_name : ::String, "EngineName"

    # The date when Fleet Advisor created the target engine recommendation.
    member created_date : ::String, "CreatedDate"

    # The status of the target engine recommendation. Valid values include
    # `"alternate"`, `"in-progress"`, `"not-viable"`, and `"recommended"`.
    member status : ::String, "Status"

    # Indicates that this target is the rightsized migration destination.
    member preferred : ::Bool, "Preferred"

    # The settings in JSON format for the preferred target engine
    # parameters. These parameters include capacity, resource utilization,
    # and the usage type (production, development, or testing).
    member settings : AWS::DatabaseMigrationService::RecommendationSettings, "Settings"

    # The recommendation of a target engine for the specified source
    # database.
    member data : AWS::DatabaseMigrationService::RecommendationData, "Data"

    define_shape_methods
  end

  # Provides information about the target engine for the specified source
  # database.
  class RecommendationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The recommendation of a target Amazon RDS database engine.
    member rds_engine : AWS::DatabaseMigrationService::RdsRecommendation, "RdsEngine"

    define_shape_methods
  end

  # Provides information about the required target engine settings.
  class RecommendationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The size of your target instance. Fleet Advisor calculates this value
    # based on your data collection type, such as total capacity and
    # resource utilization. Valid values include `"total-capacity"` and
    # `"utilization"`.
    member instance_sizing_type : ::String, "InstanceSizingType", required: true

    # **Required.**
    # The deployment option for your target engine. For production
    # databases, Fleet Advisor chooses Multi-AZ deployment. For development
    # or test databases, Fleet Advisor chooses Single-AZ deployment. Valid
    # values include `"development"` and `"production"`.
    member workload_type : ::String, "WorkloadType", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::RedisAuthTypeValue, RedisAuthTypeValue,
    {None, "none", ""},
    {AuthRole, "auth-role", ""},
    {AuthToken, "auth-token", ""},
  )

  # Provides information that defines a Redis target endpoint.
  class RedisSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Fully qualified domain name of the endpoint.
    member server_name : ::String, "ServerName", required: true

    # **Required.**
    # Transmission Control Protocol (TCP) port for the endpoint.
    member port : ::Int32, "Port", default: 0, required: true

    # The connection to a Redis target endpoint using Transport Layer
    # Security (TLS). Valid values include `plaintext` and `ssl-encryption`.
    # The default is `ssl-encryption`. The `ssl-encryption` option makes an
    # encrypted connection. Optionally, you can identify an Amazon Resource
    # Name (ARN) for an SSL certificate authority (CA) using the
    # `SslCaCertificateArn`setting. If an ARN isn't given for a CA, DMS uses
    # the Amazon root CA.
    #
    # The `plaintext` option doesn't provide Transport Layer Security (TLS)
    # encryption for traffic between endpoint and database.
    member ssl_security_protocol : (AWS::DatabaseMigrationService::SslSecurityProtocolValue | ::String), "SslSecurityProtocol", converter: AWS::DatabaseMigrationService::Converters::SslSecurityProtocolValue

    # The type of authentication to perform when connecting to a Redis
    # target. Options include `none`, `auth-token`, and `auth-role`. The
    # `auth-token` option requires an `AuthPassword` value to be provided.
    # The `auth-role` option requires `AuthUserName` and `AuthPassword`
    # values to be provided.
    member auth_type : (AWS::DatabaseMigrationService::RedisAuthTypeValue | ::String), "AuthType", converter: AWS::DatabaseMigrationService::Converters::RedisAuthTypeValue

    # The user name provided with the `auth-role` option of the `AuthType`
    # setting for a Redis target endpoint.
    member auth_user_name : ::String, "AuthUserName"

    # The password provided with the `auth-role` and `auth-token` options of
    # the `AuthType` setting for a Redis target endpoint.
    member auth_password : ::String, "AuthPassword"

    # The Amazon Resource Name (ARN) for the certificate authority (CA) that
    # DMS uses to connect to your Redis target endpoint.
    member ssl_ca_certificate_arn : ::String, "SslCaCertificateArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " server_name="
      @server_name.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", ssl_security_protocol="
      @ssl_security_protocol.inspect(io)
      io << ", auth_type="
      @auth_type.inspect(io)
      io << ", auth_user_name="
      @auth_user_name.inspect(io)
      io << ", auth_password="
      io << "[REDACTED]"
      io << ", ssl_ca_certificate_arn="
      @ssl_ca_certificate_arn.inspect(io)
      io << ">"
    end
  end

  # Provides information that defines an Amazon Redshift data provider.
  class RedshiftDataProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Redshift server.
    member server_name : ::String, "ServerName"

    # The port value for the Amazon Redshift data provider.
    member port : ::Int32, "Port"

    # The database name on the Amazon Redshift data provider.
    member database_name : ::String, "DatabaseName"

    # The path for the Amazon S3 bucket that the application uses for
    # accessing the user-defined schema.
    member s3_path : ::String, "S3Path"

    # The ARN for the role the application uses to access its Amazon S3
    # bucket.
    member s3_access_role_arn : ::String, "S3AccessRoleArn"

    define_shape_methods
  end

  # Provides information that defines an Amazon Redshift endpoint.
  class RedshiftSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A value that indicates to allow any date format, including invalid
    # formats such as 00/00/00 00:00:00, to be loaded without generating an
    # error. You can choose `true` or `false` (the default).
    #
    # This parameter applies only to TIMESTAMP and DATE columns. Always use
    # ACCEPTANYDATE with the DATEFORMAT parameter. If the date format for
    # the data doesn't match the DATEFORMAT specification, Amazon Redshift
    # inserts a NULL value into that field.
    member accept_any_date : ::Bool, "AcceptAnyDate"

    # Code to run after connecting. This parameter should contain the code
    # itself, not the name of a file containing the code.
    member after_connect_script : ::String, "AfterConnectScript"

    # An S3 folder where the comma-separated-value (.csv) files are stored
    # before being uploaded to the target Redshift cluster.
    #
    # For full load mode, DMS converts source records into .csv files and
    # loads them to the *BucketFolder/TableID* path. DMS uses the Redshift
    # `COPY` command to upload the .csv files to the target table. The files
    # are deleted once the `COPY` operation has finished. For more
    # information, see
    # [COPY](https://docs.aws.amazon.com/redshift/latest/dg/r_COPY.html) in
    # the *Amazon Redshift Database Developer Guide*.
    #
    # For change-data-capture (CDC) mode, DMS creates a *NetChanges* table,
    # and loads the .csv files to this *BucketFolder/NetChangesTableID*
    # path.
    member bucket_folder : ::String, "BucketFolder"

    # The name of the intermediate S3 bucket used to store .csv files before
    # uploading data to Redshift.
    member bucket_name : ::String, "BucketName"

    # If Amazon Redshift is configured to support case sensitive schema
    # names, set `CaseSensitiveNames` to `true`. The default is `false`.
    member case_sensitive_names : ::Bool, "CaseSensitiveNames"

    # If you set `CompUpdate` to `true` Amazon Redshift applies automatic
    # compression if the table is empty. This applies even if the table
    # columns already have encodings other than `RAW`. If you set
    # `CompUpdate` to `false`, automatic compression is disabled and
    # existing column encodings aren't changed. The default is `true`.
    member comp_update : ::Bool, "CompUpdate"

    # A value that sets the amount of time to wait (in milliseconds) before
    # timing out, beginning from when you initially establish a connection.
    member connection_timeout : ::Int32, "ConnectionTimeout"

    # The name of the Amazon Redshift data warehouse (service) that you are
    # working with.
    member database_name : ::String, "DatabaseName"

    # The date format that you are using. Valid values are `auto`
    # (case-sensitive), your date format string enclosed in quotes, or NULL.
    # If this parameter is left unset (NULL), it defaults to a format of
    # 'YYYY-MM-DD'. Using `auto` recognizes most strings, even some that
    # aren't supported when you use a date format string.
    #
    # If your date and time values use formats different from each other,
    # set this to `auto`.
    member date_format : ::String, "DateFormat"

    # A value that specifies whether DMS should migrate empty CHAR and
    # VARCHAR fields as NULL. A value of `true` sets empty CHAR and VARCHAR
    # fields to null. The default is `false`.
    member empty_as_null : ::Bool, "EmptyAsNull"

    # The type of server-side encryption that you want to use for your data.
    # This encryption type is part of the endpoint settings or the extra
    # connections attributes for Amazon S3. You can choose either `SSE_S3`
    # (the default) or `SSE_KMS`.
    #
    # **Note:**
    #
    # For the `ModifyEndpoint` operation, you can change the existing value
    # of the `EncryptionMode` parameter from `SSE_KMS` to `SSE_S3`. But you
    # can’t change the existing value from `SSE_S3` to `SSE_KMS`.
    #
    # To use `SSE_S3`, create an Identity and Access Management (IAM) role
    # with a policy that allows `"arn:aws:s3:::*"` to use the following
    # actions: `"s3:PutObject", "s3:ListBucket"`
    member encryption_mode : (AWS::DatabaseMigrationService::EncryptionModeValue | ::String), "EncryptionMode", converter: AWS::DatabaseMigrationService::Converters::EncryptionModeValue

    # This setting is only valid for a full-load migration task. Set
    # `ExplicitIds` to `true` to have tables with `IDENTITY` columns
    # override their auto-generated values with explicit values loaded from
    # the source data files used to populate the tables. The default is
    # `false`.
    member explicit_ids : ::Bool, "ExplicitIds"

    # The number of threads used to upload a single file. This parameter
    # accepts a value from 1 through 64. It defaults to 10.
    #
    # The number of parallel streams used to upload a single .csv file to an
    # S3 bucket using S3 Multipart Upload. For more information, see
    # [Multipart upload
    # overview](https://docs.aws.amazon.com/AmazonS3/latest/dev/mpuoverview.html).
    #
    # `FileTransferUploadStreams` accepts a value from 1 through 64. It
    # defaults to 10.
    member file_transfer_upload_streams : ::Int32, "FileTransferUploadStreams"

    # The amount of time to wait (in seconds) before timing out of
    # operations performed by DMS on a Redshift cluster, such as Redshift
    # COPY, INSERT, DELETE, and UPDATE.
    member load_timeout : ::Int32, "LoadTimeout"

    # The maximum size (in KB) of any .csv file used to load data on an S3
    # bucket and transfer data to Amazon Redshift. It defaults to 1048576KB
    # (1 GB).
    member max_file_size : ::Int32, "MaxFileSize"

    # The password for the user named in the `username` property.
    member password : ::String, "Password"

    # The port number for Amazon Redshift. The default value is 5439.
    member port : ::Int32, "Port"

    # A value that specifies to remove surrounding quotation marks from
    # strings in the incoming data. All characters within the quotation
    # marks, including delimiters, are retained. Choose `true` to remove
    # quotation marks. The default is `false`.
    member remove_quotes : ::Bool, "RemoveQuotes"

    # A list of characters that you want to replace. Use with
    # `ReplaceChars`.
    member replace_invalid_chars : ::String, "ReplaceInvalidChars"

    # A value that specifies to replaces the invalid characters specified in
    # `ReplaceInvalidChars`, substituting the specified characters instead.
    # The default is `"?"`.
    member replace_chars : ::String, "ReplaceChars"

    # The name of the Amazon Redshift cluster you are using.
    member server_name : ::String, "ServerName"

    # The Amazon Resource Name (ARN) of the IAM role that has access to the
    # Amazon Redshift service. The role must allow the `iam:PassRole`
    # action.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # The KMS key ID. If you are using `SSE_KMS` for the `EncryptionMode`,
    # provide this key ID. The key that you use needs an attached policy
    # that enables IAM user permissions and allows use of the key.
    member server_side_encryption_kms_key_id : ::String, "ServerSideEncryptionKmsKeyId"

    # The time format that you want to use. Valid values are `auto`
    # (case-sensitive), `'timeformat_string'`, `'epochsecs'`, or
    # `'epochmillisecs'`. It defaults to 10. Using `auto` recognizes most
    # strings, even some that aren't supported when you use a time format
    # string.
    #
    # If your date and time values use formats different from each other,
    # set this parameter to `auto`.
    member time_format : ::String, "TimeFormat"

    # A value that specifies to remove the trailing white space characters
    # from a VARCHAR string. This parameter applies only to columns with a
    # VARCHAR data type. Choose `true` to remove unneeded white space. The
    # default is `false`.
    member trim_blanks : ::Bool, "TrimBlanks"

    # A value that specifies to truncate data in columns to the appropriate
    # number of characters, so that the data fits in the column. This
    # parameter applies only to columns with a VARCHAR or CHAR data type,
    # and rows with a size of 4 MB or less. Choose `true` to truncate data.
    # The default is `false`.
    member truncate_columns : ::Bool, "TruncateColumns"

    # An Amazon Redshift user name for a registered user.
    member username : ::String, "Username"

    # The size (in KB) of the in-memory file write buffer used when
    # generating .csv files on the local disk at the DMS replication
    # instance. The default value is 1000 (buffer size is 1000KB).
    member write_buffer_size : ::Int32, "WriteBufferSize"

    # The full Amazon Resource Name (ARN) of the IAM role that specifies DMS
    # as the trusted entity and grants the required permissions to access
    # the value in `SecretsManagerSecret`. The role must allow the
    # `iam:PassRole` action. `SecretsManagerSecret` has the value of the
    # Amazon Web Services Secrets Manager secret that allows access to the
    # Amazon Redshift endpoint.
    #
    # **Note:**
    #
    # You can specify one of two sets of values for these permissions. You
    # can specify the values for this setting and `SecretsManagerSecretId`.
    # Or you can specify clear-text values for `UserName`, `Password`,
    # `ServerName`, and `Port`. You can't specify both. For more information
    # on creating this `SecretsManagerSecret` and the
    # `SecretsManagerAccessRoleArn` and `SecretsManagerSecretId` required to
    # access it, see [Using secrets to access Database Migration Service
    # resources](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#security-iam-secretsmanager)
    # in the *Database Migration Service User Guide*.
    member secrets_manager_access_role_arn : ::String, "SecretsManagerAccessRoleArn"

    # The full ARN, partial ARN, or friendly name of the
    # `SecretsManagerSecret` that contains the Amazon Redshift endpoint
    # connection details.
    member secrets_manager_secret_id : ::String, "SecretsManagerSecretId"

    # When true, lets Redshift migrate the boolean type as boolean. By
    # default, Redshift migrates booleans as `varchar(1)`. You must set this
    # setting on both the source and target endpoints for it to take effect.
    member map_boolean_as_boolean : ::Bool, "MapBooleanAsBoolean"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " accept_any_date="
      @accept_any_date.inspect(io)
      io << ", after_connect_script="
      @after_connect_script.inspect(io)
      io << ", bucket_folder="
      @bucket_folder.inspect(io)
      io << ", bucket_name="
      @bucket_name.inspect(io)
      io << ", case_sensitive_names="
      @case_sensitive_names.inspect(io)
      io << ", comp_update="
      @comp_update.inspect(io)
      io << ", connection_timeout="
      @connection_timeout.inspect(io)
      io << ", database_name="
      @database_name.inspect(io)
      io << ", date_format="
      @date_format.inspect(io)
      io << ", empty_as_null="
      @empty_as_null.inspect(io)
      io << ", encryption_mode="
      @encryption_mode.inspect(io)
      io << ", explicit_ids="
      @explicit_ids.inspect(io)
      io << ", file_transfer_upload_streams="
      @file_transfer_upload_streams.inspect(io)
      io << ", load_timeout="
      @load_timeout.inspect(io)
      io << ", max_file_size="
      @max_file_size.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", port="
      @port.inspect(io)
      io << ", remove_quotes="
      @remove_quotes.inspect(io)
      io << ", replace_invalid_chars="
      @replace_invalid_chars.inspect(io)
      io << ", replace_chars="
      @replace_chars.inspect(io)
      io << ", server_name="
      @server_name.inspect(io)
      io << ", service_access_role_arn="
      @service_access_role_arn.inspect(io)
      io << ", server_side_encryption_kms_key_id="
      @server_side_encryption_kms_key_id.inspect(io)
      io << ", time_format="
      @time_format.inspect(io)
      io << ", trim_blanks="
      @trim_blanks.inspect(io)
      io << ", truncate_columns="
      @truncate_columns.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", write_buffer_size="
      @write_buffer_size.inspect(io)
      io << ", secrets_manager_access_role_arn="
      @secrets_manager_access_role_arn.inspect(io)
      io << ", secrets_manager_secret_id="
      @secrets_manager_secret_id.inspect(io)
      io << ", map_boolean_as_boolean="
      @map_boolean_as_boolean.inspect(io)
      io << ">"
    end
  end

  class RefreshSchemasMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # endpoint.
    member endpoint_arn : ::String, "EndpointArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn", required: true

    define_shape_methods
  end

  class RefreshSchemasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the refreshed schema.
    member refresh_schemas_status : AWS::DatabaseMigrationService::RefreshSchemasStatus, "RefreshSchemasStatus"

    define_shape_methods
  end

  # Provides information that describes status of a schema at an endpoint
  # specified by the `DescribeRefreshSchemaStatus` operation.
  class RefreshSchemasStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # endpoint.
    member endpoint_arn : ::String, "EndpointArn"

    # The Amazon Resource Name (ARN) of the replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn"

    # The status of the schema.
    member status : (AWS::DatabaseMigrationService::RefreshSchemasStatusTypeValue | ::String), "Status", converter: AWS::DatabaseMigrationService::Converters::RefreshSchemasStatusTypeValue

    # The date the schema was last refreshed.
    member last_refresh_date : ::Time, "LastRefreshDate", converter: AWS::JSON::EpochSecondsConverter

    # The last failure message for the schema.
    member last_failure_message : ::String, "LastFailureMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::RefreshSchemasStatusTypeValue, RefreshSchemasStatusTypeValue,
    {Successful, "successful", ""},
    {Failed, "failed", ""},
    {Refreshing, "refreshing", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::ReleaseStatusValues, ReleaseStatusValues,
    {Beta, "beta", ""},
    {Prod, "prod", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::ReloadOptionValue, ReloadOptionValue,
    {DataReload, "data-reload", ""},
    {ValidateOnly, "validate-only", ""},
  )

  class ReloadReplicationTablesMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name of the replication config for which to reload
    # tables.
    member replication_config_arn : ::String, "ReplicationConfigArn", required: true

    # **Required.**
    # The list of tables to reload.
    member tables_to_reload : ::Array(AWS::DatabaseMigrationService::TableToReload), "TablesToReload", required: true

    # Options for reload. Specify `data-reload` to reload the data and
    # re-validate it if validation is enabled. Specify `validate-only` to
    # re-validate the table. This option applies only when validation is
    # enabled for the replication.
    member reload_option : (AWS::DatabaseMigrationService::ReloadOptionValue | ::String), "ReloadOption", converter: AWS::DatabaseMigrationService::Converters::ReloadOptionValue

    define_shape_methods
  end

  class ReloadReplicationTablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the replication config for which to reload
    # tables.
    member replication_config_arn : ::String, "ReplicationConfigArn"

    define_shape_methods
  end

  class ReloadTablesMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication task.
    member replication_task_arn : ::String, "ReplicationTaskArn", required: true

    # **Required.**
    # The name and schema of the table to be reloaded.
    member tables_to_reload : ::Array(AWS::DatabaseMigrationService::TableToReload), "TablesToReload", required: true

    # Options for reload. Specify `data-reload` to reload the data and
    # re-validate it if validation is enabled. Specify `validate-only` to
    # re-validate the table. This option applies only when validation is
    # enabled for the task.
    #
    # Valid values: data-reload, validate-only
    #
    # Default value is data-reload.
    member reload_option : (AWS::DatabaseMigrationService::ReloadOptionValue | ::String), "ReloadOption", converter: AWS::DatabaseMigrationService::Converters::ReloadOptionValue

    define_shape_methods
  end

  class ReloadTablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the replication task.
    member replication_task_arn : ::String, "ReplicationTaskArn"

    define_shape_methods
  end

  # Removes one or more tags from an DMS resource.
  class RemoveTagsFromResourceMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An DMS resource from which you want to remove tag(s). The value for
    # this parameter is an Amazon Resource Name (ARN).
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tag key (name) of the tag to be removed.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class RemoveTagsFromResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Provides information that describes a serverless replication created by
  # the `CreateReplication` operation.
  class Replication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the `ReplicationConfig` associated with the
    # replication.
    member replication_config_identifier : ::String, "ReplicationConfigIdentifier"

    # The Amazon Resource Name for the `ReplicationConfig` associated with
    # the replication.
    member replication_config_arn : ::String, "ReplicationConfigArn"

    # The Amazon Resource Name for an existing `Endpoint` the serverless
    # replication uses for its data source.
    member source_endpoint_arn : ::String, "SourceEndpointArn"

    # The Amazon Resource Name for an existing `Endpoint` the serverless
    # replication uses for its data target.
    member target_endpoint_arn : ::String, "TargetEndpointArn"

    # The type of the serverless replication.
    member replication_type : (AWS::DatabaseMigrationService::MigrationTypeValue | ::String), "ReplicationType", converter: AWS::DatabaseMigrationService::Converters::MigrationTypeValue

    # The current status of the serverless replication.
    member status : ::String, "Status"

    # Information about provisioning resources for an DMS serverless
    # replication.
    member provision_data : AWS::DatabaseMigrationService::ProvisionData, "ProvisionData"

    # The status output of premigration assessment in describe-replications.
    member premigration_assessment_statuses : ::Array(AWS::DatabaseMigrationService::PremigrationAssessmentStatus), "PremigrationAssessmentStatuses"

    # The reason the replication task was stopped. This response parameter
    # can return one of the following values:
    #
    # - `"Stop Reason NORMAL"`
    # - `"Stop Reason RECOVERABLE_ERROR"`
    # - `"Stop Reason FATAL_ERROR"`
    # - `"Stop Reason FULL_LOAD_ONLY_FINISHED"`
    # - `"Stop Reason STOPPED_AFTER_FULL_LOAD"` – Full load completed,
    #   with cached changes not applied
    # - `"Stop Reason STOPPED_AFTER_CACHED_EVENTS"` – Full load completed,
    #   with cached changes applied
    # - `"Stop Reason EXPRESS_LICENSE_LIMITS_REACHED"`
    # - `"Stop Reason STOPPED_AFTER_DDL_APPLY"` – User-defined stop task
    #   after DDL applied
    # - `"Stop Reason STOPPED_DUE_TO_LOW_MEMORY"`
    # - `"Stop Reason STOPPED_DUE_TO_LOW_DISK"`
    # - `"Stop Reason STOPPED_AT_SERVER_TIME"` – User-defined server time
    #   for stopping task
    # - `"Stop Reason STOPPED_AT_COMMIT_TIME"` – User-defined commit time
    #   for stopping task
    # - `"Stop Reason RECONFIGURATION_RESTART"`
    # - `"Stop Reason RECYCLE_TASK"`
    member stop_reason : ::String, "StopReason"

    # Error and other information about why a serverless replication failed.
    member failure_messages : ::Array(::String), "FailureMessages"

    # This object provides a collection of statistics about a serverless
    # replication.
    member replication_stats : AWS::DatabaseMigrationService::ReplicationStats, "ReplicationStats"

    # The type of replication to start.
    member start_replication_type : ::String, "StartReplicationType"

    # Indicates the start time for a change data capture (CDC) operation.
    # Use either `CdcStartTime` or `CdcStartPosition` to specify when you
    # want a CDC operation to start. Specifying both values results in an
    # error.
    member cdc_start_time : ::Time, "CdcStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the start time for a change data capture (CDC) operation.
    # Use either `CdcStartTime` or `CdcStartPosition` to specify when you
    # want a CDC operation to start. Specifying both values results in an
    # error.
    member cdc_start_position : ::String, "CdcStartPosition"

    # Indicates when you want a change data capture (CDC) operation to stop.
    # The value can be either server time or commit time.
    member cdc_stop_position : ::String, "CdcStopPosition"

    # Indicates the last checkpoint that occurred during a change data
    # capture (CDC) operation. You can provide this value to the
    # `CdcStartPosition` parameter to start a CDC operation that begins at
    # that checkpoint.
    member recovery_checkpoint : ::String, "RecoveryCheckpoint"

    # The time the serverless replication was created.
    member replication_create_time : ::Time, "ReplicationCreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the serverless replication was updated.
    member replication_update_time : ::Time, "ReplicationUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when replication was last stopped.
    member replication_last_stop_time : ::Time, "ReplicationLastStopTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when DMS will deprovision the replication.
    member replication_deprovision_time : ::Time, "ReplicationDeprovisionTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the serverless replication is read-only. When set to
    # `true`, this replication is managed by DMS as part of a zero-ETL
    # integration and cannot be modified or deleted directly. You can only
    # modify or delete read-only replications through their associated
    # zero-ETL integration.
    member is_read_only : ::Bool, "IsReadOnly"

    define_shape_methods
  end

  # This object provides configuration information about a serverless
  # replication.
  class ReplicationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the `ReplicationConfig` associated with the
    # replication.
    member replication_config_identifier : ::String, "ReplicationConfigIdentifier"

    # The Amazon Resource Name (ARN) of this DMS Serverless replication
    # configuration.
    member replication_config_arn : ::String, "ReplicationConfigArn"

    # The Amazon Resource Name (ARN) of the source endpoint for this DMS
    # serverless replication configuration.
    member source_endpoint_arn : ::String, "SourceEndpointArn"

    # The Amazon Resource Name (ARN) of the target endpoint for this DMS
    # serverless replication configuration.
    member target_endpoint_arn : ::String, "TargetEndpointArn"

    # The type of the replication.
    member replication_type : (AWS::DatabaseMigrationService::MigrationTypeValue | ::String), "ReplicationType", converter: AWS::DatabaseMigrationService::Converters::MigrationTypeValue

    # Configuration parameters for provisioning an DMS serverless
    # replication.
    member compute_config : AWS::DatabaseMigrationService::ComputeConfig, "ComputeConfig"

    # Configuration parameters for an DMS serverless replication.
    member replication_settings : ::String, "ReplicationSettings"

    # Additional parameters for an DMS serverless replication.
    member supplemental_settings : ::String, "SupplementalSettings"

    # Table mappings specified in the replication.
    member table_mappings : ::String, "TableMappings"

    # The time the serverless replication config was created.
    member replication_config_create_time : ::Time, "ReplicationConfigCreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the serverless replication config was updated.
    member replication_config_update_time : ::Time, "ReplicationConfigUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the replication configuration is read-only. When set
    # to `true`, this replication configuration is managed by DMS as part of
    # a zero-ETL integration and cannot be modified or deleted directly. You
    # can only modify or delete read-only replication configurations through
    # their associated zero-ETL integration.
    member is_read_only : ::Bool, "IsReadOnly"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::ReplicationEndpointTypeValue, ReplicationEndpointTypeValue,
    {Source, "source", ""},
    {Target, "target", ""},
  )

  # Provides information that defines a replication instance.
  class ReplicationInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication instance identifier is a required parameter. This
    # parameter is stored as a lowercase string.
    #
    # Constraints:
    #
    # - Must contain 1-63 alphanumeric characters or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `myrepinstance`
    member replication_instance_identifier : ::String, "ReplicationInstanceIdentifier"

    # The compute and memory capacity of the replication instance as defined
    # for the specified replication instance class. It is a required
    # parameter, although a default value is pre-selected in the DMS
    # console.
    #
    # For more information on the settings and capacities for the available
    # replication instance classes, see [Selecting the right DMS replication
    # instance for your
    # migration](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_ReplicationInstance.html#CHAP_ReplicationInstance.InDepth).
    member replication_instance_class : ::String, "ReplicationInstanceClass"

    # The status of the replication instance. The possible return values
    # include:
    #
    # - `"available"`
    # - `"creating"`
    # - `"deleted"`
    # - `"deleting"`
    # - `"failed"`
    # - `"modifying"`
    # - `"upgrading"`
    # - `"rebooting"`
    # - `"resetting-master-credentials"`
    # - `"storage-full"`
    # - `"incompatible-credentials"`
    # - `"incompatible-network"`
    # - `"maintenance"`
    member replication_instance_status : ::String, "ReplicationInstanceStatus"

    # The amount of storage (in gigabytes) that is allocated for the
    # replication instance.
    member allocated_storage : ::Int32, "AllocatedStorage", default: 0

    # The time the replication instance was created.
    member instance_create_time : ::Time, "InstanceCreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The VPC security group for the instance.
    member vpc_security_groups : ::Array(AWS::DatabaseMigrationService::VpcSecurityGroupMembership), "VpcSecurityGroups"

    # The Availability Zone for the instance.
    member availability_zone : ::String, "AvailabilityZone"

    # The subnet group for the replication instance.
    member replication_subnet_group : AWS::DatabaseMigrationService::ReplicationSubnetGroup, "ReplicationSubnetGroup"

    # The maintenance window times for the replication instance. Any pending
    # upgrades to the replication instance are performed during this time.
    member preferred_maintenance_window : ::String, "PreferredMaintenanceWindow"

    # The pending modification values.
    member pending_modified_values : AWS::DatabaseMigrationService::ReplicationPendingModifiedValues, "PendingModifiedValues"

    # Specifies whether the replication instance is a Multi-AZ deployment.
    # You can't set the `AvailabilityZone` parameter if the Multi-AZ
    # parameter is set to `true`.
    member multi_az : ::Bool, "MultiAZ", default: false

    # The engine version number of the replication instance.
    #
    # If an engine version number is not specified when a replication
    # instance is created, the default is the latest engine version
    # available.
    #
    # When modifying a major engine version of an instance, also set
    # `AllowMajorVersionUpgrade` to `true`.
    member engine_version : ::String, "EngineVersion"

    # Boolean value indicating if minor version upgrades will be
    # automatically applied to the instance.
    member auto_minor_version_upgrade : ::Bool, "AutoMinorVersionUpgrade", default: false

    # An KMS key identifier that is used to encrypt the data on the
    # replication instance.
    #
    # If you don't specify a value for the `KmsKeyId` parameter, then DMS
    # uses your default encryption key.
    #
    # KMS creates the default encryption key for your Amazon Web Services
    # account. Your Amazon Web Services account has a different default
    # encryption key for each Amazon Web Services Region.
    member kms_key_id : ::String, "KmsKeyId"

    # The Amazon Resource Name (ARN) of the replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn"

    # **Deprecated.**
    #
    # The public IP address of the replication instance.
    member replication_instance_public_ip_address : ::String, "ReplicationInstancePublicIpAddress"

    # **Deprecated.**
    #
    # The private IP address of the replication instance.
    member replication_instance_private_ip_address : ::String, "ReplicationInstancePrivateIpAddress"

    # One or more public IP addresses for the replication instance.
    member replication_instance_public_ip_addresses : ::Array(::String), "ReplicationInstancePublicIpAddresses"

    # One or more private IP addresses for the replication instance.
    member replication_instance_private_ip_addresses : ::Array(::String), "ReplicationInstancePrivateIpAddresses"

    # One or more IPv6 addresses for the replication instance.
    member replication_instance_ipv6_addresses : ::Array(::String), "ReplicationInstanceIpv6Addresses"

    # Specifies the accessibility options for the replication instance. A
    # value of `true` represents an instance with a public IP address. A
    # value of `false` represents an instance with a private IP address. The
    # default value is `true`.
    member publicly_accessible : ::Bool, "PubliclyAccessible", default: false

    # The Availability Zone of the standby replication instance in a
    # Multi-AZ deployment.
    member secondary_availability_zone : ::String, "SecondaryAvailabilityZone"

    # The expiration date of the free replication instance that is part of
    # the Free DMS program.
    member free_until : ::Time, "FreeUntil", converter: AWS::JSON::EpochSecondsConverter

    # The DNS name servers supported for the replication instance to access
    # your on-premise source or target database.
    member dns_name_servers : ::String, "DnsNameServers"

    # The type of IP address protocol used by a replication instance, such
    # as IPv4 only or Dual-stack that supports both IPv4 and IPv6
    # addressing. IPv6 only is not yet supported.
    member network_type : ::String, "NetworkType"

    # Specifies the settings required for kerberos authentication when
    # replicating an instance.
    member kerberos_authentication_settings : AWS::DatabaseMigrationService::KerberosAuthenticationSettings, "KerberosAuthenticationSettings"

    define_shape_methods
  end

  # Contains metadata for a replication instance task log.
  class ReplicationInstanceTaskLog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the replication task.
    member replication_task_name : ::String, "ReplicationTaskName"

    # The Amazon Resource Name (ARN) of the replication task.
    member replication_task_arn : ::String, "ReplicationTaskArn"

    # The size, in bytes, of the replication task log.
    member replication_instance_task_log_size : ::Int64, "ReplicationInstanceTaskLogSize", default: 0_i64

    define_shape_methods
  end

  # Provides information about the values of pending modifications to a
  # replication instance. This data type is an object of the
  # [`ReplicationInstance`](https://docs.aws.amazon.com/dms/latest/APIReference/API_ReplicationInstance.html)
  # user-defined data type.
  class ReplicationPendingModifiedValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The compute and memory capacity of the replication instance as defined
    # for the specified replication instance class.
    #
    # For more information on the settings and capacities for the available
    # replication instance classes, see [Selecting the right DMS replication
    # instance for your
    # migration](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_ReplicationInstance.html#CHAP_ReplicationInstance.InDepth).
    member replication_instance_class : ::String, "ReplicationInstanceClass"

    # The amount of storage (in gigabytes) that is allocated for the
    # replication instance.
    member allocated_storage : ::Int32, "AllocatedStorage"

    # Specifies whether the replication instance is a Multi-AZ deployment.
    # You can't set the `AvailabilityZone` parameter if the Multi-AZ
    # parameter is set to `true`.
    member multi_az : ::Bool, "MultiAZ"

    # The engine version number of the replication instance.
    member engine_version : ::String, "EngineVersion"

    # The type of IP address protocol used by a replication instance, such
    # as IPv4 only or Dual-stack that supports both IPv4 and IPv6
    # addressing. IPv6 only is not yet supported.
    member network_type : ::String, "NetworkType"

    define_shape_methods
  end

  # This object provides a collection of statistics about a serverless
  # replication.
  class ReplicationStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The percent complete for the full load serverless replication.
    member full_load_progress_percent : ::Int32, "FullLoadProgressPercent", default: 0

    # The elapsed time of the replication, in milliseconds.
    member elapsed_time_millis : ::Int64, "ElapsedTimeMillis", default: 0_i64

    # The number of tables loaded for this replication.
    member tables_loaded : ::Int32, "TablesLoaded", default: 0

    # The number of tables currently loading for this replication.
    member tables_loading : ::Int32, "TablesLoading", default: 0

    # The number of tables queued for this replication.
    member tables_queued : ::Int32, "TablesQueued", default: 0

    # The number of errors that have occured for this replication.
    member tables_errored : ::Int32, "TablesErrored", default: 0

    # The date the replication was started either with a fresh start or a
    # target reload.
    member fresh_start_date : ::Time, "FreshStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the replication is scheduled to start.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the replication was stopped.
    member stop_date : ::Time, "StopDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the replication full load was started.
    member full_load_start_date : ::Time, "FullLoadStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the replication full load was finished.
    member full_load_finish_date : ::Time, "FullLoadFinishDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes a subnet group in response to a request by the
  # `DescribeReplicationSubnetGroups` operation.
  class ReplicationSubnetGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the replication instance subnet group.
    member replication_subnet_group_identifier : ::String, "ReplicationSubnetGroupIdentifier"

    # A description for the replication subnet group.
    member replication_subnet_group_description : ::String, "ReplicationSubnetGroupDescription"

    # The ID of the VPC.
    member vpc_id : ::String, "VpcId"

    # The status of the subnet group.
    member subnet_group_status : ::String, "SubnetGroupStatus"

    # The subnets that are in the subnet group.
    member subnets : ::Array(AWS::DatabaseMigrationService::Subnet), "Subnets"

    # The IP addressing protocol supported by the subnet group. This is used
    # by a replication instance with values such as IPv4 only or Dual-stack
    # that supports both IPv4 and IPv6 addressing. IPv6 only is not yet
    # supported.
    member supported_network_types : ::Array(::String), "SupportedNetworkTypes"

    # Indicates whether the replication subnet group is read-only. When set
    # to `true`, this subnet group is managed by DMS as part of a zero-ETL
    # integration and cannot be modified or deleted directly. You can only
    # modify or delete read-only subnet groups through their associated
    # zero-ETL integration.
    member is_read_only : ::Bool, "IsReadOnly"

    define_shape_methods
  end

  struct ReplicationSubnetGroupDoesNotCoverEnoughAZsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The replication subnet group does not cover enough Availability Zones
  # (AZs). Edit the replication subnet group and add more AZs.
  class ReplicationSubnetGroupDoesNotCoverEnoughAZs < ServiceError
    json_error ReplicationSubnetGroupDoesNotCoverEnoughAZsPayload, message: message, message_key: "message"
  end

  # Provides information that describes a replication task created by the
  # `CreateReplicationTask` operation.
  class ReplicationTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user-assigned replication task identifier or name.
    #
    # Constraints:
    #
    # - Must contain 1-255 alphanumeric characters or hyphens.
    # - First character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    member replication_task_identifier : ::String, "ReplicationTaskIdentifier"

    # The Amazon Resource Name (ARN) that uniquely identifies the endpoint.
    member source_endpoint_arn : ::String, "SourceEndpointArn"

    # The ARN that uniquely identifies the endpoint.
    member target_endpoint_arn : ::String, "TargetEndpointArn"

    # The ARN of the replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn"

    # The type of migration.
    member migration_type : (AWS::DatabaseMigrationService::MigrationTypeValue | ::String), "MigrationType", converter: AWS::DatabaseMigrationService::Converters::MigrationTypeValue

    # Table mappings specified in the task.
    member table_mappings : ::String, "TableMappings"

    # The settings for the replication task.
    member replication_task_settings : ::String, "ReplicationTaskSettings"

    # The status of the replication task. This response parameter can return
    # one of the following values:
    #
    # - `"moving"` – The task is being moved in response to running the
    #   [`MoveReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_MoveReplicationTask.html)
    #   operation.
    # - `"creating"` – The task is being created in response to running
    #   the
    #   [`CreateReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_CreateReplicationTask.html)
    #   operation.
    # - `"deleting"` – The task is being deleted in response to running
    #   the
    #   [`DeleteReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_DeleteReplicationTask.html)
    #   operation.
    # - `"failed"` – The task failed to successfully complete the database
    #   migration in response to running the
    #   [`StartReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartReplicationTask.html)
    #   operation.
    # - `"failed-move"` – The task failed to move in response to running
    #   the
    #   [`MoveReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_MoveReplicationTask.html)
    #   operation.
    # - `"modifying"` – The task definition is being modified in response
    #   to running the
    #   [`ModifyReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_ModifyReplicationTask.html)
    #   operation.
    # - `"ready"` – The task is in a `ready` state where it can respond to
    #   other task operations, such as
    #   [`StartReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartReplicationTask.html)
    #   or
    #   [`DeleteReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_DeleteReplicationTask.html).
    # - `"running"` – The task is performing a database migration in
    #   response to running the
    #   [`StartReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartReplicationTask.html)
    #   operation.
    # - `"starting"` – The task is preparing to perform a database
    #   migration in response to running the
    #   [`StartReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartReplicationTask.html)
    #   operation.
    # - `"stopped"` – The task has stopped in response to running the
    #   [`StopReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_StopReplicationTask.html)
    #   operation.
    # - `"stopping"` – The task is preparing to stop in response to
    #   running the
    #   [`StopReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_StopReplicationTask.html)
    #   operation.
    # - `"testing"` – The database migration specified for this task is
    #   being tested in response to running either the
    #   [`StartReplicationTaskAssessmentRun`](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartReplicationTaskAssessmentRun.html)
    #   or the
    #   [`StartReplicationTaskAssessment`](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartReplicationTaskAssessment.html)
    #   operation.
    #   [`StartReplicationTaskAssessmentRun`](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartReplicationTaskAssessmentRun.html)
    #   is an improved premigration task assessment operation. The
    #   [`StartReplicationTaskAssessment`](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartReplicationTaskAssessment.html)
    #   operation assesses data type compatibility only between the source
    #   and target database of a given migration task. In contrast,
    #   [`StartReplicationTaskAssessmentRun`](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartReplicationTaskAssessmentRun.html)
    #   enables you to specify a variety of premigration task assessments in
    #   addition to data type compatibility. These assessments include ones
    #   for the validity of primary key definitions and likely issues with
    #   database migration performance, among others.
    member status : ::String, "Status"

    # The last error (failure) message generated for the replication task.
    member last_failure_message : ::String, "LastFailureMessage"

    # The reason the replication task was stopped. This response parameter
    # can return one of the following values:
    #
    # - `"Stop Reason NORMAL"` – The task completed successfully with no
    #   additional information returned.
    # - `"Stop Reason RECOVERABLE_ERROR"`
    # - `"Stop Reason FATAL_ERROR"`
    # - `"Stop Reason FULL_LOAD_ONLY_FINISHED"` – The task completed the
    #   full load phase. DMS applied cached changes if you set
    #   `StopTaskCachedChangesApplied` to `true`.
    # - `"Stop Reason STOPPED_AFTER_FULL_LOAD"` – Full load completed,
    #   with cached changes not applied
    # - `"Stop Reason STOPPED_AFTER_CACHED_EVENTS"` – Full load completed,
    #   with cached changes applied
    # - `"Stop Reason EXPRESS_LICENSE_LIMITS_REACHED"`
    # - `"Stop Reason STOPPED_AFTER_DDL_APPLY"` – User-defined stop task
    #   after DDL applied
    # - `"Stop Reason STOPPED_DUE_TO_LOW_MEMORY"`
    # - `"Stop Reason STOPPED_DUE_TO_LOW_DISK"`
    # - `"Stop Reason STOPPED_AT_SERVER_TIME"` – User-defined server time
    #   for stopping task
    # - `"Stop Reason STOPPED_AT_COMMIT_TIME"` – User-defined commit time
    #   for stopping task
    # - `"Stop Reason RECONFIGURATION_RESTART"`
    # - `"Stop Reason RECYCLE_TASK"`
    member stop_reason : ::String, "StopReason"

    # The date the replication task was created.
    member replication_task_creation_date : ::Time, "ReplicationTaskCreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the replication task is scheduled to start.
    member replication_task_start_date : ::Time, "ReplicationTaskStartDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates when you want a change data capture (CDC) operation to
    # start. Use either `CdcStartPosition` or `CdcStartTime` to specify when
    # you want the CDC operation to start. Specifying both values results in
    # an error.
    #
    # The value can be in date, checkpoint, or LSN/SCN format.
    #
    # Date Example: --cdc-start-position “2018-03-08T12:12:12”
    #
    # Checkpoint Example: --cdc-start-position
    # "checkpoint:V1#27#mysql-bin-changelog.157832:1975:-1:2002:677883278264080:mysql-bin-changelog.157832:1876#0#0#*#0#93"
    #
    # LSN Example: --cdc-start-position “mysql-bin-changelog.000024:373”
    member cdc_start_position : ::String, "CdcStartPosition"

    # Indicates when you want a change data capture (CDC) operation to stop.
    # The value can be either server time or commit time.
    #
    # Server time example: --cdc-stop-position
    # “server_time:2018-02-09T12:12:12”
    #
    # Commit time example: --cdc-stop-position
    # “commit_time:2018-02-09T12:12:12“
    member cdc_stop_position : ::String, "CdcStopPosition"

    # Indicates the last checkpoint that occurred during a change data
    # capture (CDC) operation. You can provide this value to the
    # `CdcStartPosition` parameter to start a CDC operation that begins at
    # that checkpoint.
    member recovery_checkpoint : ::String, "RecoveryCheckpoint"

    # The Amazon Resource Name (ARN) of the replication task.
    member replication_task_arn : ::String, "ReplicationTaskArn"

    # The statistics for the task, including elapsed time, tables loaded,
    # and table errors.
    member replication_task_stats : AWS::DatabaseMigrationService::ReplicationTaskStats, "ReplicationTaskStats"

    # Supplemental information that the task requires to migrate the data
    # for certain source and target endpoints. For more information, see
    # [Specifying Supplemental Data for Task
    # Settings](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.TaskData.html)
    # in the *Database Migration Service User Guide.*
    member task_data : ::String, "TaskData"

    # The ARN of the replication instance to which this task is moved in
    # response to running the
    # [`MoveReplicationTask`](https://docs.aws.amazon.com/dms/latest/APIReference/API_MoveReplicationTask.html)
    # operation. Otherwise, this response parameter isn't a member of the
    # `ReplicationTask` object.
    member target_replication_instance_arn : ::String, "TargetReplicationInstanceArn"

    define_shape_methods
  end

  # The task assessment report in JSON format.
  class ReplicationTaskAssessmentResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication task identifier of the task on which the task
    # assessment was run.
    member replication_task_identifier : ::String, "ReplicationTaskIdentifier"

    # The Amazon Resource Name (ARN) of the replication task.
    member replication_task_arn : ::String, "ReplicationTaskArn"

    # The date the task assessment was completed.
    member replication_task_last_assessment_date : ::Time, "ReplicationTaskLastAssessmentDate", converter: AWS::JSON::EpochSecondsConverter

    # The status of the task assessment.
    member assessment_status : ::String, "AssessmentStatus"

    # The file containing the results of the task assessment.
    member assessment_results_file : ::String, "AssessmentResultsFile"

    # The task assessment results in JSON format.
    #
    # The response object only contains this field if you provide
    # DescribeReplicationTaskAssessmentResultsMessage$ReplicationTaskArn in
    # the request.
    member assessment_results : ::String, "AssessmentResults"

    # The URL of the S3 object containing the task assessment results.
    #
    # The response object only contains this field if you provide
    # DescribeReplicationTaskAssessmentResultsMessage$ReplicationTaskArn in
    # the request.
    member s3_object_url : ::String, "S3ObjectUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " replication_task_identifier="
      @replication_task_identifier.inspect(io)
      io << ", replication_task_arn="
      @replication_task_arn.inspect(io)
      io << ", replication_task_last_assessment_date="
      @replication_task_last_assessment_date.inspect(io)
      io << ", assessment_status="
      @assessment_status.inspect(io)
      io << ", assessment_results_file="
      @assessment_results_file.inspect(io)
      io << ", assessment_results="
      @assessment_results.inspect(io)
      io << ", s3_object_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides information that describes a premigration assessment run that
  # you have started using the `StartReplicationTaskAssessmentRun`
  # operation.
  #
  # Some of the information appears based on other operations that can
  # return the `ReplicationTaskAssessmentRun` object.
  class ReplicationTaskAssessmentRun
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of this assessment run.
    member replication_task_assessment_run_arn : ::String, "ReplicationTaskAssessmentRunArn"

    # ARN of the migration task associated with this premigration assessment
    # run.
    member replication_task_arn : ::String, "ReplicationTaskArn"

    # Assessment run status.
    #
    # This status can have one of the following values:
    #
    # - `"cancelling"` – The assessment run was canceled by the
    #   `CancelReplicationTaskAssessmentRun` operation.
    # - `"deleting"` – The assessment run was deleted by the
    #   `DeleteReplicationTaskAssessmentRun` operation.
    # - `"failed"` – At least one individual assessment completed with a
    #   `failed` status.
    # - `"error-provisioning"` – An internal error occurred while
    #   resources were provisioned (during `provisioning` status).
    # - `"error-executing"` – An internal error occurred while individual
    #   assessments ran (during `running` status).
    # - `"invalid state"` – The assessment run is in an unknown state.
    # - `"passed"` – All individual assessments have completed, and none
    #   has a `failed` status.
    # - `"provisioning"` – Resources required to run individual
    #   assessments are being provisioned.
    # - `"running"` – Individual assessments are being run.
    # - `"starting"` – The assessment run is starting, but resources are
    #   not yet being provisioned for individual assessments.
    # - `"warning"` – At least one individual assessment completed with a
    #   `warning` status or all individual assessments were skipped
    #   (completed with a `skipped` status).
    member status : ::String, "Status"

    # Date on which the assessment run was created using the
    # `StartReplicationTaskAssessmentRun` operation.
    member replication_task_assessment_run_creation_date : ::Time, "ReplicationTaskAssessmentRunCreationDate", converter: AWS::JSON::EpochSecondsConverter

    # Indication of the completion progress for the individual assessments
    # specified to run.
    member assessment_progress : AWS::DatabaseMigrationService::ReplicationTaskAssessmentRunProgress, "AssessmentProgress"

    # Last message generated by an individual assessment failure.
    member last_failure_message : ::String, "LastFailureMessage"

    # ARN of the service role used to start the assessment run using the
    # `StartReplicationTaskAssessmentRun` operation. The role must allow the
    # `iam:PassRole` action.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # Amazon S3 bucket where DMS stores the results of this assessment run.
    member result_location_bucket : ::String, "ResultLocationBucket"

    # Folder in an Amazon S3 bucket where DMS stores the results of this
    # assessment run.
    member result_location_folder : ::String, "ResultLocationFolder"

    # Encryption mode used to encrypt the assessment run results.
    member result_encryption_mode : ::String, "ResultEncryptionMode"

    # ARN of the KMS encryption key used to encrypt the assessment run
    # results.
    member result_kms_key_arn : ::String, "ResultKmsKeyArn"

    # Unique name of the assessment run.
    member assessment_run_name : ::String, "AssessmentRunName"

    # Indicates that the following PreflightAssessmentRun is the latest for
    # the ReplicationTask. The status is either true or false.
    member is_latest_task_assessment_run : ::Bool, "IsLatestTaskAssessmentRun", default: false

    # Result statistics for a completed assessment run, showing aggregated
    # statistics of IndividualAssessments for how many assessments were
    # passed, failed, or encountered issues such as errors or warnings.
    member result_statistic : AWS::DatabaseMigrationService::ReplicationTaskAssessmentRunResultStatistic, "ResultStatistic"

    define_shape_methods
  end

  # The progress values reported by the `AssessmentProgress` response
  # element.
  class ReplicationTaskAssessmentRunProgress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of individual assessments that are specified to run.
    member individual_assessment_count : ::Int32, "IndividualAssessmentCount", default: 0

    # The number of individual assessments that have completed, successfully
    # or not.
    member individual_assessment_completed_count : ::Int32, "IndividualAssessmentCompletedCount", default: 0

    define_shape_methods
  end

  # The object containing the result statistics for a completed assessment
  # run.
  class ReplicationTaskAssessmentRunResultStatistic
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of individual assessments that successfully passed all
    # checks in the assessment run.
    member passed : ::Int32, "Passed", default: 0

    # The number of individual assessments that failed to meet the criteria
    # defined in the assessment run.
    member failed : ::Int32, "Failed", default: 0

    # The number of individual assessments that encountered a critical error
    # and could not complete properly.
    member error : ::Int32, "Error", default: 0

    # Indicates that the recent completed AssessmentRun triggered a warning.
    member warning : ::Int32, "Warning", default: 0

    # The number of individual assessments that were cancelled during the
    # assessment run.
    member cancelled : ::Int32, "Cancelled", default: 0

    # The number of individual assessments that were skipped during the
    # assessment run.
    member skipped : ::Int32, "Skipped", default: 0

    define_shape_methods
  end

  # Provides information that describes an individual assessment from a
  # premigration assessment run.
  class ReplicationTaskIndividualAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of this individual assessment.
    member replication_task_individual_assessment_arn : ::String, "ReplicationTaskIndividualAssessmentArn"

    # ARN of the premigration assessment run that is created to run this
    # individual assessment.
    member replication_task_assessment_run_arn : ::String, "ReplicationTaskAssessmentRunArn"

    # Name of this individual assessment.
    member individual_assessment_name : ::String, "IndividualAssessmentName"

    # Individual assessment status.
    #
    # This status can have one of the following values:
    #
    # - `"cancelled"`
    # - `"error"`
    # - `"failed"`
    # - `"passed"`
    # - `"pending"`
    # - `"skipped"`
    # - `"running"`
    member status : ::String, "Status"

    # Date when this individual assessment was started as part of running
    # the `StartReplicationTaskAssessmentRun` operation.
    member replication_task_individual_assessment_start_date : ::Time, "ReplicationTaskIndividualAssessmentStartDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # In response to a request by the `DescribeReplicationTasks` operation,
  # this object provides a collection of statistics about a replication
  # task.
  class ReplicationTaskStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The percent complete for the full load migration task.
    member full_load_progress_percent : ::Int32, "FullLoadProgressPercent", default: 0

    # The elapsed time of the task, in milliseconds.
    member elapsed_time_millis : ::Int64, "ElapsedTimeMillis", default: 0_i64

    # The number of tables loaded for this task.
    member tables_loaded : ::Int32, "TablesLoaded", default: 0

    # The number of tables currently loading for this task.
    member tables_loading : ::Int32, "TablesLoading", default: 0

    # The number of tables queued for this task.
    member tables_queued : ::Int32, "TablesQueued", default: 0

    # The number of errors that have occurred during this task.
    member tables_errored : ::Int32, "TablesErrored", default: 0

    # The date the replication task was started either with a fresh start or
    # a target reload.
    member fresh_start_date : ::Time, "FreshStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the replication task was started either with a fresh start or
    # a resume. For more information, see
    # [StartReplicationTaskType](https://docs.aws.amazon.com/dms/latest/APIReference/API_StartReplicationTask.html#DMS-StartReplicationTask-request-StartReplicationTaskType).
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the replication task was stopped.
    member stop_date : ::Time, "StopDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the replication task full load was started.
    member full_load_start_date : ::Time, "FullLoadStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the replication task full load was completed.
    member full_load_finish_date : ::Time, "FullLoadFinishDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ResourceAlreadyExistsFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  # The resource you are attempting to create already exists.
  class ResourceAlreadyExistsFault < ServiceError
    json_error ResourceAlreadyExistsFaultPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource could not be found.
  class ResourceNotFoundFault < ServiceError
    json_error ResourceNotFoundFaultPayload, message: message, message_key: "message"
  end

  # Identifies an DMS resource and any pending actions for it.
  class ResourcePendingMaintenanceActions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the DMS resource that the pending
    # maintenance action applies to. For information about creating an ARN,
    # see [Constructing an Amazon Resource Name (ARN) for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Introduction.AWS.ARN.html)
    # in the DMS documentation.
    member resource_identifier : ::String, "ResourceIdentifier"

    # Detailed information about the pending maintenance action.
    member pending_maintenance_action_details : ::Array(AWS::DatabaseMigrationService::PendingMaintenanceAction), "PendingMaintenanceActionDetails"

    define_shape_methods
  end

  struct ResourceQuotaExceededFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The quota for this resource quota has been exceeded.
  class ResourceQuotaExceededFault < ServiceError
    json_error ResourceQuotaExceededFaultPayload, message: message, message_key: "message"
  end

  class RunFleetAdvisorLsaAnalysisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the LSA analysis run.
    member lsa_analysis_id : ::String, "LsaAnalysisId"

    # The status of the LSA analysis, for example `COMPLETED`.
    member status : ::String, "Status"

    define_shape_methods
  end

  struct S3AccessDeniedFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Insufficient privileges are preventing access to an Amazon S3 object.
  class S3AccessDeniedFault < ServiceError
    json_error S3AccessDeniedFaultPayload, message: message, message_key: "message"
  end

  struct S3ResourceNotFoundFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A specified Amazon S3 bucket, bucket folder, or other object can't be
  # found.
  class S3ResourceNotFoundFault < ServiceError
    json_error S3ResourceNotFoundFaultPayload, message: message, message_key: "message"
  end

  # Settings for exporting data to Amazon S3.
  class S3Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) used by the service to access the IAM
    # role. The role must allow the `iam:PassRole` action. It is a required
    # parameter that enables DMS to write and read objects from an S3
    # bucket.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn"

    # Specifies how tables are defined in the S3 source files only.
    member external_table_definition : ::String, "ExternalTableDefinition"

    # The delimiter used to separate rows in the .csv file for both source
    # and target. The default is a carriage return (`\n`).
    member csv_row_delimiter : ::String, "CsvRowDelimiter"

    # The delimiter used to separate columns in the .csv file for both
    # source and target. The default is a comma.
    member csv_delimiter : ::String, "CsvDelimiter"

    # An optional parameter to set a folder name in the S3 bucket. If
    # provided, tables are created in the path
    # `bucketFolder/schema_name/table_name/`. If this parameter isn't
    # specified, then the path used is `schema_name/table_name/`.
    member bucket_folder : ::String, "BucketFolder"

    # The name of the S3 bucket.
    member bucket_name : ::String, "BucketName"

    # An optional parameter to use GZIP to compress the target files. Set to
    # GZIP to compress the target files. Either set this parameter to NONE
    # (the default) or don't use it to leave the files uncompressed. This
    # parameter applies to both .csv and .parquet file formats.
    member compression_type : (AWS::DatabaseMigrationService::CompressionTypeValue | ::String), "CompressionType", converter: AWS::DatabaseMigrationService::Converters::CompressionTypeValue

    # The type of server-side encryption that you want to use for your data.
    # This encryption type is part of the endpoint settings or the extra
    # connections attributes for Amazon S3. You can choose either `SSE_S3`
    # (the default) or `SSE_KMS`.
    #
    # **Note:**
    #
    # For the `ModifyEndpoint` operation, you can change the existing value
    # of the `EncryptionMode` parameter from `SSE_KMS` to `SSE_S3`. But you
    # can’t change the existing value from `SSE_S3` to `SSE_KMS`.
    #
    # To use `SSE_S3`, you need an Identity and Access Management (IAM) role
    # with permission to allow `"arn:aws:s3:::dms-*"` to use the following
    # actions:
    #
    # - `s3:CreateBucket`
    # - `s3:ListBucket`
    # - `s3:DeleteBucket`
    # - `s3:GetBucketLocation`
    # - `s3:GetObject`
    # - `s3:PutObject`
    # - `s3:DeleteObject`
    # - `s3:GetObjectVersion`
    # - `s3:GetBucketPolicy`
    # - `s3:PutBucketPolicy`
    # - `s3:DeleteBucketPolicy`
    member encryption_mode : (AWS::DatabaseMigrationService::EncryptionModeValue | ::String), "EncryptionMode", converter: AWS::DatabaseMigrationService::Converters::EncryptionModeValue

    # If you are using `SSE_KMS` for the `EncryptionMode`, provide the KMS
    # key ID. The key that you use needs an attached policy that enables
    # Identity and Access Management (IAM) user permissions and allows use
    # of the key.
    #
    # Here is a CLI example: `aws dms create-endpoint --endpoint-identifier
    # value --endpoint-type target --engine-name s3 --s3-settings
    # ServiceAccessRoleArn=value,BucketFolder=value,BucketName=value,EncryptionMode=SSE_KMS,ServerSideEncryptionKmsKeyId=value`
    member server_side_encryption_kms_key_id : ::String, "ServerSideEncryptionKmsKeyId"

    # The format of the data that you want to use for output. You can choose
    # one of the following:
    #
    # - `csv` : This is a row-based file format with comma-separated values
    #   (.csv).
    # - `parquet` : Apache Parquet (.parquet) is a columnar storage file
    #   format that features efficient compression and provides faster query
    #   response.
    member data_format : (AWS::DatabaseMigrationService::DataFormatValue | ::String), "DataFormat", converter: AWS::DatabaseMigrationService::Converters::DataFormatValue

    # The type of encoding you are using:
    #
    # - `RLE_DICTIONARY` uses a combination of bit-packing and run-length
    #   encoding to store repeated values more efficiently. This is the
    #   default.
    # - `PLAIN` doesn't use encoding at all. Values are stored as they are.
    # - `PLAIN_DICTIONARY` builds a dictionary of the values encountered in
    #   a given column. The dictionary is stored in a dictionary page for
    #   each column chunk.
    member encoding_type : (AWS::DatabaseMigrationService::EncodingTypeValue | ::String), "EncodingType", converter: AWS::DatabaseMigrationService::Converters::EncodingTypeValue

    # The maximum size of an encoded dictionary page of a column. If the
    # dictionary page exceeds this, this column is stored using an encoding
    # type of `PLAIN`. This parameter defaults to 1024 * 1024 bytes (1 MiB),
    # the maximum size of a dictionary page before it reverts to `PLAIN`
    # encoding. This size is used for .parquet file format only.
    member dict_page_size_limit : ::Int32, "DictPageSizeLimit"

    # The number of rows in a row group. A smaller row group size provides
    # faster reads. But as the number of row groups grows, the slower writes
    # become. This parameter defaults to 10,000 rows. This number is used
    # for .parquet file format only.
    #
    # If you choose a value larger than the maximum, `RowGroupLength` is set
    # to the max row group length in bytes (64 * 1024 * 1024).
    member row_group_length : ::Int32, "RowGroupLength"

    # The size of one data page in bytes. This parameter defaults to 1024 *
    # 1024 bytes (1 MiB). This number is used for .parquet file format only.
    member data_page_size : ::Int32, "DataPageSize"

    # The version of the Apache Parquet format that you want to use:
    # `parquet_1_0` (the default) or `parquet_2_0`.
    member parquet_version : (AWS::DatabaseMigrationService::ParquetVersionValue | ::String), "ParquetVersion", converter: AWS::DatabaseMigrationService::Converters::ParquetVersionValue

    # A value that enables statistics for Parquet pages and row groups.
    # Choose `true` to enable statistics, `false` to disable. Statistics
    # include `NULL`, `DISTINCT`, `MAX`, and `MIN` values. This parameter
    # defaults to `true`. This value is used for .parquet file format only.
    member enable_statistics : ::Bool, "EnableStatistics"

    # A value that enables a full load to write INSERT operations to the
    # comma-separated value (.csv) or .parquet output files only to indicate
    # how the rows were added to the source database.
    #
    # **Note:**
    #
    # DMS supports the `IncludeOpForFullLoad` parameter in versions 3.1.4
    # and later.
    #
    # DMS supports the use of the .parquet files with the
    # `IncludeOpForFullLoad` parameter in versions 3.4.7 and later.
    #
    # For full load, records can only be inserted. By default (the `false`
    # setting), no information is recorded in these output files for a full
    # load to indicate that the rows were inserted at the source database.
    # If `IncludeOpForFullLoad` is set to `true` or `y`, the INSERT is
    # recorded as an I annotation in the first field of the .csv file. This
    # allows the format of your target records from a full load to be
    # consistent with the target records from a CDC load.
    #
    # **Note:**
    #
    # This setting works together with the `CdcInsertsOnly` and the
    # `CdcInsertsAndUpdates` parameters for output to .csv files only. For
    # more information about how these settings work together, see
    # [Indicating Source DB Operations in Migrated S3
    # Data](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.S3.html#CHAP_Target.S3.Configuring.InsertOps)
    # in the *Database Migration Service User Guide.*.
    member include_op_for_full_load : ::Bool, "IncludeOpForFullLoad"

    # A value that enables a change data capture (CDC) load to write only
    # INSERT operations to .csv or columnar storage (.parquet) output files.
    # By default (the `false` setting), the first field in a .csv or
    # .parquet record contains the letter I (INSERT), U (UPDATE), or D
    # (DELETE). These values indicate whether the row was inserted, updated,
    # or deleted at the source database for a CDC load to the target.
    #
    # If `CdcInsertsOnly` is set to `true` or `y`, only INSERTs from the
    # source database are migrated to the .csv or .parquet file. For .csv
    # format only, how these INSERTs are recorded depends on the value of
    # `IncludeOpForFullLoad`. If `IncludeOpForFullLoad` is set to `true`,
    # the first field of every CDC record is set to I to indicate the INSERT
    # operation at the source. If `IncludeOpForFullLoad` is set to `false`,
    # every CDC record is written without a first field to indicate the
    # INSERT operation at the source. For more information about how these
    # settings work together, see [Indicating Source DB Operations in
    # Migrated S3
    # Data](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.S3.html#CHAP_Target.S3.Configuring.InsertOps)
    # in the *Database Migration Service User Guide.*.
    #
    # **Note:**
    #
    # DMS supports the interaction described preceding between the
    # `CdcInsertsOnly` and `IncludeOpForFullLoad` parameters in versions
    # 3.1.4 and later.
    #
    # `CdcInsertsOnly` and `CdcInsertsAndUpdates` can't both be set to
    # `true` for the same endpoint. Set either `CdcInsertsOnly` or
    # `CdcInsertsAndUpdates` to `true` for the same endpoint, but not both.
    member cdc_inserts_only : ::Bool, "CdcInsertsOnly"

    # A value that when nonblank causes DMS to add a column with timestamp
    # information to the endpoint data for an Amazon S3 target.
    #
    # **Note:**
    #
    # DMS supports the `TimestampColumnName` parameter in versions 3.1.4 and
    # later.
    #
    # DMS includes an additional `STRING` column in the .csv or .parquet
    # object files of your migrated data when you set `TimestampColumnName`
    # to a nonblank value.
    #
    # For a full load, each row of this timestamp column contains a
    # timestamp for when the data was transferred from the source to the
    # target by DMS.
    #
    # For a change data capture (CDC) load, each row of the timestamp column
    # contains the timestamp for the commit of that row in the source
    # database.
    #
    # The string format for this timestamp column value is `yyyy-MM-dd
    # HH:mm:ss.SSSSSS`. By default, the precision of this value is in
    # microseconds. For a CDC load, the rounding of the precision depends on
    # the commit timestamp supported by DMS for the source database.
    #
    # When the `AddColumnName` parameter is set to `true`, DMS also includes
    # a name for the timestamp column that you set with
    # `TimestampColumnName`.
    member timestamp_column_name : ::String, "TimestampColumnName"

    # A value that specifies the precision of any `TIMESTAMP` column values
    # that are written to an Amazon S3 object file in .parquet format.
    #
    # **Note:**
    #
    # DMS supports the `ParquetTimestampInMillisecond` parameter in versions
    # 3.1.4 and later.
    #
    # When `ParquetTimestampInMillisecond` is set to `true` or `y`, DMS
    # writes all `TIMESTAMP` columns in a .parquet formatted file with
    # millisecond precision. Otherwise, DMS writes them with microsecond
    # precision.
    #
    # Currently, Amazon Athena and Glue can handle only millisecond
    # precision for `TIMESTAMP` values. Set this parameter to `true` for S3
    # endpoint object files that are .parquet formatted only if you plan to
    # query or process the data with Athena or Glue.
    #
    # **Note:**
    #
    # DMS writes any `TIMESTAMP` column values written to an S3 file in .csv
    # format with microsecond precision.
    #
    # Setting `ParquetTimestampInMillisecond` has no effect on the string
    # format of the timestamp column value that is inserted by setting the
    # `TimestampColumnName` parameter.
    member parquet_timestamp_in_millisecond : ::Bool, "ParquetTimestampInMillisecond"

    # A value that enables a change data capture (CDC) load to write INSERT
    # and UPDATE operations to .csv or .parquet (columnar storage) output
    # files. The default setting is `false`, but when `CdcInsertsAndUpdates`
    # is set to `true` or `y`, only INSERTs and UPDATEs from the source
    # database are migrated to the .csv or .parquet file.
    #
    # **Important:**
    #
    # DMS supports the use of the .parquet files in versions 3.4.7 and
    # later.
    #
    # How these INSERTs and UPDATEs are recorded depends on the value of the
    # `IncludeOpForFullLoad` parameter. If `IncludeOpForFullLoad` is set to
    # `true`, the first field of every CDC record is set to either `I` or
    # `U` to indicate INSERT and UPDATE operations at the source. But if
    # `IncludeOpForFullLoad` is set to `false`, CDC records are written
    # without an indication of INSERT or UPDATE operations at the source.
    # For more information about how these settings work together, see
    # [Indicating Source DB Operations in Migrated S3
    # Data](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.S3.html#CHAP_Target.S3.Configuring.InsertOps)
    # in the *Database Migration Service User Guide.*.
    #
    # **Note:**
    #
    # DMS supports the use of the `CdcInsertsAndUpdates` parameter in
    # versions 3.3.1 and later.
    #
    # `CdcInsertsOnly` and `CdcInsertsAndUpdates` can't both be set to
    # `true` for the same endpoint. Set either `CdcInsertsOnly` or
    # `CdcInsertsAndUpdates` to `true` for the same endpoint, but not both.
    member cdc_inserts_and_updates : ::Bool, "CdcInsertsAndUpdates"

    # When set to `true`, this parameter partitions S3 bucket folders based
    # on transaction commit dates. The default value is `false`. For more
    # information about date-based folder partitioning, see [Using
    # date-based folder
    # partitioning](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.S3.html#CHAP_Target.S3.DatePartitioning).
    member date_partition_enabled : ::Bool, "DatePartitionEnabled"

    # Identifies the sequence of the date format to use during folder
    # partitioning. The default value is `YYYYMMDD`. Use this parameter when
    # `DatePartitionedEnabled` is set to `true`.
    member date_partition_sequence : (AWS::DatabaseMigrationService::DatePartitionSequenceValue | ::String), "DatePartitionSequence", converter: AWS::DatabaseMigrationService::Converters::DatePartitionSequenceValue

    # Specifies a date separating delimiter to use during folder
    # partitioning. The default value is `SLASH`. Use this parameter when
    # `DatePartitionedEnabled` is set to `true`.
    member date_partition_delimiter : (AWS::DatabaseMigrationService::DatePartitionDelimiterValue | ::String), "DatePartitionDelimiter", converter: AWS::DatabaseMigrationService::Converters::DatePartitionDelimiterValue

    # This setting applies if the S3 output files during a change data
    # capture (CDC) load are written in .csv format. If set to `true` for
    # columns not included in the supplemental log, DMS uses the value
    # specified by
    # [`CsvNoSupValue`](https://docs.aws.amazon.com/dms/latest/APIReference/API_S3Settings.html#DMS-Type-S3Settings-CsvNoSupValue).
    # If not set or set to `false`, DMS uses the null value for these
    # columns.
    #
    # **Note:**
    #
    # This setting is supported in DMS versions 3.4.1 and later.
    member use_csv_no_sup_value : ::Bool, "UseCsvNoSupValue"

    # This setting only applies if your Amazon S3 output files during a
    # change data capture (CDC) load are written in .csv format. If
    # [`UseCsvNoSupValue`](https://docs.aws.amazon.com/dms/latest/APIReference/API_S3Settings.html#DMS-Type-S3Settings-UseCsvNoSupValue)
    # is set to true, specify a string value that you want DMS to use for
    # all columns not included in the supplemental log. If you do not
    # specify a string value, DMS uses the null value for these columns
    # regardless of the `UseCsvNoSupValue` setting.
    #
    # **Note:**
    #
    # This setting is supported in DMS versions 3.4.1 and later.
    member csv_no_sup_value : ::String, "CsvNoSupValue"

    # If set to `true`, DMS saves the transaction order for a change data
    # capture (CDC) load on the Amazon S3 target specified by
    # [`CdcPath`](https://docs.aws.amazon.com/dms/latest/APIReference/API_S3Settings.html#DMS-Type-S3Settings-CdcPath).
    # For more information, see [Capturing data changes (CDC) including
    # transaction order on the S3
    # target](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.S3.html#CHAP_Target.S3.EndpointSettings.CdcPath).
    #
    # **Note:**
    #
    # This setting is supported in DMS versions 3.4.2 and later.
    member preserve_transactions : ::Bool, "PreserveTransactions"

    # Specifies the folder path of CDC files. For an S3 source, this setting
    # is required if a task captures change data; otherwise, it's optional.
    # If `CdcPath` is set, DMS reads CDC files from this path and replicates
    # the data changes to the target endpoint. For an S3 target if you set
    # [`PreserveTransactions`](https://docs.aws.amazon.com/dms/latest/APIReference/API_S3Settings.html#DMS-Type-S3Settings-PreserveTransactions)
    # to `true`, DMS verifies that you have set this parameter to a folder
    # path on your S3 target where DMS can save the transaction order for
    # the CDC load. DMS creates this CDC folder path in either your S3
    # target working directory or the S3 target location specified by
    # [`BucketFolder`](https://docs.aws.amazon.com/dms/latest/APIReference/API_S3Settings.html#DMS-Type-S3Settings-BucketFolder)
    # and
    # [`BucketName`](https://docs.aws.amazon.com/dms/latest/APIReference/API_S3Settings.html#DMS-Type-S3Settings-BucketName).
    #
    # For example, if you specify `CdcPath` as `MyChangedData`, and you
    # specify `BucketName` as `MyTargetBucket` but do not specify
    # `BucketFolder`, DMS creates the CDC folder path following:
    # `MyTargetBucket/MyChangedData`.
    #
    # If you specify the same `CdcPath`, and you specify `BucketName` as
    # `MyTargetBucket` and `BucketFolder` as `MyTargetData`, DMS creates the
    # CDC folder path following:
    # `MyTargetBucket/MyTargetData/MyChangedData`.
    #
    # For more information on CDC including transaction order on an S3
    # target, see [Capturing data changes (CDC) including transaction order
    # on the S3
    # target](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.S3.html#CHAP_Target.S3.EndpointSettings.CdcPath).
    #
    # **Note:**
    #
    # This setting is supported in DMS versions 3.4.2 and later.
    member cdc_path : ::String, "CdcPath"

    # When set to true, this parameter uses the task start time as the
    # timestamp column value instead of the time data is written to target.
    # For full load, when `useTaskStartTimeForFullLoadTimestamp` is set to
    # `true`, each row of the timestamp column contains the task start time.
    # For CDC loads, each row of the timestamp column contains the
    # transaction commit time.
    #
    # When `useTaskStartTimeForFullLoadTimestamp` is set to `false`, the
    # full load timestamp in the timestamp column increments with the time
    # data arrives at the target.
    member use_task_start_time_for_full_load_timestamp : ::Bool, "UseTaskStartTimeForFullLoadTimestamp"

    # A value that enables DMS to specify a predefined (canned) access
    # control list for objects created in an Amazon S3 bucket as .csv or
    # .parquet files. For more information about Amazon S3 canned ACLs, see
    # [Canned
    # ACL](http://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#canned-acl)
    # in the *Amazon S3 Developer Guide.*
    #
    # The default value is NONE. Valid values include NONE, PRIVATE,
    # PUBLIC_READ, PUBLIC_READ_WRITE, AUTHENTICATED_READ, AWS_EXEC_READ,
    # BUCKET_OWNER_READ, and BUCKET_OWNER_FULL_CONTROL.
    member canned_acl_for_objects : (AWS::DatabaseMigrationService::CannedAclForObjectsValue | ::String), "CannedAclForObjects", converter: AWS::DatabaseMigrationService::Converters::CannedAclForObjectsValue

    # An optional parameter that, when set to `true` or `y`, you can use to
    # add column name information to the .csv output file.
    #
    # The default value is `false`. Valid values are `true`, `false`, `y`,
    # and `n`.
    member add_column_name : ::Bool, "AddColumnName"

    # Maximum length of the interval, defined in seconds, after which to
    # output a file to Amazon S3.
    #
    # When `CdcMaxBatchInterval` and `CdcMinFileSize` are both specified,
    # the file write is triggered by whichever parameter condition is met
    # first within an DMS CloudFormation template.
    #
    # The default value is 60 seconds.
    member cdc_max_batch_interval : ::Int32, "CdcMaxBatchInterval"

    # Minimum file size, defined in kilobytes, to reach for a file output to
    # Amazon S3.
    #
    # When `CdcMinFileSize` and `CdcMaxBatchInterval` are both specified,
    # the file write is triggered by whichever parameter condition is met
    # first within an DMS CloudFormation template.
    #
    # The default value is 32 MB.
    member cdc_min_file_size : ::Int32, "CdcMinFileSize"

    # An optional parameter that specifies how DMS treats null values. While
    # handling the null value, you can use this parameter to pass a
    # user-defined string as null when writing to the target. For example,
    # when target columns are nullable, you can use this option to
    # differentiate between the empty string value and the null value. So,
    # if you set this parameter value to the empty string ("" or ''), DMS
    # treats the empty string as the null value instead of `NULL`.
    #
    # The default value is `NULL`. Valid values include any valid string.
    member csv_null_value : ::String, "CsvNullValue"

    # When this value is set to 1, DMS ignores the first row header in a
    # .csv file. A value of 1 turns on the feature; a value of 0 turns off
    # the feature.
    #
    # The default is 0.
    member ignore_header_rows : ::Int32, "IgnoreHeaderRows"

    # A value that specifies the maximum size (in KB) of any .csv file to be
    # created while migrating to an S3 target during full load.
    #
    # The default value is 1,048,576 KB (1 GB). Valid values include 1 to
    # 1,048,576.
    member max_file_size : ::Int32, "MaxFileSize"

    # For an S3 source, when this value is set to `true` or `y`, each
    # leading double quotation mark has to be followed by an ending double
    # quotation mark. This formatting complies with RFC 4180. When this
    # value is set to `false` or `n`, string literals are copied to the
    # target as is. In this case, a delimiter (row or column) signals the
    # end of the field. Thus, you can't use a delimiter as part of the
    # string, because it signals the end of the value.
    #
    # For an S3 target, an optional parameter used to set behavior to comply
    # with RFC 4180 for data migrated to Amazon S3 using .csv file format
    # only. When this value is set to `true` or `y` using Amazon S3 as a
    # target, if the data has quotation marks or newline characters in it,
    # DMS encloses the entire column with an additional pair of double
    # quotation marks ("). Every quotation mark within the data is repeated
    # twice.
    #
    # The default value is `true`. Valid values include `true`, `false`,
    # `y`, and `n`.
    member rfc4180 : ::Bool, "Rfc4180"

    # When creating an S3 target endpoint, set `DatePartitionTimezone` to
    # convert the current UTC time into a specified time zone. The
    # conversion occurs when a date partition folder is created and a CDC
    # filename is generated. The time zone format is Area/Location. Use this
    # parameter when `DatePartitionedEnabled` is set to true, as shown in
    # the following example:
    #
    # `s3-settings='{"DatePartitionEnabled": true, "DatePartitionSequence":
    # "YYYYMMDDHH", "DatePartitionDelimiter": "SLASH",
    # "DatePartitionTimezone":"Asia/Seoul", "BucketName":
    # "dms-nattarat-test"}'`
    member date_partition_timezone : ::String, "DatePartitionTimezone"

    # Use the S3 target endpoint setting `AddTrailingPaddingCharacter` to
    # add padding on string data. The default value is `false`.
    member add_trailing_padding_character : ::Bool, "AddTrailingPaddingCharacter"

    # To specify a bucket owner and prevent sniping, you can use the
    # `ExpectedBucketOwner` endpoint setting.
    #
    # Example: `--s3-settings='{"ExpectedBucketOwner": "AWS_Account_ID"}'`
    #
    # When you make a request to test a connection or perform a migration,
    # S3 checks the account ID of the bucket owner against the specified
    # parameter.
    member expected_bucket_owner : ::String, "ExpectedBucketOwner"

    # When true, allows Glue to catalog your S3 bucket. Creating an Glue
    # catalog lets you use Athena to query your data.
    member glue_catalog_generation : ::Bool, "GlueCatalogGeneration"

    define_shape_methods
  end

  # Provides information that defines a schema conversion application.
  class SCApplicationAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path for the Amazon S3 bucket that the application uses for
    # exporting assessment reports.
    member s3_bucket_path : ::String, "S3BucketPath"

    # The ARN for the role the application uses to access its Amazon S3
    # bucket.
    member s3_bucket_role_arn : ::String, "S3BucketRoleArn"

    define_shape_methods
  end

  struct SNSInvalidTopicFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The SNS topic is invalid.
  class SNSInvalidTopicFault < ServiceError
    json_error SNSInvalidTopicFaultPayload, message: message, message_key: "message"
  end

  struct SNSNoAuthorizationFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You are not authorized for the SNS subscription.
  class SNSNoAuthorizationFault < ServiceError
    json_error SNSNoAuthorizationFaultPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::SafeguardPolicy, SafeguardPolicy,
    {RelyOnSqlServerReplicationAgent, "rely-on-sql-server-replication-agent", ""},
    {ExclusiveAutomaticTruncation, "exclusive-automatic-truncation", ""},
    {SharedAutomaticTruncation, "shared-automatic-truncation", ""},
  )

  # Provides information about a schema conversion action.
  class SchemaConversionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The schema conversion operation status. Possible values:
    #
    # - `RECEIVED` – The operation is received but not yet queued for
    #   processing.
    # - `IN_PROGRESS` – The operation is queued or actively running.
    # - `SUCCESS` – The operation completed successfully.
    # - `FAILED` – The operation did not complete.
    # - `CANCELING` – The operation is being canceled. The operation might
    #   still succeed or fail before cancellation takes effect.
    # - `CANCELED` – The operation was canceled before completion.
    member status : ::String, "Status"

    # The identifier for the schema conversion action.
    member request_identifier : ::String, "RequestIdentifier"

    # The migration project ARN.
    member migration_project_arn : ::String, "MigrationProjectArn"

    member error : AWS::DatabaseMigrationService::ErrorDetails::Type, "Error", converter: AWS::DatabaseMigrationService::ErrorDetails

    # The Amazon S3 location of the ZIP archive that contains the exported
    # data definition language (DDL) scripts.
    #
    # **Note:**
    #
    # DMS populates this field only for the
    # `DescribeMetadataModelExportsAsScript` operation.
    member export_sql_details : AWS::DatabaseMigrationService::ExportSqlDetails, "ExportSqlDetails"

    member progress : AWS::DatabaseMigrationService::Progress, "Progress"

    define_shape_methods
  end

  # Describes a schema in a Fleet Advisor collector inventory.
  class SchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of lines of code in a schema in a Fleet Advisor collector
    # inventory.
    member code_line_count : ::Int64, "CodeLineCount"

    # The size level of the code in a schema in a Fleet Advisor collector
    # inventory.
    member code_size : ::Int64, "CodeSize"

    # The complexity level of the code in a schema in a Fleet Advisor
    # collector inventory.
    member complexity : ::String, "Complexity"

    # The database server for a schema in a Fleet Advisor collector
    # inventory.
    member server : AWS::DatabaseMigrationService::ServerShortInfoResponse, "Server"

    # The database for a schema in a Fleet Advisor collector inventory.
    member database_instance : AWS::DatabaseMigrationService::DatabaseShortInfoResponse, "DatabaseInstance"

    # The ID of a schema in a Fleet Advisor collector inventory.
    member schema_id : ::String, "SchemaId"

    # The name of a schema in a Fleet Advisor collector inventory.
    member schema_name : ::String, "SchemaName"

    member original_schema : AWS::DatabaseMigrationService::SchemaShortInfoResponse, "OriginalSchema"

    # The similarity value for a schema in a Fleet Advisor collector
    # inventory. A higher similarity value indicates that a schema is likely
    # to be a duplicate.
    member similarity : ::Float64, "Similarity", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes a schema in a Fleet Advisor collector inventory.
  class SchemaShortInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a schema in a Fleet Advisor collector inventory.
    member schema_id : ::String, "SchemaId"

    # The name of a schema in a Fleet Advisor collector inventory.
    member schema_name : ::String, "SchemaName"

    # The ID of a database in a Fleet Advisor collector inventory.
    member database_id : ::String, "DatabaseId"

    # The name of a database in a Fleet Advisor collector inventory.
    member database_name : ::String, "DatabaseName"

    # The IP address of a database in a Fleet Advisor collector inventory.
    member database_ip_address : ::String, "DatabaseIpAddress"

    define_shape_methods
  end

  # Describes a server in a Fleet Advisor collector inventory.
  class ServerShortInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a server in a Fleet Advisor collector inventory.
    member server_id : ::String, "ServerId"

    # The IP address of a server in a Fleet Advisor collector inventory.
    member ip_address : ::String, "IpAddress"

    # The name address of a server in a Fleet Advisor collector inventory.
    member server_name : ::String, "ServerName"

    define_shape_methods
  end

  # Defines settings for a source data provider for a data migration.
  class SourceDataSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The change data capture (CDC) start position for the source data
    # provider.
    member cdc_start_position : ::String, "CDCStartPosition"

    # The change data capture (CDC) start time for the source data provider.
    member cdc_start_time : ::Time, "CDCStartTime", converter: AWS::JSON::DateTimeStringConverter

    # The change data capture (CDC) stop time for the source data provider.
    member cdc_stop_time : ::Time, "CDCStopTime", converter: AWS::JSON::DateTimeStringConverter

    # The name of the replication slot on the source data provider. This
    # attribute is only valid for a PostgreSQL or Aurora PostgreSQL source.
    member slot_name : ::String, "SlotName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::SourceType, SourceType,
    {ReplicationInstance, "replication-instance", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::SqlServerAuthenticationMethod, SqlServerAuthenticationMethod,
    {Password, "password", ""},
    {Kerberos, "kerberos", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::SslSecurityProtocolValue, SslSecurityProtocolValue,
    {Plaintext, "plaintext", ""},
    {SslEncryption, "ssl-encryption", ""},
  )

  class StartDataMigrationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier (name or ARN) of the data migration to start.
    member data_migration_identifier : ::String, "DataMigrationIdentifier", required: true

    # **Required.**
    # Specifies the start type for the data migration. Valid values include
    # `start-replication`, `reload-target`, and `resume-processing`.
    member start_type : (AWS::DatabaseMigrationService::StartReplicationMigrationTypeValue | ::String), "StartType", converter: AWS::DatabaseMigrationService::Converters::StartReplicationMigrationTypeValue, required: true

    define_shape_methods
  end

  class StartDataMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data migration that DMS started.
    member data_migration : AWS::DatabaseMigrationService::DataMigration, "DataMigration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_migration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartExtensionPackAssociationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    define_shape_methods
  end

  class StartExtensionPackAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the installation request.
    member request_identifier : ::String, "RequestIdentifier"

    define_shape_methods
  end

  class StartMetadataModelAssessmentMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # A JSON string that identifies the metadata models to assess. For the
    # selection rule format and examples, see [Selection rules in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-selection-rules.html).
    #
    # Usage:
    #
    # - Accepts only source selection rules, where `server-name` in the
    #   object locator matches the source data provider.
    # - Supports `explicit`, `include`, and `exclude` rule actions.
    member selection_rules : ::String, "SelectionRules", required: true

    define_shape_methods
  end

  class StartMetadataModelAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the assessment request.
    member request_identifier : ::String, "RequestIdentifier"

    define_shape_methods
  end

  class StartMetadataModelConversionMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # A JSON string that identifies the metadata models to convert. For the
    # selection rule format and examples, see [Selection rules in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-selection-rules.html).
    #
    # Usage:
    #
    # - Accepts only source selection rules, where `server-name` in the
    #   object locator matches the source data provider.
    # - Supports `explicit`, `include`, and `exclude` rule actions.
    member selection_rules : ::String, "SelectionRules", required: true

    define_shape_methods
  end

  class StartMetadataModelConversionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the conversion request.
    member request_identifier : ::String, "RequestIdentifier"

    define_shape_methods
  end

  class StartMetadataModelCreationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # A JSON string that identifies the source schema for the metadata
    # model. For the selection rule format and examples, see [Selection
    # rules in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-selection-rules.html).
    #
    # Usage:
    #
    # - Accepts only source selection rules, where `server-name` in the
    #   object locator matches the source data provider.
    # - Supports only `explicit` rule actions.
    # - Exactly one rule is allowed.
    member selection_rules : ::String, "SelectionRules", required: true

    # **Required.**
    # The name for the metadata model to use in subsequent operations.
    member metadata_model_name : ::String, "MetadataModelName", required: true

    # **Required.**
    # The properties of the metadata model.
    member properties : AWS::DatabaseMigrationService::MetadataModelProperties::Type, "Properties", converter: AWS::DatabaseMigrationService::MetadataModelProperties, required: true

    define_shape_methods
  end

  class StartMetadataModelCreationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the creation request.
    member request_identifier : ::String, "RequestIdentifier"

    define_shape_methods
  end

  class StartMetadataModelExportAsScriptMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # A JSON string that identifies the metadata models to export as a SQL
    # script. For the selection rule format and examples, see [Selection
    # rules in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-selection-rules.html).
    #
    # Usage:
    #
    # - Accepts source or target selection rules depending on the `Origin`
    #   parameter. The `server-name` in the object locator must match the
    #   corresponding data provider.
    # - Supports `explicit`, `include`, and `exclude` rule actions.
    member selection_rules : ::String, "SelectionRules", required: true

    # **Required.**
    # Specifies the metadata tree to export from.
    member origin : (AWS::DatabaseMigrationService::OriginTypeValue | ::String), "Origin", converter: AWS::DatabaseMigrationService::Converters::OriginTypeValue, required: true

    # The name for the exported file. When you omit this parameter, the
    # service generates a name from the data provider engine name and an
    # export timestamp.
    member file_name : ::String, "FileName"

    define_shape_methods
  end

  class StartMetadataModelExportAsScriptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the export request.
    member request_identifier : ::String, "RequestIdentifier"

    define_shape_methods
  end

  class StartMetadataModelExportToTargetMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # A JSON string that identifies the metadata models to export to the
    # target database. For the selection rule format and examples, see
    # [Selection rules in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-selection-rules.html).
    #
    # Usage:
    #
    # - Accepts only target selection rules, where `server-name` in the
    #   object locator matches the target data provider.
    # - Supports `explicit`, `include`, and `exclude` rule actions.
    member selection_rules : ::String, "SelectionRules", required: true

    # Specifies whether to overwrite the extension pack if one already
    # exists on the target database. The default value is `true`.
    member overwrite_extension_pack : ::Bool, "OverwriteExtensionPack"

    define_shape_methods
  end

  class StartMetadataModelExportToTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the export request.
    member request_identifier : ::String, "RequestIdentifier"

    define_shape_methods
  end

  class StartMetadataModelImportMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration project name or Amazon Resource Name (ARN).
    member migration_project_identifier : ::String, "MigrationProjectIdentifier", required: true

    # **Required.**
    # A JSON string that identifies the metadata models to import from the
    # data provider. For the selection rule format and examples, see
    # [Selection rules in DMS Schema
    # Conversion](https://docs.aws.amazon.com/dms/latest/userguide/sc-selection-rules.html).
    #
    # Usage:
    #
    # - Accepts source or target selection rules depending on the `Origin`
    #   parameter. The `server-name` in the object locator must match the
    #   corresponding data provider.
    # - Supports `explicit`, `include`, and `exclude` rule actions.
    member selection_rules : ::String, "SelectionRules", required: true

    # **Required.**
    # Specifies the metadata tree to import into.
    #
    # **Note:**
    #
    # You cannot import from a virtual target data provider.
    member origin : (AWS::DatabaseMigrationService::OriginTypeValue | ::String), "Origin", converter: AWS::DatabaseMigrationService::Converters::OriginTypeValue, required: true

    # Specifies whether to refresh the selected metadata models from the
    # data provider.
    #
    # When `true`, the import reloads the selected metadata models with
    # current definitions and removes their existing subtree.
    #
    # When `false` (default), the import loads the full subtree that has not
    # yet been loaded into the metadata tree.
    member refresh : ::Bool, "Refresh"

    define_shape_methods
  end

  class StartMetadataModelImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the import request.
    member request_identifier : ::String, "RequestIdentifier"

    define_shape_methods
  end

  class StartRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the source database to analyze and provide
    # recommendations for.
    member database_id : ::String, "DatabaseId", required: true

    # **Required.**
    # The settings in JSON format that Fleet Advisor uses to determine
    # target engine recommendations. These parameters include target
    # instance sizing and availability and durability settings. For target
    # instance sizing, Fleet Advisor supports the following two options:
    # total capacity and resource utilization. For availability and
    # durability, Fleet Advisor supports the following two options:
    # production (Multi-AZ deployments) and Dev/Test (Single-AZ
    # deployments).
    member settings : AWS::DatabaseMigrationService::RecommendationSettings, "Settings", required: true

    define_shape_methods
  end

  # Provides information about the source database to analyze and provide
  # target recommendations according to the specified requirements.
  class StartRecommendationsRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the source database.
    member database_id : ::String, "DatabaseId", required: true

    # **Required.**
    # The required target engine settings.
    member settings : AWS::DatabaseMigrationService::RecommendationSettings, "Settings", required: true

    define_shape_methods
  end

  class StartReplicationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name of the replication for which to start
    # replication.
    member replication_config_arn : ::String, "ReplicationConfigArn", required: true

    # **Required.**
    # The replication type.
    #
    # When the replication type is `full-load` or `full-load-and-cdc`, the
    # only valid value for the first run of the replication is
    # `start-replication`. This option will start the replication.
    #
    # You can also use ReloadTables to reload specific tables that failed
    # during replication instead of restarting the replication.
    #
    # The `resume-processing` option isn't applicable for a full-load
    # replication, because you can't resume partially loaded tables during
    # the full load phase.
    #
    # For a `full-load-and-cdc` replication, DMS migrates table data, and
    # then applies data changes that occur on the source. To load all the
    # tables again, and start capturing source changes, use `reload-target`.
    # Otherwise use `resume-processing`, to replicate the changes from the
    # last stop position.
    member start_replication_type : ::String, "StartReplicationType", required: true

    # User-defined settings for the premigration assessment. The possible
    # values are:
    #
    # - `ResultLocationFolder`: The folder within an Amazon S3 bucket where
    #   you want DMS to store the results of this assessment run.
    # - `ResultEncryptionMode`: The supported values are `SSE_KMS` and
    #   `SSE_S3`. If these values are not provided, then the files are not
    #   encrypted at rest. For more information, see [Creating Amazon Web
    #   Services KMS keys to encrypt Amazon S3 target
    #   objects](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.S3.html#CHAP_Target.S3.KMSKeys).
    # - `ResultKmsKeyArn`: The ARN of a customer KMS encryption key that you
    #   specify when you set `ResultEncryptionMode` to `SSE_KMS`.
    # - `IncludeOnly`: A space-separated list of names for specific
    #   individual assessments that you want to include. These names come
    #   from the default list of individual assessments that Database
    #   Migration Service supports for the associated migration.
    # - `Exclude`: A space-separated list of names for specific individual
    #   assessments that you want to exclude. These names come from the
    #   default list of individual assessments that Database Migration
    #   Service supports for the associated migration.
    # - `FailOnAssessmentFailure`: A configurable setting you can set to
    #   `true` (the default setting) or `false`. Use this setting to to stop
    #   the replication from starting automatically if the assessment fails.
    #   This can help you evaluate the issue that is preventing the
    #   replication from running successfully.
    member premigration_assessment_settings : ::String, "PremigrationAssessmentSettings"

    # Indicates the start time for a change data capture (CDC) operation.
    # Use either `CdcStartTime` or `CdcStartPosition` to specify when you
    # want a CDC operation to start. Specifying both values results in an
    # error.
    member cdc_start_time : ::Time, "CdcStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates when you want a change data capture (CDC) operation to
    # start. Use either `CdcStartPosition` or `CdcStartTime` to specify when
    # you want a CDC operation to start. Specifying both values results in
    # an error.
    #
    # The value can be in date, checkpoint, or LSN/SCN format.
    member cdc_start_position : ::String, "CdcStartPosition"

    # Indicates when you want a change data capture (CDC) operation to stop.
    # The value can be either server time or commit time.
    member cdc_stop_position : ::String, "CdcStopPosition"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::StartReplicationMigrationTypeValue, StartReplicationMigrationTypeValue,
    {ReloadTarget, "reload-target", ""},
    {ResumeProcessing, "resume-processing", ""},
    {StartReplication, "start-replication", ""},
  )

  class StartReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication that DMS started.
    member replication : AWS::DatabaseMigrationService::Replication, "Replication"

    define_shape_methods
  end

  class StartReplicationTaskAssessmentMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication task.
    member replication_task_arn : ::String, "ReplicationTaskArn", required: true

    define_shape_methods
  end

  class StartReplicationTaskAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assessed replication task.
    member replication_task : AWS::DatabaseMigrationService::ReplicationTask, "ReplicationTask"

    define_shape_methods
  end

  class StartReplicationTaskAssessmentRunMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the migration task associated with the
    # premigration assessment run that you want to start.
    member replication_task_arn : ::String, "ReplicationTaskArn", required: true

    # **Required.**
    # ARN of the service role needed to start the assessment run. The role
    # must allow the `iam:PassRole` action.
    member service_access_role_arn : ::String, "ServiceAccessRoleArn", required: true

    # **Required.**
    # Amazon S3 bucket where you want DMS to store the results of this
    # assessment run.
    member result_location_bucket : ::String, "ResultLocationBucket", required: true

    # Folder within an Amazon S3 bucket where you want DMS to store the
    # results of this assessment run.
    member result_location_folder : ::String, "ResultLocationFolder"

    # Encryption mode that you can specify to encrypt the results of this
    # assessment run. If you don't specify this request parameter, DMS
    # stores the assessment run results without encryption. You can specify
    # one of the options following:
    #
    # - `"SSE_S3"` – The server-side encryption provided as a default by
    #   Amazon S3.
    # - `"SSE_KMS"` – Key Management Service (KMS) encryption. This
    #   encryption can use either a custom KMS encryption key that you
    #   specify or the default KMS encryption key that DMS provides.
    member result_encryption_mode : ::String, "ResultEncryptionMode"

    # ARN of a custom KMS encryption key that you specify when you set
    # `ResultEncryptionMode` to `"SSE_KMS`".
    member result_kms_key_arn : ::String, "ResultKmsKeyArn"

    # **Required.**
    # Unique name to identify the assessment run.
    member assessment_run_name : ::String, "AssessmentRunName", required: true

    # Space-separated list of names for specific individual assessments that
    # you want to include. These names come from the default list of
    # individual assessments that DMS supports for the associated migration
    # task. This task is specified by `ReplicationTaskArn`.
    #
    # **Note:**
    #
    # You can't set a value for `IncludeOnly` if you also set a value for
    # `Exclude` in the API operation.
    #
    # To identify the names of the default individual assessments that DMS
    # supports for the associated migration task, run the
    # `DescribeApplicableIndividualAssessments` operation using its own
    # `ReplicationTaskArn` request parameter.
    member include_only : ::Array(::String), "IncludeOnly"

    # Space-separated list of names for specific individual assessments that
    # you want to exclude. These names come from the default list of
    # individual assessments that DMS supports for the associated migration
    # task. This task is specified by `ReplicationTaskArn`.
    #
    # **Note:**
    #
    # You can't set a value for `Exclude` if you also set a value for
    # `IncludeOnly` in the API operation.
    #
    # To identify the names of the default individual assessments that DMS
    # supports for the associated migration task, run the
    # `DescribeApplicableIndividualAssessments` operation using its own
    # `ReplicationTaskArn` request parameter.
    member exclude : ::Array(::String), "Exclude"

    # One or more tags to be assigned to the premigration assessment run
    # that you want to start.
    member tags : ::Array(AWS::DatabaseMigrationService::Tag), "Tags"

    define_shape_methods
  end

  class StartReplicationTaskAssessmentRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The premigration assessment run that was started.
    member replication_task_assessment_run : AWS::DatabaseMigrationService::ReplicationTaskAssessmentRun, "ReplicationTaskAssessmentRun"

    define_shape_methods
  end

  class StartReplicationTaskMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication task to be started.
    member replication_task_arn : ::String, "ReplicationTaskArn", required: true

    # **Required.**
    # The type of replication task to start.
    #
    # `start-replication` is the only valid action that can be used for the
    # first time a task with the migration type of `full-load`full-load,
    # `full-load-and-cdc` or `cdc` is run. Any other action used for the
    # first time on a given task, such as `resume-processing` and
    # reload-target will result in data errors.
    #
    # You can also use ReloadTables to reload specific tables that failed
    # during migration instead of restarting the task.
    #
    # For a `full-load` task, the resume-processing option will reload any
    # tables that were partially loaded or not yet loaded during the full
    # load phase.
    #
    # For a `full-load-and-cdc` task, DMS migrates table data, and then
    # applies data changes that occur on the source. To load all the tables
    # again, and start capturing source changes, use `reload-target`.
    # Otherwise use `resume-processing`, to replicate the changes from the
    # last stop position.
    #
    # For a `cdc` only task, to start from a specific position, you must use
    # start-replication and also specify the start position. Check the
    # source endpoint DMS documentation for any limitations. For example,
    # not all sources support starting from a time.
    #
    # **Note:**
    #
    # `resume-processing` is only available for previously executed tasks.
    member start_replication_task_type : (AWS::DatabaseMigrationService::StartReplicationTaskTypeValue | ::String), "StartReplicationTaskType", converter: AWS::DatabaseMigrationService::Converters::StartReplicationTaskTypeValue, required: true

    # Indicates the start time for a change data capture (CDC) operation.
    # Use either CdcStartTime or CdcStartPosition to specify when you want a
    # CDC operation to start. Specifying both values results in an error.
    #
    # Timestamp Example: --cdc-start-time “2018-03-08T12:12:12”
    member cdc_start_time : ::Time, "CdcStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates when you want a change data capture (CDC) operation to
    # start. Use either CdcStartPosition or CdcStartTime to specify when you
    # want a CDC operation to start. Specifying both values results in an
    # error.
    #
    # The value can be in date, checkpoint, or LSN/SCN format.
    #
    # Date Example: --cdc-start-position “2018-03-08T12:12:12”
    #
    # Checkpoint Example: --cdc-start-position
    # "checkpoint:V1#27#mysql-bin-changelog.157832:1975:-1:2002:677883278264080:mysql-bin-changelog.157832:1876#0#0#*#0#93"
    #
    # LSN Example: --cdc-start-position “mysql-bin-changelog.000024:373”
    #
    # **Note:**
    #
    # When you use this task setting with a source PostgreSQL database, a
    # logical replication slot should already be created and associated with
    # the source endpoint. You can verify this by setting the `slotName`
    # extra connection attribute to the name of this logical replication
    # slot. For more information, see [Extra Connection Attributes When
    # Using PostgreSQL as a Source for
    # DMS](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.PostgreSQL.html#CHAP_Source.PostgreSQL.ConnectionAttrib).
    member cdc_start_position : ::String, "CdcStartPosition"

    # Indicates when you want a change data capture (CDC) operation to stop.
    # The value can be either server time or commit time.
    #
    # Server time example: --cdc-stop-position
    # “server_time:2018-02-09T12:12:12”
    #
    # Commit time example: --cdc-stop-position
    # “commit_time:2018-02-09T12:12:12“
    member cdc_stop_position : ::String, "CdcStopPosition"

    define_shape_methods
  end

  class StartReplicationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication task started.
    member replication_task : AWS::DatabaseMigrationService::ReplicationTask, "ReplicationTask"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::StartReplicationTaskTypeValue, StartReplicationTaskTypeValue,
    {StartReplication, "start-replication", ""},
    {ResumeProcessing, "resume-processing", ""},
    {ReloadTarget, "reload-target", ""},
  )

  # The properties of the SQL statement.
  class StatementProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The SQL text of the statement.
    member definition : ::String, "Definition", required: true

    define_shape_methods
  end

  class StopDataMigrationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier (name or ARN) of the data migration to stop.
    member data_migration_identifier : ::String, "DataMigrationIdentifier", required: true

    define_shape_methods
  end

  class StopDataMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data migration that DMS stopped.
    member data_migration : AWS::DatabaseMigrationService::DataMigration, "DataMigration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_migration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StopReplicationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name of the replication to stop.
    member replication_config_arn : ::String, "ReplicationConfigArn", required: true

    define_shape_methods
  end

  class StopReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication that DMS stopped.
    member replication : AWS::DatabaseMigrationService::Replication, "Replication"

    define_shape_methods
  end

  class StopReplicationTaskMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name(ARN) of the replication task to be stopped.
    member replication_task_arn : ::String, "ReplicationTaskArn", required: true

    define_shape_methods
  end

  class StopReplicationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replication task stopped.
    member replication_task : AWS::DatabaseMigrationService::ReplicationTask, "ReplicationTask"

    define_shape_methods
  end

  struct StorageQuotaExceededFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The storage quota has been exceeded.
  class StorageQuotaExceededFault < ServiceError
    json_error StorageQuotaExceededFaultPayload, message: message, message_key: "message"
  end

  # In response to a request by the `DescribeReplicationSubnetGroups`
  # operation, this object identifies a subnet by its given Availability
  # Zone, subnet identifier, and status.
  class Subnet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subnet identifier.
    member subnet_identifier : ::String, "SubnetIdentifier"

    # The Availability Zone of the subnet.
    member subnet_availability_zone : AWS::DatabaseMigrationService::AvailabilityZone, "SubnetAvailabilityZone"

    # The status of the subnet.
    member subnet_status : ::String, "SubnetStatus"

    define_shape_methods
  end

  struct SubnetAlreadyInUsePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified subnet is already in use.
  class SubnetAlreadyInUse < ServiceError
    json_error SubnetAlreadyInUsePayload, message: message, message_key: "message"
  end

  # Provides information about types of supported endpoints in response to a
  # request by the `DescribeEndpointTypes` operation. This information
  # includes the type of endpoint, the database engine name, and whether
  # change data capture (CDC) is supported.
  class SupportedEndpointType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The database engine name. Valid values, depending on the EndpointType,
    # include `"mysql"`, `"oracle"`, `"postgres"`, `"mariadb"`, `"aurora"`,
    # `"aurora-postgresql"`, `"redshift"`, `"s3"`, `"db2"`, `"db2-zos"`,
    # `"azuredb"`, `"sybase"`, `"dynamodb"`, `"mongodb"`, `"kinesis"`,
    # `"kafka"`, `"elasticsearch"`, `"documentdb"`, `"sqlserver"`,
    # `"neptune"`, and `"babelfish"`.
    member engine_name : ::String, "EngineName"

    # Indicates if change data capture (CDC) is supported.
    member supports_cdc : ::Bool, "SupportsCDC", default: false

    # The type of endpoint. Valid values are `source` and `target`.
    member endpoint_type : (AWS::DatabaseMigrationService::ReplicationEndpointTypeValue | ::String), "EndpointType", converter: AWS::DatabaseMigrationService::Converters::ReplicationEndpointTypeValue

    # The earliest DMS engine version that supports this endpoint engine.
    # Note that endpoint engines released with DMS versions earlier than
    # 3.1.1 do not return a value for this parameter.
    member replication_instance_engine_minimum_version : ::String, "ReplicationInstanceEngineMinimumVersion"

    # The expanded name for the engine name. For example, if the
    # `EngineName` parameter is "aurora", this value would be "Amazon Aurora
    # MySQL".
    member engine_display_name : ::String, "EngineDisplayName"

    define_shape_methods
  end

  # Provides information that defines an SAP ASE data provider.
  class SybaseAseDataProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the SAP ASE server.
    member server_name : ::String, "ServerName"

    # The port value for the SAP ASE data provider.
    member port : ::Int32, "Port"

    # The database name on the SAP ASE data provider.
    member database_name : ::String, "DatabaseName"

    # The SSL mode used to connect to the SAP ASE data provider. The default
    # value is `none`.
    member ssl_mode : (AWS::DatabaseMigrationService::DmsSslModeValue | ::String), "SslMode", converter: AWS::DatabaseMigrationService::Converters::DmsSslModeValue

    # Specifies whether to encrypt the password when connecting to the
    # Sybase ASE database. When set to true, the connection password is
    # encrypted during transmission. Default is true.
    member encrypt_password : ::Bool, "EncryptPassword"

    # The Amazon Resource Name (ARN) of the certificate used for SSL
    # connection.
    member certificate_arn : ::String, "CertificateArn"

    define_shape_methods
  end

  # Provides information that defines a SAP ASE endpoint.
  class SybaseSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Database name for the endpoint.
    member database_name : ::String, "DatabaseName"

    # Endpoint connection password.
    member password : ::String, "Password"

    # Endpoint TCP port. The default is 5000.
    member port : ::Int32, "Port"

    # Fully qualified domain name of the endpoint.
    member server_name : ::String, "ServerName"

    # Endpoint connection user name.
    member username : ::String, "Username"

    # The full Amazon Resource Name (ARN) of the IAM role that specifies DMS
    # as the trusted entity and grants the required permissions to access
    # the value in `SecretsManagerSecret`. The role must allow the
    # `iam:PassRole` action. `SecretsManagerSecret` has the value of the
    # Amazon Web Services Secrets Manager secret that allows access to the
    # SAP ASE endpoint.
    #
    # **Note:**
    #
    # You can specify one of two sets of values for these permissions. You
    # can specify the values for this setting and `SecretsManagerSecretId`.
    # Or you can specify clear-text values for `UserName`, `Password`,
    # `ServerName`, and `Port`. You can't specify both. For more information
    # on creating this `SecretsManagerSecret` and the
    # `SecretsManagerAccessRoleArn` and `SecretsManagerSecretId` required to
    # access it, see [Using secrets to access Database Migration Service
    # resources](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#security-iam-secretsmanager)
    # in the *Database Migration Service User Guide*.
    member secrets_manager_access_role_arn : ::String, "SecretsManagerAccessRoleArn"

    # The full ARN, partial ARN, or friendly name of the
    # `SecretsManagerSecret` that contains the SAP SAE endpoint connection
    # details.
    member secrets_manager_secret_id : ::String, "SecretsManagerSecretId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " database_name="
      @database_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", port="
      @port.inspect(io)
      io << ", server_name="
      @server_name.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", secrets_manager_access_role_arn="
      @secrets_manager_access_role_arn.inspect(io)
      io << ", secrets_manager_secret_id="
      @secrets_manager_secret_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::TablePreparationMode, TablePreparationMode,
    {DoNothing, "do-nothing", ""},
    {Truncate, "truncate", ""},
    {DropTablesOnTarget, "drop-tables-on-target", ""},
  )

  # Provides a collection of table statistics in response to a request by
  # the `DescribeTableStatistics` operation.
  class TableStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The schema name.
    member schema_name : ::String, "SchemaName"

    # The name of the table.
    member table_name : ::String, "TableName"

    # The number of insert actions performed on a table.
    member inserts : ::Int64, "Inserts", default: 0_i64

    # The number of delete actions performed on a table.
    member deletes : ::Int64, "Deletes", default: 0_i64

    # The number of update actions performed on a table.
    member updates : ::Int64, "Updates", default: 0_i64

    # The data definition language (DDL) used to build and modify the
    # structure of your tables.
    member ddls : ::Int64, "Ddls", default: 0_i64

    # The number of insert actions applied on a target table.
    member applied_inserts : ::Int64, "AppliedInserts"

    # The number of delete actions applied on a target table.
    member applied_deletes : ::Int64, "AppliedDeletes"

    # The number of update actions applied on a target table.
    member applied_updates : ::Int64, "AppliedUpdates"

    # The number of data definition language (DDL) statements used to build
    # and modify the structure of your tables applied on the target.
    member applied_ddls : ::Int64, "AppliedDdls"

    # The number of rows added during the full load operation.
    member full_load_rows : ::Int64, "FullLoadRows", default: 0_i64

    # The number of rows that failed conditional checks during the full load
    # operation (valid only for migrations where DynamoDB is the target).
    member full_load_condtnl_chk_failed_rows : ::Int64, "FullLoadCondtnlChkFailedRows", default: 0_i64

    # The number of rows that failed to load during the full load operation
    # (valid only for migrations where DynamoDB is the target).
    member full_load_error_rows : ::Int64, "FullLoadErrorRows", default: 0_i64

    # The time when the full load operation started.
    member full_load_start_time : ::Time, "FullLoadStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the full load operation completed.
    member full_load_end_time : ::Time, "FullLoadEndTime", converter: AWS::JSON::EpochSecondsConverter

    # A value that indicates if the table was reloaded (`true`) or loaded as
    # part of a new full load operation (`false`).
    member full_load_reloaded : ::Bool, "FullLoadReloaded"

    # The last time a table was updated.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # The state of the tables described.
    #
    # Valid states: Table does not exist | Before load | Full load | Table
    # completed | Table cancelled | Table error | Table is being reloaded
    member table_state : ::String, "TableState"

    # The number of records that have yet to be validated.
    member validation_pending_records : ::Int64, "ValidationPendingRecords", default: 0_i64

    # The number of records that failed validation.
    member validation_failed_records : ::Int64, "ValidationFailedRecords", default: 0_i64

    # The number of records that couldn't be validated.
    member validation_suspended_records : ::Int64, "ValidationSuspendedRecords", default: 0_i64

    # The validation state of the table.
    #
    # This parameter can have the following values:
    #
    # - Not enabled – Validation isn't enabled for the table in the
    #   migration task.
    # - Pending records – Some records in the table are waiting for
    #   validation.
    # - Mismatched records – Some records in the table don't match between
    #   the source and target.
    # - Suspended records – Some records in the table couldn't be
    #   validated.
    # - No primary key –The table couldn't be validated because it has no
    #   primary key.
    # - Table error – The table wasn't validated because it's in an error
    #   state and some data wasn't migrated.
    # - Validated – All rows in the table are validated. If the table is
    #   updated, the status can change from Validated.
    # - Error – The table couldn't be validated because of an unexpected
    #   error.
    # - Pending validation – The table is waiting validation.
    # - Preparing table – Preparing the table enabled in the migration
    #   task for validation.
    # - Pending revalidation – All rows in the table are pending
    #   validation after the table was updated.
    member validation_state : ::String, "ValidationState"

    # Additional details about the state of validation.
    member validation_state_details : ::String, "ValidationStateDetails"

    # Records the current state of table resynchronization in the migration
    # task.
    #
    # This parameter can have the following values:
    #
    # - Not enabled – Resync is not enabled for the table in the migration
    #   task.
    # - Pending – The tables are waiting for resync.
    # - In progress – Resync in progress for some records in the table.
    # - No primary key – The table could not be resynced because it has no
    #   primary key.
    # - Last resync at: `date/time` – Resync session is finished at time.
    #   Time provided in UTC format.
    member resync_state : ::String, "ResyncState"

    # Records the total number of mismatched data rows where the system
    # attempted to apply fixes in the target database.
    member resync_rows_attempted : ::Int64, "ResyncRowsAttempted"

    # Records the total number of mismatched data rows where fixes were
    # successfully applied in the target database.
    member resync_rows_succeeded : ::Int64, "ResyncRowsSucceeded"

    # Records the total number of mismatched data rows where fix attempts
    # failed in the target database.
    member resync_rows_failed : ::Int64, "ResyncRowsFailed"

    # Calculates the percentage of failed validations that were successfully
    # resynced to the system.
    member resync_progress : ::Float64, "ResyncProgress", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Provides the name of the schema and table to be reloaded.
  class TableToReload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The schema name of the table to be reloaded.
    member schema_name : ::String, "SchemaName", required: true

    # **Required.**
    # The table name of the table to be reloaded.
    member table_name : ::String, "TableName", required: true

    define_shape_methods
  end

  # A user-defined key-value pair that describes metadata added to an DMS
  # resource and that is used by operations such as the following:
  #
  # - `AddTagsToResource`
  # - `ListTagsForResource`
  # - `RemoveTagsFromResource`
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A key is the required name of the tag. The string value can be 1-128
    # Unicode characters in length and can't be prefixed with "aws:" or
    # "dms:". The string can only contain only the set of Unicode letters,
    # digits, white-space, '_', '.', '/', '=', '+', '-' (Java regular
    # expressions: "^([\\p{L}\\p{Z}\\p{N}_.:/=+\\-]*)$").
    member key : ::String, "Key"

    # A value is the optional value of the tag. The string value can be
    # 1-256 Unicode characters in length and can't be prefixed with "aws:"
    # or "dms:". The string can only contain only the set of Unicode
    # letters, digits, white-space, '_', '.', '/', '=', '+', '-' (Java
    # regular expressions: "^([\\p{L}\\p{Z}\\p{N}_.:/=+\\-]*)$").
    member value : ::String, "Value"

    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # resource for which the tag is created.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  # Defines settings for a target data provider for a data migration.
  class TargetDataSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This setting determines how DMS handles the target tables before
    # starting a data migration, either by leaving them untouched, dropping
    # and recreating them, or truncating the existing data in the target
    # tables.
    member table_preparation_mode : (AWS::DatabaseMigrationService::TablePreparationMode | ::String), "TablePreparationMode", converter: AWS::DatabaseMigrationService::Converters::TablePreparationMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::TargetDbType, TargetDbType,
    {SpecificDatabase, "specific-database", ""},
    {MultipleDatabases, "multiple-databases", ""},
  )

  class TestConnectionMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication instance.
    member replication_instance_arn : ::String, "ReplicationInstanceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # endpoint.
    member endpoint_arn : ::String, "EndpointArn", required: true

    define_shape_methods
  end

  class TestConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connection tested.
    member connection : AWS::DatabaseMigrationService::Connection, "Connection"

    define_shape_methods
  end

  # Provides information that defines an Amazon Timestream endpoint.
  class TimestreamSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Database name for the endpoint.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # Set this attribute to specify the length of time to store all of the
    # tables in memory that are migrated into Amazon Timestream from the
    # source database. Time is measured in units of hours. When Timestream
    # data comes in, it first resides in memory for the specified duration,
    # which allows quick access to it.
    member memory_duration : ::Int32, "MemoryDuration", required: true

    # **Required.**
    # Set this attribute to specify the default magnetic duration applied to
    # the Amazon Timestream tables in days. This is the number of days that
    # records remain in magnetic store before being discarded. For more
    # information, see
    # [Storage](https://docs.aws.amazon.com/timestream/latest/developerguide/storage.html)
    # in the [Amazon Timestream Developer
    # Guide](https://docs.aws.amazon.com/timestream/latest/developerguide/).
    member magnetic_duration : ::Int32, "MagneticDuration", required: true

    # Set this attribute to `true` to specify that DMS only applies inserts
    # and updates, and not deletes. Amazon Timestream does not allow
    # deleting records, so if this value is `false`, DMS nulls out the
    # corresponding record in the Timestream database rather than deleting
    # it.
    member cdc_inserts_and_updates : ::Bool, "CdcInsertsAndUpdates"

    # Set this attribute to `true` to enable memory store writes. When this
    # value is `false`, DMS does not write records that are older in days
    # than the value specified in `MagneticDuration`, because Amazon
    # Timestream does not allow memory writes by default. For more
    # information, see
    # [Storage](https://docs.aws.amazon.com/timestream/latest/developerguide/storage.html)
    # in the [Amazon Timestream Developer
    # Guide](https://docs.aws.amazon.com/timestream/latest/developerguide/).
    member enable_magnetic_store_writes : ::Bool, "EnableMagneticStoreWrites"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::TlogAccessMode, TlogAccessMode,
    {BackupOnly, "BackupOnly", ""},
    {PreferBackup, "PreferBackup", ""},
    {PreferTlog, "PreferTlog", ""},
    {TlogOnly, "TlogOnly", ""},
  )

  class UpdateSubscriptionsToEventBridgeMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When set to true, this operation migrates DMS subscriptions for Amazon
    # SNS notifications no matter what your replication instance version is.
    # If not set or set to false, this operation runs only when all your
    # replication instances are from DMS version 3.4.5 or higher.
    member force_move : ::Bool, "ForceMove"

    define_shape_methods
  end

  class UpdateSubscriptionsToEventBridgeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string that indicates how many event subscriptions were migrated and
    # how many remain to be migrated.
    member result : ::String, "Result"

    define_shape_methods
  end

  struct UpgradeDependencyFailureFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An upgrade dependency is preventing the database migration.
  class UpgradeDependencyFailureFault < ServiceError
    json_error UpgradeDependencyFailureFaultPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DatabaseMigrationService::VersionStatus, VersionStatus,
    {UpToDate, "UP_TO_DATE", ""},
    {Outdated, "OUTDATED", ""},
    {Unsupported, "UNSUPPORTED", ""},
  )

  # Describes the status of a security group associated with the virtual
  # private cloud (VPC) hosting your replication and DB instances.
  class VpcSecurityGroupMembership
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The VPC security group ID.
    member vpc_security_group_id : ::String, "VpcSecurityGroupId"

    # The status of the VPC security group.
    member status : ::String, "Status"

    define_shape_methods
  end
end
