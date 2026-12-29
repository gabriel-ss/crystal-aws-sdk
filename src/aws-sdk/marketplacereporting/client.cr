require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MarketplaceReporting
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("reporting-marketplace", config, signing_name: "aws-marketplace", sdk_id: "Marketplace Reporting")
    end

    # Lists the tags on a data subscription owned by the calling account.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MarketplaceReporting::ListTagsForResourceRequest, ::AWS::MarketplaceReporting::ListTagsForResourceResponse, "POST", "/listTagsForResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Adds or overwrites tags on a data subscription owned by the calling
    # account.
    rest_operation tag_resource, "TagResource", ::AWS::MarketplaceReporting::TagResourceRequest, ::AWS::MarketplaceReporting::TagResourceResponse, "POST", "/tagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Removes the named tag keys from a data subscription owned by the
    # calling account.
    rest_operation untag_resource, "UntagResource", ::AWS::MarketplaceReporting::UntagResourceRequest, ::AWS::MarketplaceReporting::UntagResourceResponse, "POST", "/untagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Generates an embedding URL for an Amazon QuickSight dashboard for an
    # anonymous user.
    #
    # **Note:**
    #
    # This API is available only to Amazon Web Services Organization
    # management accounts or delegated administrators registered for the
    # procurement insights
    # (`procurement-insights.marketplace.amazonaws.com`) feature.
    #
    # The following rules apply to a generated URL:
    #
    # - It contains a temporary bearer token, valid for 5 minutes after it
    #   is generated. Once redeemed within that period, it cannot be re-used
    #   again.
    # - It has a session lifetime of one hour. The 5-minute validity period
    #   runs separately from the session lifetime.
    rest_operation get_buyer_dashboard, "GetBuyerDashboard", ::AWS::MarketplaceReporting::GetBuyerDashboardRequest, ::AWS::MarketplaceReporting::GetBuyerDashboardResponse, "POST", "/getBuyerDashboard",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, UnauthorizedException]

    # Creates a data subscription that delivers a seller dataset to an S3
    # bucket in the caller's AWS account on a schedule. The delivery
    # destination is validated before the subscription is created: the
    # service performs a test write to the bucket as its delivery principal
    # using the supplied KMS key. Subscriptions are immutable; delete and
    # recreate to change one.
    rest_operation create_data_subscription, "CreateDataSubscription", ::AWS::MarketplaceReporting::CreateDataSubscriptionRequest, ::AWS::MarketplaceReporting::CreateDataSubscriptionResponse, "POST", "/createDataSubscription",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, IdempotentParameterMismatchException, InternalServerException, KmsKeyAccessException, S3AccessException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException]

    # Returns the full details of a data subscription owned by the calling
    # account, including its delivery status and how far delivery has
    # progressed.
    rest_operation get_data_subscription, "GetDataSubscription", ::AWS::MarketplaceReporting::GetDataSubscriptionRequest, ::AWS::MarketplaceReporting::GetDataSubscriptionResponse, "POST", "/getDataSubscription",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Deletes a data subscription owned by the calling account. Delivery
    # stops immediately; data already delivered stays in the caller's
    # bucket. Deleting an already-deleted subscription succeeds.
    rest_operation delete_data_subscription, "DeleteDataSubscription", ::AWS::MarketplaceReporting::DeleteDataSubscriptionRequest, ::AWS::MarketplaceReporting::DeleteDataSubscriptionResponse, "POST", "/deleteDataSubscription",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Lists the data subscriptions owned by the calling account. Deleted
    # subscriptions are not listed; use GetDataSubscription to retrieve a
    # deleted subscription by its ARN.
    rest_operation list_data_subscriptions, "ListDataSubscriptions", ::AWS::MarketplaceReporting::ListDataSubscriptionsRequest, ::AWS::MarketplaceReporting::ListDataSubscriptionsResponse, "POST", "/listDataSubscriptions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ThrottlingException, UnauthorizedException]

    def list_data_subscriptions_pages(input : ListDataSubscriptionsRequest) : ::Iterator(ListDataSubscriptionsResponse)
      Paginators::ListDataSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_data_subscriptions_pages, ListDataSubscriptionsRequest, ::Iterator(ListDataSubscriptionsResponse))

    def list_data_subscriptions_each_item(input : ListDataSubscriptionsRequest) : ::Iterator(DataSubscriptionSummary)
      list_data_subscriptions_pages(input).flat_map do |page|
        page.data_subscriptions || ::Array(DataSubscriptionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_subscriptions_each_item, ListDataSubscriptionsRequest, ::Iterator(DataSubscriptionSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_buyer_dashboard, input: GetBuyerDashboardRequest, output: GetBuyerDashboardResponse, kind: :request},
      {name: :create_data_subscription, input: CreateDataSubscriptionRequest, output: CreateDataSubscriptionResponse, kind: :request},
      {name: :get_data_subscription, input: GetDataSubscriptionRequest, output: GetDataSubscriptionResponse, kind: :request},
      {name: :delete_data_subscription, input: DeleteDataSubscriptionRequest, output: DeleteDataSubscriptionResponse, kind: :request},
      {name: :list_data_subscriptions, input: ListDataSubscriptionsRequest, output: ListDataSubscriptionsResponse, kind: :request},
    }
  end
end
