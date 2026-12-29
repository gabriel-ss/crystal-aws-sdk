require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PricingPlanManager
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have the required permissions to perform this operation.
  # Verify that your IAM policy grants access to this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Determines whether a subscription requires explicit approval before
  # billing starts.
  ::AWS::Core.define_aws_enum(::AWS::PricingPlanManager::ApprovalMode, ApprovalMode,
    {Manual, "MANUAL", ""},
    {Immediate, "IMMEDIATE", ""},
  )

  class ApprovePaidSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the subscription to approve.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The `ETag` value from a previous `GetSubscription` or
    # `ListSubscriptions` response. This ensures you are approving the
    # expected version of the subscription.
    member if_match : ::String, "ifMatch", ignore_serialize: true, required: true, http: {location: :header, wire: "If-Match"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # request is handled only once.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ApprovePaidSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The details of the approved subscription.
    member subscription : AWS::PricingPlanManager::Subscription, "subscription", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "subscription"}

    # **Required.**
    # The updated entity tag for concurrency control.
    member e_tag : ::String, "eTag", ignore_serialize: true, required: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  class AssociateResourcesToSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the subscription to add resources to.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ARNs of the resources to add to the subscription.
    member resource_arns : ::Array(::String), "resourceArns", required: true

    # **Required.**
    # The `ETag` value from a previous `GetSubscription` or
    # `ListSubscriptions` response.
    member if_match : ::String, "ifMatch", ignore_serialize: true, required: true, http: {location: :header, wire: "If-Match"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # request is handled only once.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateResourcesToSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The details of the subscription with the newly added resources.
    member subscription : AWS::PricingPlanManager::Subscription, "subscription", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "subscription"}

    # **Required.**
    # The updated entity tag for concurrency control.
    member e_tag : ::String, "eTag", ignore_serialize: true, required: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  class CancelSubscriptionChangeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the subscription whose pending change you want to cancel.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The `ETag` value from a previous `GetSubscription` or
    # `ListSubscriptions` response.
    member if_match : ::String, "ifMatch", ignore_serialize: true, required: true, http: {location: :header, wire: "If-Match"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # request is handled only once.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelSubscriptionChangeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The details of the subscription with the pending change removed.
    member subscription : AWS::PricingPlanManager::Subscription, "subscription", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "subscription"}

    # **Required.**
    # The updated entity tag for concurrency control.
    member e_tag : ::String, "eTag", ignore_serialize: true, required: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  class CancelSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the subscription to cancel.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The `ETag` value from a previous `GetSubscription` or
    # `ListSubscriptions` response.
    member if_match : ::String, "ifMatch", ignore_serialize: true, required: true, http: {location: :header, wire: "If-Match"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # request is handled only once.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The details of the subscription with the pending cancellation. For
    # active subscriptions, a `scheduledChange` of type `CANCELLATION` is
    # included.
    member subscription : AWS::PricingPlanManager::Subscription, "subscription", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "subscription"}

    # **Required.**
    # The updated entity tag for concurrency control.
    member e_tag : ::String, "eTag", ignore_serialize: true, required: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that has a conflicting state.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. This
  # typically occurs when the `ETag` value in the `If-Match` header does not
  # match the current version of the subscription. Retrieve the latest
  # version and retry.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing plan family to subscribe to, such as `CloudFront`.
    member plan_family : ::String, "planFamily", required: true

    # **Required.**
    # The tier level for the subscription, such as `FREE`, `PRO`,
    # `BUSINESS`, or `PREMIUM`.
    member plan_tier : ::String, "planTier", required: true

    # The usage level within the plan tier. Specify `DEFAULT` for the base
    # configuration, or a higher level if your plan tier supports it.
    member usage_level : ::String, "usageLevel"

    # **Required.**
    # The ARNs of the resources to include in the subscription. Specify one
    # or more supported resources.
    #
    # **Note:**
    #
    # For subscriptions in the CloudFront plan family, the resources must
    # include exactly one Amazon CloudFront distribution and exactly one WAF
    # web ACL. You can also include other supported resources, such as
    # Amazon Route 53 hosted zones and CloudFront KeyValueStores.
    member resource_arns : ::Array(::String), "resourceArns", required: true

    # Determines whether the subscription requires explicit approval before
    # billing starts. Set to `MANUAL` to require a separate
    # `ApprovePaidSubscription` call, or `IMMEDIATE` to activate the
    # subscription right away. For paid tier plans, this defaults to
    # `MANUAL` if not specified. For the `FREE` plan tier, only `IMMEDIATE`
    # is supported, and it is the default.
    member approval_mode : (AWS::PricingPlanManager::ApprovalMode | ::String), "approvalMode", converter: AWS::PricingPlanManager::Converters::ApprovalMode

    # A unique, case-sensitive identifier that you provide to ensure that
    # the request is handled only once. If you send the same request with
    # the same client token, the API returns the original response without
    # creating a duplicate subscription.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The details of the newly created subscription.
    member subscription : AWS::PricingPlanManager::Subscription, "subscription", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "subscription"}

    # **Required.**
    # The entity tag for concurrency control. Use this value in the
    # `If-Match` header for subsequent operations on this subscription.
    member e_tag : ::String, "eTag", ignore_serialize: true, required: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  class DisassociateResourcesFromSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the subscription to remove resources from.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ARNs of the resources to remove from the subscription. For
    # subscriptions in the CloudFront plan family, you cannot remove the
    # required CloudFront distribution or WAF web ACL.
    member resource_arns : ::Array(::String), "resourceArns", required: true

    # **Required.**
    # The `ETag` value from a previous `GetSubscription` or
    # `ListSubscriptions` response.
    member if_match : ::String, "ifMatch", ignore_serialize: true, required: true, http: {location: :header, wire: "If-Match"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # request is handled only once.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisassociateResourcesFromSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The details of the subscription with the specified resources removed.
    member subscription : AWS::PricingPlanManager::Subscription, "subscription", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "subscription"}

    # **Required.**
    # The updated entity tag for concurrency control.
    member e_tag : ::String, "eTag", ignore_serialize: true, required: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  class GetSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the subscription to retrieve.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The details of the requested subscription.
    member subscription : AWS::PricingPlanManager::Subscription, "subscription", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "subscription"}

    # **Required.**
    # The entity tag for concurrency control. Use this value in the
    # `If-Match` header for subsequent operations on this subscription.
    member e_tag : ::String, "eTag", ignore_serialize: true, required: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred on the server. Retry the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListSubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token from a previous `ListSubscriptions` response. If the response
    # included a `nextToken`, there are more results available. Pass this
    # value to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of subscription summaries for the calling account.
    member subscription_summaries : ::Array(AWS::PricingPlanManager::SubscriptionSummary), "subscriptionSummaries", required: true

    # A token that indicates there are more results available. Pass this
    # value in a subsequent `ListSubscriptions` request to retrieve the next
    # page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that was not found.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # The specified subscription was not found. Verify that the ARN is correct
  # and that the subscription belongs to your account.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A pending change on a subscription that takes effect at the end of the
  # current billing period, such as a tier downgrade or cancellation.
  class ScheduledChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of pending change. Possible values are `DOWNGRADE` (a tier
    # change to a lower level) and `CANCELLATION` (subscription
    # termination).
    member change_type : (AWS::PricingPlanManager::ScheduledChangeType | ::String), "changeType", converter: AWS::PricingPlanManager::Converters::ScheduledChangeType, required: true

    # The date and time when the change takes effect, in ISO 8601 format.
    # This value is populated after the change is confirmed by the billing
    # system.
    member effective_date : ::Time, "effectiveDate", converter: AWS::JSON::DateTimeStringConverter

    # For downgrades, the tier level that the subscription will change to.
    # Not present for cancellations.
    member plan_tier : ::String, "planTier"

    # For downgrades, the target usage level after the change takes effect.
    member usage_level : ::String, "usageLevel"

    define_shape_methods
  end

  # The type of pending change on a subscription.
  #
  # Possible values:
  #
  # - `DOWNGRADE` — The subscription tier is being lowered at the end of
  #   the billing period.
  # - `CANCELLATION` — The subscription is being terminated at the end of
  #   the billing period.
  ::AWS::Core.define_aws_enum(::AWS::PricingPlanManager::ScheduledChangeType, ScheduledChangeType,
    {Downgrade, "DOWNGRADE", ""},
    {Cancellation, "CANCELLATION", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request would exceed a service limit. You have reached the maximum
  # number of subscriptions allowed for your account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The status of a flat-rate pricing subscription.
  #
  # Possible values:
  #
  # - `PENDING_APPROVAL` — The subscription was created with manual
  #   approval and is waiting for an `ApprovePaidSubscription` call.
  # - `ACTIVE` — The subscription is active and resources are covered by
  #   flat-rate pricing.
  # - `SYNC_IN_PROGRESS` — A change is being applied to the subscription.
  #   Wait for the operation to complete before making additional changes.
  # - `FAILED` — The subscription encountered an error. Check the
  #   `statusReason` field for details.
  ::AWS::Core.define_aws_enum(::AWS::PricingPlanManager::Status, Status,
    {PendingApproval, "PENDING_APPROVAL", ""},
    {Active, "ACTIVE", ""},
    {SyncInProgress, "SYNC_IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  # The full details of a flat-rate pricing subscription, including its
  # current configuration, status, and associated resources.
  class Subscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies this
    # subscription.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The pricing plan family for the subscription, such as `CloudFront`.
    member plan_family : ::String, "planFamily", required: true

    # **Required.**
    # The current tier level of the pricing plan, such as `FREE`, `PRO`,
    # `BUSINESS`, or `PREMIUM`.
    member plan_tier : ::String, "planTier", required: true

    # **Required.**
    # The current status of the subscription. For the list of possible
    # values, see the `Status` type.
    member status : (AWS::PricingPlanManager::Status | ::String), "status", converter: AWS::PricingPlanManager::Converters::Status, required: true

    # **Required.**
    # The ARNs of the resources covered by this subscription.
    member resource_arns : ::Array(::String), "resourceArns", required: true

    # **Required.**
    # The date and time when the subscription was created, in ISO 8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the subscription was last modified, in ISO 8601
    # format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The usage level within the plan tier. When present, indicates a
    # specific capacity configuration beyond the base tier.
    member usage_level : ::String, "usageLevel"

    # A pending change that will take effect at the end of the current
    # billing period. This field is present only when a downgrade or
    # cancellation is scheduled.
    member scheduled_change : AWS::PricingPlanManager::ScheduledChange, "scheduledChange"

    # A human-readable explanation of the current status, present when
    # additional context is available.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # Summary information for a flat-rate pricing subscription, as returned by
  # list operations.
  class SubscriptionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies this
    # subscription.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The pricing plan family for the subscription, such as `CloudFront`.
    member plan_family : ::String, "planFamily", required: true

    # **Required.**
    # The current tier level of the pricing plan.
    member plan_tier : ::String, "planTier", required: true

    # **Required.**
    # The current status of the subscription.
    member status : (AWS::PricingPlanManager::Status | ::String), "status", converter: AWS::PricingPlanManager::Converters::Status, required: true

    # **Required.**
    # The ARNs of the resources covered by this subscription.
    member resource_arns : ::Array(::String), "resourceArns", required: true

    # **Required.**
    # The date and time when the subscription was created, in ISO 8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the subscription was last modified, in ISO 8601
    # format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The entity tag for concurrency control. Pass this value in the
    # `If-Match` header when making changes to this subscription.
    member e_tag : ::String, "eTag", required: true

    # The usage level within the plan tier.
    member usage_level : ::String, "usageLevel"

    # A pending change that will take effect at the end of the current
    # billing period, if any.
    member scheduled_change : AWS::PricingPlanManager::ScheduledChange, "scheduledChange"

    # A human-readable explanation of the current status, present when
    # additional context is available.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request rate exceeds the allowed limit. Wait briefly and retry the
  # request.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UpdateSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the subscription to update.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The new tier level for the subscription.
    member plan_tier : ::String, "planTier", required: true

    # The usage level within the plan tier. Specify `DEFAULT` for the base
    # configuration. If omitted, the usage level is reset to the default.
    member usage_level : ::String, "usageLevel"

    # **Required.**
    # The `ETag` value from a previous `GetSubscription` or
    # `ListSubscriptions` response. This ensures you are updating the
    # expected version of the subscription.
    member if_match : ::String, "ifMatch", ignore_serialize: true, required: true, http: {location: :header, wire: "If-Match"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # request is handled only once.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The details of the updated subscription. For downgrades, the current
    # tier remains unchanged and a `scheduledChange` indicates the pending
    # change.
    member subscription : AWS::PricingPlanManager::Subscription, "subscription", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "subscription"}

    # **Required.**
    # The updated entity tag for concurrency control.
    member e_tag : ::String, "eTag", ignore_serialize: true, required: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The identifier of the resource that failed validation.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # The request failed a business rule validation. For example, the
  # specified resource might already be associated with another
  # subscription, or the subscription might not be in the required state for
  # this operation.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
