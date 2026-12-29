require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Omics
  class AbortMultipartReadSetUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sequence store ID for the store involved in the multipart upload.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # **Required.**
    # The ID for the multipart upload.
    member upload_id : ::String, "uploadId", ignore_serialize: true, required: true, http: {location: :label, wire: "uploadId"}

    define_shape_methods
  end

  class AbortMultipartReadSetUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::Accelerators, Accelerators,
    {Gpu, "GPU", ""},
  )

  class AcceptShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource share.
    member share_id : ::String, "shareId", ignore_serialize: true, required: true, http: {location: :label, wire: "shareId"}

    define_shape_methods
  end

  class AcceptShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the resource share.
    member status : (AWS::Omics::ShareStatus | ::String), "status", converter: AWS::Omics::Converters::ShareStatus

    define_shape_methods
  end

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

  # A read set activation job filter.
  class ActivateReadSetFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter's status.
    member status : (AWS::Omics::ReadSetActivationJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetActivationJobStatus

    # The filter's start date.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter

    # The filter's end date.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A read set activation job.
  class ActivateReadSetJobItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::ReadSetActivationJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetActivationJobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # When the job completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A source for a read set activation job.
  class ActivateReadSetSourceItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source's read set ID.
    member read_set_id : ::String, "readSetId", required: true

    # **Required.**
    # The source's status.
    member status : (AWS::Omics::ReadSetActivationJobItemStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetActivationJobItemStatus, required: true

    # The source's status message.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  # Details about an imported annotation item.
  class AnnotationImportItemDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source file's location in Amazon S3.
    member source : ::String, "source", required: true

    # **Required.**
    # The item's job status.
    member job_status : (AWS::Omics::JobStatus | ::String), "jobStatus", converter: AWS::Omics::Converters::JobStatus, required: true

    define_shape_methods
  end

  # A source for an annotation import job.
  class AnnotationImportItemSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source file's location in Amazon S3.
    member source : ::String, "source", required: true

    define_shape_methods
  end

  # An annotation import job.
  class AnnotationImportJobItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's destination annotation store.
    member destination_name : ::String, "destinationName", required: true

    # **Required.**
    # The name of the annotation store version.
    member version_name : ::String, "versionName", required: true

    # **Required.**
    # The job's service role ARN.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::JobStatus | ::String), "status", converter: AWS::Omics::Converters::JobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the job was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # When the job completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    # The job's left normalization setting.
    member run_left_normalization : ::Bool, "runLeftNormalization", default: false

    # The annotation schema generated by the parsed annotation data.
    member annotation_fields : ::Hash(::String, ::String), "annotationFields"

    define_shape_methods
  end

  # An annotation store.
  class AnnotationStoreItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The store's genome reference.
    member reference : AWS::Omics::ReferenceItem::Type, "reference", converter: AWS::Omics::ReferenceItem, required: true

    # **Required.**
    # The store's status.
    member status : (AWS::Omics::StoreStatus | ::String), "status", converter: AWS::Omics::Converters::StoreStatus, required: true

    # **Required.**
    # The store's ARN.
    member store_arn : ::String, "storeArn", required: true

    # **Required.**
    # The store's name.
    member name : ::String, "name", required: true

    # **Required.**
    # The store's file format.
    member store_format : (AWS::Omics::StoreFormat | ::String), "storeFormat", converter: AWS::Omics::Converters::StoreFormat, required: true

    # **Required.**
    # The store's description.
    member description : ::String, "description", required: true

    # **Required.**
    # The store's server-side encryption (SSE) settings.
    member sse_config : AWS::Omics::SseConfig, "sseConfig", required: true

    # **Required.**
    # The store's creation time.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the store was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The store's status message.
    member status_message : ::String, "statusMessage", required: true

    # **Required.**
    # The store's size in bytes.
    member store_size_bytes : ::Int64, "storeSizeBytes", required: true

    define_shape_methods
  end

  # Annotation store versions.
  class AnnotationStoreVersionItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store ID for an annotation store version.
    member store_id : ::String, "storeId", required: true

    # **Required.**
    # The annotation store version ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of an annotation store version.
    member status : (AWS::Omics::VersionStatus | ::String), "status", converter: AWS::Omics::Converters::VersionStatus, required: true

    # **Required.**
    # The Arn for an annotation store version.
    member version_arn : ::String, "versionArn", required: true

    # **Required.**
    # A name given to an annotation store version to distinguish it from
    # others.
    member name : ::String, "name", required: true

    # **Required.**
    # The name of an annotation store version.
    member version_name : ::String, "versionName", required: true

    # **Required.**
    # The description of an annotation store version.
    member description : ::String, "description", required: true

    # **Required.**
    # The time stamp for when an annotation store version was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time stamp for when an annotation store version was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The status of an annotation store version.
    member status_message : ::String, "statusMessage", required: true

    # **Required.**
    # The size of an annotation store version in Bytes.
    member version_size_bytes : ::Int64, "versionSizeBytes", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::AnnotationType, AnnotationType,
    {Generic, "GENERIC", "Generic text file. No genomic information"},
    {ChrPos, "CHR_POS", "Contains contig and 1-base position"},
    {ChrPosRefAlt, "CHR_POS_REF_ALT", "Contains contig, 1-base position, ref and alt allele information"},
    {ChrStartEndOneBase, "CHR_START_END_ONE_BASE", "Contains contig, start, and end positions. Coordinates are 1-based"},
    {ChrStartEndRefAltOneBase, "CHR_START_END_REF_ALT_ONE_BASE", "Contains contig, start, end, ref and alt allele information. Coordinates\nare 1-based"},
    {ChrStartEndZeroBase, "CHR_START_END_ZERO_BASE", "Contains contig, start, and end positions. Coordinates are 0-based"},
    {ChrStartEndRefAltZeroBase, "CHR_START_END_REF_ALT_ZERO_BASE", "Contains contig, start, end, ref and alt allele information. Coordinates\nare 0-based"},
  )

  class BatchDeleteReadSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The read sets' IDs.
    member ids : ::Array(::String), "ids", required: true

    # **Required.**
    # The read sets' sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    define_shape_methods
  end

  class BatchDeleteReadSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Errors returned by individual delete operations.
    member errors : ::Array(AWS::Omics::ReadSetBatchError), "errors"

    define_shape_methods
  end

  # A summary of a batch returned by `ListBatch`.
  class BatchListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The batch identifier.
    member id : ::String, "id"

    # The batch name.
    member name : ::String, "name"

    # The current batch status.
    member status : (AWS::Omics::BatchStatus | ::String), "status", converter: AWS::Omics::Converters::BatchStatus

    # The timestamp when the batch was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The total number of runs in the batch.
    member total_runs : ::Int32, "totalRuns"

    # The identifier of the workflow used for the batch.
    member workflow_id : ::String, "workflowId"

    define_shape_methods
  end

  # A union type representing per-run configurations for the batch. Specify
  # exactly one of the following members.
  module BatchRunSettings
    module Readers
      define_variant_readers(
        {as_inline_settings, Variants::InlineSettings, ::Array(AWS::Omics::InlineSetting)},
        {as_s3_uri_settings, Variants::S3UriSettings, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A list of per-run configurations provided inline in the request. Each
      # entry must include a unique `runSettingId`. Supports up to 100
      # entries. For batches with more than 100 runs, use `s3UriSettings`.
      class InlineSettings
        getter value : ::Array(AWS::Omics::InlineSetting)

        def initialize(@value : ::Array(AWS::Omics::InlineSetting))
        end

        include Readers
        override_variant_reader(as_inline_settings, ::Array(AWS::Omics::InlineSetting))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Omics::InlineSetting
          pull.read_array { arr << AWS::Omics::InlineSetting.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An Amazon S3 URI pointing to a JSON file containing per-run
      # configurations. The file must be a JSON array in the same format as
      # `inlineSettings`. Supports up to 100,000 run configurations. The
      # maximum file size is 6 GB.
      #
      # The IAM service role in `roleArn` must have read access to this S3
      # object. HealthOmics validates access to the file during the
      # synchronous API call and records the file's ETag. If the file is
      # modified after submission, the batch fails.
      class S3UriSettings
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_uri_settings, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::InlineSettings | Variants::S3UriSettings | Unknown

    define_variant_factories(
      {inline_settings, InlineSettings, ::Array(AWS::Omics::InlineSetting)},
      {s3_uri_settings, S3UriSettings, ::String},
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
                 when "inlineSettings" then Variants::InlineSettings.new(pull)
                 when "s3UriSettings"  then Variants::S3UriSettings.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "BatchRunSettings",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BatchRunSettings",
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
              in Variants::InlineSettings then "inlineSettings"
              in Variants::S3UriSettings  then "s3UriSettings"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Omics::BatchRunSettings::Unknown"))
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
        pull.read_array { arr << ::AWS::Omics::BatchRunSettings.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Omics::BatchRunSettings.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Omics::BatchRunSettings.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Omics::BatchRunSettings.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::BatchStatus, BatchStatus,
    {Creating, "CREATING", ""},
    {Pending, "PENDING", ""},
    {Submitting, "SUBMITTING", ""},
    {Inprogress, "INPROGRESS", ""},
    {Stopping, "STOPPING", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
    {Processed, "PROCESSED", ""},
    {RunsDeleting, "RUNS_DELETING", ""},
    {RunsDeleteFailed, "RUNS_DELETE_FAILED", ""},
    {RunsDeleted, "RUNS_DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::CacheBehavior, CacheBehavior,
    {CacheOnFailure, "CACHE_ON_FAILURE", ""},
    {CacheAlways, "CACHE_ALWAYS", ""},
  )

  class CancelAnnotationImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job's ID.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class CancelAnnotationImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CancelRunBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier portion of the run batch ARN.
    member batch_id : ::String, "batchId", required: true

    define_shape_methods
  end

  class CancelRunBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CancelRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The run's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class CancelVariantImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job's ID.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class CancelVariantImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CompleteMultipartReadSetUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sequence store ID for the store involved in the multipart upload.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # **Required.**
    # The ID for the multipart upload.
    member upload_id : ::String, "uploadId", ignore_serialize: true, required: true, http: {location: :label, wire: "uploadId"}

    # **Required.**
    # The individual uploads or parts of a multipart upload.
    member parts : ::Array(AWS::Omics::CompleteReadSetUploadPartListItem), "parts", required: true

    define_shape_methods
  end

  class CompleteMultipartReadSetUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The read set ID created for an uploaded read set.
    member read_set_id : ::String, "readSetId", required: true

    define_shape_methods
  end

  # Part of the response to the CompleteReadSetUpload API, including
  # metadata.
  class CompleteReadSetUploadPartListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A number identifying the part in a read set upload.
    member part_number : ::Int32, "partNumber", required: true

    # **Required.**
    # The source file of the part being uploaded.
    member part_source : (AWS::Omics::ReadSetPartSource | ::String), "partSource", converter: AWS::Omics::Converters::ReadSetPartSource, required: true

    # **Required.**
    # A unique identifier used to confirm that parts are being added to the
    # correct upload.
    member checksum : ::String, "checksum", required: true

    define_shape_methods
  end

  # Minimal details for a configuration resource.
  class ConfigurationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # User-friendly name for the configuration.
    member name : ::String, "name"

    # Unique resource identifier for the configuration.
    member arn : ::String, "arn"

    # Unique identifier for the configuration.
    member uuid : ::String, "uuid"

    define_shape_methods
  end

  # Configuration list item with summary information.
  class ConfigurationListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique resource identifier for the configuration.
    member arn : ::String, "arn"

    # User-friendly name for the configuration.
    member name : ::String, "name"

    # Description for the configuration.
    member description : ::String, "description"

    # Current configuration status.
    member status : (AWS::Omics::ConfigurationStatus | ::String), "status", converter: AWS::Omics::Converters::ConfigurationStatus

    # Configuration creation timestamp.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::ConfigurationStatus, ConfigurationStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request cannot be applied to the target resource in its current
  # state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Use a container registry map to specify mappings between the ECR private
  # repository and one or more upstream registries. For more information,
  # see [Container
  # images](https://docs.aws.amazon.com/omics/latest/dev/workflows-ecr.html)
  # in the *Amazon Web Services HealthOmics User Guide*.
  class ContainerRegistryMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The mappings between upstream container registries and repository
    # prefixes in your Amazon Elastic Container Registry (Amazon ECR)
    # private registry. The list can include both pull through cache
    # mappings and mappings for registries that Amazon Web Services
    # HealthOmics copies images from.
    member registry_mappings : ::Array(AWS::Omics::RegistryMapping), "registryMappings"

    # Image mappings specify path mappings between the ECR private
    # repository and their corresponding external repositories.
    member image_mappings : ::Array(AWS::Omics::ImageMapping), "imageMappings"

    define_shape_methods
  end

  class CreateAnnotationStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The genome reference for the store's annotations.
    member reference : AWS::Omics::ReferenceItem::Type, "reference", converter: AWS::Omics::ReferenceItem

    # A name for the store.
    member name : ::String, "name"

    # A description for the store.
    member description : ::String, "description"

    # Tags for the store.
    member tags : ::Hash(::String, ::String), "tags"

    # The name given to an annotation store version to distinguish it from
    # other versions.
    member version_name : ::String, "versionName"

    # Server-side encryption (SSE) settings for the store.
    member sse_config : AWS::Omics::SseConfig, "sseConfig"

    # **Required.**
    # The annotation file format of the store.
    member store_format : (AWS::Omics::StoreFormat | ::String), "storeFormat", converter: AWS::Omics::Converters::StoreFormat, required: true

    # File parsing options for the annotation store.
    member store_options : AWS::Omics::StoreOptions::Type, "storeOptions", converter: AWS::Omics::StoreOptions

    define_shape_methods
  end

  class CreateAnnotationStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The store's status.
    member status : (AWS::Omics::StoreStatus | ::String), "status", converter: AWS::Omics::Converters::StoreStatus, required: true

    # **Required.**
    # The store's name.
    member name : ::String, "name", required: true

    # **Required.**
    # The name given to an annotation store version to distinguish it from
    # other versions.
    member version_name : ::String, "versionName", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The store's genome reference. Required for all stores except TSV
    # format with generic annotations.
    member reference : AWS::Omics::ReferenceItem::Type, "reference", converter: AWS::Omics::ReferenceItem

    # The annotation file format of the store.
    member store_format : (AWS::Omics::StoreFormat | ::String), "storeFormat", converter: AWS::Omics::Converters::StoreFormat

    # The store's file parsing options.
    member store_options : AWS::Omics::StoreOptions::Type, "storeOptions", converter: AWS::Omics::StoreOptions

    define_shape_methods
  end

  class CreateAnnotationStoreVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an annotation store version from which versions are being
    # created.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The name given to an annotation store version to distinguish it from
    # other versions.
    member version_name : ::String, "versionName", required: true

    # The description of an annotation store version.
    member description : ::String, "description"

    # The options for an annotation store version.
    member version_options : AWS::Omics::VersionOptions::Type, "versionOptions", converter: AWS::Omics::VersionOptions

    # Any tags added to annotation store version.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateAnnotationStoreVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A generated ID for the annotation store
    member id : ::String, "id", required: true

    # **Required.**
    # The name given to an annotation store version to distinguish it from
    # other versions.
    member version_name : ::String, "versionName", required: true

    # **Required.**
    # The ID for the annotation store from which new versions are being
    # created.
    member store_id : ::String, "storeId", required: true

    # **Required.**
    # The name given to an annotation store version to distinguish it from
    # other versions.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of a annotation store version.
    member status : (AWS::Omics::VersionStatus | ::String), "status", converter: AWS::Omics::Converters::VersionStatus, required: true

    # **Required.**
    # The time stamp for the creation of an annotation store version.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The options for an annotation store version.
    member version_options : AWS::Omics::VersionOptions::Type, "versionOptions", converter: AWS::Omics::VersionOptions

    define_shape_methods
  end

  class CreateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # User-friendly name for the configuration.
    member name : ::String, "name", required: true

    # Optional description for the configuration.
    member description : ::String, "description"

    # **Required.**
    # Required run-specific configurations.
    member run_configurations : AWS::Omics::RunConfigurations, "runConfigurations", required: true

    # Optional tags for the configuration.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # Optional request idempotency token. If not specified, a universally
    # unique identifier (UUID) will be automatically generated for the
    # request.
    member request_id : ::String, "requestId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique resource identifier for the configuration.
    member arn : ::String, "arn"

    # Unique identifier for the configuration.
    member uuid : ::String, "uuid"

    # User-friendly name for the configuration.
    member name : ::String, "name"

    # Description for the configuration.
    member description : ::String, "description"

    # Run-specific configurations.
    member run_configurations : AWS::Omics::RunConfigurationsResponse, "runConfigurations"

    # Current configuration status.
    member status : (AWS::Omics::ConfigurationStatus | ::String), "status", converter: AWS::Omics::Converters::ConfigurationStatus

    # Configuration creation timestamp.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # Tags for the configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateMultipartReadSetUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sequence store ID for the store that is the destination of the
    # multipart uploads.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # An idempotency token that can be used to avoid triggering multiple
    # multipart uploads.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The type of file being uploaded.
    member source_file_type : (AWS::Omics::FileType | ::String), "sourceFileType", converter: AWS::Omics::Converters::FileType, required: true

    # **Required.**
    # The source's subject ID.
    member subject_id : ::String, "subjectId", required: true

    # **Required.**
    # The source's sample ID.
    member sample_id : ::String, "sampleId", required: true

    # Where the source originated.
    member generated_from : ::String, "generatedFrom"

    # The ARN of the reference.
    member reference_arn : ::String, "referenceArn"

    # **Required.**
    # The name of the read set.
    member name : ::String, "name", required: true

    # The description of the read set.
    member description : ::String, "description"

    # Any tags to add to the read set.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateMultipartReadSetUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sequence store ID for the store that the read set will be created
    # in.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The ID for the initiated multipart upload.
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The file type of the read set source.
    member source_file_type : (AWS::Omics::FileType | ::String), "sourceFileType", converter: AWS::Omics::Converters::FileType, required: true

    # **Required.**
    # The source's subject ID.
    member subject_id : ::String, "subjectId", required: true

    # **Required.**
    # The source's sample ID.
    member sample_id : ::String, "sampleId", required: true

    # **Required.**
    # The read set source's reference ARN.
    member reference_arn : ::String, "referenceArn", required: true

    # **Required.**
    # The creation time of the multipart upload.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The source of the read set.
    member generated_from : ::String, "generatedFrom"

    # The name of the read set.
    member name : ::String, "name"

    # The description of the read set.
    member description : ::String, "description"

    # The tags to add to the read set.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateReferenceStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the store.
    member name : ::String, "name", required: true

    # A description for the store.
    member description : ::String, "description"

    # Server-side encryption (SSE) settings for the store.
    member sse_config : AWS::Omics::SseConfig, "sseConfig"

    # Tags for the store.
    member tags : ::Hash(::String, ::String), "tags"

    # To ensure that requests don't run multiple times, specify a unique
    # token for each request.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class CreateReferenceStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The store's ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The store's name.
    member name : ::String, "name"

    # The store's description.
    member description : ::String, "description"

    # The store's SSE settings.
    member sse_config : AWS::Omics::SseConfig, "sseConfig"

    define_shape_methods
  end

  class CreateRunCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Default cache behavior for runs that use this cache. Supported values
    # are:
    #
    # `CACHE_ON_FAILURE`: Caches task outputs from completed tasks for runs
    # that fail. This setting is useful if you're debugging a workflow that
    # fails after several tasks completed successfully. The subsequent run
    # uses the cache outputs for previously-completed tasks if the task
    # definition, inputs, and container in ECR are identical to the prior
    # run.
    #
    # `CACHE_ALWAYS`: Caches task outputs from completed tasks for all runs.
    # This setting is useful in development mode, but do not use it in a
    # production setting.
    #
    # If you don't specify a value, the default behavior is
    # CACHE_ON_FAILURE. When you start a run that uses this cache, you can
    # override the default cache behavior.
    #
    # For more information, see [Run cache
    # behavior](https://docs.aws.amazon.com/omics/latest/dev/how-run-cache.html#run-cache-behavior)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member cache_behavior : (AWS::Omics::CacheBehavior | ::String), "cacheBehavior", converter: AWS::Omics::Converters::CacheBehavior

    # **Required.**
    # Specify the S3 location for storing the cached task outputs. This data
    # must be immediately accessible (not in an archived state).
    member cache_s3_location : ::String, "cacheS3Location", required: true

    # Enter a description of the run cache.
    member description : ::String, "description"

    # Enter a user-friendly name for the run cache.
    member name : ::String, "name"

    # **Required.**
    # A unique request token, to ensure idempotency. If you don't specify a
    # token, Amazon Web Services HealthOmics automatically generates a
    # universally unique identifier (UUID) for the request.
    member request_id : ::String, "requestId", required: true

    # Specify one or more tags to associate with this run cache.
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Web Services account ID of the expected owner of the S3
    # bucket for the run cache. If not provided, your account ID is set as
    # the owner of the bucket.
    member cache_bucket_owner_id : ::String, "cacheBucketOwnerId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRunCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique resource identifier for the run cache.
    member arn : ::String, "arn"

    # Identifier for the run cache.
    member id : ::String, "id"

    # Run cache status.
    member status : (AWS::Omics::RunCacheStatus | ::String), "status", converter: AWS::Omics::Converters::RunCacheStatus

    # The tags associated with this run cache.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateRunGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A name for the group.
    member name : ::String, "name"

    # The maximum number of CPUs that can run concurrently across all active
    # runs in the run group.
    member max_cpus : ::Int32, "maxCpus"

    # The maximum number of runs that can be running at the same time.
    member max_runs : ::Int32, "maxRuns"

    # The maximum time for each run (in minutes). If a run exceeds the
    # maximum run time, the run fails automatically.
    member max_duration : ::Int32, "maxDuration"

    # Tags for the group.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # To ensure that requests don't run multiple times, specify a unique ID
    # for each request.
    member request_id : ::String, "requestId", required: true

    # The maximum number of GPUs that can run concurrently across all active
    # runs in the run group.
    member max_gpus : ::Int32, "maxGpus"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRunGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The group's ARN.
    member arn : ::String, "arn"

    # The group's ID.
    member id : ::String, "id"

    # Tags for the run group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateSequenceStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the store.
    member name : ::String, "name", required: true

    # A description for the store.
    member description : ::String, "description"

    # Server-side encryption (SSE) settings for the store.
    member sse_config : AWS::Omics::SseConfig, "sseConfig"

    # Tags for the store. You can configure up to 50 tags.
    member tags : ::Hash(::String, ::String), "tags"

    # An idempotency token used to dedupe retry requests so that duplicate
    # runs are not created.
    member client_token : ::String, "clientToken"

    # An S3 location that is used to store files that have failed a direct
    # upload. You can add or change the `fallbackLocation` after creating a
    # sequence store. This is not required if you are uploading files from a
    # different S3 bucket.
    member fallback_location : ::String, "fallbackLocation"

    # The ETag algorithm family to use for ingested read sets. The default
    # value is MD5up. For more information on ETags, see [ETags and data
    # provenance](https://docs.aws.amazon.com/omics/latest/dev/etags-and-provenance.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member e_tag_algorithm_family : (AWS::Omics::ETagAlgorithmFamily | ::String), "eTagAlgorithmFamily", converter: AWS::Omics::Converters::ETagAlgorithmFamily

    # The tags keys to propagate to the S3 objects associated with read sets
    # in the sequence store. These tags can be used as input to add metadata
    # to your read sets.
    member propagated_set_level_tags : ::Array(::String), "propagatedSetLevelTags"

    # S3 access configuration parameters. This specifies the parameters
    # needed to access logs stored in S3 buckets. The S3 bucket must be in
    # the same region and account as the sequence store.
    member s3_access_config : AWS::Omics::S3AccessConfig, "s3AccessConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSequenceStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The store's ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The store's name.
    member name : ::String, "name"

    # The store's description.
    member description : ::String, "description"

    # Server-side encryption (SSE) settings for the store. This contains the
    # KMS key ARN that is used to encrypt read set objects.
    member sse_config : AWS::Omics::SseConfig, "sseConfig"

    # An S3 location that is used to store files that have failed a direct
    # upload.
    member fallback_location : ::String, "fallbackLocation"

    # The algorithm family of the ETag.
    member e_tag_algorithm_family : (AWS::Omics::ETagAlgorithmFamily | ::String), "eTagAlgorithmFamily", converter: AWS::Omics::Converters::ETagAlgorithmFamily

    # The status of the sequence store.
    member status : (AWS::Omics::SequenceStoreStatus | ::String), "status", converter: AWS::Omics::Converters::SequenceStoreStatus

    # The status message of the sequence store.
    member status_message : ::String, "statusMessage"

    # The tags keys to propagate to the S3 objects associated with read sets
    # in the sequence store.
    member propagated_set_level_tags : ::Array(::String), "propagatedSetLevelTags"

    member s3_access : AWS::Omics::SequenceStoreS3Access, "s3Access"

    define_shape_methods
  end

  class CreateShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to be shared.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The principal subscriber is the account being offered shared access to
    # the resource.
    member principal_subscriber : ::String, "principalSubscriber", required: true

    # A name that the owner defines for the share.
    member share_name : ::String, "shareName"

    define_shape_methods
  end

  class CreateShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID that HealthOmics generates for the share.
    member share_id : ::String, "shareId"

    # The status of the share.
    member status : (AWS::Omics::ShareStatus | ::String), "status", converter: AWS::Omics::Converters::ShareStatus

    # The name of the share.
    member share_name : ::String, "shareName"

    define_shape_methods
  end

  class CreateVariantStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The genome reference for the store's variants.
    member reference : AWS::Omics::ReferenceItem::Type, "reference", converter: AWS::Omics::ReferenceItem, required: true

    # A name for the store.
    member name : ::String, "name"

    # A description for the store.
    member description : ::String, "description"

    # Tags for the store.
    member tags : ::Hash(::String, ::String), "tags"

    # Server-side encryption (SSE) settings for the store.
    member sse_config : AWS::Omics::SseConfig, "sseConfig"

    define_shape_methods
  end

  class CreateVariantStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The store's status.
    member status : (AWS::Omics::StoreStatus | ::String), "status", converter: AWS::Omics::Converters::StoreStatus, required: true

    # **Required.**
    # The store's name.
    member name : ::String, "name", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The store's genome reference.
    member reference : AWS::Omics::ReferenceItem::Type, "reference", converter: AWS::Omics::ReferenceItem

    define_shape_methods
  end

  class CreateWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name (optional but highly recommended) for the workflow to locate
    # relevant information in the CloudWatch logs and Amazon Web Services
    # HealthOmics console.
    member name : ::String, "name"

    # A description for the workflow.
    member description : ::String, "description"

    # The workflow engine for the workflow. By default, Amazon Web Services
    # HealthOmics detects the engine automatically from your workflow
    # definition. Provide a value if you have workflow definition files from
    # more than one engine in your zip file, or to use WDL lenient.
    #
    # WDL lenient is designed to handle workflows migrated from Cromwell. It
    # supports customer Cromwell directives and some non-conformant logic.
    # For details, see [Implicit type conversion in WDL
    # lenient](https://docs.aws.amazon.com/omics/latest/dev/workflow-wdl-type-conversion.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member engine : (AWS::Omics::WorkflowEngine | ::String), "engine", converter: AWS::Omics::Converters::WorkflowEngine

    # A ZIP archive containing the main workflow definition file and
    # dependencies that it imports for the workflow. You can use a file with
    # a ://fileb prefix instead of the Base64 string. For more information,
    # see [Workflow definition
    # requirements](https://docs.aws.amazon.com/omics/latest/dev/workflow-defn-requirements.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member definition_zip : ::Bytes, "definitionZip", converter: AWS::JSON::Base64Converter

    # The S3 URI of a definition for the workflow. The S3 bucket must be in
    # the same region as the workflow.
    member definition_uri : ::String, "definitionUri"

    # The path of the main definition file for the workflow. This parameter
    # is not required if the ZIP archive contains only one workflow
    # definition file, or if the main definition file is named “main”.
    # An example path is: `workflow-definition/main-file.wdl`.
    member main : ::String, "main"

    # A parameter template for the workflow. If this field is blank, Amazon
    # Web Services HealthOmics will automatically parse the parameter
    # template values from your workflow definition file. To override these
    # service generated default values, provide a parameter template. To
    # view an example of a parameter template, see [Parameter template
    # files](https://docs.aws.amazon.com/omics/latest/dev/parameter-templates.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member parameter_template : ::Hash(::String, AWS::Omics::WorkflowParameter), "parameterTemplate"

    # The default static storage capacity (in gibibytes) for runs that use
    # this workflow or workflow version. The `storageCapacity` can be
    # overwritten at run time. The storage capacity is not required for runs
    # with a `DYNAMIC` storage type.
    member storage_capacity : ::Int32, "storageCapacity"

    # Tags for the workflow. You can define up to 50 tags for the workflow.
    # For more information, see [Adding a
    # tag](https://docs.aws.amazon.com/omics/latest/dev/add-a-tag.html) in
    # the *Amazon Web Services HealthOmics User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # An idempotency token to ensure that duplicate workflows are not
    # created when Amazon Web Services HealthOmics submits retry requests.
    member request_id : ::String, "requestId", required: true

    # The computational accelerator specified to run the workflow.
    member accelerators : (AWS::Omics::Accelerators | ::String), "accelerators", converter: AWS::Omics::Converters::Accelerators

    # The default storage type for runs that use this workflow. The
    # `storageType` can be overridden at run time. `DYNAMIC` storage
    # dynamically scales the storage up or down, based on file system
    # utilization. `STATIC` storage allocates a fixed amount of storage. For
    # more information about dynamic and static storage types, see [Run
    # storage
    # types](https://docs.aws.amazon.com/omics/latest/dev/workflows-run-types.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member storage_type : (AWS::Omics::StorageType | ::String), "storageType", converter: AWS::Omics::Converters::StorageType

    # (Optional) Use a container registry map to specify mappings between
    # the ECR private repository and one or more upstream registries. For
    # more information, see [Container
    # images](https://docs.aws.amazon.com/omics/latest/dev/workflows-ecr.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member container_registry_map : AWS::Omics::ContainerRegistryMap, "containerRegistryMap"

    # (Optional) URI of the S3 location for the registry mapping file.
    member container_registry_map_uri : ::String, "containerRegistryMapUri"

    # The markdown content for the workflow's README file. This provides
    # documentation and usage information for users of the workflow.
    member readme_markdown : ::String, "readmeMarkdown"

    # The path to the workflow parameter template JSON file within the
    # repository. This file defines the input parameters for runs that use
    # this workflow. If not specified, the workflow will be created without
    # a parameter template.
    member parameter_template_path : ::String, "parameterTemplatePath"

    # The path to the workflow README markdown file within the repository.
    # This file provides documentation and usage information for the
    # workflow. If not specified, the `README.md` file from the root
    # directory of the repository will be used.
    member readme_path : ::String, "readmePath"

    # The repository information for the workflow definition. This allows
    # you to source your workflow definition directly from a code
    # repository.
    member definition_repository : AWS::Omics::DefinitionRepository, "definitionRepository"

    # The Amazon Web Services account ID of the expected owner of the S3
    # bucket that contains the workflow definition. If not specified, the
    # service skips the validation.
    member workflow_bucket_owner_id : ::String, "workflowBucketOwnerId"

    # The S3 URI of the README file for the workflow. This file provides
    # documentation and usage information for the workflow. Requirements
    # include:
    #
    # - The S3 URI must begin with `s3://USER-OWNED-BUCKET/`
    # - The requester must have access to the S3 bucket and object.
    # - The max README content length is 500 KiB.
    member readme_uri : ::String, "readmeUri"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The workflow's ARN.
    member arn : ::String, "arn"

    # The workflow's ID.
    member id : ::String, "id"

    # The workflow's status.
    member status : (AWS::Omics::WorkflowStatus | ::String), "status", converter: AWS::Omics::Converters::WorkflowStatus

    # The workflow's tags.
    member tags : ::Hash(::String, ::String), "tags"

    # The universally unique identifier (UUID) value for this workflow.
    member uuid : ::String, "uuid"

    define_shape_methods
  end

  class CreateWorkflowVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workflow where you are creating the new version. The
    # `workflowId` is not the UUID.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowId"}

    # **Required.**
    # A name for the workflow version. Provide a version name that is unique
    # for this workflow. You cannot change the name after HealthOmics
    # creates the version.
    #
    # The version name must start with a letter or number and it can include
    # upper-case and lower-case letters, numbers, hyphens, periods and
    # underscores. The maximum length is 64 characters. You can use a simple
    # naming scheme, such as version1, version2, version3. You can also
    # match your workflow versions with your own internal versioning
    # conventions, such as 2.7.0, 2.7.1, 2.7.2.
    member version_name : ::String, "versionName", required: true

    # A ZIP archive containing the main workflow definition file and
    # dependencies that it imports for this workflow version. You can use a
    # file with a ://fileb prefix instead of the Base64 string. For more
    # information, see Workflow definition requirements in the *Amazon Web
    # Services HealthOmics User Guide*.
    member definition_zip : ::Bytes, "definitionZip", converter: AWS::JSON::Base64Converter

    # The S3 URI of a definition for this workflow version. The S3 bucket
    # must be in the same region as this workflow version.
    member definition_uri : ::String, "definitionUri"

    # The computational accelerator for this workflow version.
    member accelerators : (AWS::Omics::Accelerators | ::String), "accelerators", converter: AWS::Omics::Converters::Accelerators

    # A description for this workflow version.
    member description : ::String, "description"

    # The workflow engine for this workflow version. This is only required
    # if you have workflow definition files from more than one engine in
    # your zip file. Otherwise, the service can detect the engine
    # automatically from your workflow definition.
    member engine : (AWS::Omics::WorkflowEngine | ::String), "engine", converter: AWS::Omics::Converters::WorkflowEngine

    # The path of the main definition file for this workflow version. This
    # parameter is not required if the ZIP archive contains only one
    # workflow definition file, or if the main definition file is named
    # “main”. An example path is: `workflow-definition/main-file.wdl`.
    member main : ::String, "main"

    # A parameter template for this workflow version. If this field is
    # blank, Amazon Web Services HealthOmics will automatically parse the
    # parameter template values from your workflow definition file. To
    # override these service generated default values, provide a parameter
    # template. To view an example of a parameter template, see [Parameter
    # template
    # files](https://docs.aws.amazon.com/omics/latest/dev/parameter-templates.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member parameter_template : ::Hash(::String, AWS::Omics::WorkflowParameter), "parameterTemplate"

    # **Required.**
    # An idempotency token to ensure that duplicate workflows are not
    # created when Amazon Web Services HealthOmics submits retry requests.
    member request_id : ::String, "requestId", required: true

    # The default storage type for runs that use this workflow version. The
    # `storageType` can be overridden at run time. `DYNAMIC` storage
    # dynamically scales the storage up or down, based on file system
    # utilization. STATIC storage allocates a fixed amount of storage. For
    # more information about dynamic and static storage types, see [Run
    # storage
    # types](https://docs.aws.amazon.com/omics/latest/dev/workflows-run-types.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member storage_type : (AWS::Omics::StorageType | ::String), "storageType", converter: AWS::Omics::Converters::StorageType

    # The default static storage capacity (in gibibytes) for runs that use
    # this workflow version. The `storageCapacity` can be overwritten at run
    # time. The storage capacity is not required for runs with a `DYNAMIC`
    # storage type.
    member storage_capacity : ::Int32, "storageCapacity"

    # Tags for this workflow version. You can define up to 50 tags for the
    # workflow. For more information, see [Adding a
    # tag](https://docs.aws.amazon.com/omics/latest/dev/add-a-tag.html) in
    # the *Amazon Web Services HealthOmics User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    # Amazon Web Services Id of the owner of the S3 bucket that contains the
    # workflow definition. You need to specify this parameter if your
    # account is not the bucket owner.
    member workflow_bucket_owner_id : ::String, "workflowBucketOwnerId"

    # (Optional) Use a container registry map to specify mappings between
    # the ECR private repository and one or more upstream registries. For
    # more information, see [Container
    # images](https://docs.aws.amazon.com/omics/latest/dev/workflows-ecr.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member container_registry_map : AWS::Omics::ContainerRegistryMap, "containerRegistryMap"

    # (Optional) URI of the S3 location for the registry mapping file.
    member container_registry_map_uri : ::String, "containerRegistryMapUri"

    # The markdown content for the workflow version's README file. This
    # provides documentation and usage information for users of this
    # specific workflow version.
    member readme_markdown : ::String, "readmeMarkdown"

    # The path to the workflow version parameter template JSON file within
    # the repository. This file defines the input parameters for runs that
    # use this workflow version. If not specified, the workflow version will
    # be created without a parameter template.
    member parameter_template_path : ::String, "parameterTemplatePath"

    # The path to the workflow version README markdown file within the
    # repository. This file provides documentation and usage information for
    # the workflow. If not specified, the `README.md` file from the root
    # directory of the repository will be used.
    member readme_path : ::String, "readmePath"

    # The repository information for the workflow version definition. This
    # allows you to source your workflow version definition directly from a
    # code repository.
    member definition_repository : AWS::Omics::DefinitionRepository, "definitionRepository"

    # The S3 URI of the README file for the workflow version. This file
    # provides documentation and usage information for the workflow version.
    # Requirements include:
    #
    # - The S3 URI must begin with `s3://USER-OWNED-BUCKET/`
    # - The requester must have access to the S3 bucket and object.
    # - The max README content length is 500 KiB.
    member readme_uri : ::String, "readmeUri"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateWorkflowVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the workflow version.
    member arn : ::String, "arn"

    # The workflow's ID.
    member workflow_id : ::String, "workflowId"

    # The workflow version name.
    member version_name : ::String, "versionName"

    # The workflow version status.
    member status : (AWS::Omics::WorkflowStatus | ::String), "status", converter: AWS::Omics::Converters::WorkflowStatus

    # The workflow version's tags.
    member tags : ::Hash(::String, ::String), "tags"

    # The universally unique identifier (UUID) value for this workflow
    # version.
    member uuid : ::String, "uuid"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::CreationType, CreationType,
    {Import, "IMPORT", ""},
    {Upload, "UPLOAD", ""},
  )

  # Shared configuration applied to all runs in a batch. Fields specified in
  # a per-run `InlineSetting` entry override the corresponding fields in
  # this object for that run. The `parameters` and `runTags` fields are
  # merged rather than replaced — run-specific values take precedence when
  # keys overlap. An entry that specifies `parametersUri` doesn't use the
  # `parameters` of this object.
  class DefaultRunSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the workflow to run.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # The IAM role ARN that grants HealthOmics permissions to access
    # required Amazon Web Services resources such as Amazon S3 and
    # CloudWatch. The role must have the same permissions required for
    # individual `StartRun` calls.
    member role_arn : ::String, "roleArn", required: true

    # The type of the originating workflow. Batch runs are not supported
    # with `READY2RUN` workflows.
    member workflow_type : (AWS::Omics::WorkflowType | ::String), "workflowType", converter: AWS::Omics::Converters::WorkflowType

    # An optional user-friendly name applied to each workflow run. Can be
    # overridden per run.
    member name : ::String, "name"

    # The identifier of the run cache to associate with the runs.
    member cache_id : ::String, "cacheId"

    # The cache behavior for the runs. Requires `cacheId` to be set.
    member cache_behavior : (AWS::Omics::CacheBehavior | ::String), "cacheBehavior", converter: AWS::Omics::Converters::CacheBehavior

    # The ID of the run group to contain all workflow runs in the batch.
    member run_group_id : ::String, "runGroupId"

    # An integer priority for the workflow runs. Higher values correspond to
    # higher priority. A value of 0 corresponds to the lowest priority. Can
    # be overridden per run.
    member priority : ::Int32, "priority"

    # Workflow parameter names and values shared across all runs. Merged
    # with per-run parameters; run-specific values take precedence when keys
    # overlap. Can be overridden per run.
    member parameters : ::AWS::Document, "parameters"

    # The filesystem size in gibibytes (GiB) provisioned for each workflow
    # run and shared by all tasks in that run. Defaults to 1200 GiB if not
    # specified.
    member storage_capacity : ::Int32, "storageCapacity"

    # The destination S3 URI for workflow outputs. Must begin with `s3://`.
    # The `roleArn` must grant write permissions to this bucket. Can be
    # overridden per run.
    member output_uri : ::String, "outputUri"

    # The verbosity level for CloudWatch Logs emitted during each run.
    member log_level : (AWS::Omics::RunLogLevel | ::String), "logLevel", converter: AWS::Omics::Converters::RunLogLevel

    # Amazon Web Services tags to associate with each workflow run. Merged
    # with per-run `runTags`; run-specific values take precedence when keys
    # overlap.
    member run_tags : ::Hash(::String, ::String), "runTags"

    # The retention behavior for runs after completion.
    member retention_mode : (AWS::Omics::RunRetentionMode | ::String), "retentionMode", converter: AWS::Omics::Converters::RunRetentionMode

    # The storage type for the workflow runs.
    member storage_type : (AWS::Omics::StorageType | ::String), "storageType", converter: AWS::Omics::Converters::StorageType

    # The Amazon Web Services account ID of the workflow owner, used for
    # cross-account workflow sharing.
    member workflow_owner_id : ::String, "workflowOwnerId"

    # The expected Amazon Web Services account ID of the owner of the output
    # S3 bucket. Can be overridden per run.
    member output_bucket_owner_id : ::String, "outputBucketOwnerId"

    # The version name of the specified workflow.
    member workflow_version_name : ::String, "workflowVersionName"

    # Optional configuration for run networking behavior. If not specified,
    # this will default to RESTRICTED.
    member networking_mode : (AWS::Omics::NetworkingMode | ::String), "networkingMode", converter: AWS::Omics::Converters::NetworkingMode

    # Optional configuration name to use for the workflow run.
    member configuration_name : ::String, "configurationName"

    # Optional inline policy json for scoping down permissions via a session
    # policy on the IAM role provided in the roleArn parameter.
    member session_policy : ::String, "sessionPolicy"

    # Engine-specific settings for the workflow run. Use this field to
    # specify configuration options that are specific to the workflow engine
    # (for example, Nextflow profiles, Nextflow runtime configuration).
    member engine_settings : ::AWS::Document, "engineSettings"

    # Optional configuration for enabling scratch ephemeral storage mounted
    # at /tmp. If not specified, this will default to SHARED. This
    # configuration is applicable only for CPU tasks. For tasks using GPUs,
    # scratch storage is always LOCAL.
    member scratch_storage_mode : (AWS::Omics::ScratchStorageMode | ::String), "scratchStorageMode", converter: AWS::Omics::Converters::ScratchStorageMode

    # Specifies whether each workflow run in the batch can read inputs from
    # Amazon Simple Storage Service (Amazon S3) buckets that use Requester
    # Pays. Your account pays the request and data transfer charges for
    # those reads. The default is `false`.
    member requester_pays_enabled : ::Bool, "requesterPaysEnabled"

    define_shape_methods
  end

  # Contains information about a source code repository that hosts the
  # workflow definition files.
  class DefinitionRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the connection to the source code
    # repository.
    member connection_arn : ::String, "connectionArn", required: true

    # **Required.**
    # The full repository identifier, including the repository owner and
    # name. For example, 'repository-owner/repository-name'.
    member full_repository_id : ::String, "fullRepositoryId", required: true

    # The source reference for the repository, such as a branch name, tag,
    # or commit ID.
    member source_reference : AWS::Omics::SourceReference, "sourceReference"

    # A list of file patterns to exclude when retrieving the workflow
    # definition from the repository.
    member exclude_file_patterns : ::Array(::String), "excludeFilePatterns"

    define_shape_methods
  end

  # Contains detailed information about the source code repository that
  # hosts the workflow definition files.
  class DefinitionRepositoryDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connection to the source code
    # repository.
    member connection_arn : ::String, "connectionArn"

    # The full repository identifier, including the repository owner and
    # name. For example, 'repository-owner/repository-name'.
    member full_repository_id : ::String, "fullRepositoryId"

    # The source reference for the repository, such as a branch name, tag,
    # or commit ID.
    member source_reference : AWS::Omics::SourceReference, "sourceReference"

    # The provider type of the source code repository, such as Bitbucket,
    # GitHub, GitHubEnterpriseServer, GitLab, and GitLabSelfManaged.
    member provider_type : ::String, "providerType"

    # The endpoint URL of the source code repository provider.
    member provider_endpoint : ::String, "providerEndpoint"

    define_shape_methods
  end

  class DeleteAnnotationStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The store's name.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # Whether to force deletion.
    member force : ::Bool, "force", ignore_serialize: true, http: {location: :query, wire: "force"}

    define_shape_methods
  end

  class DeleteAnnotationStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's status.
    member status : (AWS::Omics::StoreStatus | ::String), "status", converter: AWS::Omics::Converters::StoreStatus, required: true

    define_shape_methods
  end

  class DeleteAnnotationStoreVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the annotation store from which versions are being
    # deleted.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The versions of an annotation store to be deleted.
    member versions : ::Array(::String), "versions", required: true

    # Forces the deletion of an annotation store version when imports are
    # in-progress..
    member force : ::Bool, "force", ignore_serialize: true, http: {location: :query, wire: "force"}

    define_shape_methods
  end

  class DeleteAnnotationStoreVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any errors that occur when attempting to delete an annotation store
    # version.
    member errors : ::Array(AWS::Omics::VersionDeleteError), "errors"

    define_shape_methods
  end

  class DeleteBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier portion of the run batch ARN.
    member batch_id : ::String, "batchId", ignore_serialize: true, required: true, http: {location: :label, wire: "batchId"}

    define_shape_methods
  end

  class DeleteConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration name to delete.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class DeleteReferenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The reference's store ID.
    member reference_store_id : ::String, "referenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "referenceStoreId"}

    define_shape_methods
  end

  class DeleteReferenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteReferenceStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The store's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteReferenceStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRunBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier portion of the run batch ARN.
    member batch_id : ::String, "batchId", required: true

    define_shape_methods
  end

  class DeleteRunBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRunCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Run cache identifier for the cache you want to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteRunGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The run group's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The run's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteS3AccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 access point ARN that has the access policy.
    member s3_access_point_arn : ::String, "s3AccessPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "s3AccessPointArn"}

    define_shape_methods
  end

  class DeleteS3AccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSequenceStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sequence store's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteSequenceStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID for the resource share to be deleted.
    member share_id : ::String, "shareId", ignore_serialize: true, required: true, http: {location: :label, wire: "shareId"}

    define_shape_methods
  end

  class DeleteShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the share being deleted.
    member status : (AWS::Omics::ShareStatus | ::String), "status", converter: AWS::Omics::Converters::ShareStatus

    define_shape_methods
  end

  class DeleteVariantStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The store's name.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # Whether to force deletion.
    member force : ::Bool, "force", ignore_serialize: true, http: {location: :query, wire: "force"}

    define_shape_methods
  end

  class DeleteVariantStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's status.
    member status : (AWS::Omics::StoreStatus | ::String), "status", converter: AWS::Omics::Converters::StoreStatus, required: true

    define_shape_methods
  end

  class DeleteWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workflow's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteWorkflowVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workflow's ID.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowId"}

    # **Required.**
    # The workflow version name.
    member version_name : ::String, "versionName", ignore_serialize: true, required: true, http: {location: :label, wire: "versionName"}

    define_shape_methods
  end

  # The entity tag (ETag) is a hash of the object representing its semantic
  # content.
  class ETag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The algorithm used to calculate the read set’s ETag(s).
    member algorithm : (AWS::Omics::ETagAlgorithm | ::String), "algorithm", converter: AWS::Omics::Converters::ETagAlgorithm

    # The ETag hash calculated on Source1 of the read set.
    member source1 : ::String, "source1"

    # The ETag hash calculated on Source2 of the read set.
    member source2 : ::String, "source2"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::ETagAlgorithm, ETagAlgorithm,
    {FastqMd5Up, "FASTQ_MD5up", ""},
    {BamMd5Up, "BAM_MD5up", ""},
    {CramMd5Up, "CRAM_MD5up", ""},
    {FastqSha256Up, "FASTQ_SHA256up", ""},
    {BamSha256Up, "BAM_SHA256up", ""},
    {CramSha256Up, "CRAM_SHA256up", ""},
    {FastqSha512Up, "FASTQ_SHA512up", ""},
    {BamSha512Up, "BAM_SHA512up", ""},
    {CramSha512Up, "CRAM_SHA512up", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::ETagAlgorithmFamily, ETagAlgorithmFamily,
    {Md5Up, "MD5up", ""},
    {Sha256Up, "SHA256up", ""},
    {Sha512Up, "SHA512up", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::EncryptionType, EncryptionType,
    {Kms, "KMS", "KMS"},
  )

  # A read set.
  class ExportReadSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The set's ID.
    member read_set_id : ::String, "readSetId", required: true

    define_shape_methods
  end

  # Details about a read set.
  class ExportReadSetDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The set's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The set's status.
    member status : (AWS::Omics::ReadSetExportJobItemStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetExportJobItemStatus, required: true

    # The set's status message.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  # An read set export job filter.
  class ExportReadSetFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A status to filter on.
    member status : (AWS::Omics::ReadSetExportJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetExportJobStatus

    # The filter's start date.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter

    # The filter's end date.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Details about a read set export job.
  class ExportReadSetJobDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The job's destination in Amazon S3.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::ReadSetExportJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetExportJobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # When the job completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Details about a file.
  class FileInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The file's total parts.
    member total_parts : ::Int32, "totalParts"

    # The file's part size.
    member part_size : ::Int64, "partSize"

    # The file's content length.
    member content_length : ::Int64, "contentLength"

    # The S3 URI metadata of a sequence store.
    member s3_access : AWS::Omics::ReadSetS3Access, "s3Access"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::FileType, FileType,
    {Fastq, "FASTQ", ""},
    {Bam, "BAM", ""},
    {Cram, "CRAM", ""},
    {Ubam, "UBAM", ""},
  )

  # Use filters to return a subset of resources. You can define filters for
  # specific parameters, such as the resource status.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter based on the Amazon Resource Number (ARN) of the resource. You
    # can specify up to 10 values.
    member resource_arns : ::Array(::String), "resourceArns"

    # Filter based on the resource status. You can specify up to 10 values.
    member status : ::Array((AWS::Omics::ShareStatus | ::String)), "status", converter: ::JSON::ArrayConverter(AWS::Omics::Converters::ShareStatus)

    # The type of resources to be filtered. You can specify one or more of
    # the resource types.
    member type_ : ::Array((AWS::Omics::ShareResourceType | ::String)), "type", converter: ::JSON::ArrayConverter(AWS::Omics::Converters::ShareResourceType)

    define_shape_methods
  end

  # Formatting options for a file.
  module FormatOptions
    module Readers
      define_variant_readers(
        {as_tsv_options, Variants::TsvOptions, AWS::Omics::TsvOptions},
        {as_vcf_options, Variants::VcfOptions, AWS::Omics::VcfOptions},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Options for a TSV file.
      class TsvOptions
        getter value : AWS::Omics::TsvOptions

        def initialize(@value : AWS::Omics::TsvOptions)
        end

        include Readers
        override_variant_reader(as_tsv_options, AWS::Omics::TsvOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Omics::TsvOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Options for a VCF file.
      class VcfOptions
        getter value : AWS::Omics::VcfOptions

        def initialize(@value : AWS::Omics::VcfOptions)
        end

        include Readers
        override_variant_reader(as_vcf_options, AWS::Omics::VcfOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Omics::VcfOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TsvOptions | Variants::VcfOptions | Unknown

    define_variant_factories(
      {tsv_options, TsvOptions, AWS::Omics::TsvOptions},
      {vcf_options, VcfOptions, AWS::Omics::VcfOptions},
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
                 when "tsvOptions" then Variants::TsvOptions.new(pull)
                 when "vcfOptions" then Variants::VcfOptions.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FormatOptions",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FormatOptions",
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
              in Variants::TsvOptions then "tsvOptions"
              in Variants::VcfOptions then "vcfOptions"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Omics::FormatOptions::Unknown"))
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
        pull.read_array { arr << ::AWS::Omics::FormatOptions.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Omics::FormatOptions.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Omics::FormatOptions.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Omics::FormatOptions.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::FormatToHeaderKey, FormatToHeaderKey,
    {Chr, "CHR", ""},
    {Start, "START", ""},
    {End, "END", ""},
    {Ref, "REF", ""},
    {Alt, "ALT", ""},
    {Pos, "POS", ""},
  )

  class GetAnnotationImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job's ID.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class GetAnnotationImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's destination annotation store.
    member destination_name : ::String, "destinationName", required: true

    # **Required.**
    # The name of the annotation store version.
    member version_name : ::String, "versionName", required: true

    # **Required.**
    # The job's service role ARN.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::JobStatus | ::String), "status", converter: AWS::Omics::Converters::JobStatus, required: true

    # **Required.**
    # The job's status message.
    member status_message : ::String, "statusMessage", required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the job was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the job completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The job's imported items.
    member items : ::Array(AWS::Omics::AnnotationImportItemDetail), "items", required: true

    # **Required.**
    # The job's left normalization setting.
    member run_left_normalization : ::Bool, "runLeftNormalization", default: false, required: true

    # **Required.**
    member format_options : AWS::Omics::FormatOptions::Type, "formatOptions", converter: AWS::Omics::FormatOptions, required: true

    # The annotation schema generated by the parsed annotation data.
    member annotation_fields : ::Hash(::String, ::String), "annotationFields"

    define_shape_methods
  end

  class GetAnnotationStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The store's name.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetAnnotationStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The store's genome reference.
    member reference : AWS::Omics::ReferenceItem::Type, "reference", converter: AWS::Omics::ReferenceItem, required: true

    # **Required.**
    # The store's status.
    member status : (AWS::Omics::StoreStatus | ::String), "status", converter: AWS::Omics::Converters::StoreStatus, required: true

    # **Required.**
    # The store's ARN.
    member store_arn : ::String, "storeArn", required: true

    # **Required.**
    # The store's name.
    member name : ::String, "name", required: true

    # **Required.**
    # The store's description.
    member description : ::String, "description", required: true

    # **Required.**
    # The store's server-side encryption (SSE) settings.
    member sse_config : AWS::Omics::SseConfig, "sseConfig", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the store was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The store's tags.
    member tags : ::Hash(::String, ::String), "tags", required: true

    # **Required.**
    # A status message.
    member status_message : ::String, "statusMessage", required: true

    # **Required.**
    # The store's size in bytes.
    member store_size_bytes : ::Int64, "storeSizeBytes", required: true

    # **Required.**
    # An integer indicating how many versions of an annotation store exist.
    member num_versions : ::Int32, "numVersions", required: true

    # The store's parsing options.
    member store_options : AWS::Omics::StoreOptions::Type, "storeOptions", converter: AWS::Omics::StoreOptions

    # The store's annotation file format.
    member store_format : (AWS::Omics::StoreFormat | ::String), "storeFormat", converter: AWS::Omics::Converters::StoreFormat

    define_shape_methods
  end

  class GetAnnotationStoreVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name given to an annotation store version to distinguish it from
    # others.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The name given to an annotation store version to distinguish it from
    # others.
    member version_name : ::String, "versionName", ignore_serialize: true, required: true, http: {location: :label, wire: "versionName"}

    define_shape_methods
  end

  class GetAnnotationStoreVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store ID for annotation store version.
    member store_id : ::String, "storeId", required: true

    # **Required.**
    # The annotation store version ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of an annotation store version.
    member status : (AWS::Omics::VersionStatus | ::String), "status", converter: AWS::Omics::Converters::VersionStatus, required: true

    # **Required.**
    # The Arn for the annotation store.
    member version_arn : ::String, "versionArn", required: true

    # **Required.**
    # The name of the annotation store.
    member name : ::String, "name", required: true

    # **Required.**
    # The name given to an annotation store version to distinguish it from
    # others.
    member version_name : ::String, "versionName", required: true

    # **Required.**
    # The description for an annotation store version.
    member description : ::String, "description", required: true

    # **Required.**
    # The time stamp for when an annotation store version was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time stamp for when an annotation store version was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Any tags associated with an annotation store version.
    member tags : ::Hash(::String, ::String), "tags", required: true

    # **Required.**
    # The status of an annotation store version.
    member status_message : ::String, "statusMessage", required: true

    # **Required.**
    # The size of the annotation store version in Bytes.
    member version_size_bytes : ::Int64, "versionSizeBytes", required: true

    # The options for an annotation store version.
    member version_options : AWS::Omics::VersionOptions::Type, "versionOptions", converter: AWS::Omics::VersionOptions

    define_shape_methods
  end

  class GetBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier portion of the run batch ARN.
    member batch_id : ::String, "batchId", ignore_serialize: true, required: true, http: {location: :label, wire: "batchId"}

    define_shape_methods
  end

  class GetBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier portion of the run batch ARN.
    member id : ::String, "id"

    # The unique ARN of the run batch.
    member arn : ::String, "arn"

    # The universally unique identifier (UUID) for the run batch.
    member uuid : ::String, "uuid"

    # The optional user-friendly name of the batch.
    member name : ::String, "name"

    # The current status of the run batch. Possible values: `CREATING`
    # (initial setup), `PENDING` (ready to submit runs), `SUBMITTING`
    # (submitting runs), `INPROGRESS` (runs executing), `STOPPING`
    # (cancellation in progress), `PROCESSED` (all runs completed),
    # `CANCELLED` (batch cancelled), `FAILED` (batch failed),
    # `RUNS_DELETING` (deleting runs), `RUNS_DELETE_FAILED` (run deletion
    # failed for some or all runs), `RUNS_DELETED` (runs deleted).
    member status : (AWS::Omics::BatchStatus | ::String), "status", converter: AWS::Omics::Converters::BatchStatus

    # Amazon Web Services tags associated with the run batch.
    member tags : ::Hash(::String, ::String), "tags"

    # The total number of runs in the batch.
    member total_runs : ::Int32, "totalRuns"

    # The shared configuration applied to all runs in the batch. See
    # `DefaultRunSetting`.
    member default_run_setting : AWS::Omics::DefaultRunSetting, "defaultRunSetting"

    # A summary of run submission outcomes. See `SubmissionSummary`.
    member submission_summary : AWS::Omics::SubmissionSummary, "submissionSummary"

    # A summary of run execution states. Run execution counts are eventually
    # consistent and may lag behind actual run states. Final counts are
    # accurate once the batch reaches `PROCESSED` status. See `RunSummary`.
    member run_summary : AWS::Omics::RunSummary, "runSummary"

    # The timestamp when the batch was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when all run submissions completed.
    member submitted_time : ::Time, "submittedTime", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when all run executions completed.
    member processed_time : ::Time, "processedTime", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the batch transitioned to a `FAILED` status.
    member failed_time : ::Time, "failedTime", converter: AWS::JSON::DateTimeStringConverter

    # A description of the batch failure. Present only when status is
    # `FAILED`.
    member failure_reason : ::String, "failureReason"

    define_shape_methods
  end

  class GetConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration name to retrieve.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique resource identifier for the configuration.
    member arn : ::String, "arn"

    # Unique identifier for the configuration.
    member uuid : ::String, "uuid"

    # User-friendly name for the configuration.
    member name : ::String, "name"

    # Description for the configuration.
    member description : ::String, "description"

    # Run-specific configurations.
    member run_configurations : AWS::Omics::RunConfigurationsResponse, "runConfigurations"

    # Current configuration status.
    member status : (AWS::Omics::ConfigurationStatus | ::String), "status", converter: AWS::Omics::Converters::ConfigurationStatus

    # Configuration creation timestamp.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # Tags for the configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetReadSetActivationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The job's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    define_shape_methods
  end

  class GetReadSetActivationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::ReadSetActivationJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetActivationJobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The job's status message.
    member status_message : ::String, "statusMessage"

    # When the job completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    # The job's source files.
    member sources : ::Array(AWS::Omics::ActivateReadSetSourceItem), "sources"

    define_shape_methods
  end

  class GetReadSetExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # **Required.**
    # The job's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetReadSetExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The job's destination in Amazon S3.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::ReadSetExportJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetExportJobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The job's status message.
    member status_message : ::String, "statusMessage"

    # When the job completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    # The job's read sets.
    member read_sets : ::Array(AWS::Omics::ExportReadSetDetail), "readSets"

    define_shape_methods
  end

  class GetReadSetImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The job's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    define_shape_methods
  end

  class GetReadSetImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The job's service role ARN.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::ReadSetImportJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetImportJobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The job's source files.
    member sources : ::Array(AWS::Omics::ImportReadSetSourceItem), "sources", required: true

    # The job's status message.
    member status_message : ::String, "statusMessage"

    # When the job completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetReadSetMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The read set's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The read set's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    define_shape_methods
  end

  class GetReadSetMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The read set's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The read set's ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The read set's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The read set's status.
    member status : (AWS::Omics::ReadSetStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetStatus, required: true

    # **Required.**
    # The read set's file type.
    member file_type : (AWS::Omics::FileType | ::String), "fileType", converter: AWS::Omics::Converters::FileType, required: true

    # **Required.**
    # When the read set was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The read set's subject ID.
    member subject_id : ::String, "subjectId"

    # The read set's sample ID.
    member sample_id : ::String, "sampleId"

    # The read set's name.
    member name : ::String, "name"

    # The read set's description.
    member description : ::String, "description"

    # The read set's sequence information.
    member sequence_information : AWS::Omics::SequenceInformation, "sequenceInformation"

    # The read set's genome reference ARN.
    member reference_arn : ::String, "referenceArn"

    # The read set's files.
    member files : AWS::Omics::ReadSetFiles, "files"

    # The status message for a read set. It provides more detail as to why
    # the read set has a status.
    member status_message : ::String, "statusMessage"

    # The creation type of the read set.
    member creation_type : (AWS::Omics::CreationType | ::String), "creationType", converter: AWS::Omics::Converters::CreationType

    # The entity tag (ETag) is a hash of the object meant to represent its
    # semantic content.
    member etag : AWS::Omics::ETag, "etag"

    # The read set's creation job ID.
    member creation_job_id : ::String, "creationJobId"

    define_shape_methods
  end

  class GetReadSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The read set's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The read set's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # The file to retrieve.
    member file : (AWS::Omics::ReadSetFile | ::String), "file", converter: AWS::Omics::Converters::ReadSetFile, ignore_serialize: true, http: {location: :query, wire: "file"}

    # **Required.**
    # The part number to retrieve.
    member part_number : ::Int32, "partNumber", ignore_serialize: true, required: true, http: {location: :query, wire: "partNumber"}

    define_shape_methods
  end

  class GetReadSetResponse
    include ::JSON::Serializable

    # The read set file payload.
    @[::JSON::Field(key: "payload", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @payload : ::IO? = nil
    define_field_accessors(payload, ::IO)

    def initialize(
      @payload : ::IO? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.payload = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.payload = __body_io
      result
    end
  end

  class GetReferenceImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The job's reference store ID.
    member reference_store_id : ::String, "referenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "referenceStoreId"}

    define_shape_methods
  end

  class GetReferenceImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's reference store ID.
    member reference_store_id : ::String, "referenceStoreId", required: true

    # **Required.**
    # The job's service role ARN.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::ReferenceImportJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReferenceImportJobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The job's source files.
    member sources : ::Array(AWS::Omics::ImportReferenceSourceItem), "sources", required: true

    # The job's status message.
    member status_message : ::String, "statusMessage"

    # When the job completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetReferenceMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The reference's reference store ID.
    member reference_store_id : ::String, "referenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "referenceStoreId"}

    define_shape_methods
  end

  class GetReferenceMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reference's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The reference's ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The reference's reference store ID.
    member reference_store_id : ::String, "referenceStoreId", required: true

    # **Required.**
    # The reference's MD5 checksum.
    member md5 : ::String, "md5", required: true

    # **Required.**
    # When the reference was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the reference was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The reference's status.
    member status : (AWS::Omics::ReferenceStatus | ::String), "status", converter: AWS::Omics::Converters::ReferenceStatus

    # The reference's name.
    member name : ::String, "name"

    # The reference's description.
    member description : ::String, "description"

    # The reference's files.
    member files : AWS::Omics::ReferenceFiles, "files"

    # The reference's creation type.
    member creation_type : (AWS::Omics::ReferenceCreationType | ::String), "creationType", converter: AWS::Omics::Converters::ReferenceCreationType

    # The reference's creation job ID.
    member creation_job_id : ::String, "creationJobId"

    define_shape_methods
  end

  class GetReferenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The reference's store ID.
    member reference_store_id : ::String, "referenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "referenceStoreId"}

    # The range to retrieve.
    member range : ::String, "range", ignore_serialize: true, http: {location: :header, wire: "Range"}

    # **Required.**
    # The part number to retrieve.
    member part_number : ::Int32, "partNumber", ignore_serialize: true, required: true, http: {location: :query, wire: "partNumber"}

    # The file to retrieve.
    member file : (AWS::Omics::ReferenceFile | ::String), "file", converter: AWS::Omics::Converters::ReferenceFile, ignore_serialize: true, http: {location: :query, wire: "file"}

    define_shape_methods
  end

  class GetReferenceResponse
    include ::JSON::Serializable

    # The reference file payload.
    @[::JSON::Field(key: "payload", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @payload : ::IO? = nil
    define_field_accessors(payload, ::IO)

    def initialize(
      @payload : ::IO? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.payload = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.payload = __body_io
      result
    end
  end

  class GetReferenceStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The store's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetReferenceStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The store's ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The store's name.
    member name : ::String, "name"

    # The store's description.
    member description : ::String, "description"

    # The store's server-side encryption (SSE) settings.
    member sse_config : AWS::Omics::SseConfig, "sseConfig"

    define_shape_methods
  end

  class GetRunCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the run cache to retrieve.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetRunCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique resource identifier for the run cache.
    member arn : ::String, "arn"

    # The default cache behavior for runs using this cache.
    member cache_behavior : (AWS::Omics::CacheBehavior | ::String), "cacheBehavior", converter: AWS::Omics::Converters::CacheBehavior

    # The identifier of the bucket owner.
    member cache_bucket_owner_id : ::String, "cacheBucketOwnerId"

    # The S3 URI where the cache data is stored.
    member cache_s3_uri : ::String, "cacheS3Uri"

    # Creation time of the run cache (an ISO 8601 formatted string).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The run cache description.
    member description : ::String, "description"

    # The run cache ID.
    member id : ::String, "id"

    # The run cache name.
    member name : ::String, "name"

    # The run cache status.
    member status : (AWS::Omics::RunCacheStatus | ::String), "status", converter: AWS::Omics::Converters::RunCacheStatus

    # The tags associated with the run cache.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetRunGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The group's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetRunGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The group's ARN.
    member arn : ::String, "arn"

    # The group's ID.
    member id : ::String, "id"

    # The group's name.
    member name : ::String, "name"

    # The group's maximum number of CPUs to use.
    member max_cpus : ::Int32, "maxCpus"

    # The maximum number of concurrent runs for the group.
    member max_runs : ::Int32, "maxRuns"

    # The group's maximum run time in minutes.
    member max_duration : ::Int32, "maxDuration"

    # When the group was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The group's tags.
    member tags : ::Hash(::String, ::String), "tags"

    # The maximum GPUs that can be used by a run group.
    member max_gpus : ::Int32, "maxGpus"

    define_shape_methods
  end

  class GetRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The run's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The run's export format.
    member export : ::Array((AWS::Omics::RunExport | ::String)), "export", converter: ::JSON::ArrayConverter(AWS::Omics::Converters::RunExport), ignore_serialize: true, http: {location: :query, wire: "export", list: true}

    define_shape_methods
  end

  class GetRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The run's ARN.
    member arn : ::String, "arn"

    # The run's ID.
    member id : ::String, "id"

    # The run cache associated with the run.
    member cache_id : ::String, "cacheId"

    # The run cache behavior for the run.
    member cache_behavior : (AWS::Omics::CacheBehavior | ::String), "cacheBehavior", converter: AWS::Omics::Converters::CacheBehavior

    # The actual Nextflow engine version that Amazon Web Services
    # HealthOmics used for the run. The other workflow definition languages
    # don't provide a value for this field.
    member engine_version : ::String, "engineVersion"

    # The run's status.
    member status : (AWS::Omics::RunStatus | ::String), "status", converter: AWS::Omics::Converters::RunStatus

    # The run's workflow ID.
    member workflow_id : ::String, "workflowId"

    # The run's workflow type.
    member workflow_type : (AWS::Omics::WorkflowType | ::String), "workflowType", converter: AWS::Omics::Converters::WorkflowType

    # The run's ID.
    member run_id : ::String, "runId"

    # The run's service role ARN.
    member role_arn : ::String, "roleArn"

    # The run's name.
    member name : ::String, "name"

    # The run's group ID.
    member run_group_id : ::String, "runGroupId"

    # The run's batch ID.
    member batch_id : ::String, "batchId"

    # The run's priority.
    member priority : ::Int32, "priority"

    # The run's definition.
    member definition : ::String, "definition"

    # The run's digest.
    member digest : ::String, "digest"

    # The run's parameters.
    member parameters : ::AWS::Document, "parameters"

    # The run's storage capacity in gibibytes. For dynamic storage, after
    # the run has completed, this value is the maximum amount of storage
    # used during the run.
    member storage_capacity : ::Int32, "storageCapacity"

    # The run's output URI.
    member output_uri : ::String, "outputUri"

    # The run's log level.
    member log_level : (AWS::Omics::RunLogLevel | ::String), "logLevel", converter: AWS::Omics::Converters::RunLogLevel

    # The run's resource digests.
    #
    # For a run that you started with `parametersUri`, `GetRun` returns
    # either `resourceDigests` or `resourceDigestsUri`, never both. If the
    # digest file of the run is 1,000,000 bytes or smaller and Amazon Web
    # Services HealthOmics can read it, `GetRun` returns all of its digests
    # in `resourceDigests`. If the file is larger, or Amazon Web Services
    # HealthOmics can't read it, `GetRun` returns `resourceDigestsUri` and
    # omits `resourceDigests`.
    #
    # While Amazon Web Services HealthOmics validates the parameters, or if
    # Amazon Web Services HealthOmics has no digest file for the run,
    # `resourceDigests` contains only the digests of container images and of
    # the `engineConfig` file. For more information, see
    # `resourceDigestsUri`.
    member resource_digests : ::Hash(::String, ::String), "resourceDigests"

    # Who started the run.
    member started_by : ::String, "startedBy"

    # When the run was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # When the run started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The run's stop time.
    member stop_time : ::Time, "stopTime", converter: AWS::JSON::DateTimeStringConverter

    # The run's status message.
    member status_message : ::String, "statusMessage"

    # The run's tags.
    member tags : ::Hash(::String, ::String), "tags"

    # The computational accelerator used to run the workflow.
    member accelerators : (AWS::Omics::Accelerators | ::String), "accelerators", converter: AWS::Omics::Converters::Accelerators

    # The run's retention mode.
    member retention_mode : (AWS::Omics::RunRetentionMode | ::String), "retentionMode", converter: AWS::Omics::Converters::RunRetentionMode

    # The reason a run has failed.
    member failure_reason : ::String, "failureReason"

    # The location of the run log.
    member log_location : AWS::Omics::RunLogLocation, "logLocation"

    # The universally unique identifier for a run.
    member uuid : ::String, "uuid"

    # The destination for workflow outputs.
    member run_output_uri : ::String, "runOutputUri"

    # The run's storage type.
    member storage_type : (AWS::Omics::StorageType | ::String), "storageType", converter: AWS::Omics::Converters::StorageType

    # The ID of the workflow owner.
    member workflow_owner_id : ::String, "workflowOwnerId"

    # The workflow version name.
    member workflow_version_name : ::String, "workflowVersionName"

    # The universally unique identifier (UUID) value for the workflow.
    member workflow_uuid : ::String, "workflowUuid"

    # Configuration for run networking behavior. If absent, this will
    # default to RESTRICTED.
    member networking_mode : (AWS::Omics::NetworkingMode | ::String), "networkingMode", converter: AWS::Omics::Converters::NetworkingMode

    # Optional configuration for enabling scratch ephemeral storage mounted
    # at /tmp. If absent, this will default to SHARED. This configuration is
    # applicable only for CPU tasks. For tasks using GPUs, scratch storage
    # is always LOCAL.
    member scratch_storage_mode : (AWS::Omics::ScratchStorageMode | ::String), "scratchStorageMode", converter: AWS::Omics::Converters::ScratchStorageMode

    # Configuration details for the workflow run.
    member configuration : AWS::Omics::ConfigurationDetails, "configuration"

    # VPC configuration for the workflow run.
    member vpc_config : AWS::Omics::VpcConfigResponse, "vpcConfig"

    # The engine-specific settings for the workflow run.
    member engine_settings : ::AWS::Document, "engineSettings"

    # Inline policy json for scoping down permissions via a session policy
    # on the IAM role.
    member session_policy : ::String, "sessionPolicy"

    # The service returns the value that the `StartRun` request specified
    # for `outputUriPrefixMode`. The service returns `SERVICE_DEFINED` if
    # the request did not specify a value.
    member output_uri_prefix_mode : (AWS::Omics::RunOutputUriPrefixMode | ::String), "outputUriPrefixMode", converter: AWS::Omics::Converters::RunOutputUriPrefixMode

    # Specifies whether this workflow run can read inputs from Amazon S3
    # buckets that use Requester Pays, as set in the `StartRun` or
    # `StartRunBatch` request.
    member requester_pays_enabled : ::Bool, "requesterPaysEnabled"

    # For a run that you started with `parametersUri`, the service returns
    # the location of the run parameters in this field instead of
    # `parameters`. The value is one of the following values:
    #
    # - A presigned HTTPS URL for the copy of the parameters file that
    #   Amazon Web Services HealthOmics stores for the run
    # - The S3 URI that you submitted, if Amazon Web Services HealthOmics
    #   has not stored a copy of the file yet or the run failed validation
    #
    # A presigned URL expires after a limited time. Call `GetRun` again to
    # get a new URL. Treat the URL as a credential and do not share it. If
    # the run failed because the parameters were not valid, check
    # `failureReason` and `statusMessage`.
    member parameters_uri : ::String, "parametersUri"

    # For a run that you started with `parametersUri`, a presigned HTTPS URL
    # for a JSON file that contains the digest of every input URI of the
    # run. The file is one JSON object that maps each input URI to its
    # digest, in the same form as `resourceDigests`. The digest of an S3
    # object starts with `etag:`, the digest of a container image starts
    # with `sha256:`, and the value for an `omics://` URI is `ACTIVE`.
    #
    # When `GetRun` returns this field, it omits `resourceDigests`. `GetRun`
    # omits this field when any of the following is true:
    #
    # - You did not start the run with `parametersUri`.
    # - The digest file is 1,000,000 bytes or smaller and Amazon Web
    #   Services HealthOmics can read it. In this case, `GetRun` returns all
    #   of its digests in `resourceDigests`.
    # - Amazon Web Services HealthOmics is still validating the parameters,
    #   or validation failed.
    # - The run started before this field was available.
    # - Amazon Web Services HealthOmics could not record the file or create
    #   the URL.
    #
    # In the last three cases, `resourceDigests` contains only the digests
    # of container images and of the `engineConfig` file.
    #
    # The presigned URL expires after a limited time. Call `GetRun` again to
    # get a new URL. Treat the URL as a credential. You must not share or
    # log it, because anyone who has it can read the file.
    member resource_digests_uri : ::String, "resourceDigestsUri"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", cache_id="
      @cache_id.inspect(io)
      io << ", cache_behavior="
      @cache_behavior.inspect(io)
      io << ", engine_version="
      @engine_version.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", workflow_id="
      @workflow_id.inspect(io)
      io << ", workflow_type="
      @workflow_type.inspect(io)
      io << ", run_id="
      @run_id.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", run_group_id="
      @run_group_id.inspect(io)
      io << ", batch_id="
      @batch_id.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", definition="
      @definition.inspect(io)
      io << ", digest="
      @digest.inspect(io)
      io << ", parameters="
      @parameters.inspect(io)
      io << ", storage_capacity="
      @storage_capacity.inspect(io)
      io << ", output_uri="
      @output_uri.inspect(io)
      io << ", log_level="
      @log_level.inspect(io)
      io << ", resource_digests="
      @resource_digests.inspect(io)
      io << ", started_by="
      @started_by.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", stop_time="
      @stop_time.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", accelerators="
      @accelerators.inspect(io)
      io << ", retention_mode="
      @retention_mode.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ", log_location="
      @log_location.inspect(io)
      io << ", uuid="
      @uuid.inspect(io)
      io << ", run_output_uri="
      @run_output_uri.inspect(io)
      io << ", storage_type="
      @storage_type.inspect(io)
      io << ", workflow_owner_id="
      @workflow_owner_id.inspect(io)
      io << ", workflow_version_name="
      @workflow_version_name.inspect(io)
      io << ", workflow_uuid="
      @workflow_uuid.inspect(io)
      io << ", networking_mode="
      @networking_mode.inspect(io)
      io << ", scratch_storage_mode="
      @scratch_storage_mode.inspect(io)
      io << ", configuration="
      @configuration.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", engine_settings="
      @engine_settings.inspect(io)
      io << ", session_policy="
      @session_policy.inspect(io)
      io << ", output_uri_prefix_mode="
      @output_uri_prefix_mode.inspect(io)
      io << ", requester_pays_enabled="
      @requester_pays_enabled.inspect(io)
      io << ", parameters_uri="
      @parameters_uri.inspect(io)
      io << ", resource_digests_uri="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRunTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workflow run ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The task's ID.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class GetRunTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The task's ID.
    member task_id : ::String, "taskId"

    # The task's status.
    member status : (AWS::Omics::TaskStatus | ::String), "status", converter: AWS::Omics::Converters::TaskStatus

    # The task's name.
    member name : ::String, "name"

    # The task's CPU usage.
    member cpus : ::Int32, "cpus"

    # Set to true if Amazon Web Services HealthOmics found a matching entry
    # in the run cache for this task.
    member cache_hit : ::Bool, "cacheHit"

    # The S3 URI of the cache location.
    member cache_s3_uri : ::String, "cacheS3Uri"

    # The task's memory use in gigabytes.
    member memory : ::Int32, "memory"

    # When the task was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The task's start time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The task's stop time.
    member stop_time : ::Time, "stopTime", converter: AWS::JSON::DateTimeStringConverter

    # The task's status message.
    member status_message : ::String, "statusMessage"

    # The task's log stream.
    member log_stream : ::String, "logStream"

    # The number of Graphics Processing Units (GPU) specified in the task.
    member gpus : ::Int32, "gpus"

    # The instance type for a task.
    member instance_type : ::String, "instanceType"

    # The reason a task has failed.
    member failure_reason : ::String, "failureReason"

    # Details about the container image that this task uses.
    member image_details : AWS::Omics::ImageDetails, "imageDetails"

    # The universally unique identifier (UUID) for the workflow task.
    member uuid : ::String, "uuid"

    # Configuration for task networking behavior.
    member networking_mode : (AWS::Omics::NetworkingMode | ::String), "networkingMode", converter: AWS::Omics::Converters::NetworkingMode

    # Configuration details for the task. Present only for tasks of runs
    # that use VPC networking.
    member configuration : AWS::Omics::ConfigurationDetails, "configuration"

    define_shape_methods
  end

  class GetS3AccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 access point ARN that has the access policy.
    member s3_access_point_arn : ::String, "s3AccessPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "s3AccessPointArn"}

    define_shape_methods
  end

  class GetS3AccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current resource policy that controls S3 access on the store.
    member s3_access_policy : ::String, "s3AccessPolicy", required: true

    # The S3 access point ARN that has the access policy.
    member s3_access_point_arn : ::String, "s3AccessPointArn"

    # The Amazon Web Services-generated Sequence Store or Reference Store
    # ID.
    member store_id : ::String, "storeId"

    # The type of store associated with the access point.
    member store_type : (AWS::Omics::StoreType | ::String), "storeType", converter: AWS::Omics::Converters::StoreType

    # The time when the policy was last updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetSequenceStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The store's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetSequenceStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The store's ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The store's name.
    member name : ::String, "name"

    # The store's description.
    member description : ::String, "description"

    # The store's server-side encryption (SSE) settings.
    member sse_config : AWS::Omics::SseConfig, "sseConfig"

    # An S3 location that is used to store files that have failed a direct
    # upload.
    member fallback_location : ::String, "fallbackLocation"

    # The S3 metadata of a sequence store, including the ARN and S3 URI of
    # the S3 bucket.
    member s3_access : AWS::Omics::SequenceStoreS3Access, "s3Access"

    # The algorithm family of the ETag.
    member e_tag_algorithm_family : (AWS::Omics::ETagAlgorithmFamily | ::String), "eTagAlgorithmFamily", converter: AWS::Omics::Converters::ETagAlgorithmFamily

    # The status of the sequence store.
    member status : (AWS::Omics::SequenceStoreStatus | ::String), "status", converter: AWS::Omics::Converters::SequenceStoreStatus

    # The status message of the sequence store.
    member status_message : ::String, "statusMessage"

    # The tags keys to propagate to the S3 objects associated with read sets
    # in the sequence store.
    member propagated_set_level_tags : ::Array(::String), "propagatedSetLevelTags"

    # The last-updated time of the sequence store.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the share.
    member share_id : ::String, "shareId", ignore_serialize: true, required: true, http: {location: :label, wire: "shareId"}

    define_shape_methods
  end

  class GetShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A resource share details object. The object includes the status, the
    # resourceArn, and ownerId.
    member share : AWS::Omics::ShareDetails, "share"

    define_shape_methods
  end

  class GetVariantImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job's ID.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class GetVariantImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's destination variant store.
    member destination_name : ::String, "destinationName", required: true

    # **Required.**
    # The job's service role ARN.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::JobStatus | ::String), "status", converter: AWS::Omics::Converters::JobStatus, required: true

    # **Required.**
    # The job's status message.
    member status_message : ::String, "statusMessage", required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the job was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The job's items.
    member items : ::Array(AWS::Omics::VariantImportItemDetail), "items", required: true

    # **Required.**
    # The job's left normalization setting.
    member run_left_normalization : ::Bool, "runLeftNormalization", default: false, required: true

    # When the job completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    # The annotation schema generated by the parsed annotation data.
    member annotation_fields : ::Hash(::String, ::String), "annotationFields"

    define_shape_methods
  end

  class GetVariantStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The store's name.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetVariantStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The store's genome reference.
    member reference : AWS::Omics::ReferenceItem::Type, "reference", converter: AWS::Omics::ReferenceItem, required: true

    # **Required.**
    # The store's status.
    member status : (AWS::Omics::StoreStatus | ::String), "status", converter: AWS::Omics::Converters::StoreStatus, required: true

    # **Required.**
    # The store's ARN.
    member store_arn : ::String, "storeArn", required: true

    # **Required.**
    # The store's name.
    member name : ::String, "name", required: true

    # **Required.**
    # The store's description.
    member description : ::String, "description", required: true

    # **Required.**
    # The store's server-side encryption (SSE) settings.
    member sse_config : AWS::Omics::SseConfig, "sseConfig", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the store was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The store's tags.
    member tags : ::Hash(::String, ::String), "tags", required: true

    # **Required.**
    # The store's status message.
    member status_message : ::String, "statusMessage", required: true

    # **Required.**
    # The store's size in bytes.
    member store_size_bytes : ::Int64, "storeSizeBytes", required: true

    define_shape_methods
  end

  class GetWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workflow's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The workflow's type.
    member type_ : (AWS::Omics::WorkflowType | ::String), "type", converter: AWS::Omics::Converters::WorkflowType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # The export format for the workflow.
    member export : ::Array((AWS::Omics::WorkflowExport | ::String)), "export", converter: ::JSON::ArrayConverter(AWS::Omics::Converters::WorkflowExport), ignore_serialize: true, http: {location: :query, wire: "export", list: true}

    # The ID of the workflow owner.
    member workflow_owner_id : ::String, "workflowOwnerId", ignore_serialize: true, http: {location: :query, wire: "workflowOwnerId"}

    define_shape_methods
  end

  class GetWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The workflow's ARN.
    member arn : ::String, "arn"

    # The workflow's ID.
    member id : ::String, "id"

    # The workflow's status.
    member status : (AWS::Omics::WorkflowStatus | ::String), "status", converter: AWS::Omics::Converters::WorkflowStatus

    # The workflow's type.
    member type_ : (AWS::Omics::WorkflowType | ::String), "type", converter: AWS::Omics::Converters::WorkflowType

    # The workflow's name.
    member name : ::String, "name"

    # The workflow's description.
    member description : ::String, "description"

    # The workflow's engine.
    member engine : (AWS::Omics::WorkflowEngine | ::String), "engine", converter: AWS::Omics::Converters::WorkflowEngine

    # The workflow's definition.
    member definition : ::String, "definition"

    # The path of the main definition file for the workflow.
    member main : ::String, "main"

    # The workflow's digest.
    member digest : ::String, "digest"

    # The workflow's parameter template.
    member parameter_template : ::Hash(::String, AWS::Omics::WorkflowParameter), "parameterTemplate"

    # The default static storage capacity (in gibibytes) for runs that use
    # this workflow or workflow version.
    member storage_capacity : ::Int32, "storageCapacity"

    # When the workflow was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The workflow's status message.
    member status_message : ::String, "statusMessage"

    # The workflow's tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Gets metadata for the workflow.
    member metadata : ::Hash(::String, ::String), "metadata"

    # The computational accelerator specified to run the workflow.
    member accelerators : (AWS::Omics::Accelerators | ::String), "accelerators", converter: AWS::Omics::Converters::Accelerators

    # The default storage type for runs using this workflow.
    member storage_type : (AWS::Omics::StorageType | ::String), "storageType", converter: AWS::Omics::Converters::StorageType

    # The universally unique identifier (UUID) value for this workflow.
    member uuid : ::String, "uuid"

    # The registry map that this workflow is using.
    member container_registry_map : AWS::Omics::ContainerRegistryMap, "containerRegistryMap"

    # The README content for the workflow, providing documentation and usage
    # information.
    member readme : ::String, "readme"

    # Details about the source code repository that hosts the workflow
    # definition files.
    member definition_repository_details : AWS::Omics::DefinitionRepositoryDetails, "definitionRepositoryDetails"

    # The path to the workflow README markdown file within the repository.
    # This file provides documentation and usage information for the
    # workflow. If not specified, the `README.md` file from the root
    # directory of the repository will be used.
    member readme_path : ::String, "readmePath"

    # The list of Nextflow profiles that are available for this workflow.
    # Profiles allow you to select predefined configuration settings at
    # runtime.
    member profiles : ::Array(::String), "profiles"

    # A mapping of profile names to their parameter templates. Each profile
    # defines its own set of parameters that you can use when starting a run
    # with that profile.
    member profile_parameter_templates : ::Hash(::String, ::Hash(::String, AWS::Omics::WorkflowParameter)), "profileParameterTemplates"

    define_shape_methods
  end

  class GetWorkflowVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workflow's ID. The `workflowId` is not the UUID.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowId"}

    # **Required.**
    # The workflow version name.
    member version_name : ::String, "versionName", ignore_serialize: true, required: true, http: {location: :label, wire: "versionName"}

    # The workflow's type.
    member type_ : (AWS::Omics::WorkflowType | ::String), "type", converter: AWS::Omics::Converters::WorkflowType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # The export format for the workflow.
    member export : ::Array((AWS::Omics::WorkflowExport | ::String)), "export", converter: ::JSON::ArrayConverter(AWS::Omics::Converters::WorkflowExport), ignore_serialize: true, http: {location: :query, wire: "export", list: true}

    # The 12-digit account ID of the workflow owner. The workflow owner ID
    # can be retrieved using the `GetShare` API operation. If you are the
    # workflow owner, you do not need to include this ID.
    member workflow_owner_id : ::String, "workflowOwnerId", ignore_serialize: true, http: {location: :query, wire: "workflowOwnerId"}

    define_shape_methods
  end

  class GetWorkflowVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the workflow version.
    member arn : ::String, "arn"

    # The workflow's ID.
    member workflow_id : ::String, "workflowId"

    # The workflow version name.
    member version_name : ::String, "versionName"

    # The accelerator for this workflow version.
    member accelerators : (AWS::Omics::Accelerators | ::String), "accelerators", converter: AWS::Omics::Converters::Accelerators

    # When the workflow version was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # Description of the workflow version.
    member description : ::String, "description"

    # Definition of the workflow version.
    member definition : ::String, "definition"

    # The workflow version's digest.
    member digest : ::String, "digest"

    # The workflow engine for this workflow version.
    member engine : (AWS::Omics::WorkflowEngine | ::String), "engine", converter: AWS::Omics::Converters::WorkflowEngine

    # The path of the main definition file for the workflow.
    member main : ::String, "main"

    # The metadata for the workflow version.
    member metadata : ::Hash(::String, ::String), "metadata"

    # The parameter template for the workflow version.
    member parameter_template : ::Hash(::String, AWS::Omics::WorkflowParameter), "parameterTemplate"

    # The workflow version status
    member status : (AWS::Omics::WorkflowStatus | ::String), "status", converter: AWS::Omics::Converters::WorkflowStatus

    # The workflow version status message
    member status_message : ::String, "statusMessage"

    # The default storage type for the run.
    member storage_type : (AWS::Omics::StorageType | ::String), "storageType", converter: AWS::Omics::Converters::StorageType

    # The default run storage capacity for static storage.
    member storage_capacity : ::Int32, "storageCapacity"

    # The workflow version type
    member type_ : (AWS::Omics::WorkflowType | ::String), "type", converter: AWS::Omics::Converters::WorkflowType

    # The workflow version tags
    member tags : ::Hash(::String, ::String), "tags"

    # The universally unique identifier (UUID) value for this workflow
    # version
    member uuid : ::String, "uuid"

    # Amazon Web Services Id of the owner of the bucket.
    member workflow_bucket_owner_id : ::String, "workflowBucketOwnerId"

    # The registry map that this workflow version uses.
    member container_registry_map : AWS::Omics::ContainerRegistryMap, "containerRegistryMap"

    # The README content for the workflow version, providing documentation
    # and usage information specific to this version.
    member readme : ::String, "readme"

    # Details about the source code repository that hosts the workflow
    # version definition files.
    member definition_repository_details : AWS::Omics::DefinitionRepositoryDetails, "definitionRepositoryDetails"

    # The path to the workflow version README markdown file within the
    # repository. This file provides documentation and usage information for
    # the workflow. If not specified, the `README.md` file from the root
    # directory of the repository will be used.
    member readme_path : ::String, "readmePath"

    # The list of Nextflow profiles that are available for this workflow
    # version. Profiles allow you to select predefined configuration
    # settings at runtime.
    member profiles : ::Array(::String), "profiles"

    # A mapping of profile names to their parameter templates. Each profile
    # defines its own set of parameters that you can use when starting a run
    # with that profile.
    member profile_parameter_templates : ::Hash(::String, ::Hash(::String, AWS::Omics::WorkflowParameter)), "profileParameterTemplates"

    define_shape_methods
  end

  # Information about the container image used for a task.
  class ImageDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URI of the container image.
    member image : ::String, "image"

    # The container image digest. If the image URI was transformed, this
    # will be the digest of the container image referenced by the
    # transformed URI.
    member image_digest : ::String, "imageDigest"

    # URI of the source registry. If the URI is from a third-party registry,
    # Amazon Web Services HealthOmics transforms the URI to the
    # corresponding ECR path, using the pull-through cache mapping rules.
    member source_image : ::String, "sourceImage"

    define_shape_methods
  end

  # Specifies image mappings that workflow tasks can use. For example, you
  # can replace all the task references of a public image to use an
  # equivalent image in your private ECR repository. You can use image
  # mappings with upstream registries that don't support pull through cache.
  # You need to manually synchronize the upstream registry with your private
  # repository.
  class ImageMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the URI of the source image in the upstream registry.
    member source_image : ::String, "sourceImage"

    # Specifies the URI of the corresponding image in the private ECR
    # registry.
    member destination_image : ::String, "destinationImage"

    define_shape_methods
  end

  # A filter for import read set jobs.
  class ImportReadSetFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A status to filter on.
    member status : (AWS::Omics::ReadSetImportJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetImportJobStatus

    # The filter's start date.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter

    # The filter's end date.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # An import read set job.
  class ImportReadSetJobItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The job's service role ARN.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::ReadSetImportJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetImportJobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # When the job completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A source for an import read set job.
  class ImportReadSetSourceItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source files' location in Amazon S3.
    member source_files : AWS::Omics::SourceFiles, "sourceFiles", required: true

    # **Required.**
    # The source's file type.
    member source_file_type : (AWS::Omics::FileType | ::String), "sourceFileType", converter: AWS::Omics::Converters::FileType, required: true

    # **Required.**
    # The source's status.
    member status : (AWS::Omics::ReadSetImportJobItemStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetImportJobItemStatus, required: true

    # **Required.**
    # The source's subject ID.
    member subject_id : ::String, "subjectId", required: true

    # **Required.**
    # The source's sample ID.
    member sample_id : ::String, "sampleId", required: true

    # The source's status message.
    member status_message : ::String, "statusMessage"

    # Where the source originated.
    member generated_from : ::String, "generatedFrom"

    # The source's genome reference ARN.
    member reference_arn : ::String, "referenceArn"

    # The source's name.
    member name : ::String, "name"

    # The source's description.
    member description : ::String, "description"

    # The source's tags.
    member tags : ::Hash(::String, ::String), "tags"

    # The source's read set ID.
    member read_set_id : ::String, "readSetId"

    define_shape_methods
  end

  # A filter for import references.
  class ImportReferenceFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A status to filter on.
    member status : (AWS::Omics::ReferenceImportJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReferenceImportJobStatus

    # The filter's start date.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter

    # The filter's end date.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # An import reference job.
  class ImportReferenceJobItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's reference store ID.
    member reference_store_id : ::String, "referenceStoreId", required: true

    # **Required.**
    # The job's service role ARN.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::ReferenceImportJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReferenceImportJobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # When the job completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # An genome reference source.
  class ImportReferenceSourceItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source's status.
    member status : (AWS::Omics::ReferenceImportJobItemStatus | ::String), "status", converter: AWS::Omics::Converters::ReferenceImportJobItemStatus, required: true

    # The source file's location in Amazon S3.
    member source_file : ::String, "sourceFile"

    # The source's status message.
    member status_message : ::String, "statusMessage"

    # The source's name.
    member name : ::String, "name"

    # The source's description.
    member description : ::String, "description"

    # The source's tags.
    member tags : ::Hash(::String, ::String), "tags"

    # The source's reference ID.
    member reference_id : ::String, "referenceId"

    define_shape_methods
  end

  # A per-run configuration that overrides or merges with fields from
  # `DefaultRunSetting` for a specific run.
  class InlineSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A customer-provided unique identifier for this run configuration
    # within the batch. After submission, use `ListRunsInBatch` to map each
    # `runSettingId` to the HealthOmics-generated `runId`.
    member run_setting_id : ::String, "runSettingId", required: true

    # An optional user-friendly name for this run.
    member name : ::String, "name"

    # Override the destination S3 URI for this run's outputs.
    member output_uri : ::String, "outputUri"

    # Override the priority for this run.
    member priority : ::Int32, "priority"

    # Per-run workflow parameters. Merged with
    # `defaultRunSetting.parameters`; values in this object take precedence
    # when keys overlap. If this entry specifies `parametersUri`, the run
    # doesn't use `defaultRunSetting.parameters`.
    member parameters : ::AWS::Document, "parameters"

    # The expected Amazon Web Services account ID of the owner of the output
    # S3 bucket for this run.
    member output_bucket_owner_id : ::String, "outputBucketOwnerId"

    # Per-run Amazon Web Services tags. Merged with
    # `defaultRunSetting.runTags`; values in this object take precedence
    # when keys overlap.
    member run_tags : ::Hash(::String, ::String), "runTags"

    # Per-run engine-specific settings. Use this field to specify
    # configuration options that are specific to the workflow engine (for
    # example, Nextflow profiles, Nextflow runtime configuration). Overrides
    # `defaultRunSetting.engineSettings` for this run.
    member engine_settings : ::AWS::Document, "engineSettings"

    # The S3 URI of a JSON file in your bucket that contains the parameters
    # for this run. Specify either `parameters` or `parametersUri` for this
    # run, not both. If you specify both, only this run fails. When you
    # specify `parametersUri`, the run uses only this file and doesn't use
    # `defaultRunSetting.parameters`.
    #
    # Amazon Web Services HealthOmics validates this file in the same way
    # that it validates the `parametersUri` field of `StartRun`. If the file
    # isn't valid, Amazon Web Services HealthOmics fails only this run with
    # the failure reason `INVALID_RUN_PARAMETERS`. To fix the file, check
    # `failureReason` and `statusMessage` in the `GetRun` response, correct
    # the file, and start the run again. For more information about
    # permissions, limits, and other requirements, see [Amazon Web Services
    # HealthOmics run
    # inputs](https://docs.aws.amazon.com/omics/latest/dev/workflows-run-inputs.html)
    # and [Amazon Web Services HealthOmics service
    # quotas](https://docs.aws.amazon.com/omics/latest/dev/fixed-quotas.html)
    # in the Amazon Web Services HealthOmics User Guide.
    member parameters_uri : ::String, "parametersUri"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred. Try the request again.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::JobStatus, JobStatus,
    {Submitted, "SUBMITTED", "The Job has been submitted to run"},
    {InProgress, "IN_PROGRESS", "The Job is executing"},
    {Cancelled, "CANCELLED", "The Job was cancelled"},
    {Completed, "COMPLETED", "The Job has completed"},
    {Failed, "FAILED", "The Job failed"},
    {CompletedWithFailures, "COMPLETED_WITH_FAILURES", "The Job completed with failed runs"},
  )

  # A filter for annotation import jobs.
  class ListAnnotationImportJobsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A status to filter on.
    member status : (AWS::Omics::JobStatus | ::String), "status", converter: AWS::Omics::Converters::JobStatus

    # A store name to filter on.
    member store_name : ::String, "storeName"

    define_shape_methods
  end

  class ListAnnotationImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of jobs to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # IDs of annotation import jobs to retrieve.
    member ids : ::Array(::String), "ids"

    # Specifies the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to apply to the list.
    member filter : AWS::Omics::ListAnnotationImportJobsFilter, "filter"

    define_shape_methods
  end

  class ListAnnotationImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of jobs.
    member annotation_import_jobs : ::Array(AWS::Omics::AnnotationImportJobItem), "annotationImportJobs"

    # Specifies the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Use filters to focus the returned annotation store versions on a
  # specific parameter, such as the status of the annotation store.
  class ListAnnotationStoreVersionsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of an annotation store version.
    member status : (AWS::Omics::VersionStatus | ::String), "status", converter: AWS::Omics::Converters::VersionStatus

    define_shape_methods
  end

  class ListAnnotationStoreVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an annotation store.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The maximum number of annotation store versions to return in one page
    # of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specifies the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to apply to the list of annotation store versions.
    member filter : AWS::Omics::ListAnnotationStoreVersionsFilter, "filter"

    define_shape_methods
  end

  class ListAnnotationStoreVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists all versions of an annotation store.
    member annotation_store_versions : ::Array(AWS::Omics::AnnotationStoreVersionItem), "annotationStoreVersions"

    # Specifies the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A filter for annotation stores.
  class ListAnnotationStoresFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A status to filter on.
    member status : (AWS::Omics::StoreStatus | ::String), "status", converter: AWS::Omics::Converters::StoreStatus

    define_shape_methods
  end

  class ListAnnotationStoresRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # IDs of stores to list.
    member ids : ::Array(::String), "ids"

    # The maximum number of stores to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to apply to the list.
    member filter : AWS::Omics::ListAnnotationStoresFilter, "filter"

    define_shape_methods
  end

  class ListAnnotationStoresResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of stores.
    member annotation_stores : ::Array(AWS::Omics::AnnotationStoreItem), "annotationStores"

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of batches to return. If not specified, defaults to
    # 100.
    member max_items : ::Int32, "maxItems", ignore_serialize: true, http: {location: :query, wire: "maxItems"}

    # A pagination token returned from a prior `ListBatch` call.
    member starting_token : ::String, "startingToken", ignore_serialize: true, http: {location: :query, wire: "startingToken"}

    # Filter batches by status.
    member status : (AWS::Omics::BatchStatus | ::String), "status", converter: AWS::Omics::Converters::BatchStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # Filter batches by name.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # Filter batches by run group ID.
    member run_group_id : ::String, "runGroupId", ignore_serialize: true, http: {location: :query, wire: "runGroupId"}

    define_shape_methods
  end

  class ListBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of batch summary objects. See `BatchListItem`.
    member items : ::Array(AWS::Omics::BatchListItem), "items"

    # A pagination token to retrieve the next page of results. Absent when
    # no further results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token for retrieving next page of results.
    member starting_token : ::String, "startingToken", ignore_serialize: true, http: {location: :query, wire: "startingToken"}

    define_shape_methods
  end

  class ListConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of configuration items.
    member items : ::Array(AWS::Omics::ConfigurationListItem), "items"

    # Token for retrieving next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMultipartReadSetUploadsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Sequence Store ID used for the multipart uploads.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # The maximum number of multipart uploads returned in a page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Next token returned in the response of a previous
    # ListMultipartReadSetUploads call. Used to get the next page of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListMultipartReadSetUploadsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Next token returned in the response of a previous
    # ListMultipartReadSetUploads call. Used to get the next page of
    # results.
    member next_token : ::String, "nextToken"

    # An array of multipart uploads.
    member uploads : ::Array(AWS::Omics::MultipartReadSetUploadListItem), "uploads"

    define_shape_methods
  end

  class ListReadSetActivationJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The read set's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # The maximum number of read set activation jobs to return in one page
    # of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to apply to the list.
    member filter : AWS::Omics::ActivateReadSetFilter, "filter"

    define_shape_methods
  end

  class ListReadSetActivationJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    # A list of jobs.
    member activation_jobs : ::Array(AWS::Omics::ActivateReadSetJobItem), "activationJobs"

    define_shape_methods
  end

  class ListReadSetExportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The jobs' sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # The maximum number of jobs to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to apply to the list.
    member filter : AWS::Omics::ExportReadSetFilter, "filter"

    define_shape_methods
  end

  class ListReadSetExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    # A list of jobs.
    member export_jobs : ::Array(AWS::Omics::ExportReadSetJobDetail), "exportJobs"

    define_shape_methods
  end

  class ListReadSetImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of jobs to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The jobs' sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # A filter to apply to the list.
    member filter : AWS::Omics::ImportReadSetFilter, "filter"

    define_shape_methods
  end

  class ListReadSetImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    # A list of jobs.
    member import_jobs : ::Array(AWS::Omics::ImportReadSetJobItem), "importJobs"

    define_shape_methods
  end

  class ListReadSetUploadPartsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Sequence Store ID used for the multipart uploads.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # **Required.**
    # The ID for the initiated multipart upload.
    member upload_id : ::String, "uploadId", ignore_serialize: true, required: true, http: {location: :label, wire: "uploadId"}

    # **Required.**
    # The source file for the upload part.
    member part_source : (AWS::Omics::ReadSetPartSource | ::String), "partSource", converter: AWS::Omics::Converters::ReadSetPartSource, required: true

    # The maximum number of read set upload parts returned in a page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Next token returned in the response of a previous
    # ListReadSetUploadPartsRequest call. Used to get the next page of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Attributes used to filter for a specific subset of read set part
    # uploads.
    member filter : AWS::Omics::ReadSetUploadPartListFilter, "filter"

    define_shape_methods
  end

  class ListReadSetUploadPartsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Next token returned in the response of a previous
    # ListReadSetUploadParts call. Used to get the next page of results.
    member next_token : ::String, "nextToken"

    # An array of upload parts.
    member parts : ::Array(AWS::Omics::ReadSetUploadPartListItem), "parts"

    define_shape_methods
  end

  class ListReadSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The jobs' sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # The maximum number of read sets to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to apply to the list.
    member filter : AWS::Omics::ReadSetFilter, "filter"

    define_shape_methods
  end

  class ListReadSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of read sets.
    member read_sets : ::Array(AWS::Omics::ReadSetListItem), "readSets", required: true

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReferenceImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of jobs to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The job's reference store ID.
    member reference_store_id : ::String, "referenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "referenceStoreId"}

    # A filter to apply to the list.
    member filter : AWS::Omics::ImportReferenceFilter, "filter"

    define_shape_methods
  end

  class ListReferenceImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    # A lis of jobs.
    member import_jobs : ::Array(AWS::Omics::ImportReferenceJobItem), "importJobs"

    define_shape_methods
  end

  class ListReferenceStoresRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of stores to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to apply to the list.
    member filter : AWS::Omics::ReferenceStoreFilter, "filter"

    define_shape_methods
  end

  class ListReferenceStoresResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of reference stores.
    member reference_stores : ::Array(AWS::Omics::ReferenceStoreDetail), "referenceStores", required: true

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The references' reference store ID.
    member reference_store_id : ::String, "referenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "referenceStoreId"}

    # The maximum number of references to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to apply to the list.
    member filter : AWS::Omics::ReferenceFilter, "filter"

    define_shape_methods
  end

  class ListReferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of references.
    member references : ::Array(AWS::Omics::ReferenceListItem), "references", required: true

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRunCachesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Optional pagination token returned from a prior call to the
    # `ListRunCaches` API operation.
    member starting_token : ::String, "startingToken", ignore_serialize: true, http: {location: :query, wire: "startingToken"}

    define_shape_methods
  end

  class ListRunCachesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about each run cache in the response.
    member items : ::Array(AWS::Omics::RunCacheListItem), "items"

    # Pagination token to retrieve additional run caches. If the response
    # does not have a `nextToken`value, you have reached to the end of the
    # list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRunGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The run groups' name.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member starting_token : ::String, "startingToken", ignore_serialize: true, http: {location: :query, wire: "startingToken"}

    # The maximum number of run groups to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRunGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of groups.
    member items : ::Array(AWS::Omics::RunGroupListItem), "items"

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRunTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The run's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # Filter the list by status.
    member status : (AWS::Omics::TaskStatus | ::String), "status", converter: AWS::Omics::Converters::TaskStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member starting_token : ::String, "startingToken", ignore_serialize: true, http: {location: :query, wire: "startingToken"}

    # The maximum number of run tasks to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRunTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tasks.
    member items : ::Array(AWS::Omics::TaskListItem), "items"

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRunsInBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier portion of the run batch ARN.
    member batch_id : ::String, "batchId", ignore_serialize: true, required: true, http: {location: :label, wire: "batchId"}

    # The maximum number of runs to return.
    member max_items : ::Int32, "maxItems", ignore_serialize: true, http: {location: :query, wire: "maxItems"}

    # A pagination token returned from a prior `ListRunsInBatch` call.
    member starting_token : ::String, "startingToken", ignore_serialize: true, http: {location: :query, wire: "startingToken"}

    # Filter runs by submission status.
    member submission_status : (AWS::Omics::SubmissionStatus | ::String), "submissionStatus", converter: AWS::Omics::Converters::SubmissionStatus, ignore_serialize: true, http: {location: :query, wire: "submissionStatus"}

    # Filter runs by the customer-provided run setting ID.
    member run_setting_id : ::String, "runSettingId", ignore_serialize: true, http: {location: :query, wire: "runSettingId"}

    # Filter runs by the HealthOmics-generated run ID.
    member run_id : ::String, "runId", ignore_serialize: true, http: {location: :query, wire: "runId"}

    define_shape_methods
  end

  class ListRunsInBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of run entries in the batch. See `RunBatchListItem`.
    member runs : ::Array(AWS::Omics::RunBatchListItem), "runs"

    # A pagination token to retrieve the next page of results. Absent when
    # the last run has been returned.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter the list by run name.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # Filter the list by run group ID.
    member run_group_id : ::String, "runGroupId", ignore_serialize: true, http: {location: :query, wire: "runGroupId"}

    # Filter by batch ID.
    member batch_id : ::String, "batchId", ignore_serialize: true, http: {location: :query, wire: "batchId"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member starting_token : ::String, "startingToken", ignore_serialize: true, http: {location: :query, wire: "startingToken"}

    # The maximum number of runs to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The status of a run.
    member status : (AWS::Omics::RunStatus | ::String), "status", converter: AWS::Omics::Converters::RunStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of runs.
    member items : ::Array(AWS::Omics::RunListItem), "items"

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSequenceStoresRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of stores to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to apply to the list.
    member filter : AWS::Omics::SequenceStoreFilter, "filter"

    define_shape_methods
  end

  class ListSequenceStoresResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of sequence stores.
    member sequence_stores : ::Array(AWS::Omics::SequenceStoreDetail), "sequenceStores", required: true

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSharesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The account that owns the resource shares.
    member resource_owner : (AWS::Omics::ResourceOwner | ::String), "resourceOwner", converter: AWS::Omics::Converters::ResourceOwner, required: true

    # Attributes that you use to filter for a specific subset of resource
    # shares.
    member filter : AWS::Omics::Filter, "filter"

    # Next token returned in the response of a previous
    # ListReadSetUploadPartsRequest call. Used to get the next page of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of shares to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSharesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The shares available and their metadata details.
    member shares : ::Array(AWS::Omics::ShareDetails), "shares", required: true

    # Next token returned in the response of a previous ListSharesResponse
    # call. Used to get the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource's ARN.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of tags.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # A filter for variant import jobs.
  class ListVariantImportJobsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A status to filter on.
    member status : (AWS::Omics::JobStatus | ::String), "status", converter: AWS::Omics::Converters::JobStatus

    # A store name to filter on.
    member store_name : ::String, "storeName"

    define_shape_methods
  end

  class ListVariantImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of import jobs to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A list of job IDs.
    member ids : ::Array(::String), "ids"

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to apply to the list.
    member filter : AWS::Omics::ListVariantImportJobsFilter, "filter"

    define_shape_methods
  end

  class ListVariantImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of jobs.
    member variant_import_jobs : ::Array(AWS::Omics::VariantImportJobItem), "variantImportJobs"

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A filter for variant stores.
  class ListVariantStoresFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A status to filter on.
    member status : (AWS::Omics::StoreStatus | ::String), "status", converter: AWS::Omics::Converters::StoreStatus

    define_shape_methods
  end

  class ListVariantStoresRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of stores to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A list of store IDs.
    member ids : ::Array(::String), "ids"

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to apply to the list.
    member filter : AWS::Omics::ListVariantStoresFilter, "filter"

    define_shape_methods
  end

  class ListVariantStoresResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of variant stores.
    member variant_stores : ::Array(AWS::Omics::VariantStoreItem), "variantStores"

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkflowVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workflow's ID. The `workflowId` is not the UUID.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowId"}

    # The workflow type.
    member type_ : (AWS::Omics::WorkflowType | ::String), "type", converter: AWS::Omics::Converters::WorkflowType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # The 12-digit account ID of the workflow owner. The workflow owner ID
    # can be retrieved using the `GetShare` API operation. If you are the
    # workflow owner, you do not need to include this ID.
    member workflow_owner_id : ::String, "workflowOwnerId", ignore_serialize: true, http: {location: :query, wire: "workflowOwnerId"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member starting_token : ::String, "startingToken", ignore_serialize: true, http: {location: :query, wire: "startingToken"}

    # The maximum number of workflows to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListWorkflowVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of workflow version items.
    member items : ::Array(AWS::Omics::WorkflowVersionListItem), "items"

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkflowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter the list by workflow type.
    member type_ : (AWS::Omics::WorkflowType | ::String), "type", converter: AWS::Omics::Converters::WorkflowType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # Filter the list by workflow name.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member starting_token : ::String, "startingToken", ignore_serialize: true, http: {location: :query, wire: "startingToken"}

    # The maximum number of workflows to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListWorkflowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of workflow items.
    member items : ::Array(AWS::Omics::WorkflowListItem), "items"

    # A pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Part of the response to ListMultipartReadSetUploads, excluding completed
  # and aborted multipart uploads.
  class MultipartReadSetUploadListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sequence store ID used for the multipart upload.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The ID for the initiated multipart upload.
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The type of file the read set originated from.
    member source_file_type : (AWS::Omics::FileType | ::String), "sourceFileType", converter: AWS::Omics::Converters::FileType, required: true

    # **Required.**
    # The read set source's subject ID.
    member subject_id : ::String, "subjectId", required: true

    # **Required.**
    # The read set source's sample ID.
    member sample_id : ::String, "sampleId", required: true

    # **Required.**
    # The source of an uploaded part.
    member generated_from : ::String, "generatedFrom", required: true

    # **Required.**
    # The source's reference ARN.
    member reference_arn : ::String, "referenceArn", required: true

    # **Required.**
    # The time stamp for when a direct upload was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of a read set.
    member name : ::String, "name"

    # The description of a read set.
    member description : ::String, "description"

    # Any tags you wish to add to a read set.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::NetworkingMode, NetworkingMode,
    {Restricted, "RESTRICTED", ""},
    {Vpc, "VPC", ""},
  )

  struct NotSupportedOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation is not supported by Amazon Omics, or the API does not
  # exist.
  class NotSupportedOperationException < ServiceError
    json_error NotSupportedOperationExceptionPayload, message: message, message_key: "message"
  end

  class PutS3AccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 access point ARN where you want to put the access policy.
    member s3_access_point_arn : ::String, "s3AccessPointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "s3AccessPointArn"}

    # **Required.**
    # The resource policy that controls S3 access to the store.
    member s3_access_policy : ::String, "s3AccessPolicy", required: true

    define_shape_methods
  end

  class PutS3AccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The S3 access point ARN that now has the access policy.
    member s3_access_point_arn : ::String, "s3AccessPointArn"

    # The Amazon Web Services-generated Sequence Store or Reference Store
    # ID.
    member store_id : ::String, "storeId"

    # The type of store associated with the access point.
    member store_type : (AWS::Omics::StoreType | ::String), "storeType", converter: AWS::Omics::Converters::StoreType

    define_shape_methods
  end

  struct RangeNotSatisfiableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The ranges specified in the request are not valid.
  class RangeNotSatisfiableException < ServiceError
    json_error RangeNotSatisfiableExceptionPayload, message: message, message_key: "message"
  end

  # Read options for an annotation import job.
  class ReadOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The file's field separator.
    member sep : ::String, "sep"

    # The file's encoding.
    member encoding : ::String, "encoding"

    # The file's quote character.
    member quote : ::String, "quote"

    # Whether all values need to be quoted, or just those that contain
    # quotes.
    member quote_all : ::Bool, "quoteAll", default: false

    # A character for escaping quotes in the file.
    member escape : ::String, "escape"

    # Whether quotes need to be escaped in the file.
    member escape_quotes : ::Bool, "escapeQuotes", default: false

    # The file's comment character.
    member comment : ::String, "comment"

    # Whether the file has a header row.
    member header : ::Bool, "header", default: false

    # A line separator for the file.
    member line_sep : ::String, "lineSep"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReadSetActivationJobItemStatus, ReadSetActivationJobItemStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Finished, "FINISHED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReadSetActivationJobStatus, ReadSetActivationJobStatus,
    {Submitted, "SUBMITTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithFailures, "COMPLETED_WITH_FAILURES", ""},
  )

  # An error from a batch read set operation.
  class ReadSetBatchError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The error's code.
    member code : ::String, "code", required: true

    # **Required.**
    # The error's message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReadSetExportJobItemStatus, ReadSetExportJobItemStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Finished, "FINISHED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReadSetExportJobStatus, ReadSetExportJobStatus,
    {Submitted, "SUBMITTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithFailures, "COMPLETED_WITH_FAILURES", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReadSetFile, ReadSetFile,
    {Source1, "SOURCE1", ""},
    {Source2, "SOURCE2", ""},
    {Index, "INDEX", ""},
  )

  # Files in a read set.
  class ReadSetFiles
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The location of the first file in Amazon S3.
    member source1 : AWS::Omics::FileInformation, "source1"

    # The location of the second file in Amazon S3.
    member source2 : AWS::Omics::FileInformation, "source2"

    # The files' index.
    member index : AWS::Omics::FileInformation, "index"

    define_shape_methods
  end

  # A filter for read sets.
  class ReadSetFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A name to filter on.
    member name : ::String, "name"

    # A status to filter on.
    member status : (AWS::Omics::ReadSetStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetStatus

    # A genome reference ARN to filter on.
    member reference_arn : ::String, "referenceArn"

    # The filter's start date.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter

    # The filter's end date.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter

    # The read set source's sample ID.
    member sample_id : ::String, "sampleId"

    # The read set source's subject ID.
    member subject_id : ::String, "subjectId"

    # Where the source originated.
    member generated_from : ::String, "generatedFrom"

    # The creation type of the read set.
    member creation_type : (AWS::Omics::CreationType | ::String), "creationType", converter: AWS::Omics::Converters::CreationType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReadSetImportJobItemStatus, ReadSetImportJobItemStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Finished, "FINISHED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReadSetImportJobStatus, ReadSetImportJobStatus,
    {Submitted, "SUBMITTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithFailures, "COMPLETED_WITH_FAILURES", ""},
  )

  # A read set.
  class ReadSetListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The read set's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The read set's ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The read set's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The read set's status.
    member status : (AWS::Omics::ReadSetStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetStatus, required: true

    # **Required.**
    # The read set's file type.
    member file_type : (AWS::Omics::FileType | ::String), "fileType", converter: AWS::Omics::Converters::FileType, required: true

    # **Required.**
    # When the read set was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The read set's subject ID.
    member subject_id : ::String, "subjectId"

    # The read set's sample ID.
    member sample_id : ::String, "sampleId"

    # The read set's name.
    member name : ::String, "name"

    # The read set's description.
    member description : ::String, "description"

    # The read set's genome reference ARN.
    member reference_arn : ::String, "referenceArn"

    member sequence_information : AWS::Omics::SequenceInformation, "sequenceInformation"

    # The status for a read set. It provides more detail as to why the read
    # set has a status.
    member status_message : ::String, "statusMessage"

    # The creation type of the read set.
    member creation_type : (AWS::Omics::CreationType | ::String), "creationType", converter: AWS::Omics::Converters::CreationType

    # The entity tag (ETag) is a hash of the object representing its
    # semantic content.
    member etag : AWS::Omics::ETag, "etag"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReadSetPartSource, ReadSetPartSource,
    {Source1, "SOURCE1", ""},
    {Source2, "SOURCE2", ""},
  )

  # The S3 URI for each read set file.
  class ReadSetS3Access
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The S3 URI for each read set file.
    member s3_uri : ::String, "s3Uri"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReadSetStatus, ReadSetStatus,
    {Archived, "ARCHIVED", ""},
    {Activating, "ACTIVATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {ProcessingUpload, "PROCESSING_UPLOAD", ""},
    {UploadFailed, "UPLOAD_FAILED", ""},
  )

  # Filter settings that select for read set upload parts of interest.
  class ReadSetUploadPartListFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters for read set uploads after a specified time.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter

    # Filters for read set part uploads before a specified time.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The metadata of a single part of a file that was added to a multipart
  # upload. A list of these parts is returned in the response to the
  # ListReadSetUploadParts API.
  class ReadSetUploadPartListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number identifying the part in an upload.
    member part_number : ::Int32, "partNumber", required: true

    # **Required.**
    # The size of the the part in an upload.
    member part_size : ::Int64, "partSize", required: true

    # **Required.**
    # The origin of the part being direct uploaded.
    member part_source : (AWS::Omics::ReadSetPartSource | ::String), "partSource", converter: AWS::Omics::Converters::ReadSetPartSource, required: true

    # **Required.**
    # A unique identifier used to confirm that parts are being added to the
    # correct upload.
    member checksum : ::String, "checksum", required: true

    # The time stamp for when a direct upload was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The time stamp for the most recent update to an uploaded part.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReferenceCreationType, ReferenceCreationType,
    {Import, "IMPORT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReferenceFile, ReferenceFile,
    {Source, "SOURCE", ""},
    {Index, "INDEX", ""},
  )

  # A set of genome reference files.
  class ReferenceFiles
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source file's location in Amazon S3.
    member source : AWS::Omics::FileInformation, "source"

    # The files' index.
    member index : AWS::Omics::FileInformation, "index"

    define_shape_methods
  end

  # A filter for references.
  class ReferenceFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A name to filter on.
    member name : ::String, "name"

    # An MD5 checksum to filter on.
    member md5 : ::String, "md5"

    # The filter's start date.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter

    # The filter's end date.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReferenceImportJobItemStatus, ReferenceImportJobItemStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Finished, "FINISHED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReferenceImportJobStatus, ReferenceImportJobStatus,
    {Submitted, "SUBMITTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithFailures, "COMPLETED_WITH_FAILURES", ""},
  )

  # A genome reference.
  module ReferenceItem
    module Readers
      define_variant_readers(
        {as_reference_arn, Variants::ReferenceArn, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The reference's ARN.
      class ReferenceArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_reference_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ReferenceArn | Unknown

    define_variant_factories(
      {reference_arn, ReferenceArn, ::String},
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
                 when "referenceArn" then Variants::ReferenceArn.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ReferenceItem",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ReferenceItem",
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
              in Variants::ReferenceArn then "referenceArn"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Omics::ReferenceItem::Unknown"))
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
        pull.read_array { arr << ::AWS::Omics::ReferenceItem.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Omics::ReferenceItem.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Omics::ReferenceItem.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Omics::ReferenceItem.to_json(__v, json) } }
        end
      end
    end
  end

  # A genome reference.
  class ReferenceListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reference's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The reference's ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The reference's store ID.
    member reference_store_id : ::String, "referenceStoreId", required: true

    # **Required.**
    # The reference's MD5 checksum.
    member md5 : ::String, "md5", required: true

    # **Required.**
    # When the reference was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the reference was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The reference's status.
    member status : (AWS::Omics::ReferenceStatus | ::String), "status", converter: AWS::Omics::Converters::ReferenceStatus

    # The reference's name.
    member name : ::String, "name"

    # The reference's description.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::ReferenceStatus, ReferenceStatus,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Details about a reference store.
  class ReferenceStoreDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The store's name.
    member name : ::String, "name"

    # The store's description.
    member description : ::String, "description"

    # The store's server-side encryption (SSE) settings.
    member sse_config : AWS::Omics::SseConfig, "sseConfig"

    define_shape_methods
  end

  # A filter for reference stores.
  class ReferenceStoreFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name to filter on.
    member name : ::String, "name"

    # The filter's start date.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter

    # The filter's end date.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Maps an upstream container registry to a repository prefix in your
  # Amazon Elastic Container Registry (Amazon ECR) private registry. For
  # registries that Amazon ECR pull through cache supports, you create a
  # pull through cache rule that synchronizes the upstream repositories with
  # your private repositories. You can also use some registries that pull
  # through cache doesn't support. For these registries, specify
  # `credentialArn`, and Amazon Web Services HealthOmics copies each image
  # into a private Amazon ECR repository the first time a task needs it.
  class RegistryMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URI of the upstream registry.
    member upstream_registry_url : ::String, "upstreamRegistryUrl", required: true

    # **Required.**
    # The repository prefix to use in the ECR private repository.
    member ecr_repository_prefix : ::String, "ecrRepositoryPrefix", required: true

    # The repository prefix of the corresponding repository in the upstream
    # registry.
    member upstream_repository_prefix : ::String, "upstreamRepositoryPrefix"

    # Account ID of the account that owns the upstream container image.
    member ecr_account_id : ::String, "ecrAccountId"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret that holds the credentials for the upstream registry.
    # You must specify this value when Amazon Elastic Container Registry
    # (Amazon ECR) doesn't support pull through cache for the upstream
    # registry. HealthOmics supports only some of these registries. The
    # workflow role must have permission to call the
    # `secretsmanager:GetSecretValue` operation on the secret. For more
    # information about the supported registries, see [Container
    # images](https://docs.aws.amazon.com/omics/latest/dev/workflows-ecr.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member credential_arn : ::String, "credentialArn"

    define_shape_methods
  end

  struct RequestTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request timed out.
  class RequestTimeoutException < ServiceError
    json_error RequestTimeoutExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The target resource was not found in the current Region.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::ResourceOwner, ResourceOwner,
    {Self, "SELF", "The resource owner is the calling account"},
    {Other, "OTHER", "The resource owner is an account other than the caller"},
  )

  # A single run entry returned by `ListRunsInBatch`.
  class RunBatchListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The customer-provided identifier for the run configuration. Use this
    # to correlate results back to the input configuration provided in
    # `inlineSettings` or `s3UriSettings`.
    member run_setting_id : ::String, "runSettingId"

    # The HealthOmics-generated identifier for the workflow run. Empty if
    # submission failed.
    member run_id : ::String, "runId"

    # The universally unique identifier (UUID) for the run.
    member run_internal_uuid : ::String, "runInternalUuid"

    # The unique ARN of the workflow run.
    member run_arn : ::String, "runArn"

    # The submission outcome for this run.
    member submission_status : (AWS::Omics::SubmissionStatus | ::String), "submissionStatus", converter: AWS::Omics::Converters::SubmissionStatus

    # The error category for a failed submission. See the run-level failure
    # table in the HealthOmics User Guide for details on each value.
    member submission_failure_reason : ::String, "submissionFailureReason"

    # A detailed message describing the submission failure.
    member submission_failure_message : ::String, "submissionFailureMessage"

    define_shape_methods
  end

  # List entry for one run cache.
  class RunCacheListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique resource identifier for the run cache.
    member arn : ::String, "arn"

    # Default cache behavior for the run cache.
    member cache_behavior : (AWS::Omics::CacheBehavior | ::String), "cacheBehavior", converter: AWS::Omics::Converters::CacheBehavior

    # The S3 uri for the run cache data.
    member cache_s3_uri : ::String, "cacheS3Uri"

    # The time that this run cache was created (an ISO 8601 formatted
    # string).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The identifier for this run cache.
    member id : ::String, "id"

    # The name of the run cache.
    member name : ::String, "name"

    # The run cache status.
    member status : (AWS::Omics::RunCacheStatus | ::String), "status", converter: AWS::Omics::Converters::RunCacheStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::RunCacheStatus, RunCacheStatus,
    {Active, "ACTIVE", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
  )

  # Run-specific configuration settings.
  class RunConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # VPC configuration for workflow runs.
    member vpc_config : AWS::Omics::VpcConfig, "vpcConfig"

    define_shape_methods
  end

  # Run-specific configuration settings with computed values.
  class RunConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # VPC configuration for workflow runs with computed VPC ID.
    member vpc_config : AWS::Omics::VpcConfigResponse, "vpcConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::RunExport, RunExport,
    {Definition, "DEFINITION", ""},
  )

  # A run group.
  class RunGroupListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The group's ARN.
    member arn : ::String, "arn"

    # The group's ID.
    member id : ::String, "id"

    # The group's name.
    member name : ::String, "name"

    # The group's maximum CPU count setting.
    member max_cpus : ::Int32, "maxCpus"

    # The group's maximum concurrent run setting.
    member max_runs : ::Int32, "maxRuns"

    # The group's maximum duration setting in minutes.
    member max_duration : ::Int32, "maxDuration"

    # When the group was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The maximum GPUs that can be used by a run group.
    member max_gpus : ::Int32, "maxGpus"

    define_shape_methods
  end

  # A workflow run.
  class RunListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The run's ARN.
    member arn : ::String, "arn"

    # The run's ID.
    member id : ::String, "id"

    # The run's status.
    member status : (AWS::Omics::RunStatus | ::String), "status", converter: AWS::Omics::Converters::RunStatus

    # The run's workflow ID.
    member workflow_id : ::String, "workflowId"

    # The run's batch ID.
    member batch_id : ::String, "batchId"

    # The run's name.
    member name : ::String, "name"

    # The run's priority.
    member priority : ::Int32, "priority"

    # The run's storage capacity in gibibytes. For dynamic storage, after
    # the run has completed, this value is the maximum amount of storage
    # used during the run.
    member storage_capacity : ::Int32, "storageCapacity"

    # When the run was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # When the run started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # When the run stopped.
    member stop_time : ::Time, "stopTime", converter: AWS::JSON::DateTimeStringConverter

    # The run's storage type.
    member storage_type : (AWS::Omics::StorageType | ::String), "storageType", converter: AWS::Omics::Converters::StorageType

    # The name of the workflow version.
    member workflow_version_name : ::String, "workflowVersionName"

    # The name of the workflow.
    member workflow_name : ::String, "workflowName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::RunLogLevel, RunLogLevel,
    {Off, "OFF", ""},
    {Fatal, "FATAL", ""},
    {Error, "ERROR", ""},
    {All, "ALL", ""},
  )

  # The log stream Amazon Resource Names (ARNs) for the run.
  class RunLogLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The log stream ARN for the engine log.
    member engine_log_stream : ::String, "engineLogStream"

    # The log stream ARN for the run log.
    member run_log_stream : ::String, "runLogStream"

    # The log stream ARN for the run manifest. This value is usually
    # available within seconds after `GetRun` returns `COMPLETED`, `FAILED`,
    # or `CANCELLED`, and almost always within 2 minutes. If you need the
    # value, call `GetRun` again with backoff and a time limit, such as 5
    # minutes. A run might end without a value, for example, when its log
    # level is `OFF`. Runs that ended before this field was available have
    # no value.
    member manifest_log_stream : ::String, "manifestLogStream"

    define_shape_methods
  end

  # The mode controls the path prefixes that the service adds beneath
  # `outputUri`. Valid values:
  #
  # - `SERVICE_DEFINED` – Adds a run-specific prefix
  # - `NONE_WITH_OVERWRITE` – Adds no prefix and overwrites existing
  #   objects at the run's output keys
  ::AWS::Core.define_aws_enum(::AWS::Omics::RunOutputUriPrefixMode, RunOutputUriPrefixMode,
    {ServiceDefined, "SERVICE_DEFINED", ""},
    {NoneWithOverwrite, "NONE_WITH_OVERWRITE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::RunRetentionMode, RunRetentionMode,
    {Retain, "RETAIN", ""},
    {Remove, "REMOVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::RunStatus, RunStatus,
    {Pending, "PENDING", ""},
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Completed, "COMPLETED", ""},
    {Deleted, "DELETED", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
  )

  # A summary of the runs in a batch.
  class RunSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of pending runs.
    member pending_run_count : ::Int32, "pendingRunCount"

    # The number of starting runs.
    member starting_run_count : ::Int32, "startingRunCount"

    # The number of running runs.
    member running_run_count : ::Int32, "runningRunCount"

    # The number of stopping runs.
    member stopping_run_count : ::Int32, "stoppingRunCount"

    # The number of completed runs.
    member completed_run_count : ::Int32, "completedRunCount"

    # The number of deleted runs.
    member deleted_run_count : ::Int32, "deletedRunCount"

    # The number of failed runs.
    member failed_run_count : ::Int32, "failedRunCount"

    # The number of cancelled runs.
    member cancelled_run_count : ::Int32, "cancelledRunCount"

    define_shape_methods
  end

  # S3 access configuration parameters.
  class S3AccessConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Location of the access logs.
    member access_log_location : ::String, "accessLogLocation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::SchemaValueType, SchemaValueType,
    {Long, "LONG", "LONG type"},
    {Int, "INT", "INT type"},
    {String, "STRING", "STRING type"},
    {Float, "FLOAT", "FLOAT type"},
    {Double, "DOUBLE", "DOUBLE type"},
    {Boolean, "BOOLEAN", "BOOLEAN type"},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::ScratchStorageMode, ScratchStorageMode,
    {Local, "LOCAL", ""},
    {Shared, "SHARED", ""},
  )

  # Details about a sequence.
  class SequenceInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sequence's total read count.
    member total_read_count : ::Int64, "totalReadCount"

    # The sequence's total base count.
    member total_base_count : ::Int64, "totalBaseCount"

    # Where the sequence originated.
    member generated_from : ::String, "generatedFrom"

    # The sequence's alignment setting.
    member alignment : ::String, "alignment"

    define_shape_methods
  end

  # Details about a sequence store.
  class SequenceStoreDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The store's name.
    member name : ::String, "name"

    # The store's description.
    member description : ::String, "description"

    # The store's server-side encryption (SSE) settings.
    member sse_config : AWS::Omics::SseConfig, "sseConfig"

    # An S3 location that is used to store files that have failed a direct
    # upload.
    member fallback_location : ::String, "fallbackLocation"

    # The algorithm family of the ETag.
    member e_tag_algorithm_family : (AWS::Omics::ETagAlgorithmFamily | ::String), "eTagAlgorithmFamily", converter: AWS::Omics::Converters::ETagAlgorithmFamily

    # Status of the sequence store.
    member status : (AWS::Omics::SequenceStoreStatus | ::String), "status", converter: AWS::Omics::Converters::SequenceStoreStatus

    # The status message of the sequence store.
    member status_message : ::String, "statusMessage"

    # The last-updated time of the Sequence Store.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A filter for a sequence store.
  class SequenceStoreFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A name to filter on.
    member name : ::String, "name"

    # The filter's start date.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter

    # The filter's end date.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter

    # Filter results based on status.
    member status : (AWS::Omics::SequenceStoreStatus | ::String), "status", converter: AWS::Omics::Converters::SequenceStoreStatus

    # Filter results based on stores updated after the specified time.
    member updated_after : ::Time, "updatedAfter", converter: AWS::JSON::DateTimeStringConverter

    # Filter results based on stores updated before the specified time.
    member updated_before : ::Time, "updatedBefore", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The S3 access metadata of the sequence store.
  class SequenceStoreS3Access
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The S3 URI of the sequence store.
    member s3_uri : ::String, "s3Uri"

    # This is ARN of the access point associated with the S3 bucket storing
    # read sets.
    member s3_access_point_arn : ::String, "s3AccessPointArn"

    # Location of the access logs.
    member access_log_location : ::String, "accessLogLocation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::SequenceStoreStatus, SequenceStoreStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The details of a resource share.
  class ShareDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the resource share.
    member share_id : ::String, "shareId"

    # The Arn of the shared resource.
    member resource_arn : ::String, "resourceArn"

    # The ID of the shared resource.
    member resource_id : ::String, "resourceId"

    # The principal subscriber is the account that is sharing the resource.
    member principal_subscriber : ::String, "principalSubscriber"

    # The account ID for the data owner. The owner creates the resource
    # share.
    member owner_id : ::String, "ownerId"

    # The status of the share.
    member status : (AWS::Omics::ShareStatus | ::String), "status", converter: AWS::Omics::Converters::ShareStatus

    # The status message for a resource share. It provides additional
    # details about the share status.
    member status_message : ::String, "statusMessage"

    # The name of the resource share.
    member share_name : ::String, "shareName"

    # The timestamp of when the resource share was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of the resource share update.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::ShareResourceType, ShareResourceType,
    {VariantStore, "VARIANT_STORE", "The share is on a variant store"},
    {AnnotationStore, "ANNOTATION_STORE", "The share is on an annotation store"},
    {Workflow, "WORKFLOW", "The share is on a workflow"},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::ShareStatus, ShareStatus,
    {Pending, "PENDING", "The share has been created but is not yet active"},
    {Activating, "ACTIVATING", "The share is activated"},
    {Active, "ACTIVE", "The share is active and can be used"},
    {Deleting, "DELETING", "The share is being deleted"},
    {Deleted, "DELETED", "The share has been deleted"},
    {Failed, "FAILED", "The share has failed to activate or delete"},
  )

  # Source files for a sequence.
  class SourceFiles
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location of the first file in Amazon S3.
    member source1 : ::String, "source1", required: true

    # The location of the second file in Amazon S3.
    member source2 : ::String, "source2"

    define_shape_methods
  end

  # Contains information about the source reference in a code repository,
  # such as a branch, tag, or commit.
  class SourceReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of source reference, such as branch, tag, or commit.
    member type_ : (AWS::Omics::SourceReferenceType | ::String), "type", converter: AWS::Omics::Converters::SourceReferenceType, required: true

    # **Required.**
    # The value of the source reference, such as the branch name, tag name,
    # or commit ID.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::SourceReferenceType, SourceReferenceType,
    {Branch, "BRANCH", ""},
    {Tag, "TAG", ""},
    {Commit, "COMMIT", ""},
  )

  # Server-side encryption (SSE) settings for a store.
  class SseConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The encryption type.
    member type_ : (AWS::Omics::EncryptionType | ::String), "type", converter: AWS::Omics::Converters::EncryptionType, required: true

    # An encryption key ARN.
    member key_arn : ::String, "keyArn"

    define_shape_methods
  end

  class StartAnnotationImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A destination annotation store for the job.
    member destination_name : ::String, "destinationName", required: true

    # **Required.**
    # A service role for the job.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Items to import.
    member items : ::Array(AWS::Omics::AnnotationImportItemSource), "items", required: true

    # The name of the annotation store version.
    member version_name : ::String, "versionName"

    # Formatting options for the annotation file.
    member format_options : AWS::Omics::FormatOptions::Type, "formatOptions", converter: AWS::Omics::FormatOptions

    # The job's left normalization setting.
    member run_left_normalization : ::Bool, "runLeftNormalization"

    # The annotation schema generated by the parsed annotation data.
    member annotation_fields : ::Hash(::String, ::String), "annotationFields"

    define_shape_methods
  end

  class StartAnnotationImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  class StartReadSetActivationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The read set's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # To ensure that jobs don't run multiple times, specify a unique token
    # for each job.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The job's source files.
    member sources : ::Array(AWS::Omics::StartReadSetActivationJobSourceItem), "sources", required: true

    define_shape_methods
  end

  class StartReadSetActivationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The read set's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::ReadSetActivationJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetActivationJobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # A source for a read set activation job.
  class StartReadSetActivationJobSourceItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source's read set ID.
    member read_set_id : ::String, "readSetId", required: true

    define_shape_methods
  end

  class StartReadSetExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The read set's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # **Required.**
    # A location for exported files in Amazon S3.
    member destination : ::String, "destination", required: true

    # **Required.**
    # A service role for the job.
    member role_arn : ::String, "roleArn", required: true

    # To ensure that jobs don't run multiple times, specify a unique token
    # for each job.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The job's source files.
    member sources : ::Array(AWS::Omics::ExportReadSet), "sources", required: true

    define_shape_methods
  end

  class StartReadSetExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The read set's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The job's output location.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::ReadSetExportJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetExportJobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class StartReadSetImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The read set's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "sequenceStoreId"}

    # **Required.**
    # A service role for the job.
    member role_arn : ::String, "roleArn", required: true

    # To ensure that jobs don't run multiple times, specify a unique token
    # for each job.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The job's source files.
    member sources : ::Array(AWS::Omics::StartReadSetImportJobSourceItem), "sources", required: true

    define_shape_methods
  end

  class StartReadSetImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The read set's sequence store ID.
    member sequence_store_id : ::String, "sequenceStoreId", required: true

    # **Required.**
    # The job's service role ARN.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::ReadSetImportJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReadSetImportJobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # A source for a read set import job.
  class StartReadSetImportJobSourceItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source files' location in Amazon S3.
    member source_files : AWS::Omics::SourceFiles, "sourceFiles", required: true

    # **Required.**
    # The source's file type.
    member source_file_type : (AWS::Omics::FileType | ::String), "sourceFileType", converter: AWS::Omics::Converters::FileType, required: true

    # **Required.**
    # The source's subject ID.
    member subject_id : ::String, "subjectId", required: true

    # **Required.**
    # The source's sample ID.
    member sample_id : ::String, "sampleId", required: true

    # Where the source originated.
    member generated_from : ::String, "generatedFrom"

    # The source's reference ARN.
    member reference_arn : ::String, "referenceArn"

    # The source's name.
    member name : ::String, "name"

    # The source's description.
    member description : ::String, "description"

    # The source's tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class StartReferenceImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job's reference store ID.
    member reference_store_id : ::String, "referenceStoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "referenceStoreId"}

    # **Required.**
    # A service role for the job.
    member role_arn : ::String, "roleArn", required: true

    # To ensure that jobs don't run multiple times, specify a unique token
    # for each job.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The job's source files.
    member sources : ::Array(AWS::Omics::StartReferenceImportJobSourceItem), "sources", required: true

    define_shape_methods
  end

  class StartReferenceImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's reference store ID.
    member reference_store_id : ::String, "referenceStoreId", required: true

    # **Required.**
    # The job's service role ARN.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::ReferenceImportJobStatus | ::String), "status", converter: AWS::Omics::Converters::ReferenceImportJobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # A source for a reference import job.
  class StartReferenceImportJobSourceItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source file's location in Amazon S3.
    member source_file : ::String, "sourceFile", required: true

    # **Required.**
    # The source's name.
    member name : ::String, "name", required: true

    # The source's description.
    member description : ::String, "description"

    # The source's tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class StartRunBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional user-friendly name for the run batch.
    member batch_name : ::String, "batchName"

    # **Required.**
    # A client token used to deduplicate retry requests and prevent
    # duplicate batches from being created.
    member request_id : ::String, "requestId", required: true

    # Amazon Web Services tags to associate with the batch resource. These
    # tags are not inherited by individual runs. To tag individual runs, use
    # `defaultRunSetting.runTags`.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # Shared configuration applied to all runs in the batch. See
    # `DefaultRunSetting`.
    member default_run_setting : AWS::Omics::DefaultRunSetting, "defaultRunSetting", required: true

    # **Required.**
    # The individual run configurations. Specify exactly one of
    # `inlineSettings` or `s3UriSettings`. See `BatchRunSettings`.
    member batch_run_settings : AWS::Omics::BatchRunSettings::Type, "batchRunSettings", converter: AWS::Omics::BatchRunSettings, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartRunBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier portion of the run batch ARN.
    member id : ::String, "id"

    # The unique ARN of the run batch.
    member arn : ::String, "arn"

    # The initial status of the run batch. Returns `CREATING` while the
    # batch is being initialized.
    member status : (AWS::Omics::BatchStatus | ::String), "status", converter: AWS::Omics::Converters::BatchStatus

    # The universally unique identifier (UUID) for the run batch.
    member uuid : ::String, "uuid"

    # Amazon Web Services tags associated with the run batch.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class StartRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The run's workflow ID. The `workflowId` is not the UUID.
    member workflow_id : ::String, "workflowId"

    # The run's workflow type. The `workflowType` must be specified if you
    # are running a `READY2RUN` workflow. If you are running a `PRIVATE`
    # workflow (default), you do not need to include the workflow type.
    member workflow_type : (AWS::Omics::WorkflowType | ::String), "workflowType", converter: AWS::Omics::Converters::WorkflowType

    # The ID of a run to duplicate.
    member run_id : ::String, "runId"

    # **Required.**
    # A service role for the run. The `roleArn` requires access to Amazon
    # Web Services HealthOmics, S3, Cloudwatch logs, and EC2. An example
    # `roleArn` is
    # `arn:aws:iam::123456789012:role/omics-service-role-serviceRole-W8O1XMPL7QZ`.
    # In this example, the Amazon Web Services account ID is `123456789012`
    # and the role name is `omics-service-role-serviceRole-W8O1XMPL7QZ`.
    member role_arn : ::String, "roleArn", required: true

    # A name for the run. This is recommended to view and organize runs in
    # the Amazon Web Services HealthOmics console and CloudWatch logs.
    member name : ::String, "name"

    # Identifier of the cache associated with this run. If you don't specify
    # a cache ID, no task outputs are cached for this run.
    member cache_id : ::String, "cacheId"

    # The cache behavior for the run. You specify this value if you want to
    # override the default behavior for the cache. You had set the default
    # value when you created the cache. For more information, see [Run cache
    # behavior](https://docs.aws.amazon.com/omics/latest/dev/how-run-cache.html#run-cache-behavior)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member cache_behavior : (AWS::Omics::CacheBehavior | ::String), "cacheBehavior", converter: AWS::Omics::Converters::CacheBehavior

    # The run's group ID. Use a run group to cap the compute resources (and
    # number of concurrent runs) for the runs that you add to the run group.
    member run_group_id : ::String, "runGroupId"

    # Use the run priority (highest: 1) to establish the order of runs in a
    # run group when you start a run. If multiple runs share the same
    # priority, the run that was initiated first will have the higher
    # priority. Runs that do not belong to a run group can be assigned a
    # priority. The priorities of these runs are ranked among other runs
    # that are not in a run group. For more information, see [Run
    # priority](https://docs.aws.amazon.com/omics/latest/dev/creating-run-groups.html#run-priority)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member priority : ::Int32, "priority"

    # Parameters for the run. The run needs all required parameters and can
    # include optional parameters. The run cannot include any parameters
    # that are not defined in the parameter template. To retrieve parameters
    # from the run, use the GetRun API operation. To supply the parameters
    # in a file in S3 instead, use `parametersUri`. Specify either
    # `parameters` or `parametersUri`, not both.
    member parameters : ::AWS::Document, "parameters"

    # The `STATIC` storage capacity (in gibibytes, GiB) for this run. The
    # default run storage capacity is 1200 GiB. If your requested storage
    # capacity is unavailable, the system rounds up the value to the nearest
    # 1200 GiB multiple. If the requested storage capacity is still
    # unavailable, the system rounds up the value to the nearest 2400 GiB
    # multiple. This field is not required if the storage type is `DYNAMIC`
    # (the system ignores any value that you enter).
    member storage_capacity : ::Int32, "storageCapacity"

    # **Required.**
    # An output S3 URI for the run. The S3 bucket must be in the same region
    # as the workflow. The role ARN must have permission to write to this S3
    # bucket.
    member output_uri : ::String, "outputUri", required: true

    # A log level for the run.
    member log_level : (AWS::Omics::RunLogLevel | ::String), "logLevel", converter: AWS::Omics::Converters::RunLogLevel

    # Tags for the run. You can add up to 50 tags per run. For more
    # information, see [Adding a
    # tag](https://docs.aws.amazon.com/omics/latest/dev/add-a-tag.html) in
    # the *Amazon Web Services HealthOmics User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # An idempotency token used to dedupe retry requests so that duplicate
    # runs are not created.
    member request_id : ::String, "requestId", required: true

    # The retention mode for the run. The default value is `RETAIN`.
    #
    # Amazon Web Services HealthOmics stores a fixed number of runs that are
    # available to the console and API. In the default mode (`RETAIN`), you
    # need to remove runs manually when the number of run exceeds the
    # maximum. If you set the retention mode to `REMOVE`, Amazon Web
    # Services HealthOmics automatically removes runs (that have mode set to
    # `REMOVE`) when the number of run exceeds the maximum. All run logs are
    # available in CloudWatch logs, if you need information about a run that
    # is no longer available to the API.
    #
    # For more information about retention mode, see [Specifying run
    # retention
    # mode](https://docs.aws.amazon.com/omics/latest/dev/starting-a-run.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member retention_mode : (AWS::Omics::RunRetentionMode | ::String), "retentionMode", converter: AWS::Omics::Converters::RunRetentionMode

    # The storage type for the run. If you set the storage type to
    # `DYNAMIC`, Amazon Web Services HealthOmics dynamically scales the
    # storage up or down, based on file system utilization. By default, the
    # run uses `STATIC` storage type, which allocates a fixed amount of
    # storage. For more information about `DYNAMIC` and `STATIC` storage,
    # see [Run storage
    # types](https://docs.aws.amazon.com/omics/latest/dev/workflows-run-types.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member storage_type : (AWS::Omics::StorageType | ::String), "storageType", converter: AWS::Omics::Converters::StorageType

    # The 12-digit account ID of the workflow owner that is used for running
    # a shared workflow. The workflow owner ID can be retrieved using the
    # `GetShare` API operation. If you are the workflow owner, you do not
    # need to include this ID.
    member workflow_owner_id : ::String, "workflowOwnerId"

    # The name of the workflow version. Use workflow versions to track and
    # organize changes to the workflow. If your workflow has multiple
    # versions, the run uses the default version unless you specify a
    # version name. To learn more, see [Workflow
    # versioning](https://docs.aws.amazon.com/omics/latest/dev/workflow-versions.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member workflow_version_name : ::String, "workflowVersionName"

    # Optional configuration for run networking behavior. If not specified,
    # this will default to RESTRICTED.
    member networking_mode : (AWS::Omics::NetworkingMode | ::String), "networkingMode", converter: AWS::Omics::Converters::NetworkingMode

    # Optional configuration for enabling scratch ephemeral storage mounted
    # at /tmp. If not specified, this will default to SHARED. This
    # configuration is applicable only for CPU tasks. For tasks using GPUs,
    # scratch storage is always LOCAL.
    member scratch_storage_mode : (AWS::Omics::ScratchStorageMode | ::String), "scratchStorageMode", converter: AWS::Omics::Converters::ScratchStorageMode

    # Optional configuration name to use for the workflow run.
    member configuration_name : ::String, "configurationName"

    # Optional inline policy json for scoping down permissions via a session
    # policy on the IAM role provided in the roleArn parameter.
    member session_policy : ::String, "sessionPolicy"

    # Engine-specific settings for the workflow run. Use this field to
    # specify configuration options that are specific to the workflow engine
    # (for example, Nextflow profiles, Nextflow runtime configuration).
    member engine_settings : ::AWS::Document, "engineSettings"

    # You can control the path prefixes that the service adds beneath
    # `outputUri`. If you don't specify a value, the service uses
    # `SERVICE_DEFINED`, which adds a run-specific prefix.
    member output_uri_prefix_mode : (AWS::Omics::RunOutputUriPrefixMode | ::String), "outputUriPrefixMode", converter: AWS::Omics::Converters::RunOutputUriPrefixMode

    # Specifies whether the workflow run that this request starts can read
    # inputs from Amazon S3 buckets that use Requester Pays. Your account
    # pays the request and data transfer charges for those reads. The
    # default is `false`.
    member requester_pays_enabled : ::Bool, "requesterPaysEnabled"

    # The S3 URI of a JSON file that contains the run parameters. Use this
    # field instead of `parameters` when your parameters are too large for
    # the request. Specify either `parameters` or `parametersUri`, not both.
    #
    # Amazon Web Services HealthOmics validates the file after `StartRun`
    # returns. If the file isn't valid, Amazon Web Services HealthOmics
    # fails the run with the failure reason `INVALID_RUN_PARAMETERS`. For
    # more information about permissions, limits, and other requirements,
    # see [Amazon Web Services HealthOmics run
    # inputs](https://docs.aws.amazon.com/omics/latest/dev/workflows-run-inputs.html)
    # and [Amazon Web Services HealthOmics service
    # quotas](https://docs.aws.amazon.com/omics/latest/dev/fixed-quotas.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member parameters_uri : ::String, "parametersUri"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique resource identifier for the run.
    member arn : ::String, "arn"

    # The run's ID.
    member id : ::String, "id"

    # The run's status.
    member status : (AWS::Omics::RunStatus | ::String), "status", converter: AWS::Omics::Converters::RunStatus

    # The run's tags.
    member tags : ::Hash(::String, ::String), "tags"

    # The universally unique identifier for a run.
    member uuid : ::String, "uuid"

    # The destination for workflow outputs.
    member run_output_uri : ::String, "runOutputUri"

    # Configuration details for the workflow run.
    member configuration : AWS::Omics::ConfigurationDetails, "configuration"

    # Networking mode for the workflow run.
    member networking_mode : ::String, "networkingMode"

    define_shape_methods
  end

  class StartVariantImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination variant store for the job.
    member destination_name : ::String, "destinationName", required: true

    # **Required.**
    # A service role for the job.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Items to import.
    member items : ::Array(AWS::Omics::VariantImportItemSource), "items", required: true

    # The job's left normalization setting.
    member run_left_normalization : ::Bool, "runLeftNormalization"

    # The annotation schema generated by the parsed annotation data.
    member annotation_fields : ::Hash(::String, ::String), "annotationFields"

    define_shape_methods
  end

  class StartVariantImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::StorageType, StorageType,
    {Static, "STATIC", ""},
    {Dynamic, "DYNAMIC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::StoreFormat, StoreFormat,
    {Gff, "GFF", "GFF3 Format"},
    {Tsv, "TSV", "TSV Format"},
    {Vcf, "VCF", "VCF Format"},
  )

  # Settings for a store.
  module StoreOptions
    module Readers
      define_variant_readers(
        {as_tsv_store_options, Variants::TsvStoreOptions, AWS::Omics::TsvStoreOptions},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # File settings for a TSV store.
      class TsvStoreOptions
        getter value : AWS::Omics::TsvStoreOptions

        def initialize(@value : AWS::Omics::TsvStoreOptions)
        end

        include Readers
        override_variant_reader(as_tsv_store_options, AWS::Omics::TsvStoreOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Omics::TsvStoreOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TsvStoreOptions | Unknown

    define_variant_factories(
      {tsv_store_options, TsvStoreOptions, AWS::Omics::TsvStoreOptions},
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
                 when "tsvStoreOptions" then Variants::TsvStoreOptions.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StoreOptions",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StoreOptions",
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
              in Variants::TsvStoreOptions then "tsvStoreOptions"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Omics::StoreOptions::Unknown"))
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
        pull.read_array { arr << ::AWS::Omics::StoreOptions.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Omics::StoreOptions.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Omics::StoreOptions.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Omics::StoreOptions.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::StoreStatus, StoreStatus,
    {Creating, "CREATING", "The Store is being created"},
    {Updating, "UPDATING", "The Store is updating"},
    {Deleting, "DELETING", "The Store is deleting"},
    {Active, "ACTIVE", "The Store is active"},
    {Failed, "FAILED", "The Store creation failed"},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::StoreType, StoreType,
    {SequenceStore, "SEQUENCE_STORE", ""},
    {ReferenceStore, "REFERENCE_STORE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::SubmissionStatus, SubmissionStatus,
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {CancelSuccess, "CANCEL_SUCCESS", ""},
    {CancelFailed, "CANCEL_FAILED", ""},
    {DeleteSuccess, "DELETE_SUCCESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # A summary of the submissions in a batch.
  class SubmissionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of successful start submissions.
    member successful_start_submission_count : ::Int32, "successfulStartSubmissionCount"

    # The number of failed start submissions.
    member failed_start_submission_count : ::Int32, "failedStartSubmissionCount"

    # The number of pending start submissions.
    member pending_start_submission_count : ::Int32, "pendingStartSubmissionCount"

    # The number of successful cancel submissions.
    member successful_cancel_submission_count : ::Int32, "successfulCancelSubmissionCount"

    # The number of failed cancel submissions.
    member failed_cancel_submission_count : ::Int32, "failedCancelSubmissionCount"

    # The number of successful delete submissions.
    member successful_delete_submission_count : ::Int32, "successfulDeleteSubmissionCount"

    # The number of failed delete submissions.
    member failed_delete_submission_count : ::Int32, "failedDeleteSubmissionCount"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource's ARN.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Tags for the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A workflow run task.
  class TaskListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The task's ID.
    member task_id : ::String, "taskId"

    # The task's status.
    member status : (AWS::Omics::TaskStatus | ::String), "status", converter: AWS::Omics::Converters::TaskStatus

    # The task's name.
    member name : ::String, "name"

    # The task's CPU count.
    member cpus : ::Int32, "cpus"

    # Set to true if Amazon Web Services HealthOmics found a matching entry
    # in the run cache for this task.
    member cache_hit : ::Bool, "cacheHit"

    # The S3 URI of the cache location.
    member cache_s3_uri : ::String, "cacheS3Uri"

    # The task's memory use in gigabyes.
    member memory : ::Int32, "memory"

    # When the task was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # When the task started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # When the task stopped.
    member stop_time : ::Time, "stopTime", converter: AWS::JSON::DateTimeStringConverter

    # The number of Graphics Processing Units (GPU) specified for the task.
    member gpus : ::Int32, "gpus"

    # The instance type for a task.
    member instance_type : ::String, "instanceType"

    # The universally unique identifier (UUID) for the workflow task.
    member uuid : ::String, "uuid"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::TaskStatus, TaskStatus,
    {Pending, "PENDING", ""},
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Completed, "COMPLETED", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Formatting options for a TSV file.
  class TsvOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The file's read options.
    member read_options : AWS::Omics::ReadOptions, "readOptions"

    define_shape_methods
  end

  # File settings for a TSV store.
  class TsvStoreOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The store's annotation type.
    member annotation_type : (AWS::Omics::AnnotationType | ::String), "annotationType", converter: AWS::Omics::Converters::AnnotationType

    # The store's header key to column name mapping.
    member format_to_header : ::Hash((AWS::Omics::FormatToHeaderKey | ::String), ::String), "formatToHeader", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Omics::FormatToHeaderKey, AWS::JSON::IdentityConverter(::String))

    # The store's schema.
    member schema : ::Array(::Hash(::String, (AWS::Omics::SchemaValueType | ::String))), "schema", converter: ::JSON::ArrayConverter(::JSON::HashValueConverter(AWS::Omics::Converters::SchemaValueType))

    define_shape_methods
  end

  # The options for a TSV file.
  class TsvVersionOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The store version's annotation type.
    member annotation_type : (AWS::Omics::AnnotationType | ::String), "annotationType", converter: AWS::Omics::Converters::AnnotationType

    # The annotation store version's header key to column name mapping.
    member format_to_header : ::Hash((AWS::Omics::FormatToHeaderKey | ::String), ::String), "formatToHeader", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Omics::FormatToHeaderKey, AWS::JSON::IdentityConverter(::String))

    # The TSV schema for an annotation store version.
    member schema : ::Array(::Hash(::String, (AWS::Omics::SchemaValueType | ::String))), "schema", converter: ::JSON::ArrayConverter(::JSON::HashValueConverter(AWS::Omics::Converters::SchemaValueType))

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource's ARN.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Keys of tags to remove.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAnnotationStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the store.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # A description for the store.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateAnnotationStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The store's genome reference.
    member reference : AWS::Omics::ReferenceItem::Type, "reference", converter: AWS::Omics::ReferenceItem, required: true

    # **Required.**
    # The store's status.
    member status : (AWS::Omics::StoreStatus | ::String), "status", converter: AWS::Omics::Converters::StoreStatus, required: true

    # **Required.**
    # The store's name.
    member name : ::String, "name", required: true

    # **Required.**
    # The store's description.
    member description : ::String, "description", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the store was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Parsing options for the store.
    member store_options : AWS::Omics::StoreOptions::Type, "storeOptions", converter: AWS::Omics::StoreOptions

    # The annotation file format of the store.
    member store_format : (AWS::Omics::StoreFormat | ::String), "storeFormat", converter: AWS::Omics::Converters::StoreFormat

    define_shape_methods
  end

  class UpdateAnnotationStoreVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an annotation store.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The name of an annotation store version.
    member version_name : ::String, "versionName", ignore_serialize: true, required: true, http: {location: :label, wire: "versionName"}

    # The description of an annotation store.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateAnnotationStoreVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The annotation store ID.
    member store_id : ::String, "storeId", required: true

    # **Required.**
    # The annotation store version ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of an annotation store version.
    member status : (AWS::Omics::VersionStatus | ::String), "status", converter: AWS::Omics::Converters::VersionStatus, required: true

    # **Required.**
    # The name of an annotation store.
    member name : ::String, "name", required: true

    # **Required.**
    # The name of an annotation store version.
    member version_name : ::String, "versionName", required: true

    # **Required.**
    # The description of an annotation store version.
    member description : ::String, "description", required: true

    # **Required.**
    # The time stamp for when an annotation store version was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time stamp for when an annotation store version was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class UpdateRunCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Update the default run cache behavior.
    member cache_behavior : (AWS::Omics::CacheBehavior | ::String), "cacheBehavior", converter: AWS::Omics::Converters::CacheBehavior

    # Update the run cache description.
    member description : ::String, "description"

    # **Required.**
    # The identifier of the run cache you want to update.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # Update the name of the run cache.
    member name : ::String, "name"

    define_shape_methods
  end

  class UpdateRunGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The group's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # A name for the group.
    member name : ::String, "name"

    # The maximum number of CPUs to use.
    member max_cpus : ::Int32, "maxCpus"

    # The maximum number of concurrent runs for the group.
    member max_runs : ::Int32, "maxRuns"

    # A maximum run time for the group in minutes.
    member max_duration : ::Int32, "maxDuration"

    # The maximum GPUs that can be used by a run group.
    member max_gpus : ::Int32, "maxGpus"

    define_shape_methods
  end

  class UpdateSequenceStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the sequence store.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # A name for the sequence store.
    member name : ::String, "name"

    # A description for the sequence store.
    member description : ::String, "description"

    # To ensure that requests don't run multiple times, specify a unique
    # token for each request.
    member client_token : ::String, "clientToken"

    # The S3 URI of a bucket and folder to store Read Sets that fail to
    # upload.
    member fallback_location : ::String, "fallbackLocation"

    # The tags keys to propagate to the S3 objects associated with read sets
    # in the sequence store.
    member propagated_set_level_tags : ::Array(::String), "propagatedSetLevelTags"

    # S3 access configuration parameters.
    member s3_access_config : AWS::Omics::S3AccessConfig, "s3AccessConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSequenceStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the sequence store.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the sequence store.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the sequence store.
    member name : ::String, "name"

    # Description of the sequence store.
    member description : ::String, "description"

    member sse_config : AWS::Omics::SseConfig, "sseConfig"

    # The last-updated time of the Sequence Store.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    # The tags keys to propagate to the S3 objects associated with read sets
    # in the sequence store.
    member propagated_set_level_tags : ::Array(::String), "propagatedSetLevelTags"

    # The status of the sequence store.
    member status : (AWS::Omics::SequenceStoreStatus | ::String), "status", converter: AWS::Omics::Converters::SequenceStoreStatus

    # The status message of the sequence store.
    member status_message : ::String, "statusMessage"

    # The S3 URI of a bucket and folder to store Read Sets that fail to
    # upload.
    member fallback_location : ::String, "fallbackLocation"

    member s3_access : AWS::Omics::SequenceStoreS3Access, "s3Access"

    # The ETag algorithm family to use on ingested read sets.
    member e_tag_algorithm_family : (AWS::Omics::ETagAlgorithmFamily | ::String), "eTagAlgorithmFamily", converter: AWS::Omics::Converters::ETagAlgorithmFamily

    define_shape_methods
  end

  class UpdateVariantStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the store.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # A description for the store.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateVariantStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The store's genome reference.
    member reference : AWS::Omics::ReferenceItem::Type, "reference", converter: AWS::Omics::ReferenceItem, required: true

    # **Required.**
    # The store's status.
    member status : (AWS::Omics::StoreStatus | ::String), "status", converter: AWS::Omics::Converters::StoreStatus, required: true

    # **Required.**
    # The store's name.
    member name : ::String, "name", required: true

    # **Required.**
    # The store's description.
    member description : ::String, "description", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the store was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class UpdateWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workflow's ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # A name for the workflow.
    member name : ::String, "name"

    # A description for the workflow.
    member description : ::String, "description"

    # The default storage type for runs that use this workflow. STATIC
    # storage allocates a fixed amount of storage. DYNAMIC storage
    # dynamically scales the storage up or down, based on file system
    # utilization. For more information about static and dynamic storage,
    # see [Running
    # workflows](https://docs.aws.amazon.com/omics/latest/dev/Using-workflows.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    member storage_type : (AWS::Omics::StorageType | ::String), "storageType", converter: AWS::Omics::Converters::StorageType

    # The default static storage capacity (in gibibytes) for runs that use
    # this workflow or workflow version.
    member storage_capacity : ::Int32, "storageCapacity"

    # The markdown content for the workflow's README file. This provides
    # documentation and usage information for users of the workflow.
    member readme_markdown : ::String, "readmeMarkdown"

    define_shape_methods
  end

  class UpdateWorkflowVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workflow's ID. The `workflowId` is not the UUID.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowId"}

    # **Required.**
    # The name of the workflow version.
    member version_name : ::String, "versionName", ignore_serialize: true, required: true, http: {location: :label, wire: "versionName"}

    # Description of the workflow version.
    member description : ::String, "description"

    # The default storage type for runs that use this workflow version. The
    # `storageType` can be overridden at run time. `DYNAMIC` storage
    # dynamically scales the storage up or down, based on file system
    # utilization. STATIC storage allocates a fixed amount of storage. For
    # more information about dynamic and static storage types, see [Run
    # storage
    # types](https://docs.aws.amazon.com/omics/latest/dev/workflows-run-types.html)
    # in the *in the Amazon Web Services HealthOmics User Guide* .
    member storage_type : (AWS::Omics::StorageType | ::String), "storageType", converter: AWS::Omics::Converters::StorageType

    # The default static storage capacity (in gibibytes) for runs that use
    # this workflow version. The `storageCapacity` can be overwritten at run
    # time. The storage capacity is not required for runs with a `DYNAMIC`
    # storage type.
    member storage_capacity : ::Int32, "storageCapacity"

    # The markdown content for the workflow version's README file. This
    # provides documentation and usage information for users of this
    # specific workflow version.
    member readme_markdown : ::String, "readmeMarkdown"

    define_shape_methods
  end

  class UploadReadSetPartRequest
    include ::JSON::Serializable

    # **Required.**
    # The Sequence Store ID used for the multipart upload.
    @[::JSON::Field(key: "sequenceStoreId", ignore_serialize: true)]
    @sequence_store_id : ::String? = nil
    define_field_accessors(sequence_store_id, ::String)

    # **Required.**
    # The ID for the initiated multipart upload.
    @[::JSON::Field(key: "uploadId", ignore_serialize: true)]
    @upload_id : ::String? = nil
    define_field_accessors(upload_id, ::String)

    # **Required.**
    # The source file for an upload part.
    @[::JSON::Field(key: "partSource", ignore_serialize: true, converter: AWS::Omics::Converters::ReadSetPartSource)]
    @part_source : (AWS::Omics::ReadSetPartSource | ::String)? = nil
    define_field_accessors(part_source, (AWS::Omics::ReadSetPartSource | ::String))

    # **Required.**
    # The number of the part being uploaded.
    @[::JSON::Field(key: "partNumber", ignore_serialize: true)]
    @part_number : ::Int32? = nil
    define_field_accessors(part_number, ::Int32)

    # **Required.**
    # The read set data to upload for a part.
    @[::JSON::Field(key: "payload", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @payload : ::IO? = nil
    define_field_accessors(payload, ::IO)

    def initialize(
      @sequence_store_id : ::String? = nil,
      @upload_id : ::String? = nil,
      @part_source : (AWS::Omics::ReadSetPartSource | ::String)? = nil,
      @part_number : ::Int32? = nil,
      @payload : ::IO? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __part_source = @part_source
      params.add("partSource", AWS::Core::HttpField.to_query(__part_source)) unless __part_source.nil?
      __part_number = @part_number
      params.add("partNumber", AWS::Core::HttpField.to_query(__part_number)) unless __part_number.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("UploadReadSetPartRequest", "sequence_store_id") if @sequence_store_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("UploadReadSetPartRequest", "upload_id") if @upload_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("UploadReadSetPartRequest", "part_source") if @part_source.nil?
      raise ::AWS::MissingRequiredFieldError.new("UploadReadSetPartRequest", "part_number") if @part_number.nil?
      raise ::AWS::MissingRequiredFieldError.new("UploadReadSetPartRequest", "payload") if @payload.nil?
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.payload = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.payload = __body_io
      result
    end
  end

  class UploadReadSetPartResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An identifier used to confirm that parts are being added to the
    # intended upload.
    member checksum : ::String, "checksum", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Details about an imported variant item.
  class VariantImportItemDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source file's location in Amazon S3.
    member source : ::String, "source", required: true

    # **Required.**
    # The item's job status.
    member job_status : (AWS::Omics::JobStatus | ::String), "jobStatus", converter: AWS::Omics::Converters::JobStatus, required: true

    # A message that provides additional context about a job
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  # A imported variant item's source.
  class VariantImportItemSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source file's location in Amazon S3.
    member source : ::String, "source", required: true

    define_shape_methods
  end

  # A variant import job.
  class VariantImportJobItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The job's destination variant store.
    member destination_name : ::String, "destinationName", required: true

    # **Required.**
    # The job's service role ARN.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The job's status.
    member status : (AWS::Omics::JobStatus | ::String), "status", converter: AWS::Omics::Converters::JobStatus, required: true

    # **Required.**
    # When the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the job was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # When the job completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    # The job's left normalization setting.
    member run_left_normalization : ::Bool, "runLeftNormalization", default: false

    # The annotation schema generated by the parsed annotation data.
    member annotation_fields : ::Hash(::String, ::String), "annotationFields"

    define_shape_methods
  end

  # A variant store.
  class VariantStoreItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The store's ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The store's genome reference.
    member reference : AWS::Omics::ReferenceItem::Type, "reference", converter: AWS::Omics::ReferenceItem, required: true

    # **Required.**
    # The store's status.
    member status : (AWS::Omics::StoreStatus | ::String), "status", converter: AWS::Omics::Converters::StoreStatus, required: true

    # **Required.**
    # The store's ARN.
    member store_arn : ::String, "storeArn", required: true

    # **Required.**
    # The store's name.
    member name : ::String, "name", required: true

    # **Required.**
    # The store's description.
    member description : ::String, "description", required: true

    # **Required.**
    # The store's server-side encryption (SSE) settings.
    member sse_config : AWS::Omics::SseConfig, "sseConfig", required: true

    # **Required.**
    # When the store was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the store was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The store's status message.
    member status_message : ::String, "statusMessage", required: true

    # **Required.**
    # The store's size in bytes.
    member store_size_bytes : ::Int64, "storeSizeBytes", required: true

    define_shape_methods
  end

  # Formatting options for a VCF file.
  class VcfOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The file's ignore qual field setting.
    member ignore_qual_field : ::Bool, "ignoreQualField"

    # The file's ignore filter field setting.
    member ignore_filter_field : ::Bool, "ignoreFilterField"

    define_shape_methods
  end

  # The error preventing deletion of the annotation store version.
  class VersionDeleteError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name given to an annotation store version.
    member version_name : ::String, "versionName", required: true

    # **Required.**
    # The message explaining the error in annotation store deletion.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The options for an annotation store version.
  module VersionOptions
    module Readers
      define_variant_readers(
        {as_tsv_version_options, Variants::TsvVersionOptions, AWS::Omics::TsvVersionOptions},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # File settings for a version of a TSV store.
      class TsvVersionOptions
        getter value : AWS::Omics::TsvVersionOptions

        def initialize(@value : AWS::Omics::TsvVersionOptions)
        end

        include Readers
        override_variant_reader(as_tsv_version_options, AWS::Omics::TsvVersionOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Omics::TsvVersionOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TsvVersionOptions | Unknown

    define_variant_factories(
      {tsv_version_options, TsvVersionOptions, AWS::Omics::TsvVersionOptions},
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
                 when "tsvVersionOptions" then Variants::TsvVersionOptions.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VersionOptions",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VersionOptions",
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
              in Variants::TsvVersionOptions then "tsvVersionOptions"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Omics::VersionOptions::Unknown"))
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
        pull.read_array { arr << ::AWS::Omics::VersionOptions.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Omics::VersionOptions.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Omics::VersionOptions.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Omics::VersionOptions.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::VersionStatus, VersionStatus,
    {Creating, "CREATING", "The Version is being created"},
    {Updating, "UPDATING", "The Version is updating"},
    {Deleting, "DELETING", "The Version is deleting"},
    {Active, "ACTIVE", "The Version is active"},
    {Failed, "FAILED", "The Version creation failed"},
  )

  # VPC configuration for workflow runs.
  class VpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of security group IDs. Maximum of 5 security groups allowed.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # List of subnet IDs. Maximum of 16 subnets allowed.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The Amazon Web Services account ID of the cross-account VPC owner for
    # RAM-shared VPC configurations.
    member vpc_owner_account_id : ::String, "vpcOwnerAccountId"

    define_shape_methods
  end

  # VPC configuration for workflow runs with computed VPC ID.
  class VpcConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of security group IDs.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # List of subnet IDs.
    member subnet_ids : ::Array(::String), "subnetIds"

    # VPC ID computed from the provided subnet IDs.
    member vpc_id : ::String, "vpcId"

    # The Amazon Web Services account ID of the cross-account VPC owner for
    # RAM-shared VPC configurations.
    member vpc_owner_account_id : ::String, "vpcOwnerAccountId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::WorkflowEngine, WorkflowEngine,
    {Wdl, "WDL", ""},
    {Nextflow, "NEXTFLOW", ""},
    {Cwl, "CWL", ""},
    {WdlLenient, "WDL_LENIENT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::WorkflowExport, WorkflowExport,
    {Definition, "DEFINITION", ""},
    {Readme, "README", ""},
  )

  # A workflow.
  class WorkflowListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The workflow's ARN.
    member arn : ::String, "arn"

    # The workflow's ID.
    member id : ::String, "id"

    # The workflow's name.
    member name : ::String, "name"

    # The workflow's status.
    member status : (AWS::Omics::WorkflowStatus | ::String), "status", converter: AWS::Omics::Converters::WorkflowStatus

    # The workflow's type.
    member type_ : (AWS::Omics::WorkflowType | ::String), "type", converter: AWS::Omics::Converters::WorkflowType

    # The workflow's digest.
    member digest : ::String, "digest"

    # When the workflow was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # Any metadata available for workflow. The information listed may vary
    # depending on the workflow, and there may also be no metadata to
    # return.
    member metadata : ::Hash(::String, ::String), "metadata"

    define_shape_methods
  end

  # A workflow parameter.
  class WorkflowParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The parameter's description.
    member description : ::String, "description"

    # Whether the parameter is optional.
    member optional : ::Bool, "optional"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Omics::WorkflowStatus, WorkflowStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Omics::WorkflowType, WorkflowType,
    {Private, "PRIVATE", ""},
    {Ready2Run, "READY2RUN", ""},
  )

  # A list of workflow version items.
  class WorkflowVersionListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the workflow version.
    member arn : ::String, "arn"

    # The workflow's ID.
    member workflow_id : ::String, "workflowId"

    # The name of the workflow version.
    member version_name : ::String, "versionName"

    # The description of the workflow version.
    member description : ::String, "description"

    # The status of the workflow version.
    member status : (AWS::Omics::WorkflowStatus | ::String), "status", converter: AWS::Omics::Converters::WorkflowStatus

    # The type of the workflow version.
    member type_ : (AWS::Omics::WorkflowType | ::String), "type", converter: AWS::Omics::Converters::WorkflowType

    # The digist of the workflow version.
    member digest : ::String, "digest"

    # The creation time of the workflow version.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # Metadata for the workflow version.
    member metadata : ::Hash(::String, ::String), "metadata"

    define_shape_methods
  end
end
