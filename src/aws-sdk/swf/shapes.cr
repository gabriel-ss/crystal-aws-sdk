require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SWF
  # Unit of work sent to an activity worker.
  class ActivityTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The opaque string used as a handle on the task. This token is used by
    # workers to communicate progress and response information back to the
    # system about the task.
    member task_token : ::String, "taskToken", required: true

    # **Required.**
    # The unique ID of the task.
    member activity_id : ::String, "activityId", required: true

    # **Required.**
    # The ID of the `ActivityTaskStarted` event recorded in the history.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # **Required.**
    # The workflow execution that started this activity task.
    member workflow_execution : AWS::SWF::WorkflowExecution, "workflowExecution", required: true

    # **Required.**
    # The type of this activity task.
    member activity_type : AWS::SWF::ActivityType, "activityType", required: true

    # The inputs provided when the activity task was scheduled. The form of
    # the input is user defined and should be meaningful to the activity
    # implementation.
    member input : ::String, "input"

    define_shape_methods
  end

  # Provides the details of the `ActivityTaskCancelRequested` event.
  class ActivityTaskCancelRequestedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `RequestCancelActivityTask`
    # decision for this cancellation request. This information can be useful
    # for diagnosing problems by tracing back the chain of events leading up
    # to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # **Required.**
    # The unique ID of the task.
    member activity_id : ::String, "activityId", required: true

    define_shape_methods
  end

  # Provides the details of the `ActivityTaskCanceled` event.
  class ActivityTaskCanceledEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `ActivityTaskScheduled` event that was recorded when
    # this activity task was scheduled. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `ActivityTaskStarted` event recorded when this activity
    # task was started. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # Details of the cancellation.
    member details : ::String, "details"

    # If set, contains the ID of the last `ActivityTaskCancelRequested`
    # event recorded for this activity task. This information can be useful
    # for diagnosing problems by tracing back the chain of events leading up
    # to this event.
    member latest_cancel_requested_event_id : ::Int64, "latestCancelRequestedEventId", default: 0_i64

    define_shape_methods
  end

  # Provides the details of the `ActivityTaskCompleted` event.
  class ActivityTaskCompletedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `ActivityTaskScheduled` event that was recorded when
    # this activity task was scheduled. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `ActivityTaskStarted` event recorded when this activity
    # task was started. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # The results of the activity task.
    member result : ::String, "result"

    define_shape_methods
  end

  # Provides the details of the `ActivityTaskFailed` event.
  class ActivityTaskFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `ActivityTaskScheduled` event that was recorded when
    # this activity task was scheduled. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `ActivityTaskStarted` event recorded when this activity
    # task was started. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # The reason provided for the failure.
    member reason : ::String, "reason"

    # The details of the failure.
    member details : ::String, "details"

    define_shape_methods
  end

  # Provides the details of the `ActivityTaskScheduled` event.
  class ActivityTaskScheduledEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the activity task.
    member activity_type : AWS::SWF::ActivityType, "activityType", required: true

    # **Required.**
    # The unique ID of the activity task.
    member activity_id : ::String, "activityId", required: true

    # **Required.**
    # The task list in which the activity task has been scheduled.
    member task_list : AWS::SWF::TaskList, "taskList", required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision that resulted in the scheduling of this activity task. This
    # information can be useful for diagnosing problems by tracing back the
    # chain of events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # The input provided to the activity task.
    member input : ::String, "input"

    # Data attached to the event that can be used by the decider in
    # subsequent workflow tasks. This data isn't sent to the activity.
    member control : ::String, "control"

    # The maximum amount of time the activity task can wait to be assigned
    # to a worker.
    member schedule_to_start_timeout : ::String, "scheduleToStartTimeout"

    # The maximum amount of time for this activity task.
    member schedule_to_close_timeout : ::String, "scheduleToCloseTimeout"

    # The maximum amount of time a worker may take to process the activity
    # task.
    member start_to_close_timeout : ::String, "startToCloseTimeout"

    # The priority to assign to the scheduled activity task. If set, this
    # overrides any default priority value that was assigned when the
    # activity type was registered.
    #
    # Valid values are integers that range from Java's `Integer.MIN_VALUE`
    # (-2147483648) to `Integer.MAX_VALUE` (2147483647). Higher numbers
    # indicate higher priority.
    #
    # For more information about setting task priority, see [Setting Task
    # Priority](https://docs.aws.amazon.com/amazonswf/latest/developerguide/programming-priority.html)
    # in the *Amazon SWF Developer Guide*.
    member task_priority : ::String, "taskPriority"

    # The maximum time before which the worker processing this task must
    # report progress by calling RecordActivityTaskHeartbeat. If the timeout
    # is exceeded, the activity task is automatically timed out. If the
    # worker subsequently attempts to record a heartbeat or return a result,
    # it is ignored.
    member heartbeat_timeout : ::String, "heartbeatTimeout"

    define_shape_methods
  end

  # Provides the details of the `ActivityTaskStarted` event.
  class ActivityTaskStartedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `ActivityTaskScheduled` event that was recorded when
    # this activity task was scheduled. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64, required: true

    # Identity of the worker that was assigned this task. This aids
    # diagnostics when problems arise. The form of this identity is user
    # defined.
    member identity : ::String, "identity"

    define_shape_methods
  end

  # Status information about an activity task.
  class ActivityTaskStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Set to `true` if cancellation of the task is requested.
    member cancel_requested : ::Bool, "cancelRequested", default: false, required: true

    define_shape_methods
  end

  # Provides the details of the `ActivityTaskTimedOut` event.
  class ActivityTaskTimedOutEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the timeout that caused this event.
    member timeout_type : (AWS::SWF::ActivityTaskTimeoutType | ::String), "timeoutType", converter: AWS::SWF::Converters::ActivityTaskTimeoutType, required: true

    # **Required.**
    # The ID of the `ActivityTaskScheduled` event that was recorded when
    # this activity task was scheduled. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `ActivityTaskStarted` event recorded when this activity
    # task was started. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # Contains the content of the `details` parameter for the last call made
    # by the activity to `RecordActivityTaskHeartbeat`.
    member details : ::String, "details"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::ActivityTaskTimeoutType, ActivityTaskTimeoutType,
    {StartToClose, "START_TO_CLOSE", ""},
    {ScheduleToStart, "SCHEDULE_TO_START", ""},
    {ScheduleToClose, "SCHEDULE_TO_CLOSE", ""},
    {Heartbeat, "HEARTBEAT", ""},
  )

  # Represents an activity type.
  class ActivityType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of this activity.
    #
    # **Note:**
    #
    # The combination of activity type name and version must be unique
    # within a domain.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of this activity.
    #
    # **Note:**
    #
    # The combination of activity type name and version must be unique with
    # in a domain.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  # Configuration settings registered with the activity type.
  class ActivityTypeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default maximum duration for tasks of an activity type specified
    # when registering the activity type. You can override this default when
    # scheduling a task through the `ScheduleActivityTask` Decision.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member default_task_start_to_close_timeout : ::String, "defaultTaskStartToCloseTimeout"

    # The default maximum time, in seconds, before which a worker processing
    # a task must report progress by calling RecordActivityTaskHeartbeat.
    #
    # You can specify this value only when *registering* an activity type.
    # The registered default value can be overridden when you schedule a
    # task through the `ScheduleActivityTask` Decision. If the activity
    # worker subsequently attempts to record a heartbeat or returns a
    # result, the activity worker receives an `UnknownResource` fault. In
    # this case, Amazon SWF no longer considers the activity task to be
    # valid; the activity worker should clean up the activity task.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member default_task_heartbeat_timeout : ::String, "defaultTaskHeartbeatTimeout"

    # The default task list specified for this activity type at
    # registration. This default is used if a task list isn't provided when
    # a task is scheduled through the `ScheduleActivityTask` Decision. You
    # can override the default registered task list when scheduling a task
    # through the `ScheduleActivityTask` Decision.
    member default_task_list : AWS::SWF::TaskList, "defaultTaskList"

    # The default task priority for tasks of this activity type, specified
    # at registration. If not set, then `0` is used as the default priority.
    # This default can be overridden when scheduling an activity task.
    #
    # Valid values are integers that range from Java's `Integer.MIN_VALUE`
    # (-2147483648) to `Integer.MAX_VALUE` (2147483647). Higher numbers
    # indicate higher priority.
    #
    # For more information about setting task priority, see [Setting Task
    # Priority](https://docs.aws.amazon.com/amazonswf/latest/developerguide/programming-priority.html)
    # in the *Amazon SWF Developer Guide*.
    member default_task_priority : ::String, "defaultTaskPriority"

    # The default maximum duration, specified when registering the activity
    # type, that a task of an activity type can wait before being assigned
    # to a worker. You can override this default when scheduling a task
    # through the `ScheduleActivityTask` Decision.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member default_task_schedule_to_start_timeout : ::String, "defaultTaskScheduleToStartTimeout"

    # The default maximum duration, specified when registering the activity
    # type, for tasks of this activity type. You can override this default
    # when scheduling a task through the `ScheduleActivityTask` Decision.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member default_task_schedule_to_close_timeout : ::String, "defaultTaskScheduleToCloseTimeout"

    define_shape_methods
  end

  # Detailed information about an activity type.
  class ActivityTypeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # General information about the activity type.
    #
    # The status of activity type (returned in the ActivityTypeInfo
    # structure) can be one of the following.
    #
    # - `REGISTERED` – The type is registered and available. Workers
    #   supporting this type should be running.
    # - `DEPRECATED` – The type was deprecated using
    #   DeprecateActivityType, but is still in use. You should keep workers
    #   supporting this type running. You cannot create new tasks of this
    #   type.
    member type_info : AWS::SWF::ActivityTypeInfo, "typeInfo", required: true

    # **Required.**
    # The configuration settings registered with the activity type.
    member configuration : AWS::SWF::ActivityTypeConfiguration, "configuration", required: true

    define_shape_methods
  end

  # Detailed information about an activity type.
  class ActivityTypeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ActivityType type structure representing the activity type.
    member activity_type : AWS::SWF::ActivityType, "activityType", required: true

    # **Required.**
    # The current status of the activity type.
    member status : (AWS::SWF::RegistrationStatus | ::String), "status", converter: AWS::SWF::Converters::RegistrationStatus, required: true

    # **Required.**
    # The date and time this activity type was created through
    # RegisterActivityType.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the activity type provided in RegisterActivityType.
    member description : ::String, "description"

    # If DEPRECATED, the date and time DeprecateActivityType was called.
    member deprecation_date : ::Time, "deprecationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains a paginated list of activity type information structures.
  class ActivityTypeInfos
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of activity type information.
    member type_infos : ::Array(AWS::SWF::ActivityTypeInfo), "typeInfos", required: true

    # If a `NextPageToken` was returned by a previous call, there are more
    # results available. To retrieve the next page of results, make the call
    # again using the returned token in `nextPageToken`. Keep all other
    # arguments unchanged.
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  # Provides the details of the `CancelTimer` decision.
  #
  # **Access Control**
  #
  # You can use IAM policies to control this decision's access to Amazon SWF
  # resources as follows:
  #
  # - Use a `Resource` element with the domain name to limit the action to
  #   only specified domains.
  # - Use an `Action` element to allow or deny permission to call this
  #   action.
  # - You cannot use an IAM policy to constrain this action's parameters.
  #
  # If the caller doesn't have sufficient permissions to invoke the action,
  # or the parameter values fall outside the specified constraints, the
  # action fails. The associated event attribute's `cause` parameter is set
  # to `OPERATION_NOT_PERMITTED`. For details and example IAM policies, see
  # [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  class CancelTimerDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the timer to cancel.
    member timer_id : ::String, "timerId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::CancelTimerFailedCause, CancelTimerFailedCause,
    {TimerIdUnknown, "TIMER_ID_UNKNOWN", ""},
    {OperationNotPermitted, "OPERATION_NOT_PERMITTED", ""},
  )

  # Provides the details of the `CancelTimerFailed` event.
  class CancelTimerFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timerId provided in the `CancelTimer` decision that failed.
    member timer_id : ::String, "timerId", required: true

    # **Required.**
    # The cause of the failure. This information is generated by the system
    # and can be useful for diagnostic purposes.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because it lacked sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::CancelTimerFailedCause | ::String), "cause", converter: AWS::SWF::Converters::CancelTimerFailedCause, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `CancelTimer` decision to cancel
    # this timer. This information can be useful for diagnosing problems by
    # tracing back the chain of events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  # Provides the details of the `CancelWorkflowExecution` decision.
  #
  # **Access Control**
  #
  # You can use IAM policies to control this decision's access to Amazon SWF
  # resources as follows:
  #
  # - Use a `Resource` element with the domain name to limit the action to
  #   only specified domains.
  # - Use an `Action` element to allow or deny permission to call this
  #   action.
  # - You cannot use an IAM policy to constrain this action's parameters.
  #
  # If the caller doesn't have sufficient permissions to invoke the action,
  # or the parameter values fall outside the specified constraints, the
  # action fails. The associated event attribute's `cause` parameter is set
  # to `OPERATION_NOT_PERMITTED`. For details and example IAM policies, see
  # [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  class CancelWorkflowExecutionDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the cancellation.
    member details : ::String, "details"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::CancelWorkflowExecutionFailedCause, CancelWorkflowExecutionFailedCause,
    {UnhandledDecision, "UNHANDLED_DECISION", ""},
    {OperationNotPermitted, "OPERATION_NOT_PERMITTED", ""},
  )

  # Provides the details of the `CancelWorkflowExecutionFailed` event.
  class CancelWorkflowExecutionFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cause of the failure. This information is generated by the system
    # and can be useful for diagnostic purposes.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because it lacked sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::CancelWorkflowExecutionFailedCause | ::String), "cause", converter: AWS::SWF::Converters::CancelWorkflowExecutionFailedCause, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `CancelWorkflowExecution` decision
    # for this cancellation request. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::ChildPolicy, ChildPolicy,
    {Terminate, "TERMINATE", ""},
    {RequestCancel, "REQUEST_CANCEL", ""},
    {Abandon, "ABANDON", ""},
  )

  # Provide details of the `ChildWorkflowExecutionCanceled` event.
  class ChildWorkflowExecutionCanceledEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The child workflow execution that was canceled.
    member workflow_execution : AWS::SWF::WorkflowExecution, "workflowExecution", required: true

    # **Required.**
    # The type of the child workflow execution.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # **Required.**
    # The ID of the `StartChildWorkflowExecutionInitiated` event
    # corresponding to the `StartChildWorkflowExecution` Decision to start
    # this child workflow execution. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member initiated_event_id : ::Int64, "initiatedEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `ChildWorkflowExecutionStarted` event recorded when this
    # child workflow execution was started. This information can be useful
    # for diagnosing problems by tracing back the chain of events leading up
    # to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # Details of the cancellation (if provided).
    member details : ::String, "details"

    define_shape_methods
  end

  # Provides the details of the `ChildWorkflowExecutionCompleted` event.
  class ChildWorkflowExecutionCompletedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The child workflow execution that was completed.
    member workflow_execution : AWS::SWF::WorkflowExecution, "workflowExecution", required: true

    # **Required.**
    # The type of the child workflow execution.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # **Required.**
    # The ID of the `StartChildWorkflowExecutionInitiated` event
    # corresponding to the `StartChildWorkflowExecution` Decision to start
    # this child workflow execution. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member initiated_event_id : ::Int64, "initiatedEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `ChildWorkflowExecutionStarted` event recorded when this
    # child workflow execution was started. This information can be useful
    # for diagnosing problems by tracing back the chain of events leading up
    # to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # The result of the child workflow execution.
    member result : ::String, "result"

    define_shape_methods
  end

  # Provides the details of the `ChildWorkflowExecutionFailed` event.
  class ChildWorkflowExecutionFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The child workflow execution that failed.
    member workflow_execution : AWS::SWF::WorkflowExecution, "workflowExecution", required: true

    # **Required.**
    # The type of the child workflow execution.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # **Required.**
    # The ID of the `StartChildWorkflowExecutionInitiated` event
    # corresponding to the `StartChildWorkflowExecution` Decision to start
    # this child workflow execution. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member initiated_event_id : ::Int64, "initiatedEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `ChildWorkflowExecutionStarted` event recorded when this
    # child workflow execution was started. This information can be useful
    # for diagnosing problems by tracing back the chain of events leading up
    # to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # The reason for the failure (if provided).
    member reason : ::String, "reason"

    # The details of the failure (if provided).
    member details : ::String, "details"

    define_shape_methods
  end

  # Provides the details of the `ChildWorkflowExecutionStarted` event.
  class ChildWorkflowExecutionStartedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The child workflow execution that was started.
    member workflow_execution : AWS::SWF::WorkflowExecution, "workflowExecution", required: true

    # **Required.**
    # The type of the child workflow execution.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # **Required.**
    # The ID of the `StartChildWorkflowExecutionInitiated` event
    # corresponding to the `StartChildWorkflowExecution` Decision to start
    # this child workflow execution. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member initiated_event_id : ::Int64, "initiatedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  # Provides the details of the `ChildWorkflowExecutionTerminated` event.
  class ChildWorkflowExecutionTerminatedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The child workflow execution that was terminated.
    member workflow_execution : AWS::SWF::WorkflowExecution, "workflowExecution", required: true

    # **Required.**
    # The type of the child workflow execution.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # **Required.**
    # The ID of the `StartChildWorkflowExecutionInitiated` event
    # corresponding to the `StartChildWorkflowExecution` Decision to start
    # this child workflow execution. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member initiated_event_id : ::Int64, "initiatedEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `ChildWorkflowExecutionStarted` event recorded when this
    # child workflow execution was started. This information can be useful
    # for diagnosing problems by tracing back the chain of events leading up
    # to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  # Provides the details of the `ChildWorkflowExecutionTimedOut` event.
  class ChildWorkflowExecutionTimedOutEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The child workflow execution that timed out.
    member workflow_execution : AWS::SWF::WorkflowExecution, "workflowExecution", required: true

    # **Required.**
    # The type of the child workflow execution.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # **Required.**
    # The type of the timeout that caused the child workflow execution to
    # time out.
    member timeout_type : (AWS::SWF::WorkflowExecutionTimeoutType | ::String), "timeoutType", converter: AWS::SWF::Converters::WorkflowExecutionTimeoutType, required: true

    # **Required.**
    # The ID of the `StartChildWorkflowExecutionInitiated` event
    # corresponding to the `StartChildWorkflowExecution` Decision to start
    # this child workflow execution. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member initiated_event_id : ::Int64, "initiatedEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `ChildWorkflowExecutionStarted` event recorded when this
    # child workflow execution was started. This information can be useful
    # for diagnosing problems by tracing back the chain of events leading up
    # to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::CloseStatus, CloseStatus,
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
    {Terminated, "TERMINATED", ""},
    {ContinuedAsNew, "CONTINUED_AS_NEW", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # Used to filter the closed workflow executions in visibility APIs by
  # their close status.
  class CloseStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The close status that must match the close status of an execution for
    # it to meet the criteria of this filter.
    member status : (AWS::SWF::CloseStatus | ::String), "status", converter: AWS::SWF::Converters::CloseStatus, required: true

    define_shape_methods
  end

  # Provides the details of the `CompleteWorkflowExecution` decision.
  #
  # **Access Control**
  #
  # You can use IAM policies to control this decision's access to Amazon SWF
  # resources as follows:
  #
  # - Use a `Resource` element with the domain name to limit the action to
  #   only specified domains.
  # - Use an `Action` element to allow or deny permission to call this
  #   action.
  # - You cannot use an IAM policy to constrain this action's parameters.
  #
  # If the caller doesn't have sufficient permissions to invoke the action,
  # or the parameter values fall outside the specified constraints, the
  # action fails. The associated event attribute's `cause` parameter is set
  # to `OPERATION_NOT_PERMITTED`. For details and example IAM policies, see
  # [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  class CompleteWorkflowExecutionDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The result of the workflow execution. The form of the result is
    # implementation defined.
    member result : ::String, "result"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::CompleteWorkflowExecutionFailedCause, CompleteWorkflowExecutionFailedCause,
    {UnhandledDecision, "UNHANDLED_DECISION", ""},
    {OperationNotPermitted, "OPERATION_NOT_PERMITTED", ""},
  )

  # Provides the details of the `CompleteWorkflowExecutionFailed` event.
  class CompleteWorkflowExecutionFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cause of the failure. This information is generated by the system
    # and can be useful for diagnostic purposes.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because it lacked sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::CompleteWorkflowExecutionFailedCause | ::String), "cause", converter: AWS::SWF::Converters::CompleteWorkflowExecutionFailedCause, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `CompleteWorkflowExecution`
    # decision to complete this execution. This information can be useful
    # for diagnosing problems by tracing back the chain of events leading up
    # to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  # Provides the details of the `ContinueAsNewWorkflowExecution` decision.
  #
  # **Access Control**
  #
  # You can use IAM policies to control this decision's access to Amazon SWF
  # resources as follows:
  #
  # - Use a `Resource` element with the domain name to limit the action to
  #   only specified domains.
  # - Use an `Action` element to allow or deny permission to call this
  #   action.
  # - Constrain the following parameters by using a `Condition` element with
  #   the appropriate keys. `tag` – A tag used to identify the workflow
  #   execution
  # - `taskList` – String constraint. The key is `swf:taskList.name`.
  # - `workflowType.version` – String constraint. The key is
  #   `swf:workflowType.version`.
  #
  # If the caller doesn't have sufficient permissions to invoke the action,
  # or the parameter values fall outside the specified constraints, the
  # action fails. The associated event attribute's `cause` parameter is set
  # to `OPERATION_NOT_PERMITTED`. For details and example IAM policies, see
  # [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  class ContinueAsNewWorkflowExecutionDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The input provided to the new workflow execution.
    member input : ::String, "input"

    # If set, specifies the total duration for this workflow execution. This
    # overrides the `defaultExecutionStartToCloseTimeout` specified when
    # registering the workflow type.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    #
    # **Note:**
    #
    # An execution start-to-close timeout for this workflow execution must
    # be specified either as a default for the workflow type or through this
    # field. If neither this field is set nor a default execution
    # start-to-close timeout was specified at registration time then a fault
    # is returned.
    member execution_start_to_close_timeout : ::String, "executionStartToCloseTimeout"

    # The task list to use for the decisions of the new (continued) workflow
    # execution.
    member task_list : AWS::SWF::TaskList, "taskList"

    # The task priority that, if set, specifies the priority for the
    # decision tasks for this workflow execution. This overrides the
    # defaultTaskPriority specified when registering the workflow type.
    # Valid values are integers that range from Java's `Integer.MIN_VALUE`
    # (-2147483648) to `Integer.MAX_VALUE` (2147483647). Higher numbers
    # indicate higher priority.
    #
    # For more information about setting task priority, see [Setting Task
    # Priority](https://docs.aws.amazon.com/amazonswf/latest/developerguide/programming-priority.html)
    # in the *Amazon SWF Developer Guide*.
    member task_priority : ::String, "taskPriority"

    # Specifies the maximum duration of decision tasks for the new workflow
    # execution. This parameter overrides the
    # `defaultTaskStartToCloseTimout` specified when registering the
    # workflow type using RegisterWorkflowType.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    #
    # **Note:**
    #
    # A task start-to-close timeout for the new workflow execution must be
    # specified either as a default for the workflow type or through this
    # parameter. If neither this parameter is set nor a default task
    # start-to-close timeout was specified at registration time then a fault
    # is returned.
    member task_start_to_close_timeout : ::String, "taskStartToCloseTimeout"

    # If set, specifies the policy to use for the child workflow executions
    # of the new execution if it is terminated by calling the
    # TerminateWorkflowExecution action explicitly or due to an expired
    # timeout. This policy overrides the default child policy specified when
    # registering the workflow type using RegisterWorkflowType.
    #
    # The supported child policies are:
    #
    # - `TERMINATE` – The child executions are terminated.
    # - `REQUEST_CANCEL` – A request to cancel is attempted for each child
    #   execution by recording a `WorkflowExecutionCancelRequested` event in
    #   its history. It is up to the decider to take appropriate actions
    #   when it receives an execution history with this event.
    # - `ABANDON` – No action is taken. The child executions continue to
    #   run.
    #
    # **Note:**
    #
    # A child policy for this workflow execution must be specified either as
    # a default for the workflow type or through this parameter. If neither
    # this parameter is set nor a default child policy was specified at
    # registration time then a fault is returned.
    member child_policy : (AWS::SWF::ChildPolicy | ::String), "childPolicy", converter: AWS::SWF::Converters::ChildPolicy

    # The list of tags to associate with the new workflow execution. A
    # maximum of 5 tags can be specified. You can list workflow executions
    # with a specific tag by calling ListOpenWorkflowExecutions or
    # ListClosedWorkflowExecutions and specifying a TagFilter.
    member tag_list : ::Array(::String), "tagList"

    # The version of the workflow to start.
    member workflow_type_version : ::String, "workflowTypeVersion"

    # The IAM role to attach to the new (continued) execution.
    member lambda_role : ::String, "lambdaRole"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::ContinueAsNewWorkflowExecutionFailedCause, ContinueAsNewWorkflowExecutionFailedCause,
    {UnhandledDecision, "UNHANDLED_DECISION", ""},
    {WorkflowTypeDeprecated, "WORKFLOW_TYPE_DEPRECATED", ""},
    {WorkflowTypeDoesNotExist, "WORKFLOW_TYPE_DOES_NOT_EXIST", ""},
    {DefaultExecutionStartToCloseTimeoutUndefined, "DEFAULT_EXECUTION_START_TO_CLOSE_TIMEOUT_UNDEFINED", ""},
    {DefaultTaskStartToCloseTimeoutUndefined, "DEFAULT_TASK_START_TO_CLOSE_TIMEOUT_UNDEFINED", ""},
    {DefaultTaskListUndefined, "DEFAULT_TASK_LIST_UNDEFINED", ""},
    {DefaultChildPolicyUndefined, "DEFAULT_CHILD_POLICY_UNDEFINED", ""},
    {ContinueAsNewWorkflowExecutionRateExceeded, "CONTINUE_AS_NEW_WORKFLOW_EXECUTION_RATE_EXCEEDED", ""},
    {OperationNotPermitted, "OPERATION_NOT_PERMITTED", ""},
  )

  # Provides the details of the `ContinueAsNewWorkflowExecutionFailed`
  # event.
  class ContinueAsNewWorkflowExecutionFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cause of the failure. This information is generated by the system
    # and can be useful for diagnostic purposes.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because it lacked sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::ContinueAsNewWorkflowExecutionFailedCause | ::String), "cause", converter: AWS::SWF::Converters::ContinueAsNewWorkflowExecutionFailedCause, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `ContinueAsNewWorkflowExecution`
    # decision that started this execution. This information can be useful
    # for diagnosing problems by tracing back the chain of events leading up
    # to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  class CountClosedWorkflowExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain containing the workflow executions to count.
    member domain : ::String, "domain", required: true

    # If specified, only workflow executions that meet the start time
    # criteria of the filter are counted.
    #
    # **Note:**
    #
    # `startTimeFilter` and `closeTimeFilter` are mutually exclusive. You
    # must specify one of these in a request but not both.
    member start_time_filter : AWS::SWF::ExecutionTimeFilter, "startTimeFilter"

    # If specified, only workflow executions that meet the close time
    # criteria of the filter are counted.
    #
    # **Note:**
    #
    # `startTimeFilter` and `closeTimeFilter` are mutually exclusive. You
    # must specify one of these in a request but not both.
    member close_time_filter : AWS::SWF::ExecutionTimeFilter, "closeTimeFilter"

    # If specified, only workflow executions matching the `WorkflowId` in
    # the filter are counted.
    #
    # **Note:**
    #
    # `closeStatusFilter`, `executionFilter`, `typeFilter` and `tagFilter`
    # are mutually exclusive. You can specify at most one of these in a
    # request.
    member execution_filter : AWS::SWF::WorkflowExecutionFilter, "executionFilter"

    # If specified, indicates the type of the workflow executions to be
    # counted.
    #
    # **Note:**
    #
    # `closeStatusFilter`, `executionFilter`, `typeFilter` and `tagFilter`
    # are mutually exclusive. You can specify at most one of these in a
    # request.
    member type_filter : AWS::SWF::WorkflowTypeFilter, "typeFilter"

    # If specified, only executions that have a tag that matches the filter
    # are counted.
    #
    # **Note:**
    #
    # `closeStatusFilter`, `executionFilter`, `typeFilter` and `tagFilter`
    # are mutually exclusive. You can specify at most one of these in a
    # request.
    member tag_filter : AWS::SWF::TagFilter, "tagFilter"

    # If specified, only workflow executions that match this close status
    # are counted. This filter has an affect only if `executionStatus` is
    # specified as `CLOSED`.
    #
    # **Note:**
    #
    # `closeStatusFilter`, `executionFilter`, `typeFilter` and `tagFilter`
    # are mutually exclusive. You can specify at most one of these in a
    # request.
    member close_status_filter : AWS::SWF::CloseStatusFilter, "closeStatusFilter"

    define_shape_methods
  end

  class CountOpenWorkflowExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain containing the workflow executions to count.
    member domain : ::String, "domain", required: true

    # **Required.**
    # Specifies the start time criteria that workflow executions must meet
    # in order to be counted.
    member start_time_filter : AWS::SWF::ExecutionTimeFilter, "startTimeFilter", required: true

    # Specifies the type of the workflow executions to be counted.
    #
    # **Note:**
    #
    # `executionFilter`, `typeFilter` and `tagFilter` are mutually
    # exclusive. You can specify at most one of these in a request.
    member type_filter : AWS::SWF::WorkflowTypeFilter, "typeFilter"

    # If specified, only executions that have a tag that matches the filter
    # are counted.
    #
    # **Note:**
    #
    # `executionFilter`, `typeFilter` and `tagFilter` are mutually
    # exclusive. You can specify at most one of these in a request.
    member tag_filter : AWS::SWF::TagFilter, "tagFilter"

    # If specified, only workflow executions matching the `WorkflowId` in
    # the filter are counted.
    #
    # **Note:**
    #
    # `executionFilter`, `typeFilter` and `tagFilter` are mutually
    # exclusive. You can specify at most one of these in a request.
    member execution_filter : AWS::SWF::WorkflowExecutionFilter, "executionFilter"

    define_shape_methods
  end

  class CountPendingActivityTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain that contains the task list.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The name of the task list.
    member task_list : AWS::SWF::TaskList, "taskList", required: true

    define_shape_methods
  end

  class CountPendingDecisionTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain that contains the task list.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The name of the task list.
    member task_list : AWS::SWF::TaskList, "taskList", required: true

    define_shape_methods
  end

  # Specifies a decision made by the decider. A decision can be one of these
  # types:
  #
  # - `CancelTimer` – Cancels a previously started timer and records a
  #   `TimerCanceled` event in the history.
  # - `CancelWorkflowExecution` – Closes the workflow execution and
  #   records a `WorkflowExecutionCanceled` event in the history.
  # - `CompleteWorkflowExecution` – Closes the workflow execution and
  #   records a `WorkflowExecutionCompleted` event in the history .
  # - `ContinueAsNewWorkflowExecution` – Closes the workflow execution and
  #   starts a new workflow execution of the same type using the same
  #   workflow ID and a unique run Id. A `WorkflowExecutionContinuedAsNew`
  #   event is recorded in the history.
  # - `FailWorkflowExecution` – Closes the workflow execution and records
  #   a `WorkflowExecutionFailed` event in the history.
  # - `RecordMarker` – Records a `MarkerRecorded` event in the history.
  #   Markers can be used for adding custom information in the history for
  #   instance to let deciders know that they don't need to look at the
  #   history beyond the marker event.
  # - `RequestCancelActivityTask` – Attempts to cancel a previously
  #   scheduled activity task. If the activity task was scheduled but has
  #   not been assigned to a worker, then it is canceled. If the activity
  #   task was already assigned to a worker, then the worker is informed
  #   that cancellation has been requested in the response to
  #   RecordActivityTaskHeartbeat.
  # - `RequestCancelExternalWorkflowExecution` – Requests that a request
  #   be made to cancel the specified external workflow execution and
  #   records a `RequestCancelExternalWorkflowExecutionInitiated` event in
  #   the history.
  # - `ScheduleActivityTask` – Schedules an activity task.
  # - `SignalExternalWorkflowExecution` – Requests a signal to be
  #   delivered to the specified external workflow execution and records a
  #   `SignalExternalWorkflowExecutionInitiated` event in the history.
  # - `StartChildWorkflowExecution` – Requests that a child workflow
  #   execution be started and records a
  #   `StartChildWorkflowExecutionInitiated` event in the history. The child
  #   workflow execution is a separate workflow execution with its own
  #   history.
  # - `StartTimer` – Starts a timer for this workflow execution and
  #   records a `TimerStarted` event in the history. This timer fires after
  #   the specified delay and record a `TimerFired` event.
  #
  # **Access Control**
  #
  # If you grant permission to use `RespondDecisionTaskCompleted`, you can
  # use IAM policies to express permissions for the list of decisions
  # returned by this action as if they were members of the API. Treating
  # decisions as a pseudo API maintains a uniform conceptual model and helps
  # keep policies readable. For details and example IAM policies, see [Using
  # IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  #
  # **Decision Failure**
  #
  # Decisions can fail for several reasons
  #
  # - The ordering of decisions should follow a logical flow. Some decisions
  #   might not make sense in the current context of the workflow execution
  #   and therefore fails.
  # - A limit on your account was reached.
  # - The decision lacks sufficient permissions.
  #
  # One of the following events might be added to the history to indicate an
  # error. The event attribute's `cause` parameter indicates the cause. If
  # `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed because
  # it lacked sufficient permissions. For details and example IAM policies,
  # see [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  #
  # - `ScheduleActivityTaskFailed` – A `ScheduleActivityTask` decision
  #   failed. This could happen if the activity type specified in the
  #   decision isn't registered, is in a deprecated state, or the decision
  #   isn't properly configured.
  # - `RequestCancelActivityTaskFailed` – A `RequestCancelActivityTask`
  #   decision failed. This could happen if there is no open activity task
  #   with the specified activityId.
  # - `StartTimerFailed` – A `StartTimer` decision failed. This could
  #   happen if there is another open timer with the same timerId.
  # - `CancelTimerFailed` – A `CancelTimer` decision failed. This could
  #   happen if there is no open timer with the specified timerId.
  # - `StartChildWorkflowExecutionFailed` – A
  #   `StartChildWorkflowExecution` decision failed. This could happen if
  #   the workflow type specified isn't registered, is deprecated, or the
  #   decision isn't properly configured.
  # - `SignalExternalWorkflowExecutionFailed` – A
  #   `SignalExternalWorkflowExecution` decision failed. This could happen
  #   if the `workflowID` specified in the decision was incorrect.
  # - `RequestCancelExternalWorkflowExecutionFailed` – A
  #   `RequestCancelExternalWorkflowExecution` decision failed. This could
  #   happen if the `workflowID` specified in the decision was incorrect.
  # - `CancelWorkflowExecutionFailed` – A `CancelWorkflowExecution`
  #   decision failed. This could happen if there is an unhandled decision
  #   task pending in the workflow execution.
  # - `CompleteWorkflowExecutionFailed` – A `CompleteWorkflowExecution`
  #   decision failed. This could happen if there is an unhandled decision
  #   task pending in the workflow execution.
  # - `ContinueAsNewWorkflowExecutionFailed` – A
  #   `ContinueAsNewWorkflowExecution` decision failed. This could happen if
  #   there is an unhandled decision task pending in the workflow execution
  #   or the ContinueAsNewWorkflowExecution decision was not configured
  #   correctly.
  # - `FailWorkflowExecutionFailed` – A `FailWorkflowExecution` decision
  #   failed. This could happen if there is an unhandled decision task
  #   pending in the workflow execution.
  #
  # The preceding error events might occur due to an error in the decider
  # logic, which might put the workflow execution in an unstable state The
  # cause field in the event structure for the error event indicates the
  # cause of the error.
  #
  # **Note:**
  #
  # A workflow execution may be closed by the decider by returning one of
  # the following decisions when completing a decision task:
  # `CompleteWorkflowExecution`, `FailWorkflowExecution`,
  # `CancelWorkflowExecution` and `ContinueAsNewWorkflowExecution`. An
  # `UnhandledDecision` fault is returned if a workflow closing decision is
  # specified and a signal or activity event had been added to the history
  # while the decision task was being performed by the decider. Unlike the
  # above situations which are logic issues, this fault is always possible
  # because of race conditions in a distributed system. The right action
  # here is to call RespondDecisionTaskCompleted without any decisions. This
  # would result in another decision task with these new events included in
  # the history. The decider should handle the new events and may decide to
  # close the workflow execution.
  #
  # **How to Code a Decision**
  #
  # You code a decision by first setting the decision type field to one of
  # the above decision values, and then set the corresponding attributes
  # field shown below:
  #
  # - `ScheduleActivityTaskDecisionAttributes`
  # - `RequestCancelActivityTaskDecisionAttributes`
  # - `CompleteWorkflowExecutionDecisionAttributes`
  # - `FailWorkflowExecutionDecisionAttributes`
  # - `CancelWorkflowExecutionDecisionAttributes`
  # - `ContinueAsNewWorkflowExecutionDecisionAttributes`
  # - `RecordMarkerDecisionAttributes`
  # - `StartTimerDecisionAttributes`
  # - `CancelTimerDecisionAttributes`
  # - `SignalExternalWorkflowExecutionDecisionAttributes`
  # - `RequestCancelExternalWorkflowExecutionDecisionAttributes`
  # - `StartChildWorkflowExecutionDecisionAttributes`
  class Decision
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of the decision.
    member decision_type : (AWS::SWF::DecisionType | ::String), "decisionType", converter: AWS::SWF::Converters::DecisionType, required: true

    # Provides the details of the `ScheduleActivityTask` decision. It isn't
    # set for other decision types.
    member schedule_activity_task_decision_attributes : AWS::SWF::ScheduleActivityTaskDecisionAttributes, "scheduleActivityTaskDecisionAttributes"

    # Provides the details of the `RequestCancelActivityTask` decision. It
    # isn't set for other decision types.
    member request_cancel_activity_task_decision_attributes : AWS::SWF::RequestCancelActivityTaskDecisionAttributes, "requestCancelActivityTaskDecisionAttributes"

    # Provides the details of the `CompleteWorkflowExecution` decision. It
    # isn't set for other decision types.
    member complete_workflow_execution_decision_attributes : AWS::SWF::CompleteWorkflowExecutionDecisionAttributes, "completeWorkflowExecutionDecisionAttributes"

    # Provides the details of the `FailWorkflowExecution` decision. It isn't
    # set for other decision types.
    member fail_workflow_execution_decision_attributes : AWS::SWF::FailWorkflowExecutionDecisionAttributes, "failWorkflowExecutionDecisionAttributes"

    # Provides the details of the `CancelWorkflowExecution` decision. It
    # isn't set for other decision types.
    member cancel_workflow_execution_decision_attributes : AWS::SWF::CancelWorkflowExecutionDecisionAttributes, "cancelWorkflowExecutionDecisionAttributes"

    # Provides the details of the `ContinueAsNewWorkflowExecution` decision.
    # It isn't set for other decision types.
    member continue_as_new_workflow_execution_decision_attributes : AWS::SWF::ContinueAsNewWorkflowExecutionDecisionAttributes, "continueAsNewWorkflowExecutionDecisionAttributes"

    # Provides the details of the `RecordMarker` decision. It isn't set for
    # other decision types.
    member record_marker_decision_attributes : AWS::SWF::RecordMarkerDecisionAttributes, "recordMarkerDecisionAttributes"

    # Provides the details of the `StartTimer` decision. It isn't set for
    # other decision types.
    member start_timer_decision_attributes : AWS::SWF::StartTimerDecisionAttributes, "startTimerDecisionAttributes"

    # Provides the details of the `CancelTimer` decision. It isn't set for
    # other decision types.
    member cancel_timer_decision_attributes : AWS::SWF::CancelTimerDecisionAttributes, "cancelTimerDecisionAttributes"

    # Provides the details of the `SignalExternalWorkflowExecution`
    # decision. It isn't set for other decision types.
    member signal_external_workflow_execution_decision_attributes : AWS::SWF::SignalExternalWorkflowExecutionDecisionAttributes, "signalExternalWorkflowExecutionDecisionAttributes"

    # Provides the details of the `RequestCancelExternalWorkflowExecution`
    # decision. It isn't set for other decision types.
    member request_cancel_external_workflow_execution_decision_attributes : AWS::SWF::RequestCancelExternalWorkflowExecutionDecisionAttributes, "requestCancelExternalWorkflowExecutionDecisionAttributes"

    # Provides the details of the `StartChildWorkflowExecution` decision. It
    # isn't set for other decision types.
    member start_child_workflow_execution_decision_attributes : AWS::SWF::StartChildWorkflowExecutionDecisionAttributes, "startChildWorkflowExecutionDecisionAttributes"

    # Provides the details of the `ScheduleLambdaFunction` decision. It
    # isn't set for other decision types.
    member schedule_lambda_function_decision_attributes : AWS::SWF::ScheduleLambdaFunctionDecisionAttributes, "scheduleLambdaFunctionDecisionAttributes"

    define_shape_methods
  end

  # A structure that represents a decision task. Decision tasks are sent to
  # deciders in order for them to make decisions.
  class DecisionTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The opaque string used as a handle on the task. This token is used by
    # workers to communicate progress and response information back to the
    # system about the task.
    member task_token : ::String, "taskToken", required: true

    # **Required.**
    # The ID of the `DecisionTaskStarted` event recorded in the history.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # **Required.**
    # The workflow execution for which this decision task was created.
    member workflow_execution : AWS::SWF::WorkflowExecution, "workflowExecution", required: true

    # **Required.**
    # The type of the workflow execution for which this decision task was
    # created.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # **Required.**
    # A paginated list of history events of the workflow execution. The
    # decider uses this during the processing of the decision task.
    member events : ::Array(AWS::SWF::HistoryEvent), "events", required: true

    # If a `NextPageToken` was returned by a previous call, there are more
    # results available. To retrieve the next page of results, make the call
    # again using the returned token in `nextPageToken`. Keep all other
    # arguments unchanged.
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    member next_page_token : ::String, "nextPageToken"

    # The ID of the DecisionTaskStarted event of the previous decision task
    # of this workflow execution that was processed by the decider. This can
    # be used to determine the events in the history new since the last
    # decision task received by the decider.
    member previous_started_event_id : ::Int64, "previousStartedEventId", default: 0_i64

    define_shape_methods
  end

  # Provides the details of the `DecisionTaskCompleted` event.
  class DecisionTaskCompletedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `DecisionTaskScheduled` event that was recorded when
    # this decision task was scheduled. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `DecisionTaskStarted` event recorded when this decision
    # task was started. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # User defined context for the workflow execution.
    member execution_context : ::String, "executionContext"

    member task_list : AWS::SWF::TaskList, "taskList"

    # The maximum amount of time the decision task can wait to be assigned
    # to a worker.
    member task_list_schedule_to_start_timeout : ::String, "taskListScheduleToStartTimeout"

    define_shape_methods
  end

  # Provides details about the `DecisionTaskScheduled` event.
  class DecisionTaskScheduledEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the task list in which the decision task was scheduled.
    member task_list : AWS::SWF::TaskList, "taskList", required: true

    # A task priority that, if set, specifies the priority for this decision
    # task. Valid values are integers that range from Java's
    # `Integer.MIN_VALUE` (-2147483648) to `Integer.MAX_VALUE` (2147483647).
    # Higher numbers indicate higher priority.
    #
    # For more information about setting task priority, see [Setting Task
    # Priority](https://docs.aws.amazon.com/amazonswf/latest/developerguide/programming-priority.html)
    # in the *Amazon SWF Developer Guide*.
    member task_priority : ::String, "taskPriority"

    # The maximum duration for this decision task. The task is considered
    # timed out if it doesn't completed within this duration.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member start_to_close_timeout : ::String, "startToCloseTimeout"

    # The maximum amount of time the decision task can wait to be assigned
    # to a worker.
    member schedule_to_start_timeout : ::String, "scheduleToStartTimeout"

    define_shape_methods
  end

  # Provides the details of the `DecisionTaskStarted` event.
  class DecisionTaskStartedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `DecisionTaskScheduled` event that was recorded when
    # this decision task was scheduled. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64, required: true

    # Identity of the decider making the request. This enables diagnostic
    # tracing when problems arise. The form of this identity is user
    # defined.
    member identity : ::String, "identity"

    define_shape_methods
  end

  # Provides the details of the `DecisionTaskTimedOut` event.
  class DecisionTaskTimedOutEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of timeout that expired before the decision task could be
    # completed.
    member timeout_type : (AWS::SWF::DecisionTaskTimeoutType | ::String), "timeoutType", converter: AWS::SWF::Converters::DecisionTaskTimeoutType, required: true

    # **Required.**
    # The ID of the `DecisionTaskScheduled` event that was recorded when
    # this decision task was scheduled. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `DecisionTaskStarted` event recorded when this decision
    # task was started. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::DecisionTaskTimeoutType, DecisionTaskTimeoutType,
    {StartToClose, "START_TO_CLOSE", ""},
    {ScheduleToStart, "SCHEDULE_TO_START", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SWF::DecisionType, DecisionType,
    {ScheduleActivityTask, "ScheduleActivityTask", ""},
    {RequestCancelActivityTask, "RequestCancelActivityTask", ""},
    {CompleteWorkflowExecution, "CompleteWorkflowExecution", ""},
    {FailWorkflowExecution, "FailWorkflowExecution", ""},
    {CancelWorkflowExecution, "CancelWorkflowExecution", ""},
    {ContinueAsNewWorkflowExecution, "ContinueAsNewWorkflowExecution", ""},
    {RecordMarker, "RecordMarker", ""},
    {StartTimer, "StartTimer", ""},
    {CancelTimer, "CancelTimer", ""},
    {SignalExternalWorkflowExecution, "SignalExternalWorkflowExecution", ""},
    {RequestCancelExternalWorkflowExecution, "RequestCancelExternalWorkflowExecution", ""},
    {StartChildWorkflowExecution, "StartChildWorkflowExecution", ""},
    {ScheduleLambdaFunction, "ScheduleLambdaFunction", ""},
  )

  struct DefaultUndefinedFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The `StartWorkflowExecution` API action was called without the required
  # parameters set.
  #
  # Some workflow execution parameters, such as the decision `taskList`,
  # must be set to start the execution. However, these parameters might have
  # been set as defaults when the workflow type was registered. In this
  # case, you can omit these parameters from the `StartWorkflowExecution`
  # call and Amazon SWF uses the values defined in the workflow type.
  #
  # **Note:**
  #
  # If these parameters aren't set and no default parameters were defined in
  # the workflow type, this error is displayed.
  class DefaultUndefinedFault < ServiceError
    json_error DefaultUndefinedFaultPayload, message: message, message_key: "message"
  end

  class DeleteActivityTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain in which the activity type is registered.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The activity type to delete.
    member activity_type : AWS::SWF::ActivityType, "activityType", required: true

    define_shape_methods
  end

  class DeleteWorkflowTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain in which the workflow type is registered.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The workflow type to delete.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    define_shape_methods
  end

  class DeprecateActivityTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain in which the activity type is registered.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The activity type to deprecate.
    member activity_type : AWS::SWF::ActivityType, "activityType", required: true

    define_shape_methods
  end

  class DeprecateDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain to deprecate.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeprecateWorkflowTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain in which the workflow type is registered.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The workflow type to deprecate.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    define_shape_methods
  end

  class DescribeActivityTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain in which the activity type is registered.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The activity type to get information about. Activity types are
    # identified by the `name` and `version` that were supplied when the
    # activity was registered.
    member activity_type : AWS::SWF::ActivityType, "activityType", required: true

    define_shape_methods
  end

  class DescribeDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain to describe.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DescribeWorkflowExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain containing the workflow execution.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The workflow execution to describe.
    member execution : AWS::SWF::WorkflowExecution, "execution", required: true

    define_shape_methods
  end

  class DescribeWorkflowTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain in which this workflow type is registered.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The workflow type to describe.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    define_shape_methods
  end

  struct DomainAlreadyExistsFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description that may help with diagnosing the cause of the fault.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned if the domain already exists. You may get this fault if you are
  # registering a domain that is either already registered or deprecated, or
  # if you undeprecate a domain that is currently registered.
  class DomainAlreadyExistsFault < ServiceError
    json_error DomainAlreadyExistsFaultPayload, message: message, message_key: "message"
  end

  # Contains the configuration settings of a domain.
  class DomainConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The retention period for workflow executions in this domain.
    member workflow_execution_retention_period_in_days : ::String, "workflowExecutionRetentionPeriodInDays", required: true

    define_shape_methods
  end

  struct DomainDeprecatedFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description that may help with diagnosing the cause of the fault.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned when the specified domain has been deprecated.
  class DomainDeprecatedFault < ServiceError
    json_error DomainDeprecatedFaultPayload, message: message, message_key: "message"
  end

  # Contains details of a domain.
  class DomainDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The basic information about a domain, such as its name, status, and
    # description.
    member domain_info : AWS::SWF::DomainInfo, "domainInfo", required: true

    # **Required.**
    # The domain configuration. Currently, this includes only the domain's
    # retention period.
    member configuration : AWS::SWF::DomainConfiguration, "configuration", required: true

    define_shape_methods
  end

  # Contains general information about a domain.
  class DomainInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain. This name is unique within the account.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the domain:
    #
    # - `REGISTERED` – The domain is properly registered and available.
    #   You can use this domain for registering types and creating new
    #   workflow executions.
    # - `DEPRECATED` – The domain was deprecated using DeprecateDomain,
    #   but is still in use. You should not create new workflow executions
    #   in this domain.
    member status : (AWS::SWF::RegistrationStatus | ::String), "status", converter: AWS::SWF::Converters::RegistrationStatus, required: true

    # The description of the domain provided through RegisterDomain.
    member description : ::String, "description"

    # The ARN of the domain.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # Contains a paginated collection of DomainInfo structures.
  class DomainInfos
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of DomainInfo structures.
    member domain_infos : ::Array(AWS::SWF::DomainInfo), "domainInfos", required: true

    # If a `NextPageToken` was returned by a previous call, there are more
    # results available. To retrieve the next page of results, make the call
    # again using the returned token in `nextPageToken`. Keep all other
    # arguments unchanged.
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::EventType, EventType,
    {WorkflowExecutionStarted, "WorkflowExecutionStarted", ""},
    {WorkflowExecutionCancelRequested, "WorkflowExecutionCancelRequested", ""},
    {WorkflowExecutionCompleted, "WorkflowExecutionCompleted", ""},
    {CompleteWorkflowExecutionFailed, "CompleteWorkflowExecutionFailed", ""},
    {WorkflowExecutionFailed, "WorkflowExecutionFailed", ""},
    {FailWorkflowExecutionFailed, "FailWorkflowExecutionFailed", ""},
    {WorkflowExecutionTimedOut, "WorkflowExecutionTimedOut", ""},
    {WorkflowExecutionCanceled, "WorkflowExecutionCanceled", ""},
    {CancelWorkflowExecutionFailed, "CancelWorkflowExecutionFailed", ""},
    {WorkflowExecutionContinuedAsNew, "WorkflowExecutionContinuedAsNew", ""},
    {ContinueAsNewWorkflowExecutionFailed, "ContinueAsNewWorkflowExecutionFailed", ""},
    {WorkflowExecutionTerminated, "WorkflowExecutionTerminated", ""},
    {DecisionTaskScheduled, "DecisionTaskScheduled", ""},
    {DecisionTaskStarted, "DecisionTaskStarted", ""},
    {DecisionTaskCompleted, "DecisionTaskCompleted", ""},
    {DecisionTaskTimedOut, "DecisionTaskTimedOut", ""},
    {ActivityTaskScheduled, "ActivityTaskScheduled", ""},
    {ScheduleActivityTaskFailed, "ScheduleActivityTaskFailed", ""},
    {ActivityTaskStarted, "ActivityTaskStarted", ""},
    {ActivityTaskCompleted, "ActivityTaskCompleted", ""},
    {ActivityTaskFailed, "ActivityTaskFailed", ""},
    {ActivityTaskTimedOut, "ActivityTaskTimedOut", ""},
    {ActivityTaskCanceled, "ActivityTaskCanceled", ""},
    {ActivityTaskCancelRequested, "ActivityTaskCancelRequested", ""},
    {RequestCancelActivityTaskFailed, "RequestCancelActivityTaskFailed", ""},
    {WorkflowExecutionSignaled, "WorkflowExecutionSignaled", ""},
    {MarkerRecorded, "MarkerRecorded", ""},
    {RecordMarkerFailed, "RecordMarkerFailed", ""},
    {TimerStarted, "TimerStarted", ""},
    {StartTimerFailed, "StartTimerFailed", ""},
    {TimerFired, "TimerFired", ""},
    {TimerCanceled, "TimerCanceled", ""},
    {CancelTimerFailed, "CancelTimerFailed", ""},
    {StartChildWorkflowExecutionInitiated, "StartChildWorkflowExecutionInitiated", ""},
    {StartChildWorkflowExecutionFailed, "StartChildWorkflowExecutionFailed", ""},
    {ChildWorkflowExecutionStarted, "ChildWorkflowExecutionStarted", ""},
    {ChildWorkflowExecutionCompleted, "ChildWorkflowExecutionCompleted", ""},
    {ChildWorkflowExecutionFailed, "ChildWorkflowExecutionFailed", ""},
    {ChildWorkflowExecutionTimedOut, "ChildWorkflowExecutionTimedOut", ""},
    {ChildWorkflowExecutionCanceled, "ChildWorkflowExecutionCanceled", ""},
    {ChildWorkflowExecutionTerminated, "ChildWorkflowExecutionTerminated", ""},
    {SignalExternalWorkflowExecutionInitiated, "SignalExternalWorkflowExecutionInitiated", ""},
    {SignalExternalWorkflowExecutionFailed, "SignalExternalWorkflowExecutionFailed", ""},
    {ExternalWorkflowExecutionSignaled, "ExternalWorkflowExecutionSignaled", ""},
    {RequestCancelExternalWorkflowExecutionInitiated, "RequestCancelExternalWorkflowExecutionInitiated", ""},
    {RequestCancelExternalWorkflowExecutionFailed, "RequestCancelExternalWorkflowExecutionFailed", ""},
    {ExternalWorkflowExecutionCancelRequested, "ExternalWorkflowExecutionCancelRequested", ""},
    {LambdaFunctionScheduled, "LambdaFunctionScheduled", ""},
    {LambdaFunctionStarted, "LambdaFunctionStarted", ""},
    {LambdaFunctionCompleted, "LambdaFunctionCompleted", ""},
    {LambdaFunctionFailed, "LambdaFunctionFailed", ""},
    {LambdaFunctionTimedOut, "LambdaFunctionTimedOut", ""},
    {ScheduleLambdaFunctionFailed, "ScheduleLambdaFunctionFailed", ""},
    {StartLambdaFunctionFailed, "StartLambdaFunctionFailed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SWF::ExecutionStatus, ExecutionStatus,
    {Open, "OPEN", ""},
    {Closed, "CLOSED", ""},
  )

  # Used to filter the workflow executions in visibility APIs by various
  # time-based rules. Each parameter, if specified, defines a rule that must
  # be satisfied by each returned query result. The parameter values are in
  # the [Unix Time format](https://en.wikipedia.org/wiki/Unix_time). For
  # example: `"oldestDate": 1325376070.`
  class ExecutionTimeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the oldest start or close date and time to return.
    member oldest_date : ::Time, "oldestDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Specifies the latest start or close date and time to return.
    member latest_date : ::Time, "latestDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides the details of the `ExternalWorkflowExecutionCancelRequested`
  # event.
  class ExternalWorkflowExecutionCancelRequestedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The external workflow execution to which the cancellation request was
    # delivered.
    member workflow_execution : AWS::SWF::WorkflowExecution, "workflowExecution", required: true

    # **Required.**
    # The ID of the `RequestCancelExternalWorkflowExecutionInitiated` event
    # corresponding to the `RequestCancelExternalWorkflowExecution` decision
    # to cancel this external workflow execution. This information can be
    # useful for diagnosing problems by tracing back the chain of events
    # leading up to this event.
    member initiated_event_id : ::Int64, "initiatedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  # Provides the details of the `ExternalWorkflowExecutionSignaled` event.
  class ExternalWorkflowExecutionSignaledEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The external workflow execution that the signal was delivered to.
    member workflow_execution : AWS::SWF::WorkflowExecution, "workflowExecution", required: true

    # **Required.**
    # The ID of the `SignalExternalWorkflowExecutionInitiated` event
    # corresponding to the `SignalExternalWorkflowExecution` decision to
    # request this signal. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member initiated_event_id : ::Int64, "initiatedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  # Provides the details of the `FailWorkflowExecution` decision.
  #
  # **Access Control**
  #
  # You can use IAM policies to control this decision's access to Amazon SWF
  # resources as follows:
  #
  # - Use a `Resource` element with the domain name to limit the action to
  #   only specified domains.
  # - Use an `Action` element to allow or deny permission to call this
  #   action.
  # - You cannot use an IAM policy to constrain this action's parameters.
  #
  # If the caller doesn't have sufficient permissions to invoke the action,
  # or the parameter values fall outside the specified constraints, the
  # action fails. The associated event attribute's `cause` parameter is set
  # to `OPERATION_NOT_PERMITTED`. For details and example IAM policies, see
  # [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  class FailWorkflowExecutionDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A descriptive reason for the failure that may help in diagnostics.
    member reason : ::String, "reason"

    # Details of the failure.
    member details : ::String, "details"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::FailWorkflowExecutionFailedCause, FailWorkflowExecutionFailedCause,
    {UnhandledDecision, "UNHANDLED_DECISION", ""},
    {OperationNotPermitted, "OPERATION_NOT_PERMITTED", ""},
  )

  # Provides the details of the `FailWorkflowExecutionFailed` event.
  class FailWorkflowExecutionFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cause of the failure. This information is generated by the system
    # and can be useful for diagnostic purposes.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because it lacked sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::FailWorkflowExecutionFailedCause | ::String), "cause", converter: AWS::SWF::Converters::FailWorkflowExecutionFailedCause, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `FailWorkflowExecution` decision to
    # fail this execution. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  class GetWorkflowExecutionHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain containing the workflow execution.
    member domain : ::String, "domain", required: true

    # **Required.**
    # Specifies the workflow execution for which to return the history.
    member execution : AWS::SWF::WorkflowExecution, "execution", required: true

    # If `NextPageToken` is returned there are more results available. The
    # value of `NextPageToken` is a unique pagination token for each page.
    # Make the call again using the returned token to retrieve the next
    # page. Keep all other arguments unchanged. Each pagination token
    # expires after 24 hours. Using an expired pagination token will return
    # a `400` error: "`Specified token has exceeded its maximum lifetime`".
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    member next_page_token : ::String, "nextPageToken"

    # The maximum number of results that are returned per call. Use
    # `nextPageToken` to obtain further pages of results.
    member maximum_page_size : ::Int32, "maximumPageSize"

    # When set to `true`, returns the events in reverse order. By default
    # the results are returned in ascending order of the `eventTimeStamp` of
    # the events.
    member reverse_order : ::Bool, "reverseOrder"

    define_shape_methods
  end

  # Paginated representation of a workflow history for a workflow execution.
  # This is the up to date, complete and authoritative record of the events
  # related to all tasks and events in the life of the workflow execution.
  class History
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of history events.
    member events : ::Array(AWS::SWF::HistoryEvent), "events", required: true

    # If a `NextPageToken` was returned by a previous call, there are more
    # results available. To retrieve the next page of results, make the call
    # again using the returned token in `nextPageToken`. Keep all other
    # arguments unchanged.
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  # Event within a workflow execution. A history event can be one of these
  # types:
  #
  # - `ActivityTaskCancelRequested` – A `RequestCancelActivityTask`
  #   decision was received by the system.
  # - `ActivityTaskCanceled` – The activity task was successfully
  #   canceled.
  # - `ActivityTaskCompleted` – An activity worker successfully completed
  #   an activity task by calling RespondActivityTaskCompleted.
  # - `ActivityTaskFailed` – An activity worker failed an activity task by
  #   calling RespondActivityTaskFailed.
  # - `ActivityTaskScheduled` – An activity task was scheduled for
  #   execution.
  # - `ActivityTaskStarted` – The scheduled activity task was dispatched
  #   to a worker.
  # - `ActivityTaskTimedOut` – The activity task timed out.
  # - `CancelTimerFailed` – Failed to process CancelTimer decision. This
  #   happens when the decision isn't configured properly, for example no
  #   timer exists with the specified timer Id.
  # - `CancelWorkflowExecutionFailed` – A request to cancel a workflow
  #   execution failed.
  # - `ChildWorkflowExecutionCanceled` – A child workflow execution,
  #   started by this workflow execution, was canceled and closed.
  # - `ChildWorkflowExecutionCompleted` – A child workflow execution,
  #   started by this workflow execution, completed successfully and was
  #   closed.
  # - `ChildWorkflowExecutionFailed` – A child workflow execution, started
  #   by this workflow execution, failed to complete successfully and was
  #   closed.
  # - `ChildWorkflowExecutionStarted` – A child workflow execution was
  #   successfully started.
  # - `ChildWorkflowExecutionTerminated` – A child workflow execution,
  #   started by this workflow execution, was terminated.
  # - `ChildWorkflowExecutionTimedOut` – A child workflow execution,
  #   started by this workflow execution, timed out and was closed.
  # - `CompleteWorkflowExecutionFailed` – The workflow execution failed to
  #   complete.
  # - `ContinueAsNewWorkflowExecutionFailed` – The workflow execution
  #   failed to complete after being continued as a new workflow execution.
  # - `DecisionTaskCompleted` – The decider successfully completed a
  #   decision task by calling RespondDecisionTaskCompleted.
  # - `DecisionTaskScheduled` – A decision task was scheduled for the
  #   workflow execution.
  # - `DecisionTaskStarted` – The decision task was dispatched to a
  #   decider.
  # - `DecisionTaskTimedOut` – The decision task timed out.
  # - `ExternalWorkflowExecutionCancelRequested` – Request to cancel an
  #   external workflow execution was successfully delivered to the target
  #   execution.
  # - `ExternalWorkflowExecutionSignaled` – A signal, requested by this
  #   workflow execution, was successfully delivered to the target external
  #   workflow execution.
  # - `FailWorkflowExecutionFailed` – A request to mark a workflow
  #   execution as failed, itself failed.
  # - `MarkerRecorded` – A marker was recorded in the workflow history as
  #   the result of a `RecordMarker` decision.
  # - `RecordMarkerFailed` – A `RecordMarker` decision was returned as
  #   failed.
  # - `RequestCancelActivityTaskFailed` – Failed to process
  #   RequestCancelActivityTask decision. This happens when the decision
  #   isn't configured properly.
  # - `RequestCancelExternalWorkflowExecutionFailed` – Request to cancel
  #   an external workflow execution failed.
  # - `RequestCancelExternalWorkflowExecutionInitiated` – A request was
  #   made to request the cancellation of an external workflow execution.
  # - `ScheduleActivityTaskFailed` – Failed to process
  #   ScheduleActivityTask decision. This happens when the decision isn't
  #   configured properly, for example the activity type specified isn't
  #   registered.
  # - `SignalExternalWorkflowExecutionFailed` – The request to signal an
  #   external workflow execution failed.
  # - `SignalExternalWorkflowExecutionInitiated` – A request to signal an
  #   external workflow was made.
  # - `StartActivityTaskFailed` – A scheduled activity task failed to
  #   start.
  # - `StartChildWorkflowExecutionFailed` – Failed to process
  #   StartChildWorkflowExecution decision. This happens when the decision
  #   isn't configured properly, for example the workflow type specified
  #   isn't registered.
  # - `StartChildWorkflowExecutionInitiated` – A request was made to start
  #   a child workflow execution.
  # - `StartTimerFailed` – Failed to process StartTimer decision. This
  #   happens when the decision isn't configured properly, for example a
  #   timer already exists with the specified timer Id.
  # - `TimerCanceled` – A timer, previously started for this workflow
  #   execution, was successfully canceled.
  # - `TimerFired` – A timer, previously started for this workflow
  #   execution, fired.
  # - `TimerStarted` – A timer was started for the workflow execution due
  #   to a `StartTimer` decision.
  # - `WorkflowExecutionCancelRequested` – A request to cancel this
  #   workflow execution was made.
  # - `WorkflowExecutionCanceled` – The workflow execution was
  #   successfully canceled and closed.
  # - `WorkflowExecutionCompleted` – The workflow execution was closed due
  #   to successful completion.
  # - `WorkflowExecutionContinuedAsNew` – The workflow execution was
  #   closed and a new execution of the same type was created with the same
  #   workflowId.
  # - `WorkflowExecutionFailed` – The workflow execution closed due to a
  #   failure.
  # - `WorkflowExecutionSignaled` – An external signal was received for
  #   the workflow execution.
  # - `WorkflowExecutionStarted` – The workflow execution was started.
  # - `WorkflowExecutionTerminated` – The workflow execution was
  #   terminated.
  # - `WorkflowExecutionTimedOut` – The workflow execution was closed
  #   because a time out was exceeded.
  class HistoryEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time when the event occurred.
    member event_timestamp : ::Time, "eventTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of the history event.
    member event_type : (AWS::SWF::EventType | ::String), "eventType", converter: AWS::SWF::Converters::EventType, required: true

    # **Required.**
    # The system generated ID of the event. This ID uniquely identifies the
    # event with in the workflow execution history.
    member event_id : ::Int64, "eventId", default: 0_i64, required: true

    # If the event is of type `WorkflowExecutionStarted` then this member is
    # set and provides detailed information about the event. It isn't set
    # for other event types.
    member workflow_execution_started_event_attributes : AWS::SWF::WorkflowExecutionStartedEventAttributes, "workflowExecutionStartedEventAttributes"

    # If the event is of type `WorkflowExecutionCompleted` then this member
    # is set and provides detailed information about the event. It isn't set
    # for other event types.
    member workflow_execution_completed_event_attributes : AWS::SWF::WorkflowExecutionCompletedEventAttributes, "workflowExecutionCompletedEventAttributes"

    # If the event is of type `CompleteWorkflowExecutionFailed` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member complete_workflow_execution_failed_event_attributes : AWS::SWF::CompleteWorkflowExecutionFailedEventAttributes, "completeWorkflowExecutionFailedEventAttributes"

    # If the event is of type `WorkflowExecutionFailed` then this member is
    # set and provides detailed information about the event. It isn't set
    # for other event types.
    member workflow_execution_failed_event_attributes : AWS::SWF::WorkflowExecutionFailedEventAttributes, "workflowExecutionFailedEventAttributes"

    # If the event is of type `FailWorkflowExecutionFailed` then this member
    # is set and provides detailed information about the event. It isn't set
    # for other event types.
    member fail_workflow_execution_failed_event_attributes : AWS::SWF::FailWorkflowExecutionFailedEventAttributes, "failWorkflowExecutionFailedEventAttributes"

    # If the event is of type `WorkflowExecutionTimedOut` then this member
    # is set and provides detailed information about the event. It isn't set
    # for other event types.
    member workflow_execution_timed_out_event_attributes : AWS::SWF::WorkflowExecutionTimedOutEventAttributes, "workflowExecutionTimedOutEventAttributes"

    # If the event is of type `WorkflowExecutionCanceled` then this member
    # is set and provides detailed information about the event. It isn't set
    # for other event types.
    member workflow_execution_canceled_event_attributes : AWS::SWF::WorkflowExecutionCanceledEventAttributes, "workflowExecutionCanceledEventAttributes"

    # If the event is of type `CancelWorkflowExecutionFailed` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member cancel_workflow_execution_failed_event_attributes : AWS::SWF::CancelWorkflowExecutionFailedEventAttributes, "cancelWorkflowExecutionFailedEventAttributes"

    # If the event is of type `WorkflowExecutionContinuedAsNew` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member workflow_execution_continued_as_new_event_attributes : AWS::SWF::WorkflowExecutionContinuedAsNewEventAttributes, "workflowExecutionContinuedAsNewEventAttributes"

    # If the event is of type `ContinueAsNewWorkflowExecutionFailed` then
    # this member is set and provides detailed information about the event.
    # It isn't set for other event types.
    member continue_as_new_workflow_execution_failed_event_attributes : AWS::SWF::ContinueAsNewWorkflowExecutionFailedEventAttributes, "continueAsNewWorkflowExecutionFailedEventAttributes"

    # If the event is of type `WorkflowExecutionTerminated` then this member
    # is set and provides detailed information about the event. It isn't set
    # for other event types.
    member workflow_execution_terminated_event_attributes : AWS::SWF::WorkflowExecutionTerminatedEventAttributes, "workflowExecutionTerminatedEventAttributes"

    # If the event is of type `WorkflowExecutionCancelRequested` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member workflow_execution_cancel_requested_event_attributes : AWS::SWF::WorkflowExecutionCancelRequestedEventAttributes, "workflowExecutionCancelRequestedEventAttributes"

    # If the event is of type `DecisionTaskScheduled` then this member is
    # set and provides detailed information about the event. It isn't set
    # for other event types.
    member decision_task_scheduled_event_attributes : AWS::SWF::DecisionTaskScheduledEventAttributes, "decisionTaskScheduledEventAttributes"

    # If the event is of type `DecisionTaskStarted` then this member is set
    # and provides detailed information about the event. It isn't set for
    # other event types.
    member decision_task_started_event_attributes : AWS::SWF::DecisionTaskStartedEventAttributes, "decisionTaskStartedEventAttributes"

    # If the event is of type `DecisionTaskCompleted` then this member is
    # set and provides detailed information about the event. It isn't set
    # for other event types.
    member decision_task_completed_event_attributes : AWS::SWF::DecisionTaskCompletedEventAttributes, "decisionTaskCompletedEventAttributes"

    # If the event is of type `DecisionTaskTimedOut` then this member is set
    # and provides detailed information about the event. It isn't set for
    # other event types.
    member decision_task_timed_out_event_attributes : AWS::SWF::DecisionTaskTimedOutEventAttributes, "decisionTaskTimedOutEventAttributes"

    # If the event is of type `ActivityTaskScheduled` then this member is
    # set and provides detailed information about the event. It isn't set
    # for other event types.
    member activity_task_scheduled_event_attributes : AWS::SWF::ActivityTaskScheduledEventAttributes, "activityTaskScheduledEventAttributes"

    # If the event is of type `ActivityTaskStarted` then this member is set
    # and provides detailed information about the event. It isn't set for
    # other event types.
    member activity_task_started_event_attributes : AWS::SWF::ActivityTaskStartedEventAttributes, "activityTaskStartedEventAttributes"

    # If the event is of type `ActivityTaskCompleted` then this member is
    # set and provides detailed information about the event. It isn't set
    # for other event types.
    member activity_task_completed_event_attributes : AWS::SWF::ActivityTaskCompletedEventAttributes, "activityTaskCompletedEventAttributes"

    # If the event is of type `ActivityTaskFailed` then this member is set
    # and provides detailed information about the event. It isn't set for
    # other event types.
    member activity_task_failed_event_attributes : AWS::SWF::ActivityTaskFailedEventAttributes, "activityTaskFailedEventAttributes"

    # If the event is of type `ActivityTaskTimedOut` then this member is set
    # and provides detailed information about the event. It isn't set for
    # other event types.
    member activity_task_timed_out_event_attributes : AWS::SWF::ActivityTaskTimedOutEventAttributes, "activityTaskTimedOutEventAttributes"

    # If the event is of type `ActivityTaskCanceled` then this member is set
    # and provides detailed information about the event. It isn't set for
    # other event types.
    member activity_task_canceled_event_attributes : AWS::SWF::ActivityTaskCanceledEventAttributes, "activityTaskCanceledEventAttributes"

    # If the event is of type `ActivityTaskcancelRequested` then this member
    # is set and provides detailed information about the event. It isn't set
    # for other event types.
    member activity_task_cancel_requested_event_attributes : AWS::SWF::ActivityTaskCancelRequestedEventAttributes, "activityTaskCancelRequestedEventAttributes"

    # If the event is of type `WorkflowExecutionSignaled` then this member
    # is set and provides detailed information about the event. It isn't set
    # for other event types.
    member workflow_execution_signaled_event_attributes : AWS::SWF::WorkflowExecutionSignaledEventAttributes, "workflowExecutionSignaledEventAttributes"

    # If the event is of type `MarkerRecorded` then this member is set and
    # provides detailed information about the event. It isn't set for other
    # event types.
    member marker_recorded_event_attributes : AWS::SWF::MarkerRecordedEventAttributes, "markerRecordedEventAttributes"

    # If the event is of type `DecisionTaskFailed` then this member is set
    # and provides detailed information about the event. It isn't set for
    # other event types.
    member record_marker_failed_event_attributes : AWS::SWF::RecordMarkerFailedEventAttributes, "recordMarkerFailedEventAttributes"

    # If the event is of type `TimerStarted` then this member is set and
    # provides detailed information about the event. It isn't set for other
    # event types.
    member timer_started_event_attributes : AWS::SWF::TimerStartedEventAttributes, "timerStartedEventAttributes"

    # If the event is of type `TimerFired` then this member is set and
    # provides detailed information about the event. It isn't set for other
    # event types.
    member timer_fired_event_attributes : AWS::SWF::TimerFiredEventAttributes, "timerFiredEventAttributes"

    # If the event is of type `TimerCanceled` then this member is set and
    # provides detailed information about the event. It isn't set for other
    # event types.
    member timer_canceled_event_attributes : AWS::SWF::TimerCanceledEventAttributes, "timerCanceledEventAttributes"

    # If the event is of type `StartChildWorkflowExecutionInitiated` then
    # this member is set and provides detailed information about the event.
    # It isn't set for other event types.
    member start_child_workflow_execution_initiated_event_attributes : AWS::SWF::StartChildWorkflowExecutionInitiatedEventAttributes, "startChildWorkflowExecutionInitiatedEventAttributes"

    # If the event is of type `ChildWorkflowExecutionStarted` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member child_workflow_execution_started_event_attributes : AWS::SWF::ChildWorkflowExecutionStartedEventAttributes, "childWorkflowExecutionStartedEventAttributes"

    # If the event is of type `ChildWorkflowExecutionCompleted` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member child_workflow_execution_completed_event_attributes : AWS::SWF::ChildWorkflowExecutionCompletedEventAttributes, "childWorkflowExecutionCompletedEventAttributes"

    # If the event is of type `ChildWorkflowExecutionFailed` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member child_workflow_execution_failed_event_attributes : AWS::SWF::ChildWorkflowExecutionFailedEventAttributes, "childWorkflowExecutionFailedEventAttributes"

    # If the event is of type `ChildWorkflowExecutionTimedOut` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member child_workflow_execution_timed_out_event_attributes : AWS::SWF::ChildWorkflowExecutionTimedOutEventAttributes, "childWorkflowExecutionTimedOutEventAttributes"

    # If the event is of type `ChildWorkflowExecutionCanceled` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member child_workflow_execution_canceled_event_attributes : AWS::SWF::ChildWorkflowExecutionCanceledEventAttributes, "childWorkflowExecutionCanceledEventAttributes"

    # If the event is of type `ChildWorkflowExecutionTerminated` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member child_workflow_execution_terminated_event_attributes : AWS::SWF::ChildWorkflowExecutionTerminatedEventAttributes, "childWorkflowExecutionTerminatedEventAttributes"

    # If the event is of type `SignalExternalWorkflowExecutionInitiated`
    # then this member is set and provides detailed information about the
    # event. It isn't set for other event types.
    member signal_external_workflow_execution_initiated_event_attributes : AWS::SWF::SignalExternalWorkflowExecutionInitiatedEventAttributes, "signalExternalWorkflowExecutionInitiatedEventAttributes"

    # If the event is of type `ExternalWorkflowExecutionSignaled` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member external_workflow_execution_signaled_event_attributes : AWS::SWF::ExternalWorkflowExecutionSignaledEventAttributes, "externalWorkflowExecutionSignaledEventAttributes"

    # If the event is of type `SignalExternalWorkflowExecutionFailed` then
    # this member is set and provides detailed information about the event.
    # It isn't set for other event types.
    member signal_external_workflow_execution_failed_event_attributes : AWS::SWF::SignalExternalWorkflowExecutionFailedEventAttributes, "signalExternalWorkflowExecutionFailedEventAttributes"

    # If the event is of type `ExternalWorkflowExecutionCancelRequested`
    # then this member is set and provides detailed information about the
    # event. It isn't set for other event types.
    member external_workflow_execution_cancel_requested_event_attributes : AWS::SWF::ExternalWorkflowExecutionCancelRequestedEventAttributes, "externalWorkflowExecutionCancelRequestedEventAttributes"

    # If the event is of type
    # `RequestCancelExternalWorkflowExecutionInitiated` then this member is
    # set and provides detailed information about the event. It isn't set
    # for other event types.
    member request_cancel_external_workflow_execution_initiated_event_attributes : AWS::SWF::RequestCancelExternalWorkflowExecutionInitiatedEventAttributes, "requestCancelExternalWorkflowExecutionInitiatedEventAttributes"

    # If the event is of type `RequestCancelExternalWorkflowExecutionFailed`
    # then this member is set and provides detailed information about the
    # event. It isn't set for other event types.
    member request_cancel_external_workflow_execution_failed_event_attributes : AWS::SWF::RequestCancelExternalWorkflowExecutionFailedEventAttributes, "requestCancelExternalWorkflowExecutionFailedEventAttributes"

    # If the event is of type `ScheduleActivityTaskFailed` then this member
    # is set and provides detailed information about the event. It isn't set
    # for other event types.
    member schedule_activity_task_failed_event_attributes : AWS::SWF::ScheduleActivityTaskFailedEventAttributes, "scheduleActivityTaskFailedEventAttributes"

    # If the event is of type `RequestCancelActivityTaskFailed` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member request_cancel_activity_task_failed_event_attributes : AWS::SWF::RequestCancelActivityTaskFailedEventAttributes, "requestCancelActivityTaskFailedEventAttributes"

    # If the event is of type `StartTimerFailed` then this member is set and
    # provides detailed information about the event. It isn't set for other
    # event types.
    member start_timer_failed_event_attributes : AWS::SWF::StartTimerFailedEventAttributes, "startTimerFailedEventAttributes"

    # If the event is of type `CancelTimerFailed` then this member is set
    # and provides detailed information about the event. It isn't set for
    # other event types.
    member cancel_timer_failed_event_attributes : AWS::SWF::CancelTimerFailedEventAttributes, "cancelTimerFailedEventAttributes"

    # If the event is of type `StartChildWorkflowExecutionFailed` then this
    # member is set and provides detailed information about the event. It
    # isn't set for other event types.
    member start_child_workflow_execution_failed_event_attributes : AWS::SWF::StartChildWorkflowExecutionFailedEventAttributes, "startChildWorkflowExecutionFailedEventAttributes"

    # Provides the details of the `LambdaFunctionScheduled` event. It isn't
    # set for other event types.
    member lambda_function_scheduled_event_attributes : AWS::SWF::LambdaFunctionScheduledEventAttributes, "lambdaFunctionScheduledEventAttributes"

    # Provides the details of the `LambdaFunctionStarted` event. It isn't
    # set for other event types.
    member lambda_function_started_event_attributes : AWS::SWF::LambdaFunctionStartedEventAttributes, "lambdaFunctionStartedEventAttributes"

    # Provides the details of the `LambdaFunctionCompleted` event. It isn't
    # set for other event types.
    member lambda_function_completed_event_attributes : AWS::SWF::LambdaFunctionCompletedEventAttributes, "lambdaFunctionCompletedEventAttributes"

    # Provides the details of the `LambdaFunctionFailed` event. It isn't set
    # for other event types.
    member lambda_function_failed_event_attributes : AWS::SWF::LambdaFunctionFailedEventAttributes, "lambdaFunctionFailedEventAttributes"

    # Provides the details of the `LambdaFunctionTimedOut` event. It isn't
    # set for other event types.
    member lambda_function_timed_out_event_attributes : AWS::SWF::LambdaFunctionTimedOutEventAttributes, "lambdaFunctionTimedOutEventAttributes"

    # Provides the details of the `ScheduleLambdaFunctionFailed` event. It
    # isn't set for other event types.
    member schedule_lambda_function_failed_event_attributes : AWS::SWF::ScheduleLambdaFunctionFailedEventAttributes, "scheduleLambdaFunctionFailedEventAttributes"

    # Provides the details of the `StartLambdaFunctionFailed` event. It
    # isn't set for other event types.
    member start_lambda_function_failed_event_attributes : AWS::SWF::StartLambdaFunctionFailedEventAttributes, "startLambdaFunctionFailedEventAttributes"

    define_shape_methods
  end

  # Provides the details of the `LambdaFunctionCompleted` event. It isn't
  # set for other event types.
  class LambdaFunctionCompletedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `LambdaFunctionScheduled` event that was recorded when
    # this Lambda task was scheduled. To help diagnose issues, use this
    # information to trace back the chain of events leading up to this
    # event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `LambdaFunctionStarted` event recorded when this
    # activity task started. To help diagnose issues, use this information
    # to trace back the chain of events leading up to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # The results of the Lambda task.
    member result : ::String, "result"

    define_shape_methods
  end

  # Provides the details of the `LambdaFunctionFailed` event. It isn't set
  # for other event types.
  class LambdaFunctionFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `LambdaFunctionScheduled` event that was recorded when
    # this activity task was scheduled. To help diagnose issues, use this
    # information to trace back the chain of events leading up to this
    # event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `LambdaFunctionStarted` event recorded when this
    # activity task started. To help diagnose issues, use this information
    # to trace back the chain of events leading up to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # The reason provided for the failure.
    member reason : ::String, "reason"

    # The details of the failure.
    member details : ::String, "details"

    define_shape_methods
  end

  # Provides the details of the `LambdaFunctionScheduled` event. It isn't
  # set for other event types.
  class LambdaFunctionScheduledEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the Lambda task.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the Lambda function.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the `LambdaFunctionCompleted` event corresponding to the
    # decision that resulted in scheduling this activity task. To help
    # diagnose issues, use this information to trace back the chain of
    # events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # Data attached to the event that the decider can use in subsequent
    # workflow tasks. This data isn't sent to the Lambda task.
    member control : ::String, "control"

    # The input provided to the Lambda task.
    member input : ::String, "input"

    # The maximum amount of time a worker can take to process the Lambda
    # task.
    member start_to_close_timeout : ::String, "startToCloseTimeout"

    define_shape_methods
  end

  # Provides the details of the `LambdaFunctionStarted` event. It isn't set
  # for other event types.
  class LambdaFunctionStartedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `LambdaFunctionScheduled` event that was recorded when
    # this activity task was scheduled. To help diagnose issues, use this
    # information to trace back the chain of events leading up to this
    # event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64, required: true

    define_shape_methods
  end

  # Provides details of the `LambdaFunctionTimedOut` event.
  class LambdaFunctionTimedOutEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `LambdaFunctionScheduled` event that was recorded when
    # this activity task was scheduled. To help diagnose issues, use this
    # information to trace back the chain of events leading up to this
    # event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `ActivityTaskStarted` event that was recorded when this
    # activity task started. To help diagnose issues, use this information
    # to trace back the chain of events leading up to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # The type of the timeout that caused this event.
    member timeout_type : (AWS::SWF::LambdaFunctionTimeoutType | ::String), "timeoutType", converter: AWS::SWF::Converters::LambdaFunctionTimeoutType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::LambdaFunctionTimeoutType, LambdaFunctionTimeoutType,
    {StartToClose, "START_TO_CLOSE", ""},
  )

  struct LimitExceededFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description that may help with diagnosing the cause of the fault.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned by any operation if a system imposed limitation has been
  # reached. To address this fault you should either clean up unused
  # resources or increase the limit by contacting AWS.
  class LimitExceededFault < ServiceError
    json_error LimitExceededFaultPayload, message: message, message_key: "message"
  end

  class ListActivityTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain in which the activity types have been
    # registered.
    member domain : ::String, "domain", required: true

    # If specified, only lists the activity types that have this name.
    member name : ::String, "name"

    # **Required.**
    # Specifies the registration status of the activity types to list.
    member registration_status : (AWS::SWF::RegistrationStatus | ::String), "registrationStatus", converter: AWS::SWF::Converters::RegistrationStatus, required: true

    # If `NextPageToken` is returned there are more results available. The
    # value of `NextPageToken` is a unique pagination token for each page.
    # Make the call again using the returned token to retrieve the next
    # page. Keep all other arguments unchanged. Each pagination token
    # expires after 24 hours. Using an expired pagination token will return
    # a `400` error: "`Specified token has exceeded its maximum lifetime`".
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    member next_page_token : ::String, "nextPageToken"

    # The maximum number of results that are returned per call. Use
    # `nextPageToken` to obtain further pages of results.
    member maximum_page_size : ::Int32, "maximumPageSize"

    # When set to `true`, returns the results in reverse order. By default,
    # the results are returned in ascending alphabetical order by `name` of
    # the activity types.
    member reverse_order : ::Bool, "reverseOrder"

    define_shape_methods
  end

  class ListClosedWorkflowExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain that contains the workflow executions to list.
    member domain : ::String, "domain", required: true

    # If specified, the workflow executions are included in the returned
    # results based on whether their start times are within the range
    # specified by this filter. Also, if this parameter is specified, the
    # returned results are ordered by their start times.
    #
    # **Note:**
    #
    # `startTimeFilter` and `closeTimeFilter` are mutually exclusive. You
    # must specify one of these in a request but not both.
    member start_time_filter : AWS::SWF::ExecutionTimeFilter, "startTimeFilter"

    # If specified, the workflow executions are included in the returned
    # results based on whether their close times are within the range
    # specified by this filter. Also, if this parameter is specified, the
    # returned results are ordered by their close times.
    #
    # **Note:**
    #
    # `startTimeFilter` and `closeTimeFilter` are mutually exclusive. You
    # must specify one of these in a request but not both.
    member close_time_filter : AWS::SWF::ExecutionTimeFilter, "closeTimeFilter"

    # If specified, only workflow executions matching the workflow ID
    # specified in the filter are returned.
    #
    # **Note:**
    #
    # `closeStatusFilter`, `executionFilter`, `typeFilter` and `tagFilter`
    # are mutually exclusive. You can specify at most one of these in a
    # request.
    member execution_filter : AWS::SWF::WorkflowExecutionFilter, "executionFilter"

    # If specified, only workflow executions that match this *close status*
    # are listed. For example, if TERMINATED is specified, then only
    # TERMINATED workflow executions are listed.
    #
    # **Note:**
    #
    # `closeStatusFilter`, `executionFilter`, `typeFilter` and `tagFilter`
    # are mutually exclusive. You can specify at most one of these in a
    # request.
    member close_status_filter : AWS::SWF::CloseStatusFilter, "closeStatusFilter"

    # If specified, only executions of the type specified in the filter are
    # returned.
    #
    # **Note:**
    #
    # `closeStatusFilter`, `executionFilter`, `typeFilter` and `tagFilter`
    # are mutually exclusive. You can specify at most one of these in a
    # request.
    member type_filter : AWS::SWF::WorkflowTypeFilter, "typeFilter"

    # If specified, only executions that have the matching tag are listed.
    #
    # **Note:**
    #
    # `closeStatusFilter`, `executionFilter`, `typeFilter` and `tagFilter`
    # are mutually exclusive. You can specify at most one of these in a
    # request.
    member tag_filter : AWS::SWF::TagFilter, "tagFilter"

    # If `NextPageToken` is returned there are more results available. The
    # value of `NextPageToken` is a unique pagination token for each page.
    # Make the call again using the returned token to retrieve the next
    # page. Keep all other arguments unchanged. Each pagination token
    # expires after 24 hours. Using an expired pagination token will return
    # a `400` error: "`Specified token has exceeded its maximum lifetime`".
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    member next_page_token : ::String, "nextPageToken"

    # The maximum number of results that are returned per call. Use
    # `nextPageToken` to obtain further pages of results.
    member maximum_page_size : ::Int32, "maximumPageSize"

    # When set to `true`, returns the results in reverse order. By default
    # the results are returned in descending order of the start or the close
    # time of the executions.
    member reverse_order : ::Bool, "reverseOrder"

    define_shape_methods
  end

  class ListDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If `NextPageToken` is returned there are more results available. The
    # value of `NextPageToken` is a unique pagination token for each page.
    # Make the call again using the returned token to retrieve the next
    # page. Keep all other arguments unchanged. Each pagination token
    # expires after 24 hours. Using an expired pagination token will return
    # a `400` error: "`Specified token has exceeded its maximum lifetime`".
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    member next_page_token : ::String, "nextPageToken"

    # **Required.**
    # Specifies the registration status of the domains to list.
    member registration_status : (AWS::SWF::RegistrationStatus | ::String), "registrationStatus", converter: AWS::SWF::Converters::RegistrationStatus, required: true

    # The maximum number of results that are returned per call. Use
    # `nextPageToken` to obtain further pages of results.
    member maximum_page_size : ::Int32, "maximumPageSize"

    # When set to `true`, returns the results in reverse order. By default,
    # the results are returned in ascending alphabetical order by `name` of
    # the domains.
    member reverse_order : ::Bool, "reverseOrder"

    define_shape_methods
  end

  class ListOpenWorkflowExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain that contains the workflow executions to list.
    member domain : ::String, "domain", required: true

    # **Required.**
    # Workflow executions are included in the returned results based on
    # whether their start times are within the range specified by this
    # filter.
    member start_time_filter : AWS::SWF::ExecutionTimeFilter, "startTimeFilter", required: true

    # If specified, only executions of the type specified in the filter are
    # returned.
    #
    # **Note:**
    #
    # `executionFilter`, `typeFilter` and `tagFilter` are mutually
    # exclusive. You can specify at most one of these in a request.
    member type_filter : AWS::SWF::WorkflowTypeFilter, "typeFilter"

    # If specified, only executions that have the matching tag are listed.
    #
    # **Note:**
    #
    # `executionFilter`, `typeFilter` and `tagFilter` are mutually
    # exclusive. You can specify at most one of these in a request.
    member tag_filter : AWS::SWF::TagFilter, "tagFilter"

    # If `NextPageToken` is returned there are more results available. The
    # value of `NextPageToken` is a unique pagination token for each page.
    # Make the call again using the returned token to retrieve the next
    # page. Keep all other arguments unchanged. Each pagination token
    # expires after 24 hours. Using an expired pagination token will return
    # a `400` error: "`Specified token has exceeded its maximum lifetime`".
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    member next_page_token : ::String, "nextPageToken"

    # The maximum number of results that are returned per call. Use
    # `nextPageToken` to obtain further pages of results.
    member maximum_page_size : ::Int32, "maximumPageSize"

    # When set to `true`, returns the results in reverse order. By default
    # the results are returned in descending order of the start time of the
    # executions.
    member reverse_order : ::Bool, "reverseOrder"

    # If specified, only workflow executions matching the workflow ID
    # specified in the filter are returned.
    #
    # **Note:**
    #
    # `executionFilter`, `typeFilter` and `tagFilter` are mutually
    # exclusive. You can specify at most one of these in a request.
    member execution_filter : AWS::SWF::WorkflowExecutionFilter, "executionFilter"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the Amazon SWF domain.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of tags associated with the domain.
    member tags : ::Array(AWS::SWF::ResourceTag), "tags"

    define_shape_methods
  end

  class ListWorkflowTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain in which the workflow types have been
    # registered.
    member domain : ::String, "domain", required: true

    # If specified, lists the workflow type with this name.
    member name : ::String, "name"

    # **Required.**
    # Specifies the registration status of the workflow types to list.
    member registration_status : (AWS::SWF::RegistrationStatus | ::String), "registrationStatus", converter: AWS::SWF::Converters::RegistrationStatus, required: true

    # If `NextPageToken` is returned there are more results available. The
    # value of `NextPageToken` is a unique pagination token for each page.
    # Make the call again using the returned token to retrieve the next
    # page. Keep all other arguments unchanged. Each pagination token
    # expires after 24 hours. Using an expired pagination token will return
    # a `400` error: "`Specified token has exceeded its maximum lifetime`".
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    member next_page_token : ::String, "nextPageToken"

    # The maximum number of results that are returned per call. Use
    # `nextPageToken` to obtain further pages of results.
    member maximum_page_size : ::Int32, "maximumPageSize"

    # When set to `true`, returns the results in reverse order. By default
    # the results are returned in ascending alphabetical order of the `name`
    # of the workflow types.
    member reverse_order : ::Bool, "reverseOrder"

    define_shape_methods
  end

  # Provides the details of the `MarkerRecorded` event.
  class MarkerRecordedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the marker.
    member marker_name : ::String, "markerName", required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `RecordMarker` decision that
    # requested this marker. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # The details of the marker.
    member details : ::String, "details"

    define_shape_methods
  end

  struct OperationNotPermittedFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description that may help with diagnosing the cause of the fault.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned when the caller doesn't have sufficient permissions to invoke
  # the action.
  class OperationNotPermittedFault < ServiceError
    json_error OperationNotPermittedFaultPayload, message: message, message_key: "message"
  end

  # Contains the count of tasks in a task list.
  class PendingTaskCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of tasks in the task list.
    member count : ::Int32, "count", default: 0, required: true

    # If set to true, indicates that the actual count was more than the
    # maximum supported by this API and the count returned is the truncated
    # value.
    member truncated : ::Bool, "truncated", default: false

    define_shape_methods
  end

  class PollForActivityTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain that contains the task lists being polled.
    member domain : ::String, "domain", required: true

    # **Required.**
    # Specifies the task list to poll for activity tasks.
    #
    # The specified string must not start or end with whitespace. It must
    # not contain a `:` (colon), `/` (slash), `|` (vertical bar), or any
    # control characters (`\u0000-\u001f` | `\u007f-\u009f`). Also, it must
    # *not* be the literal string `arn`.
    member task_list : AWS::SWF::TaskList, "taskList", required: true

    # Identity of the worker making the request, recorded in the
    # `ActivityTaskStarted` event in the workflow history. This enables
    # diagnostic tracing when problems arise. The form of this identity is
    # user defined.
    member identity : ::String, "identity"

    define_shape_methods
  end

  class PollForDecisionTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain containing the task lists to poll.
    member domain : ::String, "domain", required: true

    # **Required.**
    # Specifies the task list to poll for decision tasks.
    #
    # The specified string must not contain a `:` (colon), `/` (slash), `|`
    # (vertical bar), or any control characters (`\u0000-\u001f` |
    # `\u007f-\u009f`). Also, it must *not* be the literal string `arn`.
    member task_list : AWS::SWF::TaskList, "taskList", required: true

    # Identity of the decider making the request, which is recorded in the
    # DecisionTaskStarted event in the workflow history. This enables
    # diagnostic tracing when problems arise. The form of this identity is
    # user defined.
    member identity : ::String, "identity"

    # If `NextPageToken` is returned there are more results available. The
    # value of `NextPageToken` is a unique pagination token for each page.
    # Make the call again using the returned token to retrieve the next
    # page. Keep all other arguments unchanged. Each pagination token
    # expires after 24 hours. Using an expired pagination token will return
    # a `400` error: "`Specified token has exceeded its maximum lifetime`".
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    #
    # **Note:**
    #
    # The `nextPageToken` returned by this action cannot be used with
    # GetWorkflowExecutionHistory to get the next page. You must call
    # PollForDecisionTask again (with the `nextPageToken`) to retrieve the
    # next page of history records. Calling PollForDecisionTask with a
    # `nextPageToken` doesn't return a new decision task.
    member next_page_token : ::String, "nextPageToken"

    # The maximum number of results that are returned per call. Use
    # `nextPageToken` to obtain further pages of results.
    #
    # This is an upper limit only; the actual number of results returned per
    # call may be fewer than the specified maximum.
    member maximum_page_size : ::Int32, "maximumPageSize"

    # When set to `true`, returns the events in reverse order. By default
    # the results are returned in ascending order of the `eventTimestamp` of
    # the events.
    member reverse_order : ::Bool, "reverseOrder"

    # When set to `true`, returns the events with `eventTimestamp` greater
    # than or equal to `eventTimestamp` of the most recent
    # `DecisionTaskStarted` event. By default, this parameter is set to
    # `false`.
    member start_at_previous_started_event : ::Bool, "startAtPreviousStartedEvent"

    define_shape_methods
  end

  class RecordActivityTaskHeartbeatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `taskToken` of the ActivityTask.
    #
    # **Important:**
    #
    # `taskToken` is generated by the service and should be treated as an
    # opaque value. If the task is passed to another process, its
    # `taskToken` must also be passed. This enables it to provide its
    # progress and respond with results.
    member task_token : ::String, "taskToken", required: true

    # If specified, contains details about the progress of the task.
    member details : ::String, "details"

    define_shape_methods
  end

  # Provides the details of the `RecordMarker` decision.
  #
  # **Access Control**
  #
  # You can use IAM policies to control this decision's access to Amazon SWF
  # resources as follows:
  #
  # - Use a `Resource` element with the domain name to limit the action to
  #   only specified domains.
  # - Use an `Action` element to allow or deny permission to call this
  #   action.
  # - You cannot use an IAM policy to constrain this action's parameters.
  #
  # If the caller doesn't have sufficient permissions to invoke the action,
  # or the parameter values fall outside the specified constraints, the
  # action fails. The associated event attribute's `cause` parameter is set
  # to `OPERATION_NOT_PERMITTED`. For details and example IAM policies, see
  # [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  class RecordMarkerDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the marker.
    member marker_name : ::String, "markerName", required: true

    # The details of the marker.
    member details : ::String, "details"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::RecordMarkerFailedCause, RecordMarkerFailedCause,
    {OperationNotPermitted, "OPERATION_NOT_PERMITTED", ""},
  )

  # Provides the details of the `RecordMarkerFailed` event.
  class RecordMarkerFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The marker's name.
    member marker_name : ::String, "markerName", required: true

    # **Required.**
    # The cause of the failure. This information is generated by the system
    # and can be useful for diagnostic purposes.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because it lacked sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::RecordMarkerFailedCause | ::String), "cause", converter: AWS::SWF::Converters::RecordMarkerFailedCause, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `RecordMarkerFailed` decision for
    # this cancellation request. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  class RegisterActivityTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain in which this activity is to be registered.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The name of the activity type within the domain.
    #
    # The specified string must not contain a `:` (colon), `/` (slash), `|`
    # (vertical bar), or any control characters (`\u0000-\u001f` |
    # `\u007f-\u009f`). Also, it must *not* be the literal string `arn`.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of the activity type.
    #
    # **Note:**
    #
    # The activity type consists of the name and version, the combination of
    # which must be unique within the domain.
    #
    # The specified string must not contain a `:` (colon), `/` (slash), `|`
    # (vertical bar), or any control characters (`\u0000-\u001f` |
    # `\u007f-\u009f`). Also, it must *not* be the literal string `arn`.
    member version : ::String, "version", required: true

    # A textual description of the activity type.
    member description : ::String, "description"

    # If set, specifies the default maximum duration that a worker can take
    # to process tasks of this activity type. This default can be overridden
    # when scheduling an activity task using the `ScheduleActivityTask`
    # Decision.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member default_task_start_to_close_timeout : ::String, "defaultTaskStartToCloseTimeout"

    # If set, specifies the default maximum time before which a worker
    # processing a task of this type must report progress by calling
    # RecordActivityTaskHeartbeat. If the timeout is exceeded, the activity
    # task is automatically timed out. This default can be overridden when
    # scheduling an activity task using the `ScheduleActivityTask` Decision.
    # If the activity worker subsequently attempts to record a heartbeat or
    # returns a result, the activity worker receives an `UnknownResource`
    # fault. In this case, Amazon SWF no longer considers the activity task
    # to be valid; the activity worker should clean up the activity task.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member default_task_heartbeat_timeout : ::String, "defaultTaskHeartbeatTimeout"

    # If set, specifies the default task list to use for scheduling tasks of
    # this activity type. This default task list is used if a task list
    # isn't provided when a task is scheduled through the
    # `ScheduleActivityTask` Decision.
    member default_task_list : AWS::SWF::TaskList, "defaultTaskList"

    # The default task priority to assign to the activity type. If not
    # assigned, then `0` is used. Valid values are integers that range from
    # Java's `Integer.MIN_VALUE` (-2147483648) to `Integer.MAX_VALUE`
    # (2147483647). Higher numbers indicate higher priority.
    #
    # For more information about setting task priority, see [Setting Task
    # Priority](https://docs.aws.amazon.com/amazonswf/latest/developerguide/programming-priority.html)
    # in the *in the Amazon SWF Developer Guide*..
    member default_task_priority : ::String, "defaultTaskPriority"

    # If set, specifies the default maximum duration that a task of this
    # activity type can wait before being assigned to a worker. This default
    # can be overridden when scheduling an activity task using the
    # `ScheduleActivityTask` Decision.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member default_task_schedule_to_start_timeout : ::String, "defaultTaskScheduleToStartTimeout"

    # If set, specifies the default maximum duration for a task of this
    # activity type. This default can be overridden when scheduling an
    # activity task using the `ScheduleActivityTask` Decision.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member default_task_schedule_to_close_timeout : ::String, "defaultTaskScheduleToCloseTimeout"

    define_shape_methods
  end

  class RegisterDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the domain to register. The name must be unique in the region
    # that the domain is registered in.
    #
    # The specified string must not start or end with whitespace. It must
    # not contain a `:` (colon), `/` (slash), `|` (vertical bar), or any
    # control characters (`\u0000-\u001f` | `\u007f-\u009f`). Also, it must
    # *not* be the literal string `arn`.
    member name : ::String, "name", required: true

    # A text description of the domain.
    member description : ::String, "description"

    # **Required.**
    # The duration (in days) that records and histories of workflow
    # executions on the domain should be kept by the service. After the
    # retention period, the workflow execution isn't available in the
    # results of visibility calls.
    #
    # If you pass the value `NONE` or `0` (zero), then the workflow
    # execution history isn't retained. As soon as the workflow execution
    # completes, the execution record and its history are deleted.
    #
    # The maximum workflow execution retention period is 90 days. For more
    # information about Amazon SWF service limits, see: [Amazon SWF Service
    # Limits](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dg-limits.html)
    # in the *Amazon SWF Developer Guide*.
    member workflow_execution_retention_period_in_days : ::String, "workflowExecutionRetentionPeriodInDays", required: true

    # Tags to be added when registering a domain.
    #
    # Tags may only contain unicode letters, digits, whitespace, or these
    # symbols: `_ . : / = + - @`.
    member tags : ::Array(AWS::SWF::ResourceTag), "tags"

    define_shape_methods
  end

  class RegisterWorkflowTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain in which to register the workflow type.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The name of the workflow type.
    #
    # The specified string must not contain a `:` (colon), `/` (slash), `|`
    # (vertical bar), or any control characters (`\u0000-\u001f` |
    # `\u007f-\u009f`). Also, it must *not* be the literal string `arn`.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of the workflow type.
    #
    # **Note:**
    #
    # The workflow type consists of the name and version, the combination of
    # which must be unique within the domain. To get a list of all currently
    # registered workflow types, use the ListWorkflowTypes action.
    #
    # The specified string must not contain a `:` (colon), `/` (slash), `|`
    # (vertical bar), or any control characters (`\u0000-\u001f` |
    # `\u007f-\u009f`). Also, it must *not* be the literal string `arn`.
    member version : ::String, "version", required: true

    # Textual description of the workflow type.
    member description : ::String, "description"

    # If set, specifies the default maximum duration of decision tasks for
    # this workflow type. This default can be overridden when starting a
    # workflow execution using the StartWorkflowExecution action or the
    # `StartChildWorkflowExecution` Decision.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member default_task_start_to_close_timeout : ::String, "defaultTaskStartToCloseTimeout"

    # If set, specifies the default maximum duration for executions of this
    # workflow type. You can override this default when starting an
    # execution through the StartWorkflowExecution Action or
    # `StartChildWorkflowExecution` Decision.
    #
    # The duration is specified in seconds; an integer greater than or equal
    # to 0. Unlike some of the other timeout parameters in Amazon SWF, you
    # cannot specify a value of "NONE" for
    # `defaultExecutionStartToCloseTimeout`; there is a one-year max limit
    # on the time that a workflow execution can run. Exceeding this limit
    # always causes the workflow execution to time out.
    member default_execution_start_to_close_timeout : ::String, "defaultExecutionStartToCloseTimeout"

    # If set, specifies the default task list to use for scheduling decision
    # tasks for executions of this workflow type. This default is used only
    # if a task list isn't provided when starting the execution through the
    # StartWorkflowExecution Action or `StartChildWorkflowExecution`
    # Decision.
    member default_task_list : AWS::SWF::TaskList, "defaultTaskList"

    # The default task priority to assign to the workflow type. If not
    # assigned, then `0` is used. Valid values are integers that range from
    # Java's `Integer.MIN_VALUE` (-2147483648) to `Integer.MAX_VALUE`
    # (2147483647). Higher numbers indicate higher priority.
    #
    # For more information about setting task priority, see [Setting Task
    # Priority](https://docs.aws.amazon.com/amazonswf/latest/developerguide/programming-priority.html)
    # in the *Amazon SWF Developer Guide*.
    member default_task_priority : ::String, "defaultTaskPriority"

    # If set, specifies the default policy to use for the child workflow
    # executions when a workflow execution of this type is terminated, by
    # calling the TerminateWorkflowExecution action explicitly or due to an
    # expired timeout. This default can be overridden when starting a
    # workflow execution using the StartWorkflowExecution action or the
    # `StartChildWorkflowExecution` Decision.
    #
    # The supported child policies are:
    #
    # - `TERMINATE` – The child executions are terminated.
    # - `REQUEST_CANCEL` – A request to cancel is attempted for each child
    #   execution by recording a `WorkflowExecutionCancelRequested` event in
    #   its history. It is up to the decider to take appropriate actions
    #   when it receives an execution history with this event.
    # - `ABANDON` – No action is taken. The child executions continue to
    #   run.
    member default_child_policy : (AWS::SWF::ChildPolicy | ::String), "defaultChildPolicy", converter: AWS::SWF::Converters::ChildPolicy

    # The default IAM role attached to this workflow type.
    #
    # **Note:**
    #
    # Executions of this workflow type need IAM roles to invoke Lambda
    # functions. If you don't specify an IAM role when you start this
    # workflow type, the default Lambda role is attached to the execution.
    # For more information, see
    # [https://docs.aws.amazon.com/amazonswf/latest/developerguide/lambda-task.html](https://docs.aws.amazon.com/amazonswf/latest/developerguide/lambda-task.html)
    # in the *Amazon SWF Developer Guide*.
    member default_lambda_role : ::String, "defaultLambdaRole"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::RegistrationStatus, RegistrationStatus,
    {Registered, "REGISTERED", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  # Provides the details of the `RequestCancelActivityTask` decision.
  #
  # **Access Control**
  #
  # You can use IAM policies to control this decision's access to Amazon SWF
  # resources as follows:
  #
  # - Use a `Resource` element with the domain name to limit the action to
  #   only specified domains.
  # - Use an `Action` element to allow or deny permission to call this
  #   action.
  # - You cannot use an IAM policy to constrain this action's parameters.
  #
  # If the caller doesn't have sufficient permissions to invoke the action,
  # or the parameter values fall outside the specified constraints, the
  # action fails. The associated event attribute's `cause` parameter is set
  # to `OPERATION_NOT_PERMITTED`. For details and example IAM policies, see
  # [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  class RequestCancelActivityTaskDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `activityId` of the activity task to be canceled.
    member activity_id : ::String, "activityId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::RequestCancelActivityTaskFailedCause, RequestCancelActivityTaskFailedCause,
    {ActivityIdUnknown, "ACTIVITY_ID_UNKNOWN", ""},
    {OperationNotPermitted, "OPERATION_NOT_PERMITTED", ""},
  )

  # Provides the details of the `RequestCancelActivityTaskFailed` event.
  class RequestCancelActivityTaskFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The activityId provided in the `RequestCancelActivityTask` decision
    # that failed.
    member activity_id : ::String, "activityId", required: true

    # **Required.**
    # The cause of the failure. This information is generated by the system
    # and can be useful for diagnostic purposes.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because it lacked sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::RequestCancelActivityTaskFailedCause | ::String), "cause", converter: AWS::SWF::Converters::RequestCancelActivityTaskFailedCause, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `RequestCancelActivityTask`
    # decision for this cancellation request. This information can be useful
    # for diagnosing problems by tracing back the chain of events leading up
    # to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  # Provides the details of the `RequestCancelExternalWorkflowExecution`
  # decision.
  #
  # **Access Control**
  #
  # You can use IAM policies to control this decision's access to Amazon SWF
  # resources as follows:
  #
  # - Use a `Resource` element with the domain name to limit the action to
  #   only specified domains.
  # - Use an `Action` element to allow or deny permission to call this
  #   action.
  # - You cannot use an IAM policy to constrain this action's parameters.
  #
  # If the caller doesn't have sufficient permissions to invoke the action,
  # or the parameter values fall outside the specified constraints, the
  # action fails. The associated event attribute's `cause` parameter is set
  # to `OPERATION_NOT_PERMITTED`. For details and example IAM policies, see
  # [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  class RequestCancelExternalWorkflowExecutionDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `workflowId` of the external workflow execution to cancel.
    member workflow_id : ::String, "workflowId", required: true

    # The `runId` of the external workflow execution to cancel.
    member run_id : ::String, "runId"

    # The data attached to the event that can be used by the decider in
    # subsequent workflow tasks.
    member control : ::String, "control"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::RequestCancelExternalWorkflowExecutionFailedCause, RequestCancelExternalWorkflowExecutionFailedCause,
    {UnknownExternalWorkflowExecution, "UNKNOWN_EXTERNAL_WORKFLOW_EXECUTION", ""},
    {RequestCancelExternalWorkflowExecutionRateExceeded, "REQUEST_CANCEL_EXTERNAL_WORKFLOW_EXECUTION_RATE_EXCEEDED", ""},
    {OperationNotPermitted, "OPERATION_NOT_PERMITTED", ""},
  )

  # Provides the details of the
  # `RequestCancelExternalWorkflowExecutionFailed` event.
  class RequestCancelExternalWorkflowExecutionFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `workflowId` of the external workflow to which the cancel request
    # was to be delivered.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # The cause of the failure. This information is generated by the system
    # and can be useful for diagnostic purposes.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because it lacked sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::RequestCancelExternalWorkflowExecutionFailedCause | ::String), "cause", converter: AWS::SWF::Converters::RequestCancelExternalWorkflowExecutionFailedCause, required: true

    # **Required.**
    # The ID of the `RequestCancelExternalWorkflowExecutionInitiated` event
    # corresponding to the `RequestCancelExternalWorkflowExecution` decision
    # to cancel this external workflow execution. This information can be
    # useful for diagnosing problems by tracing back the chain of events
    # leading up to this event.
    member initiated_event_id : ::Int64, "initiatedEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the
    # `RequestCancelExternalWorkflowExecution` decision for this
    # cancellation request. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # The `runId` of the external workflow execution.
    member run_id : ::String, "runId"

    # The data attached to the event that the decider can use in subsequent
    # workflow tasks. This data isn't sent to the workflow execution.
    member control : ::String, "control"

    define_shape_methods
  end

  # Provides the details of the
  # `RequestCancelExternalWorkflowExecutionInitiated` event.
  class RequestCancelExternalWorkflowExecutionInitiatedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `workflowId` of the external workflow execution to be canceled.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the
    # `RequestCancelExternalWorkflowExecution` decision for this
    # cancellation request. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # The `runId` of the external workflow execution to be canceled.
    member run_id : ::String, "runId"

    # Data attached to the event that can be used by the decider in
    # subsequent workflow tasks.
    member control : ::String, "control"

    define_shape_methods
  end

  class RequestCancelWorkflowExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain containing the workflow execution to cancel.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The workflowId of the workflow execution to cancel.
    member workflow_id : ::String, "workflowId", required: true

    # The runId of the workflow execution to cancel.
    member run_id : ::String, "runId"

    define_shape_methods
  end

  # Tags are key-value pairs that can be associated with Amazon SWF state
  # machines and activities.
  #
  # Tags may only contain unicode letters, digits, whitespace, or these
  # symbols: `_ . : / = + - @`.
  class ResourceTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of a tag.
    member key : ::String, "key", required: true

    # The value of a tag.
    member value : ::String, "value"

    define_shape_methods
  end

  class RespondActivityTaskCanceledRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `taskToken` of the ActivityTask.
    #
    # **Important:**
    #
    # `taskToken` is generated by the service and should be treated as an
    # opaque value. If the task is passed to another process, its
    # `taskToken` must also be passed. This enables it to provide its
    # progress and respond with results.
    member task_token : ::String, "taskToken", required: true

    # Information about the cancellation.
    member details : ::String, "details"

    define_shape_methods
  end

  class RespondActivityTaskCompletedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `taskToken` of the ActivityTask.
    #
    # **Important:**
    #
    # `taskToken` is generated by the service and should be treated as an
    # opaque value. If the task is passed to another process, its
    # `taskToken` must also be passed. This enables it to provide its
    # progress and respond with results.
    member task_token : ::String, "taskToken", required: true

    # The result of the activity task. It is a free form string that is
    # implementation specific.
    member result : ::String, "result"

    define_shape_methods
  end

  class RespondActivityTaskFailedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `taskToken` of the ActivityTask.
    #
    # **Important:**
    #
    # `taskToken` is generated by the service and should be treated as an
    # opaque value. If the task is passed to another process, its
    # `taskToken` must also be passed. This enables it to provide its
    # progress and respond with results.
    member task_token : ::String, "taskToken", required: true

    # Description of the error that may assist in diagnostics.
    member reason : ::String, "reason"

    # Detailed information about the failure.
    member details : ::String, "details"

    define_shape_methods
  end

  # Input data for a TaskCompleted response to a decision task.
  class RespondDecisionTaskCompletedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `taskToken` from the DecisionTask.
    #
    # **Important:**
    #
    # `taskToken` is generated by the service and should be treated as an
    # opaque value. If the task is passed to another process, its
    # `taskToken` must also be passed. This enables it to provide its
    # progress and respond with results.
    member task_token : ::String, "taskToken", required: true

    # The list of decisions (possibly empty) made by the decider while
    # processing this decision task. See the docs for the Decision structure
    # for details.
    member decisions : ::Array(AWS::SWF::Decision), "decisions"

    # User defined context to add to workflow execution.
    member execution_context : ::String, "executionContext"

    # The task list to use for the future decision tasks of this workflow
    # execution. This list overrides the original task list you specified
    # while starting the workflow execution.
    member task_list : AWS::SWF::TaskList, "taskList"

    # Specifies a timeout (in seconds) for the task list override. When this
    # parameter is missing, the task list override is permanent. This
    # parameter makes it possible to temporarily override the task list. If
    # a decision task scheduled on the override task list is not started
    # within the timeout, the decision task will time out. Amazon SWF will
    # revert the override and schedule a new decision task to the original
    # task list.
    #
    # If a decision task scheduled on the override task list is started
    # within the timeout, but not completed within the start-to-close
    # timeout, Amazon SWF will also revert the override and schedule a new
    # decision task to the original task list.
    member task_list_schedule_to_start_timeout : ::String, "taskListScheduleToStartTimeout"

    define_shape_methods
  end

  # Specifies the `runId` of a workflow execution.
  class Run
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `runId` of a workflow execution. This ID is generated by the
    # service and can be used to uniquely identify the workflow execution
    # within a domain.
    member run_id : ::String, "runId"

    define_shape_methods
  end

  # Provides the details of the `ScheduleActivityTask` decision.
  #
  # **Access Control**
  #
  # You can use IAM policies to control this decision's access to Amazon SWF
  # resources as follows:
  #
  # - Use a `Resource` element with the domain name to limit the action to
  #   only specified domains.
  # - Use an `Action` element to allow or deny permission to call this
  #   action.
  # - Constrain the following parameters by using a `Condition` element with
  #   the appropriate keys. `activityType.name` – String constraint. The
  #   key is `swf:activityType.name`.
  # - `activityType.version` – String constraint. The key is
  #   `swf:activityType.version`.
  # - `taskList` – String constraint. The key is `swf:taskList.name`.
  #
  # If the caller doesn't have sufficient permissions to invoke the action,
  # or the parameter values fall outside the specified constraints, the
  # action fails. The associated event attribute's `cause` parameter is set
  # to `OPERATION_NOT_PERMITTED`. For details and example IAM policies, see
  # [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  class ScheduleActivityTaskDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the activity task to schedule.
    member activity_type : AWS::SWF::ActivityType, "activityType", required: true

    # **Required.**
    # The `activityId` of the activity task.
    #
    # The specified string must not contain a `:` (colon), `/` (slash), `|`
    # (vertical bar), or any control characters (`\u0000-\u001f` |
    # `\u007f-\u009f`). Also, it must *not* be the literal string `arn`.
    member activity_id : ::String, "activityId", required: true

    # Data attached to the event that can be used by the decider in
    # subsequent workflow tasks. This data isn't sent to the activity.
    member control : ::String, "control"

    # The input provided to the activity task.
    member input : ::String, "input"

    # The maximum duration for this activity task.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    #
    # **Note:**
    #
    # A schedule-to-close timeout for this activity task must be specified
    # either as a default for the activity type or through this field. If
    # neither this field is set nor a default schedule-to-close timeout was
    # specified at registration time then a fault is returned.
    member schedule_to_close_timeout : ::String, "scheduleToCloseTimeout"

    # If set, specifies the name of the task list in which to schedule the
    # activity task. If not specified, the `defaultTaskList` registered with
    # the activity type is used.
    #
    # **Note:**
    #
    # A task list for this activity task must be specified either as a
    # default for the activity type or through this field. If neither this
    # field is set nor a default task list was specified at registration
    # time then a fault is returned.
    #
    # The specified string must not contain a `:` (colon), `/` (slash), `|`
    # (vertical bar), or any control characters (`\u0000-\u001f` |
    # `\u007f-\u009f`). Also, it must *not* be the literal string `arn`.
    member task_list : AWS::SWF::TaskList, "taskList"

    # If set, specifies the priority with which the activity task is to be
    # assigned to a worker. This overrides the defaultTaskPriority specified
    # when registering the activity type using RegisterActivityType. Valid
    # values are integers that range from Java's `Integer.MIN_VALUE`
    # (-2147483648) to `Integer.MAX_VALUE` (2147483647). Higher numbers
    # indicate higher priority.
    #
    # For more information about setting task priority, see [Setting Task
    # Priority](https://docs.aws.amazon.com/amazonswf/latest/developerguide/programming-priority.html)
    # in the *Amazon SWF Developer Guide*.
    member task_priority : ::String, "taskPriority"

    # If set, specifies the maximum duration the activity task can wait to
    # be assigned to a worker. This overrides the default schedule-to-start
    # timeout specified when registering the activity type using
    # RegisterActivityType.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    #
    # **Note:**
    #
    # A schedule-to-start timeout for this activity task must be specified
    # either as a default for the activity type or through this field. If
    # neither this field is set nor a default schedule-to-start timeout was
    # specified at registration time then a fault is returned.
    member schedule_to_start_timeout : ::String, "scheduleToStartTimeout"

    # If set, specifies the maximum duration a worker may take to process
    # this activity task. This overrides the default start-to-close timeout
    # specified when registering the activity type using
    # RegisterActivityType.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    #
    # **Note:**
    #
    # A start-to-close timeout for this activity task must be specified
    # either as a default for the activity type or through this field. If
    # neither this field is set nor a default start-to-close timeout was
    # specified at registration time then a fault is returned.
    member start_to_close_timeout : ::String, "startToCloseTimeout"

    # If set, specifies the maximum time before which a worker processing a
    # task of this type must report progress by calling
    # RecordActivityTaskHeartbeat. If the timeout is exceeded, the activity
    # task is automatically timed out. If the worker subsequently attempts
    # to record a heartbeat or returns a result, it is ignored. This
    # overrides the default heartbeat timeout specified when registering the
    # activity type using RegisterActivityType.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member heartbeat_timeout : ::String, "heartbeatTimeout"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::ScheduleActivityTaskFailedCause, ScheduleActivityTaskFailedCause,
    {ActivityTypeDeprecated, "ACTIVITY_TYPE_DEPRECATED", ""},
    {ActivityTypeDoesNotExist, "ACTIVITY_TYPE_DOES_NOT_EXIST", ""},
    {ActivityIdAlreadyInUse, "ACTIVITY_ID_ALREADY_IN_USE", ""},
    {OpenActivitiesLimitExceeded, "OPEN_ACTIVITIES_LIMIT_EXCEEDED", ""},
    {ActivityCreationRateExceeded, "ACTIVITY_CREATION_RATE_EXCEEDED", ""},
    {DefaultScheduleToCloseTimeoutUndefined, "DEFAULT_SCHEDULE_TO_CLOSE_TIMEOUT_UNDEFINED", ""},
    {DefaultTaskListUndefined, "DEFAULT_TASK_LIST_UNDEFINED", ""},
    {DefaultScheduleToStartTimeoutUndefined, "DEFAULT_SCHEDULE_TO_START_TIMEOUT_UNDEFINED", ""},
    {DefaultStartToCloseTimeoutUndefined, "DEFAULT_START_TO_CLOSE_TIMEOUT_UNDEFINED", ""},
    {DefaultHeartbeatTimeoutUndefined, "DEFAULT_HEARTBEAT_TIMEOUT_UNDEFINED", ""},
    {OperationNotPermitted, "OPERATION_NOT_PERMITTED", ""},
  )

  # Provides the details of the `ScheduleActivityTaskFailed` event.
  class ScheduleActivityTaskFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The activity type provided in the `ScheduleActivityTask` decision that
    # failed.
    member activity_type : AWS::SWF::ActivityType, "activityType", required: true

    # **Required.**
    # The activityId provided in the `ScheduleActivityTask` decision that
    # failed.
    member activity_id : ::String, "activityId", required: true

    # **Required.**
    # The cause of the failure. This information is generated by the system
    # and can be useful for diagnostic purposes.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because it lacked sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::ScheduleActivityTaskFailedCause | ::String), "cause", converter: AWS::SWF::Converters::ScheduleActivityTaskFailedCause, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision that resulted in the scheduling of this activity task. This
    # information can be useful for diagnosing problems by tracing back the
    # chain of events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  # Decision attributes specified in
  # `scheduleLambdaFunctionDecisionAttributes` within the list of decisions
  # `decisions` passed to RespondDecisionTaskCompleted.
  class ScheduleLambdaFunctionDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A string that identifies the Lambda function execution in the event
    # history.
    member id : ::String, "id", required: true

    # **Required.**
    # The name, or ARN, of the Lambda function to schedule.
    member name : ::String, "name", required: true

    # The data attached to the event that the decider can use in subsequent
    # workflow tasks. This data isn't sent to the Lambda task.
    member control : ::String, "control"

    # The optional input data to be supplied to the Lambda function.
    member input : ::String, "input"

    # The timeout value, in seconds, after which the Lambda function is
    # considered to be failed once it has started. This can be any integer
    # from 1-900 (1s-15m).
    #
    # If no value is supplied, then a default value of 900s is assumed.
    member start_to_close_timeout : ::String, "startToCloseTimeout"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::ScheduleLambdaFunctionFailedCause, ScheduleLambdaFunctionFailedCause,
    {IdAlreadyInUse, "ID_ALREADY_IN_USE", ""},
    {OpenLambdaFunctionsLimitExceeded, "OPEN_LAMBDA_FUNCTIONS_LIMIT_EXCEEDED", ""},
    {LambdaFunctionCreationRateExceeded, "LAMBDA_FUNCTION_CREATION_RATE_EXCEEDED", ""},
    {LambdaServiceNotAvailableInRegion, "LAMBDA_SERVICE_NOT_AVAILABLE_IN_REGION", ""},
  )

  # Provides the details of the `ScheduleLambdaFunctionFailed` event. It
  # isn't set for other event types.
  class ScheduleLambdaFunctionFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID provided in the `ScheduleLambdaFunction` decision that failed.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the Lambda function.
    member name : ::String, "name", required: true

    # **Required.**
    # The cause of the failure. To help diagnose issues, use this
    # information to trace back the chain of events leading up to this
    # event.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because it lacked sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::ScheduleLambdaFunctionFailedCause | ::String), "cause", converter: AWS::SWF::Converters::ScheduleLambdaFunctionFailedCause, required: true

    # **Required.**
    # The ID of the `LambdaFunctionCompleted` event corresponding to the
    # decision that resulted in scheduling this Lambda task. To help
    # diagnose issues, use this information to trace back the chain of
    # events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  # Provides the details of the `SignalExternalWorkflowExecution` decision.
  #
  # **Access Control**
  #
  # You can use IAM policies to control this decision's access to Amazon SWF
  # resources as follows:
  #
  # - Use a `Resource` element with the domain name to limit the action to
  #   only specified domains.
  # - Use an `Action` element to allow or deny permission to call this
  #   action.
  # - You cannot use an IAM policy to constrain this action's parameters.
  #
  # If the caller doesn't have sufficient permissions to invoke the action,
  # or the parameter values fall outside the specified constraints, the
  # action fails. The associated event attribute's `cause` parameter is set
  # to `OPERATION_NOT_PERMITTED`. For details and example IAM policies, see
  # [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  class SignalExternalWorkflowExecutionDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `workflowId` of the workflow execution to be signaled.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # The name of the signal.The target workflow execution uses the signal
    # name and input to process the signal.
    member signal_name : ::String, "signalName", required: true

    # The `runId` of the workflow execution to be signaled.
    member run_id : ::String, "runId"

    # The input data to be provided with the signal. The target workflow
    # execution uses the signal name and input data to process the signal.
    member input : ::String, "input"

    # The data attached to the event that can be used by the decider in
    # subsequent decision tasks.
    member control : ::String, "control"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::SignalExternalWorkflowExecutionFailedCause, SignalExternalWorkflowExecutionFailedCause,
    {UnknownExternalWorkflowExecution, "UNKNOWN_EXTERNAL_WORKFLOW_EXECUTION", ""},
    {SignalExternalWorkflowExecutionRateExceeded, "SIGNAL_EXTERNAL_WORKFLOW_EXECUTION_RATE_EXCEEDED", ""},
    {OperationNotPermitted, "OPERATION_NOT_PERMITTED", ""},
  )

  # Provides the details of the `SignalExternalWorkflowExecutionFailed`
  # event.
  class SignalExternalWorkflowExecutionFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `workflowId` of the external workflow execution that the signal
    # was being delivered to.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # The cause of the failure. This information is generated by the system
    # and can be useful for diagnostic purposes.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because it lacked sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::SignalExternalWorkflowExecutionFailedCause | ::String), "cause", converter: AWS::SWF::Converters::SignalExternalWorkflowExecutionFailedCause, required: true

    # **Required.**
    # The ID of the `SignalExternalWorkflowExecutionInitiated` event
    # corresponding to the `SignalExternalWorkflowExecution` decision to
    # request this signal. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member initiated_event_id : ::Int64, "initiatedEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `SignalExternalWorkflowExecution`
    # decision for this signal. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # The `runId` of the external workflow execution that the signal was
    # being delivered to.
    member run_id : ::String, "runId"

    # The data attached to the event that the decider can use in subsequent
    # workflow tasks. This data isn't sent to the workflow execution.
    member control : ::String, "control"

    define_shape_methods
  end

  # Provides the details of the `SignalExternalWorkflowExecutionInitiated`
  # event.
  class SignalExternalWorkflowExecutionInitiatedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `workflowId` of the external workflow execution.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # The name of the signal.
    member signal_name : ::String, "signalName", required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `SignalExternalWorkflowExecution`
    # decision for this signal. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # The `runId` of the external workflow execution to send the signal to.
    member run_id : ::String, "runId"

    # The input provided to the signal.
    member input : ::String, "input"

    # Data attached to the event that can be used by the decider in
    # subsequent decision tasks.
    member control : ::String, "control"

    define_shape_methods
  end

  class SignalWorkflowExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain containing the workflow execution to signal.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The workflowId of the workflow execution to signal.
    member workflow_id : ::String, "workflowId", required: true

    # The runId of the workflow execution to signal.
    member run_id : ::String, "runId"

    # **Required.**
    # The name of the signal. This name must be meaningful to the target
    # workflow.
    member signal_name : ::String, "signalName", required: true

    # Data to attach to the `WorkflowExecutionSignaled` event in the target
    # workflow execution's history.
    member input : ::String, "input"

    define_shape_methods
  end

  # Provides the details of the `StartChildWorkflowExecution` decision.
  #
  # **Access Control**
  #
  # You can use IAM policies to control this decision's access to Amazon SWF
  # resources as follows:
  #
  # - Use a `Resource` element with the domain name to limit the action to
  #   only specified domains.
  # - Use an `Action` element to allow or deny permission to call this
  #   action.
  # - Constrain the following parameters by using a `Condition` element with
  #   the appropriate keys. `tagList.member.N` – The key is
  #   "swf:tagList.N" where N is the tag number from 0 to 4, inclusive.
  # - `taskList` – String constraint. The key is `swf:taskList.name`.
  # - `workflowType.name` – String constraint. The key is
  #   `swf:workflowType.name`.
  # - `workflowType.version` – String constraint. The key is
  #   `swf:workflowType.version`.
  #
  # If the caller doesn't have sufficient permissions to invoke the action,
  # or the parameter values fall outside the specified constraints, the
  # action fails. The associated event attribute's `cause` parameter is set
  # to `OPERATION_NOT_PERMITTED`. For details and example IAM policies, see
  # [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  class StartChildWorkflowExecutionDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the workflow execution to be started.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # **Required.**
    # The `workflowId` of the workflow execution.
    #
    # The specified string must not contain a `:` (colon), `/` (slash), `|`
    # (vertical bar), or any control characters (`\u0000-\u001f` |
    # `\u007f-\u009f`). Also, it must *not* be the literal string `arn`.
    member workflow_id : ::String, "workflowId", required: true

    # The data attached to the event that can be used by the decider in
    # subsequent workflow tasks. This data isn't sent to the child workflow
    # execution.
    member control : ::String, "control"

    # The input to be provided to the workflow execution.
    member input : ::String, "input"

    # The total duration for this workflow execution. This overrides the
    # defaultExecutionStartToCloseTimeout specified when registering the
    # workflow type.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    #
    # **Note:**
    #
    # An execution start-to-close timeout for this workflow execution must
    # be specified either as a default for the workflow type or through this
    # parameter. If neither this parameter is set nor a default execution
    # start-to-close timeout was specified at registration time then a fault
    # is returned.
    member execution_start_to_close_timeout : ::String, "executionStartToCloseTimeout"

    # The name of the task list to be used for decision tasks of the child
    # workflow execution.
    #
    # **Note:**
    #
    # A task list for this workflow execution must be specified either as a
    # default for the workflow type or through this parameter. If neither
    # this parameter is set nor a default task list was specified at
    # registration time then a fault is returned.
    #
    # The specified string must not start or end with whitespace. It must
    # not contain a `:` (colon), `/` (slash), `|` (vertical bar), or any
    # control characters (`\u0000-\u001f` | `\u007f-\u009f`). Also, it must
    # *not* be the literal string `arn`.
    member task_list : AWS::SWF::TaskList, "taskList"

    # A task priority that, if set, specifies the priority for a decision
    # task of this workflow execution. This overrides the
    # defaultTaskPriority specified when registering the workflow type.
    # Valid values are integers that range from Java's `Integer.MIN_VALUE`
    # (-2147483648) to `Integer.MAX_VALUE` (2147483647). Higher numbers
    # indicate higher priority.
    #
    # For more information about setting task priority, see [Setting Task
    # Priority](https://docs.aws.amazon.com/amazonswf/latest/developerguide/programming-priority.html)
    # in the *Amazon SWF Developer Guide*.
    member task_priority : ::String, "taskPriority"

    # Specifies the maximum duration of decision tasks for this workflow
    # execution. This parameter overrides the
    # `defaultTaskStartToCloseTimout` specified when registering the
    # workflow type using RegisterWorkflowType.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    #
    # **Note:**
    #
    # A task start-to-close timeout for this workflow execution must be
    # specified either as a default for the workflow type or through this
    # parameter. If neither this parameter is set nor a default task
    # start-to-close timeout was specified at registration time then a fault
    # is returned.
    member task_start_to_close_timeout : ::String, "taskStartToCloseTimeout"

    # If set, specifies the policy to use for the child workflow executions
    # if the workflow execution being started is terminated by calling the
    # TerminateWorkflowExecution action explicitly or due to an expired
    # timeout. This policy overrides the default child policy specified when
    # registering the workflow type using RegisterWorkflowType.
    #
    # The supported child policies are:
    #
    # - `TERMINATE` – The child executions are terminated.
    # - `REQUEST_CANCEL` – A request to cancel is attempted for each child
    #   execution by recording a `WorkflowExecutionCancelRequested` event in
    #   its history. It is up to the decider to take appropriate actions
    #   when it receives an execution history with this event.
    # - `ABANDON` – No action is taken. The child executions continue to
    #   run.
    #
    # **Note:**
    #
    # A child policy for this workflow execution must be specified either as
    # a default for the workflow type or through this parameter. If neither
    # this parameter is set nor a default child policy was specified at
    # registration time then a fault is returned.
    member child_policy : (AWS::SWF::ChildPolicy | ::String), "childPolicy", converter: AWS::SWF::Converters::ChildPolicy

    # The list of tags to associate with the child workflow execution. A
    # maximum of 5 tags can be specified. You can list workflow executions
    # with a specific tag by calling ListOpenWorkflowExecutions or
    # ListClosedWorkflowExecutions and specifying a TagFilter.
    member tag_list : ::Array(::String), "tagList"

    # The IAM role attached to the child workflow execution.
    member lambda_role : ::String, "lambdaRole"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::StartChildWorkflowExecutionFailedCause, StartChildWorkflowExecutionFailedCause,
    {WorkflowTypeDoesNotExist, "WORKFLOW_TYPE_DOES_NOT_EXIST", ""},
    {WorkflowTypeDeprecated, "WORKFLOW_TYPE_DEPRECATED", ""},
    {OpenChildrenLimitExceeded, "OPEN_CHILDREN_LIMIT_EXCEEDED", ""},
    {OpenWorkflowsLimitExceeded, "OPEN_WORKFLOWS_LIMIT_EXCEEDED", ""},
    {ChildCreationRateExceeded, "CHILD_CREATION_RATE_EXCEEDED", ""},
    {WorkflowAlreadyRunning, "WORKFLOW_ALREADY_RUNNING", ""},
    {DefaultExecutionStartToCloseTimeoutUndefined, "DEFAULT_EXECUTION_START_TO_CLOSE_TIMEOUT_UNDEFINED", ""},
    {DefaultTaskListUndefined, "DEFAULT_TASK_LIST_UNDEFINED", ""},
    {DefaultTaskStartToCloseTimeoutUndefined, "DEFAULT_TASK_START_TO_CLOSE_TIMEOUT_UNDEFINED", ""},
    {DefaultChildPolicyUndefined, "DEFAULT_CHILD_POLICY_UNDEFINED", ""},
    {OperationNotPermitted, "OPERATION_NOT_PERMITTED", ""},
  )

  # Provides the details of the `StartChildWorkflowExecutionFailed` event.
  class StartChildWorkflowExecutionFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The workflow type provided in the `StartChildWorkflowExecution`
    # Decision that failed.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # **Required.**
    # The cause of the failure. This information is generated by the system
    # and can be useful for diagnostic purposes.
    #
    # **Note:**
    #
    # When `cause` is set to `OPERATION_NOT_PERMITTED`, the decision fails
    # because it lacks sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::StartChildWorkflowExecutionFailedCause | ::String), "cause", converter: AWS::SWF::Converters::StartChildWorkflowExecutionFailedCause, required: true

    # **Required.**
    # The `workflowId` of the child workflow execution.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # When the `cause` is `WORKFLOW_ALREADY_RUNNING`, `initiatedEventId` is
    # the ID of the `StartChildWorkflowExecutionInitiated` event that
    # corresponds to the `StartChildWorkflowExecution` Decision to start the
    # workflow execution. You can use this information to diagnose problems
    # by tracing back the chain of events leading up to this event.
    #
    # When the `cause` isn't `WORKFLOW_ALREADY_RUNNING`, `initiatedEventId`
    # is set to `0` because the `StartChildWorkflowExecutionInitiated` event
    # doesn't exist.
    member initiated_event_id : ::Int64, "initiatedEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `StartChildWorkflowExecution`
    # Decision to request this child workflow execution. This information
    # can be useful for diagnosing problems by tracing back the chain of
    # events.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # The data attached to the event that the decider can use in subsequent
    # workflow tasks. This data isn't sent to the child workflow execution.
    member control : ::String, "control"

    define_shape_methods
  end

  # Provides the details of the `StartChildWorkflowExecutionInitiated`
  # event.
  class StartChildWorkflowExecutionInitiatedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `workflowId` of the child workflow execution.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # The type of the child workflow execution.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # **Required.**
    # The name of the task list used for the decision tasks of the child
    # workflow execution.
    member task_list : AWS::SWF::TaskList, "taskList", required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `StartChildWorkflowExecution`
    # Decision to request this child workflow execution. This information
    # can be useful for diagnosing problems by tracing back the cause of
    # events.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # **Required.**
    # The policy to use for the child workflow executions if this execution
    # gets terminated by explicitly calling the TerminateWorkflowExecution
    # action or due to an expired timeout.
    #
    # The supported child policies are:
    #
    # - `TERMINATE` – The child executions are terminated.
    # - `REQUEST_CANCEL` – A request to cancel is attempted for each child
    #   execution by recording a `WorkflowExecutionCancelRequested` event in
    #   its history. It is up to the decider to take appropriate actions
    #   when it receives an execution history with this event.
    # - `ABANDON` – No action is taken. The child executions continue to
    #   run.
    member child_policy : (AWS::SWF::ChildPolicy | ::String), "childPolicy", converter: AWS::SWF::Converters::ChildPolicy, required: true

    # Data attached to the event that can be used by the decider in
    # subsequent decision tasks. This data isn't sent to the activity.
    member control : ::String, "control"

    # The inputs provided to the child workflow execution.
    member input : ::String, "input"

    # The maximum duration for the child workflow execution. If the workflow
    # execution isn't closed within this duration, it is timed out and
    # force-terminated.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member execution_start_to_close_timeout : ::String, "executionStartToCloseTimeout"

    # The priority assigned for the decision tasks for this workflow
    # execution. Valid values are integers that range from Java's
    # `Integer.MIN_VALUE` (-2147483648) to `Integer.MAX_VALUE` (2147483647).
    # Higher numbers indicate higher priority.
    #
    # For more information about setting task priority, see [Setting Task
    # Priority](https://docs.aws.amazon.com/amazonswf/latest/developerguide/programming-priority.html)
    # in the *Amazon SWF Developer Guide*.
    member task_priority : ::String, "taskPriority"

    # The maximum duration allowed for the decision tasks for this workflow
    # execution.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member task_start_to_close_timeout : ::String, "taskStartToCloseTimeout"

    # The list of tags to associated with the child workflow execution.
    member tag_list : ::Array(::String), "tagList"

    # The IAM role to attach to the child workflow execution.
    member lambda_role : ::String, "lambdaRole"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::StartLambdaFunctionFailedCause, StartLambdaFunctionFailedCause,
    {AssumeRoleFailed, "ASSUME_ROLE_FAILED", ""},
  )

  # Provides the details of the `StartLambdaFunctionFailed` event. It isn't
  # set for other event types.
  class StartLambdaFunctionFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the `ActivityTaskScheduled` event that was recorded when
    # this activity task was scheduled. To help diagnose issues, use this
    # information to trace back the chain of events leading up to this
    # event.
    member scheduled_event_id : ::Int64, "scheduledEventId", default: 0_i64

    # The cause of the failure. To help diagnose issues, use this
    # information to trace back the chain of events leading up to this
    # event.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because the IAM role attached to the execution lacked sufficient
    # permissions. For details and example IAM policies, see [Lambda
    # Tasks](https://docs.aws.amazon.com/amazonswf/latest/developerguide/lambda-task.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::StartLambdaFunctionFailedCause | ::String), "cause", converter: AWS::SWF::Converters::StartLambdaFunctionFailedCause

    # A description that can help diagnose the cause of the fault.
    member message : ::String, "message"

    define_shape_methods
  end

  # Provides the details of the `StartTimer` decision.
  #
  # **Access Control**
  #
  # You can use IAM policies to control this decision's access to Amazon SWF
  # resources as follows:
  #
  # - Use a `Resource` element with the domain name to limit the action to
  #   only specified domains.
  # - Use an `Action` element to allow or deny permission to call this
  #   action.
  # - You cannot use an IAM policy to constrain this action's parameters.
  #
  # If the caller doesn't have sufficient permissions to invoke the action,
  # or the parameter values fall outside the specified constraints, the
  # action fails. The associated event attribute's `cause` parameter is set
  # to `OPERATION_NOT_PERMITTED`. For details and example IAM policies, see
  # [Using IAM to Manage Access to Amazon SWF
  # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
  # in the *Amazon SWF Developer Guide*.
  class StartTimerDecisionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the timer.
    #
    # The specified string must not contain a `:` (colon), `/` (slash), `|`
    # (vertical bar), or any control characters (`\u0000-\u001f` |
    # `\u007f-\u009f`). Also, it must *not* be the literal string `arn`.
    member timer_id : ::String, "timerId", required: true

    # **Required.**
    # The duration to wait before firing the timer.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`.
    member start_to_fire_timeout : ::String, "startToFireTimeout", required: true

    # The data attached to the event that can be used by the decider in
    # subsequent workflow tasks.
    member control : ::String, "control"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::StartTimerFailedCause, StartTimerFailedCause,
    {TimerIdAlreadyInUse, "TIMER_ID_ALREADY_IN_USE", ""},
    {OpenTimersLimitExceeded, "OPEN_TIMERS_LIMIT_EXCEEDED", ""},
    {TimerCreationRateExceeded, "TIMER_CREATION_RATE_EXCEEDED", ""},
    {OperationNotPermitted, "OPERATION_NOT_PERMITTED", ""},
  )

  # Provides the details of the `StartTimerFailed` event.
  class StartTimerFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timerId provided in the `StartTimer` decision that failed.
    member timer_id : ::String, "timerId", required: true

    # **Required.**
    # The cause of the failure. This information is generated by the system
    # and can be useful for diagnostic purposes.
    #
    # **Note:**
    #
    # If `cause` is set to `OPERATION_NOT_PERMITTED`, the decision failed
    # because it lacked sufficient permissions. For details and example IAM
    # policies, see [Using IAM to Manage Access to Amazon SWF
    # Workflows](https://docs.aws.amazon.com/amazonswf/latest/developerguide/swf-dev-iam.html)
    # in the *Amazon SWF Developer Guide*.
    member cause : (AWS::SWF::StartTimerFailedCause | ::String), "cause", converter: AWS::SWF::Converters::StartTimerFailedCause, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `StartTimer` decision for this
    # activity task. This information can be useful for diagnosing problems
    # by tracing back the chain of events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  class StartWorkflowExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain in which the workflow execution is created.
    #
    # The specified string must not contain a `:` (colon), `/` (slash), `|`
    # (vertical bar), or any control characters (`\u0000-\u001f` |
    # `\u007f-\u009f`). Also, it must *not* be the literal string `arn`.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The user defined identifier associated with the workflow execution.
    # You can use this to associate a custom identifier with the workflow
    # execution. You may specify the same identifier if a workflow execution
    # is logically a *restart* of a previous execution. You cannot have two
    # open workflow executions with the same `workflowId` at the same time
    # within the same domain.
    #
    # The specified string must not contain a `:` (colon), `/` (slash), `|`
    # (vertical bar), or any control characters (`\u0000-\u001f` |
    # `\u007f-\u009f`). Also, it must *not* be the literal string `arn`.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # The type of the workflow to start.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # The task list to use for the decision tasks generated for this
    # workflow execution. This overrides the `defaultTaskList` specified
    # when registering the workflow type.
    #
    # **Note:**
    #
    # A task list for this workflow execution must be specified either as a
    # default for the workflow type or through this parameter. If neither
    # this parameter is set nor a default task list was specified at
    # registration time then a fault is returned.
    #
    # The specified string must not contain a `:` (colon), `/` (slash), `|`
    # (vertical bar), or any control characters (`\u0000-\u001f` |
    # `\u007f-\u009f`). Also, it must *not* be the literal string `arn`.
    member task_list : AWS::SWF::TaskList, "taskList"

    # The task priority to use for this workflow execution. This overrides
    # any default priority that was assigned when the workflow type was
    # registered. If not set, then the default task priority for the
    # workflow type is used. Valid values are integers that range from
    # Java's `Integer.MIN_VALUE` (-2147483648) to `Integer.MAX_VALUE`
    # (2147483647). Higher numbers indicate higher priority.
    #
    # For more information about setting task priority, see [Setting Task
    # Priority](https://docs.aws.amazon.com/amazonswf/latest/developerguide/programming-priority.html)
    # in the *Amazon SWF Developer Guide*.
    member task_priority : ::String, "taskPriority"

    # The input for the workflow execution. This is a free form string which
    # should be meaningful to the workflow you are starting. This `input` is
    # made available to the new workflow execution in the
    # `WorkflowExecutionStarted` history event.
    member input : ::String, "input"

    # The total duration for this workflow execution. This overrides the
    # defaultExecutionStartToCloseTimeout specified when registering the
    # workflow type.
    #
    # The duration is specified in seconds; an integer greater than or equal
    # to `0`. Exceeding this limit causes the workflow execution to time
    # out. Unlike some of the other timeout parameters in Amazon SWF, you
    # cannot specify a value of "NONE" for this timeout; there is a one-year
    # max limit on the time that a workflow execution can run.
    #
    # **Note:**
    #
    # An execution start-to-close timeout must be specified either through
    # this parameter or as a default when the workflow type is registered.
    # If neither this parameter nor a default execution start-to-close
    # timeout is specified, a fault is returned.
    member execution_start_to_close_timeout : ::String, "executionStartToCloseTimeout"

    # The list of tags to associate with the workflow execution. You can
    # specify a maximum of 5 tags. You can list workflow executions with a
    # specific tag by calling ListOpenWorkflowExecutions or
    # ListClosedWorkflowExecutions and specifying a TagFilter.
    member tag_list : ::Array(::String), "tagList"

    # Specifies the maximum duration of decision tasks for this workflow
    # execution. This parameter overrides the
    # `defaultTaskStartToCloseTimout` specified when registering the
    # workflow type using RegisterWorkflowType.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    #
    # **Note:**
    #
    # A task start-to-close timeout for this workflow execution must be
    # specified either as a default for the workflow type or through this
    # parameter. If neither this parameter is set nor a default task
    # start-to-close timeout was specified at registration time then a fault
    # is returned.
    member task_start_to_close_timeout : ::String, "taskStartToCloseTimeout"

    # If set, specifies the policy to use for the child workflow executions
    # of this workflow execution if it is terminated, by calling the
    # TerminateWorkflowExecution action explicitly or due to an expired
    # timeout. This policy overrides the default child policy specified when
    # registering the workflow type using RegisterWorkflowType.
    #
    # The supported child policies are:
    #
    # - `TERMINATE` – The child executions are terminated.
    # - `REQUEST_CANCEL` – A request to cancel is attempted for each child
    #   execution by recording a `WorkflowExecutionCancelRequested` event in
    #   its history. It is up to the decider to take appropriate actions
    #   when it receives an execution history with this event.
    # - `ABANDON` – No action is taken. The child executions continue to
    #   run.
    #
    # **Note:**
    #
    # A child policy for this workflow execution must be specified either as
    # a default for the workflow type or through this parameter. If neither
    # this parameter is set nor a default child policy was specified at
    # registration time then a fault is returned.
    member child_policy : (AWS::SWF::ChildPolicy | ::String), "childPolicy", converter: AWS::SWF::Converters::ChildPolicy

    # The IAM role to attach to this workflow execution.
    #
    # **Note:**
    #
    # Executions of this workflow type need IAM roles to invoke Lambda
    # functions. If you don't attach an IAM role, any attempt to schedule a
    # Lambda task fails. This results in a `ScheduleLambdaFunctionFailed`
    # history event. For more information, see
    # [https://docs.aws.amazon.com/amazonswf/latest/developerguide/lambda-task.html](https://docs.aws.amazon.com/amazonswf/latest/developerguide/lambda-task.html)
    # in the *Amazon SWF Developer Guide*.
    member lambda_role : ::String, "lambdaRole"

    define_shape_methods
  end

  # Used to filter the workflow executions in visibility APIs based on a
  # tag.
  class TagFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the tag that must be associated with the execution for it to
    # meet the filter criteria.
    #
    # Tags may only contain unicode letters, digits, whitespace, or these
    # symbols: `_ . : / = + - @`.
    member tag : ::String, "tag", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the Amazon SWF domain.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The list of tags to add to a domain.
    #
    # Tags may only contain unicode letters, digits, whitespace, or these
    # symbols: `_ . : / = + - @`.
    member tags : ::Array(AWS::SWF::ResourceTag), "tags", required: true

    define_shape_methods
  end

  # Represents a task list.
  class TaskList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the task list.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class TerminateWorkflowExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain of the workflow execution to terminate.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The workflowId of the workflow execution to terminate.
    member workflow_id : ::String, "workflowId", required: true

    # The runId of the workflow execution to terminate.
    member run_id : ::String, "runId"

    # A descriptive reason for terminating the workflow execution.
    member reason : ::String, "reason"

    # Details for terminating the workflow execution.
    member details : ::String, "details"

    # If set, specifies the policy to use for the child workflow executions
    # of the workflow execution being terminated. This policy overrides the
    # child policy specified for the workflow execution at registration time
    # or when starting the execution.
    #
    # The supported child policies are:
    #
    # - `TERMINATE` – The child executions are terminated.
    # - `REQUEST_CANCEL` – A request to cancel is attempted for each child
    #   execution by recording a `WorkflowExecutionCancelRequested` event in
    #   its history. It is up to the decider to take appropriate actions
    #   when it receives an execution history with this event.
    # - `ABANDON` – No action is taken. The child executions continue to
    #   run.
    #
    # **Note:**
    #
    # A child policy for this workflow execution must be specified either as
    # a default for the workflow type or through this parameter. If neither
    # this parameter is set nor a default child policy was specified at
    # registration time then a fault is returned.
    member child_policy : (AWS::SWF::ChildPolicy | ::String), "childPolicy", converter: AWS::SWF::Converters::ChildPolicy

    define_shape_methods
  end

  # Provides the details of the `TimerCanceled` event.
  class TimerCanceledEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the timer that was canceled.
    member timer_id : ::String, "timerId", required: true

    # **Required.**
    # The ID of the `TimerStarted` event that was recorded when this timer
    # was started. This information can be useful for diagnosing problems by
    # tracing back the chain of events leading up to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `CancelTimer` decision to cancel
    # this timer. This information can be useful for diagnosing problems by
    # tracing back the chain of events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  # Provides the details of the `TimerFired` event.
  class TimerFiredEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the timer that fired.
    member timer_id : ::String, "timerId", required: true

    # **Required.**
    # The ID of the `TimerStarted` event that was recorded when this timer
    # was started. This information can be useful for diagnosing problems by
    # tracing back the chain of events leading up to this event.
    member started_event_id : ::Int64, "startedEventId", default: 0_i64, required: true

    define_shape_methods
  end

  # Provides the details of the `TimerStarted` event.
  class TimerStartedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the timer that was started.
    member timer_id : ::String, "timerId", required: true

    # **Required.**
    # The duration of time after which the timer fires.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`.
    member start_to_fire_timeout : ::String, "startToFireTimeout", required: true

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `StartTimer` decision for this
    # activity task. This information can be useful for diagnosing problems
    # by tracing back the chain of events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # Data attached to the event that can be used by the decider in
    # subsequent workflow tasks.
    member control : ::String, "control"

    define_shape_methods
  end

  struct TooManyTagsFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You've exceeded the number of tags allowed for a domain.
  class TooManyTagsFault < ServiceError
    json_error TooManyTagsFaultPayload, message: message, message_key: "message"
  end

  struct TypeAlreadyExistsFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description that may help with diagnosing the cause of the fault.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned if the type already exists in the specified domain. You may get
  # this fault if you are registering a type that is either already
  # registered or deprecated, or if you undeprecate a type that is currently
  # registered.
  class TypeAlreadyExistsFault < ServiceError
    json_error TypeAlreadyExistsFaultPayload, message: message, message_key: "message"
  end

  struct TypeDeprecatedFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description that may help with diagnosing the cause of the fault.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned when the specified activity or workflow type was already
  # deprecated.
  class TypeDeprecatedFault < ServiceError
    json_error TypeDeprecatedFaultPayload, message: message, message_key: "message"
  end

  struct TypeNotDeprecatedFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Returned when the resource type has not been deprecated.
  class TypeNotDeprecatedFault < ServiceError
    json_error TypeNotDeprecatedFaultPayload, message: message, message_key: "message"
  end

  class UndeprecateActivityTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain of the deprecated activity type.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The activity type to undeprecate.
    member activity_type : AWS::SWF::ActivityType, "activityType", required: true

    define_shape_methods
  end

  class UndeprecateDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain of the deprecated workflow type.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class UndeprecateWorkflowTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain of the deprecated workflow type.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The name of the domain of the deprecated workflow type.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    define_shape_methods
  end

  struct UnknownResourceFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description that may help with diagnosing the cause of the fault.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned when the named resource cannot be found with in the scope of
  # this operation (region or domain). This could happen if the named
  # resource was never created or is no longer available for this operation.
  class UnknownResourceFault < ServiceError
    json_error UnknownResourceFaultPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the Amazon SWF domain.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The list of tags to remove from the Amazon SWF domain.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  # Represents a workflow execution.
  class WorkflowExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user defined identifier associated with the workflow execution.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # A system-generated unique identifier for the workflow execution.
    member run_id : ::String, "runId", required: true

    define_shape_methods
  end

  struct WorkflowExecutionAlreadyStartedFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description that may help with diagnosing the cause of the fault.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returned by StartWorkflowExecution when an open execution with the same
  # workflowId is already running in the specified domain.
  class WorkflowExecutionAlreadyStartedFault < ServiceError
    json_error WorkflowExecutionAlreadyStartedFaultPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::WorkflowExecutionCancelRequestedCause, WorkflowExecutionCancelRequestedCause,
    {ChildPolicyApplied, "CHILD_POLICY_APPLIED", ""},
  )

  # Provides the details of the `WorkflowExecutionCancelRequested` event.
  class WorkflowExecutionCancelRequestedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The external workflow execution for which the cancellation was
    # requested.
    member external_workflow_execution : AWS::SWF::WorkflowExecution, "externalWorkflowExecution"

    # The ID of the `RequestCancelExternalWorkflowExecutionInitiated` event
    # corresponding to the `RequestCancelExternalWorkflowExecution` decision
    # to cancel this workflow execution.The source event with this ID can be
    # found in the history of the source workflow execution. This
    # information can be useful for diagnosing problems by tracing back the
    # chain of events leading up to this event.
    member external_initiated_event_id : ::Int64, "externalInitiatedEventId", default: 0_i64

    # If set, indicates that the request to cancel the workflow execution
    # was automatically generated, and specifies the cause. This happens if
    # the parent workflow execution times out or is terminated, and the
    # child policy is set to cancel child executions.
    member cause : (AWS::SWF::WorkflowExecutionCancelRequestedCause | ::String), "cause", converter: AWS::SWF::Converters::WorkflowExecutionCancelRequestedCause

    define_shape_methods
  end

  # Provides the details of the `WorkflowExecutionCanceled` event.
  class WorkflowExecutionCanceledEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `CancelWorkflowExecution` decision
    # for this cancellation request. This information can be useful for
    # diagnosing problems by tracing back the chain of events leading up to
    # this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # The details of the cancellation.
    member details : ::String, "details"

    define_shape_methods
  end

  # Provides the details of the `WorkflowExecutionCompleted` event.
  class WorkflowExecutionCompletedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `CompleteWorkflowExecution`
    # decision to complete this execution. This information can be useful
    # for diagnosing problems by tracing back the chain of events leading up
    # to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # The result produced by the workflow execution upon successful
    # completion.
    member result : ::String, "result"

    define_shape_methods
  end

  # The configuration settings for a workflow execution including timeout
  # values, tasklist etc. These configuration settings are determined from
  # the defaults specified when registering the workflow type and those
  # specified when starting the workflow execution.
  class WorkflowExecutionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum duration allowed for decision tasks for this workflow
    # execution.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member task_start_to_close_timeout : ::String, "taskStartToCloseTimeout", required: true

    # **Required.**
    # The total duration for this workflow execution.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member execution_start_to_close_timeout : ::String, "executionStartToCloseTimeout", required: true

    # **Required.**
    # The task list used for the decision tasks generated for this workflow
    # execution.
    member task_list : AWS::SWF::TaskList, "taskList", required: true

    # **Required.**
    # The policy to use for the child workflow executions if this workflow
    # execution is terminated, by calling the TerminateWorkflowExecution
    # action explicitly or due to an expired timeout.
    #
    # The supported child policies are:
    #
    # - `TERMINATE` – The child executions are terminated.
    # - `REQUEST_CANCEL` – A request to cancel is attempted for each child
    #   execution by recording a `WorkflowExecutionCancelRequested` event in
    #   its history. It is up to the decider to take appropriate actions
    #   when it receives an execution history with this event.
    # - `ABANDON` – No action is taken. The child executions continue to
    #   run.
    member child_policy : (AWS::SWF::ChildPolicy | ::String), "childPolicy", converter: AWS::SWF::Converters::ChildPolicy, required: true

    # The priority assigned to decision tasks for this workflow execution.
    # Valid values are integers that range from Java's `Integer.MIN_VALUE`
    # (-2147483648) to `Integer.MAX_VALUE` (2147483647). Higher numbers
    # indicate higher priority.
    #
    # For more information about setting task priority, see [Setting Task
    # Priority](https://docs.aws.amazon.com/amazonswf/latest/developerguide/programming-priority.html)
    # in the *Amazon SWF Developer Guide*.
    member task_priority : ::String, "taskPriority"

    # The IAM role attached to the child workflow execution.
    member lambda_role : ::String, "lambdaRole"

    define_shape_methods
  end

  # Provides the details of the `WorkflowExecutionContinuedAsNew` event.
  class WorkflowExecutionContinuedAsNewEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `ContinueAsNewWorkflowExecution`
    # decision that started this execution. This information can be useful
    # for diagnosing problems by tracing back the chain of events leading up
    # to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # **Required.**
    # The `runId` of the new workflow execution.
    member new_execution_run_id : ::String, "newExecutionRunId", required: true

    # **Required.**
    # The task list to use for the decisions of the new (continued) workflow
    # execution.
    member task_list : AWS::SWF::TaskList, "taskList", required: true

    # **Required.**
    # The policy to use for the child workflow executions of the new
    # execution if it is terminated by calling the
    # TerminateWorkflowExecution action explicitly or due to an expired
    # timeout.
    #
    # The supported child policies are:
    #
    # - `TERMINATE` – The child executions are terminated.
    # - `REQUEST_CANCEL` – A request to cancel is attempted for each child
    #   execution by recording a `WorkflowExecutionCancelRequested` event in
    #   its history. It is up to the decider to take appropriate actions
    #   when it receives an execution history with this event.
    # - `ABANDON` – No action is taken. The child executions continue to
    #   run.
    member child_policy : (AWS::SWF::ChildPolicy | ::String), "childPolicy", converter: AWS::SWF::Converters::ChildPolicy, required: true

    # **Required.**
    # The workflow type of this execution.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # The input provided to the new workflow execution.
    member input : ::String, "input"

    # The total duration allowed for the new workflow execution.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member execution_start_to_close_timeout : ::String, "executionStartToCloseTimeout"

    # The priority of the task to use for the decisions of the new
    # (continued) workflow execution.
    member task_priority : ::String, "taskPriority"

    # The maximum duration of decision tasks for the new workflow execution.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member task_start_to_close_timeout : ::String, "taskStartToCloseTimeout"

    # The list of tags associated with the new workflow execution.
    member tag_list : ::Array(::String), "tagList"

    # The IAM role to attach to the new (continued) workflow execution.
    member lambda_role : ::String, "lambdaRole"

    define_shape_methods
  end

  # Contains the count of workflow executions returned from
  # CountOpenWorkflowExecutions or CountClosedWorkflowExecutions
  class WorkflowExecutionCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of workflow executions.
    member count : ::Int32, "count", default: 0, required: true

    # If set to true, indicates that the actual count was more than the
    # maximum supported by this API and the count returned is the truncated
    # value.
    member truncated : ::Bool, "truncated", default: false

    define_shape_methods
  end

  # Contains details about a workflow execution.
  class WorkflowExecutionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the workflow execution.
    member execution_info : AWS::SWF::WorkflowExecutionInfo, "executionInfo", required: true

    # **Required.**
    # The configuration settings for this workflow execution including
    # timeout values, tasklist etc.
    member execution_configuration : AWS::SWF::WorkflowExecutionConfiguration, "executionConfiguration", required: true

    # **Required.**
    # The number of tasks for this workflow execution. This includes open
    # and closed tasks of all types.
    member open_counts : AWS::SWF::WorkflowExecutionOpenCounts, "openCounts", required: true

    # The time when the last activity task was scheduled for this workflow
    # execution. You can use this information to determine if the workflow
    # has not made progress for an unusually long period of time and might
    # require a corrective action.
    member latest_activity_task_timestamp : ::Time, "latestActivityTaskTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The latest executionContext provided by the decider for this workflow
    # execution. A decider can provide an executionContext (a free-form
    # string) when closing a decision task using
    # RespondDecisionTaskCompleted.
    member latest_execution_context : ::String, "latestExecutionContext"

    define_shape_methods
  end

  # Provides the details of the `WorkflowExecutionFailed` event.
  class WorkflowExecutionFailedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `DecisionTaskCompleted` event corresponding to the
    # decision task that resulted in the `FailWorkflowExecution` decision to
    # fail this execution. This information can be useful for diagnosing
    # problems by tracing back the chain of events leading up to this event.
    member decision_task_completed_event_id : ::Int64, "decisionTaskCompletedEventId", default: 0_i64, required: true

    # The descriptive reason provided for the failure.
    member reason : ::String, "reason"

    # The details of the failure.
    member details : ::String, "details"

    define_shape_methods
  end

  # Used to filter the workflow executions in visibility APIs by their
  # `workflowId`.
  class WorkflowExecutionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The workflowId to pass of match the criteria of this filter.
    member workflow_id : ::String, "workflowId", required: true

    define_shape_methods
  end

  # Contains information about a workflow execution.
  class WorkflowExecutionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The workflow execution this information is about.
    member execution : AWS::SWF::WorkflowExecution, "execution", required: true

    # **Required.**
    # The type of the workflow execution.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # **Required.**
    # The time when the execution was started.
    member start_timestamp : ::Time, "startTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the execution.
    member execution_status : (AWS::SWF::ExecutionStatus | ::String), "executionStatus", converter: AWS::SWF::Converters::ExecutionStatus, required: true

    # The time when the workflow execution was closed. Set only if the
    # execution status is CLOSED.
    member close_timestamp : ::Time, "closeTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # If the execution status is closed then this specifies how the
    # execution was closed:
    #
    # - `COMPLETED` – the execution was successfully completed.
    # - `CANCELED` – the execution was canceled.Cancellation allows the
    #   implementation to gracefully clean up before the execution is
    #   closed.
    # - `TERMINATED` – the execution was force terminated.
    # - `FAILED` – the execution failed to complete.
    # - `TIMED_OUT` – the execution did not complete in the alloted time
    #   and was automatically timed out.
    # - `CONTINUED_AS_NEW` – the execution is logically continued. This
    #   means the current execution was completed and a new execution was
    #   started to carry on the workflow.
    member close_status : (AWS::SWF::CloseStatus | ::String), "closeStatus", converter: AWS::SWF::Converters::CloseStatus

    # If this workflow execution is a child of another execution then
    # contains the workflow execution that started this execution.
    member parent : AWS::SWF::WorkflowExecution, "parent"

    # The list of tags associated with the workflow execution. Tags can be
    # used to identify and list workflow executions of interest through the
    # visibility APIs. A workflow execution can have a maximum of 5 tags.
    member tag_list : ::Array(::String), "tagList"

    # Set to true if a cancellation is requested for this workflow
    # execution.
    member cancel_requested : ::Bool, "cancelRequested", default: false

    define_shape_methods
  end

  # Contains a paginated list of information about workflow executions.
  class WorkflowExecutionInfos
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of workflow information structures.
    member execution_infos : ::Array(AWS::SWF::WorkflowExecutionInfo), "executionInfos", required: true

    # If a `NextPageToken` was returned by a previous call, there are more
    # results available. To retrieve the next page of results, make the call
    # again using the returned token in `nextPageToken`. Keep all other
    # arguments unchanged.
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  # Contains the counts of open tasks, child workflow executions and timers
  # for a workflow execution.
  class WorkflowExecutionOpenCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The count of activity tasks whose status is `OPEN`.
    member open_activity_tasks : ::Int32, "openActivityTasks", default: 0, required: true

    # **Required.**
    # The count of decision tasks whose status is OPEN. A workflow execution
    # can have at most one open decision task.
    member open_decision_tasks : ::Int32, "openDecisionTasks", default: 0, required: true

    # **Required.**
    # The count of timers started by this workflow execution that have not
    # fired yet.
    member open_timers : ::Int32, "openTimers", default: 0, required: true

    # **Required.**
    # The count of child workflow executions whose status is `OPEN`.
    member open_child_workflow_executions : ::Int32, "openChildWorkflowExecutions", default: 0, required: true

    # The count of Lambda tasks whose status is `OPEN`.
    member open_lambda_functions : ::Int32, "openLambdaFunctions", default: 0

    define_shape_methods
  end

  # Provides the details of the `WorkflowExecutionSignaled` event.
  class WorkflowExecutionSignaledEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the signal received. The decider can use the signal name
    # and inputs to determine how to the process the signal.
    member signal_name : ::String, "signalName", required: true

    # The inputs provided with the signal. The decider can use the signal
    # name and inputs to determine how to process the signal.
    member input : ::String, "input"

    # The workflow execution that sent the signal. This is set only of the
    # signal was sent by another workflow execution.
    member external_workflow_execution : AWS::SWF::WorkflowExecution, "externalWorkflowExecution"

    # The ID of the `SignalExternalWorkflowExecutionInitiated` event
    # corresponding to the `SignalExternalWorkflow` decision to signal this
    # workflow execution.The source event with this ID can be found in the
    # history of the source workflow execution. This information can be
    # useful for diagnosing problems by tracing back the chain of events
    # leading up to this event. This field is set only if the signal was
    # initiated by another workflow execution.
    member external_initiated_event_id : ::Int64, "externalInitiatedEventId", default: 0_i64

    define_shape_methods
  end

  # Provides details of `WorkflowExecutionStarted` event.
  class WorkflowExecutionStartedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The policy to use for the child workflow executions if this workflow
    # execution is terminated, by calling the TerminateWorkflowExecution
    # action explicitly or due to an expired timeout.
    #
    # The supported child policies are:
    #
    # - `TERMINATE` – The child executions are terminated.
    # - `REQUEST_CANCEL` – A request to cancel is attempted for each child
    #   execution by recording a `WorkflowExecutionCancelRequested` event in
    #   its history. It is up to the decider to take appropriate actions
    #   when it receives an execution history with this event.
    # - `ABANDON` – No action is taken. The child executions continue to
    #   run.
    member child_policy : (AWS::SWF::ChildPolicy | ::String), "childPolicy", converter: AWS::SWF::Converters::ChildPolicy, required: true

    # **Required.**
    # The name of the task list for scheduling the decision tasks for this
    # workflow execution.
    member task_list : AWS::SWF::TaskList, "taskList", required: true

    # **Required.**
    # The workflow type of this execution.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # The input provided to the workflow execution.
    member input : ::String, "input"

    # The maximum duration for this workflow execution.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member execution_start_to_close_timeout : ::String, "executionStartToCloseTimeout"

    # The maximum duration of decision tasks for this workflow type.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member task_start_to_close_timeout : ::String, "taskStartToCloseTimeout"

    # The priority of the decision tasks in the workflow execution.
    member task_priority : ::String, "taskPriority"

    # The list of tags associated with this workflow execution. An execution
    # can have up to 5 tags.
    member tag_list : ::Array(::String), "tagList"

    # If this workflow execution was started due to a
    # `ContinueAsNewWorkflowExecution` decision, then it contains the
    # `runId` of the previous workflow execution that was closed and
    # continued as this execution.
    member continued_execution_run_id : ::String, "continuedExecutionRunId"

    # The source workflow execution that started this workflow execution.
    # The member isn't set if the workflow execution was not started by a
    # workflow.
    member parent_workflow_execution : AWS::SWF::WorkflowExecution, "parentWorkflowExecution"

    # The ID of the `StartChildWorkflowExecutionInitiated` event
    # corresponding to the `StartChildWorkflowExecution` Decision to start
    # this workflow execution. The source event with this ID can be found in
    # the history of the source workflow execution. This information can be
    # useful for diagnosing problems by tracing back the chain of events
    # leading up to this event.
    member parent_initiated_event_id : ::Int64, "parentInitiatedEventId", default: 0_i64

    # The IAM role attached to the workflow execution.
    member lambda_role : ::String, "lambdaRole"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::WorkflowExecutionTerminatedCause, WorkflowExecutionTerminatedCause,
    {ChildPolicyApplied, "CHILD_POLICY_APPLIED", ""},
    {EventLimitExceeded, "EVENT_LIMIT_EXCEEDED", ""},
    {OperatorInitiated, "OPERATOR_INITIATED", ""},
  )

  # Provides the details of the `WorkflowExecutionTerminated` event.
  class WorkflowExecutionTerminatedEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The policy used for the child workflow executions of this workflow
    # execution.
    #
    # The supported child policies are:
    #
    # - `TERMINATE` – The child executions are terminated.
    # - `REQUEST_CANCEL` – A request to cancel is attempted for each child
    #   execution by recording a `WorkflowExecutionCancelRequested` event in
    #   its history. It is up to the decider to take appropriate actions
    #   when it receives an execution history with this event.
    # - `ABANDON` – No action is taken. The child executions continue to
    #   run.
    member child_policy : (AWS::SWF::ChildPolicy | ::String), "childPolicy", converter: AWS::SWF::Converters::ChildPolicy, required: true

    # The reason provided for the termination.
    member reason : ::String, "reason"

    # The details provided for the termination.
    member details : ::String, "details"

    # If set, indicates that the workflow execution was automatically
    # terminated, and specifies the cause. This happens if the parent
    # workflow execution times out or is terminated and the child policy is
    # set to terminate child executions.
    member cause : (AWS::SWF::WorkflowExecutionTerminatedCause | ::String), "cause", converter: AWS::SWF::Converters::WorkflowExecutionTerminatedCause

    define_shape_methods
  end

  # Provides the details of the `WorkflowExecutionTimedOut` event.
  class WorkflowExecutionTimedOutEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of timeout that caused this event.
    member timeout_type : (AWS::SWF::WorkflowExecutionTimeoutType | ::String), "timeoutType", converter: AWS::SWF::Converters::WorkflowExecutionTimeoutType, required: true

    # **Required.**
    # The policy used for the child workflow executions of this workflow
    # execution.
    #
    # The supported child policies are:
    #
    # - `TERMINATE` – The child executions are terminated.
    # - `REQUEST_CANCEL` – A request to cancel is attempted for each child
    #   execution by recording a `WorkflowExecutionCancelRequested` event in
    #   its history. It is up to the decider to take appropriate actions
    #   when it receives an execution history with this event.
    # - `ABANDON` – No action is taken. The child executions continue to
    #   run.
    member child_policy : (AWS::SWF::ChildPolicy | ::String), "childPolicy", converter: AWS::SWF::Converters::ChildPolicy, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SWF::WorkflowExecutionTimeoutType, WorkflowExecutionTimeoutType,
    {StartToClose, "START_TO_CLOSE", ""},
  )

  # Represents a workflow type.
  class WorkflowType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workflow type.
    #
    # **Note:**
    #
    # The combination of workflow type name and version must be unique with
    # in a domain.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of the workflow type.
    #
    # **Note:**
    #
    # The combination of workflow type name and version must be unique with
    # in a domain.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  # The configuration settings of a workflow type.
  class WorkflowTypeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default maximum duration, specified when registering the workflow
    # type, that a decision task for executions of this workflow type might
    # take before returning completion or failure. If the task doesn'tdo
    # close in the specified time then the task is automatically timed out
    # and rescheduled. If the decider eventually reports a completion or
    # failure, it is ignored. This default can be overridden when starting a
    # workflow execution using the StartWorkflowExecution action or the
    # `StartChildWorkflowExecution` Decision.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member default_task_start_to_close_timeout : ::String, "defaultTaskStartToCloseTimeout"

    # The default maximum duration, specified when registering the workflow
    # type, for executions of this workflow type. This default can be
    # overridden when starting a workflow execution using the
    # StartWorkflowExecution action or the `StartChildWorkflowExecution`
    # Decision.
    #
    # The duration is specified in seconds, an integer greater than or equal
    # to `0`. You can use `NONE` to specify unlimited duration.
    member default_execution_start_to_close_timeout : ::String, "defaultExecutionStartToCloseTimeout"

    # The default task list, specified when registering the workflow type,
    # for decisions tasks scheduled for workflow executions of this type.
    # This default can be overridden when starting a workflow execution
    # using the StartWorkflowExecution action or the
    # `StartChildWorkflowExecution` Decision.
    member default_task_list : AWS::SWF::TaskList, "defaultTaskList"

    # The default task priority, specified when registering the workflow
    # type, for all decision tasks of this workflow type. This default can
    # be overridden when starting a workflow execution using the
    # StartWorkflowExecution action or the `StartChildWorkflowExecution`
    # decision.
    #
    # Valid values are integers that range from Java's `Integer.MIN_VALUE`
    # (-2147483648) to `Integer.MAX_VALUE` (2147483647). Higher numbers
    # indicate higher priority.
    #
    # For more information about setting task priority, see [Setting Task
    # Priority](https://docs.aws.amazon.com/amazonswf/latest/developerguide/programming-priority.html)
    # in the *Amazon SWF Developer Guide*.
    member default_task_priority : ::String, "defaultTaskPriority"

    # The default policy to use for the child workflow executions when a
    # workflow execution of this type is terminated, by calling the
    # TerminateWorkflowExecution action explicitly or due to an expired
    # timeout. This default can be overridden when starting a workflow
    # execution using the StartWorkflowExecution action or the
    # `StartChildWorkflowExecution` Decision.
    #
    # The supported child policies are:
    #
    # - `TERMINATE` – The child executions are terminated.
    # - `REQUEST_CANCEL` – A request to cancel is attempted for each child
    #   execution by recording a `WorkflowExecutionCancelRequested` event in
    #   its history. It is up to the decider to take appropriate actions
    #   when it receives an execution history with this event.
    # - `ABANDON` – No action is taken. The child executions continue to
    #   run.
    member default_child_policy : (AWS::SWF::ChildPolicy | ::String), "defaultChildPolicy", converter: AWS::SWF::Converters::ChildPolicy

    # The default IAM role attached to this workflow type.
    #
    # **Note:**
    #
    # Executions of this workflow type need IAM roles to invoke Lambda
    # functions. If you don't specify an IAM role when starting this
    # workflow type, the default Lambda role is attached to the execution.
    # For more information, see
    # [https://docs.aws.amazon.com/amazonswf/latest/developerguide/lambda-task.html](https://docs.aws.amazon.com/amazonswf/latest/developerguide/lambda-task.html)
    # in the *Amazon SWF Developer Guide*.
    member default_lambda_role : ::String, "defaultLambdaRole"

    define_shape_methods
  end

  # Contains details about a workflow type.
  class WorkflowTypeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # General information about the workflow type.
    #
    # The status of the workflow type (returned in the WorkflowTypeInfo
    # structure) can be one of the following.
    #
    # - `REGISTERED` – The type is registered and available. Workers
    #   supporting this type should be running.
    # - `DEPRECATED` – The type was deprecated using
    #   DeprecateWorkflowType, but is still in use. You should keep workers
    #   supporting this type running. You cannot create new workflow
    #   executions of this type.
    member type_info : AWS::SWF::WorkflowTypeInfo, "typeInfo", required: true

    # **Required.**
    # Configuration settings of the workflow type registered through
    # RegisterWorkflowType
    member configuration : AWS::SWF::WorkflowTypeConfiguration, "configuration", required: true

    define_shape_methods
  end

  # Used to filter workflow execution query results by type. Each parameter,
  # if specified, defines a rule that must be satisfied by each returned
  # result.
  class WorkflowTypeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the workflow type.
    member name : ::String, "name", required: true

    # Version of the workflow type.
    member version : ::String, "version"

    define_shape_methods
  end

  # Contains information about a workflow type.
  class WorkflowTypeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The workflow type this information is about.
    member workflow_type : AWS::SWF::WorkflowType, "workflowType", required: true

    # **Required.**
    # The current status of the workflow type.
    member status : (AWS::SWF::RegistrationStatus | ::String), "status", converter: AWS::SWF::Converters::RegistrationStatus, required: true

    # **Required.**
    # The date when this type was registered.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the type registered through RegisterWorkflowType.
    member description : ::String, "description"

    # If the type is in deprecated state, then it is set to the date when
    # the type was deprecated.
    member deprecation_date : ::Time, "deprecationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains a paginated list of information structures about workflow
  # types.
  class WorkflowTypeInfos
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of workflow type information.
    member type_infos : ::Array(AWS::SWF::WorkflowTypeInfo), "typeInfos", required: true

    # If a `NextPageToken` was returned by a previous call, there are more
    # results available. To retrieve the next page of results, make the call
    # again using the returned token in `nextPageToken`. Keep all other
    # arguments unchanged.
    #
    # The configured `maximumPageSize` determines how many results can be
    # returned in a single call.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end
end
