require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::AutoScaling
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("autoscaling", "2011-01-01", config, sdk_id: "Auto Scaling")
    end

    # Attaches one or more EC2 instances to the specified Auto Scaling
    # group.
    #
    # When you attach instances, Amazon EC2 Auto Scaling increases the
    # desired capacity of the group by the number of instances being
    # attached. If the number of instances being attached plus the desired
    # capacity of the group exceeds the maximum size of the group, the
    # operation fails.
    #
    # If there is a Classic Load Balancer attached to your Auto Scaling
    # group, the instances are also registered with the load balancer. If
    # there are target groups attached to your Auto Scaling group, the
    # instances are also registered with the target groups.
    #
    # For more information, see [Detach or attach
    # instances](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-detach-attach-instances.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation attach_instances, "AttachInstances", ::AWS::AutoScaling::AttachInstancesQuery, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, ServiceLinkedRoleFailure]

    # **Note:**
    #
    # This API operation is superseded by
    # [AttachTrafficSources](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_AttachTrafficSources.html),
    # which can attach multiple traffic sources types. We recommend using
    # `AttachTrafficSources` to simplify how you manage traffic sources.
    # However, we continue to support `AttachLoadBalancers`. You can use
    # both the original `AttachLoadBalancers` API operation and
    # `AttachTrafficSources` on the same Auto Scaling group.
    #
    # Attaches one or more Classic Load Balancers to the specified Auto
    # Scaling group. Amazon EC2 Auto Scaling registers the running instances
    # with these Classic Load Balancers.
    #
    # To describe the load balancers for an Auto Scaling group, call the
    # [DescribeLoadBalancers](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeLoadBalancers.html)
    # API. To detach a load balancer from the Auto Scaling group, call the
    # [DetachLoadBalancers](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DetachLoadBalancers.html)
    # API.
    #
    # This operation is additive and does not detach existing Classic Load
    # Balancers or target groups from the Auto Scaling group.
    #
    # For more information, see [Use Elastic Load Balancing to distribute
    # traffic across the instances in your Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/autoscaling-load-balancer.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation attach_load_balancers, "AttachLoadBalancers", ::AWS::AutoScaling::AttachLoadBalancersType, ::AWS::AutoScaling::AttachLoadBalancersResultType,
      errors: [{InstanceRefreshInProgressFault, "InstanceRefreshInProgress", "InstanceRefreshInProgressFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, ServiceLinkedRoleFailure]

    # **Note:**
    #
    # This API operation is superseded by
    # [AttachTrafficSources](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_AttachTrafficSources.html),
    # which can attach multiple traffic sources types. We recommend using
    # `AttachTrafficSources` to simplify how you manage traffic sources.
    # However, we continue to support `AttachLoadBalancerTargetGroups`. You
    # can use both the original `AttachLoadBalancerTargetGroups` API
    # operation and `AttachTrafficSources` on the same Auto Scaling group.
    #
    # Attaches one or more target groups to the specified Auto Scaling
    # group.
    #
    # This operation is used with the following load balancer types:
    #
    # - Application Load Balancer - Operates at the application layer (layer
    #   7) and supports HTTP and HTTPS.
    # - Network Load Balancer - Operates at the transport layer (layer 4)
    #   and supports TCP, TLS, and UDP.
    # - Gateway Load Balancer - Operates at the network layer (layer 3).
    #
    # To describe the target groups for an Auto Scaling group, call the
    # [DescribeLoadBalancerTargetGroups](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeLoadBalancerTargetGroups.html)
    # API. To detach the target group from the Auto Scaling group, call the
    # [DetachLoadBalancerTargetGroups](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DetachLoadBalancerTargetGroups.html)
    # API.
    #
    # This operation is additive and does not detach existing target groups
    # or Classic Load Balancers from the Auto Scaling group.
    #
    # For more information, see [Use Elastic Load Balancing to distribute
    # traffic across the instances in your Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/autoscaling-load-balancer.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation attach_load_balancer_target_groups, "AttachLoadBalancerTargetGroups", ::AWS::AutoScaling::AttachLoadBalancerTargetGroupsType, ::AWS::AutoScaling::AttachLoadBalancerTargetGroupsResultType,
      errors: [{InstanceRefreshInProgressFault, "InstanceRefreshInProgress", "InstanceRefreshInProgressFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, ServiceLinkedRoleFailure]

    # Attaches one or more traffic sources to the specified Auto Scaling
    # group.
    #
    # You can use any of the following as traffic sources for an Auto
    # Scaling group:
    #
    # - Application Load Balancer
    # - Classic Load Balancer
    # - Gateway Load Balancer
    # - Network Load Balancer
    # - VPC Lattice
    #
    # This operation is additive and does not detach existing traffic
    # sources from the Auto Scaling group.
    #
    # After the operation completes, use the
    # [DescribeTrafficSources](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeTrafficSources.html)
    # API to return details about the state of the attachments between
    # traffic sources and your Auto Scaling group. To detach a traffic
    # source from the Auto Scaling group, call the
    # [DetachTrafficSources](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DetachTrafficSources.html)
    # API.
    query_operation attach_traffic_sources, "AttachTrafficSources", ::AWS::AutoScaling::AttachTrafficSourcesType, ::AWS::AutoScaling::AttachTrafficSourcesResultType,
      errors: [{InstanceRefreshInProgressFault, "InstanceRefreshInProgress", "InstanceRefreshInProgressFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, ServiceLinkedRoleFailure]

    # Deletes one or more scheduled actions for the specified Auto Scaling
    # group.
    query_operation batch_delete_scheduled_action, "BatchDeleteScheduledAction", ::AWS::AutoScaling::BatchDeleteScheduledActionType, ::AWS::AutoScaling::BatchDeleteScheduledActionAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Creates or updates one or more scheduled scaling actions for an Auto
    # Scaling group.
    query_operation batch_put_scheduled_update_group_action, "BatchPutScheduledUpdateGroupAction", ::AWS::AutoScaling::BatchPutScheduledUpdateGroupActionType, ::AWS::AutoScaling::BatchPutScheduledUpdateGroupActionAnswer,
      errors: [{AlreadyExistsFault, "AlreadyExists", "AlreadyExistsFault"}, {LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Cancels an instance refresh or rollback that is in progress. If an
    # instance refresh or rollback is not in progress, an
    # `ActiveInstanceRefreshNotFound` error occurs.
    #
    # This operation is part of the [instance refresh
    # feature](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-instance-refresh.html)
    # in Amazon EC2 Auto Scaling, which helps you update instances in your
    # Auto Scaling group after you make configuration changes.
    #
    # When you cancel an instance refresh, this does not roll back any
    # changes that it made. Use the
    # [RollbackInstanceRefresh](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_RollbackInstanceRefresh.html)
    # API to roll back instead.
    query_operation cancel_instance_refresh, "CancelInstanceRefresh", ::AWS::AutoScaling::CancelInstanceRefreshType, ::AWS::AutoScaling::CancelInstanceRefreshAnswer,
      errors: [{ActiveInstanceRefreshNotFoundFault, "ActiveInstanceRefreshNotFound", "ActiveInstanceRefreshNotFoundFault"}, {LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Completes the lifecycle action for the specified token or instance
    # with the specified result.
    #
    # This step is a part of the procedure for adding a lifecycle hook to an
    # Auto Scaling group:
    #
    # - (Optional) Create a launch template or launch configuration with a
    #   user data script that runs while an instance is in a wait state due
    #   to a lifecycle hook.
    # - (Optional) Create a Lambda function and a rule that allows Amazon
    #   EventBridge to invoke your Lambda function when an instance is put
    #   into a wait state due to a lifecycle hook.
    # - (Optional) Create a notification target and an IAM role. The target
    #   can be either an Amazon SQS queue or an Amazon SNS topic. The role
    #   allows Amazon EC2 Auto Scaling to publish lifecycle notifications to
    #   the target.
    # - Create the lifecycle hook. Specify whether the hook is used when the
    #   instances launch or terminate.
    # - If you need more time, record the lifecycle action heartbeat to keep
    #   the instance in a wait state.
    # - **If you finish before the timeout period ends, send a callback by
    #   using the
    #   [CompleteLifecycleAction](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_CompleteLifecycleAction.html)
    #   API call.**
    #
    # For more information, see [Complete a lifecycle
    # action](https://docs.aws.amazon.com/autoscaling/ec2/userguide/completing-lifecycle-hooks.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation complete_lifecycle_action, "CompleteLifecycleAction", ::AWS::AutoScaling::CompleteLifecycleActionType, ::AWS::AutoScaling::CompleteLifecycleActionAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # **We strongly recommend using a launch template when calling this
    # operation to ensure full functionality for Amazon EC2 Auto Scaling and
    # Amazon EC2.**
    #
    # Creates an Auto Scaling group with the specified name and attributes.
    #
    # If you exceed your maximum limit of Auto Scaling groups, the call
    # fails. To query this limit, call the
    # [DescribeAccountLimits](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeAccountLimits.html)
    # API. For information about updating this limit, see [Quotas for Amazon
    # EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-quotas.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # If you're new to Amazon EC2 Auto Scaling, see the introductory
    # tutorials in [Get started with Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/get-started-with-ec2-auto-scaling.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # Every Auto Scaling group has three size properties (`DesiredCapacity`,
    # `MaxSize`, and `MinSize`). Usually, you set these sizes based on a
    # specific number of instances. However, if you configure a mixed
    # instances policy that defines weights for the instance types, you must
    # specify these sizes with the same units that you use for weighting
    # instances.
    query_operation create_auto_scaling_group, "CreateAutoScalingGroup", ::AWS::AutoScaling::CreateAutoScalingGroupType, nil, return_type: Nil,
      errors: [{AlreadyExistsFault, "AlreadyExists", "AlreadyExistsFault"}, {LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, ServiceLinkedRoleFailure]

    # Creates a launch configuration.
    #
    # If you exceed your maximum limit of launch configurations, the call
    # fails. To query this limit, call the
    # [DescribeAccountLimits](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeAccountLimits.html)
    # API. For information about updating this limit, see [Quotas for Amazon
    # EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-quotas.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # For more information, see [Launch
    # configurations](https://docs.aws.amazon.com/autoscaling/ec2/userguide/launch-configurations.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # **Note:**
    #
    # Amazon EC2 Auto Scaling configures instances launched as part of an
    # Auto Scaling group using either a launch template or a launch
    # configuration. We strongly recommend that you do not use launch
    # configurations. They do not provide full functionality for Amazon EC2
    # Auto Scaling or Amazon EC2. For information about using launch
    # templates, see [Launch
    # templates](https://docs.aws.amazon.com/autoscaling/ec2/userguide/launch-templates.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation create_launch_configuration, "CreateLaunchConfiguration", ::AWS::AutoScaling::CreateLaunchConfigurationType, nil, return_type: Nil,
      errors: [{AlreadyExistsFault, "AlreadyExists", "AlreadyExistsFault"}, {LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Creates or updates tags for the specified Auto Scaling group.
    #
    # When you specify a tag with a key that already exists, the operation
    # overwrites the previous tag definition, and you do not get an error
    # message.
    #
    # For more information, see [Tag Auto Scaling groups and
    # instances](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-tagging.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation create_or_update_tags, "CreateOrUpdateTags", ::AWS::AutoScaling::CreateOrUpdateTagsType, nil, return_type: Nil,
      errors: [{AlreadyExistsFault, "AlreadyExists", "AlreadyExistsFault"}, {LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, {ResourceInUseFault, "ResourceInUse", "ResourceInUseFault"}]

    # Deletes the specified Auto Scaling group.
    #
    # If the group has instances or scaling activities in progress, you must
    # specify the option to force the deletion in order for it to succeed.
    # The force delete operation will also terminate the EC2 instances. If
    # the group has a warm pool, the force delete option also deletes the
    # warm pool.
    #
    # To remove instances from the Auto Scaling group before deleting it,
    # call the
    # [DetachInstances](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DetachInstances.html)
    # API with the list of instances and the option to decrement the desired
    # capacity. This ensures that Amazon EC2 Auto Scaling does not launch
    # replacement instances.
    #
    # To terminate all instances before deleting the Auto Scaling group,
    # call the
    # [UpdateAutoScalingGroup](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_UpdateAutoScalingGroup.html)
    # API and set the minimum size and desired capacity of the Auto Scaling
    # group to zero.
    #
    # If the group has scaling policies, deleting the group deletes the
    # policies, the underlying alarm actions, and any alarm that no longer
    # has an associated action.
    #
    # For more information, see [Delete your Auto Scaling
    # infrastructure](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-process-shutdown.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation delete_auto_scaling_group, "DeleteAutoScalingGroup", ::AWS::AutoScaling::DeleteAutoScalingGroupType, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, {ResourceInUseFault, "ResourceInUse", "ResourceInUseFault"}, {ScalingActivityInProgressFault, "ScalingActivityInProgress", "ScalingActivityInProgressFault"}]

    # Deletes the specified launch configuration.
    #
    # The launch configuration must not be attached to an Auto Scaling
    # group. When this call completes, the launch configuration is no longer
    # available for use.
    query_operation delete_launch_configuration, "DeleteLaunchConfiguration", ::AWS::AutoScaling::LaunchConfigurationNameType, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, {ResourceInUseFault, "ResourceInUse", "ResourceInUseFault"}]

    # Deletes the specified lifecycle hook.
    #
    # If there are any outstanding lifecycle actions, they are completed
    # first (`ABANDON` for launching instances, `CONTINUE` for terminating
    # instances).
    query_operation delete_lifecycle_hook, "DeleteLifecycleHook", ::AWS::AutoScaling::DeleteLifecycleHookType, ::AWS::AutoScaling::DeleteLifecycleHookAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Deletes the specified notification.
    query_operation delete_notification_configuration, "DeleteNotificationConfiguration", ::AWS::AutoScaling::DeleteNotificationConfigurationType, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Deletes the specified scaling policy.
    #
    # Deleting either a step scaling policy or a simple scaling policy
    # deletes the underlying alarm action, but does not delete the alarm,
    # even if it no longer has an associated action.
    #
    # For more information, see [Delete a scaling
    # policy](https://docs.aws.amazon.com/autoscaling/ec2/userguide/deleting-scaling-policy.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation delete_policy, "DeletePolicy", ::AWS::AutoScaling::DeletePolicyType, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, ServiceLinkedRoleFailure]

    # Deletes the specified scheduled action.
    query_operation delete_scheduled_action, "DeleteScheduledAction", ::AWS::AutoScaling::DeleteScheduledActionType, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Deletes the specified tags.
    query_operation delete_tags, "DeleteTags", ::AWS::AutoScaling::DeleteTagsType, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, {ResourceInUseFault, "ResourceInUse", "ResourceInUseFault"}]

    # Deletes the warm pool for the specified Auto Scaling group.
    #
    # For more information, see [Warm pools for Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-warm-pools.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation delete_warm_pool, "DeleteWarmPool", ::AWS::AutoScaling::DeleteWarmPoolType, ::AWS::AutoScaling::DeleteWarmPoolAnswer,
      errors: [{LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, {ResourceInUseFault, "ResourceInUse", "ResourceInUseFault"}, {ScalingActivityInProgressFault, "ScalingActivityInProgress", "ScalingActivityInProgressFault"}]

    # Describes the current Amazon EC2 Auto Scaling resource quotas for your
    # account.
    #
    # When you establish an Amazon Web Services account, the account has
    # initial quotas on the maximum number of Auto Scaling groups and launch
    # configurations that you can create in a given Region. For more
    # information, see [Quotas for Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-quotas.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation describe_account_limits, "DescribeAccountLimits", nil, ::AWS::AutoScaling::DescribeAccountLimitsAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Describes the current Amazon EC2 Auto Scaling account settings for
    # your account. Account settings are a framework that allows you to
    # enable or disable features for your account. The framework also gives
    # you visibility into features that will be enforced by a given date,
    # providing a time window to prepare for backwards-incompatible changes.
    query_operation describe_account_settings, "DescribeAccountSettings", ::AWS::AutoScaling::DescribeAccountSettingsType, ::AWS::AutoScaling::DescribeAccountSettingsAnswer,
      errors: [InvalidNextToken]

    # Describes the available adjustment types for step scaling and simple
    # scaling policies.
    #
    # The following adjustment types are supported:
    #
    # - `ChangeInCapacity`
    # - `ExactCapacity`
    # - `PercentChangeInCapacity`
    query_operation describe_adjustment_types, "DescribeAdjustmentTypes", nil, ::AWS::AutoScaling::DescribeAdjustmentTypesAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Gets information about the Auto Scaling groups in the account and
    # Region.
    #
    # If you specify Auto Scaling group names, the output includes
    # information for only the specified Auto Scaling groups. If you specify
    # filters, the output includes information for only those Auto Scaling
    # groups that meet the filter criteria. If you do not specify group
    # names or filters, the output includes information for all Auto Scaling
    # groups.
    #
    # This operation also returns information about instances in Auto
    # Scaling groups. To retrieve information about the instances in a warm
    # pool, you must call the
    # [DescribeWarmPool](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeWarmPool.html)
    # API.
    query_operation describe_auto_scaling_groups, "DescribeAutoScalingGroups", ::AWS::AutoScaling::AutoScalingGroupNamesType, ::AWS::AutoScaling::AutoScalingGroupsType,
      errors: [InvalidNextToken, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Gets information about the Auto Scaling instances in the account and
    # Region.
    query_operation describe_auto_scaling_instances, "DescribeAutoScalingInstances", ::AWS::AutoScaling::DescribeAutoScalingInstancesType, ::AWS::AutoScaling::AutoScalingInstancesType,
      errors: [InvalidNextToken, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Describes the notification types that are supported by Amazon EC2 Auto
    # Scaling.
    query_operation describe_auto_scaling_notification_types, "DescribeAutoScalingNotificationTypes", nil, ::AWS::AutoScaling::DescribeAutoScalingNotificationTypesAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Gets information about the instance refreshes for the specified Auto
    # Scaling group from the previous six weeks.
    #
    # This operation is part of the [instance refresh
    # feature](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-instance-refresh.html)
    # in Amazon EC2 Auto Scaling, which helps you update instances in your
    # Auto Scaling group after you make configuration changes.
    #
    # To help you determine the status of an instance refresh, Amazon EC2
    # Auto Scaling returns information about the instance refreshes you
    # previously initiated, including their status, start time, end time,
    # the percentage of the instance refresh that is complete, and the
    # number of instances remaining to update before the instance refresh is
    # complete. If a rollback is initiated while an instance refresh is in
    # progress, Amazon EC2 Auto Scaling also returns information about the
    # rollback of the instance refresh.
    query_operation describe_instance_refreshes, "DescribeInstanceRefreshes", ::AWS::AutoScaling::DescribeInstanceRefreshesType, ::AWS::AutoScaling::DescribeInstanceRefreshesAnswer,
      errors: [InvalidNextToken, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Gets information about the launch configurations in the account and
    # Region.
    query_operation describe_launch_configurations, "DescribeLaunchConfigurations", ::AWS::AutoScaling::LaunchConfigurationNamesType, ::AWS::AutoScaling::LaunchConfigurationsType,
      errors: [InvalidNextToken, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Gets information about the lifecycle hooks for the specified Auto
    # Scaling group.
    query_operation describe_lifecycle_hooks, "DescribeLifecycleHooks", ::AWS::AutoScaling::DescribeLifecycleHooksType, ::AWS::AutoScaling::DescribeLifecycleHooksAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Describes the available types of lifecycle hooks.
    #
    # The following hook types are supported:
    #
    # - `autoscaling:EC2_INSTANCE_LAUNCHING`
    # - `autoscaling:EC2_INSTANCE_TERMINATING`
    query_operation describe_lifecycle_hook_types, "DescribeLifecycleHookTypes", nil, ::AWS::AutoScaling::DescribeLifecycleHookTypesAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # **Note:**
    #
    # This API operation is superseded by
    # [DescribeTrafficSources](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeTrafficSources.html),
    # which can describe multiple traffic sources types. We recommend using
    # `DescribeTrafficSources` to simplify how you manage traffic sources.
    # However, we continue to support `DescribeLoadBalancers`. You can use
    # both the original `DescribeLoadBalancers` API operation and
    # `DescribeTrafficSources` on the same Auto Scaling group.
    #
    # Gets information about the load balancers for the specified Auto
    # Scaling group.
    #
    # This operation describes only Classic Load Balancers. If you have
    # Application Load Balancers, Network Load Balancers, or Gateway Load
    # Balancers, use the
    # [DescribeLoadBalancerTargetGroups](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeLoadBalancerTargetGroups.html)
    # API instead.
    #
    # To determine the attachment status of the load balancer, use the
    # `State` element in the response. When you attach a load balancer to an
    # Auto Scaling group, the initial `State` value is `Adding`. The state
    # transitions to `Added` after all Auto Scaling instances are registered
    # with the load balancer. If Elastic Load Balancing health checks are
    # enabled for the Auto Scaling group, the state transitions to
    # `InService` after at least one Auto Scaling instance passes the health
    # check. When the load balancer is in the `InService` state, Amazon EC2
    # Auto Scaling can terminate and replace any instances that are reported
    # as unhealthy. If no registered instances pass the health checks, the
    # load balancer doesn't enter the `InService` state.
    #
    # Load balancers also have an `InService` state if you attach them in
    # the
    # [CreateAutoScalingGroup](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_CreateAutoScalingGroup.html)
    # API call. If your load balancer state is `InService`, but it is not
    # working properly, check the scaling activities by calling
    # [DescribeScalingActivities](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeScalingActivities.html)
    # and take any corrective actions necessary.
    #
    # For help with failed health checks, see [Troubleshooting Amazon EC2
    # Auto Scaling: Health
    # checks](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ts-as-healthchecks.html)
    # in the *Amazon EC2 Auto Scaling User Guide*. For more information, see
    # [Use Elastic Load Balancing to distribute traffic across the instances
    # in your Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/autoscaling-load-balancer.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation describe_load_balancers, "DescribeLoadBalancers", ::AWS::AutoScaling::DescribeLoadBalancersRequest, ::AWS::AutoScaling::DescribeLoadBalancersResponse,
      errors: [InvalidNextToken, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # **Note:**
    #
    # This API operation is superseded by
    # [DescribeTrafficSources](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeTrafficSources.html),
    # which can describe multiple traffic sources types. We recommend using
    # `DetachTrafficSources` to simplify how you manage traffic sources.
    # However, we continue to support `DescribeLoadBalancerTargetGroups`.
    # You can use both the original `DescribeLoadBalancerTargetGroups` API
    # operation and `DescribeTrafficSources` on the same Auto Scaling group.
    #
    # Gets information about the Elastic Load Balancing target groups for
    # the specified Auto Scaling group.
    #
    # To determine the attachment status of the target group, use the
    # `State` element in the response. When you attach a target group to an
    # Auto Scaling group, the initial `State` value is `Adding`. The state
    # transitions to `Added` after all Auto Scaling instances are registered
    # with the target group. If Elastic Load Balancing health checks are
    # enabled for the Auto Scaling group, the state transitions to
    # `InService` after at least one Auto Scaling instance passes the health
    # check. When the target group is in the `InService` state, Amazon EC2
    # Auto Scaling can terminate and replace any instances that are reported
    # as unhealthy. If no registered instances pass the health checks, the
    # target group doesn't enter the `InService` state.
    #
    # Target groups also have an `InService` state if you attach them in the
    # [CreateAutoScalingGroup](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_CreateAutoScalingGroup.html)
    # API call. If your target group state is `InService`, but it is not
    # working properly, check the scaling activities by calling
    # [DescribeScalingActivities](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeScalingActivities.html)
    # and take any corrective actions necessary.
    #
    # For help with failed health checks, see [Troubleshooting Amazon EC2
    # Auto Scaling: Health
    # checks](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ts-as-healthchecks.html)
    # in the *Amazon EC2 Auto Scaling User Guide*. For more information, see
    # [Use Elastic Load Balancing to distribute traffic across the instances
    # in your Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/autoscaling-load-balancer.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # **Note:**
    #
    # You can use this operation to describe target groups that were
    # attached by using
    # [AttachLoadBalancerTargetGroups](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_AttachLoadBalancerTargetGroups.html),
    # but not for target groups that were attached by using
    # [AttachTrafficSources](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_AttachTrafficSources.html).
    query_operation describe_load_balancer_target_groups, "DescribeLoadBalancerTargetGroups", ::AWS::AutoScaling::DescribeLoadBalancerTargetGroupsRequest, ::AWS::AutoScaling::DescribeLoadBalancerTargetGroupsResponse,
      errors: [InvalidNextToken, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Describes the available CloudWatch metrics for Amazon EC2 Auto
    # Scaling.
    query_operation describe_metric_collection_types, "DescribeMetricCollectionTypes", nil, ::AWS::AutoScaling::DescribeMetricCollectionTypesAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Gets information about the Amazon SNS notifications that are
    # configured for one or more Auto Scaling groups.
    query_operation describe_notification_configurations, "DescribeNotificationConfigurations", ::AWS::AutoScaling::DescribeNotificationConfigurationsType, ::AWS::AutoScaling::DescribeNotificationConfigurationsAnswer,
      errors: [InvalidNextToken, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Gets information about the scaling policies in the account and Region.
    query_operation describe_policies, "DescribePolicies", ::AWS::AutoScaling::DescribePoliciesType, ::AWS::AutoScaling::PoliciesType,
      errors: [InvalidNextToken, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, ServiceLinkedRoleFailure]

    # Gets information about the scaling activities in the account and
    # Region.
    #
    # When scaling events occur, you see a record of the scaling activity in
    # the scaling activities. For more information, see [Verify a scaling
    # activity for an Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-verify-scaling-activity.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # If the scaling event succeeds, the value of the `StatusCode` element
    # in the response is `Successful`. If an attempt to launch instances
    # failed, the `StatusCode` value is `Failed` or `Cancelled` and the
    # `StatusMessage` element in the response indicates the cause of the
    # failure. For help interpreting the `StatusMessage`, see
    # [Troubleshooting Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/CHAP_Troubleshooting.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation describe_scaling_activities, "DescribeScalingActivities", ::AWS::AutoScaling::DescribeScalingActivitiesType, ::AWS::AutoScaling::ActivitiesType,
      errors: [InvalidNextToken, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Describes the scaling process types for use with the
    # [ResumeProcesses](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_ResumeProcesses.html)
    # and
    # [SuspendProcesses](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_SuspendProcesses.html)
    # APIs.
    query_operation describe_scaling_process_types, "DescribeScalingProcessTypes", nil, ::AWS::AutoScaling::ProcessesType,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Gets information about the scheduled actions that haven't run or that
    # have not reached their end time.
    #
    # To describe the scaling activities for scheduled actions that have
    # already run, call the
    # [DescribeScalingActivities](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeScalingActivities.html)
    # API.
    query_operation describe_scheduled_actions, "DescribeScheduledActions", ::AWS::AutoScaling::DescribeScheduledActionsType, ::AWS::AutoScaling::ScheduledActionsType,
      errors: [InvalidNextToken, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Describes the specified tags.
    #
    # You can use filters to limit the results. For example, you can query
    # for the tags for a specific Auto Scaling group. You can specify
    # multiple values for a filter. A tag must match at least one of the
    # specified values for it to be included in the results.
    #
    # You can also specify multiple filters. The result includes information
    # for a particular tag only if it matches all the filters. If there's no
    # match, no special message is returned.
    #
    # For more information, see [Tag Auto Scaling groups and
    # instances](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-tagging.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation describe_tags, "DescribeTags", ::AWS::AutoScaling::DescribeTagsType, ::AWS::AutoScaling::TagsType,
      errors: [InvalidNextToken, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Describes the termination policies supported by Amazon EC2 Auto
    # Scaling.
    #
    # For more information, see [Configure termination policies for Amazon
    # EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-termination-policies.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation describe_termination_policy_types, "DescribeTerminationPolicyTypes", nil, ::AWS::AutoScaling::DescribeTerminationPolicyTypesAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Gets information about the traffic sources for the specified Auto
    # Scaling group.
    #
    # You can optionally provide a traffic source type. If you provide a
    # traffic source type, then the results only include that traffic source
    # type.
    #
    # If you do not provide a traffic source type, then the results include
    # all the traffic sources for the specified Auto Scaling group.
    query_operation describe_traffic_sources, "DescribeTrafficSources", ::AWS::AutoScaling::DescribeTrafficSourcesRequest, ::AWS::AutoScaling::DescribeTrafficSourcesResponse,
      errors: [InvalidNextToken, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Gets information about a warm pool and its instances.
    #
    # For more information, see [Warm pools for Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-warm-pools.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation describe_warm_pool, "DescribeWarmPool", ::AWS::AutoScaling::DescribeWarmPoolType, ::AWS::AutoScaling::DescribeWarmPoolAnswer,
      errors: [InvalidNextToken, {LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Removes one or more instances from the specified Auto Scaling group.
    #
    # After the instances are detached, you can manage them independent of
    # the Auto Scaling group.
    #
    # If you do not specify the option to decrement the desired capacity,
    # Amazon EC2 Auto Scaling launches instances to replace the ones that
    # are detached.
    #
    # If there is a Classic Load Balancer attached to the Auto Scaling
    # group, the instances are deregistered from the load balancer. If there
    # are target groups attached to the Auto Scaling group, the instances
    # are deregistered from the target groups.
    #
    # For more information, see [Detach or attach
    # instances](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-detach-attach-instances.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation detach_instances, "DetachInstances", ::AWS::AutoScaling::DetachInstancesQuery, ::AWS::AutoScaling::DetachInstancesAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # **Note:**
    #
    # This API operation is superseded by
    # [DetachTrafficSources](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DetachTrafficSources.html),
    # which can detach multiple traffic sources types. We recommend using
    # `DetachTrafficSources` to simplify how you manage traffic sources.
    # However, we continue to support `DetachLoadBalancers`. You can use
    # both the original `DetachLoadBalancers` API operation and
    # `DetachTrafficSources` on the same Auto Scaling group.
    #
    # Detaches one or more Classic Load Balancers from the specified Auto
    # Scaling group.
    #
    # This operation detaches only Classic Load Balancers. If you have
    # Application Load Balancers, Network Load Balancers, or Gateway Load
    # Balancers, use the
    # [DetachLoadBalancerTargetGroups](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DetachLoadBalancerTargetGroups.html)
    # API instead.
    #
    # When you detach a load balancer, it enters the `Removing` state while
    # deregistering the instances in the group. When all instances are
    # deregistered, then you can no longer describe the load balancer using
    # the
    # [DescribeLoadBalancers](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeLoadBalancers.html)
    # API call. The instances remain running.
    query_operation detach_load_balancers, "DetachLoadBalancers", ::AWS::AutoScaling::DetachLoadBalancersType, ::AWS::AutoScaling::DetachLoadBalancersResultType,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # **Note:**
    #
    # This API operation is superseded by
    # [DetachTrafficSources](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DetachTrafficSources.html),
    # which can detach multiple traffic sources types. We recommend using
    # `DetachTrafficSources` to simplify how you manage traffic sources.
    # However, we continue to support `DetachLoadBalancerTargetGroups`. You
    # can use both the original `DetachLoadBalancerTargetGroups` API
    # operation and `DetachTrafficSources` on the same Auto Scaling group.
    #
    # Detaches one or more target groups from the specified Auto Scaling
    # group.
    #
    # When you detach a target group, it enters the `Removing` state while
    # deregistering the instances in the group. When all instances are
    # deregistered, then you can no longer describe the target group using
    # the
    # [DescribeLoadBalancerTargetGroups](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeLoadBalancerTargetGroups.html)
    # API call. The instances remain running.
    #
    # **Note:**
    #
    # You can use this operation to detach target groups that were attached
    # by using
    # [AttachLoadBalancerTargetGroups](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_AttachLoadBalancerTargetGroups.html),
    # but not for target groups that were attached by using
    # [AttachTrafficSources](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_AttachTrafficSources.html).
    query_operation detach_load_balancer_target_groups, "DetachLoadBalancerTargetGroups", ::AWS::AutoScaling::DetachLoadBalancerTargetGroupsType, ::AWS::AutoScaling::DetachLoadBalancerTargetGroupsResultType,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Detaches one or more traffic sources from the specified Auto Scaling
    # group.
    #
    # When you detach a traffic source, it enters the `Removing` state while
    # deregistering the instances in the group. When all instances are
    # deregistered, then you can no longer describe the traffic source using
    # the
    # [DescribeTrafficSources](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeTrafficSources.html)
    # API call. The instances continue to run.
    query_operation detach_traffic_sources, "DetachTrafficSources", ::AWS::AutoScaling::DetachTrafficSourcesType, ::AWS::AutoScaling::DetachTrafficSourcesResultType,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Disables group metrics collection for the specified Auto Scaling
    # group.
    query_operation disable_metrics_collection, "DisableMetricsCollection", ::AWS::AutoScaling::DisableMetricsCollectionQuery, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Enables group metrics collection for the specified Auto Scaling group.
    #
    # You can use these metrics to track changes in an Auto Scaling group
    # and to set alarms on threshold values. You can view group metrics
    # using the Amazon EC2 Auto Scaling console or the CloudWatch console.
    # For more information, see [Monitor CloudWatch metrics for your Auto
    # Scaling groups and
    # instances](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-cloudwatch-monitoring.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation enable_metrics_collection, "EnableMetricsCollection", ::AWS::AutoScaling::EnableMetricsCollectionQuery, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Moves the specified instances into the standby state.
    #
    # If you choose to decrement the desired capacity of the Auto Scaling
    # group, the instances can enter standby as long as the desired capacity
    # of the Auto Scaling group after the instances are placed into standby
    # is equal to or greater than the minimum capacity of the group.
    #
    # If you choose not to decrement the desired capacity of the Auto
    # Scaling group, the Auto Scaling group launches new instances to
    # replace the instances on standby.
    #
    # For more information, see [Temporarily removing instances from your
    # Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-enter-exit-standby.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation enter_standby, "EnterStandby", ::AWS::AutoScaling::EnterStandbyQuery, ::AWS::AutoScaling::EnterStandbyAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Executes the specified policy. This can be useful for testing the
    # design of your scaling policy.
    query_operation execute_policy, "ExecutePolicy", ::AWS::AutoScaling::ExecutePolicyType, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, {ScalingActivityInProgressFault, "ScalingActivityInProgress", "ScalingActivityInProgressFault"}]

    # Moves the specified instances out of the standby state.
    #
    # After you put the instances back in service, the desired capacity is
    # incremented.
    #
    # For more information, see [Temporarily removing instances from your
    # Auto Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-enter-exit-standby.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation exit_standby, "ExitStandby", ::AWS::AutoScaling::ExitStandbyQuery, ::AWS::AutoScaling::ExitStandbyAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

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
    #
    # For more information, see [Predictive scaling for Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-predictive-scaling.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation get_predictive_scaling_forecast, "GetPredictiveScalingForecast", ::AWS::AutoScaling::GetPredictiveScalingForecastType, ::AWS::AutoScaling::GetPredictiveScalingForecastAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Launches a specified number of instances in an Auto Scaling group.
    # Returns instance IDs and other details if launch is successful or
    # error details if launch is unsuccessful.
    query_operation launch_instances, "LaunchInstances", ::AWS::AutoScaling::LaunchInstancesRequest, ::AWS::AutoScaling::LaunchInstancesResponse,
      errors: [{IdempotentCallInProgressFault, "IdempotentCallInProgress", "IdempotentCallInProgressFault"}, {IdempotentParameterMismatchError, "IdempotentParameterMismatch", "IdempotentParameterMismatchError"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}],
      idempotency_token: true

    # Modifies an account setting for your account. You can use this
    # operation to opt in or opt out of features provided through account
    # settings when permitted. Account settings give you control over
    # features that might have backwards-incompatible changes. When Amazon
    # EC2 Auto Scaling introduces such changes, account settings allow you
    # to test and adopt new features. Some account settings are enforced
    # after a specified date. This means that after the enforcement date,
    # you can no longer modify the setting.
    query_operation put_account_setting, "PutAccountSetting", ::AWS::AutoScaling::PutAccountSettingType, ::AWS::AutoScaling::PutAccountSettingAnswer

    # Creates or updates a lifecycle hook for the specified Auto Scaling
    # group.
    #
    # Lifecycle hooks let you create solutions that are aware of events in
    # the Auto Scaling instance lifecycle, and then perform a custom action
    # on instances when the corresponding lifecycle event occurs.
    #
    # This step is a part of the procedure for adding a lifecycle hook to an
    # Auto Scaling group:
    #
    # - (Optional) Create a launch template or launch configuration with a
    #   user data script that runs while an instance is in a wait state due
    #   to a lifecycle hook.
    # - (Optional) Create a Lambda function and a rule that allows Amazon
    #   EventBridge to invoke your Lambda function when an instance is put
    #   into a wait state due to a lifecycle hook.
    # - (Optional) Create a notification target and an IAM role. The target
    #   can be either an Amazon SQS queue or an Amazon SNS topic. The role
    #   allows Amazon EC2 Auto Scaling to publish lifecycle notifications to
    #   the target.
    # - **Create the lifecycle hook. Specify whether the hook is used when
    #   the instances launch or terminate.**
    # - If you need more time, record the lifecycle action heartbeat to keep
    #   the instance in a wait state using the
    #   [RecordLifecycleActionHeartbeat](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_RecordLifecycleActionHeartbeat.html)
    #   API call.
    # - If you finish before the timeout period ends, send a callback by
    #   using the
    #   [CompleteLifecycleAction](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_CompleteLifecycleAction.html)
    #   API call.
    #
    # For more information, see [Amazon EC2 Auto Scaling lifecycle
    # hooks](https://docs.aws.amazon.com/autoscaling/ec2/userguide/lifecycle-hooks.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # If you exceed your maximum limit of lifecycle hooks, which by default
    # is 50 per Auto Scaling group, the call fails.
    #
    # You can view the lifecycle hooks for an Auto Scaling group using the
    # [DescribeLifecycleHooks](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeLifecycleHooks.html)
    # API call. If you are no longer using a lifecycle hook, you can delete
    # it by calling the
    # [DeleteLifecycleHook](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DeleteLifecycleHook.html)
    # API.
    query_operation put_lifecycle_hook, "PutLifecycleHook", ::AWS::AutoScaling::PutLifecycleHookType, ::AWS::AutoScaling::PutLifecycleHookAnswer,
      errors: [{LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Configures an Auto Scaling group to send notifications when specified
    # events take place. Subscribers to the specified topic can have
    # messages delivered to an endpoint such as a web server or an email
    # address.
    #
    # This configuration overwrites any existing configuration.
    #
    # For more information, see [Amazon SNS notification options for Amazon
    # EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-sns-notifications.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # If you exceed your maximum limit of SNS topics, which is 10 per Auto
    # Scaling group, the call fails.
    query_operation put_notification_configuration, "PutNotificationConfiguration", ::AWS::AutoScaling::PutNotificationConfigurationType, nil, return_type: Nil,
      errors: [{LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, ServiceLinkedRoleFailure]

    # Creates or updates a scaling policy for an Auto Scaling group. Scaling
    # policies are used to scale an Auto Scaling group based on configurable
    # metrics. If no policies are defined, the dynamic scaling and
    # predictive scaling features are not used.
    #
    # For more information about using dynamic scaling, see [Target tracking
    # scaling
    # policies](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-scaling-target-tracking.html)
    # and [Step and simple scaling
    # policies](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-scaling-simple-step.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # For more information about using predictive scaling, see [Predictive
    # scaling for Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-predictive-scaling.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # You can view the scaling policies for an Auto Scaling group using the
    # [DescribePolicies](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribePolicies.html)
    # API call. If you are no longer using a scaling policy, you can delete
    # it by calling the
    # [DeletePolicy](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DeletePolicy.html)
    # API.
    query_operation put_scaling_policy, "PutScalingPolicy", ::AWS::AutoScaling::PutScalingPolicyType, ::AWS::AutoScaling::PolicyARNType,
      errors: [{LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, ServiceLinkedRoleFailure]

    # Creates or updates a scheduled scaling action for an Auto Scaling
    # group.
    #
    # For more information, see [Scheduled
    # scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-scheduled-scaling.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # You can view the scheduled actions for an Auto Scaling group using the
    # [DescribeScheduledActions](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeScheduledActions.html)
    # API call. If you are no longer using a scheduled action, you can
    # delete it by calling the
    # [DeleteScheduledAction](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DeleteScheduledAction.html)
    # API.
    #
    # If you try to schedule your action in the past, Amazon EC2 Auto
    # Scaling returns an error message.
    query_operation put_scheduled_update_group_action, "PutScheduledUpdateGroupAction", ::AWS::AutoScaling::PutScheduledUpdateGroupActionType, nil, return_type: Nil,
      errors: [{AlreadyExistsFault, "AlreadyExists", "AlreadyExistsFault"}, {LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Creates or updates a warm pool for the specified Auto Scaling group. A
    # warm pool is a pool of pre-initialized EC2 instances that sits
    # alongside the Auto Scaling group. Whenever your application needs to
    # scale out, the Auto Scaling group can draw on the warm pool to meet
    # its new desired capacity.
    #
    # This operation must be called from the Region in which the Auto
    # Scaling group was created.
    #
    # You can view the instances in the warm pool using the
    # [DescribeWarmPool](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeWarmPool.html)
    # API call. If you are no longer using a warm pool, you can delete it by
    # calling the
    # [DeleteWarmPool](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DeleteWarmPool.html)
    # API.
    #
    # For more information, see [Warm pools for Amazon EC2 Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-warm-pools.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation put_warm_pool, "PutWarmPool", ::AWS::AutoScaling::PutWarmPoolType, ::AWS::AutoScaling::PutWarmPoolAnswer,
      errors: [{InstanceRefreshInProgressFault, "InstanceRefreshInProgress", "InstanceRefreshInProgressFault"}, {LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Records a heartbeat for the lifecycle action associated with the
    # specified token or instance. This extends the timeout by the length of
    # time defined using the
    # [PutLifecycleHook](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_PutLifecycleHook.html)
    # API call.
    #
    # This step is a part of the procedure for adding a lifecycle hook to an
    # Auto Scaling group:
    #
    # - (Optional) Create a launch template or launch configuration with a
    #   user data script that runs while an instance is in a wait state due
    #   to a lifecycle hook.
    # - (Optional) Create a Lambda function and a rule that allows Amazon
    #   EventBridge to invoke your Lambda function when an instance is put
    #   into a wait state due to a lifecycle hook.
    # - (Optional) Create a notification target and an IAM role. The target
    #   can be either an Amazon SQS queue or an Amazon SNS topic. The role
    #   allows Amazon EC2 Auto Scaling to publish lifecycle notifications to
    #   the target.
    # - Create the lifecycle hook. Specify whether the hook is used when the
    #   instances launch or terminate.
    # - **If you need more time, record the lifecycle action heartbeat to
    #   keep the instance in a wait state.**
    # - If you finish before the timeout period ends, send a callback by
    #   using the
    #   [CompleteLifecycleAction](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_CompleteLifecycleAction.html)
    #   API call.
    #
    # For more information, see [Amazon EC2 Auto Scaling lifecycle
    # hooks](https://docs.aws.amazon.com/autoscaling/ec2/userguide/lifecycle-hooks.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation record_lifecycle_action_heartbeat, "RecordLifecycleActionHeartbeat", ::AWS::AutoScaling::RecordLifecycleActionHeartbeatType, ::AWS::AutoScaling::RecordLifecycleActionHeartbeatAnswer,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Resumes the specified suspended auto scaling processes, or all
    # suspended process, for the specified Auto Scaling group.
    #
    # For more information, see [Suspend and resume Amazon EC2 Auto Scaling
    # processes](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-suspend-resume-processes.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation resume_processes, "ResumeProcesses", ::AWS::AutoScaling::ScalingProcessQuery, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, {ResourceInUseFault, "ResourceInUse", "ResourceInUseFault"}]

    # Cancels an instance refresh that is in progress and rolls back any
    # changes that it made. Amazon EC2 Auto Scaling replaces any instances
    # that were replaced during the instance refresh. This restores your
    # Auto Scaling group to the configuration that it was using before the
    # start of the instance refresh.
    #
    # This operation is part of the [instance refresh
    # feature](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-instance-refresh.html)
    # in Amazon EC2 Auto Scaling, which helps you update instances in your
    # Auto Scaling group after you make configuration changes.
    #
    # A rollback is not supported in the following situations:
    #
    # - There is no desired configuration specified for the instance
    #   refresh.
    # - The Auto Scaling group has a launch template that uses an Amazon Web
    #   Services Systems Manager parameter instead of an AMI ID for the
    #   `ImageId` property.
    # - The Auto Scaling group uses the launch template's `$Latest` or
    #   `$Default` version.
    #
    # When you receive a successful response from this operation, Amazon EC2
    # Auto Scaling immediately begins replacing instances. You can check the
    # status of this operation through the
    # [DescribeInstanceRefreshes](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeInstanceRefreshes.html)
    # API operation.
    query_operation rollback_instance_refresh, "RollbackInstanceRefresh", ::AWS::AutoScaling::RollbackInstanceRefreshType, ::AWS::AutoScaling::RollbackInstanceRefreshAnswer,
      errors: [{ActiveInstanceRefreshNotFoundFault, "ActiveInstanceRefreshNotFound", "ActiveInstanceRefreshNotFoundFault"}, {IrreversibleInstanceRefreshFault, "IrreversibleInstanceRefresh", "IrreversibleInstanceRefreshFault"}, {LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Sets the size of the specified Auto Scaling group.
    #
    # If a scale-in activity occurs as a result of a new `DesiredCapacity`
    # value that is lower than the current size of the group, the Auto
    # Scaling group uses its termination policy to determine which instances
    # to terminate.
    #
    # For more information, see [Manual
    # scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-scaling-manually.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation set_desired_capacity, "SetDesiredCapacity", ::AWS::AutoScaling::SetDesiredCapacityType, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, {ScalingActivityInProgressFault, "ScalingActivityInProgress", "ScalingActivityInProgressFault"}]

    # Sets the health status of the specified instance.
    #
    # For more information, see [Set up a custom health check for your Auto
    # Scaling
    # group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/set-up-a-custom-health-check.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation set_instance_health, "SetInstanceHealth", ::AWS::AutoScaling::SetInstanceHealthQuery, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Updates the instance protection settings of the specified instances.
    # This operation cannot be called on instances in a warm pool.
    #
    # For more information, see [Use instance scale-in
    # protection](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-instance-protection.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # If you exceed your maximum limit of instance IDs, which is 50 per Auto
    # Scaling group, the call fails.
    query_operation set_instance_protection, "SetInstanceProtection", ::AWS::AutoScaling::SetInstanceProtectionQuery, ::AWS::AutoScaling::SetInstanceProtectionAnswer,
      errors: [{LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Starts an instance refresh.
    #
    # This operation is part of the [instance refresh
    # feature](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-instance-refresh.html)
    # in Amazon EC2 Auto Scaling, which helps you update instances in your
    # Auto Scaling group. This feature is helpful, for example, when you
    # have a new AMI or a new user data script. You just need to create a
    # new launch template that specifies the new AMI or user data script.
    # Then start an instance refresh to immediately begin the process of
    # updating instances in the group.
    #
    # If successful, the request's response contains a unique ID that you
    # can use to track the progress of the instance refresh. To query its
    # status, call the
    # [DescribeInstanceRefreshes](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeInstanceRefreshes.html)
    # API. To describe the instance refreshes that have already run, call
    # the
    # [DescribeInstanceRefreshes](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeInstanceRefreshes.html)
    # API. To cancel an instance refresh that is in progress, use the
    # [CancelInstanceRefresh](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_CancelInstanceRefresh.html)
    # API.
    #
    # An instance refresh might fail for several reasons, such as EC2 launch
    # failures, misconfigured health checks, or not ignoring or allowing the
    # termination of instances that are in `Standby` state or protected from
    # scale in. You can monitor for failed EC2 launches using the scaling
    # activities. To find the scaling activities, call the
    # [DescribeScalingActivities](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeScalingActivities.html)
    # API.
    #
    # If you enable auto rollback, your Auto Scaling group will be rolled
    # back automatically when the instance refresh fails. You can enable
    # this feature before starting an instance refresh by specifying the
    # `AutoRollback` property in the instance refresh preferences.
    # Otherwise, to roll back an instance refresh before it finishes, use
    # the
    # [RollbackInstanceRefresh](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_RollbackInstanceRefresh.html)
    # API.
    query_operation start_instance_refresh, "StartInstanceRefresh", ::AWS::AutoScaling::StartInstanceRefreshType, ::AWS::AutoScaling::StartInstanceRefreshAnswer,
      errors: [{InstanceRefreshInProgressFault, "InstanceRefreshInProgress", "InstanceRefreshInProgressFault"}, {LimitExceededFault, "LimitExceeded", "LimitExceededFault"}, {ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}]

    # Suspends the specified auto scaling processes, or all processes, for
    # the specified Auto Scaling group.
    #
    # If you suspend either the `Launch` or `Terminate` process types, it
    # can prevent other process types from functioning properly. For more
    # information, see [Suspend and resume Amazon EC2 Auto Scaling
    # processes](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-suspend-resume-processes.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    #
    # To resume processes that have been suspended, call the
    # [ResumeProcesses](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_ResumeProcesses.html)
    # API.
    query_operation suspend_processes, "SuspendProcesses", ::AWS::AutoScaling::ScalingProcessQuery, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, {ResourceInUseFault, "ResourceInUse", "ResourceInUseFault"}]

    # Terminates the specified instance and optionally adjusts the desired
    # group size. This operation cannot be called on instances in a warm
    # pool.
    #
    # This call simply makes a termination request. The instances are not
    # terminated immediately. When an instance is terminated, the instance
    # status changes to `terminated`. You can't connect to or start an
    # instance after you've terminated it.
    #
    # If you do not specify the option to decrement the desired capacity,
    # Amazon EC2 Auto Scaling launches instances to replace the ones that
    # are terminated.
    #
    # To terminate multiple instances in a single call, use the
    # `InstanceIds` and `AutoScalingGroupName` parameters instead of
    # `InstanceId`. When terminating multiple instances, the response
    # populates `Activities` instead of `Activity`.
    #
    # By default, Amazon EC2 Auto Scaling balances instances across all
    # Availability Zones. If you decrement the desired capacity, your Auto
    # Scaling group can become unbalanced between Availability Zones. Amazon
    # EC2 Auto Scaling tries to rebalance the group, and rebalancing might
    # terminate instances in other zones. For more information, see [Manual
    # scaling](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-scaling-manually.html)
    # in the *Amazon EC2 Auto Scaling User Guide*.
    query_operation terminate_instance_in_auto_scaling_group, "TerminateInstanceInAutoScalingGroup", ::AWS::AutoScaling::TerminateInstanceInAutoScalingGroupType, ::AWS::AutoScaling::ActivityType,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, {ScalingActivityInProgressFault, "ScalingActivityInProgress", "ScalingActivityInProgressFault"}]

    # **We strongly recommend that all Auto Scaling groups use launch
    # templates to ensure full functionality for Amazon EC2 Auto Scaling and
    # Amazon EC2.**
    #
    # Updates the configuration for the specified Auto Scaling group.
    #
    # To update an Auto Scaling group, specify the name of the group and the
    # property that you want to change. Any properties that you don't
    # specify are not changed by this update request. The new settings take
    # effect on any scaling activities after this call returns.
    #
    # If you associate a new launch configuration or template with an Auto
    # Scaling group, all new instances will get the updated configuration.
    # Existing instances continue to run with the configuration that they
    # were originally launched with. When you update a group to specify a
    # mixed instances policy instead of a launch configuration or template,
    # existing instances may be replaced to match the new purchasing options
    # that you specified in the policy. For example, if the group currently
    # has 100% On-Demand capacity and the policy specifies 50% Spot
    # capacity, this means that half of your instances will be gradually
    # terminated and relaunched as Spot Instances. When replacing instances,
    # Amazon EC2 Auto Scaling launches new instances before terminating the
    # old ones, so that updating your group does not compromise the
    # performance or availability of your application.
    #
    # Note the following about changing `DesiredCapacity`, `MaxSize`, or
    # `MinSize`:
    #
    # - If a scale-in activity occurs as a result of a new `DesiredCapacity`
    #   value that is lower than the current size of the group, the Auto
    #   Scaling group uses its termination policy to determine which
    #   instances to terminate.
    # - If you specify a new value for `MinSize` without specifying a value
    #   for `DesiredCapacity`, and the new `MinSize` is larger than the
    #   current size of the group, this sets the group's `DesiredCapacity`
    #   to the new `MinSize` value.
    # - If you specify a new value for `MaxSize` without specifying a value
    #   for `DesiredCapacity`, and the new `MaxSize` is smaller than the
    #   current size of the group, this sets the group's `DesiredCapacity`
    #   to the new `MaxSize` value.
    #
    # To see which properties have been set, call the
    # [DescribeAutoScalingGroups](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribeAutoScalingGroups.html)
    # API. To view the scaling policies for an Auto Scaling group, call the
    # [DescribePolicies](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_DescribePolicies.html)
    # API. If the group has scaling policies, you can update them by calling
    # the
    # [PutScalingPolicy](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_PutScalingPolicy.html)
    # API.
    query_operation update_auto_scaling_group, "UpdateAutoScalingGroup", ::AWS::AutoScaling::UpdateAutoScalingGroupType, nil, return_type: Nil,
      errors: [{ResourceContentionFault, "ResourceContention", "ResourceContentionFault"}, {ScalingActivityInProgressFault, "ScalingActivityInProgress", "ScalingActivityInProgressFault"}, ServiceLinkedRoleFailure]

    def describe_auto_scaling_groups_pages(input : AutoScalingGroupNamesType) : ::Iterator(AutoScalingGroupsType)
      Paginators::DescribeAutoScalingGroups.new(self, input)
    end

    define_kwargs_overload(:describe_auto_scaling_groups_pages, AutoScalingGroupNamesType, ::Iterator(AutoScalingGroupsType))

    def describe_auto_scaling_groups_each_item(input : AutoScalingGroupNamesType) : ::Iterator(AutoScalingGroup)
      describe_auto_scaling_groups_pages(input).flat_map do |page|
        page.auto_scaling_groups || ::Array(AutoScalingGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_auto_scaling_groups_each_item, AutoScalingGroupNamesType, ::Iterator(AutoScalingGroup))

    def describe_auto_scaling_instances_pages(input : DescribeAutoScalingInstancesType) : ::Iterator(AutoScalingInstancesType)
      Paginators::DescribeAutoScalingInstances.new(self, input)
    end

    define_kwargs_overload(:describe_auto_scaling_instances_pages, DescribeAutoScalingInstancesType, ::Iterator(AutoScalingInstancesType))

    def describe_auto_scaling_instances_each_item(input : DescribeAutoScalingInstancesType) : ::Iterator(AutoScalingInstanceDetails)
      describe_auto_scaling_instances_pages(input).flat_map do |page|
        page.auto_scaling_instances || ::Array(AutoScalingInstanceDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_auto_scaling_instances_each_item, DescribeAutoScalingInstancesType, ::Iterator(AutoScalingInstanceDetails))

    def describe_instance_refreshes_pages(input : DescribeInstanceRefreshesType) : ::Iterator(DescribeInstanceRefreshesAnswer)
      Paginators::DescribeInstanceRefreshes.new(self, input)
    end

    define_kwargs_overload(:describe_instance_refreshes_pages, DescribeInstanceRefreshesType, ::Iterator(DescribeInstanceRefreshesAnswer))

    def describe_instance_refreshes_each_item(input : DescribeInstanceRefreshesType) : ::Iterator(InstanceRefresh)
      describe_instance_refreshes_pages(input).flat_map do |page|
        page.instance_refreshes || ::Array(InstanceRefresh?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_instance_refreshes_each_item, DescribeInstanceRefreshesType, ::Iterator(InstanceRefresh))

    def describe_launch_configurations_pages(input : LaunchConfigurationNamesType) : ::Iterator(LaunchConfigurationsType)
      Paginators::DescribeLaunchConfigurations.new(self, input)
    end

    define_kwargs_overload(:describe_launch_configurations_pages, LaunchConfigurationNamesType, ::Iterator(LaunchConfigurationsType))

    def describe_launch_configurations_each_item(input : LaunchConfigurationNamesType) : ::Iterator(LaunchConfiguration)
      describe_launch_configurations_pages(input).flat_map do |page|
        page.launch_configurations || ::Array(LaunchConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_launch_configurations_each_item, LaunchConfigurationNamesType, ::Iterator(LaunchConfiguration))

    def describe_load_balancers_pages(input : DescribeLoadBalancersRequest) : ::Iterator(DescribeLoadBalancersResponse)
      Paginators::DescribeLoadBalancers.new(self, input)
    end

    define_kwargs_overload(:describe_load_balancers_pages, DescribeLoadBalancersRequest, ::Iterator(DescribeLoadBalancersResponse))

    def describe_load_balancers_each_item(input : DescribeLoadBalancersRequest) : ::Iterator(LoadBalancerState)
      describe_load_balancers_pages(input).flat_map do |page|
        page.load_balancers || ::Array(LoadBalancerState?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_load_balancers_each_item, DescribeLoadBalancersRequest, ::Iterator(LoadBalancerState))

    def describe_load_balancer_target_groups_pages(input : DescribeLoadBalancerTargetGroupsRequest) : ::Iterator(DescribeLoadBalancerTargetGroupsResponse)
      Paginators::DescribeLoadBalancerTargetGroups.new(self, input)
    end

    define_kwargs_overload(:describe_load_balancer_target_groups_pages, DescribeLoadBalancerTargetGroupsRequest, ::Iterator(DescribeLoadBalancerTargetGroupsResponse))

    def describe_load_balancer_target_groups_each_item(input : DescribeLoadBalancerTargetGroupsRequest) : ::Iterator(LoadBalancerTargetGroupState)
      describe_load_balancer_target_groups_pages(input).flat_map do |page|
        page.load_balancer_target_groups || ::Array(LoadBalancerTargetGroupState?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_load_balancer_target_groups_each_item, DescribeLoadBalancerTargetGroupsRequest, ::Iterator(LoadBalancerTargetGroupState))

    def describe_notification_configurations_pages(input : DescribeNotificationConfigurationsType) : ::Iterator(DescribeNotificationConfigurationsAnswer)
      Paginators::DescribeNotificationConfigurations.new(self, input)
    end

    define_kwargs_overload(:describe_notification_configurations_pages, DescribeNotificationConfigurationsType, ::Iterator(DescribeNotificationConfigurationsAnswer))

    def describe_notification_configurations_each_item(input : DescribeNotificationConfigurationsType) : ::Iterator(NotificationConfiguration)
      describe_notification_configurations_pages(input).flat_map do |page|
        page.notification_configurations || ::Array(NotificationConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_notification_configurations_each_item, DescribeNotificationConfigurationsType, ::Iterator(NotificationConfiguration))

    def describe_policies_pages(input : DescribePoliciesType) : ::Iterator(PoliciesType)
      Paginators::DescribePolicies.new(self, input)
    end

    define_kwargs_overload(:describe_policies_pages, DescribePoliciesType, ::Iterator(PoliciesType))

    def describe_policies_each_item(input : DescribePoliciesType) : ::Iterator(ScalingPolicy)
      describe_policies_pages(input).flat_map do |page|
        page.scaling_policies || ::Array(ScalingPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_policies_each_item, DescribePoliciesType, ::Iterator(ScalingPolicy))

    def describe_scaling_activities_pages(input : DescribeScalingActivitiesType) : ::Iterator(ActivitiesType)
      Paginators::DescribeScalingActivities.new(self, input)
    end

    define_kwargs_overload(:describe_scaling_activities_pages, DescribeScalingActivitiesType, ::Iterator(ActivitiesType))

    def describe_scaling_activities_each_item(input : DescribeScalingActivitiesType) : ::Iterator(Activity)
      describe_scaling_activities_pages(input).flat_map do |page|
        page.activities || ::Array(Activity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_scaling_activities_each_item, DescribeScalingActivitiesType, ::Iterator(Activity))

    def describe_scheduled_actions_pages(input : DescribeScheduledActionsType) : ::Iterator(ScheduledActionsType)
      Paginators::DescribeScheduledActions.new(self, input)
    end

    define_kwargs_overload(:describe_scheduled_actions_pages, DescribeScheduledActionsType, ::Iterator(ScheduledActionsType))

    def describe_scheduled_actions_each_item(input : DescribeScheduledActionsType) : ::Iterator(ScheduledUpdateGroupAction)
      describe_scheduled_actions_pages(input).flat_map do |page|
        page.scheduled_update_group_actions || ::Array(ScheduledUpdateGroupAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_scheduled_actions_each_item, DescribeScheduledActionsType, ::Iterator(ScheduledUpdateGroupAction))

    def describe_tags_pages(input : DescribeTagsType) : ::Iterator(TagsType)
      Paginators::DescribeTags.new(self, input)
    end

    define_kwargs_overload(:describe_tags_pages, DescribeTagsType, ::Iterator(TagsType))

    def describe_tags_each_item(input : DescribeTagsType) : ::Iterator(TagDescription)
      describe_tags_pages(input).flat_map do |page|
        page.tags || ::Array(TagDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_tags_each_item, DescribeTagsType, ::Iterator(TagDescription))

    def describe_traffic_sources_pages(input : DescribeTrafficSourcesRequest) : ::Iterator(DescribeTrafficSourcesResponse)
      Paginators::DescribeTrafficSources.new(self, input)
    end

    define_kwargs_overload(:describe_traffic_sources_pages, DescribeTrafficSourcesRequest, ::Iterator(DescribeTrafficSourcesResponse))

    def describe_traffic_sources_each_item(input : DescribeTrafficSourcesRequest) : ::Iterator(TrafficSourceState)
      describe_traffic_sources_pages(input).flat_map do |page|
        page.traffic_sources || ::Array(TrafficSourceState?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_traffic_sources_each_item, DescribeTrafficSourcesRequest, ::Iterator(TrafficSourceState))

    def describe_warm_pool_pages(input : DescribeWarmPoolType) : ::Iterator(DescribeWarmPoolAnswer)
      Paginators::DescribeWarmPool.new(self, input)
    end

    define_kwargs_overload(:describe_warm_pool_pages, DescribeWarmPoolType, ::Iterator(DescribeWarmPoolAnswer))

    def describe_warm_pool_each_item(input : DescribeWarmPoolType) : ::Iterator(Instance)
      describe_warm_pool_pages(input).flat_map do |page|
        page.instances || ::Array(Instance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_warm_pool_each_item, DescribeWarmPoolType, ::Iterator(Instance))

    def wait_until_group_exists(input : AutoScalingGroupNamesType, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : AutoScalingGroupsType
      AWS::Waiters.poll(
        waiter_name: "GroupExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : AutoScalingGroupsType? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_auto_scaling_groups(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.auto_scaling_groups)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.auto_scaling_groups)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == false))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(AutoScalingGroupsType)
    end

    define_kwargs_overload_for_waiter(:wait_until_group_exists, AutoScalingGroupNamesType, AutoScalingGroupsType)

    def wait_until_group_in_service(input : AutoScalingGroupNamesType, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : AutoScalingGroupsType
      AWS::Waiters.poll(
        waiter_name: "GroupInService",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : AutoScalingGroupsType? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_auto_scaling_groups(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__o.try(&.auto_scaling_groups).try(&.any? { |__el| ((((__el.try(&.instances).try(&.select { |__el| (__el.try(&.lifecycle_state).try(&.to_s) == "InService") })).try(&.size)).try { |__cmp_l| (__el.try(&.min_size)).try { |__cmp_r| __cmp_l >= __cmp_r } })) == false })) == false))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__o.try(&.auto_scaling_groups).try(&.any? { |__el| ((((__el.try(&.instances).try(&.select { |__el| (__el.try(&.lifecycle_state).try(&.to_s) == "InService") })).try(&.size)).try { |__cmp_l| (__el.try(&.min_size)).try { |__cmp_r| __cmp_l >= __cmp_r } })) == false })) == true))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(AutoScalingGroupsType)
    end

    define_kwargs_overload_for_waiter(:wait_until_group_in_service, AutoScalingGroupNamesType, AutoScalingGroupsType)

    def wait_until_group_not_exists(input : AutoScalingGroupNamesType, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : AutoScalingGroupsType
      AWS::Waiters.poll(
        waiter_name: "GroupNotExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : AutoScalingGroupsType? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_auto_scaling_groups(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.auto_scaling_groups)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == false))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.auto_scaling_groups)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) == true))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(AutoScalingGroupsType)
    end

    define_kwargs_overload_for_waiter(:wait_until_group_not_exists, AutoScalingGroupNamesType, AutoScalingGroupsType)
    OPERATIONS = {
      {name: :attach_instances, input: AttachInstancesQuery, output: Nil, kind: :request},
      {name: :attach_load_balancers, input: AttachLoadBalancersType, output: AttachLoadBalancersResultType, kind: :request},
      {name: :attach_load_balancer_target_groups, input: AttachLoadBalancerTargetGroupsType, output: AttachLoadBalancerTargetGroupsResultType, kind: :request},
      {name: :attach_traffic_sources, input: AttachTrafficSourcesType, output: AttachTrafficSourcesResultType, kind: :request},
      {name: :batch_delete_scheduled_action, input: BatchDeleteScheduledActionType, output: BatchDeleteScheduledActionAnswer, kind: :request},
      {name: :batch_put_scheduled_update_group_action, input: BatchPutScheduledUpdateGroupActionType, output: BatchPutScheduledUpdateGroupActionAnswer, kind: :request},
      {name: :cancel_instance_refresh, input: CancelInstanceRefreshType, output: CancelInstanceRefreshAnswer, kind: :request},
      {name: :complete_lifecycle_action, input: CompleteLifecycleActionType, output: CompleteLifecycleActionAnswer, kind: :request},
      {name: :create_auto_scaling_group, input: CreateAutoScalingGroupType, output: Nil, kind: :request},
      {name: :create_launch_configuration, input: CreateLaunchConfigurationType, output: Nil, kind: :request},
      {name: :create_or_update_tags, input: CreateOrUpdateTagsType, output: Nil, kind: :request},
      {name: :delete_auto_scaling_group, input: DeleteAutoScalingGroupType, output: Nil, kind: :request},
      {name: :delete_launch_configuration, input: LaunchConfigurationNameType, output: Nil, kind: :request},
      {name: :delete_lifecycle_hook, input: DeleteLifecycleHookType, output: DeleteLifecycleHookAnswer, kind: :request},
      {name: :delete_notification_configuration, input: DeleteNotificationConfigurationType, output: Nil, kind: :request},
      {name: :delete_policy, input: DeletePolicyType, output: Nil, kind: :request},
      {name: :delete_scheduled_action, input: DeleteScheduledActionType, output: Nil, kind: :request},
      {name: :delete_tags, input: DeleteTagsType, output: Nil, kind: :request},
      {name: :delete_warm_pool, input: DeleteWarmPoolType, output: DeleteWarmPoolAnswer, kind: :request},
      {name: :describe_account_limits, input: ::Nil, output: DescribeAccountLimitsAnswer, kind: :unit_input},
      {name: :describe_account_settings, input: DescribeAccountSettingsType, output: DescribeAccountSettingsAnswer, kind: :request},
      {name: :describe_adjustment_types, input: ::Nil, output: DescribeAdjustmentTypesAnswer, kind: :unit_input},
      {name: :describe_auto_scaling_groups, input: AutoScalingGroupNamesType, output: AutoScalingGroupsType, kind: :request},
      {name: :describe_auto_scaling_instances, input: DescribeAutoScalingInstancesType, output: AutoScalingInstancesType, kind: :request},
      {name: :describe_auto_scaling_notification_types, input: ::Nil, output: DescribeAutoScalingNotificationTypesAnswer, kind: :unit_input},
      {name: :describe_instance_refreshes, input: DescribeInstanceRefreshesType, output: DescribeInstanceRefreshesAnswer, kind: :request},
      {name: :describe_launch_configurations, input: LaunchConfigurationNamesType, output: LaunchConfigurationsType, kind: :request},
      {name: :describe_lifecycle_hooks, input: DescribeLifecycleHooksType, output: DescribeLifecycleHooksAnswer, kind: :request},
      {name: :describe_lifecycle_hook_types, input: ::Nil, output: DescribeLifecycleHookTypesAnswer, kind: :unit_input},
      {name: :describe_load_balancers, input: DescribeLoadBalancersRequest, output: DescribeLoadBalancersResponse, kind: :request},
      {name: :describe_load_balancer_target_groups, input: DescribeLoadBalancerTargetGroupsRequest, output: DescribeLoadBalancerTargetGroupsResponse, kind: :request},
      {name: :describe_metric_collection_types, input: ::Nil, output: DescribeMetricCollectionTypesAnswer, kind: :unit_input},
      {name: :describe_notification_configurations, input: DescribeNotificationConfigurationsType, output: DescribeNotificationConfigurationsAnswer, kind: :request},
      {name: :describe_policies, input: DescribePoliciesType, output: PoliciesType, kind: :request},
      {name: :describe_scaling_activities, input: DescribeScalingActivitiesType, output: ActivitiesType, kind: :request},
      {name: :describe_scaling_process_types, input: ::Nil, output: ProcessesType, kind: :unit_input},
      {name: :describe_scheduled_actions, input: DescribeScheduledActionsType, output: ScheduledActionsType, kind: :request},
      {name: :describe_tags, input: DescribeTagsType, output: TagsType, kind: :request},
      {name: :describe_termination_policy_types, input: ::Nil, output: DescribeTerminationPolicyTypesAnswer, kind: :unit_input},
      {name: :describe_traffic_sources, input: DescribeTrafficSourcesRequest, output: DescribeTrafficSourcesResponse, kind: :request},
      {name: :describe_warm_pool, input: DescribeWarmPoolType, output: DescribeWarmPoolAnswer, kind: :request},
      {name: :detach_instances, input: DetachInstancesQuery, output: DetachInstancesAnswer, kind: :request},
      {name: :detach_load_balancers, input: DetachLoadBalancersType, output: DetachLoadBalancersResultType, kind: :request},
      {name: :detach_load_balancer_target_groups, input: DetachLoadBalancerTargetGroupsType, output: DetachLoadBalancerTargetGroupsResultType, kind: :request},
      {name: :detach_traffic_sources, input: DetachTrafficSourcesType, output: DetachTrafficSourcesResultType, kind: :request},
      {name: :disable_metrics_collection, input: DisableMetricsCollectionQuery, output: Nil, kind: :request},
      {name: :enable_metrics_collection, input: EnableMetricsCollectionQuery, output: Nil, kind: :request},
      {name: :enter_standby, input: EnterStandbyQuery, output: EnterStandbyAnswer, kind: :request},
      {name: :execute_policy, input: ExecutePolicyType, output: Nil, kind: :request},
      {name: :exit_standby, input: ExitStandbyQuery, output: ExitStandbyAnswer, kind: :request},
      {name: :get_predictive_scaling_forecast, input: GetPredictiveScalingForecastType, output: GetPredictiveScalingForecastAnswer, kind: :request},
      {name: :launch_instances, input: LaunchInstancesRequest, output: LaunchInstancesResponse, kind: :request},
      {name: :put_account_setting, input: PutAccountSettingType, output: PutAccountSettingAnswer, kind: :request},
      {name: :put_lifecycle_hook, input: PutLifecycleHookType, output: PutLifecycleHookAnswer, kind: :request},
      {name: :put_notification_configuration, input: PutNotificationConfigurationType, output: Nil, kind: :request},
      {name: :put_scaling_policy, input: PutScalingPolicyType, output: PolicyARNType, kind: :request},
      {name: :put_scheduled_update_group_action, input: PutScheduledUpdateGroupActionType, output: Nil, kind: :request},
      {name: :put_warm_pool, input: PutWarmPoolType, output: PutWarmPoolAnswer, kind: :request},
      {name: :record_lifecycle_action_heartbeat, input: RecordLifecycleActionHeartbeatType, output: RecordLifecycleActionHeartbeatAnswer, kind: :request},
      {name: :resume_processes, input: ScalingProcessQuery, output: Nil, kind: :request},
      {name: :rollback_instance_refresh, input: RollbackInstanceRefreshType, output: RollbackInstanceRefreshAnswer, kind: :request},
      {name: :set_desired_capacity, input: SetDesiredCapacityType, output: Nil, kind: :request},
      {name: :set_instance_health, input: SetInstanceHealthQuery, output: Nil, kind: :request},
      {name: :set_instance_protection, input: SetInstanceProtectionQuery, output: SetInstanceProtectionAnswer, kind: :request},
      {name: :start_instance_refresh, input: StartInstanceRefreshType, output: StartInstanceRefreshAnswer, kind: :request},
      {name: :suspend_processes, input: ScalingProcessQuery, output: Nil, kind: :request},
      {name: :terminate_instance_in_auto_scaling_group, input: TerminateInstanceInAutoScalingGroupType, output: ActivityType, kind: :request},
      {name: :update_auto_scaling_group, input: UpdateAutoScalingGroupType, output: Nil, kind: :request},
    }
  end
end
