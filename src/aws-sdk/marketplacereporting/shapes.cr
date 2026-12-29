require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MarketplaceReporting
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request is malformed, or it contains an error such as an invalid
  # parameter. Ensure the request has all required parameters.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An active data subscription with the same dataset, delivery method, and
  # destination already exists for the caller.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateDataSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the seller dataset to subscribe to. The account in the ARN
    # must be the calling account.
    member dataset_identifier : ::String, "datasetIdentifier", required: true

    # **Required.**
    # How the dataset is delivered.
    member delivery_method : (AWS::MarketplaceReporting::DeliveryMethod | ::String), "deliveryMethod", converter: AWS::MarketplaceReporting::Converters::DeliveryMethod, required: true

    # **Required.**
    # The ARN of the S3 bucket in the caller's account that receives
    # deliveries.
    member s3_arn : ::String, "s3Arn", required: true

    # **Required.**
    # The ARN of the caller-owned KMS key used to encrypt delivered objects.
    member kms_key_arn : ::String, "kmsKeyArn", required: true

    # A unique, case-sensitive identifier that ensures the idempotency of
    # the request. Reusing a token within 24 hours with the same parameters
    # returns the original subscription; reusing it with different
    # parameters is rejected.
    member client_token : ::String, "clientToken"

    # Tags to apply to the new subscription. Up to 50 tags; key length
    # 1-128, value length 0-256; keys beginning with the reserved `aws:`
    # prefix are rejected.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateDataSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the created data subscription.
    member data_subscription_identifier : ::String, "dataSubscriptionIdentifier", required: true

    define_shape_methods
  end

  # A summary of a data subscription.
  class DataSubscriptionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member data_subscription_identifier : ::String, "dataSubscriptionIdentifier", required: true

    # **Required.**
    member dataset_identifier : ::String, "datasetIdentifier", required: true

    define_shape_methods
  end

  class DeleteDataSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the data subscription to delete.
    member data_subscription_identifier : ::String, "dataSubscriptionIdentifier", required: true

    define_shape_methods
  end

  class DeleteDataSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # How a dataset is delivered. Only S3 is available at launch.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceReporting::DeliveryMethod, DeliveryMethod,
    {S3, "S3", ""},
  )

  # The lifecycle state of a data subscription.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceReporting::DeliveryStatus, DeliveryStatus,
    {Initiated, "Initiated", ""},
    {Pending, "Pending", ""},
    {Created, "Created", ""},
    {CreateFailed, "Create_Failed", ""},
    {Deleted, "Deleted", ""},
    {DeleteFailed, "Delete_Failed", ""},
  )

  class GetBuyerDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the requested dashboard.
    member dashboard_identifier : ::String, "dashboardIdentifier", required: true

    # **Required.**
    # Fully qualified domains that you add to the allow list for access to
    # the generated URL that is then embedded. You can list up to two
    # domains or subdomains in each API call. To include all subdomains
    # under a specific domain, use `*`. For example, `https://*.amazon.com`
    # includes all subdomains under `https://aws.amazon.com`.
    member embedding_domains : ::Array(::String), "embeddingDomains", required: true

    define_shape_methods
  end

  class GetBuyerDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The dashboard's embedding URL.
    member embed_url : ::String, "embedUrl", required: true

    # **Required.**
    # The ARN of the returned dashboard.
    member dashboard_identifier : ::String, "dashboardIdentifier", required: true

    # **Required.**
    # The fully qualified domains specified in the request. The domains
    # enable access to the generated URL that is then embedded. You can list
    # up to two domains or subdomains in each API call. To include all
    # subdomains under a specific domain, use `*`. For example,
    # `https://*.amazon.com` includes all subdomains under
    # `https://aws.amazon.com`.
    member embedding_domains : ::Array(::String), "embeddingDomains", required: true

    define_shape_methods
  end

  class GetDataSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the data subscription.
    member data_subscription_identifier : ::String, "dataSubscriptionIdentifier", required: true

    define_shape_methods
  end

  class GetDataSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member data_subscription_identifier : ::String, "dataSubscriptionIdentifier", required: true

    # **Required.**
    member dataset_identifier : ::String, "datasetIdentifier", required: true

    # **Required.**
    member delivery_method : (AWS::MarketplaceReporting::DeliveryMethod | ::String), "deliveryMethod", converter: AWS::MarketplaceReporting::Converters::DeliveryMethod, required: true

    # **Required.**
    member s3_arn : ::String, "s3Arn", required: true

    # **Required.**
    member kms_key_arn : ::String, "kmsKeyArn", required: true

    # **Required.**
    # When the subscription was created.
    member create_timestamp : ::Time, "createTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The lifecycle state of the subscription.
    member delivery_status : (AWS::MarketplaceReporting::DeliveryStatus | ::String), "deliveryStatus", converter: AWS::MarketplaceReporting::Converters::DeliveryStatus, required: true

    # The extract date through which data has been delivered. Absent until
    # the first successful delivery.
    member delivery_completeness : ::Time, "deliveryCompleteness", converter: AWS::JSON::EpochSecondsConverter

    # Additional detail about the delivery status, when available.
    member delivery_status_message : ::String, "deliveryStatusMessage"

    # When the subscription was deleted. Present only on deleted
    # subscriptions.
    member delete_timestamp : ::Time, "deleteTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct IdempotentParameterMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The supplied clientToken was used on a prior successful request with
  # different parameters.
  class IdempotentParameterMismatchException < ServiceError
    json_error IdempotentParameterMismatchExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation failed due to a server error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct KmsKeyAccessExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The KMS key is not usable by the delivery principal for the destination
  # bucket. Check the key policy.
  class KmsKeyAccessException < ServiceError
    json_error KmsKeyAccessExceptionPayload, message: message, message_key: "message"
  end

  class ListDataSubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of subscriptions to return per page.
    member max_results : ::Int32, "maxResults"

    # Opaque pagination token from a previous response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDataSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data subscriptions owned by the calling account, one summary per
    # subscription. Empty when the account has no active subscriptions.
    member data_subscriptions : ::Array(AWS::MarketplaceReporting::DataSubscriptionSummary), "dataSubscriptions", required: true

    # Opaque pagination token to fetch the next page. Absent when no more
    # results exist.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the data subscription.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tags on the subscription.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested data subscription does not exist or is not owned by the
  # calling account.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct S3AccessExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The destination S3 bucket is not accessible to the delivery principal.
  # Check the bucket policy and ownership.
  class S3AccessException < ServiceError
    json_error S3AccessExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Creating the data subscription would exceed the per-dataset subscription
  # quota for the caller.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the data subscription to tag.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags to add or overwrite. Up to 50 tags; key length 1-128, value
    # length 0-256; keys beginning with the reserved `aws:` prefix are
    # rejected.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was throttled. Retry with exponential backoff.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have permission to perform this action.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the data subscription to untag.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tag keys to remove.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end
end
