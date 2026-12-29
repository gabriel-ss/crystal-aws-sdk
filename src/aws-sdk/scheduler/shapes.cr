require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Scheduler
  ::AWS::Core.define_aws_enum(::AWS::Scheduler::ActionAfterCompletion, ActionAfterCompletion,
    {None, "NONE", ""},
    {Delete, "DELETE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Scheduler::AssignPublicIp, AssignPublicIp,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # This structure specifies the VPC subnets and security groups for the
  # task, and whether a public IP address is to be used. This structure is
  # relevant only for ECS tasks that use the awsvpc network mode.
  class AwsVpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the subnets associated with the task. These subnets must all
    # be in the same VPC. You can specify as many as 16 subnets.
    member subnets : ::Array(::String), "Subnets", required: true

    # Specifies the security groups associated with the task. These security
    # groups must all be in the same VPC. You can specify as many as five
    # security groups. If you do not specify a security group, the default
    # security group for the VPC is used.
    member security_groups : ::Array(::String), "SecurityGroups"

    # Specifies whether the task's elastic network interface receives a
    # public IP address. You can specify `ENABLED` only when `LaunchType` in
    # `EcsParameters` is set to `FARGATE`.
    member assign_public_ip : (AWS::Scheduler::AssignPublicIp | ::String), "AssignPublicIp", converter: AWS::Scheduler::Converters::AssignPublicIp

    define_shape_methods
  end

  # The details of a capacity provider strategy.
  class CapacityProviderStrategyItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The short name of the capacity provider.
    member capacity_provider : ::String, "capacityProvider", required: true

    # The weight value designates the relative percentage of the total
    # number of tasks launched that should use the specified capacity
    # provider. The weight value is taken into consideration after the base
    # value, if defined, is satisfied.
    member weight : ::Int32, "weight", default: 0

    # The base value designates how many tasks, at a minimum, to run on the
    # specified capacity provider. Only one capacity provider in a capacity
    # provider strategy can have a base defined. If no value is specified,
    # the default value of `0` is used.
    member base : ::Int32, "base", default: 0

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # Updating or deleting the resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateScheduleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schedule group that you are creating.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The list of tags to associate with the schedule group.
    member tags : ::Array(AWS::Scheduler::Tag), "Tags"

    # Unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request. If you do not specify a client token,
    # EventBridge Scheduler uses a randomly generated token for the request
    # to ensure idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateScheduleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the schedule group.
    member schedule_group_arn : ::String, "ScheduleGroupArn", required: true

    define_shape_methods
  end

  class CreateScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schedule that you are creating.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The expression that defines when the schedule runs. The following
    # formats are supported.
    #
    # - `at` expression - `at(yyyy-mm-ddThh:mm:ss)`
    # - `rate` expression - `rate(value unit)`
    # - `cron` expression - `cron(fields)`
    #
    # You can use `at` expressions to create one-time schedules that invoke
    # a target once, at the time and in the time zone, that you specify. You
    # can use `rate` and `cron` expressions to create recurring schedules.
    # Rate-based schedules are useful when you want to invoke a target at
    # regular intervals, such as every 15 minutes or every five days.
    # Cron-based schedules are useful when you want to invoke a target
    # periodically at a specific time, such as at 8:00 am (UTC+0) every 1st
    # day of the month.
    #
    # A `cron` expression consists of six fields separated by white spaces:
    # `(minutes hours day_of_month month day_of_week year)`.
    #
    # A `rate` expression consists of a *value* as a positive integer, and a
    # *unit* with the following options: `minute` | `minutes` | `hour` |
    # `hours` | `day` | `days`
    #
    # For more information and examples, see [Schedule types on EventBridge
    # Scheduler](https://docs.aws.amazon.com/scheduler/latest/UserGuide/schedule-types.html)
    # in the *EventBridge Scheduler User Guide*.
    member schedule_expression : ::String, "ScheduleExpression", required: true

    # **Required.**
    # The schedule's target.
    member target : AWS::Scheduler::Target, "Target", required: true

    # **Required.**
    # Allows you to configure a time window during which EventBridge
    # Scheduler invokes the schedule.
    member flexible_time_window : AWS::Scheduler::FlexibleTimeWindow, "FlexibleTimeWindow", required: true

    # The name of the schedule group to associate with this schedule. If you
    # omit this, the default schedule group is used.
    member group_name : ::String, "GroupName"

    # The date, in UTC, after which the schedule can begin invoking its
    # target. Depending on the schedule's recurrence expression, invocations
    # might occur on, or after, the `StartDate` you specify. EventBridge
    # Scheduler ignores `StartDate` for one-time schedules.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date, in UTC, before which the schedule can invoke its target.
    # Depending on the schedule's recurrence expression, invocations might
    # stop on, or before, the `EndDate` you specify. EventBridge Scheduler
    # ignores `EndDate` for one-time schedules.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter

    # The description you specify for the schedule.
    member description : ::String, "Description"

    # The timezone in which the scheduling expression is evaluated.
    member schedule_expression_timezone : ::String, "ScheduleExpressionTimezone"

    # Specifies whether the schedule is enabled or disabled.
    member state : (AWS::Scheduler::ScheduleState | ::String), "State", converter: AWS::Scheduler::Converters::ScheduleState

    # The Amazon Resource Name (ARN) for the customer managed KMS key that
    # EventBridge Scheduler will use to encrypt and decrypt your data.
    member kms_key_arn : ::String, "KmsKeyArn"

    # Unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request. If you do not specify a client token,
    # EventBridge Scheduler uses a randomly generated token for the request
    # to ensure idempotency.
    member client_token : ::String, "ClientToken"

    # Specifies the action that EventBridge Scheduler applies to the
    # schedule after the schedule completes invoking the target.
    member action_after_completion : (AWS::Scheduler::ActionAfterCompletion | ::String), "ActionAfterCompletion", converter: AWS::Scheduler::Converters::ActionAfterCompletion

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the schedule.
    member schedule_arn : ::String, "ScheduleArn", required: true

    define_shape_methods
  end

  # An object that contains information about an Amazon SQS queue that
  # EventBridge Scheduler uses as a dead-letter queue for your schedule. If
  # specified, EventBridge Scheduler delivers failed events that could not
  # be successfully delivered to a target to the queue.
  class DeadLetterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the SQS queue specified as the
    # destination for the dead-letter queue.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class DeleteScheduleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schedule group to delete.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # Unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request. If you do not specify a client token,
    # EventBridge Scheduler uses a randomly generated token for the request
    # to ensure idempotency.
    member client_token : ::String, "ClientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteScheduleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schedule to delete.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The name of the schedule group associated with this schedule. If you
    # omit this, the default schedule group is used.
    member group_name : ::String, "GroupName", ignore_serialize: true, http: {location: :query, wire: "groupName"}

    # Unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request. If you do not specify a client token,
    # EventBridge Scheduler uses a randomly generated token for the request
    # to ensure idempotency.
    member client_token : ::String, "ClientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The templated target type for the Amazon ECS
  # [`RunTask`](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_RunTask.html)
  # API operation.
  class EcsParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the task definition to use if the
    # event target is an Amazon ECS task.
    member task_definition_arn : ::String, "TaskDefinitionArn", required: true

    # The number of tasks to create based on `TaskDefinition`. The default
    # is `1`.
    member task_count : ::Int32, "TaskCount"

    # Specifies the launch type on which your task is running. The launch
    # type that you specify here must match one of the launch type
    # (compatibilities) of the target task. The `FARGATE` value is supported
    # only in the Regions where Fargate with Amazon ECS is supported. For
    # more information, see [Amazon Web Services Fargate on Amazon
    # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/AWS_Fargate.html)
    # in the *Amazon ECS Developer Guide*.
    member launch_type : (AWS::Scheduler::LaunchType | ::String), "LaunchType", converter: AWS::Scheduler::Converters::LaunchType

    # This structure specifies the network configuration for an ECS task.
    member network_configuration : AWS::Scheduler::NetworkConfiguration, "NetworkConfiguration"

    # Specifies the platform version for the task. Specify only the numeric
    # portion of the platform version, such as `1.1.0`.
    member platform_version : ::String, "PlatformVersion"

    # Specifies an ECS task group for the task. The maximum length is 255
    # characters.
    member group : ::String, "Group"

    # The capacity provider strategy to use for the task.
    member capacity_provider_strategy : ::Array(AWS::Scheduler::CapacityProviderStrategyItem), "CapacityProviderStrategy"

    # Specifies whether to enable Amazon ECS managed tags for the task. For
    # more information, see [Tagging Your Amazon ECS
    # Resources](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-using-tags.html)
    # in the *Amazon ECS Developer Guide*.
    member enable_ecs_managed_tags : ::Bool, "EnableECSManagedTags"

    # Whether or not to enable the execute command functionality for the
    # containers in this task. If true, this enables execute command
    # functionality on all containers in the task.
    member enable_execute_command : ::Bool, "EnableExecuteCommand"

    # An array of placement constraint objects to use for the task. You can
    # specify up to 10 constraints per task (including constraints in the
    # task definition and those specified at runtime).
    member placement_constraints : ::Array(AWS::Scheduler::PlacementConstraint), "PlacementConstraints"

    # The task placement strategy for a task or service.
    member placement_strategy : ::Array(AWS::Scheduler::PlacementStrategy), "PlacementStrategy"

    # Specifies whether to propagate the tags from the task definition to
    # the task. If no value is specified, the tags are not propagated. Tags
    # can only be propagated to the task during task creation. To add tags
    # to a task after task creation, use Amazon ECS's
    # [`TagResource`](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_TagResource.html)
    # API action.
    member propagate_tags : (AWS::Scheduler::PropagateTags | ::String), "PropagateTags", converter: AWS::Scheduler::Converters::PropagateTags

    # The reference ID to use for the task.
    member reference_id : ::String, "ReferenceId"

    # The metadata that you apply to the task to help you categorize and
    # organize them. Each tag consists of a key and an optional value, both
    # of which you define. For more information, see
    # [`RunTask`](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_RunTask.html)
    # in the *Amazon ECS API Reference*.
    member tags : ::Array(::Hash(::String, ::String)), "Tags"

    define_shape_methods
  end

  # The templated target type for the EventBridge
  # [`PutEvents`](https://docs.aws.amazon.com/eventbridge/latest/APIReference/API_PutEvents.html)
  # API operation.
  class EventBridgeParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A free-form string, with a maximum of 128 characters, used to decide
    # what fields to expect in the event detail.
    member detail_type : ::String, "DetailType", required: true

    # **Required.**
    # The source of the event.
    member source : ::String, "Source", required: true

    define_shape_methods
  end

  # The templated target type for the EventBridge event bus v2
  # [`PutEvents`](https://docs.aws.amazon.com/eventbridgev2/latest/APIReference/API_PutEvents.html)
  # API operation.
  class EventBridgePutEventsV2Parameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A free-form string, with a maximum of 128 characters, used to decide
    # what fields to expect in the event detail.
    member detail_type : ::String, "DetailType", required: true

    # **Required.**
    # The source of the event. The source can't start with the `aws.`
    # prefix.
    member source : ::String, "Source", required: true

    define_shape_methods
  end

  # The templated target type for the EventBridge event bus v2
  # [`PutRawEvents`](https://docs.aws.amazon.com/eventbridgev2/latest/APIReference/API_PutRawEvents.html)
  # API operation.
  class EventBridgePutRawEventsParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional metadata key-value pairs you define. Keys must be 1-128
    # characters and must not contain "/".
    member metadata : ::Hash(::String, ::String), "Metadata"

    define_shape_methods
  end

  # Allows you to configure a time window during which EventBridge Scheduler
  # invokes the schedule.
  class FlexibleTimeWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Determines whether the schedule is invoked within a flexible time
    # window.
    member mode : (AWS::Scheduler::FlexibleTimeWindowMode | ::String), "Mode", converter: AWS::Scheduler::Converters::FlexibleTimeWindowMode, required: true

    # The maximum time window during which a schedule can be invoked.
    member maximum_window_in_minutes : ::Int32, "MaximumWindowInMinutes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Scheduler::FlexibleTimeWindowMode, FlexibleTimeWindowMode,
    {Off, "OFF", ""},
    {Flexible, "FLEXIBLE", ""},
  )

  class GetScheduleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schedule group to retrieve.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetScheduleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the schedule group.
    member arn : ::String, "Arn"

    # The name of the schedule group.
    member name : ::String, "Name"

    # Specifies the state of the schedule group.
    member state : (AWS::Scheduler::ScheduleGroupState | ::String), "State", converter: AWS::Scheduler::Converters::ScheduleGroupState

    # The time at which the schedule group was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the schedule group was last modified.
    member last_modification_date : ::Time, "LastModificationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schedule to retrieve.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The name of the schedule group associated with this schedule. If you
    # omit this, EventBridge Scheduler assumes that the schedule is
    # associated with the default group.
    member group_name : ::String, "GroupName", ignore_serialize: true, http: {location: :query, wire: "groupName"}

    define_shape_methods
  end

  class GetScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the schedule.
    member arn : ::String, "Arn"

    # The name of the schedule group associated with this schedule.
    member group_name : ::String, "GroupName"

    # The name of the schedule.
    member name : ::String, "Name"

    # The expression that defines when the schedule runs. The following
    # formats are supported.
    #
    # - `at` expression - `at(yyyy-mm-ddThh:mm:ss)`
    # - `rate` expression - `rate(value unit)`
    # - `cron` expression - `cron(fields)`
    #
    # You can use `at` expressions to create one-time schedules that invoke
    # a target once, at the time and in the time zone, that you specify. You
    # can use `rate` and `cron` expressions to create recurring schedules.
    # Rate-based schedules are useful when you want to invoke a target at
    # regular intervals, such as every 15 minutes or every five days.
    # Cron-based schedules are useful when you want to invoke a target
    # periodically at a specific time, such as at 8:00 am (UTC+0) every 1st
    # day of the month.
    #
    # A `cron` expression consists of six fields separated by white spaces:
    # `(minutes hours day_of_month month day_of_week year)`.
    #
    # A `rate` expression consists of a *value* as a positive integer, and a
    # *unit* with the following options: `minute` | `minutes` | `hour` |
    # `hours` | `day` | `days`
    #
    # For more information and examples, see [Schedule types on EventBridge
    # Scheduler](https://docs.aws.amazon.com/scheduler/latest/UserGuide/schedule-types.html)
    # in the *EventBridge Scheduler User Guide*.
    member schedule_expression : ::String, "ScheduleExpression"

    # The date, in UTC, after which the schedule can begin invoking its
    # target. Depending on the schedule's recurrence expression, invocations
    # might occur on, or after, the `StartDate` you specify. EventBridge
    # Scheduler ignores `StartDate` for one-time schedules.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date, in UTC, before which the schedule can invoke its target.
    # Depending on the schedule's recurrence expression, invocations might
    # stop on, or before, the `EndDate` you specify. EventBridge Scheduler
    # ignores `EndDate` for one-time schedules.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter

    # The description of the schedule.
    member description : ::String, "Description"

    # The timezone in which the scheduling expression is evaluated.
    member schedule_expression_timezone : ::String, "ScheduleExpressionTimezone"

    # Specifies whether the schedule is enabled or disabled.
    member state : (AWS::Scheduler::ScheduleState | ::String), "State", converter: AWS::Scheduler::Converters::ScheduleState

    # The time at which the schedule was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the schedule was last modified.
    member last_modification_date : ::Time, "LastModificationDate", converter: AWS::JSON::EpochSecondsConverter

    # The ARN for a customer managed KMS Key that is be used to encrypt and
    # decrypt your data.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The schedule target.
    member target : AWS::Scheduler::Target, "Target"

    # Allows you to configure a time window during which EventBridge
    # Scheduler invokes the schedule.
    member flexible_time_window : AWS::Scheduler::FlexibleTimeWindow, "FlexibleTimeWindow"

    # Indicates the action that EventBridge Scheduler applies to the
    # schedule after the schedule completes invoking the target.
    member action_after_completion : (AWS::Scheduler::ActionAfterCompletion | ::String), "ActionAfterCompletion", converter: AWS::Scheduler::Converters::ActionAfterCompletion

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # Unexpected error encountered while processing the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # The templated target type for the Amazon Kinesis
  # [`PutRecord`](https://docs.aws.amazon.com/kinesis/latest/APIReference/API_PutRecord.html)
  # API operation.
  class KinesisParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the shard to which EventBridge Scheduler sends the event.
    # For more information, see [Amazon Kinesis Data Streams terminology and
    # concepts](https://docs.aws.amazon.com/streams/latest/dev/key-concepts.html)
    # in the *Amazon Kinesis Streams Developer Guide*.
    member partition_key : ::String, "PartitionKey", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Scheduler::LaunchType, LaunchType,
    {Ec2, "EC2", ""},
    {Fargate, "FARGATE", ""},
    {External, "EXTERNAL", ""},
  )

  class ListScheduleGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name prefix that you can use to return a filtered list of your
    # schedule groups.
    member name_prefix : ::String, "NamePrefix", ignore_serialize: true, http: {location: :query, wire: "NamePrefix"}

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # If specified, limits the number of results returned by this operation.
    # The operation also returns a `NextToken` which you can use in a
    # subsequent operation to retrieve the next set of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListScheduleGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The schedule groups that match the specified criteria.
    member schedule_groups : ::Array(AWS::Scheduler::ScheduleGroupSummary), "ScheduleGroups", required: true

    # Indicates whether there are additional results to retrieve. If the
    # value is null, there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSchedulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If specified, only lists the schedules whose associated schedule group
    # matches the given filter.
    member group_name : ::String, "GroupName", ignore_serialize: true, http: {location: :query, wire: "ScheduleGroup"}

    # Schedule name prefix to return the filtered list of resources.
    member name_prefix : ::String, "NamePrefix", ignore_serialize: true, http: {location: :query, wire: "NamePrefix"}

    # If specified, only lists the schedules whose current state matches the
    # given filter.
    member state : (AWS::Scheduler::ScheduleState | ::String), "State", converter: AWS::Scheduler::Converters::ScheduleState, ignore_serialize: true, http: {location: :query, wire: "State"}

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # If specified, limits the number of results returned by this operation.
    # The operation also returns a `NextToken` which you can use in a
    # subsequent operation to retrieve the next set of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListSchedulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The schedules that match the specified criteria.
    member schedules : ::Array(AWS::Scheduler::ScheduleSummary), "Schedules", required: true

    # Indicates whether there are additional results to retrieve. If the
    # value is null, there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the EventBridge Scheduler resource for which you want to
    # view tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags associated with the specified resource.
    member tags : ::Array(AWS::Scheduler::Tag), "Tags"

    define_shape_methods
  end

  # Specifies the network configuration for an ECS task.
  class NetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the Amazon VPC subnets and security groups for the task, and
    # whether a public IP address is to be used. This structure is relevant
    # only for ECS tasks that use the awsvpc network mode.
    member awsvpc_configuration : AWS::Scheduler::AwsVpcConfiguration, "awsvpcConfiguration"

    define_shape_methods
  end

  # An object representing a constraint on task placement.
  class PlacementConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of constraint. Use `distinctInstance` to ensure that each
    # task in a particular group is running on a different container
    # instance. Use `memberOf` to restrict the selection to a group of valid
    # candidates.
    member type_ : (AWS::Scheduler::PlacementConstraintType | ::String), "type", converter: AWS::Scheduler::Converters::PlacementConstraintType

    # A cluster query language expression to apply to the constraint. You
    # cannot specify an expression if the constraint type is
    # `distinctInstance`. For more information, see [Cluster query
    # language](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/cluster-query-language.html)
    # in the *Amazon ECS Developer Guide*.
    member expression : ::String, "expression"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Scheduler::PlacementConstraintType, PlacementConstraintType,
    {DistinctInstance, "distinctInstance", ""},
    {MemberOf, "memberOf", ""},
  )

  # The task placement strategy for a task or service.
  class PlacementStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of placement strategy. The random placement strategy randomly
    # places tasks on available candidates. The spread placement strategy
    # spreads placement across available candidates evenly based on the
    # field parameter. The binpack strategy places tasks on available
    # candidates that have the least available amount of the resource that
    # is specified with the field parameter. For example, if you binpack on
    # memory, a task is placed on the instance with the least amount of
    # remaining memory (but still enough to run the task).
    member type_ : (AWS::Scheduler::PlacementStrategyType | ::String), "type", converter: AWS::Scheduler::Converters::PlacementStrategyType

    # The field to apply the placement strategy against. For the spread
    # placement strategy, valid values are `instanceId` (or `instanceId`,
    # which has the same effect), or any platform or custom attribute that
    # is applied to a container instance, such as
    # `attribute:ecs.availability-zone`. For the binpack placement strategy,
    # valid values are `cpu` and `memory`. For the random placement
    # strategy, this field is not used.
    member field : ::String, "field"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Scheduler::PlacementStrategyType, PlacementStrategyType,
    {Random, "random", ""},
    {Spread, "spread", ""},
    {Binpack, "binpack", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Scheduler::PropagateTags, PropagateTags,
    {TaskDefinition, "TASK_DEFINITION", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request references a resource which does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A `RetryPolicy` object that includes information about the retry policy
  # settings, including the maximum age of an event, and the maximum number
  # of times EventBridge Scheduler will try to deliver the event to a
  # target.
  class RetryPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum amount of time, in seconds, to continue to make retry
    # attempts.
    member maximum_event_age_in_seconds : ::Int32, "MaximumEventAgeInSeconds"

    # The maximum number of retry attempts to make before the request fails.
    # Retry attempts with exponential backoff continue until either the
    # maximum number of attempts is made or until the duration of the
    # `MaximumEventAgeInSeconds` is reached.
    member maximum_retry_attempts : ::Int32, "MaximumRetryAttempts"

    define_shape_methods
  end

  # The name and value pair of a parameter to use to start execution of a
  # SageMaker Model Building Pipeline.
  class SageMakerPipelineParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of parameter to start execution of a SageMaker Model Building
    # Pipeline.
    member name : ::String, "Name", required: true

    # **Required.**
    # Value of parameter to start execution of a SageMaker Model Building
    # Pipeline.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # The templated target type for the Amazon SageMaker
  # [`StartPipelineExecution`](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_StartPipelineExecution.html)
  # API operation.
  class SageMakerPipelineParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of parameter names and values to use when executing the SageMaker
    # Model Building Pipeline.
    member pipeline_parameter_list : ::Array(AWS::Scheduler::SageMakerPipelineParameter), "PipelineParameterList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Scheduler::ScheduleGroupState, ScheduleGroupState,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
  )

  # The details of a schedule group.
  class ScheduleGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the schedule group.
    member arn : ::String, "Arn"

    # The name of the schedule group.
    member name : ::String, "Name"

    # Specifies the state of the schedule group.
    member state : (AWS::Scheduler::ScheduleGroupState | ::String), "State", converter: AWS::Scheduler::Converters::ScheduleGroupState

    # The time at which the schedule group was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the schedule group was last modified.
    member last_modification_date : ::Time, "LastModificationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Scheduler::ScheduleState, ScheduleState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The details of a schedule.
  class ScheduleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the schedule.
    member arn : ::String, "Arn"

    # The name of the schedule.
    member name : ::String, "Name"

    # The name of the schedule group associated with this schedule.
    member group_name : ::String, "GroupName"

    # Specifies whether the schedule is enabled or disabled.
    member state : (AWS::Scheduler::ScheduleState | ::String), "State", converter: AWS::Scheduler::Converters::ScheduleState

    # The time at which the schedule was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the schedule was last modified.
    member last_modification_date : ::Time, "LastModificationDate", converter: AWS::JSON::EpochSecondsConverter

    # The schedule's target details.
    member target : AWS::Scheduler::TargetSummary, "Target"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # The templated target type for the Amazon SQS
  # [`SendMessage`](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/APIReference/API_SendMessage.html)
  # API operation. Contains the message group ID to use when the target is a
  # FIFO queue. If you specify an Amazon SQS FIFO queue as a target, the
  # queue must have content-based deduplication enabled. For more
  # information, see [Using the Amazon SQS message deduplication
  # ID](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/using-messagededuplicationid-property.html)
  # in the *Amazon SQS Developer Guide*.
  class SqsParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The FIFO message group ID to use as the target.
    member message_group_id : ::String, "MessageGroupId"

    define_shape_methods
  end

  # Tag to associate with a schedule group.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key for the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value for the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the schedule group that you are
    # adding tags to.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The list of tags to associate with the schedule group.
    member tags : ::Array(AWS::Scheduler::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The schedule's target. EventBridge Scheduler supports templated target
  # that invoke common API operations, as well as universal targets that you
  # can customize to invoke over 6,000 API operations across more than 270
  # services. You can only specify one templated or universal target for a
  # schedule.
  class Target
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the target.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that EventBridge
    # Scheduler will use for this target when the schedule is invoked.
    member role_arn : ::String, "RoleArn", required: true

    # An object that contains information about an Amazon SQS queue that
    # EventBridge Scheduler uses as a dead-letter queue for your schedule.
    # If specified, EventBridge Scheduler delivers failed events that could
    # not be successfully delivered to a target to the queue.
    member dead_letter_config : AWS::Scheduler::DeadLetterConfig, "DeadLetterConfig"

    # A `RetryPolicy` object that includes information about the retry
    # policy settings, including the maximum age of an event, and the
    # maximum number of times EventBridge Scheduler will try to deliver the
    # event to a target.
    member retry_policy : AWS::Scheduler::RetryPolicy, "RetryPolicy"

    # The text, or well-formed JSON, passed to the target. If you are
    # configuring a templated Lambda, Amazon Web Services Step Functions, or
    # Amazon EventBridge target, the input must be a well-formed JSON. For
    # all other target types, a JSON is not required. If you do not specify
    # anything for this field, EventBridge Scheduler delivers a default
    # notification to the target. The maximum size of the `Input` field is
    # 256 KB.
    member input : ::String, "Input"

    # The templated target type for the Amazon ECS
    # [`RunTask`](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_RunTask.html)
    # API operation.
    member ecs_parameters : AWS::Scheduler::EcsParameters, "EcsParameters"

    # The templated target type for the EventBridge
    # [`PutEvents`](https://docs.aws.amazon.com/eventbridge/latest/APIReference/API_PutEvents.html)
    # API operation.
    member event_bridge_parameters : AWS::Scheduler::EventBridgeParameters, "EventBridgeParameters"

    # The templated target type for the EventBridge event bus v2
    # [`PutEvents`](https://docs.aws.amazon.com/eventbridgev2/latest/APIReference/API_PutEvents.html)
    # API operation.
    member event_bridge_put_events_v2_parameters : AWS::Scheduler::EventBridgePutEventsV2Parameters, "EventBridgePutEventsV2Parameters"

    # The templated target type for the EventBridge event bus v2
    # [`PutRawEvents`](https://docs.aws.amazon.com/eventbridgev2/latest/APIReference/API_PutRawEvents.html)
    # API operation.
    member event_bridge_put_raw_events_parameters : AWS::Scheduler::EventBridgePutRawEventsParameters, "EventBridgePutRawEventsParameters"

    # The templated target type for the Amazon Kinesis
    # [`PutRecord`](https://docs.aws.amazon.com/kinesis/latest/APIReference/API_PutRecord.html)
    # API operation.
    member kinesis_parameters : AWS::Scheduler::KinesisParameters, "KinesisParameters"

    # The templated target type for the Amazon SageMaker
    # [`StartPipelineExecution`](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_StartPipelineExecution.html)
    # API operation.
    member sage_maker_pipeline_parameters : AWS::Scheduler::SageMakerPipelineParameters, "SageMakerPipelineParameters"

    # The templated target type for the Amazon SQS
    # [`SendMessage`](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/APIReference/API_SendMessage.html)
    # API operation. Contains the message group ID to use when the target is
    # a FIFO queue. If you specify an Amazon SQS FIFO queue as a target, the
    # queue must have content-based deduplication enabled. For more
    # information, see [Using the Amazon SQS message deduplication
    # ID](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/using-messagededuplicationid-property.html)
    # in the *Amazon SQS Developer Guide*.
    member sqs_parameters : AWS::Scheduler::SqsParameters, "SqsParameters"

    define_shape_methods
  end

  # The details of a target.
  class TargetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the target.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the schedule group from which you
    # are removing tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "TagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schedule that you are updating.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The expression that defines when the schedule runs. The following
    # formats are supported.
    #
    # - `at` expression - `at(yyyy-mm-ddThh:mm:ss)`
    # - `rate` expression - `rate(value unit)`
    # - `cron` expression - `cron(fields)`
    #
    # You can use `at` expressions to create one-time schedules that invoke
    # a target once, at the time and in the time zone, that you specify. You
    # can use `rate` and `cron` expressions to create recurring schedules.
    # Rate-based schedules are useful when you want to invoke a target at
    # regular intervals, such as every 15 minutes or every five days.
    # Cron-based schedules are useful when you want to invoke a target
    # periodically at a specific time, such as at 8:00 am (UTC+0) every 1st
    # day of the month.
    #
    # A `cron` expression consists of six fields separated by white spaces:
    # `(minutes hours day_of_month month day_of_week year)`.
    #
    # A `rate` expression consists of a *value* as a positive integer, and a
    # *unit* with the following options: `minute` | `minutes` | `hour` |
    # `hours` | `day` | `days`
    #
    # For more information and examples, see [Schedule types on EventBridge
    # Scheduler](https://docs.aws.amazon.com/scheduler/latest/UserGuide/schedule-types.html)
    # in the *EventBridge Scheduler User Guide*.
    member schedule_expression : ::String, "ScheduleExpression", required: true

    # **Required.**
    # The schedule target. You can use this operation to change the target
    # that your schedule invokes.
    member target : AWS::Scheduler::Target, "Target", required: true

    # **Required.**
    # Allows you to configure a time window during which EventBridge
    # Scheduler invokes the schedule.
    member flexible_time_window : AWS::Scheduler::FlexibleTimeWindow, "FlexibleTimeWindow", required: true

    # The name of the schedule group with which the schedule is associated.
    # You must provide this value in order for EventBridge Scheduler to find
    # the schedule you want to update. If you omit this value, EventBridge
    # Scheduler assumes the group is associated to the default group.
    member group_name : ::String, "GroupName"

    # The date, in UTC, after which the schedule can begin invoking its
    # target. Depending on the schedule's recurrence expression, invocations
    # might occur on, or after, the `StartDate` you specify. EventBridge
    # Scheduler ignores `StartDate` for one-time schedules.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date, in UTC, before which the schedule can invoke its target.
    # Depending on the schedule's recurrence expression, invocations might
    # stop on, or before, the `EndDate` you specify. EventBridge Scheduler
    # ignores `EndDate` for one-time schedules.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter

    # The description you specify for the schedule.
    member description : ::String, "Description"

    # The timezone in which the scheduling expression is evaluated.
    member schedule_expression_timezone : ::String, "ScheduleExpressionTimezone"

    # Specifies whether the schedule is enabled or disabled.
    member state : (AWS::Scheduler::ScheduleState | ::String), "State", converter: AWS::Scheduler::Converters::ScheduleState

    # The ARN for the customer managed KMS key that that you want
    # EventBridge Scheduler to use to encrypt and decrypt your data.
    member kms_key_arn : ::String, "KmsKeyArn"

    # Unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request. If you do not specify a client token,
    # EventBridge Scheduler uses a randomly generated token for the request
    # to ensure idempotency.
    member client_token : ::String, "ClientToken"

    # Specifies the action that EventBridge Scheduler applies to the
    # schedule after the schedule completes invoking the target.
    member action_after_completion : (AWS::Scheduler::ActionAfterCompletion | ::String), "ActionAfterCompletion", converter: AWS::Scheduler::Converters::ActionAfterCompletion

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the schedule that you updated.
    member schedule_arn : ::String, "ScheduleArn", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
