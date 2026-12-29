require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PartnerCentralAnalytics
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the client is not authorized to perform an
  # action
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the request is not formatted correctly.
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
    # The catalog the subscription belongs to.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The name of the dataset to subscribe to.
    member dataset_name : ::String, "datasetName", required: true

    # **Required.**
    # How the dataset is delivered.
    member delivery_method : (AWS::PartnerCentralAnalytics::DeliveryMethod | ::String), "deliveryMethod", converter: AWS::PartnerCentralAnalytics::Converters::DeliveryMethod, required: true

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

    # Optional tags to apply to the subscription at creation
    # (tag-on-create). Up to 50 tags; key length 1-128, value length 0-256;
    # keys beginning with the reserved `aws:` prefix are rejected. The
    # backend authorizes the tags (aws:RequestTag / aws:TagKeys) and
    # registers them with Tagris as part of the create.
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
    member dataset_name : ::String, "datasetName", required: true

    # The delivery state of the subscription, summarizing whether data is
    # arriving in your bucket as expected. See DeliveryState for what each
    # value means. Absent when the service cannot determine it.
    member delivery_state : (AWS::PartnerCentralAnalytics::DeliveryState | ::String), "deliveryState", converter: AWS::PartnerCentralAnalytics::Converters::DeliveryState

    # The extract date through which data has been delivered to your bucket.
    # Same value as deliveryCompleteness; prefer this member. Absent until
    # the first successful delivery.
    member delivered_through : ::Time, "deliveredThrough", converter: AWS::JSON::EpochSecondsConverter

    # When the most recent delivery cycle finished. Absent until a delivery
    # cycle has finished.
    member last_delivery_time : ::Time, "lastDeliveryTime", converter: AWS::JSON::EpochSecondsConverter

    # A message that explains the delivery state. Present when deliveryState
    # is ACTION_NEEDED, where it describes why the last write to your bucket
    # was refused so you can fix the bucket policy or KMS key.
    member delivery_state_message : ::String, "deliveryStateMessage"

    # How far the first fill of the dataset's history has progressed.
    # Present only when deliveryState is INITIAL_DELIVERY.
    member initial_delivery_progress : AWS::PartnerCentralAnalytics::InitialDeliveryProgress, "initialDeliveryProgress"

    define_shape_methods
  end

  class DeleteDataSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog the subscription belongs to.
    member catalog : ::String, "catalog", required: true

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

  # How a dataset is delivered.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAnalytics::DeliveryMethod, DeliveryMethod,
    {S3, "S3", ""},
  )

  # The delivery state of a data subscription, from your point of view as the subscriber:
  # - ACTIVE: data is being delivered normally and your bucket is current.
  # - INITIAL_DELIVERY: the first fill of the dataset's history is in
  #   progress. See initialDeliveryProgress for how many days have been
  #   delivered.
  # - DELAYED: delivery is more than 48 hours behind. No action is needed
  #   from you; delivery catches up on its own.
  # - ACTION_NEEDED: the last write to your bucket was refused. Fix the
  #   bucket policy or the KMS key policy, then delivery resumes. See
  #   deliveryStateMessage for details.
  # - CANCELLED: the subscription was deleted and no further data is
  #   delivered. Data already delivered stays in your bucket.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAnalytics::DeliveryState, DeliveryState,
    {Active, "ACTIVE", "Data is being delivered normally and your bucket is current."},
    {InitialDelivery, "INITIAL_DELIVERY", "The first fill of the dataset's history is in progress.\ninitialDeliveryProgress reports how many days have been delivered."},
    {Delayed, "DELAYED", "Delivery is more than 48 hours behind. No action is needed from you."},
    {ActionNeeded, "ACTION_NEEDED", "The last write to your bucket was refused. Fix the bucket policy or the\nKMS key policy; deliveryStateMessage explains the refusal."},
    {Cancelled, "CANCELLED", "The subscription was deleted and no further data is delivered."},
  )

  # The lifecycle state of a data subscription.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralAnalytics::DeliveryStatus, DeliveryStatus,
    {Initiated, "Initiated", ""},
    {Pending, "Pending", ""},
    {Created, "Created", ""},
    {CreateFailed, "Create_Failed", ""},
    {Deleted, "Deleted", ""},
    {DeleteFailed, "Delete_Failed", ""},
  )

  class GetDataSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog the subscription belongs to.
    member catalog : ::String, "catalog", required: true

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
    member catalog : ::String, "catalog", required: true

    # **Required.**
    member dataset_name : ::String, "datasetName", required: true

    # **Required.**
    member delivery_method : (AWS::PartnerCentralAnalytics::DeliveryMethod | ::String), "deliveryMethod", converter: AWS::PartnerCentralAnalytics::Converters::DeliveryMethod, required: true

    # **Required.**
    member s3_arn : ::String, "s3Arn", required: true

    # **Required.**
    member kms_key_arn : ::String, "kmsKeyArn", required: true

    # **Required.**
    # When the subscription was created.
    member create_timestamp : ::Time, "createTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The lifecycle state of the subscription.
    member delivery_status : (AWS::PartnerCentralAnalytics::DeliveryStatus | ::String), "deliveryStatus", converter: AWS::PartnerCentralAnalytics::Converters::DeliveryStatus, required: true

    # The extract date through which data has been delivered. Absent until
    # the first successful delivery.
    member delivery_completeness : ::Time, "deliveryCompleteness", converter: AWS::JSON::EpochSecondsConverter

    # Additional detail about the delivery status, when available.
    member delivery_status_message : ::String, "deliveryStatusMessage"

    # When the subscription was deleted. Present only on deleted
    # subscriptions.
    member delete_timestamp : ::Time, "deleteTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The delivery state of the subscription, summarizing whether data is
    # arriving in your bucket as expected. See DeliveryState for what each
    # value means. Absent when the service cannot determine it.
    member delivery_state : (AWS::PartnerCentralAnalytics::DeliveryState | ::String), "deliveryState", converter: AWS::PartnerCentralAnalytics::Converters::DeliveryState

    # The extract date through which data has been delivered to your bucket.
    # Same value as deliveryCompleteness; prefer this member. Absent until
    # the first successful delivery.
    member delivered_through : ::Time, "deliveredThrough", converter: AWS::JSON::EpochSecondsConverter

    # When the most recent delivery cycle finished. Absent until a delivery
    # cycle has finished.
    member last_delivery_time : ::Time, "lastDeliveryTime", converter: AWS::JSON::EpochSecondsConverter

    # A message that explains the delivery state. Present when deliveryState
    # is ACTION_NEEDED, where it describes why the last write to your bucket
    # was refused so you can fix the bucket policy or KMS key.
    member delivery_state_message : ::String, "deliveryStateMessage"

    # How far the first fill of the dataset's history has progressed.
    # Present only when deliveryState is INITIAL_DELIVERY.
    member initial_delivery_progress : AWS::PartnerCentralAnalytics::InitialDeliveryProgress, "initialDeliveryProgress"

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

  # Progress of the initial delivery, which is the first fill of the
  # dataset's history. Present while deliveryState is INITIAL_DELIVERY.
  # Delivery is complete when daysDelivered equals daysTotal.
  class InitialDeliveryProgress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of days of history delivered to your bucket so far. Zero
    # before the first day is delivered.
    member days_delivered : ::Int32, "daysDelivered"

    # The total number of days of history the initial delivery covers, from
    # the dataset's first available date up to the most recent complete day.
    member days_total : ::Int32, "daysTotal"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when an unexpected error occurs while processing the request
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

    # **Required.**
    # The catalog whose subscriptions to list.
    member catalog : ::String, "catalog", required: true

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
    # The data subscriptions owned by the caller, as summaries. Empty when
    # the caller has no subscriptions. Call GetDataSubscription for the full
    # detail of an entry.
    member data_subscriptions : ::Array(AWS::PartnerCentralAnalytics::DataSubscriptionSummary), "dataSubscriptions", required: true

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

    # **Required.**
    # The catalog the subscription belongs to.
    member catalog : ::String, "catalog", required: true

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

  # Thrown when the requested resource does not exist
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
    # The catalog the subscription belongs to.
    member catalog : ::String, "catalog", required: true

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

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling. Reduce your request
  # rate and retry with exponential backoff.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the data subscription to untag.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The catalog the subscription belongs to.
    member catalog : ::String, "catalog", required: true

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
