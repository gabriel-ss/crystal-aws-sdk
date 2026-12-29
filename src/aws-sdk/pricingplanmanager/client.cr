require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PricingPlanManager
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "pricingplanmanager", sdk_id: "Pricing Plan Manager")
    end

    # Approves a subscription that is in `PENDING_APPROVAL` status,
    # activating it and starting billing.
    #
    # **Note:**
    #
    # This operation requires the current `ETag` value for concurrency
    # control. Retrieve it from a previous `GetSubscription` or
    # `ListSubscriptions` response.
    rest_operation approve_paid_subscription, "ApprovePaidSubscription", ::AWS::PricingPlanManager::ApprovePaidSubscriptionRequest, ::AWS::PricingPlanManager::ApprovePaidSubscriptionResponse, "POST", "/v1/ApprovePaidSubscription", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Adds one or more resources to an existing subscription. The
    # subscription must be in an active state that is not pending other
    # changes.
    #
    # **Note:**
    #
    # For subscriptions in the CloudFront plan family, the associated
    # resources must include exactly one Amazon CloudFront distribution and
    # one WAF web ACL. You can also include other supported resources, such
    # as Amazon Route 53 hosted zones, and CloudFront KeyValueStores.
    rest_operation associate_resources_to_subscription, "AssociateResourcesToSubscription", ::AWS::PricingPlanManager::AssociateResourcesToSubscriptionRequest, ::AWS::PricingPlanManager::AssociateResourcesToSubscriptionResponse, "POST", "/v1/AssociateResourcesToSubscription", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Cancels a flat-rate pricing subscription.
    #
    # **Note:**
    #
    # For active subscriptions, the cancellation is scheduled to take effect
    # at the end of the current billing period. The subscription remains
    # active until that date. To revert a pending cancellation, use
    # `CancelSubscriptionChange`.
    #
    # For subscriptions in `PENDING_APPROVAL` status, the subscription is
    # deleted immediately without scheduling.
    rest_operation cancel_subscription, "CancelSubscription", ::AWS::PricingPlanManager::CancelSubscriptionRequest, ::AWS::PricingPlanManager::CancelSubscriptionResponse, "POST", "/v1/CancelSubscription", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Cancels a pending scheduled change on a subscription, such as a
    # pending downgrade or cancellation. The subscription returns to its
    # state before the change was scheduled.
    #
    # **Note:**
    #
    # You cannot cancel a scheduled change close to its effective date. If
    # the change is within the processing window, this operation returns an
    # error.
    rest_operation cancel_subscription_change, "CancelSubscriptionChange", ::AWS::PricingPlanManager::CancelSubscriptionChangeRequest, ::AWS::PricingPlanManager::CancelSubscriptionChangeResponse, "POST", "/v1/CancelSubscriptionChange", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a flat-rate pricing subscription for the specified resources.
    #
    # **Note:**
    #
    # When `approvalMode` is set to `MANUAL`, paid-tier subscriptions are
    # created in `PENDING_APPROVAL` status and require a separate
    # `ApprovePaidSubscription` call before billing starts. Free-tier
    # subscriptions are always activated immediately regardless of approval
    # mode.
    #
    # When `approvalMode` is set to `IMMEDIATE` or is not specified, the
    # subscription is activated immediately.
    rest_operation create_subscription, "CreateSubscription", ::AWS::PricingPlanManager::CreateSubscriptionRequest, ::AWS::PricingPlanManager::CreateSubscriptionResponse, "POST", "/v1/CreateSubscription", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Removes one or more resources from an existing subscription.
    #
    # **Note:**
    #
    # For subscriptions in the CloudFront plan family, the associated
    # resources must always include exactly one Amazon CloudFront
    # distribution and exactly one WAF web ACL. You cannot remove these
    # required resources.
    rest_operation disassociate_resources_from_subscription, "DisassociateResourcesFromSubscription", ::AWS::PricingPlanManager::DisassociateResourcesFromSubscriptionRequest, ::AWS::PricingPlanManager::DisassociateResourcesFromSubscriptionResponse, "POST", "/v1/DisassociateResourcesFromSubscription", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Returns the details of a flat-rate pricing subscription, including its
    # current status, associated resources, and any pending scheduled
    # changes.
    rest_operation get_subscription, "GetSubscription", ::AWS::PricingPlanManager::GetSubscriptionRequest, ::AWS::PricingPlanManager::GetSubscriptionResponse, "POST", "/v1/GetSubscription", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a summary of all flat-rate pricing subscriptions in the
    # calling account.
    rest_operation list_subscriptions, "ListSubscriptions", ::AWS::PricingPlanManager::ListSubscriptionsRequest, ::AWS::PricingPlanManager::ListSubscriptionsResponse, "POST", "/v1/ListSubscriptions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Changes the plan tier of an existing subscription.
    #
    # **Note:**
    #
    # Upgrades take effect immediately. Downgrades are scheduled and the
    # current tier remains unchanged until the end of the billing cycle
    # (calendar month). You cannot update a subscription while a scheduled
    # change is pending. To make a new change, first cancel the pending
    # change using `CancelSubscriptionChange`.
    #
    # This operation replaces the plan tier value. If you omit the optional
    # `usageLevel` field, it is reset to the default.
    rest_operation update_subscription, "UpdateSubscription", ::AWS::PricingPlanManager::UpdateSubscriptionRequest, ::AWS::PricingPlanManager::UpdateSubscriptionResponse, "POST", "/v1/UpdateSubscription", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    def list_subscriptions_pages(input : ListSubscriptionsRequest) : ::Iterator(ListSubscriptionsResponse)
      Paginators::ListSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_subscriptions_pages, ListSubscriptionsRequest, ::Iterator(ListSubscriptionsResponse))

    def list_subscriptions_each_item(input : ListSubscriptionsRequest) : ::Iterator(SubscriptionSummary)
      list_subscriptions_pages(input).flat_map do |page|
        page.subscription_summaries || ::Array(SubscriptionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscriptions_each_item, ListSubscriptionsRequest, ::Iterator(SubscriptionSummary))
    OPERATIONS = {
      {name: :approve_paid_subscription, input: ApprovePaidSubscriptionRequest, output: ApprovePaidSubscriptionResponse, kind: :request},
      {name: :associate_resources_to_subscription, input: AssociateResourcesToSubscriptionRequest, output: AssociateResourcesToSubscriptionResponse, kind: :request},
      {name: :cancel_subscription, input: CancelSubscriptionRequest, output: CancelSubscriptionResponse, kind: :request},
      {name: :cancel_subscription_change, input: CancelSubscriptionChangeRequest, output: CancelSubscriptionChangeResponse, kind: :request},
      {name: :create_subscription, input: CreateSubscriptionRequest, output: CreateSubscriptionResponse, kind: :request},
      {name: :disassociate_resources_from_subscription, input: DisassociateResourcesFromSubscriptionRequest, output: DisassociateResourcesFromSubscriptionResponse, kind: :request},
      {name: :get_subscription, input: GetSubscriptionRequest, output: GetSubscriptionResponse, kind: :request},
      {name: :list_subscriptions, input: ListSubscriptionsRequest, output: ListSubscriptionsResponse, kind: :request},
      {name: :update_subscription, input: UpdateSubscriptionRequest, output: UpdateSubscriptionResponse, kind: :request},
    }
  end
end
