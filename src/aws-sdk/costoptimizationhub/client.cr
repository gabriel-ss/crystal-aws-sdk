require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CostOptimizationHub
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("CostOptimizationHubService", "cost-optimization-hub", "1.0", config, sdk_id: "Cost Optimization Hub")
    end

    # Returns a set of preferences for an account in order to add
    # account-specific preferences into the service. These preferences
    # impact how the savings associated with recommendations are
    # presented—estimated savings after discounts or estimated savings
    # before discounts, for example.
    json_operation get_preferences, "GetPreferences", ::AWS::CostOptimizationHub::GetPreferencesRequest, ::AWS::CostOptimizationHub::GetPreferencesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns both the current and recommended resource configuration and
    # the estimated cost impact for a recommendation.
    #
    # The `recommendationId` is only valid for up to a maximum of 24 hours
    # as recommendations are refreshed daily. To retrieve the
    # `recommendationId`, use the `ListRecommendations` API.
    json_operation get_recommendation, "GetRecommendation", ::AWS::CostOptimizationHub::GetRecommendationRequest, ::AWS::CostOptimizationHub::GetRecommendationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns cost efficiency metrics aggregated over time and optionally
    # grouped by a specified dimension. The metrics provide insights into
    # your cost optimization progress by tracking estimated savings,
    # spending, and measures how effectively you're optimizing your Cloud
    # resources.
    #
    # The operation supports both daily and monthly time granularities and
    # allows grouping results by account ID, Amazon Web Services Region.
    # Results are returned as time-series data, enabling you to analyze
    # trends in your cost optimization performance over the specified time
    # period.
    json_operation list_efficiency_metrics, "ListEfficiencyMetrics", ::AWS::CostOptimizationHub::ListEfficiencyMetricsRequest, ::AWS::CostOptimizationHub::ListEfficiencyMetricsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the enrollment status for an account. It can also return the
    # list of accounts that are enrolled under the organization.
    json_operation list_enrollment_statuses, "ListEnrollmentStatuses", ::AWS::CostOptimizationHub::ListEnrollmentStatusesRequest, ::AWS::CostOptimizationHub::ListEnrollmentStatusesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of recommendations.
    json_operation list_recommendations, "ListRecommendations", ::AWS::CostOptimizationHub::ListRecommendationsRequest, ::AWS::CostOptimizationHub::ListRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a concise representation of savings estimates for resources.
    # Also returns de-duped savings across different types of
    # recommendations.
    #
    # **Note:**
    #
    # The following filters are not supported for this API:
    # `recommendationIds`, `resourceArns`, and `resourceIds`.
    json_operation list_recommendation_summaries, "ListRecommendationSummaries", ::AWS::CostOptimizationHub::ListRecommendationSummariesRequest, ::AWS::CostOptimizationHub::ListRecommendationSummariesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates the enrollment (opt in and opt out) status of an account to
    # the Cost Optimization Hub service.
    #
    # If the account is a management account of an organization, this action
    # can also be used to enroll member accounts of the organization.
    #
    # You must have the appropriate permissions to opt in to Cost
    # Optimization Hub and to view its recommendations. When you opt in,
    # Cost Optimization Hub automatically creates a service-linked role in
    # your account to access its data.
    json_operation update_enrollment_status, "UpdateEnrollmentStatus", ::AWS::CostOptimizationHub::UpdateEnrollmentStatusRequest, ::AWS::CostOptimizationHub::UpdateEnrollmentStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates a set of preferences for an account in order to add
    # account-specific preferences into the service. These preferences
    # impact how the savings associated with recommendations are presented.
    json_operation update_preferences, "UpdatePreferences", ::AWS::CostOptimizationHub::UpdatePreferencesRequest, ::AWS::CostOptimizationHub::UpdatePreferencesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    def list_efficiency_metrics_pages(input : ListEfficiencyMetricsRequest) : ::Iterator(ListEfficiencyMetricsResponse)
      Paginators::ListEfficiencyMetrics.new(self, input)
    end

    define_kwargs_overload(:list_efficiency_metrics_pages, ListEfficiencyMetricsRequest, ::Iterator(ListEfficiencyMetricsResponse))

    def list_efficiency_metrics_each_item(input : ListEfficiencyMetricsRequest) : ::Iterator(EfficiencyMetricsByGroup)
      list_efficiency_metrics_pages(input).flat_map do |page|
        page.efficiency_metrics_by_group || ::Array(EfficiencyMetricsByGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_efficiency_metrics_each_item, ListEfficiencyMetricsRequest, ::Iterator(EfficiencyMetricsByGroup))

    def list_enrollment_statuses_pages(input : ListEnrollmentStatusesRequest) : ::Iterator(ListEnrollmentStatusesResponse)
      Paginators::ListEnrollmentStatuses.new(self, input)
    end

    define_kwargs_overload(:list_enrollment_statuses_pages, ListEnrollmentStatusesRequest, ::Iterator(ListEnrollmentStatusesResponse))

    def list_enrollment_statuses_each_item(input : ListEnrollmentStatusesRequest) : ::Iterator(AccountEnrollmentStatus)
      list_enrollment_statuses_pages(input).flat_map do |page|
        page.items || ::Array(AccountEnrollmentStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_enrollment_statuses_each_item, ListEnrollmentStatusesRequest, ::Iterator(AccountEnrollmentStatus))

    def list_recommendations_pages(input : ListRecommendationsRequest) : ::Iterator(ListRecommendationsResponse)
      Paginators::ListRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_recommendations_pages, ListRecommendationsRequest, ::Iterator(ListRecommendationsResponse))

    def list_recommendations_each_item(input : ListRecommendationsRequest) : ::Iterator(Recommendation)
      list_recommendations_pages(input).flat_map do |page|
        page.items || ::Array(Recommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendations_each_item, ListRecommendationsRequest, ::Iterator(Recommendation))

    def list_recommendation_summaries_pages(input : ListRecommendationSummariesRequest) : ::Iterator(ListRecommendationSummariesResponse)
      Paginators::ListRecommendationSummaries.new(self, input)
    end

    define_kwargs_overload(:list_recommendation_summaries_pages, ListRecommendationSummariesRequest, ::Iterator(ListRecommendationSummariesResponse))

    def list_recommendation_summaries_each_item(input : ListRecommendationSummariesRequest) : ::Iterator(RecommendationSummary)
      list_recommendation_summaries_pages(input).flat_map do |page|
        page.items || ::Array(RecommendationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendation_summaries_each_item, ListRecommendationSummariesRequest, ::Iterator(RecommendationSummary))
    OPERATIONS = {
      {name: :get_preferences, input: GetPreferencesRequest, output: GetPreferencesResponse, kind: :request},
      {name: :get_recommendation, input: GetRecommendationRequest, output: GetRecommendationResponse, kind: :request},
      {name: :list_efficiency_metrics, input: ListEfficiencyMetricsRequest, output: ListEfficiencyMetricsResponse, kind: :request},
      {name: :list_enrollment_statuses, input: ListEnrollmentStatusesRequest, output: ListEnrollmentStatusesResponse, kind: :request},
      {name: :list_recommendations, input: ListRecommendationsRequest, output: ListRecommendationsResponse, kind: :request},
      {name: :list_recommendation_summaries, input: ListRecommendationSummariesRequest, output: ListRecommendationSummariesResponse, kind: :request},
      {name: :update_enrollment_status, input: UpdateEnrollmentStatusRequest, output: UpdateEnrollmentStatusResponse, kind: :request},
      {name: :update_preferences, input: UpdatePreferencesRequest, output: UpdatePreferencesResponse, kind: :request},
    }
  end
end
