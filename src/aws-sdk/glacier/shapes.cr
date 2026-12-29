require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Glacier
  # Provides options to abort a multipart upload identified by the upload
  # ID.
  #
  # For information about the underlying REST API, see [Abort Multipart
  # Upload](https://docs.aws.amazon.com/amazonglacier/latest/dev/api-multipart-abort-upload.html).
  # For conceptual information, see [Working with Archives in Amazon
  # Glacier](https://docs.aws.amazon.com/amazonglacier/latest/dev/working-with-archives.html).
  class AbortMultipartUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # **Required.**
    # The upload ID of the multipart upload to delete.
    member upload_id : ::String, "uploadId", ignore_serialize: true, required: true, http: {location: :label, wire: "uploadId"}

    define_shape_methods
  end

  # The input values for `AbortVaultLock`.
  class AbortVaultLockRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID. This value must match the
    # AWS account ID associated with the credentials used to sign the
    # request. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you specify your account ID, do not include any hyphens ('-') in
    # the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Glacier::ActionCode, ActionCode,
    {ArchiveRetrieval, "ArchiveRetrieval", ""},
    {InventoryRetrieval, "InventoryRetrieval", ""},
    {Select, "Select", ""},
  )

  # The input values for `AddTagsToVault`.
  class AddTagsToVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # The tags to add to the vault. Each tag is composed of a key and a
    # value. The value can be an empty string.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  #
  # For information about the underlying REST API, see [Upload
  # Archive](https://docs.aws.amazon.com/amazonglacier/latest/dev/api-archive-post.html).
  # For conceptual information, see [Working with Archives in Amazon
  # Glacier](https://docs.aws.amazon.com/amazonglacier/latest/dev/working-with-archives.html).
  class ArchiveCreationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The relative URI path of the newly added archive resource.
    member location : ::String, "location", ignore_serialize: true, http: {location: :header, wire: "Location"}

    # The checksum of the archive computed by Amazon Glacier.
    member checksum : ::String, "checksum", ignore_serialize: true, http: {location: :header, wire: "x-amz-sha256-tree-hash"}

    # The ID of the archive. This value is also included as part of the
    # location.
    member archive_id : ::String, "archiveId", ignore_serialize: true, http: {location: :header, wire: "x-amz-archive-id"}

    define_shape_methods
  end

  # Contains information about the comma-separated value (CSV) file to
  # select from.
  class CSVInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the first line of input. Valid values are `None`, `Ignore`,
    # and `Use`.
    member file_header_info : (AWS::Glacier::FileHeaderInfo | ::String), "FileHeaderInfo", converter: AWS::Glacier::Converters::FileHeaderInfo

    # A single character used to indicate that a row should be ignored when
    # the character is present at the start of that row.
    member comments : ::String, "Comments"

    # A single character used for escaping the quotation-mark character
    # inside an already escaped value.
    member quote_escape_character : ::String, "QuoteEscapeCharacter"

    # A value used to separate individual records from each other.
    member record_delimiter : ::String, "RecordDelimiter"

    # A value used to separate individual fields from each other within a
    # record.
    member field_delimiter : ::String, "FieldDelimiter"

    # A value used as an escape character where the field delimiter is part
    # of the value.
    member quote_character : ::String, "QuoteCharacter"

    define_shape_methods
  end

  # Contains information about the comma-separated value (CSV) file that the
  # job results are stored in.
  class CSVOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A value that indicates whether all output fields should be contained
    # within quotation marks.
    member quote_fields : (AWS::Glacier::QuoteFields | ::String), "QuoteFields", converter: AWS::Glacier::Converters::QuoteFields

    # A single character used for escaping the quotation-mark character
    # inside an already escaped value.
    member quote_escape_character : ::String, "QuoteEscapeCharacter"

    # A value used to separate individual records from each other.
    member record_delimiter : ::String, "RecordDelimiter"

    # A value used to separate individual fields from each other within a
    # record.
    member field_delimiter : ::String, "FieldDelimiter"

    # A value used as an escape character where the field delimiter is part
    # of the value.
    member quote_character : ::String, "QuoteCharacter"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Glacier::CannedACL, CannedACL,
    {Private, "private", ""},
    {PublicRead, "public-read", ""},
    {PublicReadWrite, "public-read-write", ""},
    {AwsExecRead, "aws-exec-read", ""},
    {AuthenticatedRead, "authenticated-read", ""},
    {BucketOwnerRead, "bucket-owner-read", ""},
    {BucketOwnerFullControl, "bucket-owner-full-control", ""},
  )

  # Provides options to complete a multipart upload operation. This informs
  # Amazon Glacier that all the archive parts have been uploaded and Amazon
  # Glacier (Glacier) can now assemble the archive from the uploaded parts.
  # After assembling and saving the archive to the vault, Glacier returns
  # the URI path of the newly created archive resource.
  class CompleteMultipartUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # **Required.**
    # The upload ID of the multipart upload.
    member upload_id : ::String, "uploadId", ignore_serialize: true, required: true, http: {location: :label, wire: "uploadId"}

    # The total size, in bytes, of the entire archive. This value should be
    # the sum of all the sizes of the individual parts that you uploaded.
    member archive_size : ::String, "archiveSize", ignore_serialize: true, http: {location: :header, wire: "x-amz-archive-size"}

    # The SHA256 tree hash of the entire archive. It is the tree hash of
    # SHA256 tree hash of the individual parts. If the value you specify in
    # the request does not match the SHA256 tree hash of the final assembled
    # archive as computed by Amazon Glacier (Glacier), Glacier returns an
    # error and the request fails.
    member checksum : ::String, "checksum", ignore_serialize: true, http: {location: :header, wire: "x-amz-sha256-tree-hash"}

    define_shape_methods
  end

  # The input values for `CompleteVaultLock`.
  class CompleteVaultLockRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID. This value must match the
    # AWS account ID associated with the credentials used to sign the
    # request. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you specify your account ID, do not include any hyphens ('-') in
    # the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # **Required.**
    # The `lockId` value is the lock ID obtained from a InitiateVaultLock
    # request.
    member lock_id : ::String, "lockId", ignore_serialize: true, required: true, http: {location: :label, wire: "lockId"}

    define_shape_methods
  end

  # Provides options to create a vault.
  class CreateVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID. This value must match the
    # AWS account ID associated with the credentials used to sign the
    # request. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon S3 Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you specify your account ID, do not include any hyphens ('-') in
    # the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  class CreateVaultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The URI of the vault that was created.
    member location : ::String, "location", ignore_serialize: true, http: {location: :header, wire: "Location"}

    define_shape_methods
  end

  # Data retrieval policy.
  class DataRetrievalPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The policy rule. Although this is a list type, currently there must be
    # only one rule, which contains a Strategy field and optionally a
    # BytesPerHour field.
    member rules : ::Array(AWS::Glacier::DataRetrievalRule), "Rules"

    define_shape_methods
  end

  # Data retrieval policy rule.
  class DataRetrievalRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of data retrieval policy to set.
    #
    # Valid values: BytesPerHour|FreeTier|None
    member strategy : ::String, "Strategy"

    # The maximum number of bytes that can be retrieved in an hour.
    #
    # This field is required only if the value of the Strategy field is
    # `BytesPerHour`. Your PUT operation will be rejected if the Strategy
    # field is not set to `BytesPerHour` and you set this field.
    member bytes_per_hour : ::Int64, "BytesPerHour"

    define_shape_methods
  end

  # Provides options for deleting an archive from an Amazon Glacier vault.
  class DeleteArchiveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # **Required.**
    # The ID of the archive to delete.
    member archive_id : ::String, "archiveId", ignore_serialize: true, required: true, http: {location: :label, wire: "archiveId"}

    define_shape_methods
  end

  # DeleteVaultAccessPolicy input.
  class DeleteVaultAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    define_shape_methods
  end

  # Provides options for deleting a vault from Amazon Glacier.
  class DeleteVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    define_shape_methods
  end

  # Provides options for deleting a vault notification configuration from an
  # Amazon Glacier vault.
  class DeleteVaultNotificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    define_shape_methods
  end

  # Provides options for retrieving a job description.
  class DescribeJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # **Required.**
    # The ID of the job to describe.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  # Provides options for retrieving metadata for a specific vault in Amazon
  # Glacier.
  class DescribeVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  class DescribeVaultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the vault.
    member vault_arn : ::String, "VaultARN"

    # The name of the vault.
    member vault_name : ::String, "VaultName"

    # The Universal Coordinated Time (UTC) date when the vault was created.
    # This value should be a string in the ISO 8601 date format, for example
    # `2012-03-20T17:03:43.221Z`.
    member creation_date : ::String, "CreationDate"

    # The Universal Coordinated Time (UTC) date when Amazon Glacier
    # completed the last vault inventory. This value should be a string in
    # the ISO 8601 date format, for example `2012-03-20T17:03:43.221Z`.
    member last_inventory_date : ::String, "LastInventoryDate"

    # The number of archives in the vault as of the last inventory date.
    # This field will return `null` if an inventory has not yet run on the
    # vault, for example if you just created the vault.
    member number_of_archives : ::Int64, "NumberOfArchives", default: 0_i64

    # Total size, in bytes, of the archives in the vault as of the last
    # inventory date. This field will return null if an inventory has not
    # yet run on the vault, for example if you just created the vault.
    member size_in_bytes : ::Int64, "SizeInBytes", default: 0_i64

    define_shape_methods
  end

  # Contains information about the encryption used to store the job results
  # in Amazon S3.
  class Encryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The server-side encryption algorithm used when storing job results in
    # Amazon S3, for example `AES256` or `aws:kms`.
    member encryption_type : (AWS::Glacier::EncryptionType | ::String), "EncryptionType", converter: AWS::Glacier::Converters::EncryptionType

    # The AWS KMS key ID to use for object encryption. All GET and PUT
    # requests for an object protected by AWS KMS fail if not made by using
    # Secure Sockets Layer (SSL) or Signature Version 4.
    member kms_key_id : ::String, "KMSKeyId"

    # Optional. If the encryption type is `aws:kms`, you can use this value
    # to specify the encryption context for the job results.
    member kms_context : ::String, "KMSContext"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Glacier::EncryptionType, EncryptionType,
    {Kms, "aws:kms", ""},
    {S3, "AES256", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Glacier::ExpressionType, ExpressionType,
    {Sql, "SQL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Glacier::FileHeaderInfo, FileHeaderInfo,
    {Use, "USE", ""},
    {Ignore, "IGNORE", ""},
    {None, "NONE", ""},
  )

  # Input for GetDataRetrievalPolicy.
  class GetDataRetrievalPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID. This value must match the
    # AWS account ID associated with the credentials used to sign the
    # request. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you specify your account ID, do not include any hyphens ('-') in
    # the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to the `GetDataRetrievalPolicy`
  # request.
  class GetDataRetrievalPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the returned data retrieval policy in JSON format.
    member policy : AWS::Glacier::DataRetrievalPolicy, "Policy"

    define_shape_methods
  end

  # Provides options for downloading output of an Amazon Glacier job.
  class GetJobOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # **Required.**
    # The job ID whose data is downloaded.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # The range of bytes to retrieve from the output. For example, if you
    # want to download the first 1,048,576 bytes, specify the range as
    # `bytes=0-1048575`. By default, this operation downloads the entire
    # output.
    #
    # If the job output is large, then you can use a range to retrieve a
    # portion of the output. This allows you to download the entire output
    # in smaller chunks of bytes. For example, suppose you have 1 GB of job
    # output you want to download and you decide to download 128 MB chunks
    # of data at a time, which is a total of eight Get Job Output requests.
    # You use the following process to download the job output:
    #
    # - Download a 128 MB chunk of output by specifying the appropriate byte
    #   range. Verify that all 128 MB of data was received.
    # - Along with the data, the response includes a SHA256 tree hash of the
    #   payload. You compute the checksum of the payload on the client and
    #   compare it with the checksum you received in the response to ensure
    #   you received all the expected data.
    # - Repeat steps 1 and 2 for all the eight 128 MB chunks of output data,
    #   each time specifying the appropriate byte range.
    # - After downloading all the parts of the job output, you have a list
    #   of eight checksum values. Compute the tree hash of these values to
    #   find the checksum of the entire output. Using the DescribeJob API,
    #   obtain job information of the job that provided you the output. The
    #   response includes the checksum of the entire archive stored in
    #   Amazon Glacier. You compare this value with the checksum you
    #   computed to ensure you have downloaded the entire archive content
    #   with no errors.
    member range : ::String, "range", ignore_serialize: true, http: {location: :header, wire: "Range"}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  class GetJobOutputResponse
    include ::JSON::Serializable

    # The job data, either archive data or inventory data.
    @[::JSON::Field(key: "body", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @body : ::IO? = nil
    define_field_accessors(body, ::IO)

    # The checksum of the data in the response. This header is returned only
    # when retrieving the output for an archive retrieval job. Furthermore,
    # this header appears only under the following conditions:
    #
    # - You get the entire range of the archive.
    # - You request a range to return of the archive that starts and ends on
    #   a multiple of 1 MB. For example, if you have an 3.1 MB archive and
    #   you specify a range to return that starts at 1 MB and ends at 2 MB,
    #   then the x-amz-sha256-tree-hash is returned as a response header.
    # - You request a range of the archive to return that starts on a
    #   multiple of 1 MB and goes to the end of the archive. For example, if
    #   you have a 3.1 MB archive and you specify a range that starts at 2
    #   MB and ends at 3.1 MB (the end of the archive), then the
    #   x-amz-sha256-tree-hash is returned as a response header.
    @[::JSON::Field(key: "checksum", ignore_serialize: true)]
    @checksum : ::String? = nil
    define_field_accessors(checksum, ::String)

    # The HTTP response code for a job output request. The value depends on
    # whether a range was specified in the request.
    @[::JSON::Field(key: "status", ignore_serialize: true)]
    @status : ::Int32? = 0
    define_field_accessors(status, ::Int32)

    # The range of bytes returned by Amazon Glacier. If only partial output
    # is downloaded, the response provides the range of bytes Amazon Glacier
    # returned. For example, bytes 0-1048575/8388608 returns the first 1 MB
    # from 8 MB.
    @[::JSON::Field(key: "contentRange", ignore_serialize: true)]
    @content_range : ::String? = nil
    define_field_accessors(content_range, ::String)

    # Indicates the range units accepted. For more information, see
    # [RFC2616](http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html).
    @[::JSON::Field(key: "acceptRanges", ignore_serialize: true)]
    @accept_ranges : ::String? = nil
    define_field_accessors(accept_ranges, ::String)

    # The Content-Type depends on whether the job output is an archive or a
    # vault inventory. For archive data, the Content-Type is
    # application/octet-stream. For vault inventory, if you requested CSV
    # format when you initiated the job, the Content-Type is text/csv.
    # Otherwise, by default, vault inventory is returned as JSON, and the
    # Content-Type is application/json.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # The description of an archive.
    @[::JSON::Field(key: "archiveDescription", ignore_serialize: true)]
    @archive_description : ::String? = nil
    define_field_accessors(archive_description, ::String)

    def initialize(
      @body : ::IO? = nil,
      @checksum : ::String? = nil,
      @status : ::Int32? = 0,
      @content_range : ::String? = nil,
      @accept_ranges : ::String? = nil,
      @content_type : ::String? = nil,
      @archive_description : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.body = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-sha256-tree-hash"]?, ::String)
      result.status = response.status_code
      result.content_range = AWS::Core::HttpField.from_header(response.headers["Content-Range"]?, ::String)
      result.accept_ranges = AWS::Core::HttpField.from_header(response.headers["Accept-Ranges"]?, ::String)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.archive_description = AWS::Core::HttpField.from_header(response.headers["x-amz-archive-description"]?, ::String)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.body = __body_io
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-sha256-tree-hash"]?, ::String)
      result.status = response.status_code
      result.content_range = AWS::Core::HttpField.from_header(response.headers["Content-Range"]?, ::String)
      result.accept_ranges = AWS::Core::HttpField.from_header(response.headers["Accept-Ranges"]?, ::String)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.archive_description = AWS::Core::HttpField.from_header(response.headers["x-amz-archive-description"]?, ::String)
      result
    end
  end

  # Input for GetVaultAccessPolicy.
  class GetVaultAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    define_shape_methods
  end

  # Output for GetVaultAccessPolicy.
  class GetVaultAccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains the returned vault access policy as a JSON string.
    member policy : AWS::Glacier::VaultAccessPolicy, "policy", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # The input values for `GetVaultLock`.
  class GetVaultLockRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  class GetVaultLockResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The vault lock policy as a JSON string, which uses "\" as an escape
    # character.
    member policy : ::String, "Policy"

    # The state of the vault lock. `InProgress` or `Locked`.
    member state : ::String, "State"

    # The UTC date and time at which the lock ID expires. This value can be
    # `null` if the vault lock is in a `Locked` state.
    member expiration_date : ::String, "ExpirationDate"

    # The UTC date and time at which the vault lock was put into the
    # `InProgress` state.
    member creation_date : ::String, "CreationDate"

    define_shape_methods
  end

  # Provides options for retrieving the notification configuration set on an
  # Amazon Glacier vault.
  class GetVaultNotificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  class GetVaultNotificationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Returns the notification configuration set on the vault.
    member vault_notification_config : AWS::Glacier::VaultNotificationConfig, "vaultNotificationConfig", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Contains the description of an Amazon S3 Glacier job.
  class GlacierJobDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque string that identifies an Amazon S3 Glacier job.
    member job_id : ::String, "JobId"

    # The job description provided when initiating the job.
    member job_description : ::String, "JobDescription"

    # The job type. This value is either `ArchiveRetrieval`,
    # `InventoryRetrieval`, or `Select`.
    member action : (AWS::Glacier::ActionCode | ::String), "Action", converter: AWS::Glacier::Converters::ActionCode

    # The archive ID requested for a select job or archive retrieval.
    # Otherwise, this field is null.
    member archive_id : ::String, "ArchiveId"

    # The Amazon Resource Name (ARN) of the vault from which an archive
    # retrieval was requested.
    member vault_arn : ::String, "VaultARN"

    # The UTC date when the job was created. This value is a string
    # representation of ISO 8601 date format, for example
    # `"2012-03-20T17:03:43.221Z"`.
    member creation_date : ::String, "CreationDate"

    # The job status. When a job is completed, you get the job's output
    # using Get Job Output (GET output).
    member completed : ::Bool, "Completed", default: false

    # The status code can be `InProgress`, `Succeeded`, or `Failed`, and
    # indicates the status of the job.
    member status_code : (AWS::Glacier::StatusCode | ::String), "StatusCode", converter: AWS::Glacier::Converters::StatusCode

    # A friendly message that describes the job status.
    member status_message : ::String, "StatusMessage"

    # For an archive retrieval job, this value is the size in bytes of the
    # archive being requested for download. For an inventory retrieval or
    # select job, this value is null.
    member archive_size_in_bytes : ::Int64, "ArchiveSizeInBytes"

    # For an inventory retrieval job, this value is the size in bytes of the
    # inventory requested for download. For an archive retrieval or select
    # job, this value is null.
    member inventory_size_in_bytes : ::Int64, "InventorySizeInBytes"

    # An Amazon SNS topic that receives notification.
    member sns_topic : ::String, "SNSTopic"

    # The UTC time that the job request completed. While the job is in
    # progress, the value is null.
    member completion_date : ::String, "CompletionDate"

    # For an archive retrieval job, this value is the checksum of the
    # archive. Otherwise, this value is null.
    #
    # The SHA256 tree hash value for the requested range of an archive. If
    # the **InitiateJob** request for an archive specified a tree-hash
    # aligned range, then this field returns a value.
    #
    # If the whole archive is retrieved, this value is the same as the
    # ArchiveSHA256TreeHash value.
    #
    # This field is null for the following:
    #
    # - Archive retrieval jobs that specify a range that is not tree-hash
    #   aligned
    #
    # - Archival jobs that specify a range that is equal to the whole
    #   archive, when the job status is `InProgress`
    #
    # - Inventory jobs
    # - Select jobs
    member sha256_tree_hash : ::String, "SHA256TreeHash"

    # The SHA256 tree hash of the entire archive for an archive retrieval.
    # For inventory retrieval or select jobs, this field is null.
    member archive_sha256_tree_hash : ::String, "ArchiveSHA256TreeHash"

    # The retrieved byte range for archive retrieval jobs in the form
    # *StartByteValue*-*EndByteValue*. If no range was specified in the
    # archive retrieval, then the whole archive is retrieved. In this case,
    # *StartByteValue* equals 0 and *EndByteValue* equals the size of the
    # archive minus 1. For inventory retrieval or select jobs, this field is
    # null.
    member retrieval_byte_range : ::String, "RetrievalByteRange"

    # The tier to use for a select or an archive retrieval. Valid values are
    # `Expedited`, `Standard`, or `Bulk`. `Standard` is the default.
    member tier : ::String, "Tier"

    # Parameters used for range inventory retrieval.
    member inventory_retrieval_parameters : AWS::Glacier::InventoryRetrievalJobDescription, "InventoryRetrievalParameters"

    # Contains the job output location.
    member job_output_path : ::String, "JobOutputPath"

    # Contains the parameters used for a select.
    member select_parameters : AWS::Glacier::SelectParameters, "SelectParameters"

    # Contains the location where the data from the select job is stored.
    member output_location : AWS::Glacier::OutputLocation, "OutputLocation"

    define_shape_methods
  end

  # Contains information about a grant.
  class Grant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The grantee.
    member grantee : AWS::Glacier::Grantee, "Grantee"

    # Specifies the permission given to the grantee.
    member permission : (AWS::Glacier::Permission | ::String), "Permission", converter: AWS::Glacier::Converters::Permission

    define_shape_methods
  end

  # Contains information about the grantee.
  class Grantee
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Type of grantee
    member type_ : (AWS::Glacier::Type | ::String), "Type", converter: AWS::Glacier::Converters::Type, required: true

    # Screen name of the grantee.
    member display_name : ::String, "DisplayName"

    # URI of the grantee group.
    member uri : ::String, "URI"

    # The canonical user ID of the grantee.
    member id : ::String, "ID"

    # Email address of the grantee.
    member email_address : ::String, "EmailAddress"

    define_shape_methods
  end

  # Provides options for initiating an Amazon Glacier job.
  class InitiateJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # Provides options for specifying job information.
    member job_parameters : AWS::Glacier::JobParameters, "jobParameters", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  class InitiateJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The relative URI path of the job.
    member location : ::String, "location", ignore_serialize: true, http: {location: :header, wire: "Location"}

    # The ID of the job.
    member job_id : ::String, "jobId", ignore_serialize: true, http: {location: :header, wire: "x-amz-job-id"}

    # The path to the location of where the select results are stored.
    member job_output_path : ::String, "jobOutputPath", ignore_serialize: true, http: {location: :header, wire: "x-amz-job-output-path"}

    define_shape_methods
  end

  # Provides options for initiating a multipart upload to an Amazon Glacier
  # vault.
  class InitiateMultipartUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # The archive description that you are uploading in parts.
    #
    # The part size must be a megabyte (1024 KB) multiplied by a power of 2,
    # for example 1048576 (1 MB), 2097152 (2 MB), 4194304 (4 MB), 8388608 (8
    # MB), and so on. The minimum allowable part size is 1 MB, and the
    # maximum is 4 GB (4096 MB).
    member archive_description : ::String, "archiveDescription", ignore_serialize: true, http: {location: :header, wire: "x-amz-archive-description"}

    # The size of each part except the last, in bytes. The last part can be
    # smaller than this part size.
    member part_size : ::String, "partSize", ignore_serialize: true, http: {location: :header, wire: "x-amz-part-size"}

    define_shape_methods
  end

  # The Amazon Glacier response to your request.
  class InitiateMultipartUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The relative URI path of the multipart upload ID Amazon Glacier
    # created.
    member location : ::String, "location", ignore_serialize: true, http: {location: :header, wire: "Location"}

    # The ID of the multipart upload. This value is also included as part of
    # the location.
    member upload_id : ::String, "uploadId", ignore_serialize: true, http: {location: :header, wire: "x-amz-multipart-upload-id"}

    define_shape_methods
  end

  # The input values for `InitiateVaultLock`.
  class InitiateVaultLockRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID. This value must match the
    # AWS account ID associated with the credentials used to sign the
    # request. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you specify your account ID, do not include any hyphens ('-') in
    # the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # The vault lock policy as a JSON string, which uses "\" as an escape
    # character.
    member policy : AWS::Glacier::VaultLockPolicy, "policy", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  class InitiateVaultLockResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The lock ID, which is used to complete the vault locking process.
    member lock_id : ::String, "lockId", ignore_serialize: true, http: {location: :header, wire: "x-amz-lock-id"}

    define_shape_methods
  end

  # Describes how the archive is serialized.
  class InputSerialization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the serialization of a CSV-encoded object.
    member csv : AWS::Glacier::CSVInput, "csv"

    define_shape_methods
  end

  struct InsufficientCapacityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "type"

    member code : ::String, "code"

    member message : ::String, "message"

    define_shape_methods
  end

  # Returned if there is insufficient capacity to process this expedited
  # request. This error only applies to expedited retrievals and not to
  # standard or bulk retrievals.
  class InsufficientCapacityException < ServiceError
    json_error InsufficientCapacityExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Client
    member type_ : ::String, "type"

    # 400 Bad Request
    member code : ::String, "code"

    # Returned if a parameter of the request is incorrectly specified.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned if a parameter of the request is incorrectly specified.
  class InvalidParameterValueException < ServiceError
    json_error InvalidParameterValueExceptionPayload, message: message, message_key: "message"
  end

  # Describes the options for a range inventory retrieval job.
  class InventoryRetrievalJobDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The output format for the vault inventory list, which is set by the
    # **InitiateJob** request when initiating a job to retrieve a vault
    # inventory. Valid values are `CSV` and `JSON`.
    member format : ::String, "Format"

    # The start of the date range in Universal Coordinated Time (UTC) for
    # vault inventory retrieval that includes archives created on or after
    # this date. This value should be a string in the ISO 8601 date format,
    # for example `2013-03-20T17:03:43Z`.
    member start_date : ::String, "StartDate"

    # The end of the date range in UTC for vault inventory retrieval that
    # includes archives created before this date. This value should be a
    # string in the ISO 8601 date format, for example
    # `2013-03-20T17:03:43Z`.
    member end_date : ::String, "EndDate"

    # The maximum number of inventory items returned per vault inventory
    # retrieval request. This limit is set when initiating the job with the
    # a **InitiateJob** request.
    member limit : ::String, "Limit"

    # An opaque string that represents where to continue pagination of the
    # vault inventory retrieval results. You use the marker in a new
    # **InitiateJob** request to obtain additional inventory items. If there
    # are no more inventory items, this value is `null`. For more
    # information, see [Range Inventory
    # Retrieval](https://docs.aws.amazon.com/amazonglacier/latest/dev/api-initiate-job-post.html#api-initiate-job-post-vault-inventory-list-filtering).
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # Provides options for specifying a range inventory retrieval job.
  class InventoryRetrievalJobInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The start of the date range in UTC for vault inventory retrieval that
    # includes archives created on or after this date. This value should be
    # a string in the ISO 8601 date format, for example
    # `2013-03-20T17:03:43Z`.
    member start_date : ::String, "StartDate"

    # The end of the date range in UTC for vault inventory retrieval that
    # includes archives created before this date. This value should be a
    # string in the ISO 8601 date format, for example
    # `2013-03-20T17:03:43Z`.
    member end_date : ::String, "EndDate"

    # Specifies the maximum number of inventory items returned per vault
    # inventory retrieval request. Valid values are greater than or equal to
    # 1.
    member limit : ::String, "Limit"

    # An opaque string that represents where to continue pagination of the
    # vault inventory retrieval results. You use the marker in a new
    # **InitiateJob** request to obtain additional inventory items. If there
    # are no more inventory items, this value is `null`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # Provides options for defining a job.
  class JobParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When initiating a job to retrieve a vault inventory, you can
    # optionally add this parameter to your request to specify the output
    # format. If you are initiating an inventory job and do not specify a
    # Format field, JSON is the default format. Valid values are "CSV" and
    # "JSON".
    member format : ::String, "Format"

    # The job type. You can initiate a job to perform a select query on an
    # archive, retrieve an archive, or get an inventory of a vault. Valid
    # values are "select", "archive-retrieval" and "inventory-retrieval".
    member type_ : ::String, "Type"

    # The ID of the archive that you want to retrieve. This field is
    # required only if `Type` is set to `select` or
    # `archive-retrieval`code>. An error occurs if you specify this request
    # parameter for an inventory retrieval job request.
    member archive_id : ::String, "ArchiveId"

    # The optional description for the job. The description must be less
    # than or equal to 1,024 bytes. The allowable characters are 7-bit ASCII
    # without control codes-specifically, ASCII values 32-126 decimal or
    # 0x20-0x7E hexadecimal.
    member description : ::String, "Description"

    # The Amazon SNS topic ARN to which Amazon Glacier sends a notification
    # when the job is completed and the output is ready for you to download.
    # The specified topic publishes the notification to its subscribers. The
    # SNS topic must exist.
    member sns_topic : ::String, "SNSTopic"

    # The byte range to retrieve for an archive retrieval. in the form
    # "*StartByteValue*-*EndByteValue*" If not specified, the whole archive
    # is retrieved. If specified, the byte range must be megabyte
    # (1024*1024) aligned which means that *StartByteValue* must be
    # divisible by 1 MB and *EndByteValue* plus 1 must be divisible by 1 MB
    # or be the end of the archive specified as the archive byte size value
    # minus 1. If RetrievalByteRange is not megabyte aligned, this operation
    # returns a 400 response.
    #
    # An error occurs if you specify this field for an inventory retrieval
    # job request.
    member retrieval_byte_range : ::String, "RetrievalByteRange"

    # The tier to use for a select or an archive retrieval job. Valid values
    # are `Expedited`, `Standard`, or `Bulk`. `Standard` is the default.
    member tier : ::String, "Tier"

    # Input parameters used for range inventory retrieval.
    member inventory_retrieval_parameters : AWS::Glacier::InventoryRetrievalJobInput, "InventoryRetrievalParameters"

    # Contains the parameters that define a job.
    member select_parameters : AWS::Glacier::SelectParameters, "SelectParameters"

    # Contains information about the location where the select job results
    # are stored.
    member output_location : AWS::Glacier::OutputLocation, "OutputLocation"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Client
    member type_ : ::String, "type"

    # 400 Bad Request
    member code : ::String, "code"

    # Returned if the request results in a vault limit or tags limit being
    # exceeded.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned if the request results in a vault or account limit being
  # exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Provides options for retrieving a job list for an Amazon Glacier vault.
  class ListJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # The maximum number of jobs to be returned. The default limit is 50.
    # The number of jobs returned might be fewer than the specified limit,
    # but the number of returned jobs never exceeds the limit.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # An opaque string used for pagination. This value specifies the job at
    # which the listing of jobs should begin. Get the marker value from a
    # previous List Jobs response. You only need to include the marker if
    # you are continuing the pagination of results started in a previous
    # List Jobs request.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The type of job status to return. You can specify the following
    # values: `InProgress`, `Succeeded`, or `Failed`.
    member statuscode : ::String, "statuscode", ignore_serialize: true, http: {location: :query, wire: "statuscode"}

    # The state of the jobs to return. You can specify `true` or `false`.
    member completed : ::String, "completed", ignore_serialize: true, http: {location: :query, wire: "completed"}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  class ListJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of job objects. Each job object contains metadata describing
    # the job.
    member job_list : ::Array(AWS::Glacier::GlacierJobDescription), "JobList"

    # An opaque string used for pagination that specifies the job at which
    # the listing of jobs should begin. You get the `marker` value from a
    # previous List Jobs response. You only need to include the marker if
    # you are continuing the pagination of the results started in a previous
    # List Jobs request.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # Provides options for retrieving list of in-progress multipart uploads
  # for an Amazon Glacier vault.
  class ListMultipartUploadsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # Specifies the maximum number of uploads returned in the response body.
    # If this value is not specified, the List Uploads operation returns up
    # to 50 uploads.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # An opaque string used for pagination. This value specifies the upload
    # at which the listing of uploads should begin. Get the marker value
    # from a previous List Uploads response. You need only include the
    # marker if you are continuing the pagination of results started in a
    # previous List Uploads request.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  class ListMultipartUploadsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of in-progress multipart uploads.
    member uploads_list : ::Array(AWS::Glacier::UploadListElement), "UploadsList"

    # An opaque string that represents where to continue pagination of the
    # results. You use the marker in a new List Multipart Uploads request to
    # obtain more uploads in the list. If there are no more uploads, this
    # value is `null`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  # Provides options for retrieving a list of parts of an archive that have
  # been uploaded in a specific multipart upload.
  class ListPartsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # **Required.**
    # The upload ID of the multipart upload.
    member upload_id : ::String, "uploadId", ignore_serialize: true, required: true, http: {location: :label, wire: "uploadId"}

    # An opaque string used for pagination. This value specifies the part at
    # which the listing of parts should begin. Get the marker value from the
    # response of a previous List Parts response. You need only include the
    # marker if you are continuing the pagination of results started in a
    # previous List Parts request.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The maximum number of parts to be returned. The default limit is 50.
    # The number of parts returned might be fewer than the specified limit,
    # but the number of returned parts never exceeds the limit.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  class ListPartsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the upload to which the parts are associated.
    member multipart_upload_id : ::String, "MultipartUploadId"

    # The Amazon Resource Name (ARN) of the vault to which the multipart
    # upload was initiated.
    member vault_arn : ::String, "VaultARN"

    # The description of the archive that was specified in the Initiate
    # Multipart Upload request.
    member archive_description : ::String, "ArchiveDescription"

    # The part size in bytes. This is the same value that you specified in
    # the Initiate Multipart Upload request.
    member part_size_in_bytes : ::Int64, "PartSizeInBytes", default: 0_i64

    # The UTC time at which the multipart upload was initiated.
    member creation_date : ::String, "CreationDate"

    # A list of the part sizes of the multipart upload. Each object in the
    # array contains a `RangeBytes` and `sha256-tree-hash` name/value pair.
    member parts : ::Array(AWS::Glacier::PartListElement), "Parts"

    # An opaque string that represents where to continue pagination of the
    # results. You use the marker in a new List Parts request to obtain more
    # jobs in the list. If there are no more parts, this value is `null`.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class ListProvisionedCapacityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS account ID of the account that owns the vault. You can either
    # specify an AWS account ID or optionally a single '-' (hyphen), in
    # which case Amazon Glacier uses the AWS account ID associated with the
    # credentials used to sign the request. If you use an account ID, don't
    # include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    define_shape_methods
  end

  class ListProvisionedCapacityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response body contains the following JSON fields.
    member provisioned_capacity_list : ::Array(AWS::Glacier::ProvisionedCapacityDescription), "ProvisionedCapacityList"

    define_shape_methods
  end

  # The input value for `ListTagsForVaultInput`.
  class ListTagsForVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  class ListTagsForVaultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags attached to the vault. Each tag is composed of a key and a
    # value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Provides options to retrieve the vault list owned by the calling user's
  # account. The list provides metadata information for each vault.
  class ListVaultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID. This value must match the
    # AWS account ID associated with the credentials used to sign the
    # request. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you specify your account ID, do not include any hyphens ('-') in
    # the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # A string used for pagination. The marker specifies the vault ARN after
    # which the listing of vaults should begin.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The maximum number of vaults to be returned. The default limit is 10.
    # The number of vaults returned might be fewer than the specified limit,
    # but the number of returned vaults never exceeds the limit.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # Contains the Amazon Glacier response to your request.
  class ListVaultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of vaults.
    member vault_list : ::Array(AWS::Glacier::DescribeVaultResponse), "VaultList"

    # The vault ARN at which to continue pagination of the results. You use
    # the marker in another List Vaults request to obtain more vaults in the
    # list.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  struct MissingParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Client.
    member type_ : ::String, "type"

    # 400 Bad Request
    member code : ::String, "code"

    # Returned if no authentication data is found for the request.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned if a required header or parameter is missing from the request.
  class MissingParameterValueException < ServiceError
    json_error MissingParameterValueExceptionPayload, message: message, message_key: "message"
  end

  struct NoLongerSupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Client
    member type_ : ::String, "type"

    # 400 Bad Request
    member code : ::String, "code"

    # This API is no longer supported for new accounts. Please use Amazon S3
    # Glacier storage classes instead.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned if the request was made by a customer with no Amazon Glacier
  # storage. The request is denied as the API is no longer supported for new
  # customers. Please use Amazon S3 Glacier storage classes instead.
  class NoLongerSupportedException < ServiceError
    json_error NoLongerSupportedExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about the location where the select job results are
  # stored.
  class OutputLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes an S3 location that will receive the results of the job
    # request.
    member s3 : AWS::Glacier::S3Location, "S3"

    define_shape_methods
  end

  # Describes how the select output is serialized.
  class OutputSerialization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the serialization of CSV-encoded query results.
    member csv : AWS::Glacier::CSVOutput, "csv"

    define_shape_methods
  end

  # A list of the part sizes of the multipart upload.
  class PartListElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The byte range of a part, inclusive of the upper value of the range.
    member range_in_bytes : ::String, "RangeInBytes"

    # The SHA256 tree hash value that Amazon Glacier calculated for the
    # part. This field is never `null`.
    member sha256_tree_hash : ::String, "SHA256TreeHash"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Glacier::Permission, Permission,
    {FullControl, "FULL_CONTROL", ""},
    {Write, "WRITE", ""},
    {WriteAcp, "WRITE_ACP", ""},
    {Read, "READ", ""},
    {ReadAcp, "READ_ACP", ""},
  )

  struct PolicyEnforcedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Client
    member type_ : ::String, "type"

    # PolicyEnforcedException
    member code : ::String, "code"

    # InitiateJob request denied by current data retrieval policy.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned if a retrieval job would exceed the current data policy's
  # retrieval rate limit. For more information about data retrieval
  # policies,
  class PolicyEnforcedException < ServiceError
    json_error PolicyEnforcedExceptionPayload, message: message, message_key: "message"
  end

  # The definition for a provisioned capacity unit.
  class ProvisionedCapacityDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID that identifies the provisioned capacity unit.
    member capacity_id : ::String, "CapacityId"

    # The date that the provisioned capacity unit was purchased, in
    # Universal Coordinated Time (UTC).
    member start_date : ::String, "StartDate"

    # The date that the provisioned capacity unit expires, in Universal
    # Coordinated Time (UTC).
    member expiration_date : ::String, "ExpirationDate"

    define_shape_methods
  end

  class PurchaseProvisionedCapacityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS account ID of the account that owns the vault. You can either
    # specify an AWS account ID or optionally a single '-' (hyphen), in
    # which case Amazon Glacier uses the AWS account ID associated with the
    # credentials used to sign the request. If you use an account ID, don't
    # include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    define_shape_methods
  end

  class PurchaseProvisionedCapacityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID that identifies the provisioned capacity unit.
    member capacity_id : ::String, "capacityId", ignore_serialize: true, http: {location: :header, wire: "x-amz-capacity-id"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Glacier::QuoteFields, QuoteFields,
    {Always, "ALWAYS", ""},
    {AsNeeded, "ASNEEDED", ""},
  )

  # The input value for `RemoveTagsFromVaultInput`.
  class RemoveTagsFromVaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # A list of tag keys. Each corresponding tag is removed from the vault.
    member tag_keys : ::Array(::String), "TagKeys"

    define_shape_methods
  end

  struct RequestTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Client
    member type_ : ::String, "type"

    # 408 Request Timeout
    member code : ::String, "code"

    # Returned if, when uploading an archive, Amazon Glacier times out while
    # receiving the upload.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned if, when uploading an archive, Amazon Glacier times out while
  # receiving the upload.
  class RequestTimeoutException < ServiceError
    json_error RequestTimeoutExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Client
    member type_ : ::String, "type"

    # 404 Not Found
    member code : ::String, "code"

    # Returned if the specified resource (such as a vault, upload ID, or job
    # ID) doesn't exist.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned if the specified resource (such as a vault, upload ID, or job
  # ID) doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about the location in Amazon S3 where the select
  # job results are stored.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the Amazon S3 bucket where the job results are stored.
    member bucket_name : ::String, "BucketName"

    # The prefix that is prepended to the results for this request.
    member prefix : ::String, "Prefix"

    # Contains information about the encryption used to store the job
    # results in Amazon S3.
    member encryption : AWS::Glacier::Encryption, "Encryption"

    # The canned access control list (ACL) to apply to the job results.
    member canned_acl : (AWS::Glacier::CannedACL | ::String), "CannedACL", converter: AWS::Glacier::Converters::CannedACL

    # A list of grants that control access to the staged results.
    member access_control_list : ::Array(AWS::Glacier::Grant), "AccessControlList"

    # The tag-set that is applied to the job results.
    member tagging : ::Hash(::String, ::String), "Tagging"

    # A map of metadata to store with the job results in Amazon S3.
    member user_metadata : ::Hash(::String, ::String), "UserMetadata"

    # The storage class used to store the job results.
    member storage_class : (AWS::Glacier::StorageClass | ::String), "StorageClass", converter: AWS::Glacier::Converters::StorageClass

    define_shape_methods
  end

  # Contains information about the parameters used for a select.
  class SelectParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the serialization format of the object.
    member input_serialization : AWS::Glacier::InputSerialization, "InputSerialization"

    # The type of the provided expression, for example `SQL`.
    member expression_type : (AWS::Glacier::ExpressionType | ::String), "ExpressionType", converter: AWS::Glacier::Converters::ExpressionType

    # The expression that is used to select the object.
    member expression : ::String, "Expression"

    # Describes how the results of the select job are serialized.
    member output_serialization : AWS::Glacier::OutputSerialization, "OutputSerialization"

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Server
    member type_ : ::String, "type"

    # 500 Internal Server Error
    member code : ::String, "code"

    # Returned if the service cannot complete the request.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned if the service cannot complete the request.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # SetDataRetrievalPolicy input.
  class SetDataRetrievalPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID. This value must match the
    # AWS account ID associated with the credentials used to sign the
    # request. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you specify your account ID, do not include any hyphens ('-') in
    # the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # The data retrieval policy in JSON format.
    member policy : AWS::Glacier::DataRetrievalPolicy, "Policy"

    define_shape_methods
  end

  # SetVaultAccessPolicy input.
  class SetVaultAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # The vault access policy as a JSON string.
    member policy : AWS::Glacier::VaultAccessPolicy, "policy", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Provides options to configure notifications that will be sent when
  # specific events happen to a vault.
  class SetVaultNotificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, skip_validate: true, http: {location: :label, wire: "accountId", label_default: "-"}

    # **Required.**
    # The name of the vault.
    member vault_name : ::String, "vaultName", ignore_serialize: true, required: true, http: {location: :label, wire: "vaultName"}

    # Provides options for specifying notification configuration.
    member vault_notification_config : AWS::Glacier::VaultNotificationConfig, "vaultNotificationConfig", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Glacier::StatusCode, StatusCode,
    {InProgress, "InProgress", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Glacier::StorageClass, StorageClass,
    {Standard, "STANDARD", ""},
    {ReducedRedundancy, "REDUCED_REDUNDANCY", ""},
    {StandardInfrequentAccess, "STANDARD_IA", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Glacier::Type, Type,
    {AmazonCustomerByEmail, "AmazonCustomerByEmail", ""},
    {CanonicalUser, "CanonicalUser", ""},
    {Group, "Group", ""},
  )

  # Provides options to add an archive to a vault.
  class UploadArchiveRequest
    include ::JSON::Serializable

    # **Required.**
    # The name of the vault.
    @[::JSON::Field(key: "vaultName", ignore_serialize: true)]
    @vault_name : ::String? = nil
    define_field_accessors(vault_name, ::String)

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    @[::JSON::Field(key: "accountId", ignore_serialize: true)]
    @account_id : ::String? = nil
    define_field_accessors(account_id, ::String)

    # The optional description of the archive you are uploading.
    @[::JSON::Field(key: "archiveDescription", ignore_serialize: true)]
    @archive_description : ::String? = nil
    define_field_accessors(archive_description, ::String)

    # The SHA256 tree hash of the data being uploaded.
    @[::JSON::Field(key: "checksum", ignore_serialize: true)]
    @checksum : ::String? = nil
    define_field_accessors(checksum, ::String)

    # The data to upload.
    @[::JSON::Field(key: "body", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @body : ::IO? = nil
    define_field_accessors(body, ::IO)

    def initialize(
      @vault_name : ::String? = nil,
      @account_id : ::String? = nil,
      @archive_description : ::String? = nil,
      @checksum : ::String? = nil,
      @body : ::IO? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __archive_description = @archive_description
      headers.add("x-amz-archive-description", AWS::Core::HttpField.to_header(__archive_description)) unless __archive_description.nil?
      __checksum = @checksum
      headers.add("x-amz-sha256-tree-hash", AWS::Core::HttpField.to_header(__checksum)) unless __checksum.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("UploadArchiveRequest", "vault_name") if @vault_name.nil?
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.archive_description = AWS::Core::HttpField.from_header(response.headers["x-amz-archive-description"]?, ::String)
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-sha256-tree-hash"]?, ::String)
      result.body = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.body = __body_io
      result.archive_description = AWS::Core::HttpField.from_header(response.headers["x-amz-archive-description"]?, ::String)
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-sha256-tree-hash"]?, ::String)
      result
    end
  end

  # A list of in-progress multipart uploads for a vault.
  class UploadListElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a multipart upload.
    member multipart_upload_id : ::String, "MultipartUploadId"

    # The Amazon Resource Name (ARN) of the vault that contains the archive.
    member vault_arn : ::String, "VaultARN"

    # The description of the archive that was specified in the Initiate
    # Multipart Upload request.
    member archive_description : ::String, "ArchiveDescription"

    # The part size, in bytes, specified in the Initiate Multipart Upload
    # request. This is the size of all the parts in the upload except the
    # last part, which may be smaller than this size.
    member part_size_in_bytes : ::Int64, "PartSizeInBytes", default: 0_i64

    # The UTC time at which the multipart upload was initiated.
    member creation_date : ::String, "CreationDate"

    define_shape_methods
  end

  # Provides options to upload a part of an archive in a multipart upload
  # operation.
  class UploadMultipartPartRequest
    include ::JSON::Serializable

    # **Required.**
    # The `AccountId` value is the AWS account ID of the account that owns
    # the vault. You can either specify an AWS account ID or optionally a
    # single '`-`' (hyphen), in which case Amazon Glacier uses the AWS
    # account ID associated with the credentials used to sign the request.
    # If you use an account ID, do not include any hyphens ('-') in the ID.
    @[::JSON::Field(key: "accountId", ignore_serialize: true)]
    @account_id : ::String? = nil
    define_field_accessors(account_id, ::String)

    # **Required.**
    # The name of the vault.
    @[::JSON::Field(key: "vaultName", ignore_serialize: true)]
    @vault_name : ::String? = nil
    define_field_accessors(vault_name, ::String)

    # **Required.**
    # The upload ID of the multipart upload.
    @[::JSON::Field(key: "uploadId", ignore_serialize: true)]
    @upload_id : ::String? = nil
    define_field_accessors(upload_id, ::String)

    # The SHA256 tree hash of the data being uploaded.
    @[::JSON::Field(key: "checksum", ignore_serialize: true)]
    @checksum : ::String? = nil
    define_field_accessors(checksum, ::String)

    # Identifies the range of bytes in the assembled archive that will be
    # uploaded in this part. Amazon Glacier uses this information to
    # assemble the archive in the proper sequence. The format of this header
    # follows RFC 2616. An example header is Content-Range:bytes
    # 0-4194303/*.
    @[::JSON::Field(key: "range", ignore_serialize: true)]
    @range : ::String? = nil
    define_field_accessors(range, ::String)

    # The data to upload.
    @[::JSON::Field(key: "body", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @body : ::IO? = nil
    define_field_accessors(body, ::IO)

    def initialize(
      @account_id : ::String? = nil,
      @vault_name : ::String? = nil,
      @upload_id : ::String? = nil,
      @checksum : ::String? = nil,
      @range : ::String? = nil,
      @body : ::IO? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __checksum = @checksum
      headers.add("x-amz-sha256-tree-hash", AWS::Core::HttpField.to_header(__checksum)) unless __checksum.nil?
      __range = @range
      headers.add("Content-Range", AWS::Core::HttpField.to_header(__range)) unless __range.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("UploadMultipartPartRequest", "vault_name") if @vault_name.nil?
      raise ::AWS::MissingRequiredFieldError.new("UploadMultipartPartRequest", "upload_id") if @upload_id.nil?
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-sha256-tree-hash"]?, ::String)
      result.range = AWS::Core::HttpField.from_header(response.headers["Content-Range"]?, ::String)
      result.body = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.body = __body_io
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-sha256-tree-hash"]?, ::String)
      result.range = AWS::Core::HttpField.from_header(response.headers["Content-Range"]?, ::String)
      result
    end
  end

  # Contains the Amazon Glacier response to your request.
  class UploadMultipartPartResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The SHA256 tree hash that Amazon Glacier computed for the uploaded
    # part.
    member checksum : ::String, "checksum", ignore_serialize: true, http: {location: :header, wire: "x-amz-sha256-tree-hash"}

    define_shape_methods
  end

  # Contains the vault access policy.
  class VaultAccessPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The vault access policy.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  # Contains the vault lock policy.
  class VaultLockPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The vault lock policy.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  # Represents a vault's notification configuration.
  class VaultNotificationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Simple Notification Service (Amazon SNS) topic Amazon
    # Resource Name (ARN).
    member sns_topic : ::String, "SNSTopic"

    # A list of one or more events for which Amazon Glacier will send a
    # notification to the specified Amazon SNS topic.
    member events : ::Array(::String), "Events"

    define_shape_methods
  end
end
