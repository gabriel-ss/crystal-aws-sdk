require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CostExplorer
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSInsightsIndexService", "ce", "1.1", config, sdk_id: "Cost Explorer")
    end

    # Creates a new cost anomaly detection monitor with the requested type
    # and monitor specification.
    json_operation create_anomaly_monitor, "CreateAnomalyMonitor", ::AWS::CostExplorer::CreateAnomalyMonitorRequest, ::AWS::CostExplorer::CreateAnomalyMonitorResponse,
      errors: [LimitExceededException]

    # Adds an alert subscription to a cost anomaly detection monitor. You
    # can use each subscription to define subscribers with email or SNS
    # notifications. Email subscribers can set an absolute or percentage
    # threshold and a time frequency for receiving notifications.
    json_operation create_anomaly_subscription, "CreateAnomalySubscription", ::AWS::CostExplorer::CreateAnomalySubscriptionRequest, ::AWS::CostExplorer::CreateAnomalySubscriptionResponse,
      errors: [LimitExceededException, UnknownMonitorException]

    # Creates a new cost category with the requested name and rules.
    json_operation create_cost_category_definition, "CreateCostCategoryDefinition", ::AWS::CostExplorer::CreateCostCategoryDefinitionRequest, ::AWS::CostExplorer::CreateCostCategoryDefinitionResponse,
      errors: [LimitExceededException, ServiceQuotaExceededException]

    # Deletes a cost anomaly monitor.
    json_operation delete_anomaly_monitor, "DeleteAnomalyMonitor", ::AWS::CostExplorer::DeleteAnomalyMonitorRequest, ::AWS::CostExplorer::DeleteAnomalyMonitorResponse,
      errors: [LimitExceededException, UnknownMonitorException]

    # Deletes a cost anomaly subscription.
    json_operation delete_anomaly_subscription, "DeleteAnomalySubscription", ::AWS::CostExplorer::DeleteAnomalySubscriptionRequest, ::AWS::CostExplorer::DeleteAnomalySubscriptionResponse,
      errors: [LimitExceededException, UnknownSubscriptionException]

    # Deletes a cost category. Expenses from this month going forward will
    # no longer be categorized with this cost category.
    json_operation delete_cost_category_definition, "DeleteCostCategoryDefinition", ::AWS::CostExplorer::DeleteCostCategoryDefinitionRequest, ::AWS::CostExplorer::DeleteCostCategoryDefinitionResponse,
      errors: [LimitExceededException, ResourceNotFoundException]

    # Returns the name, Amazon Resource Name (ARN), rules, definition, and
    # effective dates of a cost category that's defined in the account.
    #
    # You have the option to use `EffectiveOn` to return a cost category
    # that's active on a specific date. If there's no `EffectiveOn`
    # specified, you see a Cost Category that's effective on the current
    # date. If cost category is still effective, `EffectiveEnd` is omitted
    # in the response.
    json_operation describe_cost_category_definition, "DescribeCostCategoryDefinition", ::AWS::CostExplorer::DescribeCostCategoryDefinitionRequest, ::AWS::CostExplorer::DescribeCostCategoryDefinitionResponse,
      errors: [LimitExceededException, ResourceNotFoundException]

    # Retrieves all of the cost anomalies detected on your account during
    # the time period that's specified by the `DateInterval` object.
    # Anomalies are available for up to 90 days.
    json_operation get_anomalies, "GetAnomalies", ::AWS::CostExplorer::GetAnomaliesRequest, ::AWS::CostExplorer::GetAnomaliesResponse,
      errors: [InvalidNextTokenException, LimitExceededException]

    # Retrieves the cost anomaly monitor definitions for your account. You
    # can filter using a list of cost anomaly monitor Amazon Resource Names
    # (ARNs).
    json_operation get_anomaly_monitors, "GetAnomalyMonitors", ::AWS::CostExplorer::GetAnomalyMonitorsRequest, ::AWS::CostExplorer::GetAnomalyMonitorsResponse,
      errors: [InvalidNextTokenException, LimitExceededException, UnknownMonitorException]

    # Retrieves the cost anomaly subscription objects for your account. You
    # can filter using a list of cost anomaly monitor Amazon Resource Names
    # (ARNs).
    json_operation get_anomaly_subscriptions, "GetAnomalySubscriptions", ::AWS::CostExplorer::GetAnomalySubscriptionsRequest, ::AWS::CostExplorer::GetAnomalySubscriptionsResponse,
      errors: [InvalidNextTokenException, LimitExceededException, UnknownSubscriptionException]

    # Retrieves estimated usage records for hourly granularity or
    # resource-level data at daily granularity.
    json_operation get_approximate_usage_records, "GetApproximateUsageRecords", ::AWS::CostExplorer::GetApproximateUsageRecordsRequest, ::AWS::CostExplorer::GetApproximateUsageRecordsResponse,
      errors: [DataUnavailableException, LimitExceededException]

    # Retrieves a commitment purchase analysis result based on the
    # `AnalysisId`.
    json_operation get_commitment_purchase_analysis, "GetCommitmentPurchaseAnalysis", ::AWS::CostExplorer::GetCommitmentPurchaseAnalysisRequest, ::AWS::CostExplorer::GetCommitmentPurchaseAnalysisResponse,
      errors: [AnalysisNotFoundException, DataUnavailableException, LimitExceededException]

    # Retrieves cost and usage metrics for your account. You can specify
    # which cost and usage-related metric that you want the request to
    # return. For example, you can specify `BlendedCosts` or
    # `UsageQuantity`. You can also filter and group your data by various
    # dimensions, such as `SERVICE` or `AZ`, in a specific time range. For a
    # complete list of valid dimensions, see the
    # [GetDimensionValues](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_GetDimensionValues.html)
    # operation. Management account in an organization in Organizations have
    # access to all member accounts.
    #
    # For information about filter limitations, see [Quotas and
    # restrictions](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/billing-limits.html)
    # in the *Billing and Cost Management User Guide*.
    json_operation get_cost_and_usage, "GetCostAndUsage", ::AWS::CostExplorer::GetCostAndUsageRequest, ::AWS::CostExplorer::GetCostAndUsageResponse,
      errors: [BillExpirationException, BillingViewHealthStatusException, DataUnavailableException, InvalidNextTokenException, LimitExceededException, RequestChangedException, ResourceNotFoundException]

    # Retrieves cost and usage comparisons for your account between two
    # periods within the last 13 months. If you have enabled multi-year data
    # at monthly granularity, you can go back up to 38 months.
    json_operation get_cost_and_usage_comparisons, "GetCostAndUsageComparisons", ::AWS::CostExplorer::GetCostAndUsageComparisonsRequest, ::AWS::CostExplorer::GetCostAndUsageComparisonsResponse,
      errors: [BillingViewHealthStatusException, DataUnavailableException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException]

    # Retrieves cost and usage metrics with resources for your account. You
    # can specify which cost and usage-related metric, such as
    # `BlendedCosts` or `UsageQuantity`, that you want the request to
    # return. You can also filter and group your data by various dimensions,
    # such as `SERVICE` or `AZ`, in a specific time range. For a complete
    # list of valid dimensions, see the
    # [GetDimensionValues](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_GetDimensionValues.html)
    # operation. Management account in an organization in Organizations have
    # access to all member accounts.
    #
    # Hourly granularity is only available for EC2-Instances (Elastic
    # Compute Cloud) resource-level data. All other resource-level data is
    # available at daily granularity.
    #
    # **Note:**
    #
    # This is an opt-in only feature. You can enable this feature from the
    # Cost Explorer Settings page. For information about how to access the
    # Settings page, see [Controlling Access for Cost
    # Explorer](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/ce-access.html)
    # in the *Billing and Cost Management User Guide*.
    json_operation get_cost_and_usage_with_resources, "GetCostAndUsageWithResources", ::AWS::CostExplorer::GetCostAndUsageWithResourcesRequest, ::AWS::CostExplorer::GetCostAndUsageWithResourcesResponse,
      errors: [BillExpirationException, BillingViewHealthStatusException, DataUnavailableException, InvalidNextTokenException, LimitExceededException, RequestChangedException, ResourceNotFoundException]

    # Retrieves an array of cost category names and values incurred cost.
    #
    # **Note:**
    #
    # If some cost category names and values are not associated with any
    # cost, they will not be returned by this API.
    json_operation get_cost_categories, "GetCostCategories", ::AWS::CostExplorer::GetCostCategoriesRequest, ::AWS::CostExplorer::GetCostCategoriesResponse,
      errors: [BillExpirationException, BillingViewHealthStatusException, DataUnavailableException, InvalidNextTokenException, LimitExceededException, RequestChangedException, ResourceNotFoundException]

    # Retrieves key factors driving cost changes between two time periods
    # within the last 13 months, such as usage changes, discount changes,
    # and commitment-based savings. If you have enabled multi-year data at
    # monthly granularity, you can go back up to 38 months.
    json_operation get_cost_comparison_drivers, "GetCostComparisonDrivers", ::AWS::CostExplorer::GetCostComparisonDriversRequest, ::AWS::CostExplorer::GetCostComparisonDriversResponse,
      errors: [BillingViewHealthStatusException, DataUnavailableException, InvalidNextTokenException, LimitExceededException, ResourceNotFoundException]

    # Retrieves a forecast for how much Amazon Web Services predicts that
    # you will spend over the forecast time period that you select, based on
    # your past costs.
    json_operation get_cost_forecast, "GetCostForecast", ::AWS::CostExplorer::GetCostForecastRequest, ::AWS::CostExplorer::GetCostForecastResponse,
      errors: [BillingViewHealthStatusException, DataUnavailableException, LimitExceededException, ResourceNotFoundException]

    # Retrieves all available filter values for a specified filter over a
    # period of time. You can search the dimension values for an arbitrary
    # string.
    json_operation get_dimension_values, "GetDimensionValues", ::AWS::CostExplorer::GetDimensionValuesRequest, ::AWS::CostExplorer::GetDimensionValuesResponse,
      errors: [BillExpirationException, BillingViewHealthStatusException, DataUnavailableException, InvalidNextTokenException, LimitExceededException, RequestChangedException, ResourceNotFoundException]

    # Retrieves the reservation coverage for your account, which you can use
    # to see how much of your Amazon Elastic Compute Cloud, Amazon
    # Relational Database Service, Amazon ElastiCache, Amazon MemoryDB,
    # Amazon Redshift, Amazon Elasticsearch Service, or Amazon OpenSearch
    # Service usage a reservation covers. An organization's management
    # account can see the coverage of the associated member accounts. The
    # filter supports dimensions, tags, and cost categories, combined with
    # one level of `And` or `Not`. For any time period, you can filter data
    # about reservation usage by the following dimensions:
    #
    # - AZ
    # - CACHE_ENGINE
    # - DATABASE_ENGINE
    # - DEPLOYMENT_OPTION
    # - INSTANCE_TYPE
    # - INSTANCE_TYPE_FAMILY
    # - LINKED_ACCOUNT
    # - PLATFORM
    # - REGION
    # - SERVICE
    # - TAG
    # - TENANCY
    #
    # The dimensions that you can use depend on the service in the `SERVICE`
    # filter. For details, see `Filter`.
    #
    # To determine valid values for a dimension, use the
    # `GetDimensionValues` operation with `Context` set to `COST_AND_USAGE`.
    # Coverage filters apply to cost and usage data, so `RESERVATIONS`
    # values such as `Windows` or `Aurora` don't match any coverage data.
    # Use the `COST_AND_USAGE` spelling, such as `Windows (Amazon VPC)` or
    # `Aurora MySQL`.
    json_operation get_reservation_coverage, "GetReservationCoverage", ::AWS::CostExplorer::GetReservationCoverageRequest, ::AWS::CostExplorer::GetReservationCoverageResponse,
      errors: [DataUnavailableException, InvalidNextTokenException, LimitExceededException]

    # Gets recommendations for reservation purchases. These recommendations
    # might help you to reduce your costs. Reservations provide a discounted
    # hourly rate (up to 75%) compared to On-Demand pricing.
    #
    # Amazon Web Services generates your recommendations by identifying your
    # On-Demand usage during a specific time period and collecting your
    # usage into categories that are eligible for a reservation. After
    # Amazon Web Services has these categories, it simulates every
    # combination of reservations in each category of usage to identify the
    # best number of each type of Reserved Instance (RI) to purchase to
    # maximize your estimated savings.
    #
    # For example, Amazon Web Services automatically aggregates your Amazon
    # EC2 Linux, shared tenancy, and c4 family usage in the US West (Oregon)
    # Region and recommends that you buy size-flexible regional reservations
    # to apply to the c4 family usage. Amazon Web Services recommends the
    # smallest size instance in an instance family. This makes it easier to
    # purchase a size-flexible Reserved Instance (RI). Amazon Web Services
    # also shows the equal number of normalized units. This way, you can
    # purchase any instance size that you want. For this example, your RI
    # recommendation is for `c4.large` because that is the smallest size
    # instance in the c4 instance family.
    json_operation get_reservation_purchase_recommendation, "GetReservationPurchaseRecommendation", ::AWS::CostExplorer::GetReservationPurchaseRecommendationRequest, ::AWS::CostExplorer::GetReservationPurchaseRecommendationResponse,
      errors: [DataUnavailableException, InvalidNextTokenException, LimitExceededException]

    # Retrieves the reservation utilization for your account. Management
    # account in an organization have access to member accounts. You can
    # filter data by dimensions in a time period. You can use
    # `GetDimensionValues` to determine the possible dimension values.
    # Currently, you can group only by `SUBSCRIPTION_ID`.
    json_operation get_reservation_utilization, "GetReservationUtilization", ::AWS::CostExplorer::GetReservationUtilizationRequest, ::AWS::CostExplorer::GetReservationUtilizationResponse,
      errors: [DataUnavailableException, InvalidNextTokenException, LimitExceededException]

    # Creates recommendations that help you save cost by identifying idle
    # and underutilized Amazon EC2 instances.
    #
    # Recommendations are generated to either downsize or terminate
    # instances, along with providing savings detail and metrics. For more
    # information about calculation and function, see [Optimizing Your Cost
    # with Rightsizing
    # Recommendations](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/ce-rightsizing.html)
    # in the *Billing and Cost Management User Guide*.
    json_operation get_rightsizing_recommendation, "GetRightsizingRecommendation", ::AWS::CostExplorer::GetRightsizingRecommendationRequest, ::AWS::CostExplorer::GetRightsizingRecommendationResponse,
      errors: [InvalidNextTokenException, LimitExceededException]

    # Retrieves the details for a Savings Plan recommendation. These details
    # include the hourly data-points that construct the cost, coverage, and
    # utilization charts.
    json_operation get_savings_plan_purchase_recommendation_details, "GetSavingsPlanPurchaseRecommendationDetails", ::AWS::CostExplorer::GetSavingsPlanPurchaseRecommendationDetailsRequest, ::AWS::CostExplorer::GetSavingsPlanPurchaseRecommendationDetailsResponse,
      errors: [DataUnavailableException, LimitExceededException]

    # Retrieves the Savings Plans covered for your account. This enables you
    # to see how much of your cost is covered by a Savings Plan. An
    # organization’s management account can see the coverage of the
    # associated member accounts. The filter supports dimensions and cost
    # categories, combined with one level of `And` or `Not`. For details,
    # see `Filter`. For any time period, you can filter data for Savings
    # Plans usage with the following dimensions:
    #
    # - `LINKED_ACCOUNT`
    # - `REGION`
    # - `SERVICE`
    # - `INSTANCE_TYPE_FAMILY`
    #
    # To determine valid values for a dimension, use the
    # `GetDimensionValues` operation.
    json_operation get_savings_plans_coverage, "GetSavingsPlansCoverage", ::AWS::CostExplorer::GetSavingsPlansCoverageRequest, ::AWS::CostExplorer::GetSavingsPlansCoverageResponse,
      errors: [DataUnavailableException, InvalidNextTokenException, LimitExceededException]

    # Retrieves the Savings Plans recommendations for your account. First
    # use `StartSavingsPlansPurchaseRecommendationGeneration` to generate a
    # new set of recommendations, and then use
    # `GetSavingsPlansPurchaseRecommendation` to retrieve them.
    json_operation get_savings_plans_purchase_recommendation, "GetSavingsPlansPurchaseRecommendation", ::AWS::CostExplorer::GetSavingsPlansPurchaseRecommendationRequest, ::AWS::CostExplorer::GetSavingsPlansPurchaseRecommendationResponse,
      errors: [InvalidNextTokenException, LimitExceededException]

    # Retrieves the Savings Plans utilization for your account across date
    # ranges with daily or monthly granularity. Management account in an
    # organization have access to member accounts. You can use
    # `GetDimensionValues` in `SAVINGS_PLANS` to determine the possible
    # dimension values.
    #
    # **Note:**
    #
    # You can't group by any dimension values for
    # `GetSavingsPlansUtilization`.
    json_operation get_savings_plans_utilization, "GetSavingsPlansUtilization", ::AWS::CostExplorer::GetSavingsPlansUtilizationRequest, ::AWS::CostExplorer::GetSavingsPlansUtilizationResponse,
      errors: [DataUnavailableException, LimitExceededException]

    # Retrieves attribute data along with aggregate utilization and savings
    # data for a given time period. This doesn't support granular or grouped
    # data (daily/monthly) in response. You can't retrieve data by dates in
    # a single response similar to `GetSavingsPlanUtilization`, but you have
    # the option to make multiple calls to
    # `GetSavingsPlanUtilizationDetails` by providing individual dates. You
    # can use `GetDimensionValues` in `SAVINGS_PLANS` to determine the
    # possible dimension values.
    #
    # **Note:**
    #
    # `GetSavingsPlanUtilizationDetails` internally groups data by
    # `SavingsPlansArn`.
    json_operation get_savings_plans_utilization_details, "GetSavingsPlansUtilizationDetails", ::AWS::CostExplorer::GetSavingsPlansUtilizationDetailsRequest, ::AWS::CostExplorer::GetSavingsPlansUtilizationDetailsResponse,
      errors: [DataUnavailableException, InvalidNextTokenException, LimitExceededException]

    # Queries for available tag keys and tag values for a specified period.
    # You can search the tag values for an arbitrary string.
    json_operation get_tags, "GetTags", ::AWS::CostExplorer::GetTagsRequest, ::AWS::CostExplorer::GetTagsResponse,
      errors: [BillExpirationException, BillingViewHealthStatusException, DataUnavailableException, InvalidNextTokenException, LimitExceededException, RequestChangedException, ResourceNotFoundException]

    # Retrieves a forecast for how much Amazon Web Services predicts that
    # you will use over the forecast time period that you select, based on
    # your past usage.
    json_operation get_usage_forecast, "GetUsageForecast", ::AWS::CostExplorer::GetUsageForecastRequest, ::AWS::CostExplorer::GetUsageForecastResponse,
      errors: [BillingViewHealthStatusException, DataUnavailableException, LimitExceededException, ResourceNotFoundException, UnresolvableUsageUnitException]

    # Lists the commitment purchase analyses for your account.
    json_operation list_commitment_purchase_analyses, "ListCommitmentPurchaseAnalyses", ::AWS::CostExplorer::ListCommitmentPurchaseAnalysesRequest, ::AWS::CostExplorer::ListCommitmentPurchaseAnalysesResponse,
      errors: [DataUnavailableException, InvalidNextTokenException, LimitExceededException]

    # Retrieves a list of your historical cost allocation tag backfill
    # requests, starting with the most recent request.
    json_operation list_cost_allocation_tag_backfill_history, "ListCostAllocationTagBackfillHistory", ::AWS::CostExplorer::ListCostAllocationTagBackfillHistoryRequest, ::AWS::CostExplorer::ListCostAllocationTagBackfillHistoryResponse,
      errors: [InvalidNextTokenException, LimitExceededException]

    # Lists cost allocation tags. All inputs in the API are optional and
    # serve as filters. By default, the operation returns all cost
    # allocation tags.
    json_operation list_cost_allocation_tags, "ListCostAllocationTags", ::AWS::CostExplorer::ListCostAllocationTagsRequest, ::AWS::CostExplorer::ListCostAllocationTagsResponse,
      errors: [InvalidNextTokenException, LimitExceededException]

    # Returns the name, Amazon Resource Name (ARN), `NumberOfRules` and
    # effective dates of all cost categories defined in the account. You
    # have the option to use `EffectiveOn` and `SupportedResourceTypes` to
    # return a list of cost categories that were active on a specific date.
    # If there is no `EffectiveOn` specified, you’ll see cost categories
    # that are effective on the current date. If cost category is still
    # effective, `EffectiveEnd` is omitted in the response.
    # `ListCostCategoryDefinitions` supports pagination. The request can
    # have a `MaxResults` range up to 100.
    json_operation list_cost_category_definitions, "ListCostCategoryDefinitions", ::AWS::CostExplorer::ListCostCategoryDefinitionsRequest, ::AWS::CostExplorer::ListCostCategoryDefinitionsResponse,
      errors: [LimitExceededException]

    # Returns resource associations of all cost categories defined in the
    # account. You have the option to use `CostCategoryArn` to get the
    # association for a specific cost category. For benefit level sharing,
    # the resource ARN is `arn:aws:billing:::benefitlevelsharing///` or
    # `arn:aws:billing:::benefitlevelsharing/credit/`. For a Reserved
    # Instance, is the management account. For a Savings Plan, it's the
    # account that owns the Savings Plan. For benefit group sharing, the
    # resource ARN is `arn:aws:billing:::benefitgroupsharing//`.
    # `ListCostCategoryResourceAssociations` supports pagination. The
    # request can have a `MaxResults` range up to 100.
    json_operation list_cost_category_resource_associations, "ListCostCategoryResourceAssociations", ::AWS::CostExplorer::ListCostCategoryResourceAssociationsRequest, ::AWS::CostExplorer::ListCostCategoryResourceAssociationsResponse,
      errors: [LimitExceededException, ResourceNotFoundException]

    # Retrieves a list of your historical recommendation generations within
    # the past 30 days.
    json_operation list_savings_plans_purchase_recommendation_generation, "ListSavingsPlansPurchaseRecommendationGeneration", ::AWS::CostExplorer::ListSavingsPlansPurchaseRecommendationGenerationRequest, ::AWS::CostExplorer::ListSavingsPlansPurchaseRecommendationGenerationResponse,
      errors: [DataUnavailableException, InvalidNextTokenException, LimitExceededException]

    # Returns a list of resource tags associated with the resource specified
    # by the Amazon Resource Name (ARN).
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CostExplorer::ListTagsForResourceRequest, ::AWS::CostExplorer::ListTagsForResourceResponse,
      errors: [LimitExceededException, ResourceNotFoundException]

    # Modifies the feedback property of a given cost anomaly.
    json_operation provide_anomaly_feedback, "ProvideAnomalyFeedback", ::AWS::CostExplorer::ProvideAnomalyFeedbackRequest, ::AWS::CostExplorer::ProvideAnomalyFeedbackResponse,
      errors: [LimitExceededException]

    # Specifies the parameters of a planned commitment purchase and starts
    # the generation of the analysis. This enables you to estimate the cost,
    # coverage, and utilization impact of your planned commitment purchases.
    json_operation start_commitment_purchase_analysis, "StartCommitmentPurchaseAnalysis", ::AWS::CostExplorer::StartCommitmentPurchaseAnalysisRequest, ::AWS::CostExplorer::StartCommitmentPurchaseAnalysisResponse,
      errors: [DataUnavailableException, GenerationExistsException, LimitExceededException, ServiceQuotaExceededException]

    # Backfills the activation status (either `active` or `inactive`) of all
    # tag keys from `BackfillFrom` up to the time that you make this
    # request, so that cost data for those months uses each tag key's
    # current status. You can request a backfill once every 24 hours, and
    # only when no other backfill is in progress. Otherwise, the request
    # fails with a `BackfillLimitExceededException`.
    json_operation start_cost_allocation_tag_backfill, "StartCostAllocationTagBackfill", ::AWS::CostExplorer::StartCostAllocationTagBackfillRequest, ::AWS::CostExplorer::StartCostAllocationTagBackfillResponse,
      errors: [BackfillLimitExceededException, LimitExceededException]

    # Requests a Savings Plans recommendation generation. This enables you
    # to calculate a fresh set of Savings Plans recommendations that takes
    # your latest usage data and current Savings Plans inventory into
    # account. You can refresh Savings Plans recommendations up to three
    # times daily for a consolidated billing family.
    #
    # **Note:**
    #
    # `StartSavingsPlansPurchaseRecommendationGeneration` has no request
    # syntax because no input parameters are needed to support this
    # operation.
    json_operation start_savings_plans_purchase_recommendation_generation, "StartSavingsPlansPurchaseRecommendationGeneration", ::AWS::CostExplorer::StartSavingsPlansPurchaseRecommendationGenerationRequest, ::AWS::CostExplorer::StartSavingsPlansPurchaseRecommendationGenerationResponse,
      errors: [DataUnavailableException, GenerationExistsException, LimitExceededException, ServiceQuotaExceededException]

    # An API operation for adding one or more tags (key-value pairs) to a
    # resource.
    #
    # You can use the `TagResource` operation with a resource that already
    # has tags. If you specify a new tag key for the resource, this tag is
    # appended to the list of tags associated with the resource. If you
    # specify a tag key that is already associated with the resource, the
    # new tag value you specify replaces the previous value for that tag.
    #
    # Although the maximum number of array members is 200, user-tag maximum
    # is 50. The remaining are reserved for Amazon Web Services use.
    json_operation tag_resource, "TagResource", ::AWS::CostExplorer::TagResourceRequest, ::AWS::CostExplorer::TagResourceResponse,
      errors: [LimitExceededException, ResourceNotFoundException, TooManyTagsException]

    # Removes one or more tags from a resource. Specify only tag keys in
    # your request. Don't specify the value.
    json_operation untag_resource, "UntagResource", ::AWS::CostExplorer::UntagResourceRequest, ::AWS::CostExplorer::UntagResourceResponse,
      errors: [LimitExceededException, ResourceNotFoundException]

    # Updates an existing cost anomaly monitor. The changes made are applied
    # going forward, and doesn't change anomalies detected in the past.
    json_operation update_anomaly_monitor, "UpdateAnomalyMonitor", ::AWS::CostExplorer::UpdateAnomalyMonitorRequest, ::AWS::CostExplorer::UpdateAnomalyMonitorResponse,
      errors: [LimitExceededException, UnknownMonitorException]

    # Updates an existing cost anomaly subscription. Specify the fields that
    # you want to update. Omitted fields are unchanged.
    #
    # **Note:**
    #
    # The JSON below describes the generic construct for each type. See
    # [Request
    # Parameters](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_UpdateAnomalySubscription.html#API_UpdateAnomalySubscription_RequestParameters)
    # for possible values as they apply to `AnomalySubscription`.
    json_operation update_anomaly_subscription, "UpdateAnomalySubscription", ::AWS::CostExplorer::UpdateAnomalySubscriptionRequest, ::AWS::CostExplorer::UpdateAnomalySubscriptionResponse,
      errors: [LimitExceededException, UnknownMonitorException, UnknownSubscriptionException]

    # Updates status for cost allocation tags in bulk, with maximum batch
    # size of 20. If the tag status that's updated is the same as the
    # existing tag status, the request doesn't fail. Instead, it doesn't
    # change the tag status (for example, activating the active tag). If
    # some tag keys in the request don't exist, the operation updates the
    # other tag keys and returns an entry in `Errors` for each missing key.
    #
    # If none of the tag keys exist, the request fails with a
    # `ValidationException`. Check that the tag keys exist, then try again.
    # If the update would take your account over its quota of active cost
    # allocation tag keys, the request fails with a `ValidationException`.
    # In that case, the request doesn't change the status of any tag key.
    # You can't include the same tag key more than once in a request.
    json_operation update_cost_allocation_tags_status, "UpdateCostAllocationTagsStatus", ::AWS::CostExplorer::UpdateCostAllocationTagsStatusRequest, ::AWS::CostExplorer::UpdateCostAllocationTagsStatusResponse,
      errors: [LimitExceededException]

    # Updates an existing cost category. Changes apply from
    # `EffectiveStart`, or from the first day of the current month if you
    # don't specify it. To apply changes to earlier months, set
    # `EffectiveStart` to the first day of a month in the previous 12
    # months.
    json_operation update_cost_category_definition, "UpdateCostCategoryDefinition", ::AWS::CostExplorer::UpdateCostCategoryDefinitionRequest, ::AWS::CostExplorer::UpdateCostCategoryDefinitionResponse,
      errors: [LimitExceededException, ResourceNotFoundException, ServiceQuotaExceededException]

    def get_anomalies_pages(input : GetAnomaliesRequest) : ::Iterator(GetAnomaliesResponse)
      Paginators::GetAnomalies.new(self, input)
    end

    define_kwargs_overload(:get_anomalies_pages, GetAnomaliesRequest, ::Iterator(GetAnomaliesResponse))

    def get_anomalies_each_item(input : GetAnomaliesRequest) : ::Iterator(Anomaly)
      get_anomalies_pages(input).flat_map do |page|
        page.anomalies || ::Array(Anomaly?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_anomalies_each_item, GetAnomaliesRequest, ::Iterator(Anomaly))

    def get_anomaly_monitors_pages(input : GetAnomalyMonitorsRequest) : ::Iterator(GetAnomalyMonitorsResponse)
      Paginators::GetAnomalyMonitors.new(self, input)
    end

    define_kwargs_overload(:get_anomaly_monitors_pages, GetAnomalyMonitorsRequest, ::Iterator(GetAnomalyMonitorsResponse))

    def get_anomaly_monitors_each_item(input : GetAnomalyMonitorsRequest) : ::Iterator(AnomalyMonitor)
      get_anomaly_monitors_pages(input).flat_map do |page|
        page.anomaly_monitors || ::Array(AnomalyMonitor?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_anomaly_monitors_each_item, GetAnomalyMonitorsRequest, ::Iterator(AnomalyMonitor))

    def get_anomaly_subscriptions_pages(input : GetAnomalySubscriptionsRequest) : ::Iterator(GetAnomalySubscriptionsResponse)
      Paginators::GetAnomalySubscriptions.new(self, input)
    end

    define_kwargs_overload(:get_anomaly_subscriptions_pages, GetAnomalySubscriptionsRequest, ::Iterator(GetAnomalySubscriptionsResponse))

    def get_anomaly_subscriptions_each_item(input : GetAnomalySubscriptionsRequest) : ::Iterator(AnomalySubscription)
      get_anomaly_subscriptions_pages(input).flat_map do |page|
        page.anomaly_subscriptions || ::Array(AnomalySubscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_anomaly_subscriptions_each_item, GetAnomalySubscriptionsRequest, ::Iterator(AnomalySubscription))

    def get_cost_and_usage_comparisons_pages(input : GetCostAndUsageComparisonsRequest) : ::Iterator(GetCostAndUsageComparisonsResponse)
      Paginators::GetCostAndUsageComparisons.new(self, input)
    end

    define_kwargs_overload(:get_cost_and_usage_comparisons_pages, GetCostAndUsageComparisonsRequest, ::Iterator(GetCostAndUsageComparisonsResponse))

    def get_cost_and_usage_comparisons_each_item(input : GetCostAndUsageComparisonsRequest) : ::Iterator(CostAndUsageComparison)
      get_cost_and_usage_comparisons_pages(input).flat_map do |page|
        page.cost_and_usage_comparisons || ::Array(CostAndUsageComparison?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_cost_and_usage_comparisons_each_item, GetCostAndUsageComparisonsRequest, ::Iterator(CostAndUsageComparison))

    def get_cost_comparison_drivers_pages(input : GetCostComparisonDriversRequest) : ::Iterator(GetCostComparisonDriversResponse)
      Paginators::GetCostComparisonDrivers.new(self, input)
    end

    define_kwargs_overload(:get_cost_comparison_drivers_pages, GetCostComparisonDriversRequest, ::Iterator(GetCostComparisonDriversResponse))

    def get_cost_comparison_drivers_each_item(input : GetCostComparisonDriversRequest) : ::Iterator(CostComparisonDriver)
      get_cost_comparison_drivers_pages(input).flat_map do |page|
        page.cost_comparison_drivers || ::Array(CostComparisonDriver?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_cost_comparison_drivers_each_item, GetCostComparisonDriversRequest, ::Iterator(CostComparisonDriver))

    def get_reservation_purchase_recommendation_pages(input : GetReservationPurchaseRecommendationRequest) : ::Iterator(GetReservationPurchaseRecommendationResponse)
      Paginators::GetReservationPurchaseRecommendation.new(self, input)
    end

    define_kwargs_overload(:get_reservation_purchase_recommendation_pages, GetReservationPurchaseRecommendationRequest, ::Iterator(GetReservationPurchaseRecommendationResponse))

    def get_reservation_purchase_recommendation_each_item(input : GetReservationPurchaseRecommendationRequest) : ::Iterator(ReservationPurchaseRecommendation)
      get_reservation_purchase_recommendation_pages(input).flat_map do |page|
        page.recommendations || ::Array(ReservationPurchaseRecommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_reservation_purchase_recommendation_each_item, GetReservationPurchaseRecommendationRequest, ::Iterator(ReservationPurchaseRecommendation))

    def get_rightsizing_recommendation_pages(input : GetRightsizingRecommendationRequest) : ::Iterator(GetRightsizingRecommendationResponse)
      Paginators::GetRightsizingRecommendation.new(self, input)
    end

    define_kwargs_overload(:get_rightsizing_recommendation_pages, GetRightsizingRecommendationRequest, ::Iterator(GetRightsizingRecommendationResponse))

    def get_rightsizing_recommendation_each_item(input : GetRightsizingRecommendationRequest) : ::Iterator(RightsizingRecommendation)
      get_rightsizing_recommendation_pages(input).flat_map do |page|
        page.rightsizing_recommendations || ::Array(RightsizingRecommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_rightsizing_recommendation_each_item, GetRightsizingRecommendationRequest, ::Iterator(RightsizingRecommendation))

    def get_savings_plans_coverage_pages(input : GetSavingsPlansCoverageRequest) : ::Iterator(GetSavingsPlansCoverageResponse)
      Paginators::GetSavingsPlansCoverage.new(self, input)
    end

    define_kwargs_overload(:get_savings_plans_coverage_pages, GetSavingsPlansCoverageRequest, ::Iterator(GetSavingsPlansCoverageResponse))

    def get_savings_plans_coverage_each_item(input : GetSavingsPlansCoverageRequest) : ::Iterator(SavingsPlansCoverage)
      get_savings_plans_coverage_pages(input).flat_map do |page|
        page.savings_plans_coverages || ::Array(SavingsPlansCoverage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_savings_plans_coverage_each_item, GetSavingsPlansCoverageRequest, ::Iterator(SavingsPlansCoverage))

    def get_savings_plans_utilization_details_pages(input : GetSavingsPlansUtilizationDetailsRequest) : ::Iterator(GetSavingsPlansUtilizationDetailsResponse)
      Paginators::GetSavingsPlansUtilizationDetails.new(self, input)
    end

    define_kwargs_overload(:get_savings_plans_utilization_details_pages, GetSavingsPlansUtilizationDetailsRequest, ::Iterator(GetSavingsPlansUtilizationDetailsResponse))

    def get_savings_plans_utilization_details_each_item(input : GetSavingsPlansUtilizationDetailsRequest) : ::Iterator(SavingsPlansUtilizationDetail)
      get_savings_plans_utilization_details_pages(input).flat_map do |page|
        page.savings_plans_utilization_details || ::Array(SavingsPlansUtilizationDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_savings_plans_utilization_details_each_item, GetSavingsPlansUtilizationDetailsRequest, ::Iterator(SavingsPlansUtilizationDetail))

    def list_commitment_purchase_analyses_pages(input : ListCommitmentPurchaseAnalysesRequest) : ::Iterator(ListCommitmentPurchaseAnalysesResponse)
      Paginators::ListCommitmentPurchaseAnalyses.new(self, input)
    end

    define_kwargs_overload(:list_commitment_purchase_analyses_pages, ListCommitmentPurchaseAnalysesRequest, ::Iterator(ListCommitmentPurchaseAnalysesResponse))

    def list_commitment_purchase_analyses_each_item(input : ListCommitmentPurchaseAnalysesRequest) : ::Iterator(AnalysisSummary)
      list_commitment_purchase_analyses_pages(input).flat_map do |page|
        page.analysis_summary_list || ::Array(AnalysisSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_commitment_purchase_analyses_each_item, ListCommitmentPurchaseAnalysesRequest, ::Iterator(AnalysisSummary))

    def list_cost_allocation_tag_backfill_history_pages(input : ListCostAllocationTagBackfillHistoryRequest) : ::Iterator(ListCostAllocationTagBackfillHistoryResponse)
      Paginators::ListCostAllocationTagBackfillHistory.new(self, input)
    end

    define_kwargs_overload(:list_cost_allocation_tag_backfill_history_pages, ListCostAllocationTagBackfillHistoryRequest, ::Iterator(ListCostAllocationTagBackfillHistoryResponse))

    def list_cost_allocation_tag_backfill_history_each_item(input : ListCostAllocationTagBackfillHistoryRequest) : ::Iterator(CostAllocationTagBackfillRequest)
      list_cost_allocation_tag_backfill_history_pages(input).flat_map do |page|
        page.backfill_requests || ::Array(CostAllocationTagBackfillRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cost_allocation_tag_backfill_history_each_item, ListCostAllocationTagBackfillHistoryRequest, ::Iterator(CostAllocationTagBackfillRequest))

    def list_cost_allocation_tags_pages(input : ListCostAllocationTagsRequest) : ::Iterator(ListCostAllocationTagsResponse)
      Paginators::ListCostAllocationTags.new(self, input)
    end

    define_kwargs_overload(:list_cost_allocation_tags_pages, ListCostAllocationTagsRequest, ::Iterator(ListCostAllocationTagsResponse))

    def list_cost_allocation_tags_each_item(input : ListCostAllocationTagsRequest) : ::Iterator(CostAllocationTag)
      list_cost_allocation_tags_pages(input).flat_map do |page|
        page.cost_allocation_tags || ::Array(CostAllocationTag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cost_allocation_tags_each_item, ListCostAllocationTagsRequest, ::Iterator(CostAllocationTag))

    def list_cost_category_definitions_pages(input : ListCostCategoryDefinitionsRequest) : ::Iterator(ListCostCategoryDefinitionsResponse)
      Paginators::ListCostCategoryDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_cost_category_definitions_pages, ListCostCategoryDefinitionsRequest, ::Iterator(ListCostCategoryDefinitionsResponse))

    def list_cost_category_definitions_each_item(input : ListCostCategoryDefinitionsRequest) : ::Iterator(CostCategoryReference)
      list_cost_category_definitions_pages(input).flat_map do |page|
        page.cost_category_references || ::Array(CostCategoryReference?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cost_category_definitions_each_item, ListCostCategoryDefinitionsRequest, ::Iterator(CostCategoryReference))

    def list_cost_category_resource_associations_pages(input : ListCostCategoryResourceAssociationsRequest) : ::Iterator(ListCostCategoryResourceAssociationsResponse)
      Paginators::ListCostCategoryResourceAssociations.new(self, input)
    end

    define_kwargs_overload(:list_cost_category_resource_associations_pages, ListCostCategoryResourceAssociationsRequest, ::Iterator(ListCostCategoryResourceAssociationsResponse))

    def list_cost_category_resource_associations_each_item(input : ListCostCategoryResourceAssociationsRequest) : ::Iterator(CostCategoryResourceAssociation)
      list_cost_category_resource_associations_pages(input).flat_map do |page|
        page.cost_category_resource_associations || ::Array(CostCategoryResourceAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cost_category_resource_associations_each_item, ListCostCategoryResourceAssociationsRequest, ::Iterator(CostCategoryResourceAssociation))

    def list_savings_plans_purchase_recommendation_generation_pages(input : ListSavingsPlansPurchaseRecommendationGenerationRequest) : ::Iterator(ListSavingsPlansPurchaseRecommendationGenerationResponse)
      Paginators::ListSavingsPlansPurchaseRecommendationGeneration.new(self, input)
    end

    define_kwargs_overload(:list_savings_plans_purchase_recommendation_generation_pages, ListSavingsPlansPurchaseRecommendationGenerationRequest, ::Iterator(ListSavingsPlansPurchaseRecommendationGenerationResponse))

    def list_savings_plans_purchase_recommendation_generation_each_item(input : ListSavingsPlansPurchaseRecommendationGenerationRequest) : ::Iterator(GenerationSummary)
      list_savings_plans_purchase_recommendation_generation_pages(input).flat_map do |page|
        page.generation_summary_list || ::Array(GenerationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_savings_plans_purchase_recommendation_generation_each_item, ListSavingsPlansPurchaseRecommendationGenerationRequest, ::Iterator(GenerationSummary))
    OPERATIONS = {
      {name: :create_anomaly_monitor, input: CreateAnomalyMonitorRequest, output: CreateAnomalyMonitorResponse, kind: :request},
      {name: :create_anomaly_subscription, input: CreateAnomalySubscriptionRequest, output: CreateAnomalySubscriptionResponse, kind: :request},
      {name: :create_cost_category_definition, input: CreateCostCategoryDefinitionRequest, output: CreateCostCategoryDefinitionResponse, kind: :request},
      {name: :delete_anomaly_monitor, input: DeleteAnomalyMonitorRequest, output: DeleteAnomalyMonitorResponse, kind: :request},
      {name: :delete_anomaly_subscription, input: DeleteAnomalySubscriptionRequest, output: DeleteAnomalySubscriptionResponse, kind: :request},
      {name: :delete_cost_category_definition, input: DeleteCostCategoryDefinitionRequest, output: DeleteCostCategoryDefinitionResponse, kind: :request},
      {name: :describe_cost_category_definition, input: DescribeCostCategoryDefinitionRequest, output: DescribeCostCategoryDefinitionResponse, kind: :request},
      {name: :get_anomalies, input: GetAnomaliesRequest, output: GetAnomaliesResponse, kind: :request},
      {name: :get_anomaly_monitors, input: GetAnomalyMonitorsRequest, output: GetAnomalyMonitorsResponse, kind: :request},
      {name: :get_anomaly_subscriptions, input: GetAnomalySubscriptionsRequest, output: GetAnomalySubscriptionsResponse, kind: :request},
      {name: :get_approximate_usage_records, input: GetApproximateUsageRecordsRequest, output: GetApproximateUsageRecordsResponse, kind: :request},
      {name: :get_commitment_purchase_analysis, input: GetCommitmentPurchaseAnalysisRequest, output: GetCommitmentPurchaseAnalysisResponse, kind: :request},
      {name: :get_cost_and_usage, input: GetCostAndUsageRequest, output: GetCostAndUsageResponse, kind: :request},
      {name: :get_cost_and_usage_comparisons, input: GetCostAndUsageComparisonsRequest, output: GetCostAndUsageComparisonsResponse, kind: :request},
      {name: :get_cost_and_usage_with_resources, input: GetCostAndUsageWithResourcesRequest, output: GetCostAndUsageWithResourcesResponse, kind: :request},
      {name: :get_cost_categories, input: GetCostCategoriesRequest, output: GetCostCategoriesResponse, kind: :request},
      {name: :get_cost_comparison_drivers, input: GetCostComparisonDriversRequest, output: GetCostComparisonDriversResponse, kind: :request},
      {name: :get_cost_forecast, input: GetCostForecastRequest, output: GetCostForecastResponse, kind: :request},
      {name: :get_dimension_values, input: GetDimensionValuesRequest, output: GetDimensionValuesResponse, kind: :request},
      {name: :get_reservation_coverage, input: GetReservationCoverageRequest, output: GetReservationCoverageResponse, kind: :request},
      {name: :get_reservation_purchase_recommendation, input: GetReservationPurchaseRecommendationRequest, output: GetReservationPurchaseRecommendationResponse, kind: :request},
      {name: :get_reservation_utilization, input: GetReservationUtilizationRequest, output: GetReservationUtilizationResponse, kind: :request},
      {name: :get_rightsizing_recommendation, input: GetRightsizingRecommendationRequest, output: GetRightsizingRecommendationResponse, kind: :request},
      {name: :get_savings_plan_purchase_recommendation_details, input: GetSavingsPlanPurchaseRecommendationDetailsRequest, output: GetSavingsPlanPurchaseRecommendationDetailsResponse, kind: :request},
      {name: :get_savings_plans_coverage, input: GetSavingsPlansCoverageRequest, output: GetSavingsPlansCoverageResponse, kind: :request},
      {name: :get_savings_plans_purchase_recommendation, input: GetSavingsPlansPurchaseRecommendationRequest, output: GetSavingsPlansPurchaseRecommendationResponse, kind: :request},
      {name: :get_savings_plans_utilization, input: GetSavingsPlansUtilizationRequest, output: GetSavingsPlansUtilizationResponse, kind: :request},
      {name: :get_savings_plans_utilization_details, input: GetSavingsPlansUtilizationDetailsRequest, output: GetSavingsPlansUtilizationDetailsResponse, kind: :request},
      {name: :get_tags, input: GetTagsRequest, output: GetTagsResponse, kind: :request},
      {name: :get_usage_forecast, input: GetUsageForecastRequest, output: GetUsageForecastResponse, kind: :request},
      {name: :list_commitment_purchase_analyses, input: ListCommitmentPurchaseAnalysesRequest, output: ListCommitmentPurchaseAnalysesResponse, kind: :request},
      {name: :list_cost_allocation_tag_backfill_history, input: ListCostAllocationTagBackfillHistoryRequest, output: ListCostAllocationTagBackfillHistoryResponse, kind: :request},
      {name: :list_cost_allocation_tags, input: ListCostAllocationTagsRequest, output: ListCostAllocationTagsResponse, kind: :request},
      {name: :list_cost_category_definitions, input: ListCostCategoryDefinitionsRequest, output: ListCostCategoryDefinitionsResponse, kind: :request},
      {name: :list_cost_category_resource_associations, input: ListCostCategoryResourceAssociationsRequest, output: ListCostCategoryResourceAssociationsResponse, kind: :request},
      {name: :list_savings_plans_purchase_recommendation_generation, input: ListSavingsPlansPurchaseRecommendationGenerationRequest, output: ListSavingsPlansPurchaseRecommendationGenerationResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :provide_anomaly_feedback, input: ProvideAnomalyFeedbackRequest, output: ProvideAnomalyFeedbackResponse, kind: :request},
      {name: :start_commitment_purchase_analysis, input: StartCommitmentPurchaseAnalysisRequest, output: StartCommitmentPurchaseAnalysisResponse, kind: :request},
      {name: :start_cost_allocation_tag_backfill, input: StartCostAllocationTagBackfillRequest, output: StartCostAllocationTagBackfillResponse, kind: :request},
      {name: :start_savings_plans_purchase_recommendation_generation, input: StartSavingsPlansPurchaseRecommendationGenerationRequest, output: StartSavingsPlansPurchaseRecommendationGenerationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_anomaly_monitor, input: UpdateAnomalyMonitorRequest, output: UpdateAnomalyMonitorResponse, kind: :request},
      {name: :update_anomaly_subscription, input: UpdateAnomalySubscriptionRequest, output: UpdateAnomalySubscriptionResponse, kind: :request},
      {name: :update_cost_allocation_tags_status, input: UpdateCostAllocationTagsStatusRequest, output: UpdateCostAllocationTagsStatusResponse, kind: :request},
      {name: :update_cost_category_definition, input: UpdateCostCategoryDefinitionRequest, output: UpdateCostCategoryDefinitionResponse, kind: :request},
    }
  end
end
