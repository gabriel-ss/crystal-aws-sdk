require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SFN
  struct ActivityAlreadyExistsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Activity already exists. `EncryptionConfiguration` may not be updated.
  class ActivityAlreadyExists < ServiceError
    json_error ActivityAlreadyExistsPayload, message: message, message_key: "message"
  end

  struct ActivityDoesNotExistPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified activity does not exist.
  class ActivityDoesNotExist < ServiceError
    json_error ActivityDoesNotExistPayload, message: message, message_key: "message"
  end

  # Contains details about an activity that failed during an execution.
  class ActivityFailedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ActivityLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of activities has been reached. Existing activities
  # must be deleted before a new activity can be created.
  class ActivityLimitExceeded < ServiceError
    json_error ActivityLimitExceededPayload, message: message, message_key: "message"
  end

  # Contains details about an activity.
  class ActivityListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the activity.
    member activity_arn : ::String, "activityArn", required: true

    # **Required.**
    # The name of the activity.
    #
    # A name must *not* contain:
    #
    # - white space
    # - brackets `{ } [ ]`
    # - wildcard characters `? *`
    # - special characters `" # % \ ^ | ~ ` $ & , ; : /`
    # - control characters (`U+0000-001F`, `U+007F-009F`, `U+FFFE-FFFF`)
    # - surrogates (`U+D800-DFFF`)
    # - invalid characters (`U+10FFFF`)
    #
    # To enable logging with CloudWatch Logs, the name should only contain
    # 0-9, A-Z, a-z, - and _.
    member name : ::String, "name", required: true

    # **Required.**
    # The date the activity is created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Contains details about an activity schedule failure that occurred during
  # an execution.
  class ActivityScheduleFailedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about an activity scheduled during an execution.
  class ActivityScheduledEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the scheduled activity.
    member resource : ::String, "resource", required: true

    # The JSON data input to the activity task. Length constraints apply to
    # the payload size, and are expressed as bytes in UTF-8 encoding.
    member input : ::String, "input"

    # Contains details about the input for an execution history event.
    member input_details : AWS::SFN::HistoryEventExecutionDataDetails, "inputDetails"

    # The maximum allowed duration of the activity task.
    member timeout_in_seconds : ::Int64, "timeoutInSeconds"

    # The maximum allowed duration between two heartbeats for the activity
    # task.
    member heartbeat_in_seconds : ::Int64, "heartbeatInSeconds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource="
      @resource.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", input_details="
      @input_details.inspect(io)
      io << ", timeout_in_seconds="
      @timeout_in_seconds.inspect(io)
      io << ", heartbeat_in_seconds="
      @heartbeat_in_seconds.inspect(io)
      io << ">"
    end
  end

  # Contains details about the start of an activity during an execution.
  class ActivityStartedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the worker that the task is assigned to. These names are
    # provided by the workers when calling GetActivityTask.
    member worker_name : ::String, "workerName"

    define_shape_methods
  end

  # Contains details about an activity that successfully terminated during
  # an execution.
  class ActivitySucceededEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON data output by the activity task. Length constraints apply to
    # the payload size, and are expressed as bytes in UTF-8 encoding.
    member output : ::String, "output"

    # Contains details about the output of an execution history event.
    member output_details : AWS::SFN::HistoryEventExecutionDataDetails, "outputDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " output="
      io << "[REDACTED]"
      io << ", output_details="
      @output_details.inspect(io)
      io << ">"
    end
  end

  # Contains details about an activity timeout that occurred during an
  # execution.
  class ActivityTimedOutEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the timeout.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ActivityWorkerLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of workers concurrently polling for activity tasks
  # has been reached.
  class ActivityWorkerLimitExceeded < ServiceError
    json_error ActivityWorkerLimitExceededPayload, message: message, message_key: "message"
  end

  # Provides details about assigned variables in an execution history event.
  class AssignedVariablesDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether assigned variables were truncated in the response.
    # Always `false` for API calls. In CloudWatch logs, the value will be
    # true if the data is truncated due to size limits.
    member truncated : ::Bool, "truncated", default: false

    define_shape_methods
  end

  # An object that describes workflow billing details.
  class BillingDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Billed memory consumption of your workflow, in MB.
    member billed_memory_used_in_mb : ::Int64, "billedMemoryUsedInMB", default: 0_i64

    # Billed duration of your workflow, in milliseconds.
    member billed_duration_in_milliseconds : ::Int64, "billedDurationInMilliseconds", default: 0_i64

    define_shape_methods
  end

  # Provides details about execution input or output.
  class CloudWatchEventsExecutionDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether input or output was included in the response. Always
    # `true` for API calls.
    member included : ::Bool, "included", default: false

    define_shape_methods
  end

  class CloudWatchLogsLogGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the the CloudWatch log group to which you want your logs
    # emitted to. The ARN must end with `:*`
    member log_group_arn : ::String, "logGroupArn"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Updating or deleting a resource can cause an inconsistent state. This
  # error occurs when there're concurrent requests for
  # DeleteStateMachineVersion, PublishStateMachineVersion, or
  # UpdateStateMachine with the `publish` parameter set to `true`.
  #
  # HTTP Status Code: 409
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateActivityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the activity to create. This name must be unique for your
    # Amazon Web Services account and region.
    #
    # A name must *not* contain:
    #
    # - white space
    # - brackets `{ } [ ]`
    # - wildcard characters `? *`
    # - special characters `" # % \ ^ | ~ ` $ & , ; : /`
    # - control characters (`U+0000-001F`, `U+007F-009F`, `U+FFFE-FFFF`)
    # - surrogates (`U+D800-DFFF`)
    # - invalid characters (`U+10FFFF`)
    #
    # To enable logging with CloudWatch Logs, the name should only contain
    # 0-9, A-Z, a-z, - and _.
    member name : ::String, "name", required: true

    # The list of tags to add to a resource.
    #
    # An array of key-value pairs. For more information, see [Using Cost
    # Allocation
    # Tags](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html)
    # in the *Amazon Web Services Billing and Cost Management User Guide*,
    # and [Controlling Access Using IAM
    # Tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_iam-tags.html).
    #
    # Tags may only contain Unicode letters, digits, white space, or these
    # symbols: `_ . : / = + - @`.
    member tags : ::Array(AWS::SFN::Tag), "tags"

    # Settings to configure server-side encryption.
    member encryption_configuration : AWS::SFN::EncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods
  end

  class CreateActivityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the created activity.
    member activity_arn : ::String, "activityArn", required: true

    # **Required.**
    # The date the activity is created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class CreateStateMachineAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description for the state machine alias.
    member description : ::String, "description"

    # **Required.**
    # The name of the state machine alias.
    #
    # To avoid conflict with version ARNs, don't use an integer in the name
    # of the alias.
    member name : ::String, "name", required: true

    # **Required.**
    # The routing configuration of a state machine alias. The routing
    # configuration shifts execution traffic between two state machine
    # versions. `routingConfiguration` contains an array of `RoutingConfig`
    # objects that specify up to two state machine versions. Step Functions
    # then randomly choses which version to run an execution with based on
    # the weight assigned to each `RoutingConfig`.
    member routing_configuration : ::Array(AWS::SFN::RoutingConfigurationListItem), "routingConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", routing_configuration="
      @routing_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateStateMachineAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the created state
    # machine alias.
    member state_machine_alias_arn : ::String, "stateMachineAliasArn", required: true

    # **Required.**
    # The date the state machine alias was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class CreateStateMachineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the state machine.
    #
    # A name must *not* contain:
    #
    # - white space
    # - brackets `{ } [ ]`
    # - wildcard characters `? *`
    # - special characters `" # % \ ^ | ~ ` $ & , ; : /`
    # - control characters (`U+0000-001F`, `U+007F-009F`, `U+FFFE-FFFF`)
    # - surrogates (`U+D800-DFFF`)
    # - invalid characters (`U+10FFFF`)
    #
    # To enable logging with CloudWatch Logs, the name should only contain
    # 0-9, A-Z, a-z, - and _.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon States Language definition of the state machine. See
    # [Amazon States
    # Language](https://docs.aws.amazon.com/step-functions/latest/dg/concepts-amazon-states-language.html).
    member definition : ::String, "definition", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to use for this state
    # machine.
    member role_arn : ::String, "roleArn", required: true

    # Determines whether a Standard or Express state machine is created. The
    # default is `STANDARD`. You cannot update the `type` of a state machine
    # once it has been created.
    member type_ : (AWS::SFN::StateMachineType | ::String), "type", converter: AWS::SFN::Converters::StateMachineType

    # Defines what execution history events are logged and where they are
    # logged.
    #
    # **Note:**
    #
    # By default, the `level` is set to `OFF`. For more information see [Log
    # Levels](https://docs.aws.amazon.com/step-functions/latest/dg/cloudwatch-log-level.html)
    # in the Step Functions User Guide.
    member logging_configuration : AWS::SFN::LoggingConfiguration, "loggingConfiguration"

    # Tags to be added when creating a state machine.
    #
    # An array of key-value pairs. For more information, see [Using Cost
    # Allocation
    # Tags](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html)
    # in the *Amazon Web Services Billing and Cost Management User Guide*,
    # and [Controlling Access Using IAM
    # Tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_iam-tags.html).
    #
    # Tags may only contain Unicode letters, digits, white space, or these
    # symbols: `_ . : / = + - @`.
    member tags : ::Array(AWS::SFN::Tag), "tags"

    # Selects whether X-Ray tracing is enabled.
    member tracing_configuration : AWS::SFN::TracingConfiguration, "tracingConfiguration"

    # Set to `true` to publish the first version of the state machine during
    # creation. The default is `false`.
    member publish : ::Bool, "publish"

    # Sets description about the state machine version. You can only set the
    # description if the `publish` parameter is set to `true`. Otherwise, if
    # you set `versionDescription`, but `publish` to `false`, this API
    # action throws `ValidationException`.
    member version_description : ::String, "versionDescription"

    # Settings to configure server-side encryption.
    member encryption_configuration : AWS::SFN::EncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", logging_configuration="
      @logging_configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", tracing_configuration="
      @tracing_configuration.inspect(io)
      io << ", publish="
      @publish.inspect(io)
      io << ", version_description="
      io << "[REDACTED]"
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateStateMachineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the created state
    # machine.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # **Required.**
    # The date the state machine is created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Resource Name (ARN) that identifies the created state
    # machine version. If you do not set the `publish` parameter to `true`,
    # this field returns null value.
    member state_machine_version_arn : ::String, "stateMachineVersionArn"

    define_shape_methods
  end

  class DeleteActivityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the activity to delete.
    member activity_arn : ::String, "activityArn", required: true

    define_shape_methods
  end

  class DeleteActivityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteStateMachineAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine alias to delete.
    member state_machine_alias_arn : ::String, "stateMachineAliasArn", required: true

    define_shape_methods
  end

  class DeleteStateMachineAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteStateMachineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine to delete.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    define_shape_methods
  end

  class DeleteStateMachineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteStateMachineVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine version to delete.
    member state_machine_version_arn : ::String, "stateMachineVersionArn", required: true

    define_shape_methods
  end

  class DeleteStateMachineVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeActivityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the activity to describe.
    member activity_arn : ::String, "activityArn", required: true

    define_shape_methods
  end

  class DescribeActivityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the activity.
    member activity_arn : ::String, "activityArn", required: true

    # **Required.**
    # The name of the activity.
    #
    # A name must *not* contain:
    #
    # - white space
    # - brackets `{ } [ ]`
    # - wildcard characters `? *`
    # - special characters `" # % \ ^ | ~ ` $ & , ; : /`
    # - control characters (`U+0000-001F`, `U+007F-009F`, `U+FFFE-FFFF`)
    # - surrogates (`U+D800-DFFF`)
    # - invalid characters (`U+10FFFF`)
    #
    # To enable logging with CloudWatch Logs, the name should only contain
    # 0-9, A-Z, a-z, - and _.
    member name : ::String, "name", required: true

    # **Required.**
    # The date the activity is created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Settings for configured server-side encryption.
    member encryption_configuration : AWS::SFN::EncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods
  end

  class DescribeExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the execution to describe.
    member execution_arn : ::String, "executionArn", required: true

    # If your state machine definition is encrypted with a KMS key, callers
    # must have `kms:Decrypt` permission to decrypt the definition.
    # Alternatively, you can call DescribeStateMachine API with
    # `includedData = METADATA_ONLY` to get a successful response without
    # the encrypted definition.
    member included_data : (AWS::SFN::IncludedData | ::String), "includedData", converter: AWS::SFN::Converters::IncludedData

    define_shape_methods
  end

  class DescribeExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the execution.
    member execution_arn : ::String, "executionArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the executed stated machine.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # **Required.**
    # The current status of the execution.
    member status : (AWS::SFN::ExecutionStatus | ::String), "status", converter: AWS::SFN::Converters::ExecutionStatus, required: true

    # **Required.**
    # The date the execution is started.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the execution.
    #
    # A name must *not* contain:
    #
    # - white space
    # - brackets `{ } [ ]`
    # - wildcard characters `? *`
    # - special characters `" # % \ ^ | ~ ` $ & , ; : /`
    # - control characters (`U+0000-001F`, `U+007F-009F`, `U+FFFE-FFFF`)
    # - surrogates (`U+D800-DFFF`)
    # - invalid characters (`U+10FFFF`)
    #
    # To enable logging with CloudWatch Logs, the name should only contain
    # 0-9, A-Z, a-z, - and _.
    member name : ::String, "name"

    # If the execution ended, the date the execution stopped.
    member stop_date : ::Time, "stopDate", converter: AWS::JSON::EpochSecondsConverter

    # The string that contains the JSON input data of the execution. Length
    # constraints apply to the payload size, and are expressed as bytes in
    # UTF-8 encoding.
    member input : ::String, "input"

    member input_details : AWS::SFN::CloudWatchEventsExecutionDataDetails, "inputDetails"

    # The JSON output data of the execution. Length constraints apply to the
    # payload size, and are expressed as bytes in UTF-8 encoding.
    #
    # **Note:**
    #
    # This field is set only if the execution succeeds. If the execution
    # fails, this field is null.
    member output : ::String, "output"

    member output_details : AWS::SFN::CloudWatchEventsExecutionDataDetails, "outputDetails"

    # The X-Ray trace header that was passed to the execution.
    #
    # **Note:**
    #
    # For X-Ray traces, all Amazon Web Services services use the
    # `X-Amzn-Trace-Id` header from the HTTP request. Using the header is
    # the preferred mechanism to identify a trace. `StartExecution` and
    # `StartSyncExecution` API operations can also use `traceHeader` from
    # the body of the request payload. If **both** sources are provided,
    # Step Functions will use the **header value** (preferred) over the
    # value in the request body.
    member trace_header : ::String, "traceHeader"

    # The Amazon Resource Name (ARN) that identifies a Map Run, which
    # dispatched this execution.
    member map_run_arn : ::String, "mapRunArn"

    # The error string if the state machine execution failed.
    member error : ::String, "error"

    # The cause string if the state machine execution failed.
    member cause : ::String, "cause"

    # The Amazon Resource Name (ARN) of the state machine version associated
    # with the execution. The version ARN is a combination of state machine
    # ARN and the version number separated by a colon (:). For example,
    # `stateMachineARN:1`.
    #
    # If you start an execution from a `StartExecution` request without
    # specifying a state machine version or alias ARN, Step Functions
    # returns a null value.
    member state_machine_version_arn : ::String, "stateMachineVersionArn"

    # The Amazon Resource Name (ARN) of the state machine alias associated
    # with the execution. The alias ARN is a combination of state machine
    # ARN and the alias name separated by a colon (:). For example,
    # `stateMachineARN:PROD`.
    #
    # If you start an execution from a `StartExecution` request with a state
    # machine version ARN, this field will be null.
    member state_machine_alias_arn : ::String, "stateMachineAliasArn"

    # The number of times you've redriven an execution. If you have not yet
    # redriven an execution, the `redriveCount` is 0. This count is only
    # updated if you successfully redrive an execution.
    member redrive_count : ::Int32, "redriveCount"

    # The date the execution was last redriven. If you have not yet redriven
    # an execution, the `redriveDate` is null.
    #
    # The `redriveDate` is unavailable if you redrive a Map Run that starts
    # child workflow executions of type `EXPRESS`.
    member redrive_date : ::Time, "redriveDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether or not an execution can be redriven at a given point
    # in time.
    #
    # - For executions of type `STANDARD`, `redriveStatus` is
    #   `NOT_REDRIVABLE` if calling the RedriveExecution API action would
    #   return the `ExecutionNotRedrivable` error.
    # - For a Distributed Map that includes child workflows of type
    #   `STANDARD`, `redriveStatus` indicates whether or not the Map Run can
    #   redrive child workflow executions.
    # - For a Distributed Map that includes child workflows of type
    #   `EXPRESS`, `redriveStatus` indicates whether or not the Map Run can
    #   redrive child workflow executions. You can redrive failed or timed
    #   out `EXPRESS` workflows *only if* they're a part of a Map Run. When
    #   you
    #   [redrive](https://docs.aws.amazon.com/step-functions/latest/dg/redrive-map-run.html)
    #   the Map Run, these workflows are restarted using the StartExecution
    #   API action.
    member redrive_status : (AWS::SFN::ExecutionRedriveStatus | ::String), "redriveStatus", converter: AWS::SFN::Converters::ExecutionRedriveStatus

    # When `redriveStatus` is `NOT_REDRIVABLE`, `redriveStatusReason`
    # specifies the reason why an execution cannot be redriven.
    #
    # - For executions of type `STANDARD`, or for a Distributed Map that
    #   includes child workflows of type `STANDARD`, `redriveStatusReason`
    #   can include one of the following reasons: `State machine is in
    #   DELETING status`.
    # - `Execution is RUNNING and cannot be redriven`.
    # - `Execution is SUCCEEDED and cannot be redriven`.
    # - `Execution was started before the launch of RedriveExecution`.
    # - `Execution history event limit exceeded`.
    # - `Execution has exceeded the max execution time`.
    # - `Execution redrivable period exceeded`.
    #
    # For a Distributed Map that includes child workflows of type `EXPRESS`,
    # `redriveStatusReason` is only returned if the child workflows are not
    # redrivable. This happens when the child workflow executions have
    # completed successfully.
    member redrive_status_reason : ::String, "redriveStatusReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " execution_arn="
      @execution_arn.inspect(io)
      io << ", state_machine_arn="
      @state_machine_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", start_date="
      @start_date.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", stop_date="
      @stop_date.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", input_details="
      @input_details.inspect(io)
      io << ", output="
      io << "[REDACTED]"
      io << ", output_details="
      @output_details.inspect(io)
      io << ", trace_header="
      @trace_header.inspect(io)
      io << ", map_run_arn="
      @map_run_arn.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ", state_machine_version_arn="
      @state_machine_version_arn.inspect(io)
      io << ", state_machine_alias_arn="
      @state_machine_alias_arn.inspect(io)
      io << ", redrive_count="
      @redrive_count.inspect(io)
      io << ", redrive_date="
      @redrive_date.inspect(io)
      io << ", redrive_status="
      @redrive_status.inspect(io)
      io << ", redrive_status_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeMapRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies a Map Run.
    member map_run_arn : ::String, "mapRunArn", required: true

    define_shape_methods
  end

  class DescribeMapRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies a Map Run.
    member map_run_arn : ::String, "mapRunArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the execution in which
    # the Map Run was started.
    member execution_arn : ::String, "executionArn", required: true

    # **Required.**
    # The current status of the Map Run.
    member status : (AWS::SFN::MapRunStatus | ::String), "status", converter: AWS::SFN::Converters::MapRunStatus, required: true

    # **Required.**
    # The date when the Map Run was started.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The maximum number of child workflow executions configured to run in
    # parallel for the Map Run at the same time.
    member max_concurrency : ::Int32, "maxConcurrency", default: 0, required: true

    # **Required.**
    # The maximum percentage of failed child workflow executions before the
    # Map Run fails.
    member tolerated_failure_percentage : ::Float32, "toleratedFailurePercentage", default: 0.0_f32, converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The maximum number of failed child workflow executions before the Map
    # Run fails.
    member tolerated_failure_count : ::Int64, "toleratedFailureCount", default: 0_i64, required: true

    # **Required.**
    # A JSON object that contains information about the total number of
    # items, and the item count for each processing status, such as
    # `pending` and `failed`.
    member item_counts : AWS::SFN::MapRunItemCounts, "itemCounts", required: true

    # **Required.**
    # A JSON object that contains information about the total number of
    # child workflow executions for the Map Run, and the count of child
    # workflow executions for each status, such as `failed` and `succeeded`.
    member execution_counts : AWS::SFN::MapRunExecutionCounts, "executionCounts", required: true

    # The date when the Map Run was stopped.
    member stop_date : ::Time, "stopDate", converter: AWS::JSON::EpochSecondsConverter

    # The number of times you've redriven a Map Run. If you have not yet
    # redriven a Map Run, the `redriveCount` is 0. This count is only
    # updated if you successfully redrive a Map Run.
    member redrive_count : ::Int32, "redriveCount"

    # The date a Map Run was last redriven. If you have not yet redriven a
    # Map Run, the `redriveDate` is null.
    member redrive_date : ::Time, "redriveDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeStateMachineAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine alias.
    member state_machine_alias_arn : ::String, "stateMachineAliasArn", required: true

    define_shape_methods
  end

  class DescribeStateMachineAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the state machine alias.
    member state_machine_alias_arn : ::String, "stateMachineAliasArn"

    # The name of the state machine alias.
    member name : ::String, "name"

    # A description of the alias.
    member description : ::String, "description"

    # The routing configuration of the alias.
    member routing_configuration : ::Array(AWS::SFN::RoutingConfigurationListItem), "routingConfiguration"

    # The date the state machine alias was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the state machine alias was last updated.
    #
    # For a newly created state machine, this is the same as the creation
    # date.
    member update_date : ::Time, "updateDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " state_machine_alias_arn="
      @state_machine_alias_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", routing_configuration="
      @routing_configuration.inspect(io)
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", update_date="
      @update_date.inspect(io)
      io << ">"
    end
  end

  class DescribeStateMachineForExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the execution you want state machine
    # information for.
    member execution_arn : ::String, "executionArn", required: true

    # If your state machine definition is encrypted with a KMS key, callers
    # must have `kms:Decrypt` permission to decrypt the definition.
    # Alternatively, you can call the API with `includedData =
    # METADATA_ONLY` to get a successful response without the encrypted
    # definition.
    member included_data : (AWS::SFN::IncludedData | ::String), "includedData", converter: AWS::SFN::Converters::IncludedData

    define_shape_methods
  end

  class DescribeStateMachineForExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine associated with
    # the execution.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # **Required.**
    # The name of the state machine associated with the execution.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon States Language definition of the state machine. See
    # [Amazon States
    # Language](https://docs.aws.amazon.com/step-functions/latest/dg/concepts-amazon-states-language.html).
    member definition : ::String, "definition", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role of the State Machine
    # for the execution.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The date and time the state machine associated with an execution was
    # updated. For a newly created state machine, this is the creation date.
    member update_date : ::Time, "updateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    member logging_configuration : AWS::SFN::LoggingConfiguration, "loggingConfiguration"

    # Selects whether X-Ray tracing is enabled.
    member tracing_configuration : AWS::SFN::TracingConfiguration, "tracingConfiguration"

    # The Amazon Resource Name (ARN) of the Map Run that started the child
    # workflow execution. This field is returned only if the `executionArn`
    # is a child workflow execution that was started by a Distributed Map
    # state.
    member map_run_arn : ::String, "mapRunArn"

    # A user-defined or an auto-generated string that identifies a `Map`
    # state. This field is returned only if the `executionArn` is a child
    # workflow execution that was started by a Distributed Map state.
    member label : ::String, "label"

    # The revision identifier for the state machine. The first revision ID
    # when you create the state machine is null.
    #
    # Use the state machine `revisionId` parameter to compare the revision
    # of a state machine with the configuration of the state machine used
    # for executions without performing a diff of the properties, such as
    # `definition` and `roleArn`.
    member revision_id : ::String, "revisionId"

    # Settings to configure server-side encryption.
    member encryption_configuration : AWS::SFN::EncryptionConfiguration, "encryptionConfiguration"

    # A map of **state name** to a list of variables referenced by that
    # state. States that do not use variable references will not be shown in
    # the response.
    member variable_references : ::Hash(::String, ::Array(::String)), "variableReferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " state_machine_arn="
      @state_machine_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", update_date="
      @update_date.inspect(io)
      io << ", logging_configuration="
      @logging_configuration.inspect(io)
      io << ", tracing_configuration="
      @tracing_configuration.inspect(io)
      io << ", map_run_arn="
      @map_run_arn.inspect(io)
      io << ", label="
      @label.inspect(io)
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", variable_references="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeStateMachineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine for which you want
    # the information.
    #
    # If you specify a state machine version ARN, this API returns details
    # about that version. The version ARN is a combination of state machine
    # ARN and the version number separated by a colon (:). For example,
    # `stateMachineARN:1`.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # If your state machine definition is encrypted with a KMS key, callers
    # must have `kms:Decrypt` permission to decrypt the definition.
    # Alternatively, you can call the API with `includedData =
    # METADATA_ONLY` to get a successful response without the encrypted
    # definition.
    #
    # **Note:**
    #
    # When calling a labelled ARN for an encrypted state machine, the
    # `includedData = METADATA_ONLY` parameter will not apply because Step
    # Functions needs to decrypt the entire state machine definition to get
    # the Distributed Map state’s definition. In this case, the API caller
    # needs to have `kms:Decrypt` permission.
    member included_data : (AWS::SFN::IncludedData | ::String), "includedData", converter: AWS::SFN::Converters::IncludedData

    define_shape_methods
  end

  class DescribeStateMachineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the state machine.
    #
    # If you specified a state machine version ARN in your request, the API
    # returns the version ARN. The version ARN is a combination of state
    # machine ARN and the version number separated by a colon (:). For
    # example, `stateMachineARN:1`.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # **Required.**
    # The name of the state machine.
    #
    # A name must *not* contain:
    #
    # - white space
    # - brackets `{ } [ ]`
    # - wildcard characters `? *`
    # - special characters `" # % \ ^ | ~ ` $ & , ; : /`
    # - control characters (`U+0000-001F`, `U+007F-009F`, `U+FFFE-FFFF`)
    # - surrogates (`U+D800-DFFF`)
    # - invalid characters (`U+10FFFF`)
    #
    # To enable logging with CloudWatch Logs, the name should only contain
    # 0-9, A-Z, a-z, - and _.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon States Language definition of the state machine. See
    # [Amazon States
    # Language](https://docs.aws.amazon.com/step-functions/latest/dg/concepts-amazon-states-language.html).
    #
    # If called with `includedData = METADATA_ONLY`, the returned definition
    # will be `{}`.
    member definition : ::String, "definition", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role used when creating this
    # state machine. (The IAM role maintains security by granting Step
    # Functions access to Amazon Web Services resources.)
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The `type` of the state machine (`STANDARD` or `EXPRESS`).
    member type_ : (AWS::SFN::StateMachineType | ::String), "type", converter: AWS::SFN::Converters::StateMachineType, required: true

    # **Required.**
    # The date the state machine is created.
    #
    # For a state machine version, `creationDate` is the date the version
    # was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The current status of the state machine.
    member status : (AWS::SFN::StateMachineStatus | ::String), "status", converter: AWS::SFN::Converters::StateMachineStatus

    member logging_configuration : AWS::SFN::LoggingConfiguration, "loggingConfiguration"

    # Selects whether X-Ray tracing is enabled.
    member tracing_configuration : AWS::SFN::TracingConfiguration, "tracingConfiguration"

    # A user-defined or an auto-generated string that identifies a `Map`
    # state. This parameter is present only if the `stateMachineArn`
    # specified in input is a qualified state machine ARN.
    member label : ::String, "label"

    # The revision identifier for the state machine.
    #
    # Use the `revisionId` parameter to compare between versions of a state
    # machine configuration used for executions without performing a diff of
    # the properties, such as `definition` and `roleArn`.
    member revision_id : ::String, "revisionId"

    # The description of the state machine version.
    member description : ::String, "description"

    # Settings to configure server-side encryption.
    member encryption_configuration : AWS::SFN::EncryptionConfiguration, "encryptionConfiguration"

    # A map of **state name** to a list of variables referenced by that
    # state. States that do not use variable references will not be shown in
    # the response.
    member variable_references : ::Hash(::String, ::Array(::String)), "variableReferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " state_machine_arn="
      @state_machine_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", logging_configuration="
      @logging_configuration.inspect(io)
      io << ", tracing_configuration="
      @tracing_configuration.inspect(io)
      io << ", label="
      @label.inspect(io)
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", variable_references="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Settings to configure server-side encryption.
  #
  # For additional control over security, you can encrypt your data using a
  # **customer-managed key** for Step Functions state machines and
  # activities. You can configure a symmetric KMS key and data key reuse
  # period when creating or updating a **State Machine**, and when creating
  # an **Activity**. The execution history and state machine definition will
  # be encrypted with the key applied to the State Machine. Activity inputs
  # will be encrypted with the key applied to the Activity.
  #
  # **Note:**
  #
  # Step Functions automatically enables encryption at rest using Amazon Web
  # Services owned keys at no charge. However, KMS charges apply when using
  # a customer managed key. For more information about pricing, see [Key
  # Management Service pricing](https://aws.amazon.com/kms/pricing/).
  #
  # For more information on KMS, see [What is Key Management
  # Service?](https://docs.aws.amazon.com/kms/latest/developerguide/overview.html)
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Encryption type
    member type_ : (AWS::SFN::EncryptionType | ::String), "type", converter: AWS::SFN::Converters::EncryptionType, required: true

    # An alias, alias ARN, key ID, or key ARN of a symmetric encryption KMS
    # key to encrypt data. To specify a KMS key in a different Amazon Web
    # Services account, you must use the key ARN or alias ARN.
    member kms_key_id : ::String, "kmsKeyId"

    # Maximum duration that Step Functions will reuse data keys. When the
    # period expires, Step Functions will call `GenerateDataKey`. Only
    # applies to customer managed keys.
    member kms_data_key_reuse_period_seconds : ::Int32, "kmsDataKeyReusePeriodSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::EncryptionType, EncryptionType,
    {AwsOwnedKey, "AWS_OWNED_KEY", ""},
    {CustomerManagedKmsKey, "CUSTOMER_MANAGED_KMS_KEY", ""},
  )

  # Contains details about an evaluation failure that occurred while
  # processing a state, for example, when a JSONata expression throws an
  # error. This event will only be present in state machines that have
  # **QueryLanguage** set to JSONata, or individual states set to JSONata.
  class EvaluationFailedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the state in which the evaluation error occurred.
    member state : ::String, "state", required: true

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    # The location of the field in the state in which the evaluation error
    # occurred.
    member location : ::String, "location"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " state="
      @state.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ", location="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about an abort of an execution.
  class ExecutionAbortedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ExecutionAlreadyExistsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The execution has the same `name` as another execution (but a different
  # `input`).
  #
  # **Note:**
  #
  # Executions with the same `name` and `input` are considered idempotent.
  class ExecutionAlreadyExists < ServiceError
    json_error ExecutionAlreadyExistsPayload, message: message, message_key: "message"
  end

  struct ExecutionDoesNotExistPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified execution does not exist.
  class ExecutionDoesNotExist < ServiceError
    json_error ExecutionDoesNotExistPayload, message: message, message_key: "message"
  end

  # Contains details about an execution failure event.
  class ExecutionFailedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ExecutionLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of running executions has been reached. Running
  # executions must end or be stopped before a new execution can be started.
  class ExecutionLimitExceeded < ServiceError
    json_error ExecutionLimitExceededPayload, message: message, message_key: "message"
  end

  # Contains details about an execution.
  class ExecutionListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the execution.
    member execution_arn : ::String, "executionArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine that ran the
    # execution.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # **Required.**
    # The name of the execution.
    #
    # A name must *not* contain:
    #
    # - white space
    # - brackets `{ } [ ]`
    # - wildcard characters `? *`
    # - special characters `" # % \ ^ | ~ ` $ & , ; : /`
    # - control characters (`U+0000-001F`, `U+007F-009F`, `U+FFFE-FFFF`)
    # - surrogates (`U+D800-DFFF`)
    # - invalid characters (`U+10FFFF`)
    #
    # To enable logging with CloudWatch Logs, the name should only contain
    # 0-9, A-Z, a-z, - and _.
    member name : ::String, "name", required: true

    # **Required.**
    # The current status of the execution.
    member status : (AWS::SFN::ExecutionStatus | ::String), "status", converter: AWS::SFN::Converters::ExecutionStatus, required: true

    # **Required.**
    # The date the execution started.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # If the execution already ended, the date the execution stopped.
    member stop_date : ::Time, "stopDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of a Map Run. This field is returned
    # only if `mapRunArn` was specified in the `ListExecutions` API action.
    # If `stateMachineArn` was specified in `ListExecutions`, the
    # `mapRunArn` isn't returned.
    member map_run_arn : ::String, "mapRunArn"

    # The total number of items processed in a child workflow execution.
    # This field is returned only if `mapRunArn` was specified in the
    # `ListExecutions` API action. If `stateMachineArn` was specified in
    # `ListExecutions`, the `itemCount` field isn't returned.
    member item_count : ::Int32, "itemCount"

    # The Amazon Resource Name (ARN) of the state machine version associated
    # with the execution.
    #
    # If the state machine execution was started with an unqualified ARN, it
    # returns null.
    #
    # If the execution was started using a `stateMachineAliasArn`, both the
    # `stateMachineAliasArn` and `stateMachineVersionArn` parameters contain
    # the respective values.
    member state_machine_version_arn : ::String, "stateMachineVersionArn"

    # The Amazon Resource Name (ARN) of the state machine alias used to
    # start an execution.
    #
    # If the state machine execution was started with an unqualified ARN or
    # a version ARN, it returns null.
    member state_machine_alias_arn : ::String, "stateMachineAliasArn"

    # The number of times you've redriven an execution. If you have not yet
    # redriven an execution, the `redriveCount` is 0. This count is only
    # updated when you successfully redrive an execution.
    member redrive_count : ::Int32, "redriveCount"

    # The date the execution was last redriven.
    member redrive_date : ::Time, "redriveDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ExecutionNotRedrivablePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The execution Amazon Resource Name (ARN) that you specified for
  # `executionArn` cannot be redriven.
  class ExecutionNotRedrivable < ServiceError
    json_error ExecutionNotRedrivablePayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::ExecutionRedriveFilter, ExecutionRedriveFilter,
    {Redriven, "REDRIVEN", ""},
    {NotRedriven, "NOT_REDRIVEN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SFN::ExecutionRedriveStatus, ExecutionRedriveStatus,
    {Redrivable, "REDRIVABLE", ""},
    {NotRedrivable, "NOT_REDRIVABLE", ""},
    {RedrivableByMapRun, "REDRIVABLE_BY_MAP_RUN", ""},
  )

  # Contains details about a redriven execution.
  class ExecutionRedrivenEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of times you've redriven an execution. If you have not yet
    # redriven an execution, the `redriveCount` is 0. This count is not
    # updated for redrives that failed to start or are pending to be
    # redriven.
    member redrive_count : ::Int32, "redriveCount"

    define_shape_methods
  end

  # Contains details about the start of the execution.
  class ExecutionStartedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON data input to the execution. Length constraints apply to the
    # payload size, and are expressed as bytes in UTF-8 encoding.
    member input : ::String, "input"

    # Contains details about the input for an execution history event.
    member input_details : AWS::SFN::HistoryEventExecutionDataDetails, "inputDetails"

    # The Amazon Resource Name (ARN) of the IAM role used for executing
    # Lambda tasks.
    member role_arn : ::String, "roleArn"

    # The Amazon Resource Name (ARN) that identifies a state machine alias
    # used for starting the state machine execution.
    member state_machine_alias_arn : ::String, "stateMachineAliasArn"

    # The Amazon Resource Name (ARN) that identifies a state machine version
    # used for starting the state machine execution.
    member state_machine_version_arn : ::String, "stateMachineVersionArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input="
      io << "[REDACTED]"
      io << ", input_details="
      @input_details.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", state_machine_alias_arn="
      @state_machine_alias_arn.inspect(io)
      io << ", state_machine_version_arn="
      @state_machine_version_arn.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::ExecutionStatus, ExecutionStatus,
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Aborted, "ABORTED", ""},
    {PendingRedrive, "PENDING_REDRIVE", ""},
  )

  # Contains details about the successful termination of the execution.
  class ExecutionSucceededEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON data output by the execution. Length constraints apply to the
    # payload size, and are expressed as bytes in UTF-8 encoding.
    member output : ::String, "output"

    # Contains details about the output of an execution history event.
    member output_details : AWS::SFN::HistoryEventExecutionDataDetails, "outputDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " output="
      io << "[REDACTED]"
      io << ", output_details="
      @output_details.inspect(io)
      io << ">"
    end
  end

  # Contains details about the execution timeout that occurred during the
  # execution.
  class ExecutionTimedOutEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the timeout.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetActivityTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the activity to retrieve tasks from
    # (assigned when you create the task using CreateActivity.)
    member activity_arn : ::String, "activityArn", required: true

    # You can provide an arbitrary name in order to identify the worker that
    # the task is assigned to. This name is used when it is logged in the
    # execution history.
    member worker_name : ::String, "workerName"

    define_shape_methods
  end

  class GetActivityTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that identifies the scheduled task. This token must be copied
    # and included in subsequent calls to SendTaskHeartbeat, SendTaskSuccess
    # or SendTaskFailure in order to report the progress or completion of
    # the task.
    member task_token : ::String, "taskToken"

    # The string that contains the JSON input data for the task. Length
    # constraints apply to the payload size, and are expressed as bytes in
    # UTF-8 encoding.
    member input : ::String, "input"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_token="
      io << "[REDACTED]"
      io << ", input="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetExecutionHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the execution.
    member execution_arn : ::String, "executionArn", required: true

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results. The default is 100 and
    # the maximum allowed page size is 1000. A value of 0 uses the default.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults"

    # Lists events in descending order of their `timeStamp`.
    member reverse_order : ::Bool, "reverseOrder"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    # You can select whether execution data (input or output of a history
    # event) is returned. The default is `true`.
    member include_execution_data : ::Bool, "includeExecutionData"

    define_shape_methods
  end

  class GetExecutionHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of events that occurred in the execution.
    member events : ::Array(AWS::SFN::HistoryEvent), "events", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " events="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains details about the events of an execution.
  class HistoryEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time the event occurred, expressed in seconds and
    # fractional milliseconds since the Unix epoch, which is defined as
    # January 1, 1970, at 00:00:00 Coordinated Universal Time (UTC).
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of the event.
    member type_ : (AWS::SFN::HistoryEventType | ::String), "type", converter: AWS::SFN::Converters::HistoryEventType, required: true

    # **Required.**
    # The id of the event. Events are numbered sequentially, starting at
    # one.
    member id : ::Int64, "id", default: 0_i64, required: true

    # The id of the previous event.
    member previous_event_id : ::Int64, "previousEventId", default: 0_i64

    member activity_failed_event_details : AWS::SFN::ActivityFailedEventDetails, "activityFailedEventDetails"

    # Contains details about an activity schedule event that failed during
    # an execution.
    member activity_schedule_failed_event_details : AWS::SFN::ActivityScheduleFailedEventDetails, "activityScheduleFailedEventDetails"

    member activity_scheduled_event_details : AWS::SFN::ActivityScheduledEventDetails, "activityScheduledEventDetails"

    member activity_started_event_details : AWS::SFN::ActivityStartedEventDetails, "activityStartedEventDetails"

    member activity_succeeded_event_details : AWS::SFN::ActivitySucceededEventDetails, "activitySucceededEventDetails"

    member activity_timed_out_event_details : AWS::SFN::ActivityTimedOutEventDetails, "activityTimedOutEventDetails"

    # Contains details about the failure of a task.
    member task_failed_event_details : AWS::SFN::TaskFailedEventDetails, "taskFailedEventDetails"

    # Contains details about a task that was scheduled.
    member task_scheduled_event_details : AWS::SFN::TaskScheduledEventDetails, "taskScheduledEventDetails"

    # Contains details about a task that failed to start.
    member task_start_failed_event_details : AWS::SFN::TaskStartFailedEventDetails, "taskStartFailedEventDetails"

    # Contains details about a task that was started.
    member task_started_event_details : AWS::SFN::TaskStartedEventDetails, "taskStartedEventDetails"

    # Contains details about a task that where the submit failed.
    member task_submit_failed_event_details : AWS::SFN::TaskSubmitFailedEventDetails, "taskSubmitFailedEventDetails"

    # Contains details about a submitted task.
    member task_submitted_event_details : AWS::SFN::TaskSubmittedEventDetails, "taskSubmittedEventDetails"

    # Contains details about a task that succeeded.
    member task_succeeded_event_details : AWS::SFN::TaskSucceededEventDetails, "taskSucceededEventDetails"

    # Contains details about a task that timed out.
    member task_timed_out_event_details : AWS::SFN::TaskTimedOutEventDetails, "taskTimedOutEventDetails"

    member execution_failed_event_details : AWS::SFN::ExecutionFailedEventDetails, "executionFailedEventDetails"

    member execution_started_event_details : AWS::SFN::ExecutionStartedEventDetails, "executionStartedEventDetails"

    member execution_succeeded_event_details : AWS::SFN::ExecutionSucceededEventDetails, "executionSucceededEventDetails"

    member execution_aborted_event_details : AWS::SFN::ExecutionAbortedEventDetails, "executionAbortedEventDetails"

    member execution_timed_out_event_details : AWS::SFN::ExecutionTimedOutEventDetails, "executionTimedOutEventDetails"

    # Contains details about the redrive attempt of an execution.
    member execution_redriven_event_details : AWS::SFN::ExecutionRedrivenEventDetails, "executionRedrivenEventDetails"

    # Contains details about Map state that was started.
    member map_state_started_event_details : AWS::SFN::MapStateStartedEventDetails, "mapStateStartedEventDetails"

    # Contains details about an iteration of a Map state that was started.
    member map_iteration_started_event_details : AWS::SFN::MapIterationEventDetails, "mapIterationStartedEventDetails"

    # Contains details about an iteration of a Map state that succeeded.
    member map_iteration_succeeded_event_details : AWS::SFN::MapIterationEventDetails, "mapIterationSucceededEventDetails"

    # Contains details about an iteration of a Map state that failed.
    member map_iteration_failed_event_details : AWS::SFN::MapIterationEventDetails, "mapIterationFailedEventDetails"

    # Contains details about an iteration of a Map state that was aborted.
    member map_iteration_aborted_event_details : AWS::SFN::MapIterationEventDetails, "mapIterationAbortedEventDetails"

    member lambda_function_failed_event_details : AWS::SFN::LambdaFunctionFailedEventDetails, "lambdaFunctionFailedEventDetails"

    member lambda_function_schedule_failed_event_details : AWS::SFN::LambdaFunctionScheduleFailedEventDetails, "lambdaFunctionScheduleFailedEventDetails"

    member lambda_function_scheduled_event_details : AWS::SFN::LambdaFunctionScheduledEventDetails, "lambdaFunctionScheduledEventDetails"

    # Contains details about a lambda function that failed to start during
    # an execution.
    member lambda_function_start_failed_event_details : AWS::SFN::LambdaFunctionStartFailedEventDetails, "lambdaFunctionStartFailedEventDetails"

    # Contains details about a Lambda function that terminated successfully
    # during an execution.
    member lambda_function_succeeded_event_details : AWS::SFN::LambdaFunctionSucceededEventDetails, "lambdaFunctionSucceededEventDetails"

    member lambda_function_timed_out_event_details : AWS::SFN::LambdaFunctionTimedOutEventDetails, "lambdaFunctionTimedOutEventDetails"

    member state_entered_event_details : AWS::SFN::StateEnteredEventDetails, "stateEnteredEventDetails"

    member state_exited_event_details : AWS::SFN::StateExitedEventDetails, "stateExitedEventDetails"

    # Contains details, such as `mapRunArn`, and the start date and time of
    # a Map Run. `mapRunArn` is the Amazon Resource Name (ARN) of the Map
    # Run that was started.
    member map_run_started_event_details : AWS::SFN::MapRunStartedEventDetails, "mapRunStartedEventDetails"

    # Contains error and cause details about a Map Run that failed.
    member map_run_failed_event_details : AWS::SFN::MapRunFailedEventDetails, "mapRunFailedEventDetails"

    # Contains details about the redrive attempt of a Map Run.
    member map_run_redriven_event_details : AWS::SFN::MapRunRedrivenEventDetails, "mapRunRedrivenEventDetails"

    # Contains details about an evaluation failure that occurred while
    # processing a state.
    member evaluation_failed_event_details : AWS::SFN::EvaluationFailedEventDetails, "evaluationFailedEventDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " timestamp="
      @timestamp.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", previous_event_id="
      @previous_event_id.inspect(io)
      io << ", activity_failed_event_details="
      io << "[REDACTED]"
      io << ", activity_schedule_failed_event_details="
      io << "[REDACTED]"
      io << ", activity_scheduled_event_details="
      io << "[REDACTED]"
      io << ", activity_started_event_details="
      @activity_started_event_details.inspect(io)
      io << ", activity_succeeded_event_details="
      io << "[REDACTED]"
      io << ", activity_timed_out_event_details="
      io << "[REDACTED]"
      io << ", task_failed_event_details="
      io << "[REDACTED]"
      io << ", task_scheduled_event_details="
      io << "[REDACTED]"
      io << ", task_start_failed_event_details="
      io << "[REDACTED]"
      io << ", task_started_event_details="
      @task_started_event_details.inspect(io)
      io << ", task_submit_failed_event_details="
      io << "[REDACTED]"
      io << ", task_submitted_event_details="
      io << "[REDACTED]"
      io << ", task_succeeded_event_details="
      io << "[REDACTED]"
      io << ", task_timed_out_event_details="
      io << "[REDACTED]"
      io << ", execution_failed_event_details="
      io << "[REDACTED]"
      io << ", execution_started_event_details="
      io << "[REDACTED]"
      io << ", execution_succeeded_event_details="
      io << "[REDACTED]"
      io << ", execution_aborted_event_details="
      io << "[REDACTED]"
      io << ", execution_timed_out_event_details="
      io << "[REDACTED]"
      io << ", execution_redriven_event_details="
      @execution_redriven_event_details.inspect(io)
      io << ", map_state_started_event_details="
      @map_state_started_event_details.inspect(io)
      io << ", map_iteration_started_event_details="
      @map_iteration_started_event_details.inspect(io)
      io << ", map_iteration_succeeded_event_details="
      @map_iteration_succeeded_event_details.inspect(io)
      io << ", map_iteration_failed_event_details="
      @map_iteration_failed_event_details.inspect(io)
      io << ", map_iteration_aborted_event_details="
      @map_iteration_aborted_event_details.inspect(io)
      io << ", lambda_function_failed_event_details="
      io << "[REDACTED]"
      io << ", lambda_function_schedule_failed_event_details="
      io << "[REDACTED]"
      io << ", lambda_function_scheduled_event_details="
      io << "[REDACTED]"
      io << ", lambda_function_start_failed_event_details="
      io << "[REDACTED]"
      io << ", lambda_function_succeeded_event_details="
      io << "[REDACTED]"
      io << ", lambda_function_timed_out_event_details="
      io << "[REDACTED]"
      io << ", state_entered_event_details="
      io << "[REDACTED]"
      io << ", state_exited_event_details="
      io << "[REDACTED]"
      io << ", map_run_started_event_details="
      @map_run_started_event_details.inspect(io)
      io << ", map_run_failed_event_details="
      io << "[REDACTED]"
      io << ", map_run_redriven_event_details="
      @map_run_redriven_event_details.inspect(io)
      io << ", evaluation_failed_event_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides details about input or output in an execution history event.
  class HistoryEventExecutionDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether input or output was truncated in the response.
    # Always `false` for API calls. In CloudWatch logs, the value will be
    # true if the data is truncated due to size limits.
    member truncated : ::Bool, "truncated", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::HistoryEventType, HistoryEventType,
    {ActivityFailed, "ActivityFailed", ""},
    {ActivityScheduled, "ActivityScheduled", ""},
    {ActivityScheduleFailed, "ActivityScheduleFailed", ""},
    {ActivityStarted, "ActivityStarted", ""},
    {ActivitySucceeded, "ActivitySucceeded", ""},
    {ActivityTimedOut, "ActivityTimedOut", ""},
    {ChoiceStateEntered, "ChoiceStateEntered", ""},
    {ChoiceStateExited, "ChoiceStateExited", ""},
    {ExecutionAborted, "ExecutionAborted", ""},
    {ExecutionFailed, "ExecutionFailed", ""},
    {ExecutionStarted, "ExecutionStarted", ""},
    {ExecutionSucceeded, "ExecutionSucceeded", ""},
    {ExecutionTimedOut, "ExecutionTimedOut", ""},
    {FailStateEntered, "FailStateEntered", ""},
    {LambdaFunctionFailed, "LambdaFunctionFailed", ""},
    {LambdaFunctionScheduled, "LambdaFunctionScheduled", ""},
    {LambdaFunctionScheduleFailed, "LambdaFunctionScheduleFailed", ""},
    {LambdaFunctionStarted, "LambdaFunctionStarted", ""},
    {LambdaFunctionStartFailed, "LambdaFunctionStartFailed", ""},
    {LambdaFunctionSucceeded, "LambdaFunctionSucceeded", ""},
    {LambdaFunctionTimedOut, "LambdaFunctionTimedOut", ""},
    {MapIterationAborted, "MapIterationAborted", ""},
    {MapIterationFailed, "MapIterationFailed", ""},
    {MapIterationStarted, "MapIterationStarted", ""},
    {MapIterationSucceeded, "MapIterationSucceeded", ""},
    {MapStateAborted, "MapStateAborted", ""},
    {MapStateEntered, "MapStateEntered", ""},
    {MapStateExited, "MapStateExited", ""},
    {MapStateFailed, "MapStateFailed", ""},
    {MapStateStarted, "MapStateStarted", ""},
    {MapStateSucceeded, "MapStateSucceeded", ""},
    {ParallelStateAborted, "ParallelStateAborted", ""},
    {ParallelStateEntered, "ParallelStateEntered", ""},
    {ParallelStateExited, "ParallelStateExited", ""},
    {ParallelStateFailed, "ParallelStateFailed", ""},
    {ParallelStateStarted, "ParallelStateStarted", ""},
    {ParallelStateSucceeded, "ParallelStateSucceeded", ""},
    {PassStateEntered, "PassStateEntered", ""},
    {PassStateExited, "PassStateExited", ""},
    {SucceedStateEntered, "SucceedStateEntered", ""},
    {SucceedStateExited, "SucceedStateExited", ""},
    {TaskFailed, "TaskFailed", ""},
    {TaskScheduled, "TaskScheduled", ""},
    {TaskStarted, "TaskStarted", ""},
    {TaskStartFailed, "TaskStartFailed", ""},
    {TaskStateAborted, "TaskStateAborted", ""},
    {TaskStateEntered, "TaskStateEntered", ""},
    {TaskStateExited, "TaskStateExited", ""},
    {TaskSubmitFailed, "TaskSubmitFailed", ""},
    {TaskSubmitted, "TaskSubmitted", ""},
    {TaskSucceeded, "TaskSucceeded", ""},
    {TaskTimedOut, "TaskTimedOut", ""},
    {WaitStateAborted, "WaitStateAborted", ""},
    {WaitStateEntered, "WaitStateEntered", ""},
    {WaitStateExited, "WaitStateExited", ""},
    {MapRunAborted, "MapRunAborted", ""},
    {MapRunFailed, "MapRunFailed", ""},
    {MapRunStarted, "MapRunStarted", ""},
    {MapRunSucceeded, "MapRunSucceeded", ""},
    {ExecutionRedriven, "ExecutionRedriven", ""},
    {MapRunRedriven, "MapRunRedriven", ""},
    {EvaluationFailed, "EvaluationFailed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SFN::IncludedData, IncludedData,
    {AllData, "ALL_DATA", ""},
    {MetadataOnly, "METADATA_ONLY", ""},
  )

  # Contains additional details about the state's execution, including its
  # input and output data processing flow, and HTTP request and response
  # information.
  class InspectionData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The raw state input.
    member input : ::String, "input"

    # The input after Step Functions applies an Arguments filter. This event
    # will only be present when QueryLanguage for the state machine or
    # individual states is set to JSONata. For more info, see [Transforming
    # data with Step
    # Functions](https://docs.aws.amazon.com/step-functions/latest/dg/data-transform.html).
    member after_arguments : ::String, "afterArguments"

    # The input after Step Functions applies the
    # [InputPath](https://docs.aws.amazon.com/step-functions/latest/dg/input-output-inputpath-params.html#input-output-inputpath)
    # filter. Not populated when QueryLanguage is JSONata.
    member after_input_path : ::String, "afterInputPath"

    # The effective input after Step Functions applies the
    # [Parameters](https://docs.aws.amazon.com/step-functions/latest/dg/input-output-inputpath-params.html#input-output-parameters)
    # filter. Not populated when QueryLanguage is JSONata.
    member after_parameters : ::String, "afterParameters"

    # The state's raw result.
    member result : ::String, "result"

    # The effective result after Step Functions applies the
    # [ResultSelector](https://docs.aws.amazon.com/step-functions/latest/dg/input-output-inputpath-params.html#input-output-resultselector)
    # filter. Not populated when QueryLanguage is JSONata.
    member after_result_selector : ::String, "afterResultSelector"

    # The effective result combined with the raw state input after Step
    # Functions applies the
    # [ResultPath](https://docs.aws.amazon.com/step-functions/latest/dg/input-output-resultpath.html)
    # filter. Not populated when QueryLanguage is JSONata.
    member after_result_path : ::String, "afterResultPath"

    # The raw HTTP request that is sent when you test an HTTP Task.
    member request : AWS::SFN::InspectionDataRequest, "request"

    # The raw HTTP response that is returned when you test an HTTP Task.
    member response : AWS::SFN::InspectionDataResponse, "response"

    # JSON string that contains the set of workflow variables after
    # execution of the state. The set will include variables assigned in the
    # state and variables set up as test state input.
    member variables : ::String, "variables"

    # An object containing data about a handled exception in the tested
    # state.
    member error_details : AWS::SFN::InspectionErrorDetails, "errorDetails"

    # The effective input after the ItemsPath filter is applied. Not
    # populated when the QueryLanguage is JSONata.
    member after_items_path : ::String, "afterItemsPath"

    # An array containing the inputs for each Map iteration, transformed by
    # the ItemSelector specified in a Map state.
    member after_item_selector : ::String, "afterItemSelector"

    # The effective input after the ItemBatcher filter is applied in a Map
    # state.
    member after_item_batcher : ::String, "afterItemBatcher"

    # The effective input after the ItemsPointer filter is applied in a Map
    # state.
    member after_items_pointer : ::String, "afterItemsPointer"

    # The tolerated failure threshold for a Map state as defined in number
    # of Map state iterations.
    member tolerated_failure_count : ::Int32, "toleratedFailureCount"

    # The tolerated failure threshold for a Map state as defined in
    # percentage of Map state iterations.
    member tolerated_failure_percentage : ::Float32, "toleratedFailurePercentage", converter: AWS::JSON::Float32Converter

    # The max concurrency of the Map state.
    member max_concurrency : ::Int32, "maxConcurrency"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input="
      io << "[REDACTED]"
      io << ", after_arguments="
      io << "[REDACTED]"
      io << ", after_input_path="
      io << "[REDACTED]"
      io << ", after_parameters="
      io << "[REDACTED]"
      io << ", result="
      io << "[REDACTED]"
      io << ", after_result_selector="
      io << "[REDACTED]"
      io << ", after_result_path="
      io << "[REDACTED]"
      io << ", request="
      io << "[REDACTED]"
      io << ", response="
      io << "[REDACTED]"
      io << ", variables="
      io << "[REDACTED]"
      io << ", error_details="
      io << "[REDACTED]"
      io << ", after_items_path="
      io << "[REDACTED]"
      io << ", after_item_selector="
      io << "[REDACTED]"
      io << ", after_item_batcher="
      io << "[REDACTED]"
      io << ", after_items_pointer="
      io << "[REDACTED]"
      io << ", tolerated_failure_count="
      io << "[REDACTED]"
      io << ", tolerated_failure_percentage="
      io << "[REDACTED]"
      io << ", max_concurrency="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains additional details about the state's execution, including its
  # input and output data processing flow, and HTTP request information.
  class InspectionDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The protocol used to make the HTTP request.
    member protocol : ::String, "protocol"

    # The HTTP method used for the HTTP request.
    member method : ::String, "method"

    # The API endpoint used for the HTTP request.
    member url : ::String, "url"

    # The request headers associated with the HTTP request.
    member headers : ::String, "headers"

    # The request body for the HTTP request.
    member body : ::String, "body"

    define_shape_methods
  end

  # Contains additional details about the state's execution, including its
  # input and output data processing flow, and HTTP response information.
  # The `inspectionLevel` request parameter specifies which details are
  # returned.
  class InspectionDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The protocol used to return the HTTP response.
    member protocol : ::String, "protocol"

    # The HTTP response status code for the HTTP response.
    member status_code : ::String, "statusCode"

    # The message associated with the HTTP status code.
    member status_message : ::String, "statusMessage"

    # The response headers associated with the HTTP response.
    member headers : ::String, "headers"

    # The HTTP response returned.
    member body : ::String, "body"

    define_shape_methods
  end

  # An object containing data about a handled exception in the tested state.
  class InspectionErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The array index of the Catch which handled the exception.
    member catch_index : ::Int32, "catchIndex"

    # The array index of the Retry which handled the exception.
    member retry_index : ::Int32, "retryIndex"

    # The duration in seconds of the backoff for a retry on a failed state
    # invocation.
    member retry_backoff_interval_seconds : ::Int32, "retryBackoffIntervalSeconds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catch_index="
      io << "[REDACTED]"
      io << ", retry_index="
      io << "[REDACTED]"
      io << ", retry_backoff_interval_seconds="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::InspectionLevel, InspectionLevel,
    {Info, "INFO", ""},
    {Debug, "DEBUG", ""},
    {Trace, "TRACE", ""},
  )

  struct InvalidArnPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided Amazon Resource Name (ARN) is not valid.
  class InvalidArn < ServiceError
    json_error InvalidArnPayload, message: message, message_key: "message"
  end

  struct InvalidDefinitionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided Amazon States Language definition is not valid.
  class InvalidDefinition < ServiceError
    json_error InvalidDefinitionPayload, message: message, message_key: "message"
  end

  struct InvalidEncryptionConfigurationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Received when `encryptionConfiguration` is specified but various
  # conditions exist which make the configuration invalid. For example, if
  # `type` is set to `CUSTOMER_MANAGED_KMS_KEY`, but `kmsKeyId` is null, or
  # `kmsDataKeyReusePeriodSeconds` is not between 60 and 900, or the KMS key
  # is not symmetric or inactive.
  class InvalidEncryptionConfiguration < ServiceError
    json_error InvalidEncryptionConfigurationPayload, message: message, message_key: "message"
  end

  struct InvalidExecutionInputPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided JSON input data is not valid.
  class InvalidExecutionInput < ServiceError
    json_error InvalidExecutionInputPayload, message: message, message_key: "message"
  end

  struct InvalidLoggingConfigurationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Configuration is not valid.
  class InvalidLoggingConfiguration < ServiceError
    json_error InvalidLoggingConfigurationPayload, message: message, message_key: "message"
  end

  struct InvalidNamePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided name is not valid.
  class InvalidName < ServiceError
    json_error InvalidNamePayload, message: message, message_key: "message"
  end

  struct InvalidOutputPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided JSON output data is not valid.
  class InvalidOutput < ServiceError
    json_error InvalidOutputPayload, message: message, message_key: "message"
  end

  struct InvalidTokenPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided token is not valid.
  class InvalidToken < ServiceError
    json_error InvalidTokenPayload, message: message, message_key: "message"
  end

  struct InvalidTracingConfigurationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your `tracingConfiguration` key does not match, or `enabled` has not
  # been set to `true` or `false`.
  class InvalidTracingConfiguration < ServiceError
    json_error InvalidTracingConfigurationPayload, message: message, message_key: "message"
  end

  struct KmsAccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Either your KMS key policy or API caller does not have the required
  # permissions.
  class KmsAccessDeniedException < ServiceError
    json_error KmsAccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct KmsInvalidStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Current status of the KMS; key. For example: `DISABLED`,
    # `PENDING_DELETION`, `PENDING_IMPORT`, `UNAVAILABLE`, `CREATING`.
    member kms_key_state : (AWS::SFN::KmsKeyState | ::String), "kmsKeyState", converter: AWS::SFN::Converters::KmsKeyState

    member message : ::String, "message"

    define_shape_methods
  end

  # The KMS key is not in valid state, for example: Disabled or Deleted.
  class KmsInvalidStateException < ServiceError
    json_error KmsInvalidStateExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::KmsKeyState, KmsKeyState,
    {Disabled, "DISABLED", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
    {PendingImport, "PENDING_IMPORT", ""},
    {Unavailable, "UNAVAILABLE", ""},
    {Creating, "CREATING", ""},
  )

  struct KmsThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Received when KMS returns `ThrottlingException` for a KMS call that Step
  # Functions makes on behalf of the caller.
  class KmsThrottlingException < ServiceError
    json_error KmsThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Contains details about a Lambda function that failed during an
  # execution.
  class LambdaFunctionFailedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about a failed Lambda function schedule event that
  # occurred during an execution.
  class LambdaFunctionScheduleFailedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about a Lambda function scheduled during an execution.
  class LambdaFunctionScheduledEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the scheduled Lambda function.
    member resource : ::String, "resource", required: true

    # The JSON data input to the Lambda function. Length constraints apply
    # to the payload size, and are expressed as bytes in UTF-8 encoding.
    member input : ::String, "input"

    # Contains details about input for an execution history event.
    member input_details : AWS::SFN::HistoryEventExecutionDataDetails, "inputDetails"

    # The maximum allowed duration of the Lambda function.
    member timeout_in_seconds : ::Int64, "timeoutInSeconds"

    # The credentials that Step Functions uses for the task.
    member task_credentials : AWS::SFN::TaskCredentials, "taskCredentials"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource="
      @resource.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", input_details="
      @input_details.inspect(io)
      io << ", timeout_in_seconds="
      @timeout_in_seconds.inspect(io)
      io << ", task_credentials="
      @task_credentials.inspect(io)
      io << ">"
    end
  end

  # Contains details about a lambda function that failed to start during an
  # execution.
  class LambdaFunctionStartFailedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about a Lambda function that successfully terminated
  # during an execution.
  class LambdaFunctionSucceededEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON data output by the Lambda function. Length constraints apply
    # to the payload size, and are expressed as bytes in UTF-8 encoding.
    member output : ::String, "output"

    # Contains details about the output of an execution history event.
    member output_details : AWS::SFN::HistoryEventExecutionDataDetails, "outputDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " output="
      io << "[REDACTED]"
      io << ", output_details="
      @output_details.inspect(io)
      io << ">"
    end
  end

  # Contains details about a Lambda function timeout that occurred during an
  # execution.
  class LambdaFunctionTimedOutEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the timeout.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListActivitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results. The default is 100 and
    # the maximum allowed page size is 1000. A value of 0 uses the default.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListActivitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of activities.
    member activities : ::Array(AWS::SFN::ActivityListItem), "activities", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the state machine whose executions
    # is listed.
    #
    # You can specify either a `mapRunArn` or a `stateMachineArn`, but not
    # both.
    #
    # You can also return a list of executions associated with a specific
    # [alias](https://docs.aws.amazon.com/step-functions/latest/dg/concepts-state-machine-alias.html)
    # or
    # [version](https://docs.aws.amazon.com/step-functions/latest/dg/concepts-state-machine-version.html),
    # by specifying an alias ARN or a version ARN in the `stateMachineArn`
    # parameter.
    member state_machine_arn : ::String, "stateMachineArn"

    # If specified, only list the executions whose current execution status
    # matches the given filter.
    #
    # If you provide a `PENDING_REDRIVE` statusFilter, you must specify
    # `mapRunArn`. For more information, see [Child workflow execution
    # redrive
    # behaviour](https://docs.aws.amazon.com/step-functions/latest/dg/redrive-map-run.html#redrive-child-workflow-behavior)
    # in the *Step Functions Developer Guide*.
    #
    # If you provide a stateMachineArn and a `PENDING_REDRIVE` statusFilter,
    # the API returns a validation exception.
    member status_filter : (AWS::SFN::ExecutionStatus | ::String), "statusFilter", converter: AWS::SFN::Converters::ExecutionStatus

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results. The default is 100 and
    # the maximum allowed page size is 1000. A value of 0 uses the default.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    # The Amazon Resource Name (ARN) of the Map Run that started the child
    # workflow executions. If the `mapRunArn` field is specified, a list of
    # all of the child workflow executions started by a Map Run is returned.
    # For more information, see [Examining Map
    # Run](https://docs.aws.amazon.com/step-functions/latest/dg/concepts-examine-map-run.html)
    # in the *Step Functions Developer Guide*.
    #
    # You can specify either a `mapRunArn` or a `stateMachineArn`, but not
    # both.
    member map_run_arn : ::String, "mapRunArn"

    # Sets a filter to list executions based on whether or not they have
    # been redriven.
    #
    # For a Distributed Map, `redriveFilter` sets a filter to list child
    # workflow executions based on whether or not they have been redriven.
    #
    # If you do not provide a `redriveFilter`, Step Functions returns a list
    # of both redriven and non-redriven executions.
    #
    # If you provide a state machine ARN in `redriveFilter`, the API returns
    # a validation exception.
    member redrive_filter : (AWS::SFN::ExecutionRedriveFilter | ::String), "redriveFilter", converter: AWS::SFN::Converters::ExecutionRedriveFilter

    define_shape_methods
  end

  class ListExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of matching executions.
    member executions : ::Array(AWS::SFN::ExecutionListItem), "executions", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMapRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the execution for which the Map Runs
    # must be listed.
    member execution_arn : ::String, "executionArn", required: true

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results. The default is 100 and
    # the maximum allowed page size is 1000. A value of 0 uses the default.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMapRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array that lists information related to a Map Run, such as the
    # Amazon Resource Name (ARN) of the Map Run and the ARN of the state
    # machine that started the Map Run.
    member map_runs : ::Array(AWS::SFN::MapRunListItem), "mapRuns", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStateMachineAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine for which you want
    # to list aliases.
    #
    # If you specify a state machine version ARN, this API returns a list of
    # aliases for that version.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results. The default is 100 and
    # the maximum allowed page size is 1000. A value of 0 uses the default.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListStateMachineAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Aliases for the state machine.
    member state_machine_aliases : ::Array(AWS::SFN::StateMachineAliasListItem), "stateMachineAliases", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStateMachineVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results. The default is 100 and
    # the maximum allowed page size is 1000. A value of 0 uses the default.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListStateMachineVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Versions for the state machine.
    member state_machine_versions : ::Array(AWS::SFN::StateMachineVersionListItem), "stateMachineVersions", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStateMachinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results. The default is 100 and
    # the maximum allowed page size is 1000. A value of 0 uses the default.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStateMachinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member state_machines : ::Array(AWS::SFN::StateMachineListItem), "stateMachines", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken* error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the Step Functions state machine or
    # activity.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of tags associated with the resource.
    member tags : ::Array(AWS::SFN::Tag), "tags"

    define_shape_methods
  end

  class LogDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object describing a CloudWatch log group. For more information, see
    # [AWS::Logs::LogGroup](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-logs-loggroup.html)
    # in the CloudFormation User Guide.
    member cloud_watch_logs_log_group : AWS::SFN::CloudWatchLogsLogGroup, "cloudWatchLogsLogGroup"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::LogLevel, LogLevel,
    {All, "ALL", ""},
    {Error, "ERROR", ""},
    {Fatal, "FATAL", ""},
    {Off, "OFF", ""},
  )

  # The `LoggingConfiguration` data type is used to set CloudWatch Logs
  # options.
  class LoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Defines which category of execution history events are logged.
    member level : (AWS::SFN::LogLevel | ::String), "level", converter: AWS::SFN::Converters::LogLevel

    # Determines whether execution data is included in your log. When set to
    # `false`, data is excluded.
    member include_execution_data : ::Bool, "includeExecutionData", default: false

    # An array of objects that describes where your execution history events
    # will be logged. Limited to size 1. Required, if your log level is not
    # set to `OFF`.
    member destinations : ::Array(AWS::SFN::LogDestination), "destinations"

    define_shape_methods
  end

  # Contains details about an iteration of a Map state.
  class MapIterationEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the iteration’s parent Map state.
    member name : ::String, "name"

    # The index of the array belonging to the Map state iteration.
    member index : ::Int32, "index", default: 0

    define_shape_methods
  end

  # Contains details about all of the child workflow executions started by a
  # Map Run.
  class MapRunExecutionCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of child workflow executions that were started by a
    # Map Run, but haven't started executing yet.
    member pending : ::Int64, "pending", default: 0_i64, required: true

    # **Required.**
    # The total number of child workflow executions that were started by a
    # Map Run and are currently in-progress.
    member running : ::Int64, "running", default: 0_i64, required: true

    # **Required.**
    # The total number of child workflow executions that were started by a
    # Map Run and have completed successfully.
    member succeeded : ::Int64, "succeeded", default: 0_i64, required: true

    # **Required.**
    # The total number of child workflow executions that were started by a
    # Map Run, but have failed.
    member failed : ::Int64, "failed", default: 0_i64, required: true

    # **Required.**
    # The total number of child workflow executions that were started by a
    # Map Run and have timed out.
    member timed_out : ::Int64, "timedOut", default: 0_i64, required: true

    # **Required.**
    # The total number of child workflow executions that were started by a
    # Map Run and were running, but were either stopped by the user or by
    # Step Functions because the Map Run failed.
    member aborted : ::Int64, "aborted", default: 0_i64, required: true

    # **Required.**
    # The total number of child workflow executions that were started by a
    # Map Run.
    member total : ::Int64, "total", default: 0_i64, required: true

    # **Required.**
    # Returns the count of child workflow executions whose results were
    # written by `ResultWriter`. For more information, see
    # [ResultWriter](https://docs.aws.amazon.com/step-functions/latest/dg/input-output-resultwriter.html)
    # in the *Step Functions Developer Guide*.
    member results_written : ::Int64, "resultsWritten", default: 0_i64, required: true

    # The number of `FAILED`, `ABORTED`, or `TIMED_OUT` child workflow
    # executions that cannot be redriven because their execution status is
    # terminal. For example, child workflows with an execution status of
    # `FAILED`, `ABORTED`, or `TIMED_OUT` and a `redriveStatus` of
    # `NOT_REDRIVABLE`.
    member failures_not_redrivable : ::Int64, "failuresNotRedrivable"

    # The number of unsuccessful child workflow executions currently waiting
    # to be redriven. The status of these child workflow executions could be
    # `FAILED`, `ABORTED`, or `TIMED_OUT` in the original execution attempt
    # or a previous redrive attempt.
    member pending_redrive : ::Int64, "pendingRedrive"

    define_shape_methods
  end

  # Contains details about a Map Run failure event that occurred during a
  # state machine execution.
  class MapRunFailedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the Map Run failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about items that were processed in all of the child
  # workflow executions that were started by a Map Run.
  class MapRunItemCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of items to process in child workflow executions that
    # haven't started running yet.
    member pending : ::Int64, "pending", default: 0_i64, required: true

    # **Required.**
    # The total number of items being processed in child workflow executions
    # that are currently in-progress.
    member running : ::Int64, "running", default: 0_i64, required: true

    # **Required.**
    # The total number of items processed in child workflow executions that
    # have completed successfully.
    member succeeded : ::Int64, "succeeded", default: 0_i64, required: true

    # **Required.**
    # The total number of items processed in child workflow executions that
    # have failed.
    member failed : ::Int64, "failed", default: 0_i64, required: true

    # **Required.**
    # The total number of items processed in child workflow executions that
    # have timed out.
    member timed_out : ::Int64, "timedOut", default: 0_i64, required: true

    # **Required.**
    # The total number of items processed in child workflow executions that
    # were either stopped by the user or by Step Functions, because the Map
    # Run failed.
    member aborted : ::Int64, "aborted", default: 0_i64, required: true

    # **Required.**
    # The total number of items processed in all the child workflow
    # executions started by a Map Run.
    member total : ::Int64, "total", default: 0_i64, required: true

    # **Required.**
    # Returns the count of items whose results were written by
    # `ResultWriter`. For more information, see
    # [ResultWriter](https://docs.aws.amazon.com/step-functions/latest/dg/input-output-resultwriter.html)
    # in the *Step Functions Developer Guide*.
    member results_written : ::Int64, "resultsWritten", default: 0_i64, required: true

    # The number of `FAILED`, `ABORTED`, or `TIMED_OUT` items in child
    # workflow executions that cannot be redriven because the execution
    # status of those child workflows is terminal. For example, child
    # workflows with an execution status of `FAILED`, `ABORTED`, or
    # `TIMED_OUT` and a `redriveStatus` of `NOT_REDRIVABLE`.
    member failures_not_redrivable : ::Int64, "failuresNotRedrivable"

    # The number of unsuccessful items in child workflow executions
    # currently waiting to be redriven.
    member pending_redrive : ::Int64, "pendingRedrive"

    define_shape_methods
  end

  # Contains details about a specific Map Run.
  class MapRunListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `executionArn` of the execution from which the Map Run was
    # started.
    member execution_arn : ::String, "executionArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Map Run.
    member map_run_arn : ::String, "mapRunArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the executed state machine.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # **Required.**
    # The date on which the Map Run started.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date on which the Map Run stopped.
    member stop_date : ::Time, "stopDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains details about a Map Run that was redriven.
  class MapRunRedrivenEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a Map Run that was redriven.
    member map_run_arn : ::String, "mapRunArn"

    # The number of times the Map Run has been redriven at this point in the
    # execution's history including this event. The redrive count for a
    # redriven Map Run is always greater than 0.
    member redrive_count : ::Int32, "redriveCount"

    define_shape_methods
  end

  # Contains details about a Map Run that was started during a state machine
  # execution.
  class MapRunStartedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a Map Run that was started.
    member map_run_arn : ::String, "mapRunArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::MapRunStatus, MapRunStatus,
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Aborted, "ABORTED", ""},
  )

  # Details about a Map state that was started.
  class MapStateStartedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The size of the array for Map state iterations.
    member length : ::Int32, "length", default: 0

    define_shape_methods
  end

  struct MissingRequiredParameterPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Request is missing a required parameter. This error occurs if both
  # `definition` and `roleArn` are not specified.
  class MissingRequiredParameter < ServiceError
    json_error MissingRequiredParameterPayload, message: message, message_key: "message"
  end

  # A JSON object that contains a mocked error.
  class MockErrorOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string denoting the error code of the exception thrown when invoking
    # the tested state. This field is required if `mock.errorOutput` is
    # specified.
    member error : ::String, "error"

    # A string containing the cause of the exception thrown when executing
    # the state's logic.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A JSON object that contains a mocked `result` or `errorOutput`.
  class MockInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A JSON string containing the mocked result of the state invocation.
    member result : ::String, "result"

    # The mocked error output when calling TestState. When specified, the
    # mocked response is returned as a JSON object that contains an `error`
    # and `cause` field.
    member error_output : AWS::SFN::MockErrorOutput, "errorOutput"

    # Determines the level of strictness when validating mocked results
    # against their respective API models. Values include:
    #
    # - `STRICT`: All required fields must be present, and all present
    #   fields must conform to the API's schema.
    # - `PRESENT`: All present fields must conform to the API's schema.
    # - `NONE`: No validation is performed.
    #
    # If no value is specified, the default value is `STRICT`.
    member field_validation_mode : (AWS::SFN::MockResponseValidationMode | ::String), "fieldValidationMode", converter: AWS::SFN::Converters::MockResponseValidationMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result="
      io << "[REDACTED]"
      io << ", error_output="
      io << "[REDACTED]"
      io << ", field_validation_mode="
      @field_validation_mode.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::MockResponseValidationMode, MockResponseValidationMode,
    {Strict, "STRICT", ""},
    {Present, "PRESENT", ""},
    {None, "NONE", ""},
  )

  class PublishStateMachineVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # Only publish the state machine version if the current state machine's
    # revision ID matches the specified ID.
    #
    # Use this option to avoid publishing a version if the state machine
    # changed since you last updated it. If the specified revision ID
    # doesn't match the state machine's current revision ID, the API returns
    # `ConflictException`.
    #
    # **Note:**
    #
    # To specify an initial revision ID for a state machine with no revision
    # ID assigned, specify the string `INITIAL` for the `revisionId`
    # parameter. For example, you can specify a `revisionID` of `INITIAL`
    # when you create a state machine using the CreateStateMachine API
    # action.
    member revision_id : ::String, "revisionId"

    # An optional description of the state machine version.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " state_machine_arn="
      @state_machine_arn.inspect(io)
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PublishStateMachineVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date the version was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) (ARN) that identifies the state machine
    # version.
    member state_machine_version_arn : ::String, "stateMachineVersionArn", required: true

    define_shape_methods
  end

  class RedriveExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the execution to be redriven.
    member execution_arn : ::String, "executionArn", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don’t specify a client token, the
    # Amazon Web Services SDK automatically generates a client token and
    # uses it for the request to ensure idempotency. The API will return
    # idempotent responses for the last 10 client tokens used to
    # successfully redrive the execution. These client tokens are valid for
    # up to 15 minutes after they are first used.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RedriveExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date the execution was last redriven.
    member redrive_date : ::Time, "redriveDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  struct ResourceNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # Could not find the referenced resource.
  class ResourceNotFound < ServiceError
    json_error ResourceNotFoundPayload, message: message, message_key: "message"
  end

  # Contains details about the routing configuration of a state machine
  # alias. In a routing configuration, you define an array of objects that
  # specify up to two state machine versions. You also specify the
  # percentage of traffic to be routed to each version.
  class RoutingConfigurationListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies one or two state
    # machine versions defined in the routing configuration.
    #
    # If you specify the ARN of a second version, it must belong to the same
    # state machine as the first version.
    member state_machine_version_arn : ::String, "stateMachineVersionArn", required: true

    # **Required.**
    # The percentage of traffic you want to route to a state machine
    # version. The sum of the weights in the routing configuration must be
    # equal to 100.
    member weight : ::Int32, "weight", default: 0, required: true

    define_shape_methods
  end

  class SendTaskFailureRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The token that represents this task. Task tokens are generated by Step
    # Functions when tasks are assigned to a worker, or in the [context
    # object](https://docs.aws.amazon.com/step-functions/latest/dg/input-output-contextobject.html)
    # when a workflow enters a task state. See
    # GetActivityTaskOutput$taskToken.
    member task_token : ::String, "taskToken", required: true

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_token="
      io << "[REDACTED]"
      io << ", error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SendTaskFailureResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class SendTaskHeartbeatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The token that represents this task. Task tokens are generated by Step
    # Functions when tasks are assigned to a worker, or in the [context
    # object](https://docs.aws.amazon.com/step-functions/latest/dg/input-output-contextobject.html)
    # when a workflow enters a task state. See
    # GetActivityTaskOutput$taskToken.
    member task_token : ::String, "taskToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SendTaskHeartbeatResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class SendTaskSuccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The token that represents this task. Task tokens are generated by Step
    # Functions when tasks are assigned to a worker, or in the [context
    # object](https://docs.aws.amazon.com/step-functions/latest/dg/input-output-contextobject.html)
    # when a workflow enters a task state. See
    # GetActivityTaskOutput$taskToken.
    member task_token : ::String, "taskToken", required: true

    # **Required.**
    # The JSON output of the task. Length constraints apply to the payload
    # size, and are expressed as bytes in UTF-8 encoding.
    member output : ::String, "output", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_token="
      io << "[REDACTED]"
      io << ", output="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SendTaskSuccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  #
  # HTTP Status Code: 402
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class StartExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine to execute.
    #
    # The `stateMachineArn` parameter accepts one of the following inputs:
    #
    # - **An unqualified state machine ARN** – Refers to a state machine
    #   ARN that isn't qualified with a version or alias ARN. The following
    #   is an example of an unqualified state machine ARN.
    #   `arn::states:::stateMachine:` Step Functions doesn't associate state
    #   machine executions that you start with an unqualified ARN with a
    #   version. This is true even if that version uses the same revision
    #   that the execution used.
    # - **A state machine version ARN** – Refers to a version ARN, which
    #   is a combination of state machine ARN and the version number
    #   separated by a colon (:). The following is an example of the ARN for
    #   version 10. `arn::states:::stateMachine::10` Step Functions doesn't
    #   associate executions that you start with a version ARN with any
    #   aliases that point to that version.
    # - **A state machine alias ARN** – Refers to an alias ARN, which is a
    #   combination of state machine ARN and the alias name separated by a
    #   colon (:). The following is an example of the ARN for an alias named
    #   `PROD`. `arn::states:::stateMachine:` Step Functions associates
    #   executions that you start with an alias ARN with that alias and the
    #   state machine version used for that execution.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # Optional name of the execution. For STANDARD workflows, this name must
    # be unique for your Amazon Web Services account, region, and state
    # machine. If a previous execution with the same name exists, you can
    # reuse the name 90 days after it closes. For EXPRESS workflows,
    # execution names can be reused immediately. For more information, see
    # [Limits Related to State Machine
    # Executions](https://docs.aws.amazon.com/step-functions/latest/dg/limits.html#service-limits-state-machine-executions)
    # in the *Step Functions Developer Guide*.
    #
    # If you don't provide a name for the execution, Step Functions
    # automatically generates a universally unique identifier (UUID) as the
    # execution name.
    #
    # A name must *not* contain:
    #
    # - white space
    # - brackets `{ } [ ]`
    # - wildcard characters `? *`
    # - special characters `" # % \ ^ | ~ ` $ & , ; : /`
    # - control characters (`U+0000-001F`, `U+007F-009F`, `U+FFFE-FFFF`)
    # - surrogates (`U+D800-DFFF`)
    # - invalid characters (`U+10FFFF`)
    #
    # To enable logging with CloudWatch Logs, the name should only contain
    # 0-9, A-Z, a-z, - and _.
    member name : ::String, "name"

    # The string that contains the JSON input data for the execution, for
    # example:
    #
    # `"{\"first_name\" : \"Alejandro\"}"`
    #
    # **Note:**
    #
    # If you don't include any JSON input data, you still must include the
    # two braces, for example: `"{}"`
    #
    # Length constraints apply to the payload size, and are expressed as
    # bytes in UTF-8 encoding.
    member input : ::String, "input"

    # Passes the X-Ray trace header. The trace header can also be passed in
    # the request payload.
    #
    # **Note:**
    #
    # For X-Ray traces, all Amazon Web Services services use the
    # `X-Amzn-Trace-Id` header from the HTTP request. Using the header is
    # the preferred mechanism to identify a trace. `StartExecution` and
    # `StartSyncExecution` API operations can also use `traceHeader` from
    # the body of the request payload. If **both** sources are provided,
    # Step Functions will use the **header value** (preferred) over the
    # value in the request body.
    member trace_header : ::String, "traceHeader"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " state_machine_arn="
      @state_machine_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", trace_header="
      @trace_header.inspect(io)
      io << ">"
    end
  end

  class StartExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the execution.
    member execution_arn : ::String, "executionArn", required: true

    # **Required.**
    # The date the execution is started.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class StartSyncExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine to execute.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # The name of the execution.
    member name : ::String, "name"

    # The string that contains the JSON input data for the execution, for
    # example:
    #
    # `"{\"first_name\" : \"Alejandro\"}"`
    #
    # **Note:**
    #
    # If you don't include any JSON input data, you still must include the
    # two braces, for example: `"{}"`
    #
    # Length constraints apply to the payload size, and are expressed as
    # bytes in UTF-8 encoding.
    member input : ::String, "input"

    # Passes the X-Ray trace header. The trace header can also be passed in
    # the request payload.
    #
    # **Note:**
    #
    # For X-Ray traces, all Amazon Web Services services use the
    # `X-Amzn-Trace-Id` header from the HTTP request. Using the header is
    # the preferred mechanism to identify a trace. `StartExecution` and
    # `StartSyncExecution` API operations can also use `traceHeader` from
    # the body of the request payload. If **both** sources are provided,
    # Step Functions will use the **header value** (preferred) over the
    # value in the request body.
    member trace_header : ::String, "traceHeader"

    # If your state machine definition is encrypted with a KMS key, callers
    # must have `kms:Decrypt` permission to decrypt the definition.
    # Alternatively, you can call the API with `includedData =
    # METADATA_ONLY` to get a successful response without the encrypted
    # definition.
    member included_data : (AWS::SFN::IncludedData | ::String), "includedData", converter: AWS::SFN::Converters::IncludedData

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " state_machine_arn="
      @state_machine_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", trace_header="
      @trace_header.inspect(io)
      io << ", included_data="
      @included_data.inspect(io)
      io << ">"
    end
  end

  class StartSyncExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the execution.
    member execution_arn : ::String, "executionArn", required: true

    # **Required.**
    # The date the execution is started.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # If the execution has already ended, the date the execution stopped.
    member stop_date : ::Time, "stopDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the execution.
    member status : (AWS::SFN::SyncExecutionStatus | ::String), "status", converter: AWS::SFN::Converters::SyncExecutionStatus, required: true

    # The Amazon Resource Name (ARN) that identifies the state machine.
    member state_machine_arn : ::String, "stateMachineArn"

    # The name of the execution.
    member name : ::String, "name"

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    # The string that contains the JSON input data of the execution. Length
    # constraints apply to the payload size, and are expressed as bytes in
    # UTF-8 encoding.
    member input : ::String, "input"

    member input_details : AWS::SFN::CloudWatchEventsExecutionDataDetails, "inputDetails"

    # The JSON output data of the execution. Length constraints apply to the
    # payload size, and are expressed as bytes in UTF-8 encoding.
    #
    # **Note:**
    #
    # This field is set only if the execution succeeds. If the execution
    # fails, this field is null.
    member output : ::String, "output"

    member output_details : AWS::SFN::CloudWatchEventsExecutionDataDetails, "outputDetails"

    # The X-Ray trace header that was passed to the execution.
    #
    # **Note:**
    #
    # For X-Ray traces, all Amazon Web Services services use the
    # `X-Amzn-Trace-Id` header from the HTTP request. Using the header is
    # the preferred mechanism to identify a trace. `StartExecution` and
    # `StartSyncExecution` API operations can also use `traceHeader` from
    # the body of the request payload. If **both** sources are provided,
    # Step Functions will use the **header value** (preferred) over the
    # value in the request body.
    member trace_header : ::String, "traceHeader"

    # An object that describes workflow billing details, including billed
    # duration and memory use.
    member billing_details : AWS::SFN::BillingDetails, "billingDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " execution_arn="
      @execution_arn.inspect(io)
      io << ", start_date="
      @start_date.inspect(io)
      io << ", stop_date="
      @stop_date.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", state_machine_arn="
      @state_machine_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ", input="
      io << "[REDACTED]"
      io << ", input_details="
      @input_details.inspect(io)
      io << ", output="
      io << "[REDACTED]"
      io << ", output_details="
      @output_details.inspect(io)
      io << ", trace_header="
      @trace_header.inspect(io)
      io << ", billing_details="
      @billing_details.inspect(io)
      io << ">"
    end
  end

  # Contains details about a state entered during an execution.
  class StateEnteredEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the state.
    member name : ::String, "name", required: true

    # The string that contains the JSON input data for the state. Length
    # constraints apply to the payload size, and are expressed as bytes in
    # UTF-8 encoding.
    member input : ::String, "input"

    # Contains details about the input for an execution history event.
    member input_details : AWS::SFN::HistoryEventExecutionDataDetails, "inputDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", input_details="
      @input_details.inspect(io)
      io << ">"
    end
  end

  # Contains details about an exit from a state during an execution.
  class StateExitedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the state.
    #
    # A name must *not* contain:
    #
    # - white space
    # - brackets `{ } [ ]`
    # - wildcard characters `? *`
    # - special characters `" # % \ ^ | ~ ` $ & , ; : /`
    # - control characters (`U+0000-001F`, `U+007F-009F`, `U+FFFE-FFFF`)
    # - surrogates (`U+D800-DFFF`)
    # - invalid characters (`U+10FFFF`)
    #
    # To enable logging with CloudWatch Logs, the name should only contain
    # 0-9, A-Z, a-z, - and _.
    member name : ::String, "name", required: true

    # The JSON output data of the state. Length constraints apply to the
    # payload size, and are expressed as bytes in UTF-8 encoding.
    member output : ::String, "output"

    # Contains details about the output of an execution history event.
    member output_details : AWS::SFN::HistoryEventExecutionDataDetails, "outputDetails"

    # Map of variable name and value as a serialized JSON representation.
    member assigned_variables : ::Hash(::String, ::String), "assignedVariables"

    # Provides details about input or output in an execution history event.
    member assigned_variables_details : AWS::SFN::AssignedVariablesDetails, "assignedVariablesDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", output="
      io << "[REDACTED]"
      io << ", output_details="
      @output_details.inspect(io)
      io << ", assigned_variables="
      io << "[REDACTED]"
      io << ", assigned_variables_details="
      @assigned_variables_details.inspect(io)
      io << ">"
    end
  end

  # Contains details about a specific state machine alias.
  class StateMachineAliasListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies a state machine alias.
    # The alias ARN is a combination of state machine ARN and the alias name
    # separated by a colon (:). For example, `stateMachineARN:PROD`.
    member state_machine_alias_arn : ::String, "stateMachineAliasArn", required: true

    # **Required.**
    # The creation date of a state machine alias.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  struct StateMachineAlreadyExistsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A state machine with the same name but a different definition or role
  # ARN already exists.
  class StateMachineAlreadyExists < ServiceError
    json_error StateMachineAlreadyExistsPayload, message: message, message_key: "message"
  end

  struct StateMachineDeletingPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified state machine is being deleted.
  class StateMachineDeleting < ServiceError
    json_error StateMachineDeletingPayload, message: message, message_key: "message"
  end

  struct StateMachineDoesNotExistPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified state machine does not exist.
  class StateMachineDoesNotExist < ServiceError
    json_error StateMachineDoesNotExistPayload, message: message, message_key: "message"
  end

  struct StateMachineLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of state machines has been reached. Existing state
  # machines must be deleted before a new state machine can be created.
  class StateMachineLimitExceeded < ServiceError
    json_error StateMachineLimitExceededPayload, message: message, message_key: "message"
  end

  # Contains details about the state machine.
  class StateMachineListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the state machine.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # **Required.**
    # The name of the state machine.
    #
    # A name must *not* contain:
    #
    # - white space
    # - brackets `{ } [ ]`
    # - wildcard characters `? *`
    # - special characters `" # % \ ^ | ~ ` $ & , ; : /`
    # - control characters (`U+0000-001F`, `U+007F-009F`, `U+FFFE-FFFF`)
    # - surrogates (`U+D800-DFFF`)
    # - invalid characters (`U+10FFFF`)
    #
    # To enable logging with CloudWatch Logs, the name should only contain
    # 0-9, A-Z, a-z, - and _.
    member name : ::String, "name", required: true

    # **Required.**
    member type_ : (AWS::SFN::StateMachineType | ::String), "type", converter: AWS::SFN::Converters::StateMachineType, required: true

    # **Required.**
    # The date the state machine is created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::StateMachineStatus, StateMachineStatus,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SFN::StateMachineType, StateMachineType,
    {Standard, "STANDARD", ""},
    {Express, "EXPRESS", ""},
  )

  struct StateMachineTypeNotSupportedPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # State machine type is not supported.
  class StateMachineTypeNotSupported < ServiceError
    json_error StateMachineTypeNotSupportedPayload, message: message, message_key: "message"
  end

  # Contains details about a specific state machine version.
  class StateMachineVersionListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies a state machine
    # version. The version ARN is a combination of state machine ARN and the
    # version number separated by a colon (:). For example,
    # `stateMachineARN:1`.
    member state_machine_version_arn : ::String, "stateMachineVersionArn", required: true

    # **Required.**
    # The creation date of a state machine version.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class StopExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the execution to stop.
    member execution_arn : ::String, "executionArn", required: true

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " execution_arn="
      @execution_arn.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StopExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date the execution is stopped.
    member stop_date : ::Time, "stopDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::SyncExecutionStatus, SyncExecutionStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # Tags are key-value pairs that can be associated with Step Functions
  # state machines and activities.
  #
  # An array of key-value pairs. For more information, see [Using Cost
  # Allocation
  # Tags](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html)
  # in the *Amazon Web Services Billing and Cost Management User Guide*, and
  # [Controlling Access Using IAM
  # Tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_iam-tags.html).
  #
  # Tags may only contain Unicode letters, digits, white space, or these
  # symbols: `_ . : / = + - @`.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of a tag.
    member key : ::String, "key"

    # The value of a tag.
    member value : ::String, "value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the Step Functions state machine or
    # activity.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The list of tags to add to a resource.
    #
    # Tags may only contain Unicode letters, digits, white space, or these
    # symbols: `_ . : / = + - @`.
    member tags : ::Array(AWS::SFN::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains details about the credentials that Step Functions uses for a
  # task.
  class TaskCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of an IAM role that Step Functions assumes for the task. The
    # role can allow cross-account access to resources.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  struct TaskDoesNotExistPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The activity does not exist.
  class TaskDoesNotExist < ServiceError
    json_error TaskDoesNotExistPayload, message: message, message_key: "message"
  end

  # Contains details about a task failure event.
  class TaskFailedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service name of the resource in a task state.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # The action of the resource called by a task state.
    member resource : ::String, "resource", required: true

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_type="
      @resource_type.inspect(io)
      io << ", resource="
      @resource.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about a task scheduled during an execution.
  class TaskScheduledEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service name of the resource in a task state.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # The action of the resource called by a task state.
    member resource : ::String, "resource", required: true

    # **Required.**
    # The region of the scheduled task
    member region : ::String, "region", required: true

    # **Required.**
    # The JSON data passed to the resource referenced in a task state.
    # Length constraints apply to the payload size, and are expressed as
    # bytes in UTF-8 encoding.
    member parameters : ::String, "parameters", required: true

    # The maximum allowed duration of the task.
    member timeout_in_seconds : ::Int64, "timeoutInSeconds"

    # The maximum allowed duration between two heartbeats for the task.
    member heartbeat_in_seconds : ::Int64, "heartbeatInSeconds"

    # The credentials that Step Functions uses for the task.
    member task_credentials : AWS::SFN::TaskCredentials, "taskCredentials"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_type="
      @resource_type.inspect(io)
      io << ", resource="
      @resource.inspect(io)
      io << ", region="
      @region.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", timeout_in_seconds="
      @timeout_in_seconds.inspect(io)
      io << ", heartbeat_in_seconds="
      @heartbeat_in_seconds.inspect(io)
      io << ", task_credentials="
      @task_credentials.inspect(io)
      io << ">"
    end
  end

  # Contains details about a task that failed to start during an execution.
  class TaskStartFailedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service name of the resource in a task state.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # The action of the resource called by a task state.
    member resource : ::String, "resource", required: true

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_type="
      @resource_type.inspect(io)
      io << ", resource="
      @resource.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about the start of a task during an execution.
  class TaskStartedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service name of the resource in a task state.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # The action of the resource called by a task state.
    member resource : ::String, "resource", required: true

    define_shape_methods
  end

  # Contains details about a task that failed to submit during an execution.
  class TaskSubmitFailedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service name of the resource in a task state.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # The action of the resource called by a task state.
    member resource : ::String, "resource", required: true

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_type="
      @resource_type.inspect(io)
      io << ", resource="
      @resource.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about a task submitted to a resource .
  class TaskSubmittedEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service name of the resource in a task state.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # The action of the resource called by a task state.
    member resource : ::String, "resource", required: true

    # The response from a resource when a task has started. Length
    # constraints apply to the payload size, and are expressed as bytes in
    # UTF-8 encoding.
    member output : ::String, "output"

    # Contains details about the output of an execution history event.
    member output_details : AWS::SFN::HistoryEventExecutionDataDetails, "outputDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_type="
      @resource_type.inspect(io)
      io << ", resource="
      @resource.inspect(io)
      io << ", output="
      io << "[REDACTED]"
      io << ", output_details="
      @output_details.inspect(io)
      io << ">"
    end
  end

  # Contains details about the successful completion of a task state.
  class TaskSucceededEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service name of the resource in a task state.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # The action of the resource called by a task state.
    member resource : ::String, "resource", required: true

    # The full JSON response from a resource when a task has succeeded. This
    # response becomes the output of the related task. Length constraints
    # apply to the payload size, and are expressed as bytes in UTF-8
    # encoding.
    member output : ::String, "output"

    # Contains details about the output of an execution history event.
    member output_details : AWS::SFN::HistoryEventExecutionDataDetails, "outputDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_type="
      @resource_type.inspect(io)
      io << ", resource="
      @resource.inspect(io)
      io << ", output="
      io << "[REDACTED]"
      io << ", output_details="
      @output_details.inspect(io)
      io << ">"
    end
  end

  struct TaskTimedOutPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The task token has either expired or the task associated with the token
  # has already been closed.
  class TaskTimedOut < ServiceError
    json_error TaskTimedOutPayload, message: message, message_key: "message"
  end

  # Contains details about a resource timeout that occurred during an
  # execution.
  class TaskTimedOutEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service name of the resource in a task state.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # The action of the resource called by a task state.
    member resource : ::String, "resource", required: true

    # The error code of the failure.
    member error : ::String, "error"

    # A more detailed explanation of the cause of the failure.
    member cause : ::String, "cause"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_type="
      @resource_type.inspect(io)
      io << ", resource="
      @resource.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::TestExecutionStatus, TestExecutionStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Retriable, "RETRIABLE", ""},
    {CaughtError, "CAUGHT_ERROR", ""},
  )

  # Contains configurations for the tested state.
  class TestStateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of retry attempts that have occurred for the state's Retry
    # that applies to the mocked error.
    member retrier_retry_count : ::Int32, "retrierRetryCount"

    # The name of the state from which an error originates when an error is
    # mocked for a Map or Parallel state.
    member error_caused_by_state : ::String, "errorCausedByState"

    # The number of Map state iterations that failed during the Map state
    # invocation.
    member map_iteration_failure_count : ::Int32, "mapIterationFailureCount"

    # The data read by ItemReader in Distributed Map states as found in its
    # original source.
    member map_item_reader_data : ::String, "mapItemReaderData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrier_retry_count="
      @retrier_retry_count.inspect(io)
      io << ", error_caused_by_state="
      io << "[REDACTED]"
      io << ", map_iteration_failure_count="
      @map_iteration_failure_count.inspect(io)
      io << ", map_item_reader_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TestStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon States
    # Language](https://docs.aws.amazon.com/step-functions/latest/dg/concepts-amazon-states-language.html)
    # (ASL) definition of the state or state machine.
    member definition : ::String, "definition", required: true

    # The Amazon Resource Name (ARN) of the execution role with the required
    # IAM permissions for the state.
    member role_arn : ::String, "roleArn"

    # A string that contains the JSON input data for the state.
    member input : ::String, "input"

    # Determines the values to return when a state is tested. You can
    # specify one of the following types:
    #
    # - `INFO`: Shows the final state output. By default, Step Functions
    #   sets `inspectionLevel` to `INFO` if you don't specify a level.
    # - `DEBUG`: Shows the final state output along with the input and
    #   output data processing result.
    # - `TRACE`: Shows the HTTP request and response for an HTTP Task. This
    #   level also shows the final state output along with the input and
    #   output data processing result.
    #
    # Each of these levels also provide information about the status of the
    # state execution and the next state to transition to.
    member inspection_level : (AWS::SFN::InspectionLevel | ::String), "inspectionLevel", converter: AWS::SFN::Converters::InspectionLevel

    # Specifies whether or not to include secret information in the test
    # result. For HTTP Tasks, a secret includes the data that an EventBridge
    # connection adds to modify the HTTP request headers, query parameters,
    # and body. Step Functions doesn't omit any information included in the
    # state definition or the HTTP response.
    #
    # If you set `revealSecrets` to `true`, you must make sure that the IAM
    # user that calls the `TestState` API has permission for the
    # `states:RevealSecrets` action. For an example of IAM policy that sets
    # the `states:RevealSecrets` permission, see [IAM permissions to test a
    # state](https://docs.aws.amazon.com/step-functions/latest/dg/test-state-isolation.html#test-state-permissions).
    # Without this permission, Step Functions throws an access denied error.
    #
    # By default, `revealSecrets` is set to `false`.
    member reveal_secrets : ::Bool, "revealSecrets"

    # JSON object literal that sets variables used in the state under test.
    # Object keys are the variable names and values are the variable values.
    member variables : ::String, "variables"

    # Denotes the particular state within a state machine definition to be
    # tested. If this field is specified, the `definition` must contain a
    # fully-formed state machine definition.
    member state_name : ::String, "stateName"

    # Defines a mocked result or error for the state under test.
    #
    # A mock can only be specified for Task, Map, or Parallel states. If it
    # is specified for another state type, an exception will be thrown.
    member mock : AWS::SFN::MockInput, "mock"

    # A JSON string representing a valid Context object for the state under
    # test. This field may only be specified if a mock is specified in the
    # same request.
    member context : ::String, "context"

    # Contains configurations for the state under test.
    member state_configuration : AWS::SFN::TestStateConfiguration, "stateConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " definition="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", inspection_level="
      @inspection_level.inspect(io)
      io << ", reveal_secrets="
      @reveal_secrets.inspect(io)
      io << ", variables="
      io << "[REDACTED]"
      io << ", state_name="
      io << "[REDACTED]"
      io << ", mock="
      io << "[REDACTED]"
      io << ", context="
      io << "[REDACTED]"
      io << ", state_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TestStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON output data of the state. Length constraints apply to the
    # payload size, and are expressed as bytes in UTF-8 encoding.
    member output : ::String, "output"

    # The error returned when the execution of a state fails.
    member error : ::String, "error"

    # A detailed explanation of the cause for the error when the execution
    # of a state fails.
    member cause : ::String, "cause"

    # Returns additional details about the state's execution, including its
    # input and output data processing flow, and HTTP request and response
    # information. The `inspectionLevel` request parameter specifies which
    # details are returned.
    member inspection_data : AWS::SFN::InspectionData, "inspectionData"

    # The name of the next state to transition to. If you haven't defined a
    # next state in your definition or if the execution of the state fails,
    # this field doesn't contain a value.
    member next_state : ::String, "nextState"

    # The execution status of the state.
    member status : (AWS::SFN::TestExecutionStatus | ::String), "status", converter: AWS::SFN::Converters::TestExecutionStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " output="
      io << "[REDACTED]"
      io << ", error="
      io << "[REDACTED]"
      io << ", cause="
      io << "[REDACTED]"
      io << ", inspection_data="
      io << "[REDACTED]"
      io << ", next_state="
      @next_state.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  struct TooManyTagsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # You've exceeded the number of tags allowed for a resource. See the
  # [Limits
  # Topic](https://docs.aws.amazon.com/step-functions/latest/dg/limits.html)
  # in the Step Functions Developer Guide.
  class TooManyTags < ServiceError
    json_error TooManyTagsPayload, message: message, message_key: "message"
  end

  # Selects whether or not the state machine's X-Ray tracing is enabled.
  # Default is `false`
  class TracingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When set to `true`, X-Ray tracing is enabled.
    member enabled : ::Bool, "enabled", default: false

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the Step Functions state machine or
    # activity.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The list of tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMapRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of a Map Run.
    member map_run_arn : ::String, "mapRunArn", required: true

    # The maximum number of child workflow executions that can be specified
    # to run in parallel for the Map Run at the same time.
    member max_concurrency : ::Int32, "maxConcurrency"

    # The maximum percentage of failed items before the Map Run fails.
    member tolerated_failure_percentage : ::Float32, "toleratedFailurePercentage", converter: AWS::JSON::Float32Converter

    # The maximum number of failed items before the Map Run fails.
    member tolerated_failure_count : ::Int64, "toleratedFailureCount"

    define_shape_methods
  end

  class UpdateMapRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateStateMachineAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine alias.
    member state_machine_alias_arn : ::String, "stateMachineAliasArn", required: true

    # A description of the state machine alias.
    member description : ::String, "description"

    # The routing configuration of the state machine alias.
    #
    # An array of `RoutingConfig` objects that specifies up to two state
    # machine versions that the alias starts executions for.
    member routing_configuration : ::Array(AWS::SFN::RoutingConfigurationListItem), "routingConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " state_machine_alias_arn="
      @state_machine_alias_arn.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", routing_configuration="
      @routing_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateStateMachineAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time the state machine alias was updated.
    member update_date : ::Time, "updateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class UpdateStateMachineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the state machine.
    member state_machine_arn : ::String, "stateMachineArn", required: true

    # The Amazon States Language definition of the state machine. See
    # [Amazon States
    # Language](https://docs.aws.amazon.com/step-functions/latest/dg/concepts-amazon-states-language.html).
    member definition : ::String, "definition"

    # The Amazon Resource Name (ARN) of the IAM role of the state machine.
    member role_arn : ::String, "roleArn"

    # Use the `LoggingConfiguration` data type to set CloudWatch Logs
    # options.
    member logging_configuration : AWS::SFN::LoggingConfiguration, "loggingConfiguration"

    # Selects whether X-Ray tracing is enabled.
    member tracing_configuration : AWS::SFN::TracingConfiguration, "tracingConfiguration"

    # Specifies whether the state machine version is published. The default
    # is `false`. To publish a version after updating the state machine, set
    # `publish` to `true`.
    member publish : ::Bool, "publish"

    # An optional description of the state machine version to publish.
    #
    # You can only specify the `versionDescription` parameter if you've set
    # `publish` to `true`.
    member version_description : ::String, "versionDescription"

    # Settings to configure server-side encryption.
    member encryption_configuration : AWS::SFN::EncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " state_machine_arn="
      @state_machine_arn.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", logging_configuration="
      @logging_configuration.inspect(io)
      io << ", tracing_configuration="
      @tracing_configuration.inspect(io)
      io << ", publish="
      @publish.inspect(io)
      io << ", version_description="
      io << "[REDACTED]"
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateStateMachineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time the state machine was updated.
    member update_date : ::Time, "updateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The revision identifier for the updated state machine.
    member revision_id : ::String, "revisionId"

    # The Amazon Resource Name (ARN) of the published state machine version.
    #
    # If the `publish` parameter isn't set to `true`, this field returns
    # null.
    member state_machine_version_arn : ::String, "stateMachineVersionArn"

    define_shape_methods
  end

  # Describes potential issues found during state machine validation. Rather
  # than raise an exception, validation will return a list of **diagnostic
  # elements** containing diagnostic information.
  #
  # **Note:**
  #
  # The
  # [ValidateStateMachineDefinitionlAPI](https://docs.aws.amazon.com/step-functions/latest/apireference/API_ValidateStateMachineDefinition.html)
  # might add new diagnostics in the future, adjust diagnostic codes, or
  # change the message wording. Your automated processes should only rely on
  # the value of the **result** field value (OK, FAIL). Do **not** rely on
  # the exact order, count, or wording of diagnostic messages.
  #
  # **List of warning codes**
  #
  # NO_DOLLAR
  #
  # No `.$` on a field that appears to be a JSONPath or Intrinsic Function.
  #
  # NO_PATH
  #
  # Field value looks like a path, but field name does not end with 'Path'.
  #
  # PASS_RESULT_IS_STATIC
  #
  # Attempt to use a path in the result of a pass state.
  #
  # **List of error codes**
  #
  # INVALID_JSON_DESCRIPTION
  #
  # JSON syntax problem found.
  #
  # MISSING_DESCRIPTION
  #
  # Received a null or empty workflow input.
  #
  # SCHEMA_VALIDATION_FAILED
  #
  # Schema validation reported errors.
  #
  # INVALID_RESOURCE
  #
  # The value of a Task-state resource field is invalid.
  #
  # MISSING_END_STATE
  #
  # The workflow does not have a terminal state.
  #
  # DUPLICATE_STATE_NAME
  #
  # The same state name appears more than once.
  #
  # INVALID_STATE_NAME
  #
  # The state name does not follow the naming convention.
  #
  # STATE_MACHINE_NAME_EMPTY
  #
  # The state machine name has not been specified.
  #
  # STATE_MACHINE_NAME_INVALID
  #
  # The state machine name does not follow the naming convention.
  #
  # STATE_MACHINE_NAME_TOO_LONG
  #
  # The state name exceeds the allowed length.
  #
  # STATE_MACHINE_NAME_ALREADY_EXISTS
  #
  # The state name already exists.
  #
  # DUPLICATE_LABEL_NAME
  #
  # A label name appears more than once.
  #
  # INVALID_LABEL_NAME
  #
  # You have provided an invalid label name.
  #
  # MISSING_TRANSITION_TARGET
  #
  # The value of "Next" field doesn't match a known state name.
  #
  # TOO_DEEPLY_NESTED
  #
  # The states are too deeply nested.
  class ValidateStateMachineDefinitionDiagnostic
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A value of `ERROR` means that you cannot create or update a state
    # machine with this definition.
    #
    # `WARNING` level diagnostics alert you to potential issues, but they
    # will not prevent you from creating or updating your state machine.
    member severity : (AWS::SFN::ValidateStateMachineDefinitionSeverity | ::String), "severity", converter: AWS::SFN::Converters::ValidateStateMachineDefinitionSeverity, required: true

    # **Required.**
    # Identifying code for the diagnostic.
    member code : ::String, "code", required: true

    # **Required.**
    # Message describing the diagnostic condition.
    member message : ::String, "message", required: true

    # Location of the issue in the state machine, if available.
    #
    # For errors specific to a field, the location could be in the format:
    # `/States//`, for example: `/States/FailState/ErrorPath`.
    member location : ::String, "location"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " severity="
      @severity.inspect(io)
      io << ", code="
      io << "[REDACTED]"
      io << ", message="
      io << "[REDACTED]"
      io << ", location="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ValidateStateMachineDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon States Language definition of the state machine. For more
    # information, see [Amazon States
    # Language](https://docs.aws.amazon.com/step-functions/latest/dg/concepts-amazon-states-language.html)
    # (ASL).
    member definition : ::String, "definition", required: true

    # The target type of state machine for this definition. The default is
    # `STANDARD`.
    member type_ : (AWS::SFN::StateMachineType | ::String), "type", converter: AWS::SFN::Converters::StateMachineType

    # Minimum level of diagnostics to return. `ERROR` returns only `ERROR`
    # diagnostics, whereas `WARNING` returns both `WARNING` and `ERROR`
    # diagnostics. The default is `ERROR`.
    member severity : (AWS::SFN::ValidateStateMachineDefinitionSeverity | ::String), "severity", converter: AWS::SFN::Converters::ValidateStateMachineDefinitionSeverity

    # The maximum number of diagnostics that are returned per call. The
    # default and maximum value is 100. Setting the value to 0 will also use
    # the default of 100.
    #
    # If the number of diagnostics returned in the response exceeds
    # `maxResults`, the value of the `truncated` field in the response will
    # be set to `true`.
    member max_results : ::Int32, "maxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " definition="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", severity="
      @severity.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class ValidateStateMachineDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The result value will be `OK` when no syntax errors are found, or
    # `FAIL` if the workflow definition does not pass verification.
    member result : (AWS::SFN::ValidateStateMachineDefinitionResultCode | ::String), "result", converter: AWS::SFN::Converters::ValidateStateMachineDefinitionResultCode, required: true

    # **Required.**
    # An array of diagnostic errors and warnings found during validation of
    # the state machine definition. Since **warnings** do not prevent
    # deploying your workflow definition, the **result** value could be `OK`
    # even when warning diagnostics are present in the response.
    member diagnostics : ::Array(AWS::SFN::ValidateStateMachineDefinitionDiagnostic), "diagnostics", required: true

    # The result value will be `true` if the number of diagnostics found in
    # the workflow definition exceeds `maxResults`. When all diagnostics
    # results are returned, the value will be `false`.
    member truncated : ::Bool, "truncated"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result="
      @result.inspect(io)
      io << ", diagnostics="
      io << "[REDACTED]"
      io << ", truncated="
      @truncated.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::ValidateStateMachineDefinitionResultCode, ValidateStateMachineDefinitionResultCode,
    {Ok, "OK", ""},
    {Fail, "FAIL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SFN::ValidateStateMachineDefinitionSeverity, ValidateStateMachineDefinitionSeverity,
    {Error, "ERROR", ""},
    {Warning, "WARNING", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The input does not satisfy the constraints specified by an Amazon Web
    # Services service.
    member reason : (AWS::SFN::ValidationExceptionReason | ::String), "reason", converter: AWS::SFN::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # The input does not satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SFN::ValidationExceptionReason, ValidationExceptionReason,
    {ApiDoesNotSupportLabeledArns, "API_DOES_NOT_SUPPORT_LABELED_ARNS", ""},
    {MissingRequiredParameter, "MISSING_REQUIRED_PARAMETER", ""},
    {CannotUpdateCompletedMapRun, "CANNOT_UPDATE_COMPLETED_MAP_RUN", ""},
    {InvalidRoutingConfiguration, "INVALID_ROUTING_CONFIGURATION", ""},
  )
end
