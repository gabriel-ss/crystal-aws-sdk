require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::S3Vectors
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Access denied.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The backfill status of a text search analyzer.
  ::AWS::Core.define_aws_enum(::AWS::S3Vectors::AnalyzerStatus, AnalyzerStatus,
    {Active, "ACTIVE", "The analyzer is built and serving queries."},
    {Building, "BUILDING", "The analyzer is being backfilled and isn't yet serving queries."},
  )

  # The raw BM25 relevance score for a single searchable metadata key.
  class Bm25Score
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The searchable metadata key that the score applies to.
    member metadata_key : ::String, "metadataKey", required: true

    # **Required.**
    # The BM25 relevance score.
    member score : ::Float32, "score", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because a vector bucket name or a vector index name
  # already exists. Vector bucket names must be unique within your Amazon
  # Web Services account for each Amazon Web Services Region. Vector index
  # names must be unique within your vector bucket. Choose a different
  # vector bucket name or vector index name, and try again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket to create the vector index in.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The Amazon Resource Name (ARN) of the vector bucket to create the
    # vector index in.
    member vector_bucket_arn : ::String, "vectorBucketArn"

    # **Required.**
    # The name of the vector index to create.
    member index_name : ::String, "indexName", required: true

    # **Required.**
    # The data type of the vectors to be inserted into the vector index.
    member data_type : (AWS::S3Vectors::DataType | ::String), "dataType", converter: AWS::S3Vectors::Converters::DataType, required: true

    # **Required.**
    # The dimensions of the vectors to be inserted into the vector index.
    member dimension : ::Int32, "dimension", required: true

    # **Required.**
    # The distance metric to be used for similarity search.
    member distance_metric : (AWS::S3Vectors::DistanceMetric | ::String), "distanceMetric", converter: AWS::S3Vectors::Converters::DistanceMetric, required: true

    # The metadata configuration for the vector index.
    member metadata_configuration : AWS::S3Vectors::MetadataConfiguration, "metadataConfiguration"

    # The encryption configuration for a vector index. By default, if you
    # don't specify, all new vectors in the vector index will use the
    # encryption configuration of the vector bucket.
    member encryption_configuration : AWS::S3Vectors::EncryptionConfiguration, "encryptionConfiguration"

    # An array of user-defined tags that you would like to apply to the
    # vector index that you are creating. A tag is a key-value pair that you
    # apply to your resources. Tags can help you organize, track costs, and
    # control access to resources. For more information, see [Tagging for
    # cost allocation or attribute-based access control
    # (ABAC)](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html).
    #
    # **Note:**
    #
    # You must have the `s3vectors:TagResource` permission in addition to
    # `s3vectors:CreateIndex` permission to create a vector index with tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the newly created vector index.
    member index_arn : ::String, "indexArn", required: true

    define_shape_methods
  end

  class CreateVectorBucketRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the vector bucket to create.
    member vector_bucket_name : ::String, "vectorBucketName", required: true

    # The encryption configuration for the vector bucket. By default, if you
    # don't specify, all new vectors in Amazon S3 vector buckets use
    # server-side encryption with Amazon S3 managed keys (SSE-S3),
    # specifically `AES256`.
    member encryption_configuration : AWS::S3Vectors::EncryptionConfiguration, "encryptionConfiguration"

    # An array of user-defined tags that you would like to apply to the
    # vector bucket that you are creating. A tag is a key-value pair that
    # you apply to your resources. Tags can help you organize and control
    # access to resources. For more information, see [Tagging for cost
    # allocation or attribute-based access control
    # (ABAC)](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html).
    #
    # **Note:**
    #
    # You must have the `s3vectors:TagResource` permission in addition to
    # `s3vectors:CreateVectorBucket` permission to create a vector bucket
    # with tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateVectorBucketResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the newly created vector bucket.
    member vector_bucket_arn : ::String, "vectorBucketArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Vectors::DataType, DataType,
    {Float32, "float32", ""},
  )

  class DeleteIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket that contains the vector index.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The name of the vector index to delete.
    member index_name : ::String, "indexName"

    # The ARN of the vector index to delete.
    member index_arn : ::String, "indexArn"

    define_shape_methods
  end

  class DeleteIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteVectorBucketRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket to delete.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The ARN of the vector bucket to delete.
    member vector_bucket_arn : ::String, "vectorBucketArn"

    define_shape_methods
  end

  class DeleteVectorBucketResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteVectorBucketPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket to delete the policy from.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The ARN of the vector bucket to delete the policy from.
    member vector_bucket_arn : ::String, "vectorBucketArn"

    define_shape_methods
  end

  class DeleteVectorBucketPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteVectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket that contains the vector index.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The name of the vector index that contains a vector you want to
    # delete.
    member index_name : ::String, "indexName"

    # The ARN of the vector index that contains a vector you want to delete.
    member index_arn : ::String, "indexArn"

    # **Required.**
    # The keys of the vectors to delete.
    member keys : ::Array(::String), "keys", required: true

    define_shape_methods
  end

  class DeleteVectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Vectors::DistanceMetric, DistanceMetric,
    {Euclidean, "euclidean", ""},
    {Cosine, "cosine", ""},
  )

  # The encryption configuration for a vector bucket or index. By default,
  # if you don't specify, all new vectors in Amazon S3 vector buckets use
  # server-side encryption with Amazon S3 managed keys (SSE-S3),
  # specifically `AES256`. You can optionally override bucket level
  # encryption settings, and set a specific encryption configuration for a
  # vector index at the time of index creation.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The server-side encryption type to use for the encryption
    # configuration of the vector bucket. By default, if you don't specify,
    # all new vectors in Amazon S3 vector buckets use server-side encryption
    # with Amazon S3 managed keys (SSE-S3), specifically `AES256`.
    member sse_type : (AWS::S3Vectors::SseType | ::String), "sseType", default: AWS::S3Vectors::SseType::Aes256, converter: AWS::S3Vectors::Converters::SseType

    # Amazon Web Services Key Management Service (KMS) customer managed key
    # ID to use for the encryption configuration. This parameter is allowed
    # if and only if `sseType` is set to `aws:kms`.
    #
    # To specify the KMS key, you must use the format of the KMS key Amazon
    # Resource Name (ARN).
    #
    # For example, specify Key ARN in the following format:
    # `arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class GetIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket that contains the vector index.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The name of the vector index.
    member index_name : ::String, "indexName"

    # The ARN of the vector index.
    member index_arn : ::String, "indexArn"

    define_shape_methods
  end

  class GetIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The attributes of the vector index.
    member index : AWS::S3Vectors::Index, "index", required: true

    define_shape_methods
  end

  # The attributes of a vector returned by the `GetVectors` operation.
  class GetOutputVector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vector.
    member key : ::String, "key", required: true

    # The vector data of the vector.
    member data : AWS::S3Vectors::VectorData::Type, "data", converter: AWS::S3Vectors::VectorData

    # Metadata about the vector.
    member metadata : ::AWS::Document, "metadata"

    define_shape_methods
  end

  class GetVectorBucketRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket to retrieve information about.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The ARN of the vector bucket to retrieve information about.
    member vector_bucket_arn : ::String, "vectorBucketArn"

    define_shape_methods
  end

  class GetVectorBucketLoggingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket. Specify either `vectorBucketName` or
    # `vectorBucketArn`.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The Amazon Resource Name (ARN) of the vector bucket. Specify either
    # `vectorBucketName` or `vectorBucketArn`.
    member vector_bucket_arn : ::String, "vectorBucketArn"

    define_shape_methods
  end

  class GetVectorBucketLoggingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The logging status of the vector bucket. If logging is disabled,
    # `loggingEnabled` is absent.
    member vector_bucket_logging_status : AWS::S3Vectors::VectorBucketLoggingStatus, "vectorBucketLoggingStatus", required: true

    define_shape_methods
  end

  class GetVectorBucketResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The attributes of the vector bucket.
    member vector_bucket : AWS::S3Vectors::VectorBucket, "vectorBucket", required: true

    define_shape_methods
  end

  class GetVectorBucketPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The ARN of the vector bucket.
    member vector_bucket_arn : ::String, "vectorBucketArn"

    define_shape_methods
  end

  class GetVectorBucketPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `JSON` that defines the policy.
    member policy : ::String, "policy"

    define_shape_methods
  end

  class GetVectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket that contains the vector index.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The name of the vector index.
    member index_name : ::String, "indexName"

    # The ARN of the vector index.
    member index_arn : ::String, "indexArn"

    # **Required.**
    # The names of the vectors you want to return attributes for.
    member keys : ::Array(::String), "keys", required: true

    # Indicates whether to include the vector data in the response. The
    # default value is `false`.
    member return_data : ::Bool, "returnData"

    # Indicates whether to include metadata in the response. The default
    # value is `false`.
    member return_metadata : ::Bool, "returnMetadata"

    define_shape_methods
  end

  class GetVectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The attributes of the vectors.
    member vectors : ::Array(AWS::S3Vectors::GetOutputVector), "vectors", required: true

    define_shape_methods
  end

  # The attributes of a vector index.
  class Index
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vector bucket that contains the vector index.
    member vector_bucket_name : ::String, "vectorBucketName", required: true

    # **Required.**
    # The name of the vector index.
    member index_name : ::String, "indexName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the vector index.
    member index_arn : ::String, "indexArn", required: true

    # **Required.**
    # Date and time when the vector index was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The data type of the vectors inserted into the vector index.
    member data_type : (AWS::S3Vectors::DataType | ::String), "dataType", converter: AWS::S3Vectors::Converters::DataType, required: true

    # **Required.**
    # The number of values in the vectors that are inserted into the vector
    # index.
    member dimension : ::Int32, "dimension", required: true

    # **Required.**
    # The distance metric to be used for similarity search.
    member distance_metric : (AWS::S3Vectors::DistanceMetric | ::String), "distanceMetric", converter: AWS::S3Vectors::Converters::DistanceMetric, required: true

    # The metadata configuration for the vector index.
    member metadata_configuration : AWS::S3Vectors::MetadataConfiguration, "metadataConfiguration"

    # The encryption configuration for a vector index. By default, if you
    # don't specify, all new vectors in the vector index will use the
    # encryption configuration of the vector bucket.
    member encryption_configuration : AWS::S3Vectors::EncryptionConfiguration, "encryptionConfiguration"

    # The mode that determines how the vector index processes queries.
    #
    # Valid values:
    #
    # - `CLASSIC` - Applies metadata filters during the vector search.
    # - `ENHANCED` - Applies metadata filters before the vector search.
    member index_mode : (AWS::S3Vectors::IndexMode | ::String), "indexMode", converter: AWS::S3Vectors::Converters::IndexMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Vectors::IndexMode, IndexMode,
    {Classic, "CLASSIC", ""},
    {Enhanced, "ENHANCED", ""},
  )

  # Summary information about a vector index.
  class IndexSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vector bucket that contains the vector index.
    member vector_bucket_name : ::String, "vectorBucketName", required: true

    # **Required.**
    # The name of the vector index.
    member index_name : ::String, "indexName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the vector index.
    member index_arn : ::String, "indexArn", required: true

    # **Required.**
    # Date and time when the vector index was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed due to an internal server error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct KmsDisabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified Amazon Web Services KMS key isn't enabled.
  class KmsDisabledException < ServiceError
    json_error KmsDisabledExceptionPayload, message: message, message_key: "message"
  end

  struct KmsInvalidKeyUsageExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was rejected for one of the following reasons:
  #
  # - The `KeyUsage` value of the KMS key is incompatible with the API
  #   operation.
  # - The encryption algorithm or signing algorithm specified for the
  #   operation is incompatible with the type of key material in the KMS key
  #   (`KeySpec`).
  #
  # For more information, see
  # [InvalidKeyUsageException](https://docs.aws.amazon.com/kms/latest/APIReference/API_Encrypt.html#API_Encrypt_Errors)
  # in the *Amazon Web Services Key Management Service API Reference*.
  class KmsInvalidKeyUsageException < ServiceError
    json_error KmsInvalidKeyUsageExceptionPayload, message: message, message_key: "message"
  end

  struct KmsInvalidStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The key state of the KMS key isn't compatible with the operation.
  #
  # For more information, see
  # [KMSInvalidStateException](https://docs.aws.amazon.com/kms/latest/APIReference/API_Encrypt.html#API_Encrypt_Errors)
  # in the *Amazon Web Services Key Management Service API Reference*.
  class KmsInvalidStateException < ServiceError
    json_error KmsInvalidStateExceptionPayload, message: message, message_key: "message"
  end

  struct KmsNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The KMS key can't be found.
  class KmsNotFoundException < ServiceError
    json_error KmsNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The analysis language for a text search analyzer. Valid values are `en`
  # (English), `fr` (French), `es` (Spanish), `pt` (Portuguese), `it`
  # (Italian), `de` (German), `nl` (Dutch), `zh` (Chinese), `ja` (Japanese),
  # and `ko` (Korean).
  ::AWS::Core.define_aws_enum(::AWS::S3Vectors::LanguageCode, LanguageCode,
    {En, "en", ""},
    {Fr, "fr", ""},
    {Es, "es", ""},
    {Pt, "pt", ""},
    {It, "it", ""},
    {De, "de", ""},
    {Nl, "nl", ""},
    {Zh, "zh", ""},
    {Ja, "ja", ""},
    {Ko, "ko", ""},
  )

  class ListIndexesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket that contains the vector indexes.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The ARN of the vector bucket that contains the vector indexes.
    member vector_bucket_arn : ::String, "vectorBucketArn"

    # The maximum number of items to be returned in the response.
    member max_results : ::Int32, "maxResults"

    # The previous pagination token.
    member next_token : ::String, "nextToken"

    # Limits the response to vector indexes that begin with the specified
    # prefix.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  class ListIndexesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The attributes of the vector indexes
    member indexes : ::Array(AWS::S3Vectors::IndexSummary), "indexes", required: true

    # The next pagination token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The attributes of a vector returned by the `ListVectors` operation.
  class ListOutputVector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vector.
    member key : ::String, "key", required: true

    # The vector data of the vector.
    member data : AWS::S3Vectors::VectorData::Type, "data", converter: AWS::S3Vectors::VectorData

    # Metadata about the vector.
    member metadata : ::AWS::Document, "metadata"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 Vectors resource that
    # you want to list tags for. The tagged resource can be a vector bucket
    # or a vector index.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user-defined tags that are applied to the S3 Vectors resource. For
    # more information, see [Tagging for cost allocation or attribute-based
    # access control
    # (ABAC)](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html).
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class ListVectorBucketsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of vector buckets to be returned in the response.
    member max_results : ::Int32, "maxResults"

    # The previous pagination token.
    member next_token : ::String, "nextToken"

    # Limits the response to vector buckets that begin with the specified
    # prefix.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  class ListVectorBucketsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of vector buckets owned by the requester.
    member vector_buckets : ::Array(AWS::S3Vectors::VectorBucketSummary), "vectorBuckets", required: true

    # The element is included in the response when there are more buckets to
    # be listed with pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListVectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The name of the vector index.
    member index_name : ::String, "indexName"

    # The Amazon resource Name (ARN) of the vector index.
    member index_arn : ::String, "indexArn"

    # The maximum number of vectors to return on a page.
    #
    # If you don't specify `maxResults`, the `ListVectors` operation uses a
    # default value of 500.
    #
    # If the processed dataset size exceeds 60 MB before reaching the
    # `maxResults` value, the operation stops and returns the vectors that
    # are retrieved up to that point, along with a `nextToken` that you can
    # use in a subsequent request to retrieve the next set of results.
    member max_results : ::Int32, "maxResults"

    # Pagination token from a previous request. The value of this field is
    # empty for an initial request.
    member next_token : ::String, "nextToken"

    # For a parallel `ListVectors` request, `segmentCount` represents the
    # total number of vector segments into which the `ListVectors` operation
    # will be divided. The value of `segmentCount` corresponds to the number
    # of application workers that will perform the parallel `ListVectors`
    # operation. For example, if you want to use four application threads to
    # list vectors in a vector index, specify a `segmentCount` value of 4.
    #
    # If you specify a `segmentCount` value of 1, the `ListVectors`
    # operation will be sequential rather than parallel.
    #
    # If you specify `segmentCount`, you must also specify `segmentIndex`.
    member segment_count : ::Int32, "segmentCount"

    # For a parallel `ListVectors` request, `segmentIndex` is the index of
    # the segment from which to list vectors in the current request. It
    # identifies an individual segment to be listed by an application
    # worker.
    #
    # Segment IDs are zero-based, so the first segment is always 0. For
    # example, if you want to use four application threads to list vectors
    # in a vector index, then the first thread specifies a `segmentIndex`
    # value of 0, the second thread specifies 1, and so on.
    #
    # The value of `segmentIndex` must be less than the value provided for
    # `segmentCount`.
    #
    # If you provide `segmentIndex`, you must also provide `segmentCount`.
    member segment_index : ::Int32, "segmentIndex"

    # If true, the vector data of each vector will be included in the
    # response. The default value is `false`.
    member return_data : ::Bool, "returnData"

    # If true, the metadata associated with each vector will be included in
    # the response. The default value is `false`.
    member return_metadata : ::Bool, "returnMetadata"

    define_shape_methods
  end

  class ListVectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Vectors in the current segment.
    member vectors : ::Array(AWS::S3Vectors::ListOutputVector), "vectors", required: true

    # Pagination token to be used in the subsequent request. The field is
    # empty if no further pagination is required.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Describes where logs are stored and the prefix that Amazon S3 assigns to
  # all log object keys for a vector bucket.
  class LoggingEnabled
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the general purpose bucket that logs are delivered to. The
    # bucket must be in the same Amazon Web Services Region and owned by the
    # same Amazon Web Services account as the vector bucket. The bucket
    # can't use SSE-KMS or DSSE-KMS default encryption and can't have S3
    # Object Lock enabled.
    #
    # The bucket also can't have Requester Pays enabled. S3 Vectors doesn't
    # check for Requester Pays when you enable or update logging. If the
    # target bucket has Requester Pays enabled, log records can't be
    # delivered and are lost.
    #
    # You can deliver logs from multiple vector buckets to the same target
    # bucket. In this case, choose a different `targetPrefix` for each
    # vector bucket so that you can tell their log objects apart.
    member target_bucket : ::String, "targetBucket", required: true

    # **Required.**
    # The prefix for the keys of the log objects that are delivered to the
    # target bucket. Specify an empty string if you don't want to add a
    # prefix. The prefix can be up to 800 bytes in UTF-8 encoding.
    member target_prefix : ::String, "targetPrefix", required: true

    # **Required.**
    # The key format of the log objects. Log object keys are always
    # partitioned by date.
    member target_object_key_format : AWS::S3Vectors::TargetObjectKeyFormat, "targetObjectKeyFormat", required: true

    define_shape_methods
  end

  # The metadata configuration for a vector index.
  class MetadataConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Non-filterable metadata keys allow you to enrich vectors with
    # additional context during storage and retrieval. You can't use these
    # keys in metadata filters. You can still make a non-filterable key
    # full-text searchable by configuring it separately in
    # `textSearchConfigurations`. You can retrieve non-filterable metadata
    # keys after finding the vectors. For more information about
    # non-filterable metadata keys, see
    # [Vectors](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-vectors.html)
    # and [Limitations and
    # restrictions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-limitations.html)
    # in the *Amazon S3 User Guide*.
    member non_filterable_metadata_keys : ::Array(::String), "nonFilterableMetadataKeys", default: ::Array(::String).new

    # Full-text search configurations for searchable metadata keys.
    member text_search_configurations : ::Array(AWS::S3Vectors::TextSearchConfiguration), "textSearchConfigurations", default: ::Array(AWS::S3Vectors::TextSearchConfiguration).new

    define_shape_methods
  end

  # Text search configurations to add to a vector index.
  class MetadataConfigurationAdd
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Text search configurations to add. Amazon S3 Vectors begins building
    # the corresponding full-text indexes after the update is accepted.
    member text_search_configurations : ::Array(AWS::S3Vectors::TextSearchConfiguration), "textSearchConfigurations"

    define_shape_methods
  end

  # Text search configurations to delete from a vector index.
  class MetadataConfigurationDelete
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Searchable metadata keys whose text search configurations to delete.
    member text_search_configurations : ::Array(AWS::S3Vectors::TextSearchConfigurationKey), "textSearchConfigurations"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was rejected because the specified resource can't be found.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Vectors::PartitionDateSource, PartitionDateSource,
    {EventTime, "EventTime", ""},
    {DeliveryTime, "DeliveryTime", ""},
  )

  # Amazon S3 keys for log objects are partitioned in the following format:
  # `[DestinationPrefix][SourceAccountId]/[SourceRegion]/[SourceBucket]/[YYYY]/[MM]/[DD]/[YYYY]-[MM]-[DD]-[hh]-[mm]-[ss]-[UniqueString]`
  #
  # `DestinationPrefix` is the value of `targetPrefix`, and `SourceBucket`
  # is the name of the source vector bucket.
  class PartitionedPrefix
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The date to use for the log object key partitions. Valid values are
    # `EventTime`, the time that the requests in the log were made, and
    # `DeliveryTime`, the time that the log was delivered.
    member partition_date_source : (AWS::S3Vectors::PartitionDateSource | ::String), "partitionDateSource", converter: AWS::S3Vectors::Converters::PartitionDateSource, required: true

    define_shape_methods
  end

  # The attributes of a vector to add to a vector index.
  class PutInputVector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the vector. The key uniquely identifies the vector in a
    # vector index.
    member key : ::String, "key", required: true

    # **Required.**
    # The vector data of the vector.
    #
    # Vector dimensions must match the dimension count that's configured for
    # the vector index.
    #
    # - For the `cosine` distance metric, zero vectors (vectors containing
    #   all zeros) aren't allowed.
    # - For both `cosine` and `euclidean` distance metrics, vector data must
    #   contain only valid floating-point values. Invalid values such as NaN
    #   (Not a Number) or Infinity aren't allowed.
    member data : AWS::S3Vectors::VectorData::Type, "data", converter: AWS::S3Vectors::VectorData, required: true

    # Metadata about the vector. All metadata entries undergo validation to
    # ensure they meet the format requirements for size and data types.
    member metadata : ::AWS::Document, "metadata", default: ::AWS::Document.new({} of ::String => ::AWS::Document)

    define_shape_methods
  end

  class PutVectorBucketDefaultIndexModeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket to update.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The Amazon Resource Name (ARN) of the vector bucket to update.
    member vector_bucket_arn : ::String, "vectorBucketArn"

    # **Required.**
    # The default mode to assign to new vector indexes in the vector bucket.
    # This change doesn't affect existing vector indexes.
    member default_index_mode : (AWS::S3Vectors::IndexMode | ::String), "defaultIndexMode", converter: AWS::S3Vectors::Converters::IndexMode, required: true

    define_shape_methods
  end

  class PutVectorBucketDefaultIndexModeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutVectorBucketLoggingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket. Specify either `vectorBucketName` or
    # `vectorBucketArn`.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The Amazon Resource Name (ARN) of the vector bucket. Specify either
    # `vectorBucketName` or `vectorBucketArn`.
    member vector_bucket_arn : ::String, "vectorBucketArn"

    # **Required.**
    # The logging status to apply to the vector bucket. To disable logging,
    # specify an empty `vectorBucketLoggingStatus`.
    member vector_bucket_logging_status : AWS::S3Vectors::VectorBucketLoggingStatus, "vectorBucketLoggingStatus", required: true

    define_shape_methods
  end

  class PutVectorBucketLoggingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutVectorBucketPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The Amazon Resource Name (ARN) of the vector bucket.
    member vector_bucket_arn : ::String, "vectorBucketArn"

    # **Required.**
    # The `JSON` that defines the policy. For more information about bucket
    # policies for S3 Vectors, see [Managing vector bucket
    # policies](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-bucket-policy.html)
    # in the *Amazon S3 User Guide*.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutVectorBucketPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutVectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket that contains the vector index.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The name of the vector index where you want to write vectors.
    member index_name : ::String, "indexName"

    # The ARN of the vector index where you want to write vectors.
    member index_arn : ::String, "indexArn"

    # **Required.**
    # The vectors to add to a vector index. The number of vectors in a
    # single request must not exceed the resource capacity, otherwise the
    # request will be rejected with the error `ServiceUnavailableException`
    # with the error message "Currently unable to handle the request".
    member vectors : ::Array(AWS::S3Vectors::PutInputVector), "vectors", required: true

    define_shape_methods
  end

  class PutVectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the key and optional distance, relevance scores, and metadata
  # for a vector returned by the `QueryVectors` operation.
  class QueryOutputVector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the matching vector.
    member key : ::String, "key", required: true

    # The measure of similarity between the vector in the response and the
    # query vector.
    member distance : ::Float32, "distance", converter: AWS::JSON::Float32Converter

    # The relevance scores for a full-text-only or hybrid result, when
    # requested through `returnScores`.
    member scores : AWS::S3Vectors::QueryScores, "scores"

    # The metadata associated with the vector, if requested.
    member metadata : ::AWS::Document, "metadata"

    define_shape_methods
  end

  # Relevance scores for a full-text-only or hybrid search result.
  class QueryScores
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Reciprocal Rank Fusion (RRF) score that combines the vector and
    # full-text rankings. This field is returned only for hybrid requests.
    member fused : ::Float32, "fused", converter: AWS::JSON::Float32Converter

    # The BM25 scores for the searchable metadata keys that the result
    # matched.
    member bm25_scores : ::Array(AWS::S3Vectors::Bm25Score), "bm25Scores"

    # The distance from the query vector. This field is returned when a
    # hybrid result matches the vector search.
    member vector_distance : ::Float32, "vectorDistance", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # A full-text search query for a single metadata key.
  class QueryText
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full-text query string.
    member text : ::String, "text", required: true

    # **Required.**
    # The searchable metadata key to query.
    member metadata_key : ::String, "metadataKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", metadata_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class QueryVectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket that contains the vector index.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The name of the vector index that you want to query.
    member index_name : ::String, "indexName"

    # The ARN of the vector index that you want to query.
    member index_arn : ::String, "indexArn"

    # **Required.**
    # The number of results to return for each query.
    member top_k : ::Int32, "topK", required: true

    # The query vector for vector similarity search. The query vector must
    # have the same dimension as the vector index. For example, if the
    # vector index has 384 dimensions, the query vector must also have 384
    # dimensions. You can omit this parameter when you supply `queryTexts`
    # to perform a full-text-only search. A request must include
    # `queryVector`, `queryTexts`, or both.
    member query_vector : AWS::S3Vectors::VectorData::Type, "queryVector", converter: AWS::S3Vectors::VectorData

    # Metadata filter to apply during the query. For more information about
    # metadata keys, see [Metadata
    # filtering](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-metadata-filtering.html)
    # in the *Amazon S3 User Guide*.
    member filter : ::AWS::Document, "filter"

    # The mode to use to process the query. If you don't specify a query
    # mode, the operation uses the mode that's currently configured for the
    # vector index.
    #
    # Valid values:
    #
    # - `CLASSIC` - Applies metadata filters during the vector search. You
    #   can't specify `CLASSIC` for an `ENHANCED` index.
    # - `ENHANCED` - Applies metadata filters before the vector search.
    member query_mode : (AWS::S3Vectors::IndexMode | ::String), "queryMode", converter: AWS::S3Vectors::Converters::IndexMode

    # Indicates whether to include metadata in the response. The default
    # value is `false`.
    member return_metadata : ::Bool, "returnMetadata"

    # Indicates whether to include the computed distance in the response.
    # The default value is `false`.
    member return_distance : ::Bool, "returnDistance"

    # Full-text queries for searchable metadata keys. Omit `queryVector` to
    # run a full-text-only search, or provide both fields to run a hybrid
    # search. Each entry must target a distinct searchable metadata key.
    member query_texts : ::Array(AWS::S3Vectors::QueryText), "queryTexts"

    # Indicates whether to include relevance scores in the response.
    # Full-text-only results can include BM25 scores. Hybrid results can
    # also include a Reciprocal Rank Fusion (RRF) score and vector distance.
    # This setting doesn't add scores to vector-only requests. The default
    # value is `false`.
    member return_scores : ::Bool, "returnScores"

    # Pagination token from a previous request. The value of this field is
    # empty for an initial request.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " vector_bucket_name="
      @vector_bucket_name.inspect(io)
      io << ", index_name="
      @index_name.inspect(io)
      io << ", index_arn="
      @index_arn.inspect(io)
      io << ", top_k="
      @top_k.inspect(io)
      io << ", query_vector="
      @query_vector.inspect(io)
      io << ", filter="
      @filter.inspect(io)
      io << ", query_mode="
      @query_mode.inspect(io)
      io << ", return_metadata="
      @return_metadata.inspect(io)
      io << ", return_distance="
      @return_distance.inspect(io)
      io << ", query_texts="
      io << "[REDACTED]"
      io << ", return_scores="
      @return_scores.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class QueryVectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The matching vector results in ranked order. Results are ranked by
    # vector distance for a vector-only search, by BM25 relevance for a
    # full-text-only search, and by RRF score for a hybrid search.
    member vectors : ::Array(AWS::S3Vectors::QueryOutputVector), "vectors", required: true

    # **Required.**
    # The distance metric that was used for the similarity search
    # calculation. This is the same distance metric that was configured for
    # the vector index when it was created.
    member distance_metric : (AWS::S3Vectors::DistanceMetric | ::String), "distanceMetric", converter: AWS::S3Vectors::Converters::DistanceMetric, required: true

    # Pagination token to be used in the subsequent page request. The field
    # is empty if no further pagination is required.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct RequestTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request timed out. Retry your request.
  class RequestTimeoutException < ServiceError
    json_error RequestTimeoutExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Your request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The service is unavailable. Wait briefly and retry your request. If it
  # continues to fail, increase your waiting time between retries.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::S3Vectors::SseType, SseType,
    {Aes256, "AES256", ""},
    {AwsKms, "aws:kms", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 Vectors resource that
    # you're applying tags to. The tagged resource can be a vector bucket or
    # a vector index.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The user-defined tag that you want to add to the specified S3 Vectors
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
    member partitioned_prefix : AWS::S3Vectors::PartitionedPrefix, "partitionedPrefix", required: true

    define_shape_methods
  end

  # A full-text search configuration for a single metadata key.
  class TextSearchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metadata key to make full-text searchable.
    member metadata_key : ::String, "metadataKey", required: true

    # The language that the text search analyzer uses. Valid values are `en`
    # (English), `fr` (French), `es` (Spanish), `pt` (Portuguese), `it`
    # (Italian), `de` (German), `nl` (Dutch), `zh` (Chinese), `ja`
    # (Japanese), and `ko` (Korean). If you don't specify a language, Amazon
    # S3 Vectors uses the default standard analyzer.
    member language : (AWS::S3Vectors::LanguageCode | ::String), "language", converter: AWS::S3Vectors::Converters::LanguageCode

    # The backfill status of the text search configuration. Valid values are
    # `ACTIVE`, which indicates that the analyzer is built and serving
    # queries, and `BUILDING`, which indicates that the analyzer is being
    # backfilled and isn't yet serving queries. This field is returned by
    # `GetIndex`.
    member status : (AWS::S3Vectors::AnalyzerStatus | ::String), "status", converter: AWS::S3Vectors::Converters::AnalyzerStatus

    define_shape_methods
  end

  # A searchable metadata key that identifies a text search configuration.
  class TextSearchConfigurationKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The searchable metadata key whose text search configuration to delete.
    member metadata_key : ::String, "metadataKey", required: true

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 Vectors resource that
    # you're removing tags from. The tagged resource can be a vector bucket
    # or a vector index.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The array of tag keys that you're removing from the S3 Vectors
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

  class UpdateIndexModeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket that contains the vector index.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The name of the vector index to update.
    member index_name : ::String, "indexName"

    # The Amazon Resource Name (ARN) of the vector index to update.
    member index_arn : ::String, "indexArn"

    # **Required.**
    # The new mode for the vector index.
    #
    # Valid values:
    #
    # - `CLASSIC` - Applies metadata filters during the vector search. You
    #   can specify `CLASSIC` only for a vector index in a vector bucket
    #   created before September 30, 2026.
    # - `ENHANCED` - Applies metadata filters before the vector search.
    member index_mode : (AWS::S3Vectors::IndexMode | ::String), "indexMode", converter: AWS::S3Vectors::Converters::IndexMode, required: true

    define_shape_methods
  end

  class UpdateIndexModeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMetadataConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the vector bucket that contains the vector index.
    member vector_bucket_name : ::String, "vectorBucketName"

    # The name of the vector index to update.
    member index_name : ::String, "indexName"

    # The Amazon Resource Name (ARN) of the vector index to update.
    member index_arn : ::String, "indexArn"

    # Text search configurations to add to the vector index.
    member add : AWS::S3Vectors::MetadataConfigurationAdd, "add"

    # Text search configurations to delete from the vector index.
    member delete : AWS::S3Vectors::MetadataConfigurationDelete, "delete"

    define_shape_methods
  end

  class UpdateMetadataConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated vector index.
    member index_arn : ::String, "indexArn", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # A list of specific validation failures that are encountered during
    # input processing. Each entry in the list contains a path to the field
    # that failed validation and a detailed message that explains why the
    # validation failed. To satisfy multiple constraints, a field can appear
    # multiple times in this list if it failed. You can use the information
    # to identify and fix the specific validation issues in your request.
    member field_list : ::Array(AWS::S3Vectors::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The requested action isn't valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about a validation exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A path about the validation exception.
    member path : ::String, "path", required: true

    # **Required.**
    # A message about the validation exception.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The attributes of a vector bucket.
  class VectorBucket
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vector bucket.
    member vector_bucket_name : ::String, "vectorBucketName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the vector bucket.
    member vector_bucket_arn : ::String, "vectorBucketArn", required: true

    # **Required.**
    # Date and time when the vector bucket was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The encryption configuration for the vector bucket.
    member encryption_configuration : AWS::S3Vectors::EncryptionConfiguration, "encryptionConfiguration"

    # The mode that is automatically assigned to new vector indexes in the
    # vector bucket. Changing the default index mode doesn't affect existing
    # vector indexes.
    member default_index_mode : (AWS::S3Vectors::IndexMode | ::String), "defaultIndexMode", converter: AWS::S3Vectors::Converters::IndexMode

    define_shape_methods
  end

  # The server access logging status of a vector bucket. To enable logging,
  # specify `loggingEnabled`. To disable logging, specify an empty
  # `vectorBucketLoggingStatus`.
  class VectorBucketLoggingStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Where logs for the vector bucket are delivered and how the log objects
    # are named. Must be populated to enable logging.
    member logging_enabled : AWS::S3Vectors::LoggingEnabled, "loggingEnabled"

    define_shape_methods
  end

  # Summary information about a vector bucket.
  class VectorBucketSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vector bucket.
    member vector_bucket_name : ::String, "vectorBucketName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the vector bucket.
    member vector_bucket_arn : ::String, "vectorBucketArn", required: true

    # **Required.**
    # Date and time when the vector bucket was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The vector data in different formats.
  module VectorData
    module Readers
      define_variant_readers(
        {as_float32, Variants::Float32_, ::Array(::Float32)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The vector data as 32-bit floating point numbers. The number of
      # elements in this array must exactly match the dimension of the vector
      # index where the operation is being performed.
      class Float32_
        getter value : ::Array(::Float32)

        def initialize(@value : ::Array(::Float32))
        end

        include Readers
        override_variant_reader(as_float32, ::Array(::Float32))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::Float32
          pull.read_array { arr << AWS::JSON::Float32Converter.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::JSON::Float32Converter).to_json(value, json)
        end
      end
    end

    alias Type = Variants::Float32_ | Unknown

    define_variant_factories(
      {float32, Float32_, ::Array(::Float32)},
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
                 when "float32" then Variants::Float32_.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VectorData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VectorData",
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
              in Variants::Float32_ then "float32"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("S3Vectors::VectorData::Unknown"))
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
        pull.read_array { arr << ::AWS::S3Vectors::VectorData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::S3Vectors::VectorData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::S3Vectors::VectorData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::S3Vectors::VectorData.to_json(__v, json) } }
        end
      end
    end
  end
end
