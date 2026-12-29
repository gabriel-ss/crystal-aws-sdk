require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ApplicationAutoScaling
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AnyScaleFrontendService", "application-autoscaling", "1.1", config, sdk_id: "Application Auto Scaling")
    end

    # Deletes the specified scaling policy for an Application Auto Scaling
    # scalable target.
    #
    # Deleting a step scaling policy deletes the underlying alarm action,
    # but does not delete the CloudWatch alarm associated with the scaling
    # policy, even if it no longer has an associated action.
    #
    # For more information, see [Delete a step scaling
    # policy](https://docs.aws.amazon.com/autoscaling/application/userguide/create-step-scaling-policy-cli.html#delete-step-scaling-policy)
    # and [Delete a target tracking scaling
    # policy](https://docs.aws.amazon.com/autoscaling/application/userguide/create-target-tracking-policy-cli.html#delete-target-tracking-policy)
    # in the *Application Auto Scaling User Guide*.
    json_operation delete_scaling_policy, "DeleteScalingPolicy", ::AWS::ApplicationAutoScaling::DeleteScalingPolicyRequest, ::AWS::ApplicationAutoScaling::DeleteScalingPolicyResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, ObjectNotFoundException, ValidationException]

    # Deletes the specified scheduled action for an Application Auto Scaling
    # scalable target.
    #
    # For more information, see [Delete a scheduled
    # action](https://docs.aws.amazon.com/autoscaling/application/userguide/scheduled-scaling-additional-cli-commands.html#delete-scheduled-action)
    # in the *Application Auto Scaling User Guide*.
    json_operation delete_scheduled_action, "DeleteScheduledAction", ::AWS::ApplicationAutoScaling::DeleteScheduledActionRequest, ::AWS::ApplicationAutoScaling::DeleteScheduledActionResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, ObjectNotFoundException, ValidationException]

    # Deregisters an Application Auto Scaling scalable target when you have
    # finished using it. To see which resources have been registered, use
    # [DescribeScalableTargets](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_DescribeScalableTargets.html).
    #
    # **Note:**
    #
    # Deregistering a scalable target deletes the scaling policies and the
    # scheduled actions that are associated with it.
    json_operation deregister_scalable_target, "DeregisterScalableTarget", ::AWS::ApplicationAutoScaling::DeregisterScalableTargetRequest, ::AWS::ApplicationAutoScaling::DeregisterScalableTargetResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, ObjectNotFoundException, ValidationException]

    # Gets information about the scalable targets in the specified
    # namespace.
    #
    # You can filter the results using `ResourceIds` and
    # `ScalableDimension`.
    json_operation describe_scalable_targets, "DescribeScalableTargets", ::AWS::ApplicationAutoScaling::DescribeScalableTargetsRequest, ::AWS::ApplicationAutoScaling::DescribeScalableTargetsResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, InvalidNextTokenException, ValidationException]

    # Provides descriptive information about the scaling activities in the
    # specified namespace from the previous six weeks.
    #
    # You can filter the results using `ResourceId` and `ScalableDimension`.
    #
    # For information about viewing scaling activities using the Amazon Web
    # Services CLI, see [Scaling activities for Application Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-scaling-activities.html).
    json_operation describe_scaling_activities, "DescribeScalingActivities", ::AWS::ApplicationAutoScaling::DescribeScalingActivitiesRequest, ::AWS::ApplicationAutoScaling::DescribeScalingActivitiesResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, InvalidNextTokenException, ValidationException]

    # Describes the Application Auto Scaling scaling policies for the
    # specified service namespace.
    #
    # You can filter the results using `ResourceId`, `ScalableDimension`,
    # and `PolicyNames`.
    #
    # For more information, see [Target tracking scaling
    # policies](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-target-tracking.html)
    # and [Step scaling
    # policies](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-step-scaling-policies.html)
    # in the *Application Auto Scaling User Guide*.
    json_operation describe_scaling_policies, "DescribeScalingPolicies", ::AWS::ApplicationAutoScaling::DescribeScalingPoliciesRequest, ::AWS::ApplicationAutoScaling::DescribeScalingPoliciesResponse,
      errors: [ConcurrentUpdateException, FailedResourceAccessException, InternalServiceException, InvalidNextTokenException, ValidationException]

    # Describes the Application Auto Scaling scheduled actions for the
    # specified service namespace.
    #
    # You can filter the results using the `ResourceId`,
    # `ScalableDimension`, and `ScheduledActionNames` parameters.
    #
    # For more information, see [Scheduled
    # scaling](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-scheduled-scaling.html)
    # in the *Application Auto Scaling User Guide*.
    json_operation describe_scheduled_actions, "DescribeScheduledActions", ::AWS::ApplicationAutoScaling::DescribeScheduledActionsRequest, ::AWS::ApplicationAutoScaling::DescribeScheduledActionsResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, InvalidNextTokenException, ValidationException]

    # Retrieves the forecast data for a predictive scaling policy.
    #
    # Load forecasts are predictions of the hourly load values using
    # historical load data from CloudWatch and an analysis of historical
    # trends. Capacity forecasts are represented as predicted values for the
    # minimum capacity that is needed on an hourly basis, based on the
    # hourly load forecast.
    #
    # A minimum of 24 hours of data is required to create the initial
    # forecasts. However, having a full 14 days of historical data results
    # in more accurate forecasts.
    json_operation get_predictive_scaling_forecast, "GetPredictiveScalingForecast", ::AWS::ApplicationAutoScaling::GetPredictiveScalingForecastRequest, ::AWS::ApplicationAutoScaling::GetPredictiveScalingForecastResponse,
      errors: [InternalServiceException, ValidationException]

    # Returns all the tags on the specified Application Auto Scaling
    # scalable target.
    #
    # For general information about tags, including the format and syntax,
    # see [Tagging your Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ApplicationAutoScaling::ListTagsForResourceRequest, ::AWS::ApplicationAutoScaling::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException]

    # Creates or updates a scaling policy for an Application Auto Scaling
    # scalable target.
    #
    # Each scalable target is identified by a service namespace, resource
    # ID, and scalable dimension. A scaling policy applies to the scalable
    # target identified by those three attributes. You cannot create a
    # scaling policy until you have registered the resource as a scalable
    # target.
    #
    # Multiple scaling policies can be in force at the same time for the
    # same scalable target. You can have one or more target tracking scaling
    # policies, one or more step scaling policies, or both. However, there
    # is a chance that multiple policies could conflict, instructing the
    # scalable target to scale out or in at the same time. Application Auto
    # Scaling gives precedence to the policy that provides the largest
    # capacity for both scale out and scale in. For example, if one policy
    # increases capacity by 3, another policy increases capacity by 200
    # percent, and the current capacity is 10, Application Auto Scaling uses
    # the policy with the highest calculated capacity (200% of 10 = 20) and
    # scales out to 30.
    #
    # We recommend caution, however, when using target tracking scaling
    # policies with step scaling policies because conflicts between these
    # policies can cause undesirable behavior. For example, if the step
    # scaling policy initiates a scale-in activity before the target
    # tracking policy is ready to scale in, the scale-in activity will not
    # be blocked. After the scale-in activity completes, the target tracking
    # policy could instruct the scalable target to scale out again.
    #
    # For more information, see [Target tracking scaling
    # policies](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-target-tracking.html),
    # [Step scaling
    # policies](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-step-scaling-policies.html),
    # and [Predictive scaling
    # policies](https://docs.aws.amazon.com/autoscaling/application/userguide/aas-create-predictive-scaling-policy.html)
    # in the *Application Auto Scaling User Guide*.
    #
    # **Note:**
    #
    # If a scalable target is deregistered, the scalable target is no longer
    # available to use scaling policies. Any scaling policies that were
    # specified for the scalable target are deleted.
    json_operation put_scaling_policy, "PutScalingPolicy", ::AWS::ApplicationAutoScaling::PutScalingPolicyRequest, ::AWS::ApplicationAutoScaling::PutScalingPolicyResponse,
      errors: [ConcurrentUpdateException, FailedResourceAccessException, InternalServiceException, LimitExceededException, ObjectNotFoundException, ValidationException]

    # Creates or updates a scheduled action for an Application Auto Scaling
    # scalable target.
    #
    # Each scalable target is identified by a service namespace, resource
    # ID, and scalable dimension. A scheduled action applies to the scalable
    # target identified by those three attributes. You cannot create a
    # scheduled action until you have registered the resource as a scalable
    # target.
    #
    # When you specify start and end times with a recurring schedule using a
    # cron expression or rates, they form the boundaries for when the
    # recurring action starts and stops.
    #
    # To update a scheduled action, specify the parameters that you want to
    # change. If you don't specify start and end times, the old values are
    # deleted.
    #
    # For more information, see [Scheduled
    # scaling](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-scheduled-scaling.html)
    # in the *Application Auto Scaling User Guide*.
    #
    # **Note:**
    #
    # If a scalable target is deregistered, the scalable target is no longer
    # available to run scheduled actions. Any scheduled actions that were
    # specified for the scalable target are deleted.
    json_operation put_scheduled_action, "PutScheduledAction", ::AWS::ApplicationAutoScaling::PutScheduledActionRequest, ::AWS::ApplicationAutoScaling::PutScheduledActionResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, LimitExceededException, ObjectNotFoundException, ValidationException]

    # Registers or updates a scalable target, which is the resource that you
    # want to scale.
    #
    # Scalable targets are uniquely identified by the combination of
    # resource ID, scalable dimension, and namespace, which represents some
    # capacity dimension of the underlying service.
    #
    # When you register a new scalable target, you must specify values for
    # the minimum and maximum capacity. If the specified resource is not
    # active in the target service, this operation does not change the
    # resource's current capacity. Otherwise, it changes the resource's
    # current capacity to a value that is inside of this range.
    #
    # If you add a scaling policy, current capacity is adjustable within the
    # specified range when scaling starts. Application Auto Scaling scaling
    # policies will not scale capacity to values that are outside of the
    # minimum and maximum range.
    #
    # After you register a scalable target, you do not need to register it
    # again to use other Application Auto Scaling operations. To see which
    # resources have been registered, use
    # [DescribeScalableTargets](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_DescribeScalableTargets.html).
    # You can also view the scaling policies for a service namespace by
    # using
    # [DescribeScalableTargets](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_DescribeScalableTargets.html).
    # If you no longer need a scalable target, you can deregister it by
    # using
    # [DeregisterScalableTarget](https://docs.aws.amazon.com/autoscaling/application/APIReference/API_DeregisterScalableTarget.html).
    #
    # To update a scalable target, specify the parameters that you want to
    # change. Include the parameters that identify the scalable target:
    # resource ID, scalable dimension, and namespace. Any parameters that
    # you don't specify are not changed by this update request.
    #
    # **Note:**
    #
    # If you call the `RegisterScalableTarget` API operation to create a
    # scalable target, there might be a brief delay until the operation
    # achieves [eventual
    # consistency](https://en.wikipedia.org/wiki/Eventual_consistency). You
    # might become aware of this brief delay if you get unexpected errors
    # when performing sequential operations. The typical strategy is to
    # retry the request, and some Amazon Web Services SDKs include automatic
    # backoff and retry logic.
    #
    # If you call the `RegisterScalableTarget` API operation to update an
    # existing scalable target, Application Auto Scaling retrieves the
    # current capacity of the resource. If it's below the minimum capacity
    # or above the maximum capacity, Application Auto Scaling adjusts the
    # capacity of the scalable target to place it within these bounds, even
    # if you don't include the `MinCapacity` or `MaxCapacity` request
    # parameters.
    json_operation register_scalable_target, "RegisterScalableTarget", ::AWS::ApplicationAutoScaling::RegisterScalableTargetRequest, ::AWS::ApplicationAutoScaling::RegisterScalableTargetResponse,
      errors: [ConcurrentUpdateException, InternalServiceException, LimitExceededException, ValidationException]

    # Adds or edits tags on an Application Auto Scaling scalable target.
    #
    # Each tag consists of a tag key and a tag value, which are both
    # case-sensitive strings. To add a tag, specify a new tag key and a tag
    # value. To edit a tag, specify an existing tag key and a new tag value.
    #
    # You can use this operation to tag an Application Auto Scaling scalable
    # target, but you cannot tag a scaling policy or scheduled action.
    #
    # You can also add tags to an Application Auto Scaling scalable target
    # while creating it (`RegisterScalableTarget`).
    #
    # For general information about tags, including the format and syntax,
    # see [Tagging your Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*.
    #
    # Use tags to control access to a scalable target. For more information,
    # see [Tagging support for Application Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/application/userguide/resource-tagging-support.html)
    # in the *Application Auto Scaling User Guide*.
    json_operation tag_resource, "TagResource", ::AWS::ApplicationAutoScaling::TagResourceRequest, ::AWS::ApplicationAutoScaling::TagResourceResponse,
      errors: [ResourceNotFoundException, TooManyTagsException, ValidationException]

    # Deletes tags from an Application Auto Scaling scalable target. To
    # delete a tag, specify the tag key and the Application Auto Scaling
    # scalable target.
    json_operation untag_resource, "UntagResource", ::AWS::ApplicationAutoScaling::UntagResourceRequest, ::AWS::ApplicationAutoScaling::UntagResourceResponse,
      errors: [ResourceNotFoundException, ValidationException]

    def describe_scalable_targets_pages(input : DescribeScalableTargetsRequest) : ::Iterator(DescribeScalableTargetsResponse)
      Paginators::DescribeScalableTargets.new(self, input)
    end

    define_kwargs_overload(:describe_scalable_targets_pages, DescribeScalableTargetsRequest, ::Iterator(DescribeScalableTargetsResponse))

    def describe_scalable_targets_each_item(input : DescribeScalableTargetsRequest) : ::Iterator(ScalableTarget)
      describe_scalable_targets_pages(input).flat_map do |page|
        page.scalable_targets || ::Array(ScalableTarget?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_scalable_targets_each_item, DescribeScalableTargetsRequest, ::Iterator(ScalableTarget))

    def describe_scaling_activities_pages(input : DescribeScalingActivitiesRequest) : ::Iterator(DescribeScalingActivitiesResponse)
      Paginators::DescribeScalingActivities.new(self, input)
    end

    define_kwargs_overload(:describe_scaling_activities_pages, DescribeScalingActivitiesRequest, ::Iterator(DescribeScalingActivitiesResponse))

    def describe_scaling_activities_each_item(input : DescribeScalingActivitiesRequest) : ::Iterator(ScalingActivity)
      describe_scaling_activities_pages(input).flat_map do |page|
        page.scaling_activities || ::Array(ScalingActivity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_scaling_activities_each_item, DescribeScalingActivitiesRequest, ::Iterator(ScalingActivity))

    def describe_scaling_policies_pages(input : DescribeScalingPoliciesRequest) : ::Iterator(DescribeScalingPoliciesResponse)
      Paginators::DescribeScalingPolicies.new(self, input)
    end

    define_kwargs_overload(:describe_scaling_policies_pages, DescribeScalingPoliciesRequest, ::Iterator(DescribeScalingPoliciesResponse))

    def describe_scaling_policies_each_item(input : DescribeScalingPoliciesRequest) : ::Iterator(ScalingPolicy)
      describe_scaling_policies_pages(input).flat_map do |page|
        page.scaling_policies || ::Array(ScalingPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_scaling_policies_each_item, DescribeScalingPoliciesRequest, ::Iterator(ScalingPolicy))

    def describe_scheduled_actions_pages(input : DescribeScheduledActionsRequest) : ::Iterator(DescribeScheduledActionsResponse)
      Paginators::DescribeScheduledActions.new(self, input)
    end

    define_kwargs_overload(:describe_scheduled_actions_pages, DescribeScheduledActionsRequest, ::Iterator(DescribeScheduledActionsResponse))

    def describe_scheduled_actions_each_item(input : DescribeScheduledActionsRequest) : ::Iterator(ScheduledAction)
      describe_scheduled_actions_pages(input).flat_map do |page|
        page.scheduled_actions || ::Array(ScheduledAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_scheduled_actions_each_item, DescribeScheduledActionsRequest, ::Iterator(ScheduledAction))
    OPERATIONS = {
      {name: :delete_scaling_policy, input: DeleteScalingPolicyRequest, output: DeleteScalingPolicyResponse, kind: :request},
      {name: :delete_scheduled_action, input: DeleteScheduledActionRequest, output: DeleteScheduledActionResponse, kind: :request},
      {name: :deregister_scalable_target, input: DeregisterScalableTargetRequest, output: DeregisterScalableTargetResponse, kind: :request},
      {name: :describe_scalable_targets, input: DescribeScalableTargetsRequest, output: DescribeScalableTargetsResponse, kind: :request},
      {name: :describe_scaling_activities, input: DescribeScalingActivitiesRequest, output: DescribeScalingActivitiesResponse, kind: :request},
      {name: :describe_scaling_policies, input: DescribeScalingPoliciesRequest, output: DescribeScalingPoliciesResponse, kind: :request},
      {name: :describe_scheduled_actions, input: DescribeScheduledActionsRequest, output: DescribeScheduledActionsResponse, kind: :request},
      {name: :get_predictive_scaling_forecast, input: GetPredictiveScalingForecastRequest, output: GetPredictiveScalingForecastResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_scaling_policy, input: PutScalingPolicyRequest, output: PutScalingPolicyResponse, kind: :request},
      {name: :put_scheduled_action, input: PutScheduledActionRequest, output: PutScheduledActionResponse, kind: :request},
      {name: :register_scalable_target, input: RegisterScalableTargetRequest, output: RegisterScalableTargetResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
