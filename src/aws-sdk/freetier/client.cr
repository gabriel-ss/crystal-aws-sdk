require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::FreeTier
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSFreeTierService", "freetier", "1.0", config, sdk_id: "FreeTier")
    end

    # Returns a specific activity record that is available to the customer.
    json_operation get_account_activity, "GetAccountActivity", ::AWS::FreeTier::GetAccountActivityRequest, ::AWS::FreeTier::GetAccountActivityResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This returns all of the information related to the state of the
    # account plan related to Free Tier.
    json_operation get_account_plan_state, "GetAccountPlanState", ::AWS::FreeTier::GetAccountPlanStateRequest, ::AWS::FreeTier::GetAccountPlanStateResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of all Free Tier usage objects that match your filters.
    json_operation get_free_tier_usage, "GetFreeTierUsage", ::AWS::FreeTier::GetFreeTierUsageRequest, ::AWS::FreeTier::GetFreeTierUsageResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of activities that are available. This operation
    # supports pagination and filtering by status.
    json_operation list_account_activities, "ListAccountActivities", ::AWS::FreeTier::ListAccountActivitiesRequest, ::AWS::FreeTier::ListAccountActivitiesResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # The account plan type for the Amazon Web Services account.
    json_operation upgrade_account_plan, "UpgradeAccountPlan", ::AWS::FreeTier::UpgradeAccountPlanRequest, ::AWS::FreeTier::UpgradeAccountPlanResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def get_free_tier_usage_pages(input : GetFreeTierUsageRequest) : ::Iterator(GetFreeTierUsageResponse)
      Paginators::GetFreeTierUsage.new(self, input)
    end

    define_kwargs_overload(:get_free_tier_usage_pages, GetFreeTierUsageRequest, ::Iterator(GetFreeTierUsageResponse))

    def get_free_tier_usage_each_item(input : GetFreeTierUsageRequest) : ::Iterator(FreeTierUsage)
      get_free_tier_usage_pages(input).flat_map do |page|
        page.free_tier_usages || ::Array(FreeTierUsage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_free_tier_usage_each_item, GetFreeTierUsageRequest, ::Iterator(FreeTierUsage))

    def list_account_activities_pages(input : ListAccountActivitiesRequest) : ::Iterator(ListAccountActivitiesResponse)
      Paginators::ListAccountActivities.new(self, input)
    end

    define_kwargs_overload(:list_account_activities_pages, ListAccountActivitiesRequest, ::Iterator(ListAccountActivitiesResponse))

    def list_account_activities_each_item(input : ListAccountActivitiesRequest) : ::Iterator(ActivitySummary)
      list_account_activities_pages(input).flat_map do |page|
        page.activities || ::Array(ActivitySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_activities_each_item, ListAccountActivitiesRequest, ::Iterator(ActivitySummary))
    OPERATIONS = {
      {name: :get_account_activity, input: GetAccountActivityRequest, output: GetAccountActivityResponse, kind: :request},
      {name: :get_account_plan_state, input: GetAccountPlanStateRequest, output: GetAccountPlanStateResponse, kind: :request},
      {name: :get_free_tier_usage, input: GetFreeTierUsageRequest, output: GetFreeTierUsageResponse, kind: :request},
      {name: :list_account_activities, input: ListAccountActivitiesRequest, output: ListAccountActivitiesResponse, kind: :request},
      {name: :upgrade_account_plan, input: UpgradeAccountPlanRequest, output: UpgradeAccountPlanResponse, kind: :request},
    }
  end
end
