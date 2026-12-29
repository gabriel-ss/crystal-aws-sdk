require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AppMonetization
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "appmonetization", sdk_id: "AppMonetization")
    end

    private RETRYABLE_ERRORS_ARCHIVEMETRIC                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ARCHIVEMETRIC                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ARCHIVEPLAN                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ARCHIVEPLAN                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELSUBSCRIPTION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELSUBSCRIPTION                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAPP                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAPP                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAPPPAYMENTREGISTRATION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAPPPAYMENTREGISTRATION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEBILLINGPORTALSESSION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEBILLINGPORTALSESSION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMETRIC                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEMETRIC                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEONETIMECHECKOUTSESSION       = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEONETIMECHECKOUTSESSION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEONETIMEPRICE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEONETIMEPRICE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPLAN                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPLAN                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESUBSCRIPTIONCHECKOUTSESSION  = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESUBSCRIPTIONCHECKOUTSESSION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAPP                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAPP                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEONETIMEPRICE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEONETIMEPRICE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETHIRDPARTYCOST               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETETHIRDPARTYCOST              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPP                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPP                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPINFRACOSTSUMMARY             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPINFRACOSTSUMMARY            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPPAYMENTREGISTRATION          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPPAYMENTREGISTRATION         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPREVENUESUMMARY               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPREVENUESUMMARY              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPSUBSCRIPTIONSUMMARY          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPSUBSCRIPTIONSUMMARY         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPUSAGESUMMARY                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPUSAGESUMMARY                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETENTITLEMENTDECISION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETENTITLEMENTDECISION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMETRIC                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMETRIC                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMETRICUSAGE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMETRICUSAGE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETONETIMEPRICE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETONETIMEPRICE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPLAN                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPLAN                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPLANRECOMMENDATION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPLANRECOMMENDATION             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUBSCRIPTION                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSUBSCRIPTION                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUBSCRIPTIONHISTORY             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSUBSCRIPTIONHISTORY            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTHIRDPARTYCOST                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTHIRDPARTYCOST                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAPPS                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAPPS                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMETRICS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMETRICS                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTONETIMEPRICES                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTONETIMEPRICES                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPLANS                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPLANS                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSUBSCRIPTIONS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSUBSCRIPTIONS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTHIRDPARTYCOSTS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTHIRDPARTYCOSTS               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUBLISHDRAFT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUBLISHDRAFT                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTAWSSERVICEEVENT                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTAWSSERVICEEVENT                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTCUSTOMCHARGES                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTCUSTOMCHARGES                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTEVENT                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTEVENT                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTTHIRDPARTYCOST                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTTHIRDPARTYCOST                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAPP                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEAPP                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAPPPAYMENTREGISTRATION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEAPPPAYMENTREGISTRATION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMETRIC                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEMETRIC                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEONETIMEPRICE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEONETIMEPRICE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPLAN                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPLAN                        = ::Set(::String){"ThrottlingException"}
    # Archives a metric, removing its definition from the app's draft
    # configuration. The removal takes effect on the next call to
    # PublishDraft. Already-recorded usage events and usage history are
    # retained; archiving only stops the metric from aggregating further
    # usage. Any plan quota or usage pack keyed to the metric is removed
    # with it. If the metric was published, its metric ID and display name
    # are permanently retired and cannot be reused.
    rest_operation archive_metric, "ArchiveMetric", ::AWS::AppMonetization::ArchiveMetricRequest, ::AWS::AppMonetization::ArchiveMetricResponse, "POST", "/apps/{appId}/metrics/{metricId}/archive", path_shape: "ArchiveMetricRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidConfigurationException, ResourceNotFoundException, RevisionConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ARCHIVEMETRIC, throttling_error_codes: THROTTLING_ERRORS_ARCHIVEMETRIC}

    # Archives a plan, removing it from the app's draft configuration so
    # that it can no longer be subscribed to. The removal takes effect on
    # the next call to PublishDraft. Existing subscriptions to the plan are
    # unaffected, and the plan's display name is freed for reuse. The plan's
    # included quotas are removed with it.
    rest_operation archive_plan, "ArchivePlan", ::AWS::AppMonetization::ArchivePlanRequest, ::AWS::AppMonetization::ArchivePlanResponse, "POST", "/apps/{appId}/plans/{planId}/archive", path_shape: "ArchivePlanRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidConfigurationException, ResourceNotFoundException, RevisionConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ARCHIVEPLAN, throttling_error_codes: THROTTLING_ERRORS_ARCHIVEPLAN}

    # Cancels a user's subscription at the end of the current billing
    # period.
    rest_operation cancel_subscription, "CancelSubscription", ::AWS::AppMonetization::CancelSubscriptionRequest, ::AWS::AppMonetization::CancelSubscriptionResponse, "POST", "/apps/{appId}/subscriptions/{userId}/cancel", path_shape: "CancelSubscriptionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELSUBSCRIPTION, throttling_error_codes: THROTTLING_ERRORS_CANCELSUBSCRIPTION}

    # Creates an app. AWS App Monetization assigns a unique app identifier.
    # This operation is idempotent: a repeated request with the same
    # clientToken returns the app created by the original request.
    rest_operation create_app, "CreateApp", ::AWS::AppMonetization::CreateAppRequest, ::AWS::AppMonetization::CreateAppResponse, "POST", "/apps",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, IdempotencyConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAPP, throttling_error_codes: THROTTLING_ERRORS_CREATEAPP},
      idempotency_token: true

    # Creates a hosted URL that an app owner uses to register payment and
    # tax details.
    rest_operation create_app_payment_registration, "CreateAppPaymentRegistration", ::AWS::AppMonetization::CreateAppPaymentRegistrationRequest, ::AWS::AppMonetization::CreateAppPaymentRegistrationResponse, "POST", "/apps/{appId}/payment", path_shape: "CreateAppPaymentRegistrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAPPPAYMENTREGISTRATION, throttling_error_codes: THROTTLING_ERRORS_CREATEAPPPAYMENTREGISTRATION},
      idempotency_token: true

    # Opens the AWS App Monetization hosted customer billing portal for a
    # user. This operation returns the billing portal URL that your
    # application redirects the user's browser to. No state is persisted.
    rest_operation create_billing_portal_session, "CreateBillingPortalSession", ::AWS::AppMonetization::CreateBillingPortalSessionRequest, ::AWS::AppMonetization::CreateBillingPortalSessionResponse, "POST", "/apps/{appId}/users/{userId}/billing-portal-sessions", path_shape: "CreateBillingPortalSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEBILLINGPORTALSESSION, throttling_error_codes: THROTTLING_ERRORS_CREATEBILLINGPORTALSESSION},
      idempotency_token: true

    # Creates a usage metric definition for an app. A metric beyond the
    # Metrics per app quota is refused with ServiceQuotaExceededException.
    rest_operation create_metric, "CreateMetric", ::AWS::AppMonetization::CreateMetricRequest, ::AWS::AppMonetization::CreateMetricResponse, "POST", "/apps/{appId}/metrics", path_shape: "CreateMetricRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, IdempotencyConflictException, InternalServerException, InvalidConfigurationException, ResourceNotFoundException, RevisionConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMETRIC, throttling_error_codes: THROTTLING_ERRORS_CREATEMETRIC},
      idempotency_token: true

    # Creates a checkout session for a one-time purchase of usage packs or
    # add-ons against the user's current subscription, or against the app
    # when the user has no subscription. A one-time purchase always requires
    # payment, so the response returns a checkout URL and a checkout session
    # identifier. To subscribe a user to a plan or change the user's plan,
    # use CreateSubscriptionCheckoutSession.
    rest_operation create_one_time_checkout_session, "CreateOneTimeCheckoutSession", ::AWS::AppMonetization::CreateOneTimeCheckoutSessionRequest, ::AWS::AppMonetization::CreateOneTimeCheckoutSessionResponse, "POST", "/apps/{appId}/users/{userId}/one-time-checkout-sessions", path_shape: "CreateOneTimeCheckoutSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEONETIMECHECKOUTSESSION, throttling_error_codes: THROTTLING_ERRORS_CREATEONETIMECHECKOUTSESSION},
      idempotency_token: true

    # Creates a one-time price for an app. The one-time price exists on the
    # draft (DRAFT) offering until published.
    rest_operation create_one_time_price, "CreateOneTimePrice", ::AWS::AppMonetization::CreateOneTimePriceRequest, ::AWS::AppMonetization::CreateOneTimePriceResponse, "POST", "/apps/{appId}/one-time-price", path_shape: "CreateOneTimePriceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, IdempotencyConflictException, InternalServerException, InvalidConfigurationException, ResourceNotFoundException, RevisionConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEONETIMEPRICE, throttling_error_codes: THROTTLING_ERRORS_CREATEONETIMEPRICE},
      idempotency_token: true

    # Creates a pricing plan for an app. The plan's identifier is not
    # supplied in the request; AWS App Monetization mints a server-generated
    # planId and returns it on the created plan. The new plan exists on the
    # draft (DRAFT) offering until it is published with PublishDraft.
    rest_operation create_plan, "CreatePlan", ::AWS::AppMonetization::CreatePlanRequest, ::AWS::AppMonetization::CreatePlanResponse, "POST", "/apps/{appId}/plans", path_shape: "CreatePlanRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, IdempotencyConflictException, InternalServerException, InvalidConfigurationException, ResourceNotFoundException, RevisionConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPLAN, throttling_error_codes: THROTTLING_ERRORS_CREATEPLAN},
      idempotency_token: true

    # Subscribes a user to a plan or changes the user's current plan. The
    # response returns exactly one outcome: payment is required (a checkout
    # URL is returned), payment is not required (an effective date is
    # returned), or, when no plan identifier is provided, plan selection is
    # required (the hosted pricing page URL is returned). To make a one-time
    # purchase of usage packs or add-ons, use CreateOneTimeCheckoutSession.
    rest_operation create_subscription_checkout_session, "CreateSubscriptionCheckoutSession", ::AWS::AppMonetization::CreateSubscriptionCheckoutSessionRequest, ::AWS::AppMonetization::CreateSubscriptionCheckoutSessionResponse, "POST", "/apps/{appId}/users/{userId}/checkout-sessions", path_shape: "CreateSubscriptionCheckoutSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESUBSCRIPTIONCHECKOUTSESSION, throttling_error_codes: THROTTLING_ERRORS_CREATESUBSCRIPTIONCHECKOUTSESSION},
      idempotency_token: true

    # Deletes an app. If the app's published offering still has plans or
    # metrics, the request fails with a `ConflictException`. Deleting an app
    # that no longer exists returns a `ResourceNotFoundException`.
    rest_operation delete_app, "DeleteApp", ::AWS::AppMonetization::DeleteAppRequest, ::AWS::AppMonetization::DeleteAppResponse, "DELETE", "/apps/{appId}", path_shape: "DeleteAppRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAPP, throttling_error_codes: THROTTLING_ERRORS_DELETEAPP}

    # Deletes a one-time price from an app. This operation is idempotent.
    rest_operation delete_one_time_price, "DeleteOneTimePrice", ::AWS::AppMonetization::DeleteOneTimePriceRequest, ::AWS::AppMonetization::DeleteOneTimePriceResponse, "DELETE", "/apps/{appId}/one-time-price/{oneTimePriceId}", path_shape: "DeleteOneTimePriceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidConfigurationException, ResourceNotFoundException, RevisionConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEONETIMEPRICE, throttling_error_codes: THROTTLING_ERRORS_DELETEONETIMEPRICE}

    # Removes a third-party cost. This operation is idempotent: removing a
    # cost that is already absent still succeeds. A missing or unauthorized
    # parent app returns a ResourceNotFoundException.
    rest_operation delete_third_party_cost, "DeleteThirdPartyCost", ::AWS::AppMonetization::DeleteThirdPartyCostRequest, ::AWS::AppMonetization::DeleteThirdPartyCostResponse, "DELETE", "/apps/{appId}/third-party-cost/{costId}", path_shape: "DeleteThirdPartyCostRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETHIRDPARTYCOST, throttling_error_codes: THROTTLING_ERRORS_DELETETHIRDPARTYCOST}

    # Returns the details of an app.
    rest_operation get_app, "GetApp", ::AWS::AppMonetization::GetAppRequest, ::AWS::AppMonetization::GetAppResponse, "GET", "/apps/{appId}", path_shape: "GetAppRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPP, throttling_error_codes: THROTTLING_ERRORS_GETAPP}

    # Returns infrastructure cost for an app, grouped by service (the
    # default), user, or time. To use this operation, you must also have
    # permission for ce:GetCostAndUsage on your primary billing view.
    rest_operation get_app_infra_cost_summary, "GetAppInfraCostSummary", ::AWS::AppMonetization::GetAppInfraCostSummaryRequest, ::AWS::AppMonetization::GetAppInfraCostSummaryResponse, "POST", "/apps/{appId}/analytics/infra-cost", path_shape: "GetAppInfraCostSummaryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPINFRACOSTSUMMARY, throttling_error_codes: THROTTLING_ERRORS_GETAPPINFRACOSTSUMMARY}

    # Returns the current payment registration status and seller profile for
    # an app.
    rest_operation get_app_payment_registration, "GetAppPaymentRegistration", ::AWS::AppMonetization::GetAppPaymentRegistrationRequest, ::AWS::AppMonetization::GetAppPaymentRegistrationResponse, "GET", "/apps/{appId}/payment", path_shape: "GetAppPaymentRegistrationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETAPPPAYMENTREGISTRATION, throttling_error_codes: THROTTLING_ERRORS_GETAPPPAYMENTREGISTRATION}

    # Returns billed revenue for an app for a billing period, grouped by
    # plan.
    rest_operation get_app_revenue_summary, "GetAppRevenueSummary", ::AWS::AppMonetization::GetAppRevenueSummaryRequest, ::AWS::AppMonetization::GetAppRevenueSummaryResponse, "POST", "/apps/{appId}/analytics/revenue", path_shape: "GetAppRevenueSummaryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPREVENUESUMMARY, throttling_error_codes: THROTTLING_ERRORS_GETAPPREVENUESUMMARY}

    # Returns subscription counts for an app, grouped by status (the
    # default) or by plan. The summary contains no subscriber personally
    # identifiable information.
    rest_operation get_app_subscription_summary, "GetAppSubscriptionSummary", ::AWS::AppMonetization::GetAppSubscriptionSummaryRequest, ::AWS::AppMonetization::GetAppSubscriptionSummaryResponse, "POST", "/apps/{appId}/analytics/subscription", path_shape: "GetAppSubscriptionSummaryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPSUBSCRIPTIONSUMMARY, throttling_error_codes: THROTTLING_ERRORS_GETAPPSUBSCRIPTIONSUMMARY}

    # Returns usage for an app, grouped by metric (the default), user, or
    # time.
    rest_operation get_app_usage_summary, "GetAppUsageSummary", ::AWS::AppMonetization::GetAppUsageSummaryRequest, ::AWS::AppMonetization::GetAppUsageSummaryResponse, "POST", "/apps/{appId}/analytics/usage", path_shape: "GetAppUsageSummaryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPUSAGESUMMARY, throttling_error_codes: THROTTLING_ERRORS_GETAPPUSAGESUMMARY}

    # Returns an entitlement decision for a user action, indicating whether
    # the action is allowed and why. It takes the pending event's quantity
    # and properties so the check sizes the decision per metric the way
    # PutEvent counts the event: it applies each metric's filter to the
    # properties, counts 1 for a COUNT metric, and reads the summed or maxed
    # field value for a SUM or MAX metric. The decision is DENY when usage
    # already reached the limit, or when folding this event in would push it
    # past (a SUM or COUNT metric adds the increment to current usage, a MAX
    # metric takes the larger of the two). Send the same eventType, quantity
    # and properties you will send on the event: the check applies the rules
    # PutEvent applies to that event. A SUM or MAX metric that reads a
    # property rejects the check with a ValidationException when the
    # property is missing or not a plain decimal, including when properties
    # are omitted or sent as {}; a metric filter matches only properties
    # that are present, so a filtered metric is skipped for an event with no
    # properties, as PutEvent skips it. It is idempotent, and it may create
    # the user's default-plan subscription on first use.
    rest_operation get_entitlement_decision, "GetEntitlementDecision", ::AWS::AppMonetization::GetEntitlementDecisionRequest, ::AWS::AppMonetization::GetEntitlementDecisionResponse, "POST", "/apps/{appId}/entitlements/check", path_shape: "GetEntitlementDecisionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETENTITLEMENTDECISION, throttling_error_codes: THROTTLING_ERRORS_GETENTITLEMENTDECISION}

    # Returns the details of a metric.
    rest_operation get_metric, "GetMetric", ::AWS::AppMonetization::GetMetricRequest, ::AWS::AppMonetization::GetMetricResponse, "GET", "/apps/{appId}/metrics/{metricId}", path_shape: "GetMetricRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMETRIC, throttling_error_codes: THROTTLING_ERRORS_GETMETRIC}

    # Returns a user's raw per-metric usage over a caller-supplied window.
    # Usage is aggregated by event time with each metric's aggregation
    # function: summed or counted, or the largest value for a MAX metric, in
    # the environment the scope selects (the live app or its sandbox). It
    # returns usage only: it does not resolve the user's plan, apply quota,
    # or attribute usage to a plan. Combine it with GetSubscriptionHistory
    # to compute charges for each plan the user was on, or compare it
    # against a plan's allowance to make an entitlement decision.
    #
    # Usage is read at hour resolution: startedAt is floored to its hour and
    # endedAt is rounded up to the next hour boundary, so the window read
    # can be wider than the requested one.
    #
    # Paginated over the app's metric set: one page of per-metric usage per
    # call, continued with nextToken. The window is fixed across a
    # pagination sequence.
    rest_operation get_metric_usage, "GetMetricUsage", ::AWS::AppMonetization::GetMetricUsageRequest, ::AWS::AppMonetization::GetMetricUsageResponse, "GET", "/apps/{appId}/users/{userId}/usage", path_shape: "GetMetricUsageRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMETRICUSAGE, throttling_error_codes: THROTTLING_ERRORS_GETMETRICUSAGE}

    # Returns the details of a one-time price.
    rest_operation get_one_time_price, "GetOneTimePrice", ::AWS::AppMonetization::GetOneTimePriceRequest, ::AWS::AppMonetization::GetOneTimePriceResponse, "GET", "/apps/{appId}/one-time-price/{oneTimePriceId}", path_shape: "GetOneTimePriceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETONETIMEPRICE, throttling_error_codes: THROTTLING_ERRORS_GETONETIMEPRICE}

    # Returns the details of a plan.
    rest_operation get_plan, "GetPlan", ::AWS::AppMonetization::GetPlanRequest, ::AWS::AppMonetization::GetPlanResponse, "GET", "/apps/{appId}/plans/{planId}", path_shape: "GetPlanRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPLAN, throttling_error_codes: THROTTLING_ERRORS_GETPLAN}

    # Returns a recommended pricing model and plan set for an app,
    # calculated from the billable actions, costs, customer types,
    # alternatives and preferences in the request. Built to be called by an
    # agent working with the developer: most inputs are estimates the agent
    # gathers from the app's code and from the developer (who the users are,
    # what an action saves them, what it costs to serve), and each optional
    # member's documentation says what its absence means, so send only the
    # inputs you have a basis for. Stateless: nothing is stored, no app is
    # required, and repeating a request returns the same recommendation
    # unless the service has been updated in between. Every response carries
    # the rendered texts summary and details. Smallest call (MEDIUM
    # confidence):
    # {"segment":"CONSUMER","appType":"DAILY_WORKFLOW","actions":[{"unitCost":0.02,"typicalMonthlyUsage":30,"valuePerUse":0.40}]}.
    rest_operation get_plan_recommendation, "GetPlanRecommendation", ::AWS::AppMonetization::GetPlanRecommendationRequest, ::AWS::AppMonetization::GetPlanRecommendationResponse, "POST", "/plan-recommendation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPLANRECOMMENDATION, throttling_error_codes: THROTTLING_ERRORS_GETPLANRECOMMENDATION}

    # Returns a user's current subscription and any pending change.
    rest_operation get_subscription, "GetSubscription", ::AWS::AppMonetization::GetSubscriptionRequest, ::AWS::AppMonetization::GetSubscriptionResponse, "GET", "/apps/{appId}/subscriptions/{userId}", path_shape: "GetSubscriptionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSUBSCRIPTION, throttling_error_codes: THROTTLING_ERRORS_GETSUBSCRIPTION}

    # Returns the historical subscription records for a user. We recommend
    # using pagination to ensure that the operation returns quickly and
    # successfully.
    rest_operation get_subscription_history, "GetSubscriptionHistory", ::AWS::AppMonetization::GetSubscriptionHistoryRequest, ::AWS::AppMonetization::GetSubscriptionHistoryResponse, "GET", "/apps/{appId}/subscriptions/{userId}/history", path_shape: "GetSubscriptionHistoryRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSUBSCRIPTIONHISTORY, throttling_error_codes: THROTTLING_ERRORS_GETSUBSCRIPTIONHISTORY}

    # Returns a single third-party cost by its identifier. An unknown cost
    # identifier returns a ResourceNotFoundException.
    rest_operation get_third_party_cost, "GetThirdPartyCost", ::AWS::AppMonetization::GetThirdPartyCostRequest, ::AWS::AppMonetization::GetThirdPartyCostResponse, "GET", "/apps/{appId}/third-party-cost/{costId}", path_shape: "GetThirdPartyCostRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTHIRDPARTYCOST, throttling_error_codes: THROTTLING_ERRORS_GETTHIRDPARTYCOST}

    # Returns the apps owned by the caller. We recommend using pagination to
    # ensure that the operation returns quickly and successfully.
    rest_operation list_apps, "ListApps", ::AWS::AppMonetization::ListAppsRequest, ::AWS::AppMonetization::ListAppsResponse, "GET", "/apps",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAPPS, throttling_error_codes: THROTTLING_ERRORS_LISTAPPS}

    # Returns the metrics for an app. Returns a paginated list; we recommend
    # using pagination to ensure that the operation returns quickly and
    # successfully.
    rest_operation list_metrics, "ListMetrics", ::AWS::AppMonetization::ListMetricsRequest, ::AWS::AppMonetization::ListMetricsResponse, "GET", "/apps/{appId}/metrics", path_shape: "ListMetricsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMETRICS, throttling_error_codes: THROTTLING_ERRORS_LISTMETRICS}

    # Lists the one-time prices for an app. Returns a paginated list; use
    # the nextToken value to retrieve additional pages.
    rest_operation list_one_time_prices, "ListOneTimePrices", ::AWS::AppMonetization::ListOneTimePricesRequest, ::AWS::AppMonetization::ListOneTimePricesResponse, "GET", "/apps/{appId}/one-time-price", path_shape: "ListOneTimePricesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTONETIMEPRICES, throttling_error_codes: THROTTLING_ERRORS_LISTONETIMEPRICES}

    # Returns the plans for an app. We recommend using pagination to ensure
    # that the operation returns quickly and successfully.
    rest_operation list_plans, "ListPlans", ::AWS::AppMonetization::ListPlansRequest, ::AWS::AppMonetization::ListPlansResponse, "GET", "/apps/{appId}/plans", path_shape: "ListPlansRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPLANS, throttling_error_codes: THROTTLING_ERRORS_LISTPLANS}

    # Returns the subscriptions for an app. We recommend using pagination to
    # ensure that the operation returns quickly and successfully.
    rest_operation list_subscriptions, "ListSubscriptions", ::AWS::AppMonetization::ListSubscriptionsRequest, ::AWS::AppMonetization::ListSubscriptionsResponse, "GET", "/apps/{appId}/subscriptions", path_shape: "ListSubscriptionsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSUBSCRIPTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTSUBSCRIPTIONS}

    # Lists the tags on an app, pricing plan, billing metric or one-time
    # price.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AppMonetization::ListTagsForResourceRequest, ::AWS::AppMonetization::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Returns the third-party costs for an app. To calculate a total, sum
    # the amount of the returned items; the costs are not prorated. Returns
    # a paginated list; we recommend using pagination to ensure that the
    # operation returns quickly and successfully.
    rest_operation list_third_party_costs, "ListThirdPartyCosts", ::AWS::AppMonetization::ListThirdPartyCostsRequest, ::AWS::AppMonetization::ListThirdPartyCostsResponse, "GET", "/apps/{appId}/third-party-cost", path_shape: "ListThirdPartyCostsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTHIRDPARTYCOSTS, throttling_error_codes: THROTTLING_ERRORS_LISTTHIRDPARTYCOSTS}

    # Publishes the app's current draft configuration to live in a single
    # atomic operation. The published configuration includes all plans,
    # metrics, capabilities, usage packs, add-ons, and free trials. A draft
    # with more plans than the Published plans per app quota allows is
    # refused with ServiceQuotaExceededException.
    rest_operation publish_draft, "PublishDraft", ::AWS::AppMonetization::PublishDraftRequest, ::AWS::AppMonetization::PublishDraftResponse, "POST", "/apps/{appId}/publish", path_shape: "PublishDraftRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidConfigurationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUBLISHDRAFT, throttling_error_codes: THROTTLING_ERRORS_PUBLISHDRAFT}

    # Records an AWS service usage event for cost attribution. The event is
    # accepted and processed asynchronously.
    rest_operation put_aws_service_event, "PutAwsServiceEvent", ::AWS::AppMonetization::PutAwsServiceEventRequest, ::AWS::AppMonetization::PutAwsServiceEventResponse, "POST", "/apps/{appId}/service-events", path_shape: "PutAwsServiceEventRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTAWSSERVICEEVENT, throttling_error_codes: THROTTLING_ERRORS_PUTAWSSERVICEEVENT},
      idempotency_token: true

    # Adds charges that you compute to the end user's next subscription
    # invoice. The charges go to the billing period of the user's current
    # subscription that contains the current time. You don't specify a
    # period.
    #
    # Each charge has a `chargeId` that you choose. If you submit a
    # `chargeId` again in the same billing period, the existing charge is
    # replaced instead of added again. A `chargeId` belongs to the first
    # billing period that accepts it, so use a value that is unique for this
    # user across all billing periods, such as a UUID or your own invoice
    # line ID.
    #
    # The request succeeds or fails as a whole: either every charge is
    # accepted or none is. A successful response means that every charge was
    # accepted.
    #
    # If you submit a `chargeId` after its billing period has ended, the
    # request fails with a `ConflictException`. The charge is already
    # recorded. Don't submit it again under a new `chargeId`, because that
    # bills it twice.
    #
    # A billing period holds at most 100 `chargeId` values for each user. If
    # a request would exceed 100, it fails with a
    # `ServiceQuotaExceededException`. Submitting a `chargeId` that is
    # already in the period doesn't count toward the limit.
    rest_operation put_custom_charges, "PutCustomCharges", ::AWS::AppMonetization::PutCustomChargesRequest, ::AWS::AppMonetization::PutCustomChargesResponse, "PUT", "/apps/{appId}/users/{userId}/custom-charges", path_shape: "PutCustomChargesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTCUSTOMCHARGES, throttling_error_codes: THROTTLING_ERRORS_PUTCUSTOMCHARGES}

    # Records a usage event for a user of an app. Usage events are the raw
    # input that metrics aggregate.
    rest_operation put_event, "PutEvent", ::AWS::AppMonetization::PutEventRequest, ::AWS::AppMonetization::PutEventResponse, "POST", "/apps/{appId}/events", path_shape: "PutEventRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTEVENT, throttling_error_codes: THROTTLING_ERRORS_PUTEVENT},
      idempotency_token: true

    # Adds or updates a seller-declared third-party (non-AWS) monthly cost
    # for an app. Omit the cost identifier to create a new cost, or supply
    # an existing cost identifier to update it in place. The amount is a
    # flat monthly value, and currency defaults to USD when omitted.
    rest_operation put_third_party_cost, "PutThirdPartyCost", ::AWS::AppMonetization::PutThirdPartyCostRequest, ::AWS::AppMonetization::PutThirdPartyCostResponse, "POST", "/apps/{appId}/third-party-cost", path_shape: "PutThirdPartyCostRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTTHIRDPARTYCOST, throttling_error_codes: THROTTLING_ERRORS_PUTTHIRDPARTYCOST},
      idempotency_token: true

    # Adds or overwrites tags on an app, pricing plan, billing metric or
    # one-time price.
    rest_operation tag_resource, "TagResource", ::AWS::AppMonetization::TagResourceRequest, ::AWS::AppMonetization::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from an app, pricing plan, billing metric or one-time
    # price.
    rest_operation untag_resource, "UntagResource", ::AWS::AppMonetization::UntagResourceRequest, ::AWS::AppMonetization::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates an existing app. This operation is idempotent.
    rest_operation update_app, "UpdateApp", ::AWS::AppMonetization::UpdateAppRequest, ::AWS::AppMonetization::UpdateAppResponse, "PUT", "/apps/{appId}", path_shape: "UpdateAppRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEAPP, throttling_error_codes: THROTTLING_ERRORS_UPDATEAPP}

    # Updates the payment and tax details on an app's payment registration.
    rest_operation update_app_payment_registration, "UpdateAppPaymentRegistration", ::AWS::AppMonetization::UpdateAppPaymentRegistrationRequest, ::AWS::AppMonetization::UpdateAppPaymentRegistrationResponse, "PATCH", "/apps/{appId}/payment", path_shape: "UpdateAppPaymentRegistrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEAPPPAYMENTREGISTRATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEAPPPAYMENTREGISTRATION}

    # Updates an existing metric. Only a draft metric, one that has never
    # been published, can be modified. After a metric is published, every
    # field is frozen and any update is rejected with a ConflictException.
    # To change a published metric, archive it and create a new metric.
    rest_operation update_metric, "UpdateMetric", ::AWS::AppMonetization::UpdateMetricRequest, ::AWS::AppMonetization::UpdateMetricResponse, "PUT", "/apps/{appId}/metrics/{metricId}", path_shape: "UpdateMetricRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidConfigurationException, ResourceNotFoundException, RevisionConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMETRIC, throttling_error_codes: THROTTLING_ERRORS_UPDATEMETRIC}

    # Updates the definition of a one-time price. This operation is
    # idempotent.
    rest_operation update_one_time_price, "UpdateOneTimePrice", ::AWS::AppMonetization::UpdateOneTimePriceRequest, ::AWS::AppMonetization::UpdateOneTimePriceResponse, "PUT", "/apps/{appId}/one-time-price/{oneTimePriceId}", path_shape: "UpdateOneTimePriceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, IdempotencyConflictException, InternalServerException, InvalidConfigurationException, ResourceNotFoundException, RevisionConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEONETIMEPRICE, throttling_error_codes: THROTTLING_ERRORS_UPDATEONETIMEPRICE},
      idempotency_token: true

    # Updates an existing plan. Only a draft plan, one that has never been
    # published, can be modified. After a plan is published, all of its
    # fields are frozen and any update is rejected with a ConflictException.
    # To change the terms of a published plan, archive it and create a new
    # plan.
    rest_operation update_plan, "UpdatePlan", ::AWS::AppMonetization::UpdatePlanRequest, ::AWS::AppMonetization::UpdatePlanResponse, "PUT", "/apps/{appId}/plans/{planId}", path_shape: "UpdatePlanRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidConfigurationException, ResourceNotFoundException, RevisionConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPLAN, throttling_error_codes: THROTTLING_ERRORS_UPDATEPLAN}

    def get_metric_usage_pages(input : GetMetricUsageRequest) : ::Iterator(GetMetricUsageResponse)
      Paginators::GetMetricUsage.new(self, input)
    end

    define_kwargs_overload(:get_metric_usage_pages, GetMetricUsageRequest, ::Iterator(GetMetricUsageResponse))

    def get_metric_usage_each_item(input : GetMetricUsageRequest) : ::Iterator(MetricUsage)
      get_metric_usage_pages(input).flat_map do |page|
        page.usage || ::Array(MetricUsage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_metric_usage_each_item, GetMetricUsageRequest, ::Iterator(MetricUsage))

    def get_subscription_history_pages(input : GetSubscriptionHistoryRequest) : ::Iterator(GetSubscriptionHistoryResponse)
      Paginators::GetSubscriptionHistory.new(self, input)
    end

    define_kwargs_overload(:get_subscription_history_pages, GetSubscriptionHistoryRequest, ::Iterator(GetSubscriptionHistoryResponse))

    def get_subscription_history_each_item(input : GetSubscriptionHistoryRequest) : ::Iterator(Subscription)
      get_subscription_history_pages(input).flat_map do |page|
        page.items || ::Array(Subscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_subscription_history_each_item, GetSubscriptionHistoryRequest, ::Iterator(Subscription))

    def list_apps_pages(input : ListAppsRequest) : ::Iterator(ListAppsResponse)
      Paginators::ListApps.new(self, input)
    end

    define_kwargs_overload(:list_apps_pages, ListAppsRequest, ::Iterator(ListAppsResponse))

    def list_apps_each_item(input : ListAppsRequest) : ::Iterator(App)
      list_apps_pages(input).flat_map do |page|
        page.apps || ::Array(App?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_apps_each_item, ListAppsRequest, ::Iterator(App))

    def list_metrics_pages(input : ListMetricsRequest) : ::Iterator(ListMetricsResponse)
      Paginators::ListMetrics.new(self, input)
    end

    define_kwargs_overload(:list_metrics_pages, ListMetricsRequest, ::Iterator(ListMetricsResponse))

    def list_metrics_each_item(input : ListMetricsRequest) : ::Iterator(Metric)
      list_metrics_pages(input).flat_map do |page|
        page.metrics || ::Array(Metric?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_metrics_each_item, ListMetricsRequest, ::Iterator(Metric))

    def list_one_time_prices_pages(input : ListOneTimePricesRequest) : ::Iterator(ListOneTimePricesResponse)
      Paginators::ListOneTimePrices.new(self, input)
    end

    define_kwargs_overload(:list_one_time_prices_pages, ListOneTimePricesRequest, ::Iterator(ListOneTimePricesResponse))

    def list_one_time_prices_each_item(input : ListOneTimePricesRequest) : ::Iterator(OneTimePrice)
      list_one_time_prices_pages(input).flat_map do |page|
        page.one_time_prices || ::Array(OneTimePrice?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_one_time_prices_each_item, ListOneTimePricesRequest, ::Iterator(OneTimePrice))

    def list_plans_pages(input : ListPlansRequest) : ::Iterator(ListPlansResponse)
      Paginators::ListPlans.new(self, input)
    end

    define_kwargs_overload(:list_plans_pages, ListPlansRequest, ::Iterator(ListPlansResponse))

    def list_plans_each_item(input : ListPlansRequest) : ::Iterator(Plan)
      list_plans_pages(input).flat_map do |page|
        page.plans || ::Array(Plan?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_plans_each_item, ListPlansRequest, ::Iterator(Plan))

    def list_subscriptions_pages(input : ListSubscriptionsRequest) : ::Iterator(ListSubscriptionsResponse)
      Paginators::ListSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_subscriptions_pages, ListSubscriptionsRequest, ::Iterator(ListSubscriptionsResponse))

    def list_subscriptions_each_item(input : ListSubscriptionsRequest) : ::Iterator(SubscriptionSummary)
      list_subscriptions_pages(input).flat_map do |page|
        page.items || ::Array(SubscriptionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscriptions_each_item, ListSubscriptionsRequest, ::Iterator(SubscriptionSummary))

    def list_third_party_costs_pages(input : ListThirdPartyCostsRequest) : ::Iterator(ListThirdPartyCostsResponse)
      Paginators::ListThirdPartyCosts.new(self, input)
    end

    define_kwargs_overload(:list_third_party_costs_pages, ListThirdPartyCostsRequest, ::Iterator(ListThirdPartyCostsResponse))

    def list_third_party_costs_each_item(input : ListThirdPartyCostsRequest) : ::Iterator(ThirdPartyCostItem)
      list_third_party_costs_pages(input).flat_map do |page|
        page.items || ::Array(ThirdPartyCostItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_third_party_costs_each_item, ListThirdPartyCostsRequest, ::Iterator(ThirdPartyCostItem))
    OPERATIONS = {
      {name: :archive_metric, input: ArchiveMetricRequest, output: ArchiveMetricResponse, kind: :request},
      {name: :archive_plan, input: ArchivePlanRequest, output: ArchivePlanResponse, kind: :request},
      {name: :cancel_subscription, input: CancelSubscriptionRequest, output: CancelSubscriptionResponse, kind: :request},
      {name: :create_app, input: CreateAppRequest, output: CreateAppResponse, kind: :request},
      {name: :create_app_payment_registration, input: CreateAppPaymentRegistrationRequest, output: CreateAppPaymentRegistrationResponse, kind: :request},
      {name: :create_billing_portal_session, input: CreateBillingPortalSessionRequest, output: CreateBillingPortalSessionResponse, kind: :request},
      {name: :create_metric, input: CreateMetricRequest, output: CreateMetricResponse, kind: :request},
      {name: :create_one_time_checkout_session, input: CreateOneTimeCheckoutSessionRequest, output: CreateOneTimeCheckoutSessionResponse, kind: :request},
      {name: :create_one_time_price, input: CreateOneTimePriceRequest, output: CreateOneTimePriceResponse, kind: :request},
      {name: :create_plan, input: CreatePlanRequest, output: CreatePlanResponse, kind: :request},
      {name: :create_subscription_checkout_session, input: CreateSubscriptionCheckoutSessionRequest, output: CreateSubscriptionCheckoutSessionResponse, kind: :request},
      {name: :delete_app, input: DeleteAppRequest, output: DeleteAppResponse, kind: :request},
      {name: :delete_one_time_price, input: DeleteOneTimePriceRequest, output: DeleteOneTimePriceResponse, kind: :request},
      {name: :delete_third_party_cost, input: DeleteThirdPartyCostRequest, output: DeleteThirdPartyCostResponse, kind: :request},
      {name: :get_app, input: GetAppRequest, output: GetAppResponse, kind: :request},
      {name: :get_app_infra_cost_summary, input: GetAppInfraCostSummaryRequest, output: GetAppInfraCostSummaryResponse, kind: :request},
      {name: :get_app_payment_registration, input: GetAppPaymentRegistrationRequest, output: GetAppPaymentRegistrationResponse, kind: :request},
      {name: :get_app_revenue_summary, input: GetAppRevenueSummaryRequest, output: GetAppRevenueSummaryResponse, kind: :request},
      {name: :get_app_subscription_summary, input: GetAppSubscriptionSummaryRequest, output: GetAppSubscriptionSummaryResponse, kind: :request},
      {name: :get_app_usage_summary, input: GetAppUsageSummaryRequest, output: GetAppUsageSummaryResponse, kind: :request},
      {name: :get_entitlement_decision, input: GetEntitlementDecisionRequest, output: GetEntitlementDecisionResponse, kind: :request},
      {name: :get_metric, input: GetMetricRequest, output: GetMetricResponse, kind: :request},
      {name: :get_metric_usage, input: GetMetricUsageRequest, output: GetMetricUsageResponse, kind: :request},
      {name: :get_one_time_price, input: GetOneTimePriceRequest, output: GetOneTimePriceResponse, kind: :request},
      {name: :get_plan, input: GetPlanRequest, output: GetPlanResponse, kind: :request},
      {name: :get_plan_recommendation, input: GetPlanRecommendationRequest, output: GetPlanRecommendationResponse, kind: :request},
      {name: :get_subscription, input: GetSubscriptionRequest, output: GetSubscriptionResponse, kind: :request},
      {name: :get_subscription_history, input: GetSubscriptionHistoryRequest, output: GetSubscriptionHistoryResponse, kind: :request},
      {name: :get_third_party_cost, input: GetThirdPartyCostRequest, output: GetThirdPartyCostResponse, kind: :request},
      {name: :list_apps, input: ListAppsRequest, output: ListAppsResponse, kind: :request},
      {name: :list_metrics, input: ListMetricsRequest, output: ListMetricsResponse, kind: :request},
      {name: :list_one_time_prices, input: ListOneTimePricesRequest, output: ListOneTimePricesResponse, kind: :request},
      {name: :list_plans, input: ListPlansRequest, output: ListPlansResponse, kind: :request},
      {name: :list_subscriptions, input: ListSubscriptionsRequest, output: ListSubscriptionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_third_party_costs, input: ListThirdPartyCostsRequest, output: ListThirdPartyCostsResponse, kind: :request},
      {name: :publish_draft, input: PublishDraftRequest, output: PublishDraftResponse, kind: :request},
      {name: :put_aws_service_event, input: PutAwsServiceEventRequest, output: PutAwsServiceEventResponse, kind: :request},
      {name: :put_custom_charges, input: PutCustomChargesRequest, output: PutCustomChargesResponse, kind: :request},
      {name: :put_event, input: PutEventRequest, output: PutEventResponse, kind: :request},
      {name: :put_third_party_cost, input: PutThirdPartyCostRequest, output: PutThirdPartyCostResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_app, input: UpdateAppRequest, output: UpdateAppResponse, kind: :request},
      {name: :update_app_payment_registration, input: UpdateAppPaymentRegistrationRequest, output: UpdateAppPaymentRegistrationResponse, kind: :request},
      {name: :update_metric, input: UpdateMetricRequest, output: UpdateMetricResponse, kind: :request},
      {name: :update_one_time_price, input: UpdateOneTimePriceRequest, output: UpdateOneTimePriceResponse, kind: :request},
      {name: :update_plan, input: UpdatePlanRequest, output: UpdatePlanResponse, kind: :request},
    }
  end
end
