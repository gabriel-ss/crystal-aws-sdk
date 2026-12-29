require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AutoScalingPlans
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AnyScaleScalingPlannerFrontendService", "autoscaling-plans", "1.1", config, sdk_id: "Auto Scaling Plans")
    end

    # Creates a scaling plan.
    json_operation create_scaling_plan, "CreateScalingPlan", ::AWS::AutoScalingPlans::CreateScalingPlanRequest, ::AWS::AutoScalingPlans::CreateScalingPlanResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, LimitExceededException, ValidationException]

    # Deletes the specified scaling plan.
    #
    # Deleting a scaling plan deletes the underlying ScalingInstruction for
    # all of the scalable resources that are covered by the plan.
    #
    # If the plan has launched resources or has scaling activities in
    # progress, you must delete those resources separately.
    json_operation delete_scaling_plan, "DeleteScalingPlan", ::AWS::AutoScalingPlans::DeleteScalingPlanRequest, ::AWS::AutoScalingPlans::DeleteScalingPlanResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, ObjectNotFoundException, ValidationException]

    # Describes the scalable resources in the specified scaling plan.
    json_operation describe_scaling_plan_resources, "DescribeScalingPlanResources", ::AWS::AutoScalingPlans::DescribeScalingPlanResourcesRequest, ::AWS::AutoScalingPlans::DescribeScalingPlanResourcesResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, InvalidNextTokenException, ValidationException]

    # Describes one or more of your scaling plans.
    json_operation describe_scaling_plans, "DescribeScalingPlans", ::AWS::AutoScalingPlans::DescribeScalingPlansRequest, ::AWS::AutoScalingPlans::DescribeScalingPlansResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, InvalidNextTokenException, ValidationException]

    # Retrieves the forecast data for a scalable resource.
    #
    # Capacity forecasts are represented as predicted values, or data
    # points, that are calculated using historical data points from a
    # specified CloudWatch load metric. Data points are available for up to
    # 56 days.
    json_operation get_scaling_plan_resource_forecast_data, "GetScalingPlanResourceForecastData", ::AWS::AutoScalingPlans::GetScalingPlanResourceForecastDataRequest, ::AWS::AutoScalingPlans::GetScalingPlanResourceForecastDataResponse,
      errors: [InternalServiceException, ValidationException]

    # Updates the specified scaling plan.
    #
    # You cannot update a scaling plan if it is in the process of being
    # created, updated, or deleted.
    json_operation update_scaling_plan, "UpdateScalingPlan", ::AWS::AutoScalingPlans::UpdateScalingPlanRequest, ::AWS::AutoScalingPlans::UpdateScalingPlanResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, ObjectNotFoundException, ValidationException]

    OPERATIONS = {
      {name: :create_scaling_plan, input: CreateScalingPlanRequest, output: CreateScalingPlanResponse, kind: :request},
      {name: :delete_scaling_plan, input: DeleteScalingPlanRequest, output: DeleteScalingPlanResponse, kind: :request},
      {name: :describe_scaling_plan_resources, input: DescribeScalingPlanResourcesRequest, output: DescribeScalingPlanResourcesResponse, kind: :request},
      {name: :describe_scaling_plans, input: DescribeScalingPlansRequest, output: DescribeScalingPlansResponse, kind: :request},
      {name: :get_scaling_plan_resource_forecast_data, input: GetScalingPlanResourceForecastDataRequest, output: GetScalingPlanResourceForecastDataResponse, kind: :request},
      {name: :update_scaling_plan, input: UpdateScalingPlanRequest, output: UpdateScalingPlanResponse, kind: :request},
    }
  end
end
