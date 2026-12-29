require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::S3Vectors
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("s3vectors", config, sdk_id: "S3Vectors")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE              = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE             = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                      = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_TAGRESOURCE                     = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                    = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                   = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEVECTORBUCKET               = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_CREATEVECTORBUCKET              = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEVECTORBUCKET               = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEVECTORBUCKET              = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEVECTORBUCKETPOLICY         = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEVECTORBUCKETPOLICY        = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETVECTORBUCKET                  = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETVECTORBUCKET                 = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETVECTORBUCKETLOGGING           = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETVECTORBUCKETLOGGING          = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETVECTORBUCKETPOLICY            = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETVECTORBUCKETPOLICY           = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTVECTORBUCKETS                = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTVECTORBUCKETS               = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_PUTVECTORBUCKETDEFAULTINDEXMODE  = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_PUTVECTORBUCKETDEFAULTINDEXMODE = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_PUTVECTORBUCKETLOGGING           = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_PUTVECTORBUCKETLOGGING          = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_PUTVECTORBUCKETPOLICY            = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_PUTVECTORBUCKETPOLICY           = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEINDEX                      = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_CREATEINDEX                     = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEINDEX                      = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEINDEX                     = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETINDEX                         = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETINDEX                        = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTINDEXES                      = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTINDEXES                     = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEINDEXMODE                  = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_UPDATEINDEXMODE                 = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_UPDATEMETADATACONFIGURATION      = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_UPDATEMETADATACONFIGURATION     = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEVECTORS                    = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEVECTORS                   = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETVECTORS                       = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETVECTORS                      = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTVECTORS                      = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTVECTORS                     = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_PUTVECTORS                       = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_PUTVECTORS                      = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_QUERYVECTORS                     = ::Set(::String){"ServiceUnavailableException", "InternalServerException", "RequestTimeoutException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_QUERYVECTORS                    = ::Set(::String){"TooManyRequestsException"}
    # Lists all of the tags applied to a specified Amazon S3 Vectors
    # resource. Each tag is a label consisting of a key and value pair. Tags
    # can help you organize, track costs for, and control access to
    # resources.
    #
    # **Note:**
    #
    # For a list of S3 resources that support tagging, see [Managing tags
    # for Amazon S3
    # resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).
    #
    # Permissions
    #
    # For vector buckets and vector indexes, you must have the
    # `s3vectors:ListTagsForResource` permission to use this operation.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::S3Vectors::ListTagsForResourceRequest, ::AWS::S3Vectors::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Applies one or more user-defined tags to an Amazon S3 Vectors resource
    # or updates existing tags. Each tag is a label consisting of a key and
    # value pair. Tags can help you organize, track costs for, and control
    # access to your resources. You can add up to 50 tags for each resource.
    #
    # **Note:**
    #
    # For a list of S3 resources that support tagging, see [Managing tags
    # for Amazon S3
    # resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).
    #
    # Permissions
    #
    # For vector buckets and vector indexes, you must have the
    # `s3vectors:TagResource` permission to use this operation.
    rest_operation tag_resource, "TagResource", ::AWS::S3Vectors::TagResourceRequest, ::AWS::S3Vectors::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes the specified user-defined tags from an Amazon S3 Vectors
    # resource. You can pass one or more tag keys.
    #
    # **Note:**
    #
    # For a list of S3 resources that support tagging, see [Managing tags
    # for Amazon S3
    # resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).
    #
    # Permissions
    #
    # For vector buckets and vector indexes, you must have the
    # `s3vectors:UntagResource` permission to use this operation.
    rest_operation untag_resource, "UntagResource", ::AWS::S3Vectors::UntagResourceRequest, ::AWS::S3Vectors::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [ConflictException, NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates a vector bucket in the Amazon Web Services Region that you
    # want your bucket to be in.
    #
    # Permissions
    #
    # You must have the `s3vectors:CreateVectorBucket` permission to use
    # this operation.
    #
    # You must have the `s3vectors:TagResource` permission in addition to
    # `s3vectors:CreateVectorBucket` permission to create a vector bucket
    # with tags.
    rest_operation create_vector_bucket, "CreateVectorBucket", ::AWS::S3Vectors::CreateVectorBucketRequest, ::AWS::S3Vectors::CreateVectorBucketResponse, "POST", "/CreateVectorBucket",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ServiceQuotaExceededException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEVECTORBUCKET, throttling_error_codes: THROTTLING_ERRORS_CREATEVECTORBUCKET}

    # Deletes a vector bucket. All vector indexes in the vector bucket must
    # be deleted before the vector bucket can be deleted. To perform this
    # operation, you must use either the vector bucket name or the vector
    # bucket Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:DeleteVectorBucket` permission to use
    # this operation.
    rest_operation delete_vector_bucket, "DeleteVectorBucket", ::AWS::S3Vectors::DeleteVectorBucketRequest, ::AWS::S3Vectors::DeleteVectorBucketResponse, "POST", "/DeleteVectorBucket",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVECTORBUCKET, throttling_error_codes: THROTTLING_ERRORS_DELETEVECTORBUCKET}

    # Deletes a vector bucket policy. To specify the bucket, you must use
    # either the vector bucket name or the vector bucket Amazon Resource
    # Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:DeleteVectorBucketPolicy` permission to
    # use this operation.
    rest_operation delete_vector_bucket_policy, "DeleteVectorBucketPolicy", ::AWS::S3Vectors::DeleteVectorBucketPolicyRequest, ::AWS::S3Vectors::DeleteVectorBucketPolicyResponse, "POST", "/DeleteVectorBucketPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVECTORBUCKETPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETEVECTORBUCKETPOLICY}

    # Returns vector bucket attributes. To specify the bucket, you must use
    # either the vector bucket name or the vector bucket Amazon Resource
    # Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:GetVectorBucket` permission to use this
    # operation.
    rest_operation get_vector_bucket, "GetVectorBucket", ::AWS::S3Vectors::GetVectorBucketRequest, ::AWS::S3Vectors::GetVectorBucketResponse, "POST", "/GetVectorBucket",
      body: input.to_json, content_type: "application/json",
      errors: [NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETVECTORBUCKET, throttling_error_codes: THROTTLING_ERRORS_GETVECTORBUCKET}

    # Gets the server access logging configuration for a vector bucket. To
    # specify the bucket, use either the vector bucket name or the vector
    # bucket Amazon Resource Name (ARN). For more information, see [Server
    # access logging for vector
    # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-server-logs.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # Permissions
    #
    # You must have the `s3vectors:GetVectorBucketLogging` permission to use
    # this operation.
    rest_operation get_vector_bucket_logging, "GetVectorBucketLogging", ::AWS::S3Vectors::GetVectorBucketLoggingRequest, ::AWS::S3Vectors::GetVectorBucketLoggingResponse, "POST", "/GetVectorBucketLogging",
      body: input.to_json, content_type: "application/json",
      errors: [NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETVECTORBUCKETLOGGING, throttling_error_codes: THROTTLING_ERRORS_GETVECTORBUCKETLOGGING}

    # Gets details about a vector bucket policy. To specify the bucket, you
    # must use either the vector bucket name or the vector bucket Amazon
    # Resource Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:GetVectorBucketPolicy` permission to use
    # this operation.
    rest_operation get_vector_bucket_policy, "GetVectorBucketPolicy", ::AWS::S3Vectors::GetVectorBucketPolicyRequest, ::AWS::S3Vectors::GetVectorBucketPolicyResponse, "POST", "/GetVectorBucketPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETVECTORBUCKETPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETVECTORBUCKETPOLICY}

    # Returns a list of all the vector buckets that are owned by the
    # authenticated sender of the request.
    #
    # Permissions
    #
    # You must have the `s3vectors:ListVectorBuckets` permission to use this
    # operation.
    rest_operation list_vector_buckets, "ListVectorBuckets", ::AWS::S3Vectors::ListVectorBucketsRequest, ::AWS::S3Vectors::ListVectorBucketsResponse, "POST", "/ListVectorBuckets",
      body: input.to_json, content_type: "application/json",
      errors: [ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTVECTORBUCKETS, throttling_error_codes: THROTTLING_ERRORS_LISTVECTORBUCKETS}

    # Updates the default index mode for a vector bucket. The updated
    # default applies to vector indexes that you create after the request
    # succeeds. The operation doesn't change existing vector indexes. To
    # specify the vector bucket, you must use either the vector bucket name
    # or the vector bucket Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:PutVectorBucketDefaultIndexMode`
    # permission to use this operation.
    rest_operation put_vector_bucket_default_index_mode, "PutVectorBucketDefaultIndexMode", ::AWS::S3Vectors::PutVectorBucketDefaultIndexModeRequest, ::AWS::S3Vectors::PutVectorBucketDefaultIndexModeResponse, "POST", "/PutVectorBucketDefaultIndexMode",
      body: input.to_json, content_type: "application/json",
      errors: [NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTVECTORBUCKETDEFAULTINDEXMODE, throttling_error_codes: THROTTLING_ERRORS_PUTVECTORBUCKETDEFAULTINDEXMODE}

    # Sets, updates, or removes the server access logging configuration for
    # a vector bucket. When logging is enabled, Amazon S3 delivers a record
    # of the requests made to the vector bucket and its vector indexes to
    # the target general purpose bucket that you specify. To disable
    # logging, call this operation with an empty
    # `vectorBucketLoggingStatus`. For more information, see [Server access
    # logging for vector
    # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-server-logs.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # To specify the vector bucket, use either the vector bucket name or the
    # vector bucket Amazon Resource Name (ARN).
    #
    # When you enable or update logging, `PutVectorBucketLogging` checks
    # that the target bucket is in the same Amazon Web Services Region and
    # owned by the same Amazon Web Services account as the vector bucket,
    # doesn't use SSE-KMS or DSSE-KMS default encryption, and doesn't have
    # S3 Object Lock enabled. If a check fails, the request returns a
    # `ValidationException` that identifies the failed requirement.
    #
    # Permissions
    #
    # You must have the `s3vectors:PutVectorBucketLogging` permission to use
    # this operation.
    #
    # To enable or update logging, you also need the `s3:ListBucket`,
    # `s3:GetBucketLocation`, `s3:GetEncryptionConfiguration`, and
    # `s3:GetBucketObjectLockConfiguration` permissions on the target
    # bucket. S3 Vectors uses your permissions to check the target bucket
    # requirements.
    #
    # To deliver logs, the target bucket must have a bucket policy that
    # grants `s3:PutObject` to the logging service principal
    # (`logging.s3.amazonaws.com`). If you enable logging with the Amazon
    # Web Services SDKs, the Amazon Web Services CLI, or the S3 Vectors API,
    # you must add this bucket policy. For more information, see [Server
    # access logging for vector
    # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-server-logs.html)
    # in the *Amazon Simple Storage Service User Guide*.
    rest_operation put_vector_bucket_logging, "PutVectorBucketLogging", ::AWS::S3Vectors::PutVectorBucketLoggingRequest, ::AWS::S3Vectors::PutVectorBucketLoggingResponse, "POST", "/PutVectorBucketLogging",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTVECTORBUCKETLOGGING, throttling_error_codes: THROTTLING_ERRORS_PUTVECTORBUCKETLOGGING}

    # Creates a bucket policy for a vector bucket. To specify the bucket,
    # you must use either the vector bucket name or the vector bucket Amazon
    # Resource Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:PutVectorBucketPolicy` permission to use
    # this operation.
    rest_operation put_vector_bucket_policy, "PutVectorBucketPolicy", ::AWS::S3Vectors::PutVectorBucketPolicyRequest, ::AWS::S3Vectors::PutVectorBucketPolicyResponse, "POST", "/PutVectorBucketPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTVECTORBUCKETPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTVECTORBUCKETPOLICY}

    # Creates a vector index within a vector bucket. To specify the vector
    # bucket, you must use either the vector bucket name or the vector
    # bucket Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:CreateIndex` permission to use this
    # operation.
    #
    # You must have the `s3vectors:TagResource` permission in addition to
    # `s3vectors:CreateIndex` permission to create a vector index with tags.
    rest_operation create_index, "CreateIndex", ::AWS::S3Vectors::CreateIndexRequest, ::AWS::S3Vectors::CreateIndexResponse, "POST", "/CreateIndex",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, NotFoundException, ServiceQuotaExceededException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEINDEX, throttling_error_codes: THROTTLING_ERRORS_CREATEINDEX}

    # Deletes a vector index. To specify the vector index, you can either
    # use both the vector bucket name and vector index name, or use the
    # vector index Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:DeleteIndex` permission to use this
    # operation.
    rest_operation delete_index, "DeleteIndex", ::AWS::S3Vectors::DeleteIndexRequest, ::AWS::S3Vectors::DeleteIndexResponse, "POST", "/DeleteIndex",
      body: input.to_json, content_type: "application/json",
      errors: [NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEINDEX, throttling_error_codes: THROTTLING_ERRORS_DELETEINDEX}

    # Returns vector index attributes. To specify the vector index, you can
    # either use both the vector bucket name and the vector index name, or
    # use the vector index Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:GetIndex` permission to use this
    # operation.
    rest_operation get_index, "GetIndex", ::AWS::S3Vectors::GetIndexRequest, ::AWS::S3Vectors::GetIndexResponse, "POST", "/GetIndex",
      body: input.to_json, content_type: "application/json",
      errors: [NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINDEX, throttling_error_codes: THROTTLING_ERRORS_GETINDEX}

    # Returns a list of all the vector indexes within the specified vector
    # bucket. To specify the bucket, you must use either the vector bucket
    # name or the vector bucket Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:ListIndexes` permission to use this
    # operation.
    rest_operation list_indexes, "ListIndexes", ::AWS::S3Vectors::ListIndexesRequest, ::AWS::S3Vectors::ListIndexesResponse, "POST", "/ListIndexes",
      body: input.to_json, content_type: "application/json",
      errors: [NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINDEXES, throttling_error_codes: THROTTLING_ERRORS_LISTINDEXES}

    # Updates the mode for an existing vector index. You can set the mode to
    # `ENHANCED` for any vector index. You can set the mode to `CLASSIC`
    # only for a vector index in a vector bucket created before September
    # 30, 2026. This operation doesn't change the default index mode of the
    # vector bucket or the mode of other vector indexes. Specify the vector
    # index by using its Amazon Resource Name (ARN) or both the vector
    # bucket name and vector index name.
    #
    # Permissions
    #
    # You must have the `s3vectors:UpdateIndexMode` permission to use this
    # operation.
    rest_operation update_index_mode, "UpdateIndexMode", ::AWS::S3Vectors::UpdateIndexModeRequest, ::AWS::S3Vectors::UpdateIndexModeResponse, "POST", "/UpdateIndexMode",
      body: input.to_json, content_type: "application/json",
      errors: [NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEINDEXMODE, throttling_error_codes: THROTTLING_ERRORS_UPDATEINDEXMODE}

    # Adds or deletes text search configurations on a vector index. Specify
    # either `add` or `delete`, but not both. The vector index must be in
    # `ENHANCED` mode.
    #
    # Permissions
    #
    # You must have the `s3vectors:UpdateMetadataConfiguration` permission
    # to use this operation.
    rest_operation update_metadata_configuration, "UpdateMetadataConfiguration", ::AWS::S3Vectors::UpdateMetadataConfigurationRequest, ::AWS::S3Vectors::UpdateMetadataConfigurationResponse, "POST", "/UpdateMetadataConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMETADATACONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEMETADATACONFIGURATION}

    # Deletes one or more vectors in a vector index. To specify the vector
    # index, you can either use both the vector bucket name and vector index
    # name, or use the vector index Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:DeleteVectors` permission to use this
    # operation.
    rest_operation delete_vectors, "DeleteVectors", ::AWS::S3Vectors::DeleteVectorsRequest, ::AWS::S3Vectors::DeleteVectorsResponse, "POST", "/DeleteVectors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, KmsDisabledException, KmsInvalidKeyUsageException, KmsInvalidStateException, KmsNotFoundException, NotFoundException, ServiceUnavailableException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVECTORS, throttling_error_codes: THROTTLING_ERRORS_DELETEVECTORS}

    # Returns vector attributes. To specify the vector index, you can either
    # use both the vector bucket name and the vector index name, or use the
    # vector index Amazon Resource Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:GetVectors` permission to use this
    # operation.
    rest_operation get_vectors, "GetVectors", ::AWS::S3Vectors::GetVectorsRequest, ::AWS::S3Vectors::GetVectorsResponse, "POST", "/GetVectors",
      body: input.to_json, content_type: "application/json",
      errors: [KmsDisabledException, KmsInvalidKeyUsageException, KmsInvalidStateException, KmsNotFoundException, NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETVECTORS, throttling_error_codes: THROTTLING_ERRORS_GETVECTORS}

    # List vectors in the specified vector index. To specify the vector
    # index, you can either use both the vector bucket name and the vector
    # index name, or use the vector index Amazon Resource Name (ARN).
    #
    # `ListVectors` operations proceed sequentially; however, for faster
    # performance on a large number of vectors in a vector index,
    # applications can request a parallel `ListVectors` operation by
    # providing the `segmentCount` and `segmentIndex` parameters.
    #
    # Permissions
    #
    # You must have the `s3vectors:ListVectors` permission to use this
    # operation. Additional permissions are required based on the request
    # parameters you specify:
    #
    # - With only `s3vectors:ListVectors` permission, you can list vector
    #   keys when `returnData` and `returnMetadata` are both set to false or
    #   not specified..
    # - If you set `returnData` or `returnMetadata` to true, you must have
    #   both `s3vectors:ListVectors` and `s3vectors:GetVectors` permissions.
    #   The request fails with a `403 Forbidden` error if you request vector
    #   data or metadata without the `s3vectors:GetVectors` permission.
    rest_operation list_vectors, "ListVectors", ::AWS::S3Vectors::ListVectorsRequest, ::AWS::S3Vectors::ListVectorsResponse, "POST", "/ListVectors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, NotFoundException, ServiceUnavailableException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTVECTORS, throttling_error_codes: THROTTLING_ERRORS_LISTVECTORS}

    # Adds one or more vectors to a vector index. To specify the vector
    # index, you can either use both the vector bucket name and the vector
    # index name, or use the vector index Amazon Resource Name (ARN).
    #
    # For more information about limits, see [Limitations and
    # restrictions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-limitations.html)
    # in the *Amazon S3 User Guide*.
    #
    # **Note:**
    #
    # When inserting vector data into your vector index, you must provide
    # the vector data as `float32` (32-bit floating point) values. If you
    # pass higher-precision values to an Amazon Web Services SDK, S3 Vectors
    # converts the values to 32-bit floating point before storing them, and
    # `GetVectors`, `ListVectors`, and `QueryVectors` operations return the
    # float32 values. Different Amazon Web Services SDKs may have different
    # default numeric types, so ensure your vectors are properly formatted
    # as `float32` values regardless of which SDK you're using. For example,
    # in Python, use `numpy.float32` or explicitly cast your values.
    #
    # Permissions
    #
    # You must have the `s3vectors:PutVectors` permission to use this
    # operation.
    rest_operation put_vectors, "PutVectors", ::AWS::S3Vectors::PutVectorsRequest, ::AWS::S3Vectors::PutVectorsResponse, "POST", "/PutVectors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, KmsDisabledException, KmsInvalidKeyUsageException, KmsInvalidStateException, KmsNotFoundException, NotFoundException, ServiceQuotaExceededException, ServiceUnavailableException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTVECTORS, throttling_error_codes: THROTTLING_ERRORS_PUTVECTORS}

    # Returns matching vector keys from a vector index ranked by vector
    # similarity, full-text relevance, or both. Specify `queryVector` to
    # perform a vector search, specify `queryTexts` to perform a full-text
    # search, or specify both to perform a hybrid search. Full-text search
    # ranks results using BM25. Hybrid search combines the vector and
    # full-text rankings using Reciprocal Rank Fusion (RRF).
    #
    # Amazon S3 Vectors ranks results by distance for a vector-only search,
    # by BM25 score for a full-text-only search, and by RRF score for a
    # hybrid search. You can optionally include computed distances,
    # relevance scores, and vector metadata in the response. Full-text and
    # hybrid searches require a vector index in `ENHANCED` mode.
    #
    # To specify the vector index, you can either use both the vector bucket
    # name and the vector index name, or use the vector index Amazon
    # Resource Name (ARN).
    #
    # Permissions
    #
    # You must have the `s3vectors:QueryVectors` permission to use this
    # operation. Additional permissions are required based on the request
    # parameters you specify:
    #
    # - With only `s3vectors:QueryVectors` permission, you can retrieve
    #   vector keys of approximate nearest neighbors and computed distances
    #   between these vectors. This permission is sufficient only when you
    #   don't set `queryTexts`, don't set any metadata filters, and don't
    #   request metadata (by keeping the `returnMetadata` parameter set to
    #   `false` or not specified).
    # - To use `queryTexts`, a metadata filter, or `returnMetadata` set to
    #   `true` with this operation, you must have both the
    #   `s3vectors:QueryVectors` and `s3vectors:GetVectors` permissions. If
    #   you use any of these options without the `s3vectors:GetVectors`
    #   permission, Amazon S3 Vectors returns an `AccessDeniedException`.
    rest_operation query_vectors, "QueryVectors", ::AWS::S3Vectors::QueryVectorsRequest, ::AWS::S3Vectors::QueryVectorsResponse, "POST", "/QueryVectors",
      body: input.to_json, content_type: "application/json",
      errors: [KmsDisabledException, KmsInvalidKeyUsageException, KmsInvalidStateException, KmsNotFoundException, NotFoundException, ServiceUnavailableException, AccessDeniedException, InternalServerException, RequestTimeoutException, TooManyRequestsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_QUERYVECTORS, throttling_error_codes: THROTTLING_ERRORS_QUERYVECTORS}

    def list_vector_buckets_pages(input : ListVectorBucketsRequest) : ::Iterator(ListVectorBucketsResponse)
      Paginators::ListVectorBuckets.new(self, input)
    end

    define_kwargs_overload(:list_vector_buckets_pages, ListVectorBucketsRequest, ::Iterator(ListVectorBucketsResponse))

    def list_vector_buckets_each_item(input : ListVectorBucketsRequest) : ::Iterator(VectorBucketSummary)
      list_vector_buckets_pages(input).flat_map do |page|
        page.vector_buckets || ::Array(VectorBucketSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vector_buckets_each_item, ListVectorBucketsRequest, ::Iterator(VectorBucketSummary))

    def list_indexes_pages(input : ListIndexesRequest) : ::Iterator(ListIndexesResponse)
      Paginators::ListIndexes.new(self, input)
    end

    define_kwargs_overload(:list_indexes_pages, ListIndexesRequest, ::Iterator(ListIndexesResponse))

    def list_indexes_each_item(input : ListIndexesRequest) : ::Iterator(IndexSummary)
      list_indexes_pages(input).flat_map do |page|
        page.indexes || ::Array(IndexSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_indexes_each_item, ListIndexesRequest, ::Iterator(IndexSummary))

    def list_vectors_pages(input : ListVectorsRequest) : ::Iterator(ListVectorsResponse)
      Paginators::ListVectors.new(self, input)
    end

    define_kwargs_overload(:list_vectors_pages, ListVectorsRequest, ::Iterator(ListVectorsResponse))

    def list_vectors_each_item(input : ListVectorsRequest) : ::Iterator(ListOutputVector)
      list_vectors_pages(input).flat_map do |page|
        page.vectors || ::Array(ListOutputVector?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vectors_each_item, ListVectorsRequest, ::Iterator(ListOutputVector))

    def query_vectors_pages(input : QueryVectorsRequest) : ::Iterator(QueryVectorsResponse)
      Paginators::QueryVectors.new(self, input)
    end

    define_kwargs_overload(:query_vectors_pages, QueryVectorsRequest, ::Iterator(QueryVectorsResponse))

    def query_vectors_each_item(input : QueryVectorsRequest) : ::Iterator(QueryOutputVector)
      query_vectors_pages(input).flat_map do |page|
        page.vectors || ::Array(QueryOutputVector?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:query_vectors_each_item, QueryVectorsRequest, ::Iterator(QueryOutputVector))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_vector_bucket, input: CreateVectorBucketRequest, output: CreateVectorBucketResponse, kind: :request},
      {name: :delete_vector_bucket, input: DeleteVectorBucketRequest, output: DeleteVectorBucketResponse, kind: :request},
      {name: :delete_vector_bucket_policy, input: DeleteVectorBucketPolicyRequest, output: DeleteVectorBucketPolicyResponse, kind: :request},
      {name: :get_vector_bucket, input: GetVectorBucketRequest, output: GetVectorBucketResponse, kind: :request},
      {name: :get_vector_bucket_logging, input: GetVectorBucketLoggingRequest, output: GetVectorBucketLoggingResponse, kind: :request},
      {name: :get_vector_bucket_policy, input: GetVectorBucketPolicyRequest, output: GetVectorBucketPolicyResponse, kind: :request},
      {name: :list_vector_buckets, input: ListVectorBucketsRequest, output: ListVectorBucketsResponse, kind: :request},
      {name: :put_vector_bucket_default_index_mode, input: PutVectorBucketDefaultIndexModeRequest, output: PutVectorBucketDefaultIndexModeResponse, kind: :request},
      {name: :put_vector_bucket_logging, input: PutVectorBucketLoggingRequest, output: PutVectorBucketLoggingResponse, kind: :request},
      {name: :put_vector_bucket_policy, input: PutVectorBucketPolicyRequest, output: PutVectorBucketPolicyResponse, kind: :request},
      {name: :create_index, input: CreateIndexRequest, output: CreateIndexResponse, kind: :request},
      {name: :delete_index, input: DeleteIndexRequest, output: DeleteIndexResponse, kind: :request},
      {name: :get_index, input: GetIndexRequest, output: GetIndexResponse, kind: :request},
      {name: :list_indexes, input: ListIndexesRequest, output: ListIndexesResponse, kind: :request},
      {name: :update_index_mode, input: UpdateIndexModeRequest, output: UpdateIndexModeResponse, kind: :request},
      {name: :update_metadata_configuration, input: UpdateMetadataConfigurationRequest, output: UpdateMetadataConfigurationResponse, kind: :request},
      {name: :delete_vectors, input: DeleteVectorsRequest, output: DeleteVectorsResponse, kind: :request},
      {name: :get_vectors, input: GetVectorsRequest, output: GetVectorsResponse, kind: :request},
      {name: :list_vectors, input: ListVectorsRequest, output: ListVectorsResponse, kind: :request},
      {name: :put_vectors, input: PutVectorsRequest, output: PutVectorsResponse, kind: :request},
      {name: :query_vectors, input: QueryVectorsRequest, output: QueryVectorsResponse, kind: :request},
    }
  end
end
