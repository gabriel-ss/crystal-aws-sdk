require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PartnerCentralAnalytics
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("partnercentral-analytics", config, signing_name: "partnercentral", sdk_id: "PartnerCentral Analytics")
    end

    # Lists the tags on a data subscription owned by the calling account.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PartnerCentralAnalytics::ListTagsForResourceRequest, ::AWS::PartnerCentralAnalytics::ListTagsForResourceResponse, "POST", "/ListTagsForResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, TooManyRequestsException]

    # Adds or overwrites tags on a data subscription owned by the calling
    # account.
    rest_operation tag_resource, "TagResource", ::AWS::PartnerCentralAnalytics::TagResourceRequest, ::AWS::PartnerCentralAnalytics::TagResourceResponse, "POST", "/TagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, TooManyRequestsException]

    # Removes the named tag keys from a data subscription owned by the
    # calling account.
    rest_operation untag_resource, "UntagResource", ::AWS::PartnerCentralAnalytics::UntagResourceRequest, ::AWS::PartnerCentralAnalytics::UntagResourceResponse, "POST", "/UntagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, TooManyRequestsException]

    # Creates a data subscription that delivers a partner analytics dataset
    # to an S3 bucket in the caller's AWS account on a schedule. The
    # delivery destination is validated before the subscription is created:
    # the service performs a test write to the bucket as its delivery
    # principal using the supplied KMS key. Subscriptions are immutable;
    # delete and recreate to change one.
    rest_operation create_data_subscription, "CreateDataSubscription", ::AWS::PartnerCentralAnalytics::CreateDataSubscriptionRequest, ::AWS::PartnerCentralAnalytics::CreateDataSubscriptionResponse, "POST", "/CreateDataSubscription",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, IdempotentParameterMismatchException, InternalServerException, KmsKeyAccessException, S3AccessException, ServiceQuotaExceededException, TooManyRequestsException]

    # Returns the full details of a data subscription owned by the calling
    # account, including its delivery status and how far delivery has
    # progressed.
    rest_operation get_data_subscription, "GetDataSubscription", ::AWS::PartnerCentralAnalytics::GetDataSubscriptionRequest, ::AWS::PartnerCentralAnalytics::GetDataSubscriptionResponse, "POST", "/GetDataSubscription",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, TooManyRequestsException]

    # Deletes a data subscription owned by the calling account. Delivery
    # stops immediately; data already delivered stays in the caller's
    # bucket. Deleting an already-deleted subscription succeeds.
    rest_operation delete_data_subscription, "DeleteDataSubscription", ::AWS::PartnerCentralAnalytics::DeleteDataSubscriptionRequest, ::AWS::PartnerCentralAnalytics::DeleteDataSubscriptionResponse, "POST", "/DeleteDataSubscription",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException, TooManyRequestsException]

    # Lists the data subscriptions owned by the calling account in the given
    # catalog. Deleted subscriptions are not listed; use GetDataSubscription
    # to retrieve a deleted subscription by its ARN.
    rest_operation list_data_subscriptions, "ListDataSubscriptions", ::AWS::PartnerCentralAnalytics::ListDataSubscriptionsRequest, ::AWS::PartnerCentralAnalytics::ListDataSubscriptionsResponse, "POST", "/ListDataSubscriptions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, TooManyRequestsException]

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
      {name: :create_data_subscription, input: CreateDataSubscriptionRequest, output: CreateDataSubscriptionResponse, kind: :request},
      {name: :get_data_subscription, input: GetDataSubscriptionRequest, output: GetDataSubscriptionResponse, kind: :request},
      {name: :delete_data_subscription, input: DeleteDataSubscriptionRequest, output: DeleteDataSubscriptionResponse, kind: :request},
      {name: :list_data_subscriptions, input: ListDataSubscriptionsRequest, output: ListDataSubscriptionsResponse, kind: :request},
    }
  end
end
