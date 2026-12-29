require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::S3Tables
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The action cannot be performed because you do not have the required
  # permission.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request is invalid or malformed.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Specifies the code of an error that requires your action and that is
  # blocking a channel from committing rows to the table. The following
  # values are possible:
  #
  # - `kms_access_denied` – Amazon S3 Tables doesn't have permission to
  #   use the table's AWS Key Management Service (AWS KMS) key. To resolve
  #   this error, update the key policy so that Amazon S3 Tables can use the
  #   key.
  # - `kms_key_disabled` – The table's AWS KMS key is disabled, pending
  #   deletion, or pending import. To resolve this error, enable the key,
  #   cancel its scheduled deletion, or import its key material.
  # - `kms_key_not_found` – The table's AWS KMS key doesn't exist, for
  #   example because the key was deleted. You can't recover a deleted key
  #   or change the encryption key of an existing table. To continue writing
  #   rows, create a table that uses a KMS key that exists, and write rows
  #   to that table.
  ::AWS::Core.define_aws_enum(::AWS::S3Tables::ChannelErrorCode, ChannelErrorCode,
    {KmsKeyDisabled, "kms_key_disabled", ""},
    {KmsAccessDenied, "kms_access_denied", ""},
    {KmsKeyNotFound, "kms_key_not_found", ""},
  )

  # Specifies the state of a channel. `GetChannel` returns one of the
  # following values:
  #
  # - `active` – The channel is operating normally.
  # - `failing` – The channel can't commit rows to the table because of an
  #   error that requires your action. For details, see `errorCode` and
  #   `errorMessage` in the `GetChannel` response.
  ::AWS::Core.define_aws_enum(::AWS::S3Tables::ChannelState, ChannelState,
    {Active, "active", ""},
    {Failing, "failing", ""},
  )

  # Specifies the algorithm to use to calculate the checksum of a `PutRows`
  # payload. The following values are possible:
  #
  # - `CRC32`
  # - `CRC32C`
  # - `CRC64NVME`
  # - `SHA1`
  # - `SHA256`
  ::AWS::Core.define_aws_enum(::AWS::S3Tables::ChecksumAlgorithm, ChecksumAlgorithm,
    {Crc32, "CRC32", ""},
    {Crc32C, "CRC32C", ""},
    {Crc64Nvme, "CRC64NVME", ""},
    {Sha1, "SHA1", ""},
    {Sha256, "SHA256", ""},
  )

  class CompleteTableMigrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the migrated table to complete the
    # migration of.
    member table_arn : ::String, "tableARN", ignore_serialize: true, required: true, http: {location: :query, wire: "tableARN"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::CompressionCodec, CompressionCodec,
    {Zstd, "zstd", ""},
    {Snappy, "snappy", ""},
    {Gzip, "gzip", ""},
    {Uncompressed, "uncompressed", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request conflicts with the resource's current state, such as a
  # previous write, an existing table, or a migration that's in progress or
  # already in the requested state. If the conflict is with a concurrent
  # write, you can retry the request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket to create the
    # namespace in.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # A name for the namespace.
    member namespace : ::Array(::String), "namespace", required: true

    define_shape_methods
  end

  class CreateNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket the namespace was
    # created in.
    member table_bucket_arn : ::String, "tableBucketARN", required: true

    # **Required.**
    # The name of the namespace.
    member namespace : ::Array(::String), "namespace", required: true

    define_shape_methods
  end

  class CreateTableBucketRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the table bucket.
    member name : ::String, "name", required: true

    # The encryption configuration to use for the table bucket. This
    # configuration specifies the default encryption settings that will be
    # applied to all tables created in this bucket unless overridden at the
    # table level. The configuration includes the encryption algorithm and,
    # if using SSE-KMS, the KMS key to use.
    member encryption_configuration : AWS::S3Tables::EncryptionConfiguration, "encryptionConfiguration"

    # The default storage class configuration for the table bucket. This
    # configuration will be applied to all new tables created in this bucket
    # unless overridden at the table level. If not specified, the service
    # default storage class will be used.
    member storage_class_configuration : AWS::S3Tables::StorageClassConfiguration, "storageClassConfiguration"

    # A map of user-defined tags that you would like to apply to the table
    # bucket that you are creating. A tag is a key-value pair that you apply
    # to your resources. Tags can help you organize and control access to
    # resources. For more information, see [Tagging for cost allocation or
    # attribute-based access control
    # (ABAC)](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html).
    #
    # **Note:**
    #
    # You must have the `s3tables:TagResource` permission in addition to
    # `s3tables:CreateTableBucket` permisson to create a table bucket with
    # tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateTableBucketResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class CreateTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket to create the table
    # in.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The namespace to associated with the table.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name for the table.
    member name : ::String, "name", required: true

    # **Required.**
    # The format for the table.
    member format : (AWS::S3Tables::OpenTableFormat | ::String), "format", converter: AWS::S3Tables::Converters::OpenTableFormat, required: true

    # The metadata for the table.
    member metadata : AWS::S3Tables::TableMetadata::Type, "metadata", converter: AWS::S3Tables::TableMetadata

    # The encryption configuration to use for the table. This configuration
    # specifies the encryption algorithm and, if using SSE-KMS, the KMS key
    # to use for encrypting the table.
    #
    # **Note:**
    #
    # If you choose SSE-KMS encryption you must grant the S3 Tables
    # maintenance principal access to your KMS key. For more information,
    # see [Permissions requirements for S3 Tables SSE-KMS
    # encryption](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html).
    member encryption_configuration : AWS::S3Tables::EncryptionConfiguration, "encryptionConfiguration"

    # The storage class configuration for the table. If not specified, the
    # table inherits the storage class configuration from its table bucket.
    # Specify this parameter to override the bucket's default storage class
    # for this table.
    member storage_class_configuration : AWS::S3Tables::StorageClassConfiguration, "storageClassConfiguration"

    # A map of user-defined tags that you would like to apply to the table
    # that you are creating. A tag is a key-value pair that you apply to
    # your resources. Tags can help you organize, track costs for, and
    # control access to resources. For more information, see [Tagging for
    # cost allocation or attribute-based access control
    # (ABAC)](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html).
    #
    # **Note:**
    #
    # You must have the `s3tables:TagResource` permission in addition to
    # `s3tables:CreateTable` permission to create a table with tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableARN", required: true

    # **Required.**
    # The version token of the table.
    member version_token : ::String, "versionToken", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::DataFileFormat, DataFileFormat,
    {Parquet, "parquet", ""},
  )

  # The maintenance settings and migration policies for the destination
  # table.
  class DataMigrationOverview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maintenance settings for the destination table. For when these
    # settings take effect and their default values, see
    # `MaintenanceSettings`.
    member maintenance_settings : AWS::S3Tables::MaintenanceSettings, "maintenanceSettings", required: true

    # **Required.**
    # The policies for source data that doesn't fit the destination schema.
    member migration_policies : AWS::S3Tables::MigrationPolicies, "migrationPolicies", required: true

    define_shape_methods
  end

  # The maintenance settings and migration policies for the destination
  # table.
  class DataMigrationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maintenance settings for the destination table. For when these
    # settings take effect and their default values, see
    # `MaintenanceSettings`.
    member maintenance_settings : AWS::S3Tables::MaintenanceSettings, "maintenanceSettings"

    # The policies for source data that doesn't fit the destination schema.
    member migration_policies : AWS::S3Tables::MigrationPolicies, "migrationPolicies"

    define_shape_methods
  end

  class DeleteNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket associated with the
    # namespace.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The name of the namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    define_shape_methods
  end

  class DeleteStorageLensConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the S3 Storage Lens configuration.
    member storage_lens_id : ::String, "storageLensId", ignore_serialize: true, required: true, http: {location: :label, wire: "storageLensId"}

    define_shape_methods
  end

  class DeleteTableBucketEncryptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    define_shape_methods
  end

  class DeleteTableBucketMetricsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    define_shape_methods
  end

  class DeleteTableBucketPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    define_shape_methods
  end

  class DeleteTableBucketReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :query, wire: "tableBucketARN"}

    # A version token from a previous GetTableBucketReplication call. Use
    # this token to ensure you're deleting the expected version of the
    # configuration.
    member version_token : ::String, "versionToken", ignore_serialize: true, http: {location: :query, wire: "versionToken"}

    define_shape_methods
  end

  class DeleteTableBucketRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    define_shape_methods
  end

  class DeleteTablePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket that contains the
    # table.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The namespace associated with the table.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The table name.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class DeleteTableReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableArn", ignore_serialize: true, required: true, http: {location: :query, wire: "tableArn"}

    # **Required.**
    # A version token from a previous GetTableReplication call. Use this
    # token to ensure you're deleting the expected version of the
    # configuration.
    member version_token : ::String, "versionToken", ignore_serialize: true, required: true, http: {location: :query, wire: "versionToken"}

    define_shape_methods
  end

  class DeleteTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket that contains the
    # table.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The namespace associated with the table.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the table.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The version token of the table.
    member version_token : ::String, "versionToken", ignore_serialize: true, http: {location: :query, wire: "versionToken"}

    define_shape_methods
  end

  # The table that a migration creates in a table bucket and migrates the
  # source into.
  class DestinationTable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket to create the table
    # in.
    member table_bucket_arn : ::String, "tableBucketARN", required: true

    # **Required.**
    # The namespace to create the table in.
    member namespace : ::String, "namespace", required: true

    # **Required.**
    # The name of the table to create.
    member name : ::String, "name", required: true

    # The encryption configuration for the table. If you don't specify one,
    # the table uses the default encryption configuration of its table
    # bucket. If you specify an encryption configuration, the migration role
    # must have the `s3tables:PutTableEncryption` permission. If you choose
    # SSE-KMS, the migration role must have the `kms:DescribeKey`,
    # `kms:GenerateDataKey` and `kms:Decrypt` permissions on the KMS key,
    # and the S3 Tables maintenance principal must have access to it. For
    # more information, see [Permissions requirements for S3 Tables SSE-KMS
    # encryption](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html).
    member encryption_configuration : AWS::S3Tables::EncryptionConfiguration, "encryptionConfiguration"

    # The storage class configuration for the table. If you don't specify
    # one, the table inherits the storage class configuration of its table
    # bucket. If you specify a storage class configuration, the migration
    # role must have the `s3tables:PutTableStorageClass` permission.
    member storage_class_configuration : AWS::S3Tables::StorageClassConfiguration, "storageClassConfiguration"

    # The tags to add to the table. A tag is a key-value pair that you apply
    # to your resources. For more information, see [Tagging for cost
    # allocation or attribute-based access control
    # (ABAC)](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html).
    # If you specify tags, the migration role must have the
    # `s3tables:TagResource` permission.
    member tags : ::Hash(::String, ::String), "tags"

    # The properties of the destination table, such as its Iceberg format
    # version and the format of its data files.
    member properties : AWS::S3Tables::MigrationTableProperties, "properties"

    # The schema of the table to create. If you don't specify a schema, the
    # migration infers it from the source table, with every column optional.
    # A schema that you specify must include every partition column of the
    # source table. It can leave out other columns only if
    # `unmatchedSourceFieldsPolicy` is `drop`. A struct column must have the
    # same fields as the source column. Column default values aren't
    # supported. If you mark a column as required, every source object must
    # have a value for it: an object with a null value in a required column
    # fails to migrate. The destination table is partitioned in the same way
    # as the source table. To specify fields in `icebergSortOrder`, you must
    # specify a schema.
    member schema : AWS::S3Tables::IcebergSchemaV2, "schema"

    # The sort order of the rows within each data file that the migration
    # writes. A sort order can have up to five fields, each naming a column
    # of the schema that you specify by its field ID, so to use a sort order
    # you must specify a schema. `StartTableMigration` rejects a field that
    # names no column of the schema, or whose transform doesn't fit the
    # column's type.
    member iceberg_sort_order : AWS::S3Tables::IcebergSortOrder, "icebergSortOrder"

    define_shape_methods
  end

  class DisassociateTableReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the replica table to disassociate
    # from replication.
    member table_arn : ::String, "tableArn", ignore_serialize: true, required: true, http: {location: :query, wire: "tableArn"}

    define_shape_methods
  end

  class DisassociateTableReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Configuration specifying how data should be encrypted. This structure
  # defines the encryption algorithm and optional KMS key to be used for
  # server-side encryption.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The server-side encryption algorithm to use. Valid values are `AES256`
    # for S3-managed encryption keys, or `aws:kms` for Amazon Web Services
    # KMS-managed encryption keys. If you choose SSE-KMS encryption you must
    # grant the S3 Tables maintenance principal access to your KMS key. For
    # more information, see [Permissions requirements for S3 Tables SSE-KMS
    # encryption](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html).
    member sse_algorithm : (AWS::S3Tables::SSEAlgorithm | ::String), "sseAlgorithm", converter: AWS::S3Tables::Converters::SSEAlgorithm, required: true

    # The Amazon Resource Name (ARN) of the KMS key to use for encryption.
    # This field is required only when `sseAlgorithm` is set to `aws:kms`.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # The category of a compatibility report finding, by what you change to
  # fix it. Valid values:
  #
  # - `access` - A permission or a request setting. You don't need to change
  #   the source.
  # - `metadata` - The Amazon Web Services Glue table definition, or
  #   properties of a source object, such as its size, storage class,
  #   encryption or Parquet types.
  # - `data` - The contents of a source object, such as a partition value
  #   that can't be read, an object overwritten after an earlier migration,
  #   or a corrupt file.
  # - `internal` - An internal error in S3 Tables. Retry the migration, and
  #   contact Amazon Web Services Support if the error persists.
  ::AWS::Core.define_aws_enum(::AWS::S3Tables::FindingCategory, FindingCategory,
    {Access, "access", ""},
    {Metadata, "metadata", ""},
    {Data, "data", ""},
    {Internal, "internal", ""},
  )

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The caller isn't authorized to make the request.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  class GetChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table that the channel belongs
    # to.
    member table_arn : ::String, "tableARN", ignore_serialize: true, required: true, nonblank: true, http: {location: :query, wire: "tableArn"}

    # The identifier of the channel whose state you want to get. If you
    # don't specify a channel, the operation uses `default`. Only `default`
    # is supported.
    member channel_id : ::String, "channelId", ignore_serialize: true, http: {location: :query, wire: "channelId"}

    define_shape_methods

    def context_params : ::AWS::S3Tables::Client::EndpointParams
      ::AWS::S3Tables::Client::EndpointParams.new(
        table_resource_arn: @table_arn,
      )
    end
  end

  class GetChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current state of the channel. The state is one of the following
    # values:
    #
    # - `active` – The channel is operating normally.
    # - `failing` – The channel can't commit rows to the table because of
    #   an error that requires your action. For details, see `errorCode` and
    #   `errorMessage`.
    member state : (AWS::S3Tables::ChannelState | ::String), "state", converter: AWS::S3Tables::Converters::ChannelState, required: true

    # **Required.**
    # The approximate number of rows that the channel has buffered and not
    # yet committed to the table.
    member approximate_number_of_buffered_rows : ::Int64, "approximateNumberOfBufferedRows", required: true

    # The code of the error that's blocking the channel from committing
    # buffered rows to the table. For how to fix each error, see
    # `ChannelErrorCode`. `GetChannel` returns this value only when `state`
    # is `failing`.
    member error_code : (AWS::S3Tables::ChannelErrorCode | ::String), "errorCode", converter: AWS::S3Tables::Converters::ChannelErrorCode

    # A message that describes the error in `errorCode`. `GetChannel`
    # returns this value only together with `errorCode`.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class GetNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The name of the namespace.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    define_shape_methods
  end

  class GetNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the namespace.
    member namespace : ::Array(::String), "namespace", required: true

    # **Required.**
    # The date and time the namespace was created at.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the account that created the namespace.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The ID of the account that owns the namespcace.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # The unique identifier of the namespace.
    member namespace_id : ::String, "namespaceId"

    # The unique identifier of the table bucket containing this namespace.
    member table_bucket_id : ::String, "tableBucketId"

    define_shape_methods
  end

  class GetStorageLensConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the S3 Storage Lens configuration.
    member storage_lens_id : ::String, "storageLensId", ignore_serialize: true, required: true, http: {location: :label, wire: "storageLensId"}

    define_shape_methods
  end

  class GetStorageLensConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 Storage Lens configuration.
    member storage_lens_configuration : AWS::S3Tables::StorageLensConfiguration, "storageLensConfiguration", required: true

    define_shape_methods
  end

  class GetTableBucketEncryptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    define_shape_methods
  end

  class GetTableBucketEncryptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The encryption configuration for the table bucket.
    member encryption_configuration : AWS::S3Tables::EncryptionConfiguration, "encryptionConfiguration", required: true

    define_shape_methods
  end

  class GetTableBucketLoggingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    define_shape_methods
  end

  class GetTableBucketLoggingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The logging status of the table bucket. If logging is disabled,
    # `loggingEnabled` is absent.
    member table_bucket_logging_status : AWS::S3Tables::TableBucketLoggingStatus, "tableBucketLoggingStatus", required: true

    define_shape_methods
  end

  class GetTableBucketMaintenanceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket associated with the
    # maintenance configuration.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    define_shape_methods
  end

  class GetTableBucketMaintenanceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket associated with the
    # maintenance configuration.
    member table_bucket_arn : ::String, "tableBucketARN", required: true

    # **Required.**
    # Details about the maintenance configuration for the table bucket.
    member configuration : ::Hash((AWS::S3Tables::TableBucketMaintenanceType | ::String), AWS::S3Tables::TableBucketMaintenanceConfigurationValue), "configuration", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::S3Tables::TableBucketMaintenanceType, AWS::JSON::IdentityConverter(AWS::S3Tables::TableBucketMaintenanceConfigurationValue)), required: true

    define_shape_methods
  end

  class GetTableBucketMetricsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    define_shape_methods
  end

  class GetTableBucketMetricsConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", required: true

    # The unique identifier of the metrics configuration.
    member id : ::String, "id"

    define_shape_methods
  end

  class GetTableBucketPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    define_shape_methods
  end

  class GetTableBucketPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `JSON` that defines the policy.
    member resource_policy : ::String, "resourcePolicy", required: true

    define_shape_methods
  end

  class GetTableBucketReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :query, wire: "tableBucketARN"}

    define_shape_methods
  end

  class GetTableBucketReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A version token that represents the current state of the replication
    # configuration. Use this token when updating the configuration to
    # ensure consistency.
    member version_token : ::String, "versionToken", required: true

    # **Required.**
    # The replication configuration for the table bucket, including the IAM
    # role and replication rules.
    member configuration : AWS::S3Tables::TableBucketReplicationConfiguration, "configuration", required: true

    define_shape_methods
  end

  class GetTableBucketRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    define_shape_methods
  end

  class GetTableBucketResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the table bucket
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the account that owns the table bucket.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # **Required.**
    # The date and time the table bucket was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The unique identifier of the table bucket.
    member table_bucket_id : ::String, "tableBucketId"

    # The type of the table bucket.
    member type_ : (AWS::S3Tables::TableBucketType | ::String), "type", converter: AWS::S3Tables::Converters::TableBucketType

    define_shape_methods
  end

  class GetTableBucketStorageClassRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    define_shape_methods
  end

  class GetTableBucketStorageClassResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The storage class configuration for the table bucket.
    member storage_class_configuration : AWS::S3Tables::StorageClassConfiguration, "storageClassConfiguration", required: true

    define_shape_methods
  end

  class GetTableEncryptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket containing the
    # table.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The namespace associated with the table.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the table.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetTableEncryptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The encryption configuration for the table.
    member encryption_configuration : AWS::S3Tables::EncryptionConfiguration, "encryptionConfiguration", required: true

    define_shape_methods
  end

  class GetTableMaintenanceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The namespace associated with the table.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the table.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetTableMaintenanceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableARN", required: true

    # **Required.**
    # Details about the maintenance configuration for the table bucket.
    member configuration : ::Hash((AWS::S3Tables::TableMaintenanceType | ::String), AWS::S3Tables::TableMaintenanceConfigurationValue), "configuration", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::S3Tables::TableMaintenanceType, AWS::JSON::IdentityConverter(AWS::S3Tables::TableMaintenanceConfigurationValue)), required: true

    define_shape_methods
  end

  class GetTableMaintenanceJobStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The name of the namespace the table is associated with.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the table containing the maintenance job status you want
    # to check.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetTableMaintenanceJobStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableARN", required: true

    # **Required.**
    # The status of the maintenance job.
    member status : ::Hash((AWS::S3Tables::TableMaintenanceJobType | ::String), AWS::S3Tables::TableMaintenanceJobStatusValue), "status", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::S3Tables::TableMaintenanceJobType, AWS::JSON::IdentityConverter(AWS::S3Tables::TableMaintenanceJobStatusValue)), required: true

    define_shape_methods
  end

  class GetTableMetadataLocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The namespace of the table.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the table.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetTableMetadataLocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version token.
    member version_token : ::String, "versionToken", required: true

    # **Required.**
    # The warehouse location.
    member warehouse_location : ::String, "warehouseLocation", required: true

    # The metadata location.
    member metadata_location : ::String, "metadataLocation"

    define_shape_methods
  end

  class GetTableMigrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the migration to get. Specify either `migrationId` or
    # `tableARN`, not both.
    member migration_id : ::String, "migrationId", ignore_serialize: true, http: {location: :query, wire: "migrationId"}

    # The Amazon Resource Name (ARN) of the destination table. Gets the
    # table's most recent migration. Specify either `tableARN` or
    # `migrationId`, not both.
    member table_arn : ::String, "tableARN", ignore_serialize: true, http: {location: :query, wire: "tableARN"}

    define_shape_methods
  end

  class GetTableMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the migration.
    member migration_id : ::String, "migrationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket that contains the
    # destination table.
    member table_bucket_arn : ::String, "tableBucketARN", required: true

    # **Required.**
    # The namespace of the destination table.
    member namespace : ::String, "namespace", required: true

    # **Required.**
    # The name of the destination table.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the migration. Valid values:
    #
    # - `start` - A migration that `StartTableMigration` started.
    # - `sync` - A migration that `SyncTableMigration` started.
    member type_ : (AWS::S3Tables::MigrationType | ::String), "type", converter: AWS::S3Tables::Converters::MigrationType, required: true

    # **Required.**
    # The state of the migration. Valid values:
    #
    # - `new` - S3 Tables accepted the request.
    # - `planning` - The migration is checking the source table, its objects
    #   and the destination for compatibility, and writing the compatibility
    #   reports.
    # - `pendingReview` - Planning finished, and the migration waits for you
    #   to continue or cancel it with `UpdateTableMigration`.
    # - `queued` - The migration is waiting to start migrating data.
    # - `migrating` - The migration is running the plan from the `planning`
    #   state: it copies data and commits it to the destination table. A
    #   migration reaches this state only if `hasValidPlan` is `true`.
    # - `succeeded` - Every planned object migrated.
    # - `failed` - The migration failed. Check `failureReason` for the
    #   cause.
    # - `cancelling` - You cancelled the migration, and it is finishing the
    #   work in progress.
    # - `cancelled` - The migration is cancelled.
    #
    # A migration ends in the `succeeded`, `failed` or `cancelled` state.
    # You can cancel it until it ends.
    member state : (AWS::S3Tables::MigrationState | ::String), "state", converter: AWS::S3Tables::Converters::MigrationState, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that the migration
    # uses.
    member role_arn : ::String, "roleARN", required: true

    # **Required.**
    # A Boolean value that specifies whether the migration waits in the
    # `pendingReview` state, so that you can review the compatibility
    # reports before it migrates any data.
    member review_migration_plan : ::Bool, "reviewMigrationPlan", required: true

    # **Required.**
    # The date and time that the migration was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the migration's state last changed.
    member state_updated_at : ::Time, "stateUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The type of the migration's source.
    member source_type : (AWS::S3Tables::MigrationSourceType | ::String), "sourceType", converter: AWS::S3Tables::Converters::MigrationSourceType, required: true

    # **Required.**
    # The source table of the migration.
    member source : AWS::S3Tables::SourceConfiguration::Type, "source", converter: AWS::S3Tables::SourceConfiguration, required: true

    # **Required.**
    # The maintenance settings and migration policies for the destination
    # table.
    member data_migration : AWS::S3Tables::DataMigrationOverview, "dataMigration", required: true

    # **Required.**
    # The bucket and prefixes for the migration's reports, and the location
    # of each report once it is written.
    member migration_output : AWS::S3Tables::MigrationOutputOverview, "migrationOutput", required: true

    # The Amazon Resource Name (ARN) of the destination table, once the
    # migration creates it.
    member table_arn : ::String, "tableARN"

    # A Boolean value that specifies whether planning produced a plan that
    # the migration can run. If planning hasn't finished, this value isn't
    # returned.
    member has_valid_plan : ::Bool, "hasValidPlan"

    # The reason that the migration failed. The code names the cause, such
    # as a migration role that S3 Tables can't assume or an Amazon Web
    # Services Glue table that doesn't exist, or the report that lists the
    # findings. This value is returned only when the migration is in the
    # `failed` state.
    member failure_reason : AWS::S3Tables::MigrationFailureReason, "failureReason"

    # Statistics about the source and the partitions in the migration. This
    # value is returned after planning finishes.
    member planning_stats : AWS::S3Tables::PlanningStats, "planningStats"

    # The number of objects that migrated, failed or are pending. These
    # counts are set when planning finishes and updated when the migration
    # ends.
    member migration_stats : AWS::S3Tables::MigrationStats, "migrationStats"

    define_shape_methods
  end

  class GetTablePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket that contains the
    # table.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The namespace associated with the table.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the table.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetTablePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `JSON` that defines the policy.
    member resource_policy : ::String, "resourcePolicy", required: true

    define_shape_methods
  end

  class GetTableRecordExpirationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableArn", ignore_serialize: true, required: true, http: {location: :query, wire: "tableArn"}

    define_shape_methods
  end

  class GetTableRecordExpirationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The record expiration configuration for the table, including the
    # status and retention settings.
    member configuration : AWS::S3Tables::TableRecordExpirationConfigurationValue, "configuration", required: true

    define_shape_methods
  end

  class GetTableRecordExpirationJobStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableArn", ignore_serialize: true, required: true, http: {location: :query, wire: "tableArn"}

    define_shape_methods
  end

  class GetTableRecordExpirationJobStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the most recent expiration job.
    member status : (AWS::S3Tables::TableRecordExpirationJobStatus | ::String), "status", converter: AWS::S3Tables::Converters::TableRecordExpirationJobStatus, required: true

    # The timestamp when the expiration job was last executed.
    member last_run_timestamp : ::Time, "lastRunTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # If the job failed, this field contains an error message describing the
    # failure reason.
    member failure_message : ::String, "failureMessage"

    # Metrics about the most recent expiration job execution, including the
    # number of records and files deleted.
    member metrics : AWS::S3Tables::TableRecordExpirationJobMetrics, "metrics"

    define_shape_methods
  end

  class GetTableReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableArn", ignore_serialize: true, required: true, http: {location: :query, wire: "tableArn"}

    define_shape_methods
  end

  class GetTableReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A version token that represents the current state of the table's
    # replication configuration. Use this token when updating the
    # configuration to ensure consistency.
    member version_token : ::String, "versionToken", required: true

    # **Required.**
    # The replication configuration for the table, including the IAM role
    # and replication rules.
    member configuration : AWS::S3Tables::TableReplicationConfiguration, "configuration", required: true

    define_shape_methods
  end

  class GetTableReplicationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableArn", ignore_serialize: true, required: true, http: {location: :query, wire: "tableArn"}

    define_shape_methods
  end

  class GetTableReplicationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the source table being replicated.
    member source_table_arn : ::String, "sourceTableArn", required: true

    # **Required.**
    # An array of status information for each replication destination,
    # including the current state, last successful update, and any error
    # messages.
    member destinations : ::Array(AWS::S3Tables::ReplicationDestinationStatusModel), "destinations", required: true

    define_shape_methods
  end

  class GetTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the table bucket associated with the
    # table.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, http: {location: :query, wire: "tableBucketARN"}

    # The name of the namespace the table is associated with.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # The name of the table.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableArn", ignore_serialize: true, http: {location: :query, wire: "tableArn"}

    define_shape_methods
  end

  class GetTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the table.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the table.
    member type_ : (AWS::S3Tables::TableType | ::String), "type", converter: AWS::S3Tables::Converters::TableType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableARN", required: true

    # **Required.**
    # The namespace associated with the table.
    member namespace : ::Array(::String), "namespace", required: true

    # **Required.**
    # The version token of the table.
    member version_token : ::String, "versionToken", required: true

    # **Required.**
    # The warehouse location of the table.
    member warehouse_location : ::String, "warehouseLocation", required: true

    # **Required.**
    # The date and time the table bucket was created at.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the account that created the table.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The date and time the table was last modified on.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the account that last modified the table.
    member modified_by : ::String, "modifiedBy", required: true

    # **Required.**
    # The ID of the account that owns the table.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # **Required.**
    # The format of the table.
    member format : (AWS::S3Tables::OpenTableFormat | ::String), "format", converter: AWS::S3Tables::Converters::OpenTableFormat, required: true

    # The unique identifier of the namespace containing this table.
    member namespace_id : ::String, "namespaceId"

    # The metadata location of the table.
    member metadata_location : ::String, "metadataLocation"

    # The service that manages the table.
    member managed_by_service : ::String, "managedByService"

    # The unique identifier of the table bucket containing this table.
    member table_bucket_id : ::String, "tableBucketId"

    # If this table is managed by S3 Tables, contains additional information
    # such as replication details.
    member managed_table_information : AWS::S3Tables::ManagedTableInformation, "managedTableInformation"

    define_shape_methods
  end

  class GetTableStorageClassRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket that contains the
    # table.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The namespace associated with the table.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the table.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetTableStorageClassResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The storage class configuration for the table.
    member storage_class_configuration : AWS::S3Tables::StorageClassConfiguration, "storageClassConfiguration", required: true

    define_shape_methods
  end

  # An Amazon Web Services Glue Data Catalog table to migrate. The table
  # must be an external Apache Hive table whose data is stored as Parquet in
  # a general purpose bucket in the same account and Region as the table
  # bucket. Views, transactional (ACID) tables, tables in an open table
  # format such as Apache Iceberg, and tables registered with Amazon Web
  # Services Lake Formation can't be migrated. If the table can't be
  # migrated, the migration fails, and the table compatibility report lists
  # the reason.
  class GlueTableSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Data Catalog that contains the table. It must be your
    # account ID.
    member catalog_id : ::String, "catalogId", required: true

    # **Required.**
    # The name of the database that contains the table.
    member database_name : ::String, "databaseName", required: true

    # **Required.**
    # The name of the table.
    member table_name : ::String, "tableName", required: true

    define_shape_methods
  end

  # Contains details about the compaction settings for an Iceberg table.
  class IcebergCompactionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target file size for the table in MB.
    member target_file_size_mb : ::Int32, "targetFileSizeMB"

    # The compaction strategy to use for the table. This determines how
    # files are selected and combined during compaction operations.
    member strategy : (AWS::S3Tables::IcebergCompactionStrategy | ::String), "strategy", converter: AWS::S3Tables::Converters::IcebergCompactionStrategy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::IcebergCompactionStrategy, IcebergCompactionStrategy,
    {Auto, "auto", ""},
    {Binpack, "binpack", ""},
    {Sort, "sort", ""},
    {Zorder, "z-order", ""},
  )

  # Contains details about the metadata for an Iceberg table.
  class IcebergMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The schema for an Iceberg table. Use this property to define table
    # schemas with primitive types only. For schemas that include nested or
    # complex types such as `struct`, `list`, or `map`, use `schemaV2`
    # instead.
    member schema : AWS::S3Tables::IcebergSchema, "schema"

    # The schema for an Iceberg table. Use this property to define table
    # schemas that include nested or complex data types such as `struct`,
    # `list`, or `map`, in addition to primitive types. For schemas with
    # only primitive types, you can use either `schema` or `schemaV2`.
    member schema_v2 : AWS::S3Tables::IcebergSchemaV2, "schemaV2"

    # The partition specification for the Iceberg table. Partitioning
    # organizes data into separate files based on the values of one or more
    # fields, which can improve query performance by reducing the amount of
    # data scanned. Each partition field applies a transform (such as
    # identity, year, month, or bucket) to a single field.
    member partition_spec : AWS::S3Tables::IcebergPartitionSpec, "partitionSpec"

    # The sort order for the Iceberg table. Sort order defines how data is
    # sorted within data files, which can improve query performance by
    # enabling more efficient data skipping and filtering.
    member write_order : AWS::S3Tables::IcebergSortOrder, "writeOrder"

    # A map of custom configuration properties for the Iceberg table.
    member properties : ::Hash(::String, ::String), "properties"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::IcebergNullOrder, IcebergNullOrder,
    {NullsFirst, "nulls-first", ""},
    {NullsLast, "nulls-last", ""},
  )

  # Defines a single partition field in an Iceberg partition specification.
  class IcebergPartitionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the source schema field to partition by. This must reference
    # a valid field ID from the table schema.
    member source_id : ::Int32, "source-id", required: true

    # **Required.**
    # The partition transform to apply to the source field. Supported
    # transforms include `identity`, `year`, `month`, `day`, `hour`,
    # `bucket`, and `truncate`. For more information, see the [Apache
    # Iceberg partition transforms
    # documentation](https://iceberg.apache.org/spec/#partition-transforms).
    member transform : ::String, "transform", required: true

    # **Required.**
    # The name for this partition field. This name is used in the
    # partitioned file paths.
    member name : ::String, "name", required: true

    # An optional unique identifier for this partition field. If not
    # specified, S3 Tables automatically assigns a field ID.
    member field_id : ::Int32, "field-id"

    define_shape_methods
  end

  # Defines how data in an Iceberg table is partitioned. Partitioning helps
  # optimize query performance by organizing data into separate files based
  # on field values. Each partition field specifies a transform to apply to
  # a source field.
  class IcebergPartitionSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of partition fields that define how the table data is
    # partitioned. Each field specifies a source field and a transform to
    # apply. This field is required if `partitionSpec` is provided.
    member fields : ::Array(AWS::S3Tables::IcebergPartitionField), "fields", required: true

    # The unique identifier for this partition specification. If not
    # specified, defaults to `0`.
    member spec_id : ::Int32, "spec-id"

    define_shape_methods
  end

  # Contains details about the schema for an Iceberg table.
  class IcebergSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The schema fields for the table
    member fields : ::Array(AWS::S3Tables::SchemaField), "fields", required: true

    define_shape_methods
  end

  # Contains details about the schema for an Iceberg table. This schema
  # format supports nested and complex data types such as `struct`, `list`,
  # and `map`, in addition to primitive types.
  class IcebergSchemaV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the top-level schema, which is always a `struct` type as
    # defined in the [Apache Iceberg
    # specification](https://iceberg.apache.org/spec/#schemas-and-data-types).
    # This value must be `struct`.
    member type_ : (AWS::S3Tables::SchemaV2FieldType | ::String), "type", converter: AWS::S3Tables::Converters::SchemaV2FieldType, required: true

    # **Required.**
    # The schema fields for the table. Each field defines a column in the
    # table, including its name, type, and whether it is required.
    member fields : ::Array(AWS::S3Tables::SchemaV2Field), "fields", required: true

    # An optional ID for the schema. Apache Iceberg uses schema IDs to track
    # schema evolution.
    member schema_id : ::Int32, "schema-id"

    # The IDs of the fields that uniquely identify each row in the table.
    member identifier_field_ids : ::Array(::Int32), "identifier-field-ids"

    define_shape_methods
  end

  # Contains details about the snapshot management settings for an Iceberg
  # table. The oldest snapshot expires when its age exceeds the
  # `maxSnapshotAgeHours` and the total number of snapshots exceeds the
  # value for the minimum number of snapshots to keep `minSnapshotsToKeep`.
  class IcebergSnapshotManagementSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The minimum number of snapshots to keep.
    member min_snapshots_to_keep : ::Int32, "minSnapshotsToKeep"

    # The maximum age of a snapshot before it can be expired.
    member max_snapshot_age_hours : ::Int32, "maxSnapshotAgeHours"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::IcebergSortDirection, IcebergSortDirection,
    {Asc, "asc", ""},
    {Desc, "desc", ""},
  )

  # Defines a single sort field in an Iceberg sort order specification.
  class IcebergSortField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the source schema field to sort by. This must reference a
    # valid field ID from the table schema.
    member source_id : ::Int32, "source-id", required: true

    # **Required.**
    # The transform to apply to the source field before sorting. Use
    # `identity` to sort by the field value directly, or specify other
    # transforms as needed.
    member transform : ::String, "transform", required: true

    # **Required.**
    # The sort direction. Valid values are `asc` for ascending order or
    # `desc` for descending order.
    member direction : (AWS::S3Tables::IcebergSortDirection | ::String), "direction", converter: AWS::S3Tables::Converters::IcebergSortDirection, required: true

    # **Required.**
    # Specifies how null values are ordered. Valid values are `nulls-first`
    # to place nulls before non-null values, or `nulls-last` to place nulls
    # after non-null values.
    member null_order : (AWS::S3Tables::IcebergNullOrder | ::String), "null-order", converter: AWS::S3Tables::Converters::IcebergNullOrder, required: true

    define_shape_methods
  end

  # Defines the sort order for data within an Iceberg table. Sorting data
  # can improve query performance by enabling more efficient data skipping.
  class IcebergSortOrder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the sort order. Use `1` for a new sort order. Apache Iceberg
    # uses the ID to track changes to a table's sort order.
    member order_id : ::Int32, "order-id", required: true

    # **Required.**
    # The sort fields that define how data is sorted within files. Each
    # field specifies a source field, sort direction, and null ordering. A
    # sort order for a migration can have at most five fields.
    member fields : ::Array(AWS::S3Tables::IcebergSortField), "fields", required: true

    define_shape_methods
  end

  # Contains details about the unreferenced file removal settings for an
  # Iceberg table bucket.
  class IcebergUnreferencedFileRemovalSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of days an object has to be unreferenced before it is
    # marked as non-current.
    member unreferenced_days : ::Int32, "unreferencedDays"

    # The number of days an object has to be non-current before it is
    # deleted.
    member non_current_days : ::Int32, "nonCurrentDays"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::IncompatibleValuesPolicy, IncompatibleValuesPolicy,
    {Fail, "fail", ""},
    {SetNull, "setNull", ""},
  )

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed due to an internal server error.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::JobStatus, JobStatus,
    {NotYetRun, "Not_Yet_Run", ""},
    {Successful, "Successful", ""},
    {Failed, "Failed", ""},
    {Disabled, "Disabled", ""},
  )

  # Contains information about the most recent successful replication update
  # to a destination.
  class LastSuccessfulReplicatedUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 location of the metadata that was successfully replicated.
    member metadata_location : ::String, "metadataLocation", required: true

    # **Required.**
    # The timestamp when the replication update completed successfully.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class ListNamespacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # The prefix of the namespaces.
    member prefix : ::String, "prefix", ignore_serialize: true, http: {location: :query, wire: "prefix"}

    # `ContinuationToken` indicates to Amazon S3 that the list is being
    # continued on this bucket with a token. `ContinuationToken` is
    # obfuscated and is not a real key. You can use this `ContinuationToken`
    # for pagination of the list results.
    member continuation_token : ::String, "continuationToken", ignore_serialize: true, http: {location: :query, wire: "continuationToken"}

    # The maximum number of namespaces to return in the list.
    member max_namespaces : ::Int32, "maxNamespaces", ignore_serialize: true, http: {location: :query, wire: "maxNamespaces"}

    define_shape_methods
  end

  class ListNamespacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of namespaces.
    member namespaces : ::Array(AWS::S3Tables::NamespaceSummary), "namespaces", required: true

    # The `ContinuationToken` for pagination of the list results.
    member continuation_token : ::String, "continuationToken"

    define_shape_methods
  end

  class ListStorageLensConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The `nextToken` from a previous response, to get the next page of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListStorageLensConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 Storage Lens configurations.
    member storage_lens_configurations : ::Array(AWS::S3Tables::StorageLensConfigurationSummary), "storageLensConfigurations", required: true

    # A token to pass as `nextToken` to get the next page of results. If
    # there are no more results, this value isn't returned.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTableBucketsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The prefix of the table buckets.
    member prefix : ::String, "prefix", ignore_serialize: true, http: {location: :query, wire: "prefix"}

    # `ContinuationToken` indicates to Amazon S3 that the list is being
    # continued on this bucket with a token. `ContinuationToken` is
    # obfuscated and is not a real key. You can use this `ContinuationToken`
    # for pagination of the list results.
    member continuation_token : ::String, "continuationToken", ignore_serialize: true, http: {location: :query, wire: "continuationToken"}

    # The maximum number of table buckets to return in the list.
    member max_buckets : ::Int32, "maxBuckets", ignore_serialize: true, http: {location: :query, wire: "maxBuckets"}

    # The type of table buckets to filter by in the list.
    member type_ : (AWS::S3Tables::TableBucketType | ::String), "type", converter: AWS::S3Tables::Converters::TableBucketType, ignore_serialize: true, http: {location: :query, wire: "type"}

    define_shape_methods
  end

  class ListTableBucketsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of table buckets.
    member table_buckets : ::Array(AWS::S3Tables::TableBucketSummary), "tableBuckets", required: true

    # You can use this `ContinuationToken` for pagination of the list
    # results.
    member continuation_token : ::String, "continuationToken"

    define_shape_methods
  end

  class ListTableMigrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the table bucket to list migrations
    # for.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, http: {location: :query, wire: "tableBucketARN"}

    # The namespace to list migrations for. Requires `tableBucketARN`.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # The name of the table to list migrations for. Requires
    # `tableBucketARN` and `namespace`.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # The Amazon Resource Name (ARN) of the table to list migrations for.
    # The list includes the migrations into this table. To also list
    # migrations into an earlier table of the same name, specify
    # `tableBucketARN`, `namespace` and `name` instead. Specify either
    # `tableARN` or `tableBucketARN`, not both.
    member table_arn : ::String, "tableARN", ignore_serialize: true, http: {location: :query, wire: "tableARN"}

    # The state to filter the list by. For the valid values, see the `state`
    # member of `GetTableMigration`.
    member state : (AWS::S3Tables::MigrationState | ::String), "state", converter: AWS::S3Tables::Converters::MigrationState, ignore_serialize: true, http: {location: :query, wire: "state"}

    # The `hasValidPlan` value to filter the list by. Whichever value you
    # specify, `ListTableMigrations` lists a migration only after planning
    # records a result.
    member has_valid_plan : ::Bool, "hasValidPlan", ignore_serialize: true, http: {location: :query, wire: "hasValidPlan"}

    # The maximum number of migrations to return, from 1 to 1,000. If you
    # don't specify a value, the default is 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The `nextToken` from a previous response, to get the next page of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTableMigrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migrations, newest first.
    member migrations : ::Array(AWS::S3Tables::MigrationSummary), "migrations", required: true

    # A token to pass as `nextToken` to get the next page of results. If
    # there are no more results, this value isn't returned.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # The namespace of the tables.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # The prefix of the tables.
    member prefix : ::String, "prefix", ignore_serialize: true, http: {location: :query, wire: "prefix"}

    # `ContinuationToken` indicates to Amazon S3 that the list is being
    # continued on this bucket with a token. `ContinuationToken` is
    # obfuscated and is not a real key. You can use this `ContinuationToken`
    # for pagination of the list results.
    member continuation_token : ::String, "continuationToken", ignore_serialize: true, http: {location: :query, wire: "continuationToken"}

    # The maximum number of tables to return.
    member max_tables : ::Int32, "maxTables", ignore_serialize: true, http: {location: :query, wire: "maxTables"}

    define_shape_methods
  end

  class ListTablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of tables.
    member tables : ::Array(AWS::S3Tables::TableSummary), "tables", required: true

    # You can use this `ContinuationToken` for pagination of the list
    # results.
    member continuation_token : ::String, "continuationToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 Tables resource that
    # you want to list tags for. The tagged resource can be a table bucket,
    # a table, or an S3 Storage Lens for Tables configuration. For a list of
    # all S3 resources that support tagging, see [Managing tags for Amazon
    # S3
    # resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user-defined tags that are applied to the resource. For more
    # information, see [Tagging for cost allocation or attribute-based
    # access control
    # (ABAC)](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Describes where logs are stored and the prefix that Amazon S3 assigns to
  # all log object keys for a table bucket.
  class LoggingEnabled
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the general purpose bucket that logs are delivered to. The
    # bucket must be in the same Amazon Web Services Region and owned by the
    # same Amazon Web Services account as the table bucket. The bucket can't
    # use SSE-KMS or DSSE-KMS default encryption, can't have S3 Object Lock
    # enabled, and can't have Requester Pays enabled. You can deliver logs
    # from multiple table buckets to the same target bucket. In this case,
    # choose a different `targetPrefix` for each table bucket so that you
    # can tell their log objects apart.
    member target_bucket : ::String, "targetBucket", required: true

    # **Required.**
    # The prefix for the keys of the log objects that are delivered to the
    # target bucket.
    member target_prefix : ::String, "targetPrefix", required: true

    # **Required.**
    # The key format of the log objects. Log object keys are always
    # partitioned by date.
    member target_object_key_format : AWS::S3Tables::TargetObjectKeyFormat, "targetObjectKeyFormat", required: true

    define_shape_methods
  end

  # The maintenance settings for the destination table. The migration
  # applies them when it creates the table: snapshot management starts then,
  # and compaction starts after you complete the migration. If you don't
  # specify a setting, the migration uses its default: a target file size of
  # 512 MB, the binpack compaction strategy, at least 3 snapshots, and a
  # maximum snapshot age of 120 hours. Unreferenced file removal follows the
  # table bucket's configuration after you complete the migration.
  class MaintenanceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The compaction settings.
    member iceberg_compaction : AWS::S3Tables::MigrationCompactionSettings, "icebergCompaction"

    # The snapshot management settings.
    member iceberg_snapshot_management : AWS::S3Tables::MigrationSnapshotManagementSettings, "icebergSnapshotManagement"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::MaintenanceStatus, MaintenanceStatus,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  # Contains information about tables that are managed by S3 Tables,
  # including replication information for replica tables.
  class ManagedTableInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If this table is a replica, contains information about the source
    # table from which it is replicated.
    member replication_information : AWS::S3Tables::ReplicationInformation, "replicationInformation"

    define_shape_methods
  end

  struct MethodNotAllowedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation is not allowed on this resource. This may occur
  # when attempting to modify a resource that is managed by a service or has
  # restrictions that prevent the operation.
  class MethodNotAllowedException < ServiceError
    json_error MethodNotAllowedExceptionPayload, message: message, message_key: "message"
  end

  # The compaction settings that a migration applies to the destination
  # table.
  class MigrationCompactionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target size, from 64 to 512 MB, of the data files that the
    # migration writes, and of the files that compaction writes after you
    # complete the migration. The default is 512.
    member target_file_size_mb : ::Int32, "targetFileSizeMB", default: 512

    # The compaction strategy. The only valid value is `binpack`, which is
    # the default. The request fails if you specify `auto`, `sort`, or
    # `z-order`.
    member strategy : (AWS::S3Tables::IcebergCompactionStrategy | ::String), "strategy", default: AWS::S3Tables::IcebergCompactionStrategy::Binpack, converter: AWS::S3Tables::Converters::IcebergCompactionStrategy

    define_shape_methods
  end

  # The reason a migration failed. Each code names the cause, or the report
  # that lists the findings.
  ::AWS::Core.define_aws_enum(::AWS::S3Tables::MigrationFailureCode, MigrationFailureCode,
    {RolePermissions, "rolePermissions", ""},
    {SourcePermissions, "sourcePermissions", ""},
    {DestinationPermissions, "destinationPermissions", ""},
    {ResourceNotFound, "resourceNotFound", ""},
    {SourceNotSupported, "sourceNotSupported", ""},
    {ObjectMigrationReport, "objectMigrationReport", ""},
    {ObjectCompatibilityReport, "objectCompatibilityReport", ""},
    {TableCompatibilityReport, "tableCompatibilityReport", ""},
    {InternalError, "internalError", ""},
    {ReportBucketNotSupported, "reportBucketNotSupported", ""},
  )

  # The reason that a migration failed: a code and, when there is one, the
  # resource or reason it applies to. This value is returned only when the
  # migration is in the `failed` state.
  class MigrationFailureReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The failure code. It names the cause or the report that lists the
    # findings. Valid values:
    #
    # - `rolePermissions` - S3 Tables couldn't assume the migration role, or
    #   the role doesn't have a permission that the migration needs.
    #   `detail` is the role ARN.
    # - `sourcePermissions` - The migration role couldn't read the Amazon
    #   Web Services Glue table or the source objects. `detail` names the
    #   table (`database.table`) or the source bucket.
    # - `destinationPermissions` - The migration role couldn't write to the
    #   table bucket, the destination table or the report bucket. `detail`
    #   names the destination table or the bucket.
    # - `resourceNotFound` - A resource that you specified doesn't exist,
    #   such as the Amazon Web Services Glue table, the source bucket, or
    #   the report bucket. `detail` names it.
    # - `sourceNotSupported` - The source table can't be migrated, for
    #   example because it is empty, has too many objects, or has columns or
    #   partitions that can't be migrated. The table compatibility report
    #   lists the findings.
    # - `tableCompatibilityReport` - The migration couldn't create the
    #   destination table, for example because a table with that name was
    #   created while the migration ran, or the KMS key can't be used. For a
    #   sync, the destination table changed after the previous migration.
    #   The table compatibility report lists the finding.
    # - `objectCompatibilityReport` - Some source objects can't be migrated,
    #   for example because they are archived, or because they were
    #   overwritten after an earlier migration migrated them. The object
    #   compatibility report lists them.
    # - `objectMigrationReport` - Some source objects failed to migrate. The
    #   object migration report lists them and the cause for each.
    # - `reportBucketNotSupported` - The report bucket can't receive the
    #   migration's reports, for example because it is in a different Region
    #   than the table bucket.
    # - `internalError` - S3 Tables encountered an internal error. Retry the
    #   migration, and contact Amazon Web Services Support if the error
    #   persists. A migration that waits in the `pendingReview` state for
    #   more than 30 days also fails with this code.
    member code : (AWS::S3Tables::MigrationFailureCode | ::String), "code", converter: AWS::S3Tables::Converters::MigrationFailureCode, required: true

    # The resource that the failure applies to, such as the role ARN, the
    # Amazon Web Services Glue table (`database.table`) or a bucket. For
    # `sourceNotSupported`, the reason that the source isn't supported, such
    # as `EMPTY_TABLE`. This value isn't returned for the report codes or
    # for `internalError`.
    member detail : ::String, "detail"

    define_shape_methods
  end

  # The bucket and prefixes that a migration writes its reports to. Every
  # report goes to one bucket, each under its own prefix.
  class MigrationOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the general purpose bucket that the
    # migration writes every report to, for example
    # `arn:aws:s3:::amzn-s3-demo-bucket`. Specify the ARN, not the bucket
    # name.
    member bucket : ::String, "bucket", required: true

    # The key prefix for each report.
    member prefixes : AWS::S3Tables::MigrationReportPrefixes, "prefixes"

    define_shape_methods
  end

  # Where a migration writes its reports, and the location of each report
  # once it is written.
  class MigrationOutputOverview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the general purpose bucket that the
    # migration writes every report to.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The table compatibility report: the sample object that the schema is
    # inferred from, the table-level findings, and one row for each
    # destination column with its type change and how the migration policies
    # apply to it. The migration writes it when planning finishes, before
    # any data migrates. If planning fails, the report might not be written.
    member table_compatibility_report : AWS::S3Tables::ReportOverview, "tableCompatibilityReport", required: true

    # **Required.**
    # The object compatibility report: one row for each source object under
    # the source table's location, with whether the migration includes the
    # object and its most severe finding. The migration writes it when
    # planning finishes. If planning fails, the report might not be written.
    member object_compatibility_report : AWS::S3Tables::ReportOverview, "objectCompatibilityReport", required: true

    # **Required.**
    # The object migration report: one row for each source object that the
    # migration tried to migrate, with whether it migrated, how it was
    # transformed, and why it failed. The migration writes it once, when the
    # migration ends. It isn't written if planning fails or if a sync has
    # nothing to migrate.
    member object_migration_report : AWS::S3Tables::ReportOverview, "objectMigrationReport", required: true

    define_shape_methods
  end

  # The policies for source data that doesn't fit the destination schema.
  class MigrationPolicies
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The migration policy for a source field that has no matching column in
    # the destination schema. Valid values:
    #
    # - `fail` - Fails the migration. Source objects under the table
    #   location that no Amazon Web Services Glue partition references,
    #   including objects in a subdirectory of an unpartitioned table, also
    #   fail the migration. This is the default.
    # - `drop` - Leaves source columns that the destination schema doesn't
    #   have out of the destination table, and doesn't migrate source
    #   objects outside the Amazon Web Services Glue table's partition
    #   locations.
    #
    # A destination schema that leaves out a partition column or a field of
    # a struct column fails the migration under either value.
    member unmatched_source_fields_policy : (AWS::S3Tables::UnmatchedSourceFieldsPolicy | ::String), "unmatchedSourceFieldsPolicy", default: AWS::S3Tables::UnmatchedSourceFieldsPolicy::Fail, converter: AWS::S3Tables::Converters::UnmatchedSourceFieldsPolicy

    # The migration policy for a source value that the destination column's
    # type can't hold. Valid values:
    #
    # - `fail` - Fails the migration. This is the default.
    # - `setNull` - Writes null for a value that the destination column's
    #   type can't hold. If a column's or nested field's type in a source
    #   object is incompatible with the destination type, that column or
    #   field is null for that whole object.
    #
    # A value that would be written as null in a required column, or a type
    # that migration doesn't support, fails the migration under either
    # value.
    member incompatible_values_policy : (AWS::S3Tables::IncompatibleValuesPolicy | ::String), "incompatibleValuesPolicy", default: AWS::S3Tables::IncompatibleValuesPolicy::Fail, converter: AWS::S3Tables::Converters::IncompatibleValuesPolicy

    define_shape_methods
  end

  # The key prefix for each report. If you don't specify a prefix for a
  # report, its keys start at the root of the bucket.
  class MigrationReportPrefixes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key prefix for the table compatibility report, up to 512 bytes. If
    # not specified, the report's keys start at the root of the bucket.
    member table_compatibility_report : ::String, "tableCompatibilityReport"

    # The key prefix for the object compatibility report, up to 512 bytes.
    # If not specified, the report's keys start at the root of the bucket.
    member object_compatibility_report : ::String, "objectCompatibilityReport"

    # The key prefix for the object migration report, up to 512 bytes. If
    # not specified, the report's keys start at the root of the bucket.
    member object_migration_report : ::String, "objectMigrationReport"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::MigrationRequestedState, MigrationRequestedState,
    {Queued, "queued", ""},
    {Cancelled, "cancelled", ""},
  )

  # The snapshot management settings that a migration applies to the
  # destination table.
  class MigrationSnapshotManagementSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The minimum number of snapshots to keep. The value must be 3 or more.
    # The default is 3.
    member min_snapshots_to_keep : ::Int32, "minSnapshotsToKeep", default: 3

    # The maximum age, in hours, of a snapshot before it can be expired. The
    # default is 120.
    member max_snapshot_age_hours : ::Int32, "maxSnapshotAgeHours", default: 120

    define_shape_methods
  end

  # The type of source that a migration reads from. It names the member that
  # is set in `SourceConfiguration`.
  ::AWS::Core.define_aws_enum(::AWS::S3Tables::MigrationSourceType, MigrationSourceType,
    {GlueTable, "glueTable", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::MigrationState, MigrationState,
    {New, "new", ""},
    {Planning, "planning", ""},
    {PendingReview, "pendingReview", ""},
    {Queued, "queued", ""},
    {Migrating, "migrating", ""},
    {Succeeded, "succeeded", ""},
    {Failed, "failed", ""},
    {Cancelling, "cancelling", ""},
    {Cancelled, "cancelled", ""},
  )

  # The number of source objects that migrated, failed or are pending. For a
  # sync, the counts can include objects that earlier migrations migrated.
  # The counts are set when planning finishes and updated when the migration
  # ends.
  class MigrationStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of source objects whose data the migration wrote to the
    # destination table. Migrated data can be queried after the migration
    # commits it. If the migration fails or is cancelled, some migrated
    # objects might not be committed.
    member objects_migrated : ::Int64, "objectsMigrated"

    # The number of source objects that didn't migrate, because they failed
    # or because another object, such as an object in the same partition,
    # failed. The object migration report lists the cause for each object.
    member objects_failed_migration : ::Int64, "objectsFailedMigration"

    # The number of source objects that haven't migrated or failed yet. When
    # a migration fails or is cancelled, these are the objects that it
    # didn't migrate.
    member objects_pending_migration : ::Int64, "objectsPendingMigration"

    define_shape_methods
  end

  # A summary of a migration.
  class MigrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the migration.
    member migration_id : ::String, "migrationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket that contains the
    # destination table.
    member table_bucket_arn : ::String, "tableBucketARN", required: true

    # **Required.**
    # The namespace of the destination table.
    member namespace : ::String, "namespace", required: true

    # **Required.**
    # The name of the destination table.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the migration. Valid values:
    #
    # - `start` - A migration that `StartTableMigration` started.
    # - `sync` - A migration that `SyncTableMigration` started.
    member type_ : (AWS::S3Tables::MigrationType | ::String), "type", converter: AWS::S3Tables::Converters::MigrationType, required: true

    # **Required.**
    # The state of the migration. Valid values:
    #
    # - `new` - S3 Tables accepted the request.
    # - `planning` - The migration is checking the source table, its objects
    #   and the destination for compatibility, and writing the compatibility
    #   reports.
    # - `pendingReview` - Planning finished, and the migration waits for you
    #   to continue or cancel it with `UpdateTableMigration`.
    # - `queued` - The migration is waiting to start migrating data.
    # - `migrating` - The migration is running the plan from the `planning`
    #   state: it copies data and commits it to the destination table. A
    #   migration reaches this state only if `hasValidPlan` is `true`.
    # - `succeeded` - Every planned object migrated.
    # - `failed` - The migration failed. Check `failureReason` for the
    #   cause.
    # - `cancelling` - You cancelled the migration, and it is finishing the
    #   work in progress.
    # - `cancelled` - The migration is cancelled.
    member state : (AWS::S3Tables::MigrationState | ::String), "state", converter: AWS::S3Tables::Converters::MigrationState, required: true

    # **Required.**
    # The date and time that the migration was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the migration's state last changed.
    member state_updated_at : ::Time, "stateUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The Amazon Resource Name (ARN) of the destination table, once the
    # migration creates it.
    member table_arn : ::String, "tableARN"

    # A Boolean value that specifies whether planning produced a plan that
    # the migration can run. If planning hasn't finished, this value isn't
    # returned.
    member has_valid_plan : ::Bool, "hasValidPlan"

    define_shape_methods
  end

  # The properties of the data files that a migration writes. The migration
  # also sets the compression codec and dictionary encoding as the
  # destination table's write properties, so they remain the table's
  # defaults after you complete the migration.
  class MigrationTableProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The file format of the data files. The only supported format is
    # `parquet`, the default.
    member write_format : (AWS::S3Tables::DataFileFormat | ::String), "writeFormat", default: AWS::S3Tables::DataFileFormat::Parquet, converter: AWS::S3Tables::Converters::DataFileFormat

    # The Iceberg format version of the destination table. Valid values are
    # `2` and `3`. The default is `2`.
    member iceberg_format_version : ::Int32, "icebergFormatVersion", default: 2

    # The compression codec of the data files. The default is `zstd`.
    member compression_codec : (AWS::S3Tables::CompressionCodec | ::String), "compressionCodec", default: AWS::S3Tables::CompressionCodec::Zstd, converter: AWS::S3Tables::Converters::CompressionCodec

    # Specifies whether the data files use dictionary encoding. The default
    # is `true`.
    member dictionary_encoding : ::Bool, "dictionaryEncoding", default: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::MigrationType, MigrationType,
    {Start, "start", ""},
    {Sync, "sync", ""},
  )

  # Contains details about a namespace.
  class NamespaceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the namespace.
    member namespace : ::Array(::String), "namespace", required: true

    # **Required.**
    # The date and time the namespace was created at.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the account that created the namespace.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The ID of the account that owns the namespace.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # The system-assigned unique identifier for the namespace.
    member namespace_id : ::String, "namespaceId"

    # The system-assigned unique identifier for the table bucket that
    # contains this namespace.
    member table_bucket_id : ::String, "tableBucketId"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was rejected because the specified resource could not be
  # found.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::OpenTableFormat, OpenTableFormat,
    {Iceberg, "ICEBERG", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::PartitionDateSource, PartitionDateSource,
    {EventTime, "EventTime", ""},
    {DeliveryTime, "DeliveryTime", ""},
  )

  # Amazon S3 keys for log objects are partitioned in the following format:
  # `[targetPrefix][SourceAccountId]/[SourceRegion]/[SourceTableBucket]/[YYYY]/[MM]/[DD]/[YYYY]-[MM]-[DD]-[hh]-[mm]-[ss]-[UniqueString]`
  class PartitionedPrefix
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The date to use for the log object key partitions. Valid values are
    # `EventTime`, the time that the requests in the log were made, and
    # `DeliveryTime`, the time that the log was delivered.
    member partition_date_source : (AWS::S3Tables::PartitionDateSource | ::String), "partitionDateSource", converter: AWS::S3Tables::Converters::PartitionDateSource, required: true

    define_shape_methods
  end

  # Specifies the format of the rows in a `PutRows` payload. The following
  # values are possible:
  #
  # - `JSON` – Newline-delimited JSON: each row is one JSON object on its
  #   own line.
  # - `AVRO` – Apache Avro data in the Object Container File (OCF) format.
  #   Other Avro encodings, such as single-object encoding or Avro data
  #   without the container, aren't accepted. Each field of the writer
  #   schema must match a column of the table.
  ::AWS::Core.define_aws_enum(::AWS::S3Tables::PayloadFormat, PayloadFormat,
    {Json, "JSON", ""},
    {Avro, "AVRO", ""},
  )

  # Statistics about the source and the partitions in a migration.
  class PlanningStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of source objects that the migration found under the source
    # table's location, whether or not it migrates them. The object
    # compatibility report has one row for each.
    member objects_scanned : ::Int64, "objectsScanned"

    # The number of source objects in the migration. For a start, these are
    # the source objects in the Amazon Web Services Glue table's partitions,
    # or under the table's location if the table isn't partitioned. For a
    # sync, these are all the source objects of the table after the sync,
    # including objects that earlier migrations migrated.
    member objects_planned : ::Int64, "objectsPlanned"

    # The number of partitions in the destination table after this
    # migration, or 0 if the source table isn't partitioned. This value is
    # returned when planning produces a valid plan.
    member partition_count : ::Int64, "partitionCount"

    define_shape_methods
  end

  class PutRowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table to write rows to.
    member table_arn : ::String, "tableARN", ignore_serialize: true, required: true, nonblank: true, http: {location: :query, wire: "tableArn"}

    # The identifier of the channel to write rows to. If you don't specify a
    # channel, the operation uses `default`. Only `default` is supported.
    member channel_id : ::String, "channelId", ignore_serialize: true, http: {location: :query, wire: "channelId"}

    # **Required.**
    # The rows to write, encoded in the format that you specify in
    # `payloadFormat`. The maximum payload size is 50 MiB (52,428,800
    # bytes), and the maximum number of rows is 100,000.
    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    # **Required.**
    # Specifies the format of the rows in `payload`. The following values
    # are valid:
    #
    # - `JSON` – Newline-delimited JSON: each row is one JSON object on
    #   its own line.
    # - `AVRO` – Apache Avro data in the Object Container File (OCF)
    #   format. Other Avro encodings, such as single-object encoding or Avro
    #   data without the container, aren't accepted. Each field of the
    #   writer schema must match a column of the table.
    member payload_format : (AWS::S3Tables::PayloadFormat | ::String), "payloadFormat", converter: AWS::S3Tables::Converters::PayloadFormat, ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-payload-format"}

    # (Optional) The algorithm to use to calculate the checksum of the
    # payload. Each `PutRows` request must include a payload checksum. If
    # you use an AWS SDK, the SDK calculates the checksum for you. If the
    # checksum doesn't match the payload, the request fails with a
    # `BadRequestException` error.
    member checksum_algorithm : (AWS::S3Tables::ChecksumAlgorithm | ::String), "checksumAlgorithm", converter: AWS::S3Tables::Converters::ChecksumAlgorithm, ignore_serialize: true, http: {location: :header, wire: "x-amz-sdk-checksum-algorithm"}

    define_shape_methods

    def context_params : ::AWS::S3Tables::Client::EndpointParams
      ::AWS::S3Tables::Client::EndpointParams.new(
        table_resource_arn: @table_arn,
      )
    end
  end

  class PutRowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of rows that the channel accepted.
    member accepted_rows : ::Int64, "acceptedRows", required: true

    define_shape_methods
  end

  class PutStorageLensConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the S3 Storage Lens configuration. It must match the `id` in
    # `storageLensConfiguration`.
    member storage_lens_id : ::String, "storageLensId", ignore_serialize: true, required: true, http: {location: :label, wire: "storageLensId"}

    # **Required.**
    # The S3 Storage Lens configuration.
    member storage_lens_configuration : AWS::S3Tables::StorageLensConfiguration, "storageLensConfiguration", required: true

    # A map of user-defined tags that you would like to apply to the S3
    # Storage Lens configuration. A tag is a key-value pair that you apply
    # to your resources. Tags can help you organize, track costs for, and
    # control access to resources. For more information, see [Tagging for
    # cost allocation or attribute-based access control
    # (ABAC)](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html).
    #
    # If you specify `tags` for an existing configuration, they replace all
    # of its tags. To remove all of its tags, specify an empty map. If you
    # don't specify `tags`, the existing tags don't change. A configuration
    # can have up to 50 tags.
    #
    # **Note:**
    #
    # You must have the `s3tables:TagResource` permission in addition to the
    # `s3tables:PutStorageLensConfiguration` permission to apply tags. To
    # remove tags from an existing configuration, you must also have the
    # `s3tables:UntagResource` permission.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class PutStorageLensConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 Storage Lens configuration.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class PutTableBucketEncryptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The encryption configuration to apply to the table bucket.
    member encryption_configuration : AWS::S3Tables::EncryptionConfiguration, "encryptionConfiguration", required: true

    define_shape_methods
  end

  class PutTableBucketLoggingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The logging status to apply to the table bucket. To disable logging,
    # specify an empty `tableBucketLoggingStatus`.
    member table_bucket_logging_status : AWS::S3Tables::TableBucketLoggingStatus, "tableBucketLoggingStatus", required: true

    define_shape_methods
  end

  class PutTableBucketMaintenanceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket associated with the
    # maintenance configuration.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The type of the maintenance configuration.
    member type_ : (AWS::S3Tables::TableBucketMaintenanceType | ::String), "type", converter: AWS::S3Tables::Converters::TableBucketMaintenanceType, ignore_serialize: true, required: true, http: {location: :label, wire: "type"}

    # **Required.**
    # Defines the values of the maintenance configuration for the table
    # bucket.
    member value : AWS::S3Tables::TableBucketMaintenanceConfigurationValue, "value", required: true

    define_shape_methods
  end

  class PutTableBucketMetricsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    define_shape_methods
  end

  class PutTableBucketPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The `JSON` that defines the policy.
    member resource_policy : ::String, "resourcePolicy", required: true

    define_shape_methods
  end

  class PutTableBucketReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the source table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :query, wire: "tableBucketARN"}

    # A version token from a previous GetTableBucketReplication call. Use
    # this token to ensure you're updating the expected version of the
    # configuration.
    member version_token : ::String, "versionToken", ignore_serialize: true, http: {location: :query, wire: "versionToken"}

    # **Required.**
    # The replication configuration to apply, including the IAM role and
    # replication rules.
    member configuration : AWS::S3Tables::TableBucketReplicationConfiguration, "configuration", required: true

    define_shape_methods
  end

  class PutTableBucketReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A new version token representing the updated replication
    # configuration.
    member version_token : ::String, "versionToken", required: true

    # **Required.**
    # The status of the replication configuration operation.
    member status : ::String, "status", required: true

    define_shape_methods
  end

  class PutTableBucketStorageClassRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The storage class configuration to apply to the table bucket. This
    # configuration will serve as the default for new tables created in this
    # bucket.
    member storage_class_configuration : AWS::S3Tables::StorageClassConfiguration, "storageClassConfiguration", required: true

    define_shape_methods
  end

  class PutTableMaintenanceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table associated with the
    # maintenance configuration.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The namespace of the table.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the table.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The type of the maintenance configuration.
    member type_ : (AWS::S3Tables::TableMaintenanceType | ::String), "type", converter: AWS::S3Tables::Converters::TableMaintenanceType, ignore_serialize: true, required: true, http: {location: :label, wire: "type"}

    # **Required.**
    # Defines the values of the maintenance configuration for the table.
    member value : AWS::S3Tables::TableMaintenanceConfigurationValue, "value", required: true

    define_shape_methods
  end

  class PutTablePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket that contains the
    # table.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The namespace associated with the table.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the table.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The `JSON` that defines the policy.
    member resource_policy : ::String, "resourcePolicy", required: true

    define_shape_methods
  end

  class PutTableRecordExpirationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableArn", ignore_serialize: true, required: true, http: {location: :query, wire: "tableArn"}

    # **Required.**
    # The record expiration configuration to apply to the table, including
    # the status (`enabled` or `disabled`) and retention period in days.
    member value : AWS::S3Tables::TableRecordExpirationConfigurationValue, "value", required: true

    define_shape_methods
  end

  class PutTableReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the source table.
    member table_arn : ::String, "tableArn", ignore_serialize: true, required: true, http: {location: :query, wire: "tableArn"}

    # A version token from a previous GetTableReplication call. Use this
    # token to ensure you're updating the expected version of the
    # configuration.
    member version_token : ::String, "versionToken", ignore_serialize: true, http: {location: :query, wire: "versionToken"}

    # **Required.**
    # The replication configuration to apply to the table, including the IAM
    # role and replication rules.
    member configuration : AWS::S3Tables::TableReplicationConfiguration, "configuration", required: true

    define_shape_methods
  end

  class PutTableReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A new version token representing the updated replication
    # configuration.
    member version_token : ::String, "versionToken", required: true

    # **Required.**
    # The status of the replication configuration operation.
    member status : ::String, "status", required: true

    define_shape_methods
  end

  class RenameTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The namespace associated with the table.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The current name of the table.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The new name for the namespace.
    member new_namespace_name : ::String, "newNamespaceName"

    # The new name for the table.
    member new_name : ::String, "newName"

    # The version token of the table.
    member version_token : ::String, "versionToken"

    define_shape_methods
  end

  # Specifies a destination table bucket for replication.
  class ReplicationDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination table bucket where
    # tables will be replicated.
    member destination_table_bucket_arn : ::String, "destinationTableBucketARN", required: true

    # The replication metrics configuration for a destination. If you don't
    # specify `metrics`, Amazon S3 Tables doesn't publish replication
    # metrics for the destination.
    member metrics : AWS::S3Tables::ReplicationMetrics, "metrics"

    define_shape_methods
  end

  # Contains status information for a replication destination, including the
  # current replication state, last successful update, and any error
  # messages.
  class ReplicationDestinationStatusModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of replication to this destination.
    member replication_status : (AWS::S3Tables::ReplicationStatus | ::String), "replicationStatus", converter: AWS::S3Tables::Converters::ReplicationStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination table bucket.
    member destination_table_bucket_arn : ::String, "destinationTableBucketArn", required: true

    # The Amazon Resource Name (ARN) of the destination table.
    member destination_table_arn : ::String, "destinationTableArn"

    # Information about the most recent successful replication update to
    # this destination.
    member last_successful_replicated_update : AWS::S3Tables::LastSuccessfulReplicatedUpdate, "lastSuccessfulReplicatedUpdate"

    # If replication has failed, this field contains an error message
    # describing the failure reason.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  # Contains information about the source of a replicated table.
  class ReplicationInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the source table from which this
    # table is replicated.
    member source_table_arn : ::String, "sourceTableARN", required: true

    define_shape_methods
  end

  # Specifies the replication metrics configuration for a destination. For
  # more information, see [Using S3 Tables replication
  # metrics](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-replication-metrics.html)
  # in the *Amazon Simple Storage Service User Guide*.
  class ReplicationMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of the replication metrics configuration. Valid values:
    #
    # - `enabled` – S3 Tables publishes replication metrics for the
    #   destination.
    # - `disabled` – S3 Tables doesn't publish replication metrics for the
    #   destination.
    member status : (AWS::S3Tables::ReplicationMetricsStatus | ::String), "status", converter: AWS::S3Tables::Converters::ReplicationMetricsStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::ReplicationMetricsStatus, ReplicationMetricsStatus,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::ReplicationStatus, ReplicationStatus,
    {Pending, "pending", ""},
    {Completed, "completed", ""},
    {Failed, "failed", ""},
  )

  # A report of a migration: the prefix it is written under and, once it is
  # written, its key, its checksum and, for the compatibility reports, the
  # number of blocking findings in each category.
  class ReportOverview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key prefix that the report is written under.
    member prefix : ::String, "prefix"

    # The key of the report object in the bucket. For the object
    # compatibility and object migration reports, this is the report's
    # manifest; for the table compatibility report, it is the report itself.
    # This value is returned after the migration writes the report. A
    # migration doesn't always write every report. For example, a migration
    # that fails during planning doesn't write the object migration report.
    member key : ::String, "key"

    # The Base64-encoded CRC64NVME checksum of the object that `key` names.
    # For a report that has a manifest, the manifest lists the checksum of
    # each report file. This value is returned after the migration writes
    # the report.
    member checksum_crc64_nvme : ::String, "checksumCRC64NVME"

    # For the compatibility reports, the number of blocking findings in each
    # category. The object compatibility report counts each blocked object
    # once, under its most severe finding. Categories with no blocking
    # findings are left out.
    member invalid_findings : ::Hash((AWS::S3Tables::FindingCategory | ::String), ::Int64), "invalidFindings", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::S3Tables::FindingCategory, AWS::JSON::IdentityConverter(::Int64))

    define_shape_methods
  end

  # A general purpose bucket that S3 Storage Lens exports daily metrics
  # files to. The bucket policy must allow S3 Storage Lens for Tables to
  # write the export files to the bucket.
  class S3BucketDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format of the export files.
    member format : (AWS::S3Tables::StorageLensOutputFormat | ::String), "format", converter: AWS::S3Tables::Converters::StorageLensOutputFormat, required: true

    # **Required.**
    # The schema version of the export files.
    member output_schema_version : (AWS::S3Tables::StorageLensOutputSchemaVersion | ::String), "outputSchemaVersion", converter: AWS::S3Tables::Converters::StorageLensOutputSchemaVersion, required: true

    # **Required.**
    # The ID of the account that owns the bucket.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the bucket, such as
    # `arn:aws:s3:::amzn-s3-demo-bucket`.
    member arn : ::String, "arn", required: true

    # The prefix in the bucket where S3 Storage Lens delivers the export
    # files.
    member prefix : ::String, "prefix"

    # The server-side encryption for the export files. To use SSE-KMS, set
    # `sseAlgorithm` to `aws:kms` and specify `kmsKeyArn`. The KMS key must
    # be in the same Region as the configuration.
    member encryption : AWS::S3Tables::EncryptionConfiguration, "encryption"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::SSEAlgorithm, SSEAlgorithm,
    {Aes256, "AES256", ""},
    {AwsKms, "aws:kms", ""},
  )

  # Contains details about a schema field.
  class SchemaField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field.
    member name : ::String, "name", required: true

    # **Required.**
    # The field type. S3 Tables supports all Apache Iceberg primitive types.
    # For more information, see the [Apache Iceberg
    # documentation](https://iceberg.apache.org/spec/#primitive-types).
    member type_ : ::String, "type", required: true

    # An optional unique identifier for the schema field. Field IDs are used
    # by Apache Iceberg to track schema evolution and maintain compatibility
    # across schema changes. If not specified, S3 Tables automatically
    # assigns field IDs.
    member id : ::Int32, "id"

    # A Boolean value that specifies whether values are required for each
    # row in this field. By default, this is `false` and null values are
    # allowed in the field. If this is `true` the field does not allow null
    # values.
    member required : ::Bool, "required", default: false

    define_shape_methods
  end

  # Contains details about a schema field. This field format supports nested
  # and complex data types such as `struct`, `list`, and `map`, in addition
  # to primitive types.
  class SchemaV2Field
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the schema field. Field IDs are used by
    # Apache Iceberg to track schema evolution and maintain compatibility
    # across schema changes.
    member id : ::Int32, "id", required: true

    # **Required.**
    # The name of the field.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the field. This can be a primitive type string such
    # as `boolean`, `int`, `long`, `float`, `double`, `string`, `binary`,
    # `date`, `timestamp`, or `timestamptz`, or a complex type represented
    # as a JSON object for nested types such as `struct`, `list`, or `map`.
    # For more information, see the [Apache Iceberg schemas and data types
    # documentation](https://iceberg.apache.org/spec/#schemas-and-data-types).
    member type_ : ::AWS::Document, "type", required: true

    # **Required.**
    # A Boolean value that specifies whether values are required for each
    # row in this field. If this is `true`, the field does not allow null
    # values.
    member required : ::Bool, "required", required: true

    # An optional description of the field.
    member doc : ::String, "doc"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::SchemaV2FieldType, SchemaV2FieldType,
    {Struct, "struct", ""},
  )

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because the service is temporarily unavailable. Retry
  # your request.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # The source to migrate from. Set exactly one member, and set `sourceType`
  # to match it.
  module SourceConfiguration
    module Readers
      define_variant_readers(
        {as_glue_table, Variants::GlueTable, AWS::S3Tables::GlueTableSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An Amazon Web Services Glue Data Catalog table to migrate. The table
      # must be an external Apache Hive table whose data is stored as Parquet
      # in a general purpose bucket in the same account and Region as the
      # table bucket. Views, transactional (ACID) tables, tables in an open
      # table format such as Apache Iceberg, and tables registered with Amazon
      # Web Services Lake Formation can't be migrated. If the table can't be
      # migrated, the migration fails, and the table compatibility report
      # lists the reason.
      class GlueTable
        getter value : AWS::S3Tables::GlueTableSource

        def initialize(@value : AWS::S3Tables::GlueTableSource)
        end

        include Readers
        override_variant_reader(as_glue_table, AWS::S3Tables::GlueTableSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::S3Tables::GlueTableSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GlueTable | Unknown

    define_variant_factories(
      {glue_table, GlueTable, AWS::S3Tables::GlueTableSource},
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
                 when "glueTable" then Variants::GlueTable.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SourceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SourceConfiguration",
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
              in Variants::GlueTable then "glueTable"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("S3Tables::SourceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::S3Tables::SourceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::S3Tables::SourceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::S3Tables::SourceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::S3Tables::SourceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  class StartTableMigrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that the migration uses
    # to read the source table and its data and to write the destination
    # table and the reports. The role must be in your account, and its trust
    # policy must allow `migration.s3tables.amazonaws.com` to assume it. You
    # can limit the trust policy to the destination table bucket with the
    # `aws:SourceArn` and `aws:SourceAccount` condition keys.
    member role_arn : ::String, "roleARN", required: true

    # **Required.**
    # The table to create and migrate the source into.
    member destination_table : AWS::S3Tables::DestinationTable, "destinationTable", required: true

    # **Required.**
    # The type of the source. It must match the member that you set in
    # `source`.
    member source_type : (AWS::S3Tables::MigrationSourceType | ::String), "sourceType", converter: AWS::S3Tables::Converters::MigrationSourceType, required: true

    # **Required.**
    # The source table to migrate.
    member source : AWS::S3Tables::SourceConfiguration::Type, "source", converter: AWS::S3Tables::SourceConfiguration, required: true

    # The maintenance settings and migration policies for the destination
    # table.
    member data_migration : AWS::S3Tables::DataMigrationSettings, "dataMigration"

    # Specifies whether the migration waits in the `pendingReview` state, so
    # that you can review the compatibility reports before it migrates any
    # data. Valid values:
    #
    # - `true` - The migration waits in `pendingReview` until you call
    #   `UpdateTableMigration` with `requestedState` set to `queued`. If you
    #   don't continue or cancel the migration within 30 days, the migration
    #   fails with `internalError`.
    # - `false` - The migration continues without waiting for review. This
    #   is the default.
    member review_migration_plan : ::Bool, "reviewMigrationPlan"

    # **Required.**
    # The bucket and prefixes that the migration writes its reports to. The
    # bucket must be a general purpose bucket in your account and in the
    # same Region as the table bucket, and the migration role must be able
    # to write objects to it. Otherwise, the migration fails when it writes
    # its first report.
    member migration_output : AWS::S3Tables::MigrationOutputConfiguration, "migrationOutput", required: true

    define_shape_methods
  end

  class StartTableMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the migration.
    member migration_id : ::String, "migrationId", required: true

    # **Required.**
    # The state of the migration when the request is accepted, such as
    # `planning`.
    member state : (AWS::S3Tables::MigrationState | ::String), "state", converter: AWS::S3Tables::Converters::MigrationState, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::StorageClass, StorageClass,
    {Standard, "STANDARD", ""},
    {IntelligentTiering, "INTELLIGENT_TIERING", ""},
  )

  # The configuration details for the storage class of tables or table
  # buckets. This allows you to optimize storage costs by selecting the
  # appropriate storage class based on your access patterns and performance
  # requirements.
  class StorageClassConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The storage class for the table or table bucket. Valid values include
    # storage classes optimized for different access patterns and cost
    # profiles.
    member storage_class : (AWS::S3Tables::StorageClass | ::String), "storageClass", converter: AWS::S3Tables::Converters::StorageClass, required: true

    define_shape_methods
  end

  # The Amazon Web Services organization for an organization-level S3
  # Storage Lens configuration.
  class StorageLensAwsOrg
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the Amazon Web Services organization
    # that your account belongs to, such as
    # `arn:aws:organizations::111122223333:organization/o-exampleorgid`.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # An Amazon S3 Storage Lens for Tables configuration.
  class StorageLensConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the S3 Storage Lens configuration. In a
    # `PutStorageLensConfiguration` request, it must match `storageLensId`.
    member id : ::String, "id", required: true

    # **Required.**
    # The metrics categories that S3 Storage Lens collects advanced metrics
    # for. Every configuration includes the basic storage metrics. Advanced
    # metrics are optional and incur charges. To collect only the basic
    # storage metrics, specify an empty list. Each category can appear in
    # the list only once. Valid values:
    #
    # - `StorageMetrics` - How much data your tables store, such as
    #   meterable bytes and file counts by Apache Iceberg file type (data
    #   files, delete files, metadata files, and manifest files), and each
    #   table's maintenance settings. Specify this category to collect the
    #   advanced storage metrics in addition to the basic storage metrics.
    # - `ActivityMetrics` - How your tables are accessed, such as request
    #   counts by request type, bytes uploaded and downloaded, error counts
    #   by status code, and request latency.
    # - `MaintenanceMetrics` - What managed table maintenance did, such as
    #   the outcomes of compaction, unreferenced file removal, and snapshot
    #   expiration, including the files that each operation removed and any
    #   errors that occurred.
    member advanced_metrics_categories : ::Array((AWS::S3Tables::StorageLensMetricsCategoryType | ::String)), "advancedMetricsCategories", converter: ::JSON::ArrayConverter(AWS::S3Tables::Converters::StorageLensMetricsCategoryType), required: true

    # **Required.**
    # Specifies whether the S3 Storage Lens configuration is enabled.
    member is_enabled : ::Bool, "isEnabled", required: true

    # The table buckets and Regions to include in the configuration. You can
    # specify `include` or `exclude`, but not both. If you specify
    # `include`, it must contain at least one table bucket or Region.
    member include_ : AWS::S3Tables::StorageLensScope, "include"

    # The table buckets and Regions to exclude from the configuration. You
    # can specify `include` or `exclude`, but not both. If you specify
    # `exclude`, it must contain at least one table bucket or Region.
    member exclude : AWS::S3Tables::StorageLensScope, "exclude"

    # The properties of your S3 Storage Lens metrics export, including the
    # destinations, schema, and format. If you specify `dataExport`, you
    # must specify at least one destination.
    member data_export : AWS::S3Tables::StorageLensDataExport, "dataExport"

    # The Amazon Web Services organization for an organization-level
    # configuration. To create an organization-level configuration, you must
    # send the request from the organization's management account or from a
    # delegated administrator account for S3 Storage Lens, and trusted
    # access for S3 Storage Lens must be enabled in Amazon Web Services
    # Organizations. An organization-level configuration can't include or
    # exclude specific table buckets.
    member aws_org : AWS::S3Tables::StorageLensAwsOrg, "awsOrg"

    # The Amazon Resource Name (ARN) of the S3 Storage Lens configuration,
    # such as
    # `arn:aws:s3tables:us-east-1:111122223333:storage-lens/example-configuration`.
    # This property is read-only. S3 Storage Lens ignores it in a
    # `PutStorageLensConfiguration` request.
    member storage_lens_arn : ::String, "storageLensArn"

    define_shape_methods
  end

  # Specifies whether an S3 Storage Lens feature, such as publishing metrics
  # to Amazon CloudWatch, is enabled.
  class StorageLensConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether the feature is enabled.
    member is_enabled : ::Bool, "isEnabled", required: true

    define_shape_methods
  end

  # Contains details about an S3 Storage Lens configuration.
  class StorageLensConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The home Region of the S3 Storage Lens configuration. S3 Storage Lens
    # stores the configuration's metrics in this Region.
    member home_region : ::String, "homeRegion", required: true

    # **Required.**
    # The ID of the S3 Storage Lens configuration.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 Storage Lens configuration.
    member storage_lens_arn : ::String, "storageLensArn", required: true

    # Specifies whether the S3 Storage Lens configuration is enabled.
    member is_enabled : ::Bool, "isEnabled"

    define_shape_methods
  end

  # The properties of your S3 Storage Lens metrics export, including the
  # destinations, schema, and format. You must specify at least one
  # destination.
  class StorageLensDataExport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether S3 Storage Lens publishes metrics to Amazon
    # CloudWatch.
    member cloud_watch_metrics : AWS::S3Tables::StorageLensConfigurationItem, "cloudWatchMetrics"

    # The general purpose bucket that S3 Storage Lens exports metrics files
    # to.
    member s3_bucket_destination : AWS::S3Tables::S3BucketDestination, "s3BucketDestination"

    # Specifies whether S3 Storage Lens exports metrics to read-only tables
    # in the Amazon Web Services managed table bucket `aws-s3`.
    member storage_lens_table_destination : AWS::S3Tables::StorageLensTableDestination, "storageLensTableDestination"

    define_shape_methods
  end

  # A category of S3 Storage Lens for Tables metrics.
  ::AWS::Core.define_aws_enum(::AWS::S3Tables::StorageLensMetricsCategoryType, StorageLensMetricsCategoryType,
    {ActivityMetrics, "ActivityMetrics", ""},
    {MaintenanceMetrics, "MaintenanceMetrics", ""},
    {StorageMetrics, "StorageMetrics", ""},
  )

  # The format of S3 Storage Lens metrics export files.
  ::AWS::Core.define_aws_enum(::AWS::S3Tables::StorageLensOutputFormat, StorageLensOutputFormat,
    {Csv, "CSV", ""},
    {Parquet, "Parquet", ""},
  )

  # The schema version of S3 Storage Lens metrics export files.
  ::AWS::Core.define_aws_enum(::AWS::S3Tables::StorageLensOutputSchemaVersion, StorageLensOutputSchemaVersion,
    {V1, "V_1", ""},
  )

  # The table buckets and Regions that an S3 Storage Lens configuration
  # includes or excludes.
  class StorageLensScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Names (ARNs) of the table buckets, up to 50.
    member table_buckets : ::Array(::String), "tableBuckets"

    # The Regions, such as `us-east-1`, up to 50. A configuration can report
    # on table buckets in Regions other than its home Region.
    member regions : ::Array(::String), "regions"

    define_shape_methods
  end

  # Configures S3 Storage Lens to export metrics to read-only Apache Iceberg
  # tables in the Amazon Web Services managed table bucket `aws-s3` in your
  # account. This stores your metrics in a structured, queryable table
  # format.
  class StorageLensTableDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether the export to tables is enabled. When set to `true`,
    # S3 Storage Lens exports metrics to tables in addition to any other
    # destinations that you configure.
    member is_enabled : ::Bool, "isEnabled", required: true

    # The server-side encryption for the tables that S3 Storage Lens exports
    # metrics to. To use SSE-KMS, set `sseAlgorithm` to `aws:kms` and
    # specify `kmsKeyArn`. The KMS key must be in the same Region as the
    # configuration. After S3 Storage Lens creates the tables, you can't
    # change their encryption.
    member encryption : AWS::S3Tables::EncryptionConfiguration, "encryption"

    define_shape_methods
  end

  class SyncTableMigrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that the sync uses to
    # read the source table and its data and to write the destination table
    # and the reports. The role must be in your account, and its trust
    # policy must allow `migration.s3tables.amazonaws.com` to assume it. You
    # can limit the trust policy to the destination table bucket with the
    # `aws:SourceArn` and `aws:SourceAccount` condition keys.
    member role_arn : ::String, "roleARN", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination table to sync. The
    # table must have a migration, and you must not have called
    # `CompleteTableMigration` for it.
    member table_arn : ::String, "tableARN", required: true

    # Specifies whether the sync waits in the `pendingReview` state, so that
    # you can review the compatibility reports before it migrates any data.
    # Valid values:
    #
    # - `true` - The sync waits in `pendingReview` until you call
    #   `UpdateTableMigration` with `requestedState` set to `queued`. If you
    #   don't continue or cancel the sync within 30 days, the sync fails
    #   with `internalError`.
    # - `false` - The sync continues without waiting for review. This is the
    #   default.
    member review_migration_plan : ::Bool, "reviewMigrationPlan"

    # **Required.**
    # The bucket and prefixes that the sync writes its reports to. The
    # bucket must be a general purpose bucket in your account and in the
    # same Region as the table bucket, and the migration role must be able
    # to write objects to it. Otherwise, the migration fails when it writes
    # its first report.
    member migration_output : AWS::S3Tables::MigrationOutputConfiguration, "migrationOutput", required: true

    define_shape_methods
  end

  class SyncTableMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The migration ID of the sync.
    member migration_id : ::String, "migrationId", required: true

    # **Required.**
    # The state of the migration when the request is accepted, such as
    # `planning`.
    member state : (AWS::S3Tables::MigrationState | ::String), "state", converter: AWS::S3Tables::Converters::MigrationState, required: true

    define_shape_methods
  end

  # The server access logging status of a table bucket. To enable logging,
  # specify `loggingEnabled`. To disable logging, specify an empty
  # `TableBucketLoggingStatus`.
  class TableBucketLoggingStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Where logs for the table bucket are delivered and how the log objects
    # are named. Must be populated to enable logging.
    member logging_enabled : AWS::S3Tables::LoggingEnabled, "loggingEnabled"

    define_shape_methods
  end

  # Details about the values that define the maintenance configuration for a
  # table bucket.
  class TableBucketMaintenanceConfigurationValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of the maintenance configuration.
    member status : (AWS::S3Tables::MaintenanceStatus | ::String), "status", converter: AWS::S3Tables::Converters::MaintenanceStatus

    # Contains details about the settings of the maintenance configuration.
    member settings : AWS::S3Tables::TableBucketMaintenanceSettings::Type, "settings", converter: AWS::S3Tables::TableBucketMaintenanceSettings

    define_shape_methods
  end

  # Contains details about the maintenance settings for the table bucket.
  module TableBucketMaintenanceSettings
    module Readers
      define_variant_readers(
        {as_iceberg_unreferenced_file_removal, Variants::IcebergUnreferencedFileRemoval, AWS::S3Tables::IcebergUnreferencedFileRemovalSettings},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The unreferenced file removal settings for the table bucket.
      class IcebergUnreferencedFileRemoval
        getter value : AWS::S3Tables::IcebergUnreferencedFileRemovalSettings

        def initialize(@value : AWS::S3Tables::IcebergUnreferencedFileRemovalSettings)
        end

        include Readers
        override_variant_reader(as_iceberg_unreferenced_file_removal, AWS::S3Tables::IcebergUnreferencedFileRemovalSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::S3Tables::IcebergUnreferencedFileRemovalSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IcebergUnreferencedFileRemoval | Unknown

    define_variant_factories(
      {iceberg_unreferenced_file_removal, IcebergUnreferencedFileRemoval, AWS::S3Tables::IcebergUnreferencedFileRemovalSettings},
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
                 when "icebergUnreferencedFileRemoval" then Variants::IcebergUnreferencedFileRemoval.new(pull)
                 else                                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TableBucketMaintenanceSettings",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TableBucketMaintenanceSettings",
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
              in Variants::IcebergUnreferencedFileRemoval then "icebergUnreferencedFileRemoval"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("S3Tables::TableBucketMaintenanceSettings::Unknown"))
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
        pull.read_array { arr << ::AWS::S3Tables::TableBucketMaintenanceSettings.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::S3Tables::TableBucketMaintenanceSettings.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::S3Tables::TableBucketMaintenanceSettings.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::S3Tables::TableBucketMaintenanceSettings.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::TableBucketMaintenanceType, TableBucketMaintenanceType,
    {IcebergUnreferencedFileRemoval, "icebergUnreferencedFileRemoval", ""},
  )

  # The replication configuration for a table bucket. This configuration
  # defines how tables in the source bucket are replicated to destination
  # table buckets, including the IAM role used for replication.
  class TableBucketReplicationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that S3 Tables assumes
    # to replicate tables on your behalf.
    member role : ::String, "role", required: true

    # **Required.**
    # An array of replication rules that define which tables to replicate
    # and where to replicate them.
    member rules : ::Array(AWS::S3Tables::TableBucketReplicationRule), "rules", required: true

    define_shape_methods
  end

  # Defines a rule for replicating tables from a source table bucket to one
  # or more destination table buckets.
  class TableBucketReplicationRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of destination table buckets where tables should be
    # replicated.
    member destinations : ::Array(AWS::S3Tables::ReplicationDestination), "destinations", required: true

    define_shape_methods
  end

  # Contains details about a table bucket.
  class TableBucketSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the table bucket.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the account that owns the table bucket.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # **Required.**
    # The date and time the table bucket was created at.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The system-assigned unique identifier for the table bucket.
    member table_bucket_id : ::String, "tableBucketId"

    # The type of the table bucket.
    member type_ : (AWS::S3Tables::TableBucketType | ::String), "type", converter: AWS::S3Tables::Converters::TableBucketType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::TableBucketType, TableBucketType,
    {Customer, "customer", ""},
    {Aws, "aws", ""},
  )

  # The values that define a maintenance configuration for a table.
  class TableMaintenanceConfigurationValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of the maintenance configuration.
    member status : (AWS::S3Tables::MaintenanceStatus | ::String), "status", converter: AWS::S3Tables::Converters::MaintenanceStatus

    # Contains details about the settings for the maintenance configuration.
    member settings : AWS::S3Tables::TableMaintenanceSettings::Type, "settings", converter: AWS::S3Tables::TableMaintenanceSettings

    define_shape_methods
  end

  # Details about the status of a maintenance job.
  class TableMaintenanceJobStatusValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the job.
    member status : (AWS::S3Tables::JobStatus | ::String), "status", converter: AWS::S3Tables::Converters::JobStatus, required: true

    # The date and time that the maintenance job was last run.
    member last_run_timestamp : ::Time, "lastRunTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The failure message of a failed job.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::TableMaintenanceJobType, TableMaintenanceJobType,
    {IcebergCompaction, "icebergCompaction", ""},
    {IcebergSnapshotManagement, "icebergSnapshotManagement", ""},
    {IcebergUnreferencedFileRemoval, "icebergUnreferencedFileRemoval", ""},
  )

  # Contains details about maintenance settings for the table.
  module TableMaintenanceSettings
    module Readers
      define_variant_readers(
        {as_iceberg_compaction, Variants::IcebergCompaction, AWS::S3Tables::IcebergCompactionSettings},
        {as_iceberg_snapshot_management, Variants::IcebergSnapshotManagement, AWS::S3Tables::IcebergSnapshotManagementSettings},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains details about the Iceberg compaction settings for the table.
      class IcebergCompaction
        getter value : AWS::S3Tables::IcebergCompactionSettings

        def initialize(@value : AWS::S3Tables::IcebergCompactionSettings)
        end

        include Readers
        override_variant_reader(as_iceberg_compaction, AWS::S3Tables::IcebergCompactionSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::S3Tables::IcebergCompactionSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains details about the Iceberg snapshot management settings for
      # the table.
      class IcebergSnapshotManagement
        getter value : AWS::S3Tables::IcebergSnapshotManagementSettings

        def initialize(@value : AWS::S3Tables::IcebergSnapshotManagementSettings)
        end

        include Readers
        override_variant_reader(as_iceberg_snapshot_management, AWS::S3Tables::IcebergSnapshotManagementSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::S3Tables::IcebergSnapshotManagementSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IcebergCompaction | Variants::IcebergSnapshotManagement | Unknown

    define_variant_factories(
      {iceberg_compaction, IcebergCompaction, AWS::S3Tables::IcebergCompactionSettings},
      {iceberg_snapshot_management, IcebergSnapshotManagement, AWS::S3Tables::IcebergSnapshotManagementSettings},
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
                 when "icebergCompaction"         then Variants::IcebergCompaction.new(pull)
                 when "icebergSnapshotManagement" then Variants::IcebergSnapshotManagement.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TableMaintenanceSettings",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TableMaintenanceSettings",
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
              in Variants::IcebergCompaction         then "icebergCompaction"
              in Variants::IcebergSnapshotManagement then "icebergSnapshotManagement"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("S3Tables::TableMaintenanceSettings::Unknown"))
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
        pull.read_array { arr << ::AWS::S3Tables::TableMaintenanceSettings.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::S3Tables::TableMaintenanceSettings.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::S3Tables::TableMaintenanceSettings.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::S3Tables::TableMaintenanceSettings.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::TableMaintenanceType, TableMaintenanceType,
    {IcebergCompaction, "icebergCompaction", ""},
    {IcebergSnapshotManagement, "icebergSnapshotManagement", ""},
  )

  # Contains details about the table metadata.
  module TableMetadata
    module Readers
      define_variant_readers(
        {as_iceberg, Variants::Iceberg, AWS::S3Tables::IcebergMetadata},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains details about the metadata of an Iceberg table.
      class Iceberg
        getter value : AWS::S3Tables::IcebergMetadata

        def initialize(@value : AWS::S3Tables::IcebergMetadata)
        end

        include Readers
        override_variant_reader(as_iceberg, AWS::S3Tables::IcebergMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::S3Tables::IcebergMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Iceberg | Unknown

    define_variant_factories(
      {iceberg, Iceberg, AWS::S3Tables::IcebergMetadata},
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
                 when "iceberg" then Variants::Iceberg.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TableMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TableMetadata",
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
              in Variants::Iceberg then "iceberg"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("S3Tables::TableMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::S3Tables::TableMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::S3Tables::TableMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::S3Tables::TableMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::S3Tables::TableMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  # The expiration configuration settings for records in a table, and the
  # status of the configuration. If the status of the configuration is
  # enabled, records expire and are automatically removed after the number
  # of days specified in the record expiration settings for the table.
  class TableRecordExpirationConfigurationValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of the expiration settings for records in the table.
    member status : (AWS::S3Tables::TableRecordExpirationStatus | ::String), "status", converter: AWS::S3Tables::Converters::TableRecordExpirationStatus

    # The expiration settings for records in the table.
    member settings : AWS::S3Tables::TableRecordExpirationSettings, "settings"

    define_shape_methods
  end

  # Provides metrics for the record expiration job that most recently ran
  # for a table. The metrics provide insight into the amount of data that
  # was removed when the job ran.
  class TableRecordExpirationJobMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of data files that were removed when the job ran.
    member deleted_data_files : ::Int64, "deletedDataFiles"

    # The total number of records that were removed when the job ran.
    member deleted_records : ::Int64, "deletedRecords"

    # The total size (in bytes) of the data files that were removed when the
    # job ran.
    member removed_files_size : ::Int64, "removedFilesSize"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::TableRecordExpirationJobStatus, TableRecordExpirationJobStatus,
    {NotYetRun, "NotYetRun", ""},
    {Successful, "Successful", ""},
    {Failed, "Failed", ""},
    {Disabled, "Disabled", ""},
  )

  # The record expiration setting that specifies when records expire and are
  # automatically removed from a table.
  class TableRecordExpirationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If you enable record expiration for a table, you can specify the
    # number of days to retain your table records. For example, to retain
    # your table records for one year, set this value to `365`.
    member days : ::Int32, "days"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::TableRecordExpirationStatus, TableRecordExpirationStatus,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  # The replication configuration for an individual table. This
  # configuration defines how the table is replicated to destination tables.
  class TableReplicationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that S3 Tables assumes
    # to replicate the table on your behalf.
    member role : ::String, "role", required: true

    # **Required.**
    # An array of replication rules that define where this table should be
    # replicated.
    member rules : ::Array(AWS::S3Tables::TableReplicationRule), "rules", required: true

    define_shape_methods
  end

  # Defines a rule for replicating a table to one or more destination
  # tables.
  class TableReplicationRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of destination table buckets where this table should be
    # replicated.
    member destinations : ::Array(AWS::S3Tables::ReplicationDestination), "destinations", required: true

    define_shape_methods
  end

  # Contains details about a table.
  class TableSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the namespace.
    member namespace : ::Array(::String), "namespace", required: true

    # **Required.**
    # The name of the table.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the table.
    member type_ : (AWS::S3Tables::TableType | ::String), "type", converter: AWS::S3Tables::Converters::TableType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableARN", required: true

    # **Required.**
    # The date and time the table was created at.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the table was last modified at.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The Amazon Web Services service managing this table, if applicable.
    # For example, a replicated table is managed by the S3 Tables
    # replication service.
    member managed_by_service : ::String, "managedByService"

    # The unique identifier for the namespace that contains this table.
    member namespace_id : ::String, "namespaceId"

    # The unique identifier for the table bucket that contains this table.
    member table_bucket_id : ::String, "tableBucketId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::TableType, TableType,
    {Customer, "customer", ""},
    {Aws, "aws", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 Tables resource that
    # you're applying tags to. The tagged resource can be a table bucket, a
    # table, or an S3 Storage Lens for Tables configuration. For a list of
    # all S3 resources that support tagging, see [Managing tags for Amazon
    # S3
    # resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The user-defined tag that you want to add to the specified S3 Tables
    # resource. For more information, see [Tagging for cost allocation or
    # attribute-based access control
    # (ABAC)](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html).
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The key format of the log objects. Only `partitionedPrefix` is
  # supported.
  class TargetObjectKeyFormat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Partitions log object keys by date.
    member partitioned_prefix : AWS::S3Tables::PartitionedPrefix, "partitionedPrefix", required: true

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The limit on the number of requests per second was exceeded.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Tables::UnmatchedSourceFieldsPolicy, UnmatchedSourceFieldsPolicy,
    {Fail, "fail", ""},
    {Drop, "drop", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 Tables resource that
    # you're removing tags from. The tagged resource can be a table bucket,
    # a table, or an S3 Storage Lens for Tables configuration. For a list of
    # all S3 resources that support tagging, see [Managing tags for Amazon
    # S3
    # resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The array of tag keys that you're removing from the S3 Tables
    # resource. For more information, see [Tagging for cost allocation or
    # attribute-based access control
    # (ABAC)](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html).
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateTableMetadataLocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the table bucket.
    member table_bucket_arn : ::String, "tableBucketARN", ignore_serialize: true, required: true, http: {location: :label, wire: "tableBucketARN"}

    # **Required.**
    # The namespace of the table.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the table.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The version token of the table.
    member version_token : ::String, "versionToken", required: true

    # **Required.**
    # The new metadata location for the table.
    member metadata_location : ::String, "metadataLocation", required: true

    define_shape_methods
  end

  class UpdateTableMetadataLocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the table.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the table.
    member table_arn : ::String, "tableARN", required: true

    # **Required.**
    # The namespace the table is associated with.
    member namespace : ::Array(::String), "namespace", required: true

    # **Required.**
    # The version token of the table.
    member version_token : ::String, "versionToken", required: true

    # **Required.**
    # The metadata location of the table.
    member metadata_location : ::String, "metadataLocation", required: true

    define_shape_methods
  end

  class UpdateTableMigrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the destination table. Updates the
    # table's most recent migration. Until the migration creates the
    # destination table, specify `migrationId`. Specify either `tableARN` or
    # `migrationId`, not both.
    member table_arn : ::String, "tableARN", ignore_serialize: true, http: {location: :query, wire: "tableARN"}

    # The ID of the migration to update. Specify either `migrationId` or
    # `tableARN`, not both.
    member migration_id : ::String, "migrationId", ignore_serialize: true, http: {location: :query, wire: "migrationId"}

    # **Required.**
    # The state to move the migration to: `queued` to continue a migration
    # in the `pendingReview` state, or `cancelled` to cancel a migration in
    # the `new`, `planning`, `pendingReview`, `queued`, or `migrating`
    # state.
    member requested_state : (AWS::S3Tables::MigrationRequestedState | ::String), "requestedState", converter: AWS::S3Tables::Converters::MigrationRequestedState, required: true

    # A description of the update, up to 1,024 characters, with no control
    # characters. `GetTableMigration` doesn't return it.
    member update_description : ::String, "updateDescription"

    define_shape_methods
  end

  class UpdateTableMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the migration.
    member migration_id : ::String, "migrationId", required: true

    # **Required.**
    # The state of the migration after the update, such as `queued`,
    # `migrating` or `cancelling`.
    member state : (AWS::S3Tables::MigrationState | ::String), "state", converter: AWS::S3Tables::Converters::MigrationState, required: true

    # The Amazon Resource Name (ARN) of the destination table.
    member table_arn : ::String, "tableARN"

    define_shape_methods
  end
end
