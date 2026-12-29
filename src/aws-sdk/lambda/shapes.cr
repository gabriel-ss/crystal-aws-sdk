require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Lambda
  # The accelerator resource settings for a Lambda execution environment,
  # including the amount of accelerator memory to allocate. To use an
  # accelerator, the function must also have a capacity provider
  # configuration (`CapacityProviderConfig`) for Lambda Managed Instances.
  class AcceleratorConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum amount of memory (in GB) of each accelerator device
    # exposed to the execution environment. Lambda might allocate more,
    # depending on the accelerator instance types available. Valid values:
    # 3, 6, 12, 16, 24, 48.
    member accelerator_memory_size : ::Int32, "AcceleratorMemorySize", required: true

    define_shape_methods
  end

  # Limits that are related to concurrency and storage. All file and storage
  # sizes are in bytes.
  class AccountLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of storage space that you can use for all deployment
    # packages and layer archives.
    member total_code_size : ::Int64, "TotalCodeSize", default: 0_i64

    # The maximum size of a function's deployment package and layers when
    # they're extracted.
    member code_size_unzipped : ::Int64, "CodeSizeUnzipped", default: 0_i64

    # The maximum size of a deployment package when it's uploaded directly
    # to Lambda. Use Amazon S3 for larger files.
    member code_size_zipped : ::Int64, "CodeSizeZipped", default: 0_i64

    # The maximum number of simultaneous function executions.
    member concurrent_executions : ::Int32, "ConcurrentExecutions", default: 0

    # The maximum number of simultaneous function executions, minus the
    # capacity that's reserved for individual functions with
    # PutFunctionConcurrency.
    member unreserved_concurrent_executions : ::Int32, "UnreservedConcurrentExecutions"

    define_shape_methods
  end

  # The number of functions and amount of storage in use.
  class AccountUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of storage space, in bytes, that's being used by deployment
    # packages and layer archives.
    member total_code_size : ::Int64, "TotalCodeSize", default: 0_i64

    # The number of Lambda functions.
    member function_count : ::Int64, "FunctionCount", default: 0_i64

    define_shape_methods
  end

  class AddLayerVersionPermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the layer. If you specify
    # only the layer name, it is limited to 140 characters in length.
    member layer_name : ::String, "LayerName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayerName"}

    # **Required.**
    # The version number.
    member version_number : ::Int64, "VersionNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionNumber"}

    # **Required.**
    # An identifier that distinguishes the policy from others on the same
    # layer version.
    member statement_id : ::String, "StatementId", required: true

    # **Required.**
    # The API action that grants access to the layer. For example,
    # `lambda:GetLayerVersion`.
    member action : ::String, "Action", required: true

    # **Required.**
    # An account ID, or `*` to grant layer usage permission to all accounts
    # in an organization, or all Amazon Web Services accounts (if
    # `organizationId` is not specified). For the last case, make sure that
    # you really do want all Amazon Web Services accounts to have usage
    # permission to this layer.
    member principal : ::String, "Principal", required: true

    # With the principal set to `*`, grant permission to all accounts in the
    # specified organization.
    member organization_id : ::String, "OrganizationId"

    # Only update the policy if the revision ID matches the ID specified.
    # Use this option to avoid modifying a policy that has changed since you
    # last read it.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, http: {location: :query, wire: "RevisionId"}

    define_shape_methods
  end

  class AddLayerVersionPermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The permission statement.
    member statement : ::String, "Statement"

    # A unique identifier for the current revision of the policy.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  class AddPermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function, version, or alias.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function` (name-only), `my-function:v1`
    #   (with alias).
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # You can append a version number or alias to any of the formats. The
    # length constraint applies only to the full ARN. If you specify only
    # the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # A statement identifier that differentiates the statement from others
    # in the same policy.
    member statement_id : ::String, "StatementId", required: true

    # **Required.**
    # The action that the principal can use on the function. For example,
    # `lambda:InvokeFunction` or `lambda:GetFunction`.
    member action : ::String, "Action", required: true

    # **Required.**
    # The Amazon Web Services service, Amazon Web Services account, IAM
    # user, or IAM role that invokes the function. If you specify a service,
    # use `SourceArn` or `SourceAccount` to limit who can invoke the
    # function through that service.
    member principal : ::String, "Principal", required: true

    # For Amazon Web Services services, the ARN of the Amazon Web Services
    # resource that invokes the function. For example, an Amazon S3 bucket
    # or Amazon SNS topic.
    #
    # Note that Lambda configures the comparison using the `StringLike`
    # operator.
    member source_arn : ::String, "SourceArn"

    # The type of authentication that your function URL uses. Set to
    # `AWS_IAM` if you want to restrict access to authenticated users only.
    # Set to `NONE` if you want to bypass IAM authentication to create a
    # public endpoint. For more information, see [Control access to Lambda
    # function
    # URLs](https://docs.aws.amazon.com/lambda/latest/dg/urls-auth.html).
    member function_url_auth_type : (AWS::Lambda::FunctionUrlAuthType | ::String), "FunctionUrlAuthType", converter: AWS::Lambda::Converters::FunctionUrlAuthType

    # Indicates whether the permission applies when the function is invoked
    # through a function URL.
    member invoked_via_function_url : ::Bool, "InvokedViaFunctionUrl"

    # For Amazon Web Services service, the ID of the Amazon Web Services
    # account that owns the resource. Use this together with `SourceArn` to
    # ensure that the specified account owns the resource. It is possible
    # for an Amazon S3 bucket to be deleted by its owner and recreated by
    # another account.
    member source_account : ::String, "SourceAccount"

    # For Alexa Smart Home functions, a token that the invoker must supply.
    member event_source_token : ::String, "EventSourceToken"

    # Specify a version or alias to add permissions to a published version
    # of the function.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    # Update the policy only if the revision ID matches the ID that's
    # specified. Use this option to avoid modifying a policy that has
    # changed since you last read it.
    member revision_id : ::String, "RevisionId"

    # The identifier for your organization in Organizations. Use this to
    # grant permissions to all the Amazon Web Services accounts under this
    # organization.
    member principal_org_id : ::String, "PrincipalOrgID"

    define_shape_methods
  end

  class AddPermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The permission statement that's added to the function policy.
    member statement : ::String, "Statement"

    define_shape_methods
  end

  # Provides configuration information about a Lambda function
  # [alias](https://docs.aws.amazon.com/lambda/latest/dg/configuration-aliases.html).
  class AliasConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the alias.
    member alias_arn : ::String, "AliasArn"

    # The name of the alias.
    member name : ::String, "Name"

    # The function version that the alias invokes.
    member function_version : ::String, "FunctionVersion"

    # A description of the alias.
    member description : ::String, "Description"

    # The [routing
    # configuration](https://docs.aws.amazon.com/lambda/latest/dg/lambda-traffic-shifting-using-aliases.html)
    # of the alias.
    member routing_config : AWS::Lambda::AliasRoutingConfiguration, "RoutingConfig"

    # A unique identifier that changes when you update the alias.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  struct AliasLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # Lambda couldn't create the alias because your Amazon Web Services
  # account has exceeded the maximum number of aliases allowed per Lambda
  # function. For more information, see [Lambda
  # quotas](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-limits.html).
  class AliasLimitExceededException < ServiceError
    json_error AliasLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # The
  # [traffic-shifting](https://docs.aws.amazon.com/lambda/latest/dg/lambda-traffic-shifting-using-aliases.html)
  # configuration of a Lambda function alias.
  class AliasRoutingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The second version, and the percentage of traffic that's routed to it.
    member additional_version_weights : ::Hash(::String, ::Float64), "AdditionalVersionWeights", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    define_shape_methods
  end

  # List of signing profiles that can sign a code package.
  class AllowedPublishers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for each of the signing profiles. A
    # signing profile defines a trusted user who can sign a code package.
    member signing_profile_version_arns : ::Array(::String), "SigningProfileVersionArns", required: true

    define_shape_methods
  end

  # Specific configuration settings for an Amazon Managed Streaming for
  # Apache Kafka (Amazon MSK) event source.
  class AmazonManagedKafkaEventSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Kafka consumer group to join. The consumer
    # group ID must be unique among all your Kafka event sources. After
    # creating a Kafka event source mapping with the consumer group ID
    # specified, you cannot update this value. For more information, see
    # [Customizable consumer group
    # ID](https://docs.aws.amazon.com/lambda/latest/dg/with-msk.html#services-msk-consumer-group-id).
    member consumer_group_id : ::String, "ConsumerGroupId"

    # Specific configuration settings for a Kafka schema registry.
    member schema_registry_config : AWS::Lambda::KafkaSchemaRegistryConfig, "SchemaRegistryConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::ApplicationLogLevel, ApplicationLogLevel,
    {Trace, "TRACE", ""},
    {Debug, "DEBUG", ""},
    {Info, "INFO", ""},
    {Warn, "WARN", ""},
    {Error, "ERROR", ""},
    {Fatal, "FATAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::Architecture, Architecture,
    {X8664, "x86_64", ""},
    {Arm64, "arm64", ""},
  )

  # Contains details about a callback operation in a durable execution,
  # including the callback token and timeout configuration.
  class CallbackDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The callback ID. Callback IDs are generated by the `DurableContext`
    # when a durable function calls `ctx.waitForCallback`.
    member callback_id : ::String, "CallbackId"

    # The response payload from the callback operation as a string.
    member result : ::String, "Result"

    # An error object that contains details about the failure.
    member error : AWS::Lambda::ErrorObject, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " callback_id="
      @callback_id.inspect(io)
      io << ", result="
      io << "[REDACTED]"
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about a failed callback operation, including error
  # information and the reason for failure.
  class CallbackFailedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An error object that contains details about the failure.
    member error : AWS::Lambda::EventError, "Error", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration options for callback operations in durable executions,
  # including timeout settings and retry behavior.
  class CallbackOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The timeout for the callback operation in seconds. If not specified or
    # set to 0, the callback has no timeout.
    member timeout_seconds : ::Int32, "TimeoutSeconds", default: 0

    # The heartbeat timeout for the callback operation, in seconds. If not
    # specified or set to 0, heartbeat timeout is disabled.
    member heartbeat_timeout_seconds : ::Int32, "HeartbeatTimeoutSeconds", default: 0

    define_shape_methods
  end

  # Contains details about a callback operation that has started, including
  # timing information and callback metadata.
  class CallbackStartedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The callback ID. Callback IDs are generated by the `DurableContext`
    # when a durable function calls `ctx.waitForCallback`.
    member callback_id : ::String, "CallbackId", required: true

    # The heartbeat timeout value, in seconds.
    member heartbeat_timeout : ::Int32, "HeartbeatTimeout"

    # The timeout value, in seconds.
    member timeout : ::Int32, "Timeout"

    define_shape_methods
  end

  # Contains details about a successfully completed callback operation,
  # including the result data and completion timestamp.
  class CallbackSucceededDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The response payload from the successful operation.
    member result : AWS::Lambda::EventResult, "Result", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about a callback operation that timed out, including
  # timeout duration and any partial results.
  class CallbackTimedOutDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the callback timeout.
    member error : AWS::Lambda::EventError, "Error", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct CallbackTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The callback ID token has either expired or the callback associated with
  # the token has already been closed.
  class CallbackTimeoutException < ServiceError
    json_error CallbackTimeoutExceptionPayload, message: message, message_key: "Message"
  end

  class CancelDurableExecutionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda durable function. You can specify the
    # function in one of the following formats:
    #
    # - Function name, such as `my-function` or `my-function:1` with a
    #   version.
    # - Function ARN, such as
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - Partial ARN, such as `123456789012:function:my-function`.
    #
    # You can append a version number or `$LATEST` to any of the formats.
    # For a function that uses Lambda Managed Instances, you can also append
    # `$LATEST.PUBLISHED`. You can't specify an alias. The length constraint
    # applies only to the full ARN. If you specify only the function name,
    # it is limited to 64 characters in length.
    #
    # You don't need to specify a version. If you do, and the job wasn't
    # started for that version or covers all versions, this operation
    # returns a `ResourceNotFoundException`.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # The ID of the job. `StopDurableExecutionsByFunction` returns this ID
    # when it starts the job.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :query, wire: "JobId"}

    define_shape_methods
  end

  class CancelDurableExecutionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The status of the job: `CANCELLING` or `CANCELLED`.
    member job_status : (AWS::Lambda::DurableExecutionJobStatus | ::String), "JobStatus", converter: AWS::Lambda::Converters::DurableExecutionJobStatus, required: true

    # **Required.**
    # The type of job.
    member job_type : (AWS::Lambda::DurableExecutionJobType | ::String), "JobType", converter: AWS::Lambda::Converters::DurableExecutionJobType, required: true

    define_shape_methods
  end

  # A capacity provider manages compute resources for Lambda functions.
  class CapacityProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the capacity provider.
    member capacity_provider_arn : ::String, "CapacityProviderArn", required: true

    # **Required.**
    # The current state of the capacity provider.
    member state : (AWS::Lambda::CapacityProviderState | ::String), "State", converter: AWS::Lambda::Converters::CapacityProviderState, required: true

    # **Required.**
    # The VPC configuration for the capacity provider.
    member vpc_config : AWS::Lambda::CapacityProviderVpcConfig, "VpcConfig", required: true

    # **Required.**
    # The permissions configuration for the capacity provider.
    member permissions_config : AWS::Lambda::CapacityProviderPermissionsConfig, "PermissionsConfig", required: true

    # The instance requirements for compute resources managed by the
    # capacity provider.
    member instance_requirements : AWS::Lambda::InstanceRequirements, "InstanceRequirements"

    # The scaling configuration for the capacity provider.
    member capacity_provider_scaling_config : AWS::Lambda::CapacityProviderScalingConfig, "CapacityProviderScalingConfig"

    # The ARN of the KMS key used to encrypt the capacity provider's
    # resources.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The date and time when the capacity provider was last modified.
    member last_modified : ::String, "LastModified"

    member propagate_tags : AWS::Lambda::PropagateTags, "PropagateTags"

    # The telemetry configuration for the capacity provider, including
    # logging settings.
    member telemetry_config : AWS::Lambda::CapacityProviderTelemetryConfig, "TelemetryConfig"

    define_shape_methods
  end

  # Configuration for the capacity provider that manages compute resources
  # for Lambda functions.
  class CapacityProviderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration for Lambda-managed instances used by the capacity
    # provider.
    member lambda_managed_instances_capacity_provider_config : AWS::Lambda::LambdaManagedInstancesCapacityProviderConfig, "LambdaManagedInstancesCapacityProviderConfig", required: true

    define_shape_methods
  end

  struct CapacityProviderLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of capacity providers for your account has been
  # exceeded. For more information, see [Lambda
  # quotas](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-limits.html)
  class CapacityProviderLimitExceededException < ServiceError
    json_error CapacityProviderLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # The capacity provider's Amazon CloudWatch Logs configuration settings.
  class CapacityProviderLoggingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Set this property to filter the system logs for your capacity provider
    # that Lambda sends to CloudWatch. Lambda only sends system logs at the
    # selected level of detail and lower, where `DEBUG` is the highest level
    # and `WARN` is the lowest.
    member system_log_level : (AWS::Lambda::SystemLogLevel | ::String), "SystemLogLevel", converter: AWS::Lambda::Converters::SystemLogLevel

    # The name of the Amazon CloudWatch log group the capacity provider
    # sends logs to. By default, Lambda capacity providers send logs to a
    # default log group named `/aws/lambda/capacity-provider/`. To use a
    # different log group, enter an existing log group or enter a new log
    # group name.
    member log_group : ::String, "LogGroup"

    define_shape_methods
  end

  # Configuration that specifies the permissions required for the capacity
  # provider to manage compute resources.
  class CapacityProviderPermissionsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IAM role that the capacity provider uses to manage
    # compute instances and other Amazon Web Services resources.
    member capacity_provider_operator_role_arn : ::String, "CapacityProviderOperatorRoleArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::CapacityProviderPredefinedMetricType, CapacityProviderPredefinedMetricType,
    {LambdaCapacityProviderAverageCpuUtilization, "LambdaCapacityProviderAverageCPUUtilization", ""},
    {LambdaCapacityProviderAverageGpuUtilization, "LambdaCapacityProviderAverageGPUUtilization", ""},
  )

  # Configuration that defines how the capacity provider scales compute
  # instances based on demand and policies.
  class CapacityProviderScalingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of vCPUs that the capacity provider can provision
    # across all compute instances.
    member max_v_cpu_count : ::Int32, "MaxVCpuCount"

    # The scaling mode that determines how the capacity provider responds to
    # changes in demand.
    member scaling_mode : (AWS::Lambda::CapacityProviderScalingMode | ::String), "ScalingMode", converter: AWS::Lambda::Converters::CapacityProviderScalingMode

    # A list of scaling policies that define how the capacity provider
    # scales compute instances based on metrics and thresholds.
    member scaling_policies : ::Array(AWS::Lambda::TargetTrackingScalingPolicy), "ScalingPolicies"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::CapacityProviderScalingMode, CapacityProviderScalingMode,
    {Auto, "Auto", ""},
    {Manual, "Manual", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::CapacityProviderState, CapacityProviderState,
    {Pending, "Pending", ""},
    {Active, "Active", ""},
    {Failed, "Failed", ""},
    {Deleting, "Deleting", ""},
  )

  # Configuration that specifies the telemetry collection for the capacity
  # provider.
  class CapacityProviderTelemetryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The capacity provider's Amazon CloudWatch Logs configuration settings.
    member logging_config : AWS::Lambda::CapacityProviderLoggingConfig, "LoggingConfig"

    define_shape_methods
  end

  # VPC configuration that specifies the network settings for compute
  # instances managed by the capacity provider.
  class CapacityProviderVpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of subnet IDs where the capacity provider launches compute
    # instances.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # **Required.**
    # A list of security group IDs that control network access for compute
    # instances managed by the capacity provider.
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    define_shape_methods
  end

  # Contains details about a chained function invocation in a durable
  # execution, including the target function and invocation parameters.
  class ChainedInvokeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response payload from the chained invocation.
    member result : ::String, "Result"

    # Details about the chained invocation failure.
    member error : AWS::Lambda::ErrorObject, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result="
      io << "[REDACTED]"
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about a failed chained function invocation, including
  # error information and failure reason.
  class ChainedInvokeFailedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the chained invocation failure.
    member error : AWS::Lambda::EventError, "Error", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration options for chained function invocations in durable
  # executions, including retry settings and timeout configuration.
  class ChainedInvokeOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function to invoke.
    member function_name : ::String, "FunctionName", required: true

    # The tenant identifier for the chained invocation.
    member tenant_id : ::String, "TenantId"

    # Up to 3,583 bytes of base64-encoded data about the invoking durable
    # function to pass to the invoked function in the context object.
    member client_context : ::String, "ClientContext"

    # The X-Ray trace header to use when starting the chained invocation.
    # This parameter is optional. If you omit this value, the child
    # invocation inherits the parent durable execution's trace header.
    #
    # Specify this value on the `START` update for the chained invocation
    # operation. For more information about the header format, see [Tracing
    # header](https://docs.aws.amazon.com/xray/latest/devguide/xray-concepts.html#xray-concepts-tracingheader)
    # in the *X-Ray Developer Guide*.
    member x_amzn_trace_id : ::String, "XAmznTraceId"

    define_shape_methods
  end

  # Contains details about a chained function invocation that has started
  # execution, including start time and execution context.
  class ChainedInvokeStartedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ARN of the Lambda function being invoked.
    member function_name : ::String, "FunctionName", required: true

    # The tenant identifier for the chained invocation.
    member tenant_id : ::String, "TenantId"

    # The JSON input payload provided to the chained invocation.
    member input : AWS::Lambda::EventInput, "Input"

    # The version of the function that was executed.
    member executed_version : ::String, "ExecutedVersion"

    # The Amazon Resource Name (ARN) that identifies the durable execution.
    member durable_execution_arn : ::String, "DurableExecutionArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " function_name="
      @function_name.inspect(io)
      io << ", tenant_id="
      @tenant_id.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", executed_version="
      @executed_version.inspect(io)
      io << ", durable_execution_arn="
      @durable_execution_arn.inspect(io)
      io << ">"
    end
  end

  # Details about a chained invocation that was stopped.
  class ChainedInvokeStoppedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about why the chained invocation stopped.
    member error : AWS::Lambda::EventError, "Error", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a chained invocation that succeeded.
  class ChainedInvokeSucceededDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The response payload from the successful operation.
    member result : AWS::Lambda::EventResult, "Result", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a chained invocation that timed out.
  class ChainedInvokeTimedOutDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the chained invocation timeout.
    member error : AWS::Lambda::EventError, "Error", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CheckpointDurableExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the durable execution.
    member durable_execution_arn : ::String, "DurableExecutionArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DurableExecutionArn"}

    # **Required.**
    # A unique token that identifies the current checkpoint state. This
    # token is provided by the Lambda runtime and must be used to ensure
    # checkpoints are applied in the correct order. Each checkpoint
    # operation consumes this token and returns a new one.
    member checkpoint_token : ::String, "CheckpointToken", required: true

    # An array of state updates to apply during this checkpoint. Each update
    # represents a change to the execution state, such as completing a step,
    # starting a callback, or scheduling a timer. Updates are applied
    # atomically as part of the checkpoint operation.
    member updates : ::Array(AWS::Lambda::OperationUpdate), "Updates"

    # An optional idempotency token to ensure that duplicate checkpoint
    # requests are handled correctly. If provided, Lambda uses this token to
    # detect and handle duplicate requests within a 15-minute window.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " durable_execution_arn="
      @durable_execution_arn.inspect(io)
      io << ", checkpoint_token="
      @checkpoint_token.inspect(io)
      io << ", updates="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # The response from the CheckpointDurableExecution operation.
  class CheckpointDurableExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Updated execution state information that includes any changes that
    # occurred since the last checkpoint, such as completed callbacks or
    # expired timers. This allows the SDK to update its internal state
    # during replay.
    member new_execution_state : AWS::Lambda::CheckpointUpdatedExecutionState, "NewExecutionState", required: true

    # A new checkpoint token to use for the next checkpoint operation. This
    # token replaces the one provided in the request and must be used for
    # subsequent checkpoints to maintain proper ordering.
    member checkpoint_token : ::String, "CheckpointToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " new_execution_state="
      io << "[REDACTED]"
      io << ", checkpoint_token="
      @checkpoint_token.inspect(io)
      io << ">"
    end
  end

  # Contains operations that have been updated since the last checkpoint,
  # such as completed asynchronous work like timers or callbacks.
  class CheckpointUpdatedExecutionState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of operations that have been updated since the last checkpoint.
    member operations : ::Array(AWS::Lambda::Operation), "Operations"

    # Indicates that more results are available. Use this value in a
    # subsequent call to retrieve the next page of results.
    member next_marker : ::String, "NextMarker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " operations="
      io << "[REDACTED]"
      io << ", next_marker="
      @next_marker.inspect(io)
      io << ">"
    end
  end

  struct CodeArtifactUserDeletedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Lambda function couldn't be invoked because its code artifact user
  # has been deleted. Wait for Lambda to provision a new code artifact user,
  # or update the function's code package to recreate it.
  class CodeArtifactUserDeletedException < ServiceError
    json_error CodeArtifactUserDeletedExceptionPayload, message: message, message_key: "message"
  end

  struct CodeArtifactUserFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Lambda function couldn't be invoked because provisioning of its code
  # artifact user failed. Update the function's code package or check the
  # Lambda function's `State` and `StateReasonCode` for additional context.
  class CodeArtifactUserFailedException < ServiceError
    json_error CodeArtifactUserFailedExceptionPayload, message: message, message_key: "message"
  end

  struct CodeArtifactUserPendingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Lambda function couldn't be invoked because its code artifact user
  # is still being provisioned. Wait for the function's `State` to become
  # `Active` and try the request again.
  class CodeArtifactUserPendingException < ServiceError
    json_error CodeArtifactUserPendingExceptionPayload, message: message, message_key: "message"
  end

  # Details about a [Code signing
  # configuration](https://docs.aws.amazon.com/lambda/latest/dg/configuration-codesigning.html).
  class CodeSigningConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifer for the Code signing configuration.
    member code_signing_config_id : ::String, "CodeSigningConfigId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Code signing configuration.
    member code_signing_config_arn : ::String, "CodeSigningConfigArn", required: true

    # **Required.**
    # List of allowed publishers.
    member allowed_publishers : AWS::Lambda::AllowedPublishers, "AllowedPublishers", required: true

    # **Required.**
    # The code signing policy controls the validation failure action for
    # signature mismatch or expiry.
    member code_signing_policies : AWS::Lambda::CodeSigningPolicies, "CodeSigningPolicies", required: true

    # **Required.**
    # The date and time that the Code signing configuration was last
    # modified, in ISO-8601 format (YYYY-MM-DDThh:mm:ss.sTZD).
    member last_modified : ::String, "LastModified", required: true

    # Code signing configuration description.
    member description : ::String, "Description"

    define_shape_methods
  end

  struct CodeSigningConfigNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified code signing configuration does not exist.
  class CodeSigningConfigNotFoundException < ServiceError
    json_error CodeSigningConfigNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Code signing configuration
  # [policies](https://docs.aws.amazon.com/lambda/latest/dg/configuration-codesigning.html#config-codesigning-policies)
  # specify the validation failure action for signature mismatch or expiry.
  class CodeSigningPolicies
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Code signing configuration policy for deployment validation failure.
    # If you set the policy to `Enforce`, Lambda blocks the deployment
    # request if signature validation checks fail. If you set the policy to
    # `Warn`, Lambda allows the deployment and issues a new Amazon
    # CloudWatch metric (`SignatureValidationErrors`) and also stores the
    # warning in the CloudTrail log.
    #
    # Default value: `Warn`
    member untrusted_artifact_on_deployment : (AWS::Lambda::CodeSigningPolicy | ::String), "UntrustedArtifactOnDeployment", converter: AWS::Lambda::Converters::CodeSigningPolicy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::CodeSigningPolicy, CodeSigningPolicy,
    {Warn, "Warn", ""},
    {Enforce, "Enforce", ""},
  )

  struct CodeStorageExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # Your Amazon Web Services account has exceeded its maximum total code
  # size. For more information, see [Lambda
  # quotas](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-limits.html).
  class CodeStorageExceededException < ServiceError
    json_error CodeStorageExceededExceptionPayload, message: message, message_key: "message"
  end

  struct CodeVerificationFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The code signature failed one or more of the validation checks for
  # signature mismatch or expiry, and the code signing policy is set to
  # ENFORCE. Lambda blocks the deployment.
  class CodeVerificationFailedException < ServiceError
    json_error CodeVerificationFailedExceptionPayload, message: message, message_key: "Message"
  end

  class Concurrency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of concurrent executions that are reserved for this
    # function. For more information, see [Managing Lambda reserved
    # concurrency](https://docs.aws.amazon.com/lambda/latest/dg/configuration-concurrency.html).
    member reserved_concurrent_executions : ::Int32, "ReservedConcurrentExecutions"

    define_shape_methods
  end

  # Details about a durable execution context.
  class ContextDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether the state data of child operations of this completed context
    # should be included in the invoke payload and
    # `GetDurableExecutionState` response.
    member replay_children : ::Bool, "ReplayChildren"

    # The response payload from the context.
    member result : ::String, "Result"

    # Details about the context failure.
    member error : AWS::Lambda::ErrorObject, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " replay_children="
      @replay_children.inspect(io)
      io << ", result="
      io << "[REDACTED]"
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a context that failed.
  class ContextFailedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the context failure.
    member error : AWS::Lambda::EventError, "Error", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration options for a durable execution context.
  class ContextOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether the state data of children of the completed context should be
    # included in the invoke payload and `GetDurableExecutionState`
    # response.
    member replay_children : ::Bool, "ReplayChildren"

    define_shape_methods
  end

  # Details about a context that has started.
  class ContextStartedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Details about a context that succeeded.
  class ContextSucceededDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The JSON response payload from the successful context.
    member result : AWS::Lambda::EventResult, "Result", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The [cross-origin resource sharing
  # (CORS)](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS) settings
  # for your Lambda function URL. Use CORS to grant access to your function
  # URL from any origin. You can also use CORS to control access for
  # specific HTTP headers and methods in requests to your function URL.
  class Cors
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether to allow cookies or other credentials in requests to your
    # function URL. The default is `false`.
    member allow_credentials : ::Bool, "AllowCredentials"

    # The HTTP headers that origins can include in requests to your function
    # URL. For example: `Date`, `Keep-Alive`, `X-Custom-Header`.
    member allow_headers : ::Array(::String), "AllowHeaders"

    # The HTTP methods that are allowed when calling your function URL. For
    # example: `GET`, `POST`, `DELETE`, or the wildcard character (`*`).
    member allow_methods : ::Array(::String), "AllowMethods"

    # The origins that can access your function URL. You can list any number
    # of specific origins, separated by a comma. For example:
    # `https://www.example.com`, `http://localhost:60905`.
    #
    # Alternatively, you can grant access to all origins using the wildcard
    # character (`*`).
    member allow_origins : ::Array(::String), "AllowOrigins"

    # The HTTP headers in your function response that you want to expose to
    # origins that call your function URL. For example: `Date`,
    # `Keep-Alive`, `X-Custom-Header`.
    member expose_headers : ::Array(::String), "ExposeHeaders"

    # The maximum amount of time, in seconds, that web browsers can cache
    # results of a preflight request. By default, this is set to `0`, which
    # means that the browser doesn't cache results.
    member max_age : ::Int32, "MaxAge"

    define_shape_methods
  end

  class CreateAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `MyFunction`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Partial ARN** - `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # The name of the alias.
    member name : ::String, "Name", required: true

    # **Required.**
    # The function version that the alias invokes.
    member function_version : ::String, "FunctionVersion", required: true

    # A description of the alias.
    member description : ::String, "Description"

    # The [routing
    # configuration](https://docs.aws.amazon.com/lambda/latest/dg/configuration-aliases.html#configuring-alias-routing)
    # of the alias.
    member routing_config : AWS::Lambda::AliasRoutingConfiguration, "RoutingConfig"

    define_shape_methods
  end

  class CreateCapacityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the capacity provider.
    member capacity_provider_name : ::String, "CapacityProviderName", required: true

    # **Required.**
    # The VPC configuration for the capacity provider, including subnet IDs
    # and security group IDs where compute instances will be launched.
    member vpc_config : AWS::Lambda::CapacityProviderVpcConfig, "VpcConfig", required: true

    # **Required.**
    # The permissions configuration that specifies the IAM role ARN used by
    # the capacity provider to manage compute resources.
    member permissions_config : AWS::Lambda::CapacityProviderPermissionsConfig, "PermissionsConfig", required: true

    # The instance requirements that specify the compute instance
    # characteristics, including architectures and allowed or excluded
    # instance types.
    member instance_requirements : AWS::Lambda::InstanceRequirements, "InstanceRequirements"

    # The scaling configuration that defines how the capacity provider
    # scales compute instances, including maximum vCPU count and scaling
    # policies.
    member capacity_provider_scaling_config : AWS::Lambda::CapacityProviderScalingConfig, "CapacityProviderScalingConfig"

    # The ARN of the KMS key used to encrypt data associated with the
    # capacity provider.
    member kms_key_arn : ::String, "KmsKeyArn"

    # A list of tags to associate with the capacity provider.
    member tags : ::Hash(::String, ::String), "Tags"

    # The tag propagation configuration for the capacity provider. Specifies
    # tags to apply to managed resources at launch.
    member propagate_tags : AWS::Lambda::PropagateTags, "PropagateTags"

    # The telemetry configuration for the capacity provider. Specifies
    # logging settings for managed resources.
    member telemetry_config : AWS::Lambda::CapacityProviderTelemetryConfig, "TelemetryConfig"

    define_shape_methods
  end

  class CreateCapacityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the capacity provider that was created.
    member capacity_provider : AWS::Lambda::CapacityProvider, "CapacityProvider", required: true

    define_shape_methods
  end

  class CreateCodeSigningConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Descriptive name for this code signing configuration.
    member description : ::String, "Description"

    # **Required.**
    # Signing profiles for this code signing configuration.
    member allowed_publishers : AWS::Lambda::AllowedPublishers, "AllowedPublishers", required: true

    # The code signing policies define the actions to take if the validation
    # checks fail.
    member code_signing_policies : AWS::Lambda::CodeSigningPolicies, "CodeSigningPolicies"

    # A list of tags to add to the code signing configuration.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateCodeSigningConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The code signing configuration.
    member code_signing_config : AWS::Lambda::CodeSigningConfig, "CodeSigningConfig", required: true

    define_shape_methods
  end

  class CreateEventSourceMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the event source.
    #
    # - **Amazon Kinesis** – The ARN of the data stream or a stream
    #   consumer.
    # - **Amazon DynamoDB Streams** – The ARN of the stream.
    # - **Amazon Simple Queue Service** – The ARN of the queue.
    # - **Amazon Managed Streaming for Apache Kafka** – The ARN of the
    #   cluster or the ARN of the VPC connection (for [cross-account event
    #   source
    #   mappings](https://docs.aws.amazon.com/lambda/latest/dg/with-msk.html#msk-multi-vpc)).
    # - **Amazon MQ** – The ARN of the broker.
    # - **Amazon DocumentDB** – The ARN of the DocumentDB change stream.
    member event_source_arn : ::String, "EventSourceArn"

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `MyFunction`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Version or Alias ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction:PROD`.
    # - **Partial ARN** – `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it's limited to 64 characters in length.
    member function_name : ::String, "FunctionName", required: true

    # When true, the event source mapping is active. When false, Lambda
    # pauses polling and invocation.
    #
    # Default: True
    member enabled : ::Bool, "Enabled"

    # The maximum number of records in each batch that Lambda pulls from
    # your stream or queue and sends to your function. Lambda passes all of
    # the records in the batch to the function in a single call, up to the
    # payload limit for synchronous invocation (6 MB).
    #
    # - **Amazon Kinesis** – Default 100. Max 10,000.
    # - **Amazon DynamoDB Streams** – Default 100. Max 10,000.
    # - **Amazon Simple Queue Service** – Default 10. For standard queues
    #   the max is 10,000. For FIFO queues, the max is 10,000 if the event
    #   source mapping uses provisioned mode. Otherwise, the max is 10.
    # - **Amazon Managed Streaming for Apache Kafka** – Default 100. Max
    #   10,000.
    # - **Self-managed Apache Kafka** – Default 100. Max 10,000.
    # - **Amazon MQ (ActiveMQ and RabbitMQ)** – Default 100. Max 10,000.
    # - **DocumentDB** – Default 100. Max 10,000.
    member batch_size : ::Int32, "BatchSize"

    # An object that defines the filter criteria that determine whether
    # Lambda should process an event. For more information, see [Lambda
    # event
    # filtering](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventfiltering.html).
    member filter_criteria : AWS::Lambda::FilterCriteria, "FilterCriteria"

    # The ARN of the Key Management Service (KMS) customer managed key that
    # Lambda uses to encrypt your function's [filter
    # criteria](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventfiltering.html#filtering-basics).
    # By default, Lambda does not encrypt your filter criteria object.
    # Specify this property to encrypt data using your own customer managed
    # key.
    member kms_key_arn : ::String, "KMSKeyArn"

    # The metrics configuration for your event source. For more information,
    # see [Event source mapping
    # metrics](https://docs.aws.amazon.com/lambda/latest/dg/monitoring-metrics-types.html#event-source-mapping-metrics).
    member metrics_config : AWS::Lambda::EventSourceMappingMetricsConfig, "MetricsConfig"

    # (Amazon MSK, and self-managed Apache Kafka only) The logging
    # configuration for your event source. For more information, see [Event
    # source mapping
    # logging](https://docs.aws.amazon.com/lambda/latest/dg/esm-logging.html).
    member logging_config : AWS::Lambda::EventSourceMappingLoggingConfig, "LoggingConfig"

    # (Amazon SQS only) The scaling configuration for the event source. For
    # more information, see [Configuring maximum concurrency for Amazon SQS
    # event
    # sources](https://docs.aws.amazon.com/lambda/latest/dg/with-sqs.html#events-sqs-max-concurrency).
    member scaling_config : AWS::Lambda::ScalingConfig, "ScalingConfig"

    # The maximum amount of time, in seconds, that Lambda spends gathering
    # records before invoking the function. You can configure
    # `MaximumBatchingWindowInSeconds` to any value from 0 seconds to 300
    # seconds in increments of seconds.
    #
    # For Kinesis, DynamoDB, and Amazon SQS event sources, the default
    # batching window is 0 seconds. For Amazon MSK, Self-managed Apache
    # Kafka, Amazon MQ, and DocumentDB event sources, the default batching
    # window is 500 ms. Note that because you can only change
    # `MaximumBatchingWindowInSeconds` in increments of seconds, you cannot
    # revert back to the 500 ms default batching window after you have
    # changed it. To restore the default batching window, you must create a
    # new event source mapping.
    #
    # Related setting: For Kinesis, DynamoDB, and Amazon SQS event sources,
    # when you set `BatchSize` to a value greater than 10, you must set
    # `MaximumBatchingWindowInSeconds` to at least 1.
    #
    # For Amazon SQS FIFO queues, you can set a batching window greater than
    # 0 seconds only if the event source mapping uses provisioned mode.
    #
    # Not supported for Kafka event source mappings when `ConsumptionMode`
    # is `Queue`.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    # (Kinesis and DynamoDB Streams only) The number of batches to process
    # from each shard concurrently.
    member parallelization_factor : ::Int32, "ParallelizationFactor"

    # The position in a stream from which to start reading. Required for
    # Amazon Kinesis and Amazon DynamoDB Stream event sources.
    # `AT_TIMESTAMP` is supported only for Amazon Kinesis streams, Amazon
    # DocumentDB, Amazon MSK, and self-managed Apache Kafka.
    #
    # Not supported for Kafka event source mappings when `ConsumptionMode`
    # is `Queue`.
    member starting_position : (AWS::Lambda::EventSourcePosition | ::String), "StartingPosition", converter: AWS::Lambda::Converters::EventSourcePosition

    # With `StartingPosition` set to `AT_TIMESTAMP`, the time from which to
    # start reading. `StartingPositionTimestamp` cannot be in the future.
    #
    # Not supported for Kafka event source mappings when `ConsumptionMode`
    # is `Queue`.
    member starting_position_timestamp : ::Time, "StartingPositionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka)
    # A configuration object that specifies the destination of an event
    # after Lambda processes it.
    member destination_config : AWS::Lambda::DestinationConfig, "DestinationConfig"

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka)
    # Discard records older than the specified age. The default value is
    # infinite (-1).
    member maximum_record_age_in_seconds : ::Int32, "MaximumRecordAgeInSeconds"

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka)
    # If the function returns an error, split the batch in two and retry.
    member bisect_batch_on_function_error : ::Bool, "BisectBatchOnFunctionError"

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka)
    # Discard records after the specified number of retries. The default
    # value is infinite (-1). When set to infinite (-1), failed records are
    # retried until the record expires.
    #
    # For Kafka event source mappings with `ConsumptionMode` set to `Queue`,
    # the value -1 (infinite retries) is not supported and the default is 0
    # (no retries). Lambda releases failed records back to the broker, which
    # redelivers them up to the share group's
    # `group.share.delivery.count.limit`.
    member maximum_retry_attempts : ::Int32, "MaximumRetryAttempts"

    # A list of tags to apply to the event source mapping.
    member tags : ::Hash(::String, ::String), "Tags"

    # (Kinesis and DynamoDB Streams only) The duration in seconds of a
    # processing window for DynamoDB and Kinesis Streams event sources. A
    # value of 0 seconds indicates no tumbling window.
    member tumbling_window_in_seconds : ::Int32, "TumblingWindowInSeconds"

    # The name of the Kafka topic.
    member topics : ::Array(::String), "Topics"

    # (MQ) The name of the Amazon MQ broker destination queue to consume.
    member queues : ::Array(::String), "Queues"

    # An array of authentication protocols or VPC components required to
    # secure your event source.
    member source_access_configurations : ::Array(AWS::Lambda::SourceAccessConfiguration), "SourceAccessConfigurations"

    # The self-managed Apache Kafka cluster to receive records from.
    member self_managed_event_source : AWS::Lambda::SelfManagedEventSource, "SelfManagedEventSource"

    # (Kinesis, DynamoDB Streams, Amazon MSK, self-managed Apache Kafka, and
    # Amazon SQS) A list of current response type enums applied to the event
    # source mapping.
    member function_response_types : ::Array((AWS::Lambda::FunctionResponseType | ::String)), "FunctionResponseTypes", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::FunctionResponseType)

    # Specific configuration settings for an Amazon Managed Streaming for
    # Apache Kafka (Amazon MSK) event source.
    member amazon_managed_kafka_event_source_config : AWS::Lambda::AmazonManagedKafkaEventSourceConfig, "AmazonManagedKafkaEventSourceConfig"

    # Specific configuration settings for a self-managed Apache Kafka event
    # source.
    member self_managed_kafka_event_source_config : AWS::Lambda::SelfManagedKafkaEventSourceConfig, "SelfManagedKafkaEventSourceConfig"

    # Specific configuration settings for a DocumentDB event source.
    member document_db_event_source_config : AWS::Lambda::DocumentDBEventSourceConfig, "DocumentDBEventSourceConfig"

    # (Amazon SQS, Amazon MSK, and self-managed Apache Kafka only) The
    # provisioned mode configuration for the event source. For more
    # information, see [provisioned
    # mode](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventsourcemapping.html#invocation-eventsourcemapping-provisioned-mode).
    member provisioned_poller_config : AWS::Lambda::ProvisionedPollerConfig, "ProvisionedPollerConfig"

    define_shape_methods
  end

  class CreateFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", required: true

    # The identifier of the function's
    # [runtime](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html).
    # Runtime is required if the deployment package is a .zip file archive.
    # Specifying a runtime results in an error if you're deploying a
    # function using a container image.
    #
    # The following list includes deprecated runtimes. Lambda blocks
    # creating new functions and updating existing functions shortly after
    # each runtime is deprecated. For more information, see [Runtime use
    # after
    # deprecation](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtime-deprecation-levels).
    #
    # For a list of all currently supported runtimes, see [Supported
    # runtimes](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtimes-supported).
    member runtime : (AWS::Lambda::Runtime | ::String), "Runtime", converter: AWS::Lambda::Converters::Runtime

    # **Required.**
    # The Amazon Resource Name (ARN) of the function's execution role.
    member role : ::String, "Role", required: true

    # The name of the method within your code that Lambda calls to run your
    # function. Handler is required if the deployment package is a .zip file
    # archive. The format includes the file name. It can also include
    # namespaces and other qualifiers, depending on the runtime. For more
    # information, see [Lambda programming
    # model](https://docs.aws.amazon.com/lambda/latest/dg/foundation-progmodel.html).
    member handler : ::String, "Handler"

    # **Required.**
    # The code for the function.
    member code : AWS::Lambda::FunctionCode, "Code", required: true

    # A description of the function.
    member description : ::String, "Description"

    # The amount of time (in seconds) that Lambda allows a function to run
    # before stopping it. The default is 3 seconds, and the maximum allowed
    # value is 1,800 seconds. For functions using Lambda Managed Instances,
    # asynchronous invocations and event source mapping invocations (except
    # Amazon MQ and Amazon DocumentDB) support a maximum allowed value of
    # 5,400 seconds (90 minutes). For more information, see [Lambda
    # execution
    # environment](https://docs.aws.amazon.com/lambda/latest/dg/runtimes-context.html).
    member timeout : ::Int32, "Timeout"

    # The amount of [memory available to the
    # function](https://docs.aws.amazon.com/lambda/latest/dg/configuration-function-common.html#configuration-memory-console)
    # at runtime. Increasing the function memory also increases its CPU
    # allocation. The default value is 128 MB. The value can be any multiple
    # of 1 MB.
    member memory_size : ::Int32, "MemorySize"

    # Set to true to publish the first version of the function during
    # creation.
    member publish : ::Bool, "Publish"

    # Specifies where to publish the function version or configuration.
    member publish_to : (AWS::Lambda::FunctionVersionLatestPublished | ::String), "PublishTo", converter: AWS::Lambda::Converters::FunctionVersionLatestPublished

    # For network connectivity to Amazon Web Services resources in a VPC,
    # specify a list of security groups and subnets in the VPC. When you
    # connect a function to a VPC, it can access resources and the internet
    # only through that VPC. For more information, see [Configuring a Lambda
    # function to access resources in a
    # VPC](https://docs.aws.amazon.com/lambda/latest/dg/configuration-vpc.html).
    member vpc_config : AWS::Lambda::VpcConfig, "VpcConfig"

    # The type of deployment package. Set to `Image` for container image and
    # set to `Zip` for .zip file archive.
    member package_type : (AWS::Lambda::PackageType | ::String), "PackageType", converter: AWS::Lambda::Converters::PackageType

    # A dead-letter queue configuration that specifies the queue or topic
    # where Lambda sends asynchronous events when they fail processing. For
    # more information, see [Dead-letter
    # queues](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async.html#invocation-dlq).
    member dead_letter_config : AWS::Lambda::DeadLetterConfig, "DeadLetterConfig"

    # Environment variables that are accessible from function code during
    # execution.
    member environment : AWS::Lambda::Environment, "Environment"

    # The ARN of the Key Management Service (KMS) customer managed key
    # that's used to encrypt the following resources:
    #
    # - The function's [environment
    #   variables](https://docs.aws.amazon.com/lambda/latest/dg/configuration-envvars.html#configuration-envvars-encryption).
    # - The function's [Lambda
    #   SnapStart](https://docs.aws.amazon.com/lambda/latest/dg/snapstart-security.html)
    #   snapshots.
    # - When used with `SourceKMSKeyArn`, the unzipped version of the .zip
    #   deployment package that's used for function invocations. For more
    #   information, see [Specifying a customer managed key for
    #   Lambda](https://docs.aws.amazon.com/lambda/latest/dg/encrypt-zip-package.html#enable-zip-custom-encryption).
    # - The optimized version of the container image that's used for
    #   function invocations. Note that this is not the same key that's used
    #   to protect your container image in the Amazon Elastic Container
    #   Registry (Amazon ECR). For more information, see [Function
    #   lifecycle](https://docs.aws.amazon.com/lambda/latest/dg/images-create.html#images-lifecycle).
    #
    # If you don't provide a customer managed key, Lambda uses an [Amazon
    # Web Services owned
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-cmk)
    # or an [Amazon Web Services managed
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-cmk).
    member kms_key_arn : ::String, "KMSKeyArn"

    # Set `Mode` to `Active` to sample and trace a subset of incoming
    # requests with
    # [X-Ray](https://docs.aws.amazon.com/lambda/latest/dg/services-xray.html).
    member tracing_config : AWS::Lambda::TracingConfig, "TracingConfig"

    # A list of
    # [tags](https://docs.aws.amazon.com/lambda/latest/dg/tagging.html) to
    # apply to the function.
    member tags : ::Hash(::String, ::String), "Tags"

    # A list of [function
    # layers](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html)
    # to add to the function's execution environment. Specify each layer by
    # its ARN, including the version.
    member layers : ::Array(::String), "Layers"

    # Connection settings for an Amazon EFS file system or an Amazon S3
    # Files file system.
    member file_system_configs : ::Array(AWS::Lambda::FileSystemConfig), "FileSystemConfigs"

    # To enable code signing for this function, specify the ARN of a
    # code-signing configuration. A code-signing configuration includes a
    # set of signing profiles, which define the trusted publishers for this
    # function.
    member code_signing_config_arn : ::String, "CodeSigningConfigArn"

    # Container image [configuration
    # values](https://docs.aws.amazon.com/lambda/latest/dg/images-create.html#images-parms)
    # that override the values in the container image Dockerfile.
    member image_config : AWS::Lambda::ImageConfig, "ImageConfig"

    # The instruction set architecture that the function supports. Enter a
    # string array with one of the valid values (arm64 or x86_64). The
    # default value is `x86_64`.
    member architectures : ::Array((AWS::Lambda::Architecture | ::String)), "Architectures", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::Architecture)

    # The size of the function's `/tmp` directory in MB. The default value
    # is 512, but can be any whole number between 512 and 10,240 MB. For
    # functions that use `AcceleratorConfig`, the maximum is 32,768 MB. For
    # more information, see [Configuring ephemeral storage
    # (console)](https://docs.aws.amazon.com/lambda/latest/dg/configuration-function-common.html#configuration-ephemeral-storage).
    member ephemeral_storage : AWS::Lambda::EphemeralStorage, "EphemeralStorage"

    # The function's
    # [SnapStart](https://docs.aws.amazon.com/lambda/latest/dg/snapstart.html)
    # setting.
    member snap_start : AWS::Lambda::SnapStart, "SnapStart"

    # The function's Amazon CloudWatch Logs configuration settings.
    member logging_config : AWS::Lambda::LoggingConfig, "LoggingConfig"

    # Configuration for multi-tenant applications that use Lambda functions.
    # Defines tenant isolation settings and resource allocations. Required
    # for functions supporting multiple tenants.
    member tenancy_config : AWS::Lambda::TenancyConfig, "TenancyConfig"

    # Configuration for the capacity provider that manages compute resources
    # for Lambda functions.
    member capacity_provider_config : AWS::Lambda::CapacityProviderConfig, "CapacityProviderConfig"

    # Configuration settings for durable functions. Enables creating
    # functions with durability that can remember their state and continue
    # execution even after interruptions.
    member durable_config : AWS::Lambda::DurableConfig, "DurableConfig"

    # The customer-managed runtime configuration for your function.
    # Specifies the customer-managed runtime and the runtime alias that your
    # function uses.
    member runtime_config : AWS::Lambda::FunctionRuntimeConfig, "RuntimeConfig"

    # The accelerator resource settings for a Lambda execution environment,
    # including the amount of accelerator memory to allocate. To use an
    # accelerator, the function must also have a capacity provider
    # configuration (`CapacityProviderConfig`) for Lambda Managed Instances.
    member accelerator_config : AWS::Lambda::AcceleratorConfig, "AcceleratorConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " function_name="
      @function_name.inspect(io)
      io << ", runtime="
      @runtime.inspect(io)
      io << ", role="
      @role.inspect(io)
      io << ", handler="
      @handler.inspect(io)
      io << ", code="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", timeout="
      @timeout.inspect(io)
      io << ", memory_size="
      @memory_size.inspect(io)
      io << ", publish="
      @publish.inspect(io)
      io << ", publish_to="
      @publish_to.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", package_type="
      @package_type.inspect(io)
      io << ", dead_letter_config="
      @dead_letter_config.inspect(io)
      io << ", environment="
      io << "[REDACTED]"
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", tracing_config="
      @tracing_config.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", layers="
      @layers.inspect(io)
      io << ", file_system_configs="
      @file_system_configs.inspect(io)
      io << ", code_signing_config_arn="
      @code_signing_config_arn.inspect(io)
      io << ", image_config="
      @image_config.inspect(io)
      io << ", architectures="
      @architectures.inspect(io)
      io << ", ephemeral_storage="
      @ephemeral_storage.inspect(io)
      io << ", snap_start="
      @snap_start.inspect(io)
      io << ", logging_config="
      @logging_config.inspect(io)
      io << ", tenancy_config="
      @tenancy_config.inspect(io)
      io << ", capacity_provider_config="
      @capacity_provider_config.inspect(io)
      io << ", durable_config="
      @durable_config.inspect(io)
      io << ", runtime_config="
      @runtime_config.inspect(io)
      io << ", accelerator_config="
      @accelerator_config.inspect(io)
      io << ">"
    end
  end

  class CreateFunctionUrlConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # The alias name.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    # **Required.**
    # The type of authentication that your function URL uses. Set to
    # `AWS_IAM` if you want to restrict access to authenticated users only.
    # Set to `NONE` if you want to bypass IAM authentication to create a
    # public endpoint. For more information, see [Control access to Lambda
    # function
    # URLs](https://docs.aws.amazon.com/lambda/latest/dg/urls-auth.html).
    member auth_type : (AWS::Lambda::FunctionUrlAuthType | ::String), "AuthType", converter: AWS::Lambda::Converters::FunctionUrlAuthType, required: true

    # The [cross-origin resource sharing
    # (CORS)](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS)
    # settings for your function URL.
    member cors : AWS::Lambda::Cors, "Cors"

    # Use one of the following options:
    #
    # - `BUFFERED` – This is the default option. Lambda invokes your
    #   function using the `Invoke` API operation. Invocation results are
    #   available when the payload is complete. The maximum payload size is
    #   6 MB.
    # - `RESPONSE_STREAM` – Your function streams payload results as they
    #   become available. Lambda invokes your function using the
    #   `InvokeWithResponseStream` API operation. The maximum response
    #   payload size is 200 MB.
    member invoke_mode : (AWS::Lambda::InvokeMode | ::String), "InvokeMode", converter: AWS::Lambda::Converters::InvokeMode

    define_shape_methods
  end

  class CreateFunctionUrlConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP URL endpoint for your function.
    member function_url : ::String, "FunctionUrl", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of your function.
    member function_arn : ::String, "FunctionArn", required: true

    # **Required.**
    # The type of authentication that your function URL uses. Set to
    # `AWS_IAM` if you want to restrict access to authenticated users only.
    # Set to `NONE` if you want to bypass IAM authentication to create a
    # public endpoint. For more information, see [Control access to Lambda
    # function
    # URLs](https://docs.aws.amazon.com/lambda/latest/dg/urls-auth.html).
    member auth_type : (AWS::Lambda::FunctionUrlAuthType | ::String), "AuthType", converter: AWS::Lambda::Converters::FunctionUrlAuthType, required: true

    # **Required.**
    # When the function URL was created, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member creation_time : ::String, "CreationTime", required: true

    # The [cross-origin resource sharing
    # (CORS)](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS)
    # settings for your function URL.
    member cors : AWS::Lambda::Cors, "Cors"

    # Use one of the following options:
    #
    # - `BUFFERED` – This is the default option. Lambda invokes your
    #   function using the `Invoke` API operation. Invocation results are
    #   available when the payload is complete. The maximum payload size is
    #   6 MB.
    # - `RESPONSE_STREAM` – Your function streams payload results as they
    #   become available. Lambda invokes your function using the
    #   `InvokeWithResponseStream` API operation. The maximum response
    #   payload size is 200 MB.
    member invoke_mode : (AWS::Lambda::InvokeMode | ::String), "InvokeMode", converter: AWS::Lambda::Converters::InvokeMode

    define_shape_methods
  end

  class CreateLayerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the layer. If you specify
    # only the layer name, it is limited to 140 characters in length.
    member layer_name : ::String, "LayerName", required: true

    # A description of the layer.
    member description : ::String, "Description"

    # A list of tags to apply to the layer.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateLayerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the layer.
    member layer_name : ::String, "LayerName"

    # The ARN of the layer.
    member layer_arn : ::String, "LayerArn"

    # The description of the layer.
    member description : ::String, "Description"

    # The current state of the layer. Possible values are `Pending`,
    # `Active`, `Failed`, and `Deleting`.
    member state : (AWS::Lambda::LayerState | ::String), "State", converter: AWS::Lambda::Converters::LayerState

    # The date and time that the layer was last modified.
    member last_modified : ::String, "LastModified"

    # The reason for the layer's current state. You get this value only when
    # `State` is `Failed`.
    member state_reason : ::String, "StateReason"

    # The reason code for the layer's current state. You get this value only
    # when `State` is `Failed`.
    member state_reason_code : (AWS::Lambda::LayerStateReasonCode | ::String), "StateReasonCode", converter: AWS::Lambda::Converters::LayerStateReasonCode

    # The status of the last update to the layer. CreateLayer doesn't return
    # this value.
    member last_update_status : (AWS::Lambda::LastUpdateStatus | ::String), "LastUpdateStatus", converter: AWS::Lambda::Converters::LastUpdateStatus

    # The reason for the last update to the layer. You get this value only
    # when `LastUpdateStatus` is `Failed`.
    member last_update_status_reason : ::String, "LastUpdateStatusReason"

    # The reason code for the last update to the layer. You get this value
    # only when `LastUpdateStatus` is `Failed`.
    member last_update_status_reason_code : (AWS::Lambda::LayerLastUpdateStatusReasonCode | ::String), "LastUpdateStatusReasonCode", converter: AWS::Lambda::Converters::LayerLastUpdateStatusReasonCode

    define_shape_methods
  end

  # The [dead-letter
  # queue](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async-retain-records.html#invocation-dlq)
  # for failed asynchronous invocations.
  class DeadLetterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of an Amazon SQS queue or Amazon SNS
    # topic.
    member target_arn : ::String, "TargetArn"

    define_shape_methods
  end

  class DeleteAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `MyFunction`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Partial ARN** - `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # The name of the alias.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteCapacityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the capacity provider to delete.
    member capacity_provider_name : ::String, "CapacityProviderName", ignore_serialize: true, required: true, http: {location: :label, wire: "CapacityProviderName"}

    define_shape_methods
  end

  class DeleteCapacityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the deleted capacity provider.
    member capacity_provider : AWS::Lambda::CapacityProvider, "CapacityProvider", required: true

    define_shape_methods
  end

  class DeleteCodeSigningConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The The Amazon Resource Name (ARN) of the code signing configuration.
    member code_signing_config_arn : ::String, "CodeSigningConfigArn", ignore_serialize: true, required: true, http: {location: :label, wire: "CodeSigningConfigArn"}

    define_shape_methods
  end

  class DeleteCodeSigningConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDurableExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the durable execution.
    member durable_execution_arn : ::String, "DurableExecutionArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DurableExecutionArn"}

    define_shape_methods
  end

  class DeleteDurableExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp when Lambda accepted the deletion request (ISO 8601
    # format).
    member deletion_request_timestamp : ::Time, "DeletionRequestTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class DeleteEventSourceMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the event source mapping.
    member uuid : ::String, "UUID", ignore_serialize: true, required: true, http: {location: :label, wire: "UUID"}

    define_shape_methods
  end

  class DeleteFunctionCodeSigningConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `MyFunction`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Partial ARN** - `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    define_shape_methods
  end

  class DeleteFunctionConcurrencyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    define_shape_methods
  end

  class DeleteFunctionEventInvokeConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function, version, or alias.
    #
    # **Name formats**
    #
    # - **Function name** - `my-function` (name-only), `my-function:v1`
    #   (with alias).
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** - `123456789012:function:my-function`.
    #
    # You can append a version number or alias to any of the formats. The
    # length constraint applies only to the full ARN. If you specify only
    # the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # A version number or alias name.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    define_shape_methods
  end

  class DeleteFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function or version.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function` (name-only), `my-function:1`
    #   (with version).
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # You can append a version number or alias to any of the formats. The
    # length constraint applies only to the full ARN. If you specify only
    # the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Specify a version to delete. You can't delete a version that an alias
    # references.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    define_shape_methods
  end

  class DeleteFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The HTTP status code returned by the operation.
    member status_code : ::Int32, "StatusCode", default: 0, ignore_serialize: true, http: {location: :status}

    define_shape_methods
  end

  class DeleteFunctionUrlConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # The alias name.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    define_shape_methods
  end

  class DeleteLayerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the layer. If you specify
    # only the layer name, it is limited to 140 characters in length.
    member layer_name : ::String, "LayerName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayerName"}

    define_shape_methods
  end

  class DeleteLayerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the layer.
    member layer_name : ::String, "LayerName"

    # The ARN of the layer.
    member layer_arn : ::String, "LayerArn"

    # The description of the layer.
    member description : ::String, "Description"

    # The current state of the layer. Possible values are `Pending`,
    # `Active`, `Failed`, and `Deleting`.
    member state : (AWS::Lambda::LayerState | ::String), "State", converter: AWS::Lambda::Converters::LayerState

    # The date and time that the layer was last modified.
    member last_modified : ::String, "LastModified"

    define_shape_methods
  end

  class DeleteLayerVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the layer. If you specify
    # only the layer name, it is limited to 140 characters in length.
    member layer_name : ::String, "LayerName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayerName"}

    # **Required.**
    # The version number.
    member version_number : ::Int64, "VersionNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionNumber"}

    define_shape_methods
  end

  class DeleteProvisionedConcurrencyConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # The version number or alias name.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, required: true, http: {location: :query, wire: "Qualifier"}

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda resource you want to
    # delete the policy from. You can use a qualified or an unqualified ARN.
    # The value must be a complete ARN, and the operation does not accept
    # wildcard characters.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # The revision ID that the existing policy must match for the deletion
    # to proceed. If the revision ID doesn't match, the operation fails with
    # a `PreconditionFailedException` error. To retrieve the current
    # revision ID, use the GetResourcePolicy operation.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, http: {location: :query, wire: "RevisionId"}

    define_shape_methods
  end

  # A configuration object that specifies the destination of an event after
  # Lambda processes it. For more information, see [Adding a
  # destination](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async-retain-records.html#invocation-async-destinations).
  class DestinationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The destination configuration for successful invocations. Not
    # supported in `CreateEventSourceMapping` or `UpdateEventSourceMapping`.
    member on_success : AWS::Lambda::OnSuccess, "OnSuccess"

    # The destination configuration for failed invocations.
    member on_failure : AWS::Lambda::OnFailure, "OnFailure"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::DirectS3Read, DirectS3Read,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Auto, "AUTO", ""},
  )

  # Specific configuration settings for a DocumentDB event source.
  class DocumentDBEventSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the database to consume within the DocumentDB cluster.
    member database_name : ::String, "DatabaseName"

    # The name of the collection to consume within the database. If you do
    # not specify a collection, Lambda consumes all collections.
    member collection_name : ::String, "CollectionName"

    # Determines what DocumentDB sends to your event stream during document
    # update operations. If set to UpdateLookup, DocumentDB sends a delta
    # describing the changes, along with a copy of the entire document.
    # Otherwise, DocumentDB sends only a partial document that contains the
    # changes.
    member full_document : (AWS::Lambda::FullDocument | ::String), "FullDocument", converter: AWS::Lambda::Converters::FullDocument

    define_shape_methods
  end

  # Configuration settings for [durable
  # functions](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html),
  # including execution timeout, retention period for execution history, and
  # an optional ARN of the Key Management Service (KMS) customer managed key
  # that is used to encrypt your durable execution's payload data, including
  # input, output, and error payloads.
  class DurableConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the Key Management Service (KMS) customer managed key that
    # is used to encrypt your durable execution's payload data, including
    # input, output, and error payloads.
    member kms_key_arn : ::String, "KMSKeyArn"

    # The number of days to retain execution history after a durable
    # execution completes. After this period, execution history is no longer
    # available through the GetDurableExecutionHistory API.
    member retention_period_in_days : ::Int32, "RetentionPeriodInDays"

    # The maximum time (in seconds) that a durable execution can run before
    # timing out. This timeout applies to the entire durable execution, not
    # individual function invocations.
    member execution_timeout : ::Int32, "ExecutionTimeout"

    define_shape_methods
  end

  struct DurableExecutionAlreadyStartedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The durable execution with the specified name has already been started.
  # Each durable execution name must be unique within the function. Use a
  # different name or check the status of the existing execution.
  class DurableExecutionAlreadyStartedException < ServiceError
    json_error DurableExecutionAlreadyStartedExceptionPayload, message: message, message_key: "Message"
  end

  # A summary of a job, including its ID, status, type, start and end times,
  # function version, and whether it's a dry run. To get the job's details,
  # call `GetDurableExecutionJob`.
  class DurableExecutionJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The job has one of the following statuses:
    #
    # - `IN_PROGRESS` – The job is running. A job is active while its
    #   status is `IN_PROGRESS` or `CANCELLING`.
    # - `CANCELLING` – A `CancelDurableExecutionJob` request is cancelling
    #   the job. The job then changes to `CANCELLED`, or to `COMPLETED`,
    #   `FAILED`, or `TIMED_OUT` if it finishes before Lambda processes the
    #   cancellation.
    # - `CANCELLED` – A `CancelDurableExecutionJob` request cancelled the
    #   job.
    # - `COMPLETED` – The job processed every matching execution that it
    #   found.
    # - `FAILED` – The job failed. For details, see `FailureReason` in the
    #   `GetDurableExecutionJob` response.
    # - `TIMED_OUT` – The job didn't finish within 12 hours.
    member job_status : (AWS::Lambda::DurableExecutionJobStatus | ::String), "JobStatus", converter: AWS::Lambda::Converters::DurableExecutionJobStatus, required: true

    # **Required.**
    # The type of job.
    member job_type : (AWS::Lambda::DurableExecutionJobType | ::String), "JobType", converter: AWS::Lambda::Converters::DurableExecutionJobType, required: true

    # **Required.**
    # The date and time when the job started, in Unix timestamp format.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date and time when the job finished, in Unix timestamp format.
    # This field isn't present until the job reaches a final status.
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The function version that you started the job for. This field isn't
    # present for a job that covers all versions.
    member qualifier : ::String, "Qualifier"

    # Specifies whether the job is a dry run, which counts the matching
    # executions without stopping them.
    member dry_run : ::Bool, "DryRun", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::DurableExecutionJobStatus, DurableExecutionJobStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # The type of job.
  ::AWS::Core.define_aws_enum(::AWS::Lambda::DurableExecutionJobType, DurableExecutionJobType,
    {StopDurableExecutionsByFunction, "StopDurableExecutionsByFunction", ""},
  )

  struct EC2AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Need additional permissions to configure VPC settings.
  class EC2AccessDeniedException < ServiceError
    json_error EC2AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  struct EC2ThrottledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Amazon EC2 throttled Lambda during Lambda function initialization using
  # the execution role provided for the function.
  class EC2ThrottledException < ServiceError
    json_error EC2ThrottledExceptionPayload, message: message, message_key: "Message"
  end

  struct EC2UnexpectedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    member ec2_error_code : ::String, "EC2ErrorCode"

    define_shape_methods
  end

  # Lambda received an unexpected Amazon EC2 client exception while setting
  # up for the Lambda function.
  class EC2UnexpectedException < ServiceError
    json_error EC2UnexpectedExceptionPayload, message: message, message_key: "Message"
  end

  struct EFSIOExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # An error occurred when reading from or writing to a connected file
  # system.
  class EFSIOException < ServiceError
    json_error EFSIOExceptionPayload, message: message, message_key: "Message"
  end

  struct EFSMountConnectivityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Lambda function couldn't make a network connection to the configured
  # file system.
  class EFSMountConnectivityException < ServiceError
    json_error EFSMountConnectivityExceptionPayload, message: message, message_key: "Message"
  end

  struct EFSMountFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Lambda function couldn't mount the configured file system due to a
  # permission or configuration issue.
  class EFSMountFailureException < ServiceError
    json_error EFSMountFailureExceptionPayload, message: message, message_key: "Message"
  end

  struct EFSMountTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Lambda function made a network connection to the configured file
  # system, but the mount operation timed out.
  class EFSMountTimeoutException < ServiceError
    json_error EFSMountTimeoutExceptionPayload, message: message, message_key: "Message"
  end

  struct ENILimitReachedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Lambda couldn't create an elastic network interface in the VPC,
  # specified as part of Lambda function configuration, because the limit
  # for network interfaces has been reached. For more information, see
  # [Lambda
  # quotas](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-limits.html).
  class ENILimitReachedException < ServiceError
    json_error ENILimitReachedExceptionPayload, message: message, message_key: "Message"
  end

  struct ENINotReadyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Lambda couldn't invoke the Lambda function because the elastic network
  # interface (ENI) configured for its VPC connection isn't ready yet. Wait
  # a few moments and try the request again. For more information about VPC
  # configuration, see [Configuring a Lambda function to access resources in
  # a
  # VPC](https://docs.aws.amazon.com/lambda/latest/dg/configuration-vpc.html).
  class ENINotReadyException < ServiceError
    json_error ENINotReadyExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::EndPointType, EndPointType,
    {KafkaBootstrapServers, "KAFKA_BOOTSTRAP_SERVERS", ""},
  )

  # A function's environment variable settings. You can use environment
  # variables to adjust your function's behavior without updating code. An
  # environment variable is a pair of strings that are stored in a
  # function's version-specific configuration.
  class Environment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Environment variable key-value pairs. For more information, see [Using
    # Lambda environment
    # variables](https://docs.aws.amazon.com/lambda/latest/dg/configuration-envvars.html).
    member variables : ::Hash(::String, ::String), "Variables"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " variables="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Error messages for environment variables that couldn't be applied.
  class EnvironmentError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code.
    member error_code : ::String, "ErrorCode"

    # The error message.
    member message : ::String, "Message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error_code="
      @error_code.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The results of an operation to update or read environment variables. If
  # the operation succeeds, the response contains the environment variables.
  # If it fails, the response contains details about the error.
  class EnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Environment variable key-value pairs. Omitted from CloudTrail logs.
    member variables : ::Hash(::String, ::String), "Variables"

    # Error messages for environment variables that couldn't be applied.
    member error : AWS::Lambda::EnvironmentError, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " variables="
      io << "[REDACTED]"
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The size of the function's `/tmp` directory in MB. The default value is
  # 512, but can be any whole number between 512 and 10,240 MB. For
  # functions that use `AcceleratorConfig`, the maximum is 32,768 MB. For
  # more information, see [Configuring ephemeral storage
  # (console)](https://docs.aws.amazon.com/lambda/latest/dg/configuration-function-common.html#configuration-ephemeral-storage).
  class EphemeralStorage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The size of the function's `/tmp` directory.
    member size : ::Int32, "Size", required: true

    define_shape_methods
  end

  # An object that contains error information.
  class ErrorObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A human-readable error message.
    member error_message : ::String, "ErrorMessage"

    # The error type.
    member error_type : ::String, "ErrorType"

    # Machine-readable error data.
    member error_data : ::String, "ErrorData"

    # Stack trace information for the error.
    member stack_trace : ::Array(::String), "StackTrace"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error_message="
      io << "[REDACTED]"
      io << ", error_type="
      io << "[REDACTED]"
      io << ", error_data="
      io << "[REDACTED]"
      io << ", stack_trace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An event that occurred during the execution of a durable function.
  class Event
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of event that occurred.
    member event_type : (AWS::Lambda::EventType | ::String), "EventType", converter: AWS::Lambda::Converters::EventType

    # The subtype of the event, providing additional categorization.
    member sub_type : ::String, "SubType"

    # The unique identifier for this event. Event IDs increment
    # sequentially.
    member event_id : ::Int32, "EventId", default: 1

    # The unique identifier for this operation.
    member id : ::String, "Id"

    # The customer-provided name for this operation.
    member name : ::String, "Name"

    # The date and time when this event occurred, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member event_timestamp : ::Time, "EventTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The unique identifier of the parent operation, if this operation is
    # running within a child context.
    member parent_id : ::String, "ParentId"

    # Details about an execution that started.
    member execution_started_details : AWS::Lambda::ExecutionStartedDetails, "ExecutionStartedDetails"

    # Details about an execution that succeeded.
    member execution_succeeded_details : AWS::Lambda::ExecutionSucceededDetails, "ExecutionSucceededDetails"

    # Details about an execution that failed.
    member execution_failed_details : AWS::Lambda::ExecutionFailedDetails, "ExecutionFailedDetails"

    # Details about an execution that timed out.
    member execution_timed_out_details : AWS::Lambda::ExecutionTimedOutDetails, "ExecutionTimedOutDetails"

    # Details about an execution that was stopped.
    member execution_stopped_details : AWS::Lambda::ExecutionStoppedDetails, "ExecutionStoppedDetails"

    # Details about a context that started.
    member context_started_details : AWS::Lambda::ContextStartedDetails, "ContextStartedDetails"

    # Details about a context that succeeded.
    member context_succeeded_details : AWS::Lambda::ContextSucceededDetails, "ContextSucceededDetails"

    # Details about a context that failed.
    member context_failed_details : AWS::Lambda::ContextFailedDetails, "ContextFailedDetails"

    # Details about a wait operation that started.
    member wait_started_details : AWS::Lambda::WaitStartedDetails, "WaitStartedDetails"

    # Details about a wait operation that succeeded.
    member wait_succeeded_details : AWS::Lambda::WaitSucceededDetails, "WaitSucceededDetails"

    # Details about a wait operation that was cancelled.
    member wait_cancelled_details : AWS::Lambda::WaitCancelledDetails, "WaitCancelledDetails"

    # Details about a step that started.
    member step_started_details : AWS::Lambda::StepStartedDetails, "StepStartedDetails"

    # Details about a step that succeeded.
    member step_succeeded_details : AWS::Lambda::StepSucceededDetails, "StepSucceededDetails"

    # Details about a step that failed.
    member step_failed_details : AWS::Lambda::StepFailedDetails, "StepFailedDetails"

    member chained_invoke_started_details : AWS::Lambda::ChainedInvokeStartedDetails, "ChainedInvokeStartedDetails"

    # Details about a chained invocation that succeeded.
    member chained_invoke_succeeded_details : AWS::Lambda::ChainedInvokeSucceededDetails, "ChainedInvokeSucceededDetails"

    member chained_invoke_failed_details : AWS::Lambda::ChainedInvokeFailedDetails, "ChainedInvokeFailedDetails"

    # Details about a chained invocation that timed out.
    member chained_invoke_timed_out_details : AWS::Lambda::ChainedInvokeTimedOutDetails, "ChainedInvokeTimedOutDetails"

    # Details about a chained invocation that was stopped.
    member chained_invoke_stopped_details : AWS::Lambda::ChainedInvokeStoppedDetails, "ChainedInvokeStoppedDetails"

    member callback_started_details : AWS::Lambda::CallbackStartedDetails, "CallbackStartedDetails"

    member callback_succeeded_details : AWS::Lambda::CallbackSucceededDetails, "CallbackSucceededDetails"

    member callback_failed_details : AWS::Lambda::CallbackFailedDetails, "CallbackFailedDetails"

    member callback_timed_out_details : AWS::Lambda::CallbackTimedOutDetails, "CallbackTimedOutDetails"

    # Details about a function invocation that completed.
    member invocation_completed_details : AWS::Lambda::InvocationCompletedDetails, "InvocationCompletedDetails"

    # The details of an `ExecutionPaused` event.
    member execution_paused_details : AWS::Lambda::ExecutionPausedDetails, "ExecutionPausedDetails"

    # The details of an `ExecutionResumed` event.
    member execution_resumed_details : AWS::Lambda::ExecutionResumedDetails, "ExecutionResumedDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_type="
      @event_type.inspect(io)
      io << ", sub_type="
      @sub_type.inspect(io)
      io << ", event_id="
      @event_id.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", event_timestamp="
      @event_timestamp.inspect(io)
      io << ", parent_id="
      @parent_id.inspect(io)
      io << ", execution_started_details="
      io << "[REDACTED]"
      io << ", execution_succeeded_details="
      io << "[REDACTED]"
      io << ", execution_failed_details="
      io << "[REDACTED]"
      io << ", execution_timed_out_details="
      io << "[REDACTED]"
      io << ", execution_stopped_details="
      io << "[REDACTED]"
      io << ", context_started_details="
      @context_started_details.inspect(io)
      io << ", context_succeeded_details="
      io << "[REDACTED]"
      io << ", context_failed_details="
      io << "[REDACTED]"
      io << ", wait_started_details="
      @wait_started_details.inspect(io)
      io << ", wait_succeeded_details="
      @wait_succeeded_details.inspect(io)
      io << ", wait_cancelled_details="
      io << "[REDACTED]"
      io << ", step_started_details="
      @step_started_details.inspect(io)
      io << ", step_succeeded_details="
      io << "[REDACTED]"
      io << ", step_failed_details="
      io << "[REDACTED]"
      io << ", chained_invoke_started_details="
      io << "[REDACTED]"
      io << ", chained_invoke_succeeded_details="
      io << "[REDACTED]"
      io << ", chained_invoke_failed_details="
      io << "[REDACTED]"
      io << ", chained_invoke_timed_out_details="
      io << "[REDACTED]"
      io << ", chained_invoke_stopped_details="
      io << "[REDACTED]"
      io << ", callback_started_details="
      @callback_started_details.inspect(io)
      io << ", callback_succeeded_details="
      io << "[REDACTED]"
      io << ", callback_failed_details="
      io << "[REDACTED]"
      io << ", callback_timed_out_details="
      io << "[REDACTED]"
      io << ", invocation_completed_details="
      io << "[REDACTED]"
      io << ", execution_paused_details="
      io << "[REDACTED]"
      io << ", execution_resumed_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Error information for an event.
  class EventError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error payload.
    member payload : AWS::Lambda::ErrorObject, "Payload"

    # Indicates if the error payload was truncated due to size limits.
    member truncated : ::Bool, "Truncated"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payload="
      io << "[REDACTED]"
      io << ", truncated="
      @truncated.inspect(io)
      io << ">"
    end
  end

  # Input information for an event.
  class EventInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The input payload.
    member payload : ::String, "Payload"

    # Indicates if the error payload was truncated due to size limits.
    member truncated : ::Bool, "Truncated"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payload="
      io << "[REDACTED]"
      io << ", truncated="
      @truncated.inspect(io)
      io << ">"
    end
  end

  # The reason for pausing a durable execution, as recorded in the execution
  # history.
  class EventPauseReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason that you provided when you paused the execution. This field
    # is only present if you set `IncludeExecutionData` to `true` in the
    # request.
    member payload : ::String, "Payload"

    # Specifies whether Lambda omitted the reason from the response because
    # `IncludeExecutionData` is `false`.
    member truncated : ::Bool, "Truncated"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payload="
      io << "[REDACTED]"
      io << ", truncated="
      @truncated.inspect(io)
      io << ">"
    end
  end

  # Result information for an event.
  class EventResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The result payload.
    member payload : ::String, "Payload"

    # Indicates if the error payload was truncated due to size limits.
    member truncated : ::Bool, "Truncated"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payload="
      io << "[REDACTED]"
      io << ", truncated="
      @truncated.inspect(io)
      io << ">"
    end
  end

  # The reason for resuming a durable execution, as recorded in the
  # execution history.
  class EventResumeReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason that you provided when you resumed the execution. This
    # field is only present if you set `IncludeExecutionData` to `true` in
    # the request.
    member payload : ::String, "Payload"

    # Specifies whether Lambda omitted the reason from the response because
    # `IncludeExecutionData` is `false`.
    member truncated : ::Bool, "Truncated"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payload="
      io << "[REDACTED]"
      io << ", truncated="
      @truncated.inspect(io)
      io << ">"
    end
  end

  # A mapping between an Amazon Web Services resource and a Lambda function.
  # For details, see CreateEventSourceMapping.
  class EventSourceMappingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the event source mapping.
    member uuid : ::String, "UUID"

    # The position in a stream from which to start reading. Required for
    # Amazon Kinesis and Amazon DynamoDB Stream event sources.
    # `AT_TIMESTAMP` is supported only for Amazon Kinesis streams, Amazon
    # DocumentDB, Amazon MSK, and self-managed Apache Kafka.
    member starting_position : (AWS::Lambda::EventSourcePosition | ::String), "StartingPosition", converter: AWS::Lambda::Converters::EventSourcePosition

    # With `StartingPosition` set to `AT_TIMESTAMP`, the time from which to
    # start reading. `StartingPositionTimestamp` cannot be in the future.
    member starting_position_timestamp : ::Time, "StartingPositionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of records in each batch that Lambda pulls from
    # your stream or queue and sends to your function. Lambda passes all of
    # the records in the batch to the function in a single call, up to the
    # payload limit for synchronous invocation (6 MB).
    #
    # Default value: Varies by service. For Amazon SQS, the default is 10.
    # For all other services, the default is 100.
    #
    # Related setting: When you set `BatchSize` to a value greater than 10,
    # you must set `MaximumBatchingWindowInSeconds` to at least 1.
    member batch_size : ::Int32, "BatchSize"

    # The maximum amount of time, in seconds, that Lambda spends gathering
    # records before invoking the function. You can configure
    # `MaximumBatchingWindowInSeconds` to any value from 0 seconds to 300
    # seconds in increments of seconds.
    #
    # For streams and Amazon SQS event sources, the default batching window
    # is 0 seconds. For Amazon MSK, Self-managed Apache Kafka, Amazon MQ,
    # and DocumentDB event sources, the default batching window is 500 ms.
    # Note that because you can only change `MaximumBatchingWindowInSeconds`
    # in increments of seconds, you cannot revert back to the 500 ms default
    # batching window after you have changed it. To restore the default
    # batching window, you must create a new event source mapping.
    #
    # Related setting: For streams and Amazon SQS event sources, when you
    # set `BatchSize` to a value greater than 10, you must set
    # `MaximumBatchingWindowInSeconds` to at least 1.
    #
    # For Amazon SQS FIFO queues, you can set a batching window greater than
    # 0 seconds only if the event source mapping uses provisioned mode.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    # (Kinesis and DynamoDB Streams only) The number of batches to process
    # concurrently from each shard. The default value is 1.
    member parallelization_factor : ::Int32, "ParallelizationFactor"

    # The Amazon Resource Name (ARN) of the event source.
    member event_source_arn : ::String, "EventSourceArn"

    # An object that defines the filter criteria that determine whether
    # Lambda should process an event. For more information, see [Lambda
    # event
    # filtering](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventfiltering.html).
    #
    # If filter criteria is encrypted, this field shows up as `null` in the
    # response of ListEventSourceMapping API calls. You can view this field
    # in plaintext in the response of GetEventSourceMapping and
    # DeleteEventSourceMapping calls if you have `kms:Decrypt` permissions
    # for the correct KMS key.
    member filter_criteria : AWS::Lambda::FilterCriteria, "FilterCriteria"

    # An object that contains details about an error related to filter
    # criteria encryption.
    member filter_criteria_error : AWS::Lambda::FilterCriteriaError, "FilterCriteriaError"

    # The ARN of the Key Management Service (KMS) customer managed key that
    # Lambda uses to encrypt your function's [filter
    # criteria](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventfiltering.html#filtering-basics).
    member kms_key_arn : ::String, "KMSKeyArn"

    # The metrics configuration for your event source. For more information,
    # see [Event source mapping
    # metrics](https://docs.aws.amazon.com/lambda/latest/dg/monitoring-metrics-types.html#event-source-mapping-metrics).
    member metrics_config : AWS::Lambda::EventSourceMappingMetricsConfig, "MetricsConfig"

    # (Amazon MSK, and self-managed Apache Kafka only) The logging
    # configuration for your event source. For more information, see [Event
    # source mapping
    # logging](https://docs.aws.amazon.com/lambda/latest/dg/esm-logging.html).
    member logging_config : AWS::Lambda::EventSourceMappingLoggingConfig, "LoggingConfig"

    # (Amazon SQS only) The scaling configuration for the event source. For
    # more information, see [Configuring maximum concurrency for Amazon SQS
    # event
    # sources](https://docs.aws.amazon.com/lambda/latest/dg/with-sqs.html#events-sqs-max-concurrency).
    member scaling_config : AWS::Lambda::ScalingConfig, "ScalingConfig"

    # The ARN of the Lambda function.
    member function_arn : ::String, "FunctionArn"

    # The date that the event source mapping was last updated or that its
    # state changed.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter

    # The result of the event source mapping's last processing attempt.
    member last_processing_result : ::String, "LastProcessingResult"

    # The state of the event source mapping. It can be one of the following:
    # `Creating`, `Enabling`, `Enabled`, `Disabling`, `Disabled`,
    # `Updating`, or `Deleting`.
    member state : ::String, "State"

    # Indicates whether a user or Lambda made the last change to the event
    # source mapping.
    member state_transition_reason : ::String, "StateTransitionReason"

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka)
    # A configuration object that specifies the destination of an event
    # after Lambda processes it.
    member destination_config : AWS::Lambda::DestinationConfig, "DestinationConfig"

    # The name of the Kafka topic.
    member topics : ::Array(::String), "Topics"

    # (Amazon MQ) The name of the Amazon MQ broker destination queue to
    # consume.
    member queues : ::Array(::String), "Queues"

    # An array of the authentication protocol, VPC components, or virtual
    # host to secure and define your event source.
    member source_access_configurations : ::Array(AWS::Lambda::SourceAccessConfiguration), "SourceAccessConfigurations"

    # The self-managed Apache Kafka cluster for your event source.
    member self_managed_event_source : AWS::Lambda::SelfManagedEventSource, "SelfManagedEventSource"

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka)
    # Discard records older than the specified age. The default value is -1,
    # which sets the maximum age to infinite. When the value is set to
    # infinite, Lambda never discards old records.
    #
    # **Note:**
    #
    # The minimum valid value for maximum record age is 60s. Although values
    # less than 60 and greater than -1 fall within the parameter's absolute
    # range, they are not allowed
    member maximum_record_age_in_seconds : ::Int32, "MaximumRecordAgeInSeconds"

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka)
    # If the function returns an error, split the batch in two and retry.
    # The default value is false.
    member bisect_batch_on_function_error : ::Bool, "BisectBatchOnFunctionError"

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka)
    # Discard records after the specified number of retries. The default
    # value is -1, which sets the maximum number of retries to infinite.
    # When MaximumRetryAttempts is infinite, Lambda retries failed records
    # until the record expires in the event source.
    member maximum_retry_attempts : ::Int32, "MaximumRetryAttempts"

    # (Kinesis and DynamoDB Streams only) The duration in seconds of a
    # processing window for DynamoDB and Kinesis Streams event sources. A
    # value of 0 seconds indicates no tumbling window.
    member tumbling_window_in_seconds : ::Int32, "TumblingWindowInSeconds"

    # (Kinesis, DynamoDB Streams, Amazon MSK, self-managed Apache Kafka, and
    # Amazon SQS) A list of current response type enums applied to the event
    # source mapping.
    member function_response_types : ::Array((AWS::Lambda::FunctionResponseType | ::String)), "FunctionResponseTypes", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::FunctionResponseType)

    # Specific configuration settings for an Amazon Managed Streaming for
    # Apache Kafka (Amazon MSK) event source.
    member amazon_managed_kafka_event_source_config : AWS::Lambda::AmazonManagedKafkaEventSourceConfig, "AmazonManagedKafkaEventSourceConfig"

    # Specific configuration settings for a self-managed Apache Kafka event
    # source.
    member self_managed_kafka_event_source_config : AWS::Lambda::SelfManagedKafkaEventSourceConfig, "SelfManagedKafkaEventSourceConfig"

    # Specific configuration settings for a DocumentDB event source.
    member document_db_event_source_config : AWS::Lambda::DocumentDBEventSourceConfig, "DocumentDBEventSourceConfig"

    # The Amazon Resource Name (ARN) of the event source mapping.
    member event_source_mapping_arn : ::String, "EventSourceMappingArn"

    # (Amazon SQS, Amazon MSK, and self-managed Apache Kafka only) The
    # provisioned mode configuration for the event source. For more
    # information, see [provisioned
    # mode](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventsourcemapping.html#invocation-eventsourcemapping-provisioned-mode).
    member provisioned_poller_config : AWS::Lambda::ProvisionedPollerConfig, "ProvisionedPollerConfig"

    define_shape_methods
  end

  # (Amazon MSK, and self-managed Apache Kafka only) The logging
  # configuration for your event source. Use this configuration object to
  # define the level of logs for your event source mapping.
  class EventSourceMappingLoggingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The log level you want your event source mapping to use. Lambda event
    # poller only sends system logs at the selected level of detail and
    # lower, where `DEBUG` is the highest level and `WARN` is the lowest.
    # For more information about these metrics, see [Event source mapping
    # logging](https://docs.aws.amazon.com/lambda/latest/dg/esm-logging.html).
    member system_log_level : (AWS::Lambda::EventSourceMappingSystemLogLevel | ::String), "SystemLogLevel", converter: AWS::Lambda::Converters::EventSourceMappingSystemLogLevel

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::EventSourceMappingMetric, EventSourceMappingMetric,
    {EventCount, "EventCount", ""},
    {ErrorCount, "ErrorCount", ""},
    {KafkaMetrics, "KafkaMetrics", ""},
  )

  # The metrics configuration for your event source. Use this configuration
  # object to define which metrics you want your event source mapping to
  # produce.
  class EventSourceMappingMetricsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The metrics you want your event source mapping to produce, including
    # `EventCount`, `ErrorCount`, `KafkaMetrics`.
    #
    # - `EventCount` to receive metrics related to the number of events
    #   processed by your event source mapping.
    # - `ErrorCount` (Amazon MSK and self-managed Apache Kafka) to receive
    #   metrics related to the number of errors in your event source mapping
    #   processing.
    # - `KafkaMetrics` (Amazon MSK and self-managed Apache Kafka) to receive
    #   metrics related to the Kafka consumers from your event source
    #   mapping.
    #
    # For more information about these metrics, see [Event source mapping
    # metrics](https://docs.aws.amazon.com/lambda/latest/dg/monitoring-metrics-types.html#event-source-mapping-metrics).
    member metrics : ::Array((AWS::Lambda::EventSourceMappingMetric | ::String)), "Metrics", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::EventSourceMappingMetric)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::EventSourceMappingSystemLogLevel, EventSourceMappingSystemLogLevel,
    {Debug, "DEBUG", ""},
    {Info, "INFO", ""},
    {Warn, "WARN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::EventSourcePosition, EventSourcePosition,
    {TrimHorizon, "TRIM_HORIZON", ""},
    {Latest, "LATEST", ""},
    {AtTimestamp, "AT_TIMESTAMP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::EventType, EventType,
    {ExecutionStarted, "ExecutionStarted", ""},
    {ExecutionSucceeded, "ExecutionSucceeded", ""},
    {ExecutionFailed, "ExecutionFailed", ""},
    {ExecutionTimedOut, "ExecutionTimedOut", ""},
    {ExecutionStopped, "ExecutionStopped", ""},
    {ContextStarted, "ContextStarted", ""},
    {ContextSucceeded, "ContextSucceeded", ""},
    {ContextFailed, "ContextFailed", ""},
    {WaitStarted, "WaitStarted", ""},
    {WaitSucceeded, "WaitSucceeded", ""},
    {WaitCancelled, "WaitCancelled", ""},
    {StepStarted, "StepStarted", ""},
    {StepSucceeded, "StepSucceeded", ""},
    {StepFailed, "StepFailed", ""},
    {ChainedInvokeStarted, "ChainedInvokeStarted", ""},
    {ChainedInvokeSucceeded, "ChainedInvokeSucceeded", ""},
    {ChainedInvokeFailed, "ChainedInvokeFailed", ""},
    {ChainedInvokeTimedOut, "ChainedInvokeTimedOut", ""},
    {ChainedInvokeStopped, "ChainedInvokeStopped", ""},
    {CallbackStarted, "CallbackStarted", ""},
    {CallbackSucceeded, "CallbackSucceeded", ""},
    {CallbackFailed, "CallbackFailed", ""},
    {CallbackTimedOut, "CallbackTimedOut", ""},
    {InvocationCompleted, "InvocationCompleted", ""},
    {ExecutionPaused, "ExecutionPaused", ""},
    {ExecutionResumed, "ExecutionResumed", ""},
  )

  # Information about a [durable
  # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html).
  class Execution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the durable execution, if this
    # execution is a durable execution.
    member durable_execution_arn : ::String, "DurableExecutionArn", required: true

    # **Required.**
    # The unique name of the durable execution, if one was provided when the
    # execution was started.
    member durable_execution_name : ::String, "DurableExecutionName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda function.
    member function_arn : ::String, "FunctionArn", required: true

    # **Required.**
    # The current status of the durable execution.
    member status : (AWS::Lambda::ExecutionStatus | ::String), "Status", converter: AWS::Lambda::Converters::ExecutionStatus, required: true

    # **Required.**
    # The date and time when the durable execution started, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date and time when the durable execution ended, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the Key Management Service (KMS) customer managed key that
    # is used to encrypt your durable execution's payload data, including
    # input, output, and error payloads.
    member kms_key_arn : ::String, "KMSKeyArn"

    define_shape_methods
  end

  # Details about a [durable
  # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html).
  class ExecutionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The original input payload provided for the durable execution.
    member input_payload : ::String, "InputPayload"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a failed [durable
  # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html).
  class ExecutionFailedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the execution failure.
    member error : AWS::Lambda::EventError, "Error", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a [durable
  # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html)
  # that paused. The event timestamp is when the execution paused.
  class ExecutionPausedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time when you requested the pause, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member pause_request_timestamp : ::Time, "PauseRequestTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies whether the pause also paused the execution timeout.
    member execution_timeout_paused : ::Bool, "ExecutionTimeoutPaused", required: true

    # The reason that you provided when you paused the execution.
    member reason : AWS::Lambda::EventPauseReason, "Reason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pause_request_timestamp="
      @pause_request_timestamp.inspect(io)
      io << ", execution_timeout_paused="
      @execution_timeout_paused.inspect(io)
      io << ", reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a [durable
  # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html)
  # that resumed. The event timestamp is when the execution resumed.
  class ExecutionResumedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time when you requested the resume, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member resume_request_timestamp : ::Time, "ResumeRequestTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason that you provided when you resumed the execution.
    member reason : AWS::Lambda::EventResumeReason, "Reason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resume_request_timestamp="
      @resume_request_timestamp.inspect(io)
      io << ", reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a durable execution that started.
  class ExecutionStartedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input payload provided for the durable execution.
    member input : AWS::Lambda::EventInput, "Input", required: true

    # **Required.**
    # The maximum amount of time that the durable execution is allowed to
    # run, in seconds.
    member execution_timeout : ::Int32, "ExecutionTimeout", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input="
      io << "[REDACTED]"
      io << ", execution_timeout="
      @execution_timeout.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::ExecutionStatus, ExecutionStatus,
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Stopped, "STOPPED", ""},
    {Deleting, "DELETING", ""},
    {Pausing, "PAUSING", ""},
    {Paused, "PAUSED", ""},
  )

  # Details about a [durable
  # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html)
  # that stopped.
  class ExecutionStoppedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about why the execution stopped.
    member error : AWS::Lambda::EventError, "Error", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a [durable
  # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html)
  # that succeeded.
  class ExecutionSucceededDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The response payload from the successful operation.
    member result : AWS::Lambda::EventResult, "Result", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a [durable
  # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html)
  # that timed out.
  class ExecutionTimedOutDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the execution timeout.
    member error : AWS::Lambda::EventError, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about the connection between a Lambda function and an [Amazon
  # EFS file
  # system](https://docs.aws.amazon.com/lambda/latest/dg/configuration-filesystem.html)
  # or an [Amazon S3 file
  # system](https://docs.aws.amazon.com/lambda/latest/dg/configuration-filesystem.html).
  class FileSystemConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon EFS or Amazon S3 Files
    # access point that provides access to the file system.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The path where the function can access the file system, starting with
    # `/mnt/`.
    member local_mount_path : ::String, "LocalMountPath", required: true

    # The configuration for how your function accesses data on an Amazon S3
    # file system. Valid only when the file system access point ARN is an
    # Amazon S3 Files access point. If you specify a different access point
    # type (for example, Amazon Elastic File System), the operation returns
    # an `InvalidParameterException`.
    member s3_files_config : AWS::Lambda::S3FilesConfig, "S3FilesConfig"

    define_shape_methods
  end

  # A structure within a `FilterCriteria` object that defines an event
  # filtering pattern.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter pattern. For more information on the syntax of a filter
    # pattern, see [Filter rule
    # syntax](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventfiltering.html#filtering-syntax).
    member pattern : ::String, "Pattern"

    define_shape_methods
  end

  # An object that contains the filters for an event source.
  class FilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of filters.
    member filters : ::Array(AWS::Lambda::Filter), "Filters"

    define_shape_methods
  end

  # An object that contains details about an error related to filter
  # criteria encryption.
  class FilterCriteriaError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The KMS exception that resulted from filter criteria encryption or
    # decryption.
    member error_code : ::String, "ErrorCode"

    # The error message.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::FullDocument, FullDocument,
    {UpdateLookup, "UpdateLookup", ""},
    {Default, "Default", ""},
  )

  # The code for the Lambda function. You can either specify an object in
  # Amazon S3, upload a .zip file archive deployment package directly, or
  # specify the URI of a container image.
  class FunctionCode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The base64-encoded contents of the deployment package. Amazon Web
    # Services SDK and CLI clients handle the encoding for you.
    member zip_file : ::Bytes, "ZipFile", converter: AWS::JSON::Base64Converter

    # An Amazon S3 bucket in the same Amazon Web Services Region as your
    # function. The bucket can be in a different Amazon Web Services
    # account.
    member s3_bucket : ::String, "S3Bucket"

    # The Amazon S3 key of the deployment package.
    member s3_key : ::String, "S3Key"

    # For versioned objects, the version of the deployment package object to
    # use.
    member s3_object_version : ::String, "S3ObjectVersion"

    # Specifies how the deployment package is stored. Valid values:
    #
    # - `COPY` (default) – Uploads a copy of your deployment package to
    #   Lambda.
    # - `REFERENCE` – Lambda references the deployment package from the
    #   specified Amazon S3 bucket.
    member s3_object_storage_mode : (AWS::Lambda::S3ObjectStorageMode | ::String), "S3ObjectStorageMode", converter: AWS::Lambda::Converters::S3ObjectStorageMode

    # URI of a [container
    # image](https://docs.aws.amazon.com/lambda/latest/dg/lambda-images.html)
    # in the Amazon ECR registry.
    member image_uri : ::String, "ImageUri"

    # The ARN of the Key Management Service (KMS) customer managed key
    # that's used to encrypt your function's .zip deployment package. If you
    # don't provide a customer managed key, Lambda uses an [Amazon Web
    # Services owned
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-cmk).
    member source_kms_key_arn : ::String, "SourceKMSKeyArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " zip_file="
      io << "[REDACTED]"
      io << ", s3_bucket="
      @s3_bucket.inspect(io)
      io << ", s3_key="
      @s3_key.inspect(io)
      io << ", s3_object_version="
      @s3_object_version.inspect(io)
      io << ", s3_object_storage_mode="
      @s3_object_storage_mode.inspect(io)
      io << ", image_uri="
      @image_uri.inspect(io)
      io << ", source_kms_key_arn="
      @source_kms_key_arn.inspect(io)
      io << ">"
    end
  end

  # Details about a function's deployment package.
  class FunctionCodeLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service that's hosting the file.
    member repository_type : ::String, "RepositoryType"

    # A presigned URL that you can use to download the deployment package.
    member location : ::String, "Location"

    # URI of a container image in the Amazon ECR registry.
    member image_uri : ::String, "ImageUri"

    # The resolved URI for the image.
    member resolved_image_uri : ::String, "ResolvedImageUri"

    # The resolved Amazon S3 object that contains the deployment package.
    member resolved_s3_object : AWS::Lambda::ResolvedS3Object, "ResolvedS3Object"

    # The ARN of the Key Management Service (KMS) customer managed key
    # that's used to encrypt your function's .zip deployment package. If you
    # don't provide a customer managed key, Lambda uses an [Amazon Web
    # Services owned
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-cmk).
    member source_kms_key_arn : ::String, "SourceKMSKeyArn"

    # An object that contains details about an error related to function
    # deployment package retrieval.
    member error : AWS::Lambda::FunctionCodeLocationError, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " repository_type="
      @repository_type.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", image_uri="
      @image_uri.inspect(io)
      io << ", resolved_image_uri="
      @resolved_image_uri.inspect(io)
      io << ", resolved_s3_object="
      @resolved_s3_object.inspect(io)
      io << ", source_kms_key_arn="
      @source_kms_key_arn.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about an error that occurred when Lambda attempted to
  # retrieve a function's deployment package.
  class FunctionCodeLocationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code that identifies why Lambda failed to retrieve the
    # deployment package.
    member error_code : ::String, "ErrorCode"

    # The human-readable message that describes why Lambda failed to
    # retrieve the deployment package.
    member message : ::String, "Message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error_code="
      @error_code.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a function's configuration.
  class FunctionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the function.
    member function_name : ::String, "FunctionName"

    # The function's Amazon Resource Name (ARN).
    member function_arn : ::String, "FunctionArn"

    # The identifier of the function's
    # [runtime](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html).
    # Runtime is required if the deployment package is a .zip file archive.
    # Specifying a runtime results in an error if you're deploying a
    # function using a container image.
    #
    # The following list includes deprecated runtimes. Lambda blocks
    # creating new functions and updating existing functions shortly after
    # each runtime is deprecated. For more information, see [Runtime use
    # after
    # deprecation](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtime-deprecation-levels).
    #
    # For a list of all currently supported runtimes, see [Supported
    # runtimes](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtimes-supported).
    member runtime : (AWS::Lambda::Runtime | ::String), "Runtime", converter: AWS::Lambda::Converters::Runtime

    # The function's execution role.
    member role : ::String, "Role"

    # The function that Lambda calls to begin running your function.
    member handler : ::String, "Handler"

    # The size of the function's deployment package, in bytes.
    member code_size : ::Int64, "CodeSize", default: 0_i64

    # The function's description.
    member description : ::String, "Description"

    # The amount of time in seconds that Lambda allows a function to run
    # before stopping it.
    member timeout : ::Int32, "Timeout"

    # The amount of memory available to the function at runtime.
    member memory_size : ::Int32, "MemorySize"

    # The date and time that the function was last updated, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member last_modified : ::String, "LastModified"

    # The SHA256 hash of the function's deployment package.
    member code_sha256 : ::String, "CodeSha256"

    # The version of the Lambda function.
    member version : ::String, "Version"

    # The function's networking configuration.
    member vpc_config : AWS::Lambda::VpcConfigResponse, "VpcConfig"

    # The function's dead letter queue.
    member dead_letter_config : AWS::Lambda::DeadLetterConfig, "DeadLetterConfig"

    # The function's [environment
    # variables](https://docs.aws.amazon.com/lambda/latest/dg/configuration-envvars.html).
    # Omitted from CloudTrail logs.
    member environment : AWS::Lambda::EnvironmentResponse, "Environment"

    # The ARN of the Key Management Service (KMS) customer managed key
    # that's used to encrypt the following resources:
    #
    # - The function's [environment
    #   variables](https://docs.aws.amazon.com/lambda/latest/dg/configuration-envvars.html#configuration-envvars-encryption).
    # - The function's [Lambda
    #   SnapStart](https://docs.aws.amazon.com/lambda/latest/dg/snapstart-security.html)
    #   snapshots.
    # - When used with `SourceKMSKeyArn`, the unzipped version of the .zip
    #   deployment package that's used for function invocations. For more
    #   information, see [Specifying a customer managed key for
    #   Lambda](https://docs.aws.amazon.com/lambda/latest/dg/encrypt-zip-package.html#enable-zip-custom-encryption).
    # - The optimized version of the container image that's used for
    #   function invocations. Note that this is not the same key that's used
    #   to protect your container image in the Amazon Elastic Container
    #   Registry (Amazon ECR). For more information, see [Function
    #   lifecycle](https://docs.aws.amazon.com/lambda/latest/dg/images-create.html#images-lifecycle).
    #
    # If you don't provide a customer managed key, Lambda uses an [Amazon
    # Web Services owned
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-cmk)
    # or an [Amazon Web Services managed
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-cmk).
    member kms_key_arn : ::String, "KMSKeyArn"

    # The function's X-Ray tracing configuration.
    member tracing_config : AWS::Lambda::TracingConfigResponse, "TracingConfig"

    # For Lambda@Edge functions, the ARN of the main function.
    member master_arn : ::String, "MasterArn"

    # The latest updated revision of the function or alias.
    member revision_id : ::String, "RevisionId"

    # The function's
    # [layers](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
    member layers : ::Array(AWS::Lambda::Layer), "Layers"

    # The current state of the function. When the state is `Inactive`, you
    # can reactivate the function by invoking it.
    member state : (AWS::Lambda::State | ::String), "State", converter: AWS::Lambda::Converters::State

    # The reason for the function's current state.
    member state_reason : ::String, "StateReason"

    # The reason code for the function's current state. When the code is
    # `Creating`, you can't invoke or modify the function.
    member state_reason_code : (AWS::Lambda::StateReasonCode | ::String), "StateReasonCode", converter: AWS::Lambda::Converters::StateReasonCode

    # The status of the last update that was performed on the function. This
    # is first set to `Successful` after function creation completes.
    member last_update_status : (AWS::Lambda::LastUpdateStatus | ::String), "LastUpdateStatus", converter: AWS::Lambda::Converters::LastUpdateStatus

    # The reason for the last update that was performed on the function.
    member last_update_status_reason : ::String, "LastUpdateStatusReason"

    # The reason code for the last update that was performed on the
    # function.
    member last_update_status_reason_code : (AWS::Lambda::LastUpdateStatusReasonCode | ::String), "LastUpdateStatusReasonCode", converter: AWS::Lambda::Converters::LastUpdateStatusReasonCode

    # Connection settings for an [Amazon EFS file
    # system](https://docs.aws.amazon.com/lambda/latest/dg/configuration-filesystem.html)
    # or an [Amazon S3 file
    # system](https://docs.aws.amazon.com/lambda/latest/dg/configuration-filesystem.html).
    member file_system_configs : ::Array(AWS::Lambda::FileSystemConfig), "FileSystemConfigs"

    # The ARN of the signing profile version.
    member signing_profile_version_arn : ::String, "SigningProfileVersionArn"

    # The ARN of the signing job.
    member signing_job_arn : ::String, "SigningJobArn"

    # The type of deployment package. Set to `Image` for container image and
    # set `Zip` for .zip file archive.
    member package_type : (AWS::Lambda::PackageType | ::String), "PackageType", converter: AWS::Lambda::Converters::PackageType

    # The function's image configuration values.
    member image_config_response : AWS::Lambda::ImageConfigResponse, "ImageConfigResponse"

    # The instruction set architecture that the function supports.
    # Architecture is a string array with one of the valid values. The
    # default architecture value is `x86_64`.
    member architectures : ::Array((AWS::Lambda::Architecture | ::String)), "Architectures", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::Architecture)

    # The size of the function's `/tmp` directory in MB. The default value
    # is 512, but can be any whole number between 512 and 10,240 MB. For
    # functions that use `AcceleratorConfig`, the maximum is 32,768 MB. For
    # more information, see [Configuring ephemeral storage
    # (console)](https://docs.aws.amazon.com/lambda/latest/dg/configuration-function-common.html#configuration-ephemeral-storage).
    member ephemeral_storage : AWS::Lambda::EphemeralStorage, "EphemeralStorage"

    # Set `ApplyOn` to `PublishedVersions` to create a snapshot of the
    # initialized execution environment when you publish a function version.
    # For more information, see [Improving startup performance with Lambda
    # SnapStart](https://docs.aws.amazon.com/lambda/latest/dg/snapstart.html).
    member snap_start : AWS::Lambda::SnapStartResponse, "SnapStart"

    # The ARN of the runtime and any errors that occured.
    member runtime_version_config : AWS::Lambda::RuntimeVersionConfig, "RuntimeVersionConfig"

    # The function's Amazon CloudWatch Logs configuration settings.
    member logging_config : AWS::Lambda::LoggingConfig, "LoggingConfig"

    # The function's tenant isolation configuration settings. Determines
    # whether the Lambda function runs on a shared or dedicated
    # infrastructure per unique tenant.
    member tenancy_config : AWS::Lambda::TenancyConfig, "TenancyConfig"

    # Configuration for the capacity provider that manages compute resources
    # for Lambda functions.
    member capacity_provider_config : AWS::Lambda::CapacityProviderConfig, "CapacityProviderConfig"

    # The SHA256 hash of the function configuration.
    member config_sha256 : ::String, "ConfigSha256"

    # The function's durable execution configuration settings, if the
    # function is configured for durability.
    member durable_config : AWS::Lambda::DurableConfig, "DurableConfig"

    # The customer-managed runtime configuration for your function.
    # Specifies the customer-managed runtime and the runtime alias that your
    # function uses.
    member runtime_config : AWS::Lambda::FunctionRuntimeConfig, "RuntimeConfig"

    # The accelerator resource settings for a Lambda execution environment,
    # including the amount of accelerator memory to allocate. To use an
    # accelerator, the function must also have a capacity provider
    # configuration (`CapacityProviderConfig`) for Lambda Managed Instances.
    member accelerator_config : AWS::Lambda::AcceleratorConfig, "AcceleratorConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " function_name="
      @function_name.inspect(io)
      io << ", function_arn="
      @function_arn.inspect(io)
      io << ", runtime="
      @runtime.inspect(io)
      io << ", role="
      @role.inspect(io)
      io << ", handler="
      @handler.inspect(io)
      io << ", code_size="
      @code_size.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", timeout="
      @timeout.inspect(io)
      io << ", memory_size="
      @memory_size.inspect(io)
      io << ", last_modified="
      @last_modified.inspect(io)
      io << ", code_sha256="
      @code_sha256.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", dead_letter_config="
      @dead_letter_config.inspect(io)
      io << ", environment="
      io << "[REDACTED]"
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", tracing_config="
      @tracing_config.inspect(io)
      io << ", master_arn="
      @master_arn.inspect(io)
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ", layers="
      @layers.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", state_reason="
      @state_reason.inspect(io)
      io << ", state_reason_code="
      @state_reason_code.inspect(io)
      io << ", last_update_status="
      @last_update_status.inspect(io)
      io << ", last_update_status_reason="
      @last_update_status_reason.inspect(io)
      io << ", last_update_status_reason_code="
      @last_update_status_reason_code.inspect(io)
      io << ", file_system_configs="
      @file_system_configs.inspect(io)
      io << ", signing_profile_version_arn="
      @signing_profile_version_arn.inspect(io)
      io << ", signing_job_arn="
      @signing_job_arn.inspect(io)
      io << ", package_type="
      @package_type.inspect(io)
      io << ", image_config_response="
      io << "[REDACTED]"
      io << ", architectures="
      @architectures.inspect(io)
      io << ", ephemeral_storage="
      @ephemeral_storage.inspect(io)
      io << ", snap_start="
      @snap_start.inspect(io)
      io << ", runtime_version_config="
      io << "[REDACTED]"
      io << ", logging_config="
      @logging_config.inspect(io)
      io << ", tenancy_config="
      @tenancy_config.inspect(io)
      io << ", capacity_provider_config="
      @capacity_provider_config.inspect(io)
      io << ", config_sha256="
      @config_sha256.inspect(io)
      io << ", durable_config="
      @durable_config.inspect(io)
      io << ", runtime_config="
      @runtime_config.inspect(io)
      io << ", accelerator_config="
      @accelerator_config.inspect(io)
      io << ">"
    end
  end

  class FunctionEventInvokeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time that the configuration was last updated.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the function.
    member function_arn : ::String, "FunctionArn"

    # The maximum number of times to retry when the function returns an
    # error.
    member maximum_retry_attempts : ::Int32, "MaximumRetryAttempts"

    # The maximum age of a request that Lambda sends to a function for
    # processing.
    member maximum_event_age_in_seconds : ::Int32, "MaximumEventAgeInSeconds"

    # A destination for events after they have been sent to a function for
    # processing.
    #
    # **Destinations**
    #
    # - **Function** - The Amazon Resource Name (ARN) of a Lambda function.
    # - **Queue** - The ARN of a standard SQS queue.
    # - **Bucket** - The ARN of an Amazon S3 bucket.
    # - **Topic** - The ARN of a standard SNS topic.
    # - **Event Bus** - The ARN of an Amazon EventBridge event bus.
    #
    # **Note:**
    #
    # S3 buckets are supported only for on-failure destinations. To retain
    # records of successful invocations, use another destination type.
    member destination_config : AWS::Lambda::DestinationConfig, "DestinationConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::FunctionResponseType, FunctionResponseType,
    {ReportBatchItemFailures, "ReportBatchItemFailures", ""},
  )

  # The customer-managed runtime configuration for your function. Specifies
  # the customer-managed runtime and the runtime alias that your function
  # uses.
  class FunctionRuntimeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the customer-managed runtime that
    # your function uses.
    member runtime_arn : ::String, "RuntimeArn", required: true

    # **Required.**
    # The name of the customer-managed runtime alias that your function
    # uses. A runtime alias is a name that points to a runtime version.
    member runtime_alias : ::String, "RuntimeAlias", required: true

    define_shape_methods
  end

  # Configuration that defines the scaling behavior for a Lambda Managed
  # Instances function, including the minimum and maximum number of
  # execution environments that can be provisioned.
  class FunctionScalingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The minimum number of execution environments to maintain for the
    # function.
    member min_execution_environments : ::Int32, "MinExecutionEnvironments"

    # The maximum number of execution environments that can be provisioned
    # for the function.
    member max_execution_environments : ::Int32, "MaxExecutionEnvironments"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::FunctionUrlAuthType, FunctionUrlAuthType,
    {None, "NONE", ""},
    {AwsIam, "AWS_IAM", ""},
  )

  # Details about a Lambda function URL.
  class FunctionUrlConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP URL endpoint for your function.
    member function_url : ::String, "FunctionUrl", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of your function.
    member function_arn : ::String, "FunctionArn", required: true

    # **Required.**
    # When the function URL was created, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member creation_time : ::String, "CreationTime", required: true

    # **Required.**
    # When the function URL configuration was last updated, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member last_modified_time : ::String, "LastModifiedTime", required: true

    # **Required.**
    # The type of authentication that your function URL uses. Set to
    # `AWS_IAM` if you want to restrict access to authenticated users only.
    # Set to `NONE` if you want to bypass IAM authentication to create a
    # public endpoint. For more information, see [Security and auth model
    # for Lambda function
    # URLs](https://docs.aws.amazon.com/lambda/latest/dg/urls-auth.html).
    member auth_type : (AWS::Lambda::FunctionUrlAuthType | ::String), "AuthType", converter: AWS::Lambda::Converters::FunctionUrlAuthType, required: true

    # The [cross-origin resource sharing
    # (CORS)](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS)
    # settings for your function URL.
    member cors : AWS::Lambda::Cors, "Cors"

    # Use one of the following options:
    #
    # - `BUFFERED` – This is the default option. Lambda invokes your
    #   function using the `Invoke` API operation. Invocation results are
    #   available when the payload is complete. The maximum payload size is
    #   6 MB.
    # - `RESPONSE_STREAM` – Your function streams payload results as they
    #   become available. Lambda invokes your function using the
    #   `InvokeWithResponseStream` API operation. The maximum response
    #   payload size is 200 MB.
    member invoke_mode : (AWS::Lambda::InvokeMode | ::String), "InvokeMode", converter: AWS::Lambda::Converters::InvokeMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::FunctionVersion, FunctionVersion,
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::FunctionVersionLatestPublished, FunctionVersionLatestPublished,
    {LatestPublished, "LATEST_PUBLISHED", ""},
  )

  # Information about a function version that uses a specific capacity
  # provider, including its ARN and current state.
  class FunctionVersionsByCapacityProviderListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the function version.
    member function_arn : ::String, "FunctionArn", required: true

    # **Required.**
    # The current state of the function version.
    member state : (AWS::Lambda::State | ::String), "State", converter: AWS::Lambda::Converters::State, required: true

    define_shape_methods
  end

  struct FunctionVersionsPerCapacityProviderLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of function versions that can be associated with a
  # single capacity provider has been exceeded. For more information, see
  # [Lambda
  # quotas](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-limits.html).
  class FunctionVersionsPerCapacityProviderLimitExceededException < ServiceError
    json_error FunctionVersionsPerCapacityProviderLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class GetAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Limits that are related to concurrency and code storage.
    member account_limit : AWS::Lambda::AccountLimit, "AccountLimit"

    # The number of functions and amount of storage in use.
    member account_usage : AWS::Lambda::AccountUsage, "AccountUsage"

    define_shape_methods
  end

  class GetAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `MyFunction`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Partial ARN** - `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # The name of the alias.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetCapacityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the capacity provider to retrieve.
    member capacity_provider_name : ::String, "CapacityProviderName", ignore_serialize: true, required: true, http: {location: :label, wire: "CapacityProviderName"}

    define_shape_methods
  end

  class GetCapacityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the capacity provider, including its configuration
    # and current state.
    member capacity_provider : AWS::Lambda::CapacityProvider, "CapacityProvider", required: true

    define_shape_methods
  end

  class GetCodeSigningConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The The Amazon Resource Name (ARN) of the code signing configuration.
    member code_signing_config_arn : ::String, "CodeSigningConfigArn", ignore_serialize: true, required: true, http: {location: :label, wire: "CodeSigningConfigArn"}

    define_shape_methods
  end

  class GetCodeSigningConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The code signing configuration
    member code_signing_config : AWS::Lambda::CodeSigningConfig, "CodeSigningConfig", required: true

    define_shape_methods
  end

  class GetDurableExecutionHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the durable execution.
    member durable_execution_arn : ::String, "DurableExecutionArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DurableExecutionArn"}

    # Specifies whether to include execution data such as step results and
    # callback payloads in the history events. Set to `true` to include
    # data, or `false` to exclude it for a more compact response. The
    # default is `true`.
    member include_execution_data : ::Bool, "IncludeExecutionData", ignore_serialize: true, http: {location: :query, wire: "IncludeExecutionData"}

    # The maximum number of history events to return per call. You can use
    # `Marker` to retrieve additional pages of results. The default is 100
    # and the maximum allowed is 1000. A value of 0 uses the default.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    # If `NextMarker` was returned from a previous request, use this value
    # to retrieve the next page of results. Each pagination token expires
    # after 24 hours.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # When set to `true`, returns the history events in reverse
    # chronological order (newest first). By default, events are returned in
    # chronological order (oldest first).
    member reverse_order : ::Bool, "ReverseOrder", ignore_serialize: true, http: {location: :query, wire: "ReverseOrder"}

    define_shape_methods
  end

  # The response from the GetDurableExecutionHistory operation, containing
  # the execution history and events.
  class GetDurableExecutionHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of execution history events, ordered chronologically unless
    # `ReverseOrder` is set to `true`. Each event represents a significant
    # occurrence during the execution, such as step completion or callback
    # resolution.
    member events : ::Array(AWS::Lambda::Event), "Events", required: true

    # If present, indicates that more history events are available. Use this
    # value as the `Marker` parameter in a subsequent request to retrieve
    # the next page of results.
    member next_marker : ::String, "NextMarker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " events="
      io << "[REDACTED]"
      io << ", next_marker="
      @next_marker.inspect(io)
      io << ">"
    end
  end

  class GetDurableExecutionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda durable function. You can specify the
    # function in one of the following formats:
    #
    # - Function name, such as `my-function` or `my-function:1` with a
    #   version.
    # - Function ARN, such as
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - Partial ARN, such as `123456789012:function:my-function`.
    #
    # You can append a version number or `$LATEST` to any of the formats.
    # For a function that uses Lambda Managed Instances, you can also append
    # `$LATEST.PUBLISHED`. You can't specify an alias. The length constraint
    # applies only to the full ARN. If you specify only the function name,
    # it is limited to 64 characters in length.
    #
    # You don't need to specify a version. If you do, and the job wasn't
    # started for that version or covers all versions, this operation
    # returns a `ResourceNotFoundException`.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # The ID of the job. `StopDurableExecutionsByFunction` returns this ID
    # when it starts the job.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :query, wire: "JobId"}

    define_shape_methods
  end

  class GetDurableExecutionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The job has one of the following statuses:
    #
    # - `IN_PROGRESS` – The job is running. A job is active while its
    #   status is `IN_PROGRESS` or `CANCELLING`.
    # - `CANCELLING` – A `CancelDurableExecutionJob` request is cancelling
    #   the job. The job then changes to `CANCELLED`, or to `COMPLETED`,
    #   `FAILED`, or `TIMED_OUT` if it finishes before Lambda processes the
    #   cancellation.
    # - `CANCELLED` – A `CancelDurableExecutionJob` request cancelled the
    #   job.
    # - `COMPLETED` – The job processed every matching execution that it
    #   found.
    # - `FAILED` – The job failed. For details, see `FailureReason` in the
    #   `GetDurableExecutionJob` response.
    # - `TIMED_OUT` – The job didn't finish within 12 hours.
    member job_status : (AWS::Lambda::DurableExecutionJobStatus | ::String), "JobStatus", converter: AWS::Lambda::Converters::DurableExecutionJobStatus, required: true

    # **Required.**
    # The type of job.
    member job_type : (AWS::Lambda::DurableExecutionJobType | ::String), "JobType", converter: AWS::Lambda::Converters::DurableExecutionJobType, required: true

    # **Required.**
    # The date and time when the job started, in Unix timestamp format.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date and time when the job finished, in Unix timestamp format.
    # This field isn't present until the job reaches a final status.
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The reason that the job failed or timed out. This field is only
    # present when the job status is `FAILED` or `TIMED_OUT`. For more
    # information, see [Find out why a job
    # failed](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-jobs-stop.html#durable-execution-jobs-stop-why-failed).
    member failure_reason : ::String, "FailureReason"

    # The filters and progress of a `StopDurableExecutionsByFunction` job.
    member stop_durable_executions_by_function_details : AWS::Lambda::StopDurableExecutionsByFunctionDetails, "StopDurableExecutionsByFunctionDetails"

    define_shape_methods
  end

  class GetDurableExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the durable execution.
    member durable_execution_arn : ::String, "DurableExecutionArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DurableExecutionArn"}

    # Specifies whether to include execution data such as input payload,
    # result, and error information in the response. Set to `false` for a
    # more compact response that includes only execution metadata. The
    # default value is set to `true`.
    member include_execution_data : ::Bool, "IncludeExecutionData", ignore_serialize: true, http: {location: :query, wire: "IncludeExecutionData"}

    define_shape_methods
  end

  # The response from the GetDurableExecution operation, containing detailed
  # information about the durable execution.
  class GetDurableExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the durable execution.
    member durable_execution_arn : ::String, "DurableExecutionArn", required: true

    # **Required.**
    # The name of the durable execution. This is either the name you
    # provided when invoking the function, or a system-generated unique
    # identifier if no name was provided.
    member durable_execution_name : ::String, "DurableExecutionName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda function that was invoked
    # to start this durable execution.
    member function_arn : ::String, "FunctionArn", required: true

    # **Required.**
    # The date and time when the durable execution started, in Unix
    # timestamp format.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The durable execution has one of the following statuses:
    #
    # - `RUNNING` – The execution is running or waiting for pending
    #   operations to complete.
    # - `PAUSING` – The execution is waiting for an in-progress invocation
    #   to reach its next checkpoint before it pauses.
    # - `PAUSED` – The execution is paused, and Lambda doesn't invoke your
    #   function.
    # - `SUCCEEDED` – The execution completed successfully.
    # - `FAILED` – The execution completed with an error.
    # - `TIMED_OUT` – The execution exceeded its execution timeout.
    # - `STOPPED` – A `StopDurableExecution` request stopped the
    #   execution.
    # - `DELETING` – A `DeleteDurableExecution` request is deleting the
    #   execution and its data.
    member status : (AWS::Lambda::ExecutionStatus | ::String), "Status", converter: AWS::Lambda::Converters::ExecutionStatus, required: true

    # The JSON input payload that you provided when you started the durable
    # execution. Asynchronous invocations support up to 1 MB, and
    # synchronous invocations support up to 6 MB.
    member input_payload : ::String, "InputPayload"

    # The JSON result returned by the durable execution if it completed
    # successfully. This field is only present when the execution status is
    # `SUCCEEDED`. Asynchronous invocations support up to 1 MB, and
    # synchronous invocations support up to 6 MB.
    member result : ::String, "Result"

    # Error information if the durable execution failed. This field is only
    # present when the execution status is `FAILED`, `TIMED_OUT`, or
    # `STOPPED`. The combined size of all error fields is limited to 1 MB.
    member error : AWS::Lambda::ErrorObject, "Error"

    # The date and time when the durable execution ended, in Unix timestamp
    # format. This field is only present if the execution has completed
    # (status is `SUCCEEDED`, `FAILED`, `TIMED_OUT`, or `STOPPED`).
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The version of the Lambda function that was invoked for this durable
    # execution. This ensures that all replays during the execution use the
    # same function version.
    member version : ::String, "Version"

    # The trace headers associated with the durable execution.
    member trace_header : AWS::Lambda::TraceHeader, "TraceHeader"

    # Indicates whether execution data is included in this response. Returns
    # `false` when `IncludeExecutionData` is set to `false` in the request.
    member execution_data_included : ::Bool, "ExecutionDataIncluded"

    # Configuration settings for the durable execution, including execution
    # timeout, retention period for execution history, and an optional ARN
    # of the Key Management Service (KMS) customer managed key that is used
    # to encrypt your durable execution's payload data, including input,
    # output, and error payloads.
    member durable_config : AWS::Lambda::DurableConfig, "DurableConfig"

    # The details of the pause, including when you requested it and whether
    # it pauses the execution timeout. This field is only present when the
    # execution status is `PAUSING` or `PAUSED`.
    member pause_details : AWS::Lambda::PauseDetails, "PauseDetails"

    # The date and time when the durable execution will time out, in Unix
    # timestamp format. This value includes any extension from time the
    # execution spent paused. While the execution is paused with its
    # execution timeout paused, this value is 366 days after the start time.
    # This field isn't present for completed executions.
    member expected_execution_timeout_timestamp : ::Time, "ExpectedExecutionTimeoutTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " durable_execution_arn="
      @durable_execution_arn.inspect(io)
      io << ", durable_execution_name="
      @durable_execution_name.inspect(io)
      io << ", function_arn="
      @function_arn.inspect(io)
      io << ", start_timestamp="
      @start_timestamp.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", input_payload="
      io << "[REDACTED]"
      io << ", result="
      io << "[REDACTED]"
      io << ", error="
      io << "[REDACTED]"
      io << ", end_timestamp="
      @end_timestamp.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", trace_header="
      @trace_header.inspect(io)
      io << ", execution_data_included="
      @execution_data_included.inspect(io)
      io << ", durable_config="
      @durable_config.inspect(io)
      io << ", pause_details="
      io << "[REDACTED]"
      io << ", expected_execution_timeout_timestamp="
      @expected_execution_timeout_timestamp.inspect(io)
      io << ">"
    end
  end

  class GetDurableExecutionStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the durable execution.
    member durable_execution_arn : ::String, "DurableExecutionArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DurableExecutionArn"}

    # **Required.**
    # A checkpoint token that identifies the current state of the execution.
    # This token is provided by the Lambda runtime and ensures that state
    # retrieval is consistent with the current execution context.
    member checkpoint_token : ::String, "CheckpointToken", ignore_serialize: true, required: true, http: {location: :query, wire: "CheckpointToken"}

    # If `NextMarker` was returned from a previous request, use this value
    # to retrieve the next page of operations. Each pagination token expires
    # after 24 hours.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of operations to return per call. You can use
    # `Marker` to retrieve additional pages of results. The default is 100
    # and the maximum allowed is 1000. A value of 0 uses the default.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  # The response from the GetDurableExecutionState operation, containing the
  # current execution state for replay.
  class GetDurableExecutionStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of operations that represent the current state of the durable
    # execution. Operations are ordered by their start sequence number in
    # ascending order and include information needed for replay processing.
    member operations : ::Array(AWS::Lambda::Operation), "Operations", required: true

    # If present, indicates that more operations are available. Use this
    # value as the `Marker` parameter in a subsequent request to retrieve
    # the next page of results.
    member next_marker : ::String, "NextMarker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " operations="
      io << "[REDACTED]"
      io << ", next_marker="
      @next_marker.inspect(io)
      io << ">"
    end
  end

  class GetEventSourceMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the event source mapping.
    member uuid : ::String, "UUID", ignore_serialize: true, required: true, http: {location: :label, wire: "UUID"}

    define_shape_methods
  end

  class GetFunctionCodeSigningConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `MyFunction`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Partial ARN** - `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    define_shape_methods
  end

  class GetFunctionCodeSigningConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The The Amazon Resource Name (ARN) of the code signing configuration.
    member code_signing_config_arn : ::String, "CodeSigningConfigArn", required: true

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `MyFunction`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Partial ARN** - `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", required: true

    define_shape_methods
  end

  class GetFunctionConcurrencyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    define_shape_methods
  end

  class GetFunctionConcurrencyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of simultaneous executions that are reserved for the
    # function.
    member reserved_concurrent_executions : ::Int32, "ReservedConcurrentExecutions"

    define_shape_methods
  end

  class GetFunctionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function, version, or alias.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function` (name-only), `my-function:v1`
    #   (with alias).
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # You can append a version number or alias to any of the formats. The
    # length constraint applies only to the full ARN. If you specify only
    # the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Specify a version or alias to get details about a published version of
    # the function.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    define_shape_methods
  end

  class GetFunctionEventInvokeConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function, version, or alias.
    #
    # **Name formats**
    #
    # - **Function name** - `my-function` (name-only), `my-function:v1`
    #   (with alias).
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** - `123456789012:function:my-function`.
    #
    # You can append a version number or alias to any of the formats. The
    # length constraint applies only to the full ARN. If you specify only
    # the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # A version number or alias name.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    define_shape_methods
  end

  class GetFunctionRecursionConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the function.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    define_shape_methods
  end

  class GetFunctionRecursionConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If your function's recursive loop detection configuration is `Allow`,
    # Lambda doesn't take any action when it detects your function being
    # invoked as part of a recursive loop.
    #
    # If your function's recursive loop detection configuration is
    # `Terminate`, Lambda stops your function being invoked and notifies you
    # when it detects your function being invoked as part of a recursive
    # loop.
    #
    # By default, Lambda sets your function's configuration to `Terminate`.
    # You can update this configuration using the PutFunctionRecursionConfig
    # action.
    member recursive_loop : (AWS::Lambda::RecursiveLoop | ::String), "RecursiveLoop", converter: AWS::Lambda::Converters::RecursiveLoop

    define_shape_methods
  end

  class GetFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function, version, or alias.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function` (name-only), `my-function:v1`
    #   (with alias).
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # You can append a version number or alias to any of the formats. The
    # length constraint applies only to the full ARN. If you specify only
    # the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Specify a version or alias to get details about a published version of
    # the function.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    define_shape_methods
  end

  class GetFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration of the function or version.
    member configuration : AWS::Lambda::FunctionConfiguration, "Configuration"

    # The deployment package of the function or version.
    member code : AWS::Lambda::FunctionCodeLocation, "Code"

    # The function's
    # [tags](https://docs.aws.amazon.com/lambda/latest/dg/tagging.html).
    # Lambda returns tag data only if you have explicit allow permissions
    # for
    # [lambda:ListTags](https://docs.aws.amazon.com/lambda/latest/api/API_ListTags.html).
    member tags : ::Hash(::String, ::String), "Tags"

    # An object that contains details about an error related to retrieving
    # tags.
    member tags_error : AWS::Lambda::TagsError, "TagsError"

    # The function's [reserved
    # concurrency](https://docs.aws.amazon.com/lambda/latest/dg/concurrent-executions.html).
    member concurrency : AWS::Lambda::Concurrency, "Concurrency"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " configuration="
      io << "[REDACTED]"
      io << ", code="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", tags_error="
      @tags_error.inspect(io)
      io << ", concurrency="
      @concurrency.inspect(io)
      io << ">"
    end
  end

  class GetFunctionScalingConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # Specify a version or alias to get the scaling configuration for a
    # published version of the function.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, required: true, http: {location: :query, wire: "Qualifier"}

    define_shape_methods
  end

  class GetFunctionScalingConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the function.
    member function_arn : ::String, "FunctionArn"

    # The scaling configuration that is currently applied to the function.
    # This represents the actual scaling settings in effect.
    member applied_function_scaling_config : AWS::Lambda::FunctionScalingConfig, "AppliedFunctionScalingConfig"

    # The scaling configuration that was requested for the function.
    member requested_function_scaling_config : AWS::Lambda::FunctionScalingConfig, "RequestedFunctionScalingConfig"

    define_shape_methods
  end

  class GetFunctionUrlConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # The alias name.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    define_shape_methods
  end

  class GetFunctionUrlConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP URL endpoint for your function.
    member function_url : ::String, "FunctionUrl", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of your function.
    member function_arn : ::String, "FunctionArn", required: true

    # **Required.**
    # The type of authentication that your function URL uses. Set to
    # `AWS_IAM` if you want to restrict access to authenticated users only.
    # Set to `NONE` if you want to bypass IAM authentication to create a
    # public endpoint. For more information, see [Control access to Lambda
    # function
    # URLs](https://docs.aws.amazon.com/lambda/latest/dg/urls-auth.html).
    member auth_type : (AWS::Lambda::FunctionUrlAuthType | ::String), "AuthType", converter: AWS::Lambda::Converters::FunctionUrlAuthType, required: true

    # **Required.**
    # When the function URL was created, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member creation_time : ::String, "CreationTime", required: true

    # **Required.**
    # When the function URL configuration was last updated, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member last_modified_time : ::String, "LastModifiedTime", required: true

    # The [cross-origin resource sharing
    # (CORS)](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS)
    # settings for your function URL.
    member cors : AWS::Lambda::Cors, "Cors"

    # Use one of the following options:
    #
    # - `BUFFERED` – This is the default option. Lambda invokes your
    #   function using the `Invoke` API operation. Invocation results are
    #   available when the payload is complete. The maximum payload size is
    #   6 MB.
    # - `RESPONSE_STREAM` – Your function streams payload results as they
    #   become available. Lambda invokes your function using the
    #   `InvokeWithResponseStream` API operation. The maximum response
    #   payload size is 200 MB.
    member invoke_mode : (AWS::Lambda::InvokeMode | ::String), "InvokeMode", converter: AWS::Lambda::Converters::InvokeMode

    define_shape_methods
  end

  class GetLayerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the layer. If you specify
    # only the layer name, it is limited to 140 characters in length.
    member layer_name : ::String, "LayerName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayerName"}

    define_shape_methods
  end

  class GetLayerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the layer.
    member layer_name : ::String, "LayerName"

    # The ARN of the layer.
    member layer_arn : ::String, "LayerArn"

    # The description of the layer.
    member description : ::String, "Description"

    # The current state of the layer. Possible values are `Pending`,
    # `Active`, `Failed`, and `Deleting`.
    member state : (AWS::Lambda::LayerState | ::String), "State", converter: AWS::Lambda::Converters::LayerState

    # The date and time that the layer was last modified.
    member last_modified : ::String, "LastModified"

    # The reason for the layer's current state. You get this value only when
    # `State` is `Failed`.
    member state_reason : ::String, "StateReason"

    # The reason code for the layer's current state. You get this value only
    # when `State` is `Failed`.
    member state_reason_code : (AWS::Lambda::LayerStateReasonCode | ::String), "StateReasonCode", converter: AWS::Lambda::Converters::LayerStateReasonCode

    # The status of the last update to the layer.
    member last_update_status : (AWS::Lambda::LastUpdateStatus | ::String), "LastUpdateStatus", converter: AWS::Lambda::Converters::LastUpdateStatus

    # The reason for the last update to the layer. You get this value only
    # when `LastUpdateStatus` is `Failed`.
    member last_update_status_reason : ::String, "LastUpdateStatusReason"

    # The reason code for the last update to the layer. You get this value
    # only when `LastUpdateStatus` is `Failed`.
    member last_update_status_reason_code : (AWS::Lambda::LayerLastUpdateStatusReasonCode | ::String), "LastUpdateStatusReasonCode", converter: AWS::Lambda::Converters::LayerLastUpdateStatusReasonCode

    define_shape_methods
  end

  class GetLayerVersionByArnRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the layer version.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :query, wire: "Arn"}

    define_shape_methods
  end

  class GetLayerVersionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the layer. If you specify
    # only the layer name, it is limited to 140 characters in length.
    member layer_name : ::String, "LayerName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayerName"}

    # **Required.**
    # The version number.
    member version_number : ::Int64, "VersionNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionNumber"}

    define_shape_methods
  end

  class GetLayerVersionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy document.
    member policy : ::String, "Policy"

    # A unique identifier for the current revision of the policy.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  class GetLayerVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the layer. If you specify
    # only the layer name, it is limited to 140 characters in length.
    member layer_name : ::String, "LayerName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayerName"}

    # **Required.**
    # The version number.
    member version_number : ::Int64, "VersionNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionNumber"}

    define_shape_methods
  end

  class GetLayerVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the layer version.
    member content : AWS::Lambda::LayerVersionContentOutput, "Content"

    # The ARN of the layer.
    member layer_arn : ::String, "LayerArn"

    # The ARN of the layer version.
    member layer_version_arn : ::String, "LayerVersionArn"

    # The description of the version.
    member description : ::String, "Description"

    # The date that the layer version was created, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member created_date : ::String, "CreatedDate"

    # The version number.
    member version : ::Int64, "Version", default: 0_i64

    # A list of compatible [instruction set
    # architectures](https://docs.aws.amazon.com/lambda/latest/dg/foundation-arch.html).
    member compatible_architectures : ::Array((AWS::Lambda::Architecture | ::String)), "CompatibleArchitectures", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::Architecture)

    # The layer's compatible runtimes.
    #
    # The following list includes deprecated runtimes. For more information,
    # see [Runtime use after
    # deprecation](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtime-deprecation-levels).
    #
    # For a list of all currently supported runtimes, see [Supported
    # runtimes](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtimes-supported).
    member compatible_runtimes : ::Array((AWS::Lambda::Runtime | ::String)), "CompatibleRuntimes", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::Runtime)

    # The layer's software license.
    member license_info : ::String, "LicenseInfo"

    define_shape_methods
  end

  class GetPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function, version, or alias.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function` (name-only), `my-function:v1`
    #   (with alias).
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # You can append a version number or alias to any of the formats. The
    # length constraint applies only to the full ARN. If you specify only
    # the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Specify a version or alias to get the policy for that resource.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    define_shape_methods
  end

  class GetPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource-based policy.
    member policy : ::String, "Policy"

    # A unique identifier for the current revision of the policy.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  class GetProvisionedConcurrencyConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # The version number or alias name.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, required: true, http: {location: :query, wire: "Qualifier"}

    define_shape_methods
  end

  class GetProvisionedConcurrencyConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of provisioned concurrency requested.
    member requested_provisioned_concurrent_executions : ::Int32, "RequestedProvisionedConcurrentExecutions"

    # The amount of provisioned concurrency available.
    member available_provisioned_concurrent_executions : ::Int32, "AvailableProvisionedConcurrentExecutions"

    # The amount of provisioned concurrency allocated. When a weighted alias
    # is used during linear and canary deployments, this value fluctuates
    # depending on the amount of concurrency that is provisioned for the
    # function versions.
    member allocated_provisioned_concurrent_executions : ::Int32, "AllocatedProvisionedConcurrentExecutions"

    # The status of the allocation process.
    member status : (AWS::Lambda::ProvisionedConcurrencyStatusEnum | ::String), "Status", converter: AWS::Lambda::Converters::ProvisionedConcurrencyStatusEnum

    # For failed allocations, the reason that provisioned concurrency could
    # not be allocated.
    member status_reason : ::String, "StatusReason"

    # The date and time that a user last updated the configuration, in [ISO
    # 8601 format](https://www.iso.org/iso-8601-date-and-time-format.html).
    member last_modified : ::String, "LastModified"

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda resource you want to
    # retrieve the policy for. You can use a qualified or an unqualified
    # ARN. The value must be a complete ARN, and the operation does not
    # accept wildcard characters.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource-based policy attached to the Lambda resource you
    # specified.
    member policy : ::String, "Policy"

    # The revision ID of the policy. Pass this value as the `RevisionId` in
    # a PutResourcePolicy or DeleteResourcePolicy request. Doing so ensures
    # the operation acts on the expected version of the policy.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  class GetRuntimeManagementConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Specify a version of the function. This can be `$LATEST` or a
    # published version number. If no value is specified, the configuration
    # for the `$LATEST` version is returned.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    define_shape_methods
  end

  class GetRuntimeManagementConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current runtime update mode of the function.
    member update_runtime_on : (AWS::Lambda::UpdateRuntimeOn | ::String), "UpdateRuntimeOn", converter: AWS::Lambda::Converters::UpdateRuntimeOn

    # The Amazon Resource Name (ARN) of your function.
    member function_arn : ::String, "FunctionArn"

    # The ARN of the runtime the function is configured to use. If the
    # runtime update mode is **Manual**, the ARN is returned, otherwise
    # `null` is returned.
    member runtime_version_arn : ::String, "RuntimeVersionArn"

    define_shape_methods
  end

  # Configuration values that override the container image Dockerfile
  # settings. For more information, see [Container image
  # settings](https://docs.aws.amazon.com/lambda/latest/dg/images-create.html#images-parms).
  class ImageConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the entry point to their application, which is typically the
    # location of the runtime executable.
    member entry_point : ::Array(::String), "EntryPoint"

    # Specifies parameters that you want to pass in with ENTRYPOINT.
    member command : ::Array(::String), "Command"

    # Specifies the working directory.
    member working_directory : ::String, "WorkingDirectory"

    define_shape_methods
  end

  # Error response to `GetFunctionConfiguration`.
  class ImageConfigError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error code.
    member error_code : ::String, "ErrorCode"

    # Error message.
    member message : ::String, "Message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error_code="
      @error_code.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Response to a `GetFunctionConfiguration` request.
  class ImageConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration values that override the container image Dockerfile.
    member image_config : AWS::Lambda::ImageConfig, "ImageConfig"

    # Error response to `GetFunctionConfiguration`.
    member error : AWS::Lambda::ImageConfigError, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " image_config="
      @image_config.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifications that define the characteristics and constraints for
  # compute instances used by the capacity provider.
  class InstanceRequirements
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of supported CPU architectures for compute instances. Valid
    # values include `x86_64` and `arm64`.
    member architectures : ::Array((AWS::Lambda::Architecture | ::String)), "Architectures", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::Architecture)

    # A list of EC2 instance types that the capacity provider is allowed to
    # use. You can use wildcards to specify an instance family, for example
    # `g6.*`. If not specified, all compatible instance types are allowed.
    member allowed_instance_types : ::Array(::String), "AllowedInstanceTypes"

    # A list of EC2 instance types that the capacity provider should not
    # use, even if they meet other requirements. You can use wildcards to
    # specify an instance family, for example `g6.*`.
    member excluded_instance_types : ::Array(::String), "ExcludedInstanceTypes"

    define_shape_methods
  end

  struct InvalidCodeSignatureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The code signature failed the integrity check. If the integrity check
  # fails, then Lambda blocks deployment, even if the code signing policy is
  # set to WARN.
  class InvalidCodeSignatureException < ServiceError
    json_error InvalidCodeSignatureExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # One of the parameters in the request is not valid.
  class InvalidParameterValueException < ServiceError
    json_error InvalidParameterValueExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRequestContentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request body could not be parsed as JSON, or a request header is
  # invalid. For example, the 'x-amzn-RequestId' header is not a valid UUID
  # string.
  class InvalidRequestContentException < ServiceError
    json_error InvalidRequestContentExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRuntimeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The runtime or runtime version specified is not supported.
  class InvalidRuntimeException < ServiceError
    json_error InvalidRuntimeExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidSecurityGroupIDExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The security group ID provided in the Lambda function VPC configuration
  # is not valid.
  class InvalidSecurityGroupIDException < ServiceError
    json_error InvalidSecurityGroupIDExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidSubnetIDExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The subnet ID provided in the Lambda function VPC configuration is not
  # valid.
  class InvalidSubnetIDException < ServiceError
    json_error InvalidSubnetIDExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidZipFileExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Lambda could not unzip the deployment package.
  class InvalidZipFileException < ServiceError
    json_error InvalidZipFileExceptionPayload, message: message, message_key: "Message"
  end

  # Details about a function invocation that completed.
  class InvocationCompletedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time when the invocation started, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the invocation ended, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The request ID for the invocation.
    member request_id : ::String, "RequestId", required: true

    # Details about the invocation failure.
    member error : AWS::Lambda::EventError, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " start_timestamp="
      @start_timestamp.inspect(io)
      io << ", end_timestamp="
      @end_timestamp.inspect(io)
      io << ", request_id="
      @request_id.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class InvocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function, version, or alias.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function` (name-only), `my-function:v1`
    #   (with alias).
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # You can append a version number or alias to any of the formats. The
    # length constraint applies only to the full ARN. If you specify only
    # the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Choose from the following options.
    #
    # - `RequestResponse` (default) – Invoke the function synchronously.
    #   Keep the connection open until the function returns a response or
    #   times out. The API response includes the function response and
    #   additional data.
    # - `Event` – Invoke the function asynchronously. Send events that
    #   fail multiple times to the function's dead-letter queue (if one is
    #   configured). The API response only includes a status code.
    # - `DryRun` – Validate parameter values and verify that the user or
    #   role has permission to invoke the function.
    member invocation_type : (AWS::Lambda::InvocationType | ::String), "InvocationType", converter: AWS::Lambda::Converters::InvocationType, ignore_serialize: true, http: {location: :header, wire: "X-Amz-Invocation-Type"}

    # Set to `Tail` to include the execution log in the response. Applies to
    # synchronously invoked functions only.
    member log_type : (AWS::Lambda::LogType | ::String), "LogType", converter: AWS::Lambda::Converters::LogType, ignore_serialize: true, http: {location: :header, wire: "X-Amz-Log-Type"}

    # Up to 3,583 bytes of base64-encoded data about the invoking client to
    # pass to the function in the context object. Lambda passes the
    # `ClientContext` object to your function for synchronous invocations
    # only.
    #
    # `ClientContext` is logged to CloudTrail if you turn on data events.
    member client_context : ::String, "ClientContext", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Context"}

    # A unique name for the durable execution. If you invoke a durable
    # function using a name that already exists with the same payload,
    # Lambda returns the existing execution instead of creating a duplicate.
    # If the payload differs, Lambda returns a
    # `DurableExecutionAlreadyStartedException` error.
    #
    # If not specified, Lambda generates a unique identifier automatically.
    # For more information, see [Execution
    # names](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-idempotency.html#durable-idempotency-execution-names).
    member durable_execution_name : ::String, "DurableExecutionName", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Durable-Execution-Name"}

    # The JSON that you want to provide to your Lambda function as input.
    # The maximum payload size is 6 MB for synchronous invocations and 1 MB
    # for asynchronous invocations.
    #
    # You can enter the JSON directly. For example, `--payload '{ "key":
    # "value" }'`. You can also specify a file path. For example, `--payload
    # file://payload.json`.
    member payload : ::Bytes, "Payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # Specify a version or alias to invoke a published version of the
    # function.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    # The identifier of the tenant in a multi-tenant Lambda function.
    member tenant_id : ::String, "TenantId", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Tenant-Id"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " function_name="
      @function_name.inspect(io)
      io << ", invocation_type="
      @invocation_type.inspect(io)
      io << ", log_type="
      @log_type.inspect(io)
      io << ", client_context="
      @client_context.inspect(io)
      io << ", durable_execution_name="
      @durable_execution_name.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", qualifier="
      @qualifier.inspect(io)
      io << ", tenant_id="
      @tenant_id.inspect(io)
      io << ">"
    end
  end

  class InvocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The HTTP status code is in the 200 range for a successful request. For
    # the `RequestResponse` invocation type, this status code is 200. For
    # the `Event` invocation type, this status code is 202. For the `DryRun`
    # invocation type, the status code is 204.
    member status_code : ::Int32, "StatusCode", default: 0, ignore_serialize: true, http: {location: :status}

    # If present, indicates that an error occurred during function
    # execution. Details about the error are included in the response
    # payload.
    member function_error : ::String, "FunctionError", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Function-Error"}

    # The last 4 KB of the execution log, which is base64-encoded.
    member log_result : ::String, "LogResult", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Log-Result"}

    # The response from the function, or an error object.
    member payload : ::Bytes, "Payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # The version of the function that executed. When you invoke a function
    # with an alias, this indicates which version the alias resolved to.
    member executed_version : ::String, "ExecutedVersion", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Executed-Version"}

    # The ARN of the durable execution that was started. This is returned
    # when invoking a durable function and provides a unique identifier for
    # tracking the execution.
    member durable_execution_arn : ::String, "DurableExecutionArn", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Durable-Execution-Arn"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status_code="
      @status_code.inspect(io)
      io << ", function_error="
      @function_error.inspect(io)
      io << ", log_result="
      @log_result.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", executed_version="
      @executed_version.inspect(io)
      io << ", durable_execution_arn="
      @durable_execution_arn.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::InvocationType, InvocationType,
    {Event, "Event", ""},
    {RequestResponse, "RequestResponse", ""},
    {DryRun, "DryRun", ""},
  )

  # **Deprecated.**
  class InvokeAsyncRequest
    include ::JSON::Serializable

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    @[::JSON::Field(key: "FunctionName", ignore_serialize: true)]
    @function_name : ::String? = nil
    define_field_accessors(function_name, ::String)

    # **Required.**
    # The JSON that you want to provide to your Lambda function as input.
    @[::JSON::Field(key: "InvokeArgs", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @invoke_args : ::IO? = nil
    define_field_accessors(invoke_args, ::IO)

    def initialize(
      @function_name : ::String? = nil,
      @invoke_args : ::IO? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("InvokeAsyncRequest", "function_name") if @function_name.nil?
      raise ::AWS::MissingRequiredFieldError.new("InvokeAsyncRequest", "invoke_args") if @invoke_args.nil?
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.invoke_args = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.invoke_args = __body_io
      result
    end
  end

  # **Deprecated.**
  #
  # A success response (`202 Accepted`) indicates that the request is queued
  # for invocation.
  class InvokeAsyncResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status code.
    member status : ::Int32, "Status", default: 0, ignore_serialize: true, http: {location: :status}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::InvokeMode, InvokeMode,
    {Buffered, "BUFFERED", ""},
    {ResponseStream, "RESPONSE_STREAM", ""},
  )

  # A chunk of the streamed response payload.
  class InvokeResponseStreamUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Data returned by your Lambda function.
    member payload : ::Bytes, "Payload", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A response confirming that the event stream is complete.
  class InvokeWithResponseStreamCompleteEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An error code.
    member error_code : ::String, "ErrorCode"

    # The details of any returned error.
    member error_details : ::String, "ErrorDetails"

    # The last 4 KB of the execution log, which is base64-encoded.
    member log_result : ::String, "LogResult"

    define_shape_methods
  end

  class InvokeWithResponseStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Set to `Tail` to include the execution log in the response. Applies to
    # synchronously invoked functions only.
    member log_type : (AWS::Lambda::LogType | ::String), "LogType", converter: AWS::Lambda::Converters::LogType, ignore_serialize: true, http: {location: :header, wire: "X-Amz-Log-Type"}

    # Up to 3,583 bytes of base64-encoded data about the invoking client to
    # pass to the function in the context object.
    #
    # `ClientContext` is logged to CloudTrail if you turn on data events.
    member client_context : ::String, "ClientContext", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Context"}

    # The alias name.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    # The JSON that you want to provide to your Lambda function as input.
    #
    # You can enter the JSON directly. For example, `--payload '{ "key":
    # "value" }'`. You can also specify a file path. For example, `--payload
    # file://payload.json`.
    member payload : ::Bytes, "Payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # The identifier of the tenant in a multi-tenant Lambda function.
    member tenant_id : ::String, "TenantId", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Tenant-Id"}

    # Use one of the following options:
    #
    # - `RequestResponse` (default) – Invoke the function synchronously.
    #   Keep the connection open until the function returns a response or
    #   times out. The API operation response includes the function response
    #   and additional data.
    # - `DryRun` – Validate parameter values and verify that the IAM user
    #   or role has permission to invoke the function.
    member invocation_type : (AWS::Lambda::ResponseStreamingInvocationType | ::String), "InvocationType", converter: AWS::Lambda::Converters::ResponseStreamingInvocationType, ignore_serialize: true, http: {location: :header, wire: "X-Amz-Invocation-Type"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " function_name="
      @function_name.inspect(io)
      io << ", log_type="
      @log_type.inspect(io)
      io << ", client_context="
      @client_context.inspect(io)
      io << ", qualifier="
      @qualifier.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", tenant_id="
      @tenant_id.inspect(io)
      io << ", invocation_type="
      @invocation_type.inspect(io)
      io << ">"
    end
  end

  class InvokeWithResponseStreamResponse
    include ::JSON::Serializable

    # For a successful request, the HTTP status code is in the 200 range.
    # For the `RequestResponse` invocation type, this status code is 200.
    # For the `DryRun` invocation type, this status code is 204.
    @[::JSON::Field(key: "StatusCode", ignore_serialize: true)]
    @status_code : ::Int32? = 0
    define_field_accessors(status_code, ::Int32)

    # The version of the function that executed. When you invoke a function
    # with an alias, this indicates which version the alias resolved to.
    @[::JSON::Field(key: "ExecutedVersion", ignore_serialize: true)]
    @executed_version : ::String? = nil
    define_field_accessors(executed_version, ::String)

    # The stream of response payloads.
    @[::JSON::Field(key: "EventStream", ignore: true)]
    @event_stream : ::AWS::Core::EventStream::EventStream(AWS::Lambda::InvokeWithResponseStreamResponseEvent::Type)? = nil
    define_field_accessors(event_stream, ::AWS::Core::EventStream::EventStream(AWS::Lambda::InvokeWithResponseStreamResponseEvent::Type))

    # The type of data the stream is returning.
    @[::JSON::Field(key: "ResponseStreamContentType", ignore_serialize: true)]
    @response_stream_content_type : ::String? = nil
    define_field_accessors(response_stream_content_type, ::String)

    def initialize(
      @status_code : ::Int32? = 0,
      @executed_version : ::String? = nil,
      @event_stream : ::AWS::Core::EventStream::EventStream(AWS::Lambda::InvokeWithResponseStreamResponseEvent::Type)? = nil,
      @response_stream_content_type : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::Lambda::InvokeWithResponseStreamResponseEvent::Type)) : self
      result = new
      result.event_stream = event_stream
      result.status_code = response.status_code
      result.executed_version = AWS::Core::HttpField.from_header(response.headers["X-Amz-Executed-Version"]?, ::String)
      result.response_stream_content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status_code="
      @status_code.inspect(io)
      io << ", executed_version="
      @executed_version.inspect(io)
      io << ", event_stream="
      io << "[REDACTED]"
      io << ", response_stream_content_type="
      @response_stream_content_type.inspect(io)
      io << ">"
    end
  end

  # An object that includes a chunk of the response payload. When the stream
  # has ended, Lambda includes a `InvokeComplete` object.
  module InvokeWithResponseStreamResponseEvent
    module Readers
      define_variant_readers(
        {as_payload_chunk, Variants::PayloadChunk, AWS::Lambda::InvokeResponseStreamUpdate},
        {as_invoke_complete, Variants::InvokeComplete, AWS::Lambda::InvokeWithResponseStreamCompleteEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A chunk of the streamed response payload.
      class PayloadChunk
        getter value : AWS::Lambda::InvokeResponseStreamUpdate

        def initialize(@value : AWS::Lambda::InvokeResponseStreamUpdate)
        end

        include Readers
        override_variant_reader(as_payload_chunk, AWS::Lambda::InvokeResponseStreamUpdate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Lambda::InvokeResponseStreamUpdate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that's returned when the stream has ended and all the
      # payload chunks have been returned.
      class InvokeComplete
        getter value : AWS::Lambda::InvokeWithResponseStreamCompleteEvent

        def initialize(@value : AWS::Lambda::InvokeWithResponseStreamCompleteEvent)
        end

        include Readers
        override_variant_reader(as_invoke_complete, AWS::Lambda::InvokeWithResponseStreamCompleteEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Lambda::InvokeWithResponseStreamCompleteEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PayloadChunk | Variants::InvokeComplete | Unknown

    define_variant_factories(
      {payload_chunk, PayloadChunk, AWS::Lambda::InvokeResponseStreamUpdate},
      {invoke_complete, InvokeComplete, AWS::Lambda::InvokeWithResponseStreamCompleteEvent},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "PayloadChunk"   then Variants::PayloadChunk.new(pull)
                 when "InvokeComplete" then Variants::InvokeComplete.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InvokeWithResponseStreamResponseEvent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InvokeWithResponseStreamResponseEvent",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::PayloadChunk   then "PayloadChunk"
              in Variants::InvokeComplete then "InvokeComplete"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Lambda::InvokeWithResponseStreamResponseEvent::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::Lambda::InvokeWithResponseStreamResponseEvent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Lambda::InvokeWithResponseStreamResponseEvent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Lambda::InvokeWithResponseStreamResponseEvent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Lambda::InvokeWithResponseStreamResponseEvent.to_json(__v, json) } }
        end
      end
    end
  end

  struct KMSAccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Lambda couldn't decrypt the environment variables because KMS access was
  # denied. Check the Lambda function's KMS permissions.
  class KMSAccessDeniedException < ServiceError
    json_error KMSAccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  struct KMSDisabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Lambda couldn't decrypt the environment variables because the KMS key
  # used is disabled. Check the Lambda function's KMS key settings.
  class KMSDisabledException < ServiceError
    json_error KMSDisabledExceptionPayload, message: message, message_key: "Message"
  end

  struct KMSInvalidStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Lambda couldn't decrypt the environment variables because the state of
  # the KMS key used is not valid for Decrypt. Check the function's KMS key
  # settings.
  class KMSInvalidStateException < ServiceError
    json_error KMSInvalidStateExceptionPayload, message: message, message_key: "Message"
  end

  struct KMSNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Lambda couldn't decrypt the environment variables because the KMS key
  # was not found. Check the function's KMS key settings.
  class KMSNotFoundException < ServiceError
    json_error KMSNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::KafkaEventSourceMappingConsumptionMode, KafkaEventSourceMappingConsumptionMode,
    {Stream, "Stream", ""},
    {Queue, "Queue", ""},
  )

  # Specific access configuration settings that tell Lambda how to
  # authenticate with your schema registry.
  #
  # If you're working with an Glue schema registry, don't provide
  # authentication details in this object. Instead, ensure that your
  # execution role has the required permissions for Lambda to access your
  # cluster.
  #
  # If you're working with a Confluent schema registry, choose the
  # authentication method in the `Type` field, and provide the Secrets
  # Manager secret ARN in the `URI` field.
  class KafkaSchemaRegistryAccessConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of authentication Lambda uses to access your schema registry.
    #
    # - `BASIC_AUTH` – The Secrets Manager ARN of your secret key used for
    #   basic authentication with your Confluent schema registry.
    # - `CLIENT_CERTIFICATE_TLS_AUTH` – The Secrets Manager ARN of your
    #   secret key containing the certificate chain (X.509 PEM), private key
    #   (PKCS#8 PEM), and private key password (optional) used for mutual
    #   TLS authentication with your Confluent schema registry.
    # - `SERVER_ROOT_CA_CERTIFICATE` – The Secrets Manager ARN of your
    #   secret key containing the root CA certificate (X.509 PEM) used for
    #   TLS encryption with your Confluent schema registry.
    # - `OAUTHBEARER_AUTH` – The Secrets Manager ARN of your secret key
    #   containing the OAuth 2.0 credentials that Lambda uses to acquire an
    #   access token for your Confluent schema registry. For the contents of
    #   the secret, see [Configuring the OAuth
    #   secret](https://docs.aws.amazon.com/lambda/latest/dg/kafka-cluster-auth.html#smaa-auth-oauth-secret).
    member type_ : (AWS::Lambda::KafkaSchemaRegistryAuthType | ::String), "Type", converter: AWS::Lambda::Converters::KafkaSchemaRegistryAuthType

    # The URI of the secret (Secrets Manager secret ARN) to authenticate
    # with your schema registry.
    member uri : ::String, "URI"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::KafkaSchemaRegistryAuthType, KafkaSchemaRegistryAuthType,
    {BasicAuth, "BASIC_AUTH", ""},
    {ClientCertificateTlsAuth, "CLIENT_CERTIFICATE_TLS_AUTH", ""},
    {ServerRootCaCertificate, "SERVER_ROOT_CA_CERTIFICATE", ""},
    {OauthbearerAuth, "OAUTHBEARER_AUTH", ""},
  )

  # Specific configuration settings for a Kafka schema registry.
  class KafkaSchemaRegistryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The URI for your schema registry. The correct URI format depends on
    # the type of schema registry you're using.
    #
    # - For Glue schema registries, use the ARN of the registry.
    # - For Confluent schema registries, use the URL of the registry.
    member schema_registry_uri : ::String, "SchemaRegistryURI"

    # The record format that Lambda delivers to your function after schema
    # validation.
    #
    # - Choose `JSON` to have Lambda deliver the record to your function as
    #   a standard JSON object.
    # - Choose `SOURCE` to have Lambda deliver the record to your function
    #   in its original source format. Lambda removes all schema metadata,
    #   such as the schema ID, before sending the record to your function.
    member event_record_format : (AWS::Lambda::SchemaRegistryEventRecordFormat | ::String), "EventRecordFormat", converter: AWS::Lambda::Converters::SchemaRegistryEventRecordFormat

    # An array of access configuration objects that tell Lambda how to
    # authenticate with your schema registry.
    member access_configs : ::Array(AWS::Lambda::KafkaSchemaRegistryAccessConfig), "AccessConfigs"

    # An array of schema validation configuration objects, which tell Lambda
    # the message attributes you want to validate and filter using your
    # schema registry.
    member schema_validation_configs : ::Array(AWS::Lambda::KafkaSchemaValidationConfig), "SchemaValidationConfigs"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::KafkaSchemaValidationAttribute, KafkaSchemaValidationAttribute,
    {Key, "KEY", ""},
    {Value, "VALUE", ""},
  )

  # Specific schema validation configuration settings that tell Lambda the
  # message attributes you want to validate and filter using your schema
  # registry.
  class KafkaSchemaValidationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The attributes you want your schema registry to validate and filter
    # for. If you selected `JSON` as the `EventRecordFormat`, Lambda also
    # deserializes the selected message attributes.
    member attribute : (AWS::Lambda::KafkaSchemaValidationAttribute | ::String), "Attribute", converter: AWS::Lambda::Converters::KafkaSchemaValidationAttribute

    define_shape_methods
  end

  # Configuration for Lambda-managed instances used by the capacity
  # provider.
  class LambdaManagedInstancesCapacityProviderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the capacity provider.
    member capacity_provider_arn : ::String, "CapacityProviderArn", required: true

    # The maximum number of concurrent execution environments that can run
    # on each compute instance.
    member per_execution_environment_max_concurrency : ::Int32, "PerExecutionEnvironmentMaxConcurrency"

    # The amount of memory in GiB allocated per vCPU for execution
    # environments.
    member execution_environment_memory_gi_b_per_v_cpu : ::Float64, "ExecutionEnvironmentMemoryGiBPerVCpu", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::LastUpdateStatus, LastUpdateStatus,
    {Successful, "Successful", ""},
    {Failed, "Failed", ""},
    {InProgress, "InProgress", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::LastUpdateStatusReasonCode, LastUpdateStatusReasonCode,
    {EniLimitExceeded, "EniLimitExceeded", ""},
    {InsufficientRolePermissions, "InsufficientRolePermissions", ""},
    {InvalidConfiguration, "InvalidConfiguration", ""},
    {InternalError, "InternalError", ""},
    {SubnetOutOfIpAddresses, "SubnetOutOfIPAddresses", ""},
    {InvalidSubnet, "InvalidSubnet", ""},
    {InvalidSecurityGroup, "InvalidSecurityGroup", ""},
    {ImageDeleted, "ImageDeleted", ""},
    {ImageAccessDenied, "ImageAccessDenied", ""},
    {InvalidImage, "InvalidImage", ""},
    {KmsKeyAccessDenied, "KMSKeyAccessDenied", ""},
    {KmsKeyNotFound, "KMSKeyNotFound", ""},
    {InvalidStateKmsKey, "InvalidStateKMSKey", ""},
    {DisabledKmsKey, "DisabledKMSKey", ""},
    {EfsioError, "EFSIOError", ""},
    {EfsMountConnectivityError, "EFSMountConnectivityError", ""},
    {EfsMountFailure, "EFSMountFailure", ""},
    {EfsMountTimeout, "EFSMountTimeout", ""},
    {InvalidRuntime, "InvalidRuntime", ""},
    {InvalidZipFileException, "InvalidZipFileException", ""},
    {FunctionError, "FunctionError", ""},
    {ServiceQuotaExceededException, "ServiceQuotaExceededException", ""},
    {VcpuLimitExceeded, "VcpuLimitExceeded", ""},
    {CapacityProviderScalingLimitExceeded, "CapacityProviderScalingLimitExceeded", ""},
    {InsufficientCapacity, "InsufficientCapacity", ""},
    {Ec2RequestLimitExceeded, "EC2RequestLimitExceeded", ""},
    {FunctionErrorInitTimeout, "FunctionError.InitTimeout", ""},
    {FunctionErrorRuntimeInitError, "FunctionError.RuntimeInitError", ""},
    {FunctionErrorExtensionInitError, "FunctionError.ExtensionInitError", ""},
    {FunctionErrorInvalidEntryPoint, "FunctionError.InvalidEntryPoint", ""},
    {FunctionErrorInvalidWorkingDirectory, "FunctionError.InvalidWorkingDirectory", ""},
    {FunctionErrorPermissionDenied, "FunctionError.PermissionDenied", ""},
    {FunctionErrorTooManyExtensions, "FunctionError.TooManyExtensions", ""},
    {FunctionErrorInitResourceExhausted, "FunctionError.InitResourceExhausted", ""},
    {DisallowedByVpcEncryptionControl, "DisallowedByVpcEncryptionControl", ""},
    {IncompatibleAcceleratorInstanceTypes, "IncompatibleAcceleratorInstanceTypes", ""},
    {DependencyError, "DependencyError", ""},
  )

  # An [Lambda
  # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
  class Layer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the function layer.
    member arn : ::String, "Arn"

    # The size of the layer archive in bytes.
    member code_size : ::Int64, "CodeSize", default: 0_i64

    # The Amazon Resource Name (ARN) for a signing profile version.
    member signing_profile_version_arn : ::String, "SigningProfileVersionArn"

    # The Amazon Resource Name (ARN) of a signing job.
    member signing_job_arn : ::String, "SigningJobArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::LayerLastUpdateStatusReasonCode, LayerLastUpdateStatusReasonCode,
    {InternalError, "InternalError", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::LayerState, LayerState,
    {Active, "Active", ""},
    {Deleting, "Deleting", ""},
    {Failed, "Failed", ""},
    {Pending, "Pending", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::LayerStateFilter, LayerStateFilter,
    {None, "None", ""},
    {Active, "Active", ""},
    {Deleting, "Deleting", ""},
    {Failed, "Failed", ""},
    {Pending, "Pending", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::LayerStateReasonCode, LayerStateReasonCode,
    {InternalError, "InternalError", ""},
  )

  # A ZIP archive that contains the contents of an [Lambda
  # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
  # You can specify either an Amazon S3 location, or upload a layer archive
  # directly.
  class LayerVersionContentInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 bucket of the layer archive.
    member s3_bucket : ::String, "S3Bucket"

    # The Amazon S3 key of the layer archive.
    member s3_key : ::String, "S3Key"

    # For versioned objects, the version of the layer archive object to use.
    member s3_object_version : ::String, "S3ObjectVersion"

    # Specifies how the layer archive is stored. Valid values:
    #
    # - `COPY` (default) – Uploads a copy of your layer archive to Lambda.
    # - `REFERENCE` – Lambda references the layer archive from the
    #   specified Amazon S3 bucket.
    member s3_object_storage_mode : (AWS::Lambda::S3ObjectStorageMode | ::String), "S3ObjectStorageMode", converter: AWS::Lambda::Converters::S3ObjectStorageMode

    # The base64-encoded contents of the layer archive. Amazon Web Services
    # SDK and Amazon Web Services CLI clients handle the encoding for you.
    member zip_file : ::Bytes, "ZipFile", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " s3_bucket="
      @s3_bucket.inspect(io)
      io << ", s3_key="
      @s3_key.inspect(io)
      io << ", s3_object_version="
      @s3_object_version.inspect(io)
      io << ", s3_object_storage_mode="
      @s3_object_storage_mode.inspect(io)
      io << ", zip_file="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a version of an [Lambda
  # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
  class LayerVersionContentOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A link to the layer archive in Amazon S3 that is valid for 10 minutes.
    member location : ::String, "Location"

    # The SHA-256 hash of the layer archive.
    member code_sha256 : ::String, "CodeSha256"

    # The size of the layer archive in bytes.
    member code_size : ::Int64, "CodeSize", default: 0_i64

    # The Amazon Resource Name (ARN) for a signing profile version.
    member signing_profile_version_arn : ::String, "SigningProfileVersionArn"

    # The Amazon Resource Name (ARN) of a signing job.
    member signing_job_arn : ::String, "SigningJobArn"

    # The resolved Amazon S3 object that contains the layer archive.
    member resolved_s3_object : AWS::Lambda::ResolvedS3Object, "ResolvedS3Object"

    define_shape_methods
  end

  # Details about a version of an [Lambda
  # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
  class LayerVersionsListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the layer version.
    member layer_version_arn : ::String, "LayerVersionArn"

    # The version number.
    member version : ::Int64, "Version", default: 0_i64

    # The description of the version.
    member description : ::String, "Description"

    # The date that the version was created, in ISO 8601 format. For
    # example, `2018-11-27T15:10:45.123+0000`.
    member created_date : ::String, "CreatedDate"

    # A list of compatible [instruction set
    # architectures](https://docs.aws.amazon.com/lambda/latest/dg/foundation-arch.html).
    member compatible_architectures : ::Array((AWS::Lambda::Architecture | ::String)), "CompatibleArchitectures", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::Architecture)

    # The layer's compatible runtimes.
    #
    # The following list includes deprecated runtimes. For more information,
    # see [Runtime use after
    # deprecation](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtime-deprecation-levels).
    #
    # For a list of all currently supported runtimes, see [Supported
    # runtimes](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtimes-supported).
    member compatible_runtimes : ::Array((AWS::Lambda::Runtime | ::String)), "CompatibleRuntimes", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::Runtime)

    # The layer's open-source license.
    member license_info : ::String, "LicenseInfo"

    define_shape_methods
  end

  # Details about an [Lambda
  # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
  class LayersListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the layer.
    member layer_name : ::String, "LayerName"

    # The Amazon Resource Name (ARN) of the function layer.
    member layer_arn : ::String, "LayerArn"

    # The description of the layer. Not returned for layer versions that
    # have no parent layer.
    member description : ::String, "Description"

    # The current state of the layer. Possible values are `Pending`,
    # `Active`, `Failed`, and `Deleting`. Not returned for layer versions
    # that have no parent layer.
    member state : (AWS::Lambda::LayerState | ::String), "State", converter: AWS::Lambda::Converters::LayerState

    # The newest version of the layer. Not returned when the layer has no
    # versions or is in the `Deleting` state.
    member latest_matching_version : AWS::Lambda::LayerVersionsListItem, "LatestMatchingVersion"

    define_shape_methods
  end

  class ListAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `MyFunction`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Partial ARN** - `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Specify a function version to only list aliases that invoke that
    # version.
    member function_version : ::String, "FunctionVersion", ignore_serialize: true, http: {location: :query, wire: "FunctionVersion"}

    # Specify the pagination token that's returned by a previous request to
    # retrieve the next page of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # Limit the number of aliases returned.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token that's included if more results are available.
    member next_marker : ::String, "NextMarker"

    # A list of aliases.
    member aliases : ::Array(AWS::Lambda::AliasConfiguration), "Aliases"

    define_shape_methods
  end

  class ListCapacityProvidersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter capacity providers by their current state.
    member state : (AWS::Lambda::CapacityProviderState | ::String), "State", converter: AWS::Lambda::Converters::CapacityProviderState, ignore_serialize: true, http: {location: :query, wire: "State"}

    # Specify the pagination token that's returned by a previous request to
    # retrieve the next page of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of capacity providers to return.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListCapacityProvidersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of capacity providers in your account.
    member capacity_providers : ::Array(AWS::Lambda::CapacityProvider), "CapacityProviders", required: true

    # The pagination token that's included if more results are available.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListCodeSigningConfigsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify the pagination token that's returned by a previous request to
    # retrieve the next page of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # Maximum number of items to return.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListCodeSigningConfigsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token that's included if more results are available.
    member next_marker : ::String, "NextMarker"

    # The code signing configurations
    member code_signing_configs : ::Array(AWS::Lambda::CodeSigningConfig), "CodeSigningConfigs"

    define_shape_methods
  end

  class ListDurableExecutionJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda durable function. You can specify the
    # function in one of the following formats:
    #
    # - Function name, such as `my-function` or `my-function:1` with a
    #   version.
    # - Function ARN, such as
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - Partial ARN, such as `123456789012:function:my-function`.
    #
    # You can append a version number or `$LATEST` to any of the formats.
    # For a function that uses Lambda Managed Instances, you can also append
    # `$LATEST.PUBLISHED`. You can't specify an alias. The length constraint
    # applies only to the full ARN. If you specify only the function name,
    # it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Return only the jobs that you started for this function version.
    # Specify a version number or `$LATEST`. For a function that uses Lambda
    # Managed Instances, you can also specify `$LATEST.PUBLISHED`. You can't
    # specify an alias. If you also specify a version in `FunctionName`, the
    # two values must match.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    # Return only the jobs that have one of these statuses. Each status can
    # appear only once. Specify any of the following values:
    #
    # - `IN_PROGRESS` – The job is running. A job is active while its
    #   status is `IN_PROGRESS` or `CANCELLING`.
    # - `CANCELLING` – A `CancelDurableExecutionJob` request is cancelling
    #   the job. The job then changes to `CANCELLED`, or to `COMPLETED`,
    #   `FAILED`, or `TIMED_OUT` if it finishes before Lambda processes the
    #   cancellation.
    # - `CANCELLED` – A `CancelDurableExecutionJob` request cancelled the
    #   job.
    # - `COMPLETED` – The job processed every matching execution that it
    #   found.
    # - `FAILED` – The job failed. For details, see `FailureReason` in the
    #   `GetDurableExecutionJob` response.
    # - `TIMED_OUT` – The job didn't finish within 12 hours.
    member job_statuses : ::Array((AWS::Lambda::DurableExecutionJobStatus | ::String)), "JobStatuses", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::DurableExecutionJobStatus), ignore_serialize: true, http: {location: :query, wire: "JobStatuses", list: true}

    # Return only the jobs of this type.
    member job_type : (AWS::Lambda::DurableExecutionJobType | ::String), "JobType", converter: AWS::Lambda::Converters::DurableExecutionJobType, ignore_serialize: true, http: {location: :query, wire: "JobType"}

    # Specifies whether to return only dry-run jobs (`true`) or only jobs
    # that stop executions (`false`). If you don't specify this parameter,
    # the response includes both.
    member dry_run : ::Bool, "DryRun", ignore_serialize: true, http: {location: :query, wire: "DryRun"}

    # Specify the pagination token that's returned by a previous request to
    # retrieve the next page of results. Use the same `FunctionName`,
    # `Qualifier`, and filters as the previous request. A pagination token
    # expires after 24 hours.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of jobs to return (1-1000). The default is 100.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListDurableExecutionJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of jobs.
    member jobs : ::Array(AWS::Lambda::DurableExecutionJob), "Jobs", required: true

    # The pagination token that's included if more results are available.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListDurableExecutionsByFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function. You can specify a function
    # name, a partial ARN, or a full ARN.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # The function version to filter executions by. If you don't specify a
    # qualifier, this operation returns executions across all versions of
    # the Lambda function.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    # Filter executions by name. Only executions with names that matches
    # this string are returned.
    member durable_execution_name : ::String, "DurableExecutionName", ignore_serialize: true, http: {location: :query, wire: "DurableExecutionName"}

    # Filters the executions by status. Specify one of the following values:
    #
    # - `RUNNING` – The execution is running or waiting for pending
    #   operations to complete.
    # - `PAUSING` – The execution is waiting for an in-progress invocation
    #   to reach its next checkpoint before it pauses.
    # - `PAUSED` – The execution is paused, and Lambda doesn't invoke your
    #   function.
    # - `SUCCEEDED` – The execution completed successfully.
    # - `FAILED` – The execution completed with an error.
    # - `TIMED_OUT` – The execution exceeded its execution timeout.
    # - `STOPPED` – A `StopDurableExecution` request stopped the
    #   execution.
    # - `DELETING` – A `DeleteDurableExecution` request is deleting the
    #   execution and its data.
    member statuses : ::Array((AWS::Lambda::ExecutionStatus | ::String)), "Statuses", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::ExecutionStatus), ignore_serialize: true, http: {location: :query, wire: "Statuses", list: true}

    # Filter executions that started after this timestamp (ISO 8601 format).
    member started_after : ::Time, "StartedAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "StartedAfter"}

    # Filter executions that started before this timestamp (ISO 8601
    # format).
    member started_before : ::Time, "StartedBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "StartedBefore"}

    # Set to true to return results in chronological order (oldest first).
    # Default is false.
    member reverse_order : ::Bool, "ReverseOrder", ignore_serialize: true, http: {location: :query, wire: "ReverseOrder"}

    # Pagination token from a previous request to continue retrieving
    # results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # Maximum number of executions to return (1-1000). Default is 100.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  # The response from the ListDurableExecutionsByFunction operation,
  # containing a list of durable executions and pagination information.
  class ListDurableExecutionsByFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of durable execution summaries matching the filter criteria.
    member durable_executions : ::Array(AWS::Lambda::Execution), "DurableExecutions"

    # Pagination token for retrieving additional results. Present only if
    # there are more results available.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListEventSourceMappingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the event source.
    #
    # - **Amazon Kinesis** – The ARN of the data stream or a stream
    #   consumer.
    # - **Amazon DynamoDB Streams** – The ARN of the stream.
    # - **Amazon Simple Queue Service** – The ARN of the queue.
    # - **Amazon Managed Streaming for Apache Kafka** – The ARN of the
    #   cluster or the ARN of the VPC connection (for [cross-account event
    #   source
    #   mappings](https://docs.aws.amazon.com/lambda/latest/dg/with-msk.html#msk-multi-vpc)).
    # - **Amazon MQ** – The ARN of the broker.
    # - **Amazon DocumentDB** – The ARN of the DocumentDB change stream.
    member event_source_arn : ::String, "EventSourceArn", ignore_serialize: true, http: {location: :query, wire: "EventSourceArn"}

    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `MyFunction`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Version or Alias ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction:PROD`.
    # - **Partial ARN** – `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it's limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, http: {location: :query, wire: "FunctionName"}

    # A pagination token returned by a previous call.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of event source mappings to return. Note that
    # ListEventSourceMappings returns a maximum of 100 items in each
    # response, even if you set the number higher.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListEventSourceMappingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token that's returned when the response doesn't contain
    # all event source mappings.
    member next_marker : ::String, "NextMarker"

    # A list of event source mappings.
    member event_source_mappings : ::Array(AWS::Lambda::EventSourceMappingConfiguration), "EventSourceMappings"

    define_shape_methods
  end

  class ListFunctionEventInvokeConfigsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `my-function`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** - `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Specify the pagination token that's returned by a previous request to
    # retrieve the next page of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of configurations to return.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListFunctionEventInvokeConfigsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of configurations.
    member function_event_invoke_configs : ::Array(AWS::Lambda::FunctionEventInvokeConfig), "FunctionEventInvokeConfigs"

    # The pagination token that's included if more results are available.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListFunctionUrlConfigsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Specify the pagination token that's returned by a previous request to
    # retrieve the next page of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of function URLs to return in the response. Note
    # that `ListFunctionUrlConfigs` returns a maximum of 50 items in each
    # response, even if you set the number higher.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListFunctionUrlConfigsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of function URL configurations.
    member function_url_configs : ::Array(AWS::Lambda::FunctionUrlConfig), "FunctionUrlConfigs", required: true

    # The pagination token that's included if more results are available.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListFunctionVersionsByCapacityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the capacity provider to list function versions for.
    member capacity_provider_name : ::String, "CapacityProviderName", ignore_serialize: true, required: true, http: {location: :label, wire: "CapacityProviderName"}

    # Specify the pagination token that's returned by a previous request to
    # retrieve the next page of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of function versions to return in the response.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListFunctionVersionsByCapacityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the capacity provider.
    member capacity_provider_arn : ::String, "CapacityProviderArn", required: true

    # **Required.**
    # A list of function versions that use the specified capacity provider.
    member function_versions : ::Array(AWS::Lambda::FunctionVersionsByCapacityProviderListItem), "FunctionVersions", required: true

    # The pagination token that's included if more results are available.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListFunctionsByCodeSigningConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The The Amazon Resource Name (ARN) of the code signing configuration.
    member code_signing_config_arn : ::String, "CodeSigningConfigArn", ignore_serialize: true, required: true, http: {location: :label, wire: "CodeSigningConfigArn"}

    # Specify the pagination token that's returned by a previous request to
    # retrieve the next page of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # Maximum number of items to return.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListFunctionsByCodeSigningConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token that's included if more results are available.
    member next_marker : ::String, "NextMarker"

    # The function ARNs.
    member function_arns : ::Array(::String), "FunctionArns"

    define_shape_methods
  end

  class ListFunctionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # For Lambda@Edge functions, the Amazon Web Services Region of the
    # master function. For example, `us-east-1` filters the list of
    # functions to include only Lambda@Edge functions replicated from a
    # master function in US East (N. Virginia). If specified, you must set
    # `FunctionVersion` to `ALL`.
    member master_region : ::String, "MasterRegion", ignore_serialize: true, http: {location: :query, wire: "MasterRegion"}

    # Set to `ALL` to include entries for all published versions of each
    # function.
    member function_version : (AWS::Lambda::FunctionVersion | ::String), "FunctionVersion", converter: AWS::Lambda::Converters::FunctionVersion, ignore_serialize: true, http: {location: :query, wire: "FunctionVersion"}

    # Specify the pagination token that's returned by a previous request to
    # retrieve the next page of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of functions to return in the response. Note that
    # `ListFunctions` returns a maximum of 50 items in each response, even
    # if you set the number higher.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  # A list of Lambda functions.
  class ListFunctionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token that's included if more results are available.
    member next_marker : ::String, "NextMarker"

    # A list of Lambda functions.
    member functions : ::Array(AWS::Lambda::FunctionConfiguration), "Functions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_marker="
      @next_marker.inspect(io)
      io << ", functions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListLayerVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The compatible [instruction set
    # architecture](https://docs.aws.amazon.com/lambda/latest/dg/foundation-arch.html).
    member compatible_architecture : (AWS::Lambda::Architecture | ::String), "CompatibleArchitecture", converter: AWS::Lambda::Converters::Architecture, ignore_serialize: true, http: {location: :query, wire: "CompatibleArchitecture"}

    # A runtime identifier.
    #
    # The following list includes deprecated runtimes. For more information,
    # see [Runtime use after
    # deprecation](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtime-deprecation-levels).
    #
    # For a list of all currently supported runtimes, see [Supported
    # runtimes](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtimes-supported).
    member compatible_runtime : (AWS::Lambda::Runtime | ::String), "CompatibleRuntime", converter: AWS::Lambda::Converters::Runtime, ignore_serialize: true, http: {location: :query, wire: "CompatibleRuntime"}

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the layer. If you specify
    # only the layer name, it is limited to 140 characters in length.
    member layer_name : ::String, "LayerName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayerName"}

    # A pagination token returned by a previous call.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of versions to return.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListLayerVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token returned when the response doesn't contain all
    # versions.
    member next_marker : ::String, "NextMarker"

    # A list of versions.
    member layer_versions : ::Array(AWS::Lambda::LayerVersionsListItem), "LayerVersions"

    define_shape_methods
  end

  class ListLayersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The compatible [instruction set
    # architecture](https://docs.aws.amazon.com/lambda/latest/dg/foundation-arch.html).
    member compatible_architecture : (AWS::Lambda::Architecture | ::String), "CompatibleArchitecture", converter: AWS::Lambda::Converters::Architecture, ignore_serialize: true, http: {location: :query, wire: "CompatibleArchitecture"}

    # A runtime identifier.
    #
    # The following list includes deprecated runtimes. For more information,
    # see [Runtime use after
    # deprecation](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtime-deprecation-levels).
    #
    # For a list of all currently supported runtimes, see [Supported
    # runtimes](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtimes-supported).
    member compatible_runtime : (AWS::Lambda::Runtime | ::String), "CompatibleRuntime", converter: AWS::Lambda::Converters::Runtime, ignore_serialize: true, http: {location: :query, wire: "CompatibleRuntime"}

    # A pagination token returned by a previous call.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of layers to return.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    # Filters the list by layer state. Use `None` to list only layers that
    # have versions but no layer resource. If you don't specify a state, the
    # list includes every layer, including layers that have versions but no
    # layer resource.
    member states : ::Array((AWS::Lambda::LayerStateFilter | ::String)), "States", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::LayerStateFilter), ignore_serialize: true, http: {location: :query, wire: "States", list: true}

    define_shape_methods
  end

  class ListLayersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token returned when the response doesn't contain all
    # layers.
    member next_marker : ::String, "NextMarker"

    # A list of function layers.
    member layers : ::Array(AWS::Lambda::LayersListItem), "Layers"

    define_shape_methods
  end

  class ListProvisionedConcurrencyConfigsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Specify the pagination token that's returned by a previous request to
    # retrieve the next page of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # Specify a number to limit the number of configurations returned.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListProvisionedConcurrencyConfigsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of provisioned concurrency configurations.
    member provisioned_concurrency_configs : ::Array(AWS::Lambda::ProvisionedConcurrencyConfigListItem), "ProvisionedConcurrencyConfigs"

    # The pagination token that's included if more results are available.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource's Amazon Resource Name (ARN). Note: Lambda does not
    # support tags on versions or aliases, for example function versions or
    # function aliases.
    member resource : ::String, "Resource", ignore_serialize: true, required: true, http: {location: :label, wire: "Resource"}

    define_shape_methods
  end

  class ListTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource's tags.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class ListVersionsByFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `MyFunction`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Partial ARN** - `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Specify the pagination token that's returned by a previous request to
    # retrieve the next page of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of versions to return. Note that
    # `ListVersionsByFunction` returns a maximum of 50 items in each
    # response, even if you set the number higher.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListVersionsByFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token that's included if more results are available.
    member next_marker : ::String, "NextMarker"

    # A list of Lambda function versions.
    member versions : ::Array(AWS::Lambda::FunctionConfiguration), "Versions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_marker="
      @next_marker.inspect(io)
      io << ", versions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::LogFormat, LogFormat,
    {Json, "JSON", ""},
    {Text, "Text", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::LogType, LogType,
    {None, "None", ""},
    {Tail, "Tail", ""},
  )

  # The function's Amazon CloudWatch Logs configuration settings.
  class LoggingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The format in which Lambda sends your function's application and
    # system logs to CloudWatch. Select between plain text and structured
    # JSON.
    member log_format : (AWS::Lambda::LogFormat | ::String), "LogFormat", converter: AWS::Lambda::Converters::LogFormat

    # Set this property to filter the application logs for your function
    # that Lambda sends to CloudWatch. Lambda only sends application logs at
    # the selected level of detail and lower, where `TRACE` is the highest
    # level and `FATAL` is the lowest.
    member application_log_level : (AWS::Lambda::ApplicationLogLevel | ::String), "ApplicationLogLevel", converter: AWS::Lambda::Converters::ApplicationLogLevel

    # Set this property to filter the system logs for your function that
    # Lambda sends to CloudWatch. Lambda only sends system logs at the
    # selected level of detail and lower, where `DEBUG` is the highest level
    # and `WARN` is the lowest.
    member system_log_level : (AWS::Lambda::SystemLogLevel | ::String), "SystemLogLevel", converter: AWS::Lambda::Converters::SystemLogLevel

    # The name of the Amazon CloudWatch log group the function sends logs
    # to. By default, Lambda functions send logs to a default log group
    # named `/aws/lambda/`. To use a different log group, enter an existing
    # log group or enter a new log group name.
    member log_group : ::String, "LogGroup"

    define_shape_methods
  end

  struct ModeNotSupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Lambda function doesn't support the invocation mode requested. For
  # example, calling `Invoke` with `InvocationType=RequestResponse` on a
  # function configured for asynchronous-only invocation, or vice versa. For
  # more information about invocation types, see [Invoking Lambda
  # functions](https://docs.aws.amazon.com/lambda/latest/dg/invocation-options.html).
  class ModeNotSupportedException < ServiceError
    json_error ModeNotSupportedExceptionPayload, message: message, message_key: "message"
  end

  struct NoPublishedVersionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The function has no published versions available.
  class NoPublishedVersionException < ServiceError
    json_error NoPublishedVersionExceptionPayload, message: message, message_key: "Message"
  end

  # A destination for events that failed processing. For more information,
  # see [Adding a
  # destination](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async-retain-records.html#invocation-async-destinations).
  class OnFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the destination resource.
    #
    # To retain records of failed invocations from
    # [Kinesis](https://docs.aws.amazon.com/lambda/latest/dg/with-kinesis.html),
    # [DynamoDB](https://docs.aws.amazon.com/lambda/latest/dg/with-ddb.html),
    # [self-managed Apache
    # Kafka](https://docs.aws.amazon.com/lambda/latest/dg/kafka-on-failure.html),
    # or [Amazon
    # MSK](https://docs.aws.amazon.com/lambda/latest/dg/kafka-on-failure.html),
    # you can configure an Amazon SNS topic, Amazon SQS queue, Amazon S3
    # bucket, or Kafka topic as the destination.
    #
    # **Note:**
    #
    # Amazon SNS destinations have a message size limit of 256 KB. If the
    # combined size of the function request and response payload exceeds the
    # limit, Lambda will drop the payload when sending `OnFailure` event to
    # the destination. For details on this behavior, refer to [Retaining
    # records of asynchronous
    # invocations](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async-retain-records.html).
    #
    # To retain records of failed invocations from
    # [Kinesis](https://docs.aws.amazon.com/lambda/latest/dg/with-kinesis.html),
    # [DynamoDB](https://docs.aws.amazon.com/lambda/latest/dg/with-ddb.html),
    # [self-managed
    # Kafka](https://docs.aws.amazon.com/lambda/latest/dg/with-kafka.html#services-smaa-onfailure-destination)
    # or [Amazon
    # MSK](https://docs.aws.amazon.com/lambda/latest/dg/with-msk.html#services-msk-onfailure-destination),
    # you can configure an Amazon SNS topic, Amazon SQS queue, or Amazon S3
    # bucket as the destination.
    member destination : ::String, "Destination"

    define_shape_methods
  end

  # A destination for events that were processed successfully.
  #
  # To retain records of successful [asynchronous
  # invocations](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async.html#invocation-async-destinations),
  # you can configure an Amazon SNS topic, Amazon SQS queue, Lambda
  # function, or Amazon EventBridge event bus as the destination.
  #
  # **Note:**
  #
  # `OnSuccess` is not supported in `CreateEventSourceMapping` or
  # `UpdateEventSourceMapping` requests.
  class OnSuccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the destination resource.
    #
    # **Note:**
    #
    # Amazon SNS destinations have a message size limit of 256 KB. If the
    # combined size of the function request and response payload exceeds the
    # limit, Lambda will drop the payload when sending `OnFailure` event to
    # the destination. For details on this behavior, refer to [Retaining
    # records of asynchronous
    # invocations](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async-retain-records.html).
    member destination : ::String, "Destination"

    define_shape_methods
  end

  # Information about an operation within a durable execution.
  class Operation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for this operation.
    member id : ::String, "Id", required: true

    # **Required.**
    # The type of operation.
    member type_ : (AWS::Lambda::OperationType | ::String), "Type", converter: AWS::Lambda::Converters::OperationType, required: true

    # **Required.**
    # The date and time when the operation started, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the operation.
    member status : (AWS::Lambda::OperationStatus | ::String), "Status", converter: AWS::Lambda::Converters::OperationStatus, required: true

    # The unique identifier of the parent operation, if this operation is
    # running within a child context.
    member parent_id : ::String, "ParentId"

    # The customer-provided name for this operation.
    member name : ::String, "Name"

    # The subtype of the operation, providing additional categorization.
    member sub_type : ::String, "SubType"

    # The date and time when the operation ended, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Details about the execution, if this operation represents an
    # execution.
    member execution_details : AWS::Lambda::ExecutionDetails, "ExecutionDetails"

    # Details about the context, if this operation represents a context.
    member context_details : AWS::Lambda::ContextDetails, "ContextDetails"

    # Details about the step, if this operation represents a step.
    member step_details : AWS::Lambda::StepDetails, "StepDetails"

    # Details about the wait operation, if this operation represents a wait.
    member wait_details : AWS::Lambda::WaitDetails, "WaitDetails"

    member callback_details : AWS::Lambda::CallbackDetails, "CallbackDetails"

    member chained_invoke_details : AWS::Lambda::ChainedInvokeDetails, "ChainedInvokeDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", start_timestamp="
      @start_timestamp.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", parent_id="
      @parent_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", sub_type="
      @sub_type.inspect(io)
      io << ", end_timestamp="
      @end_timestamp.inspect(io)
      io << ", execution_details="
      io << "[REDACTED]"
      io << ", context_details="
      io << "[REDACTED]"
      io << ", step_details="
      io << "[REDACTED]"
      io << ", wait_details="
      @wait_details.inspect(io)
      io << ", callback_details="
      io << "[REDACTED]"
      io << ", chained_invoke_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::OperationAction, OperationAction,
    {Start, "START", ""},
    {Succeed, "SUCCEED", ""},
    {Fail, "FAIL", ""},
    {Retry, "RETRY", ""},
    {Cancel, "CANCEL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::OperationStatus, OperationStatus,
    {Started, "STARTED", ""},
    {Pending, "PENDING", ""},
    {Ready, "READY", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Stopped, "STOPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::OperationType, OperationType,
    {Execution, "EXECUTION", ""},
    {Context, "CONTEXT", ""},
    {Step, "STEP", ""},
    {Wait, "WAIT", ""},
    {Callback, "CALLBACK", ""},
    {ChainedInvoke, "CHAINED_INVOKE", ""},
  )

  # An update to be applied to an operation during checkpointing.
  class OperationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for this operation.
    member id : ::String, "Id", required: true

    # **Required.**
    # The type of operation to update.
    member type_ : (AWS::Lambda::OperationType | ::String), "Type", converter: AWS::Lambda::Converters::OperationType, required: true

    # **Required.**
    # The action to take on the operation.
    member action : (AWS::Lambda::OperationAction | ::String), "Action", converter: AWS::Lambda::Converters::OperationAction, required: true

    # The unique identifier of the parent operation, if this operation is
    # running within a child context.
    member parent_id : ::String, "ParentId"

    # The customer-provided name for this operation.
    member name : ::String, "Name"

    # The subtype of the operation, providing additional categorization.
    member sub_type : ::String, "SubType"

    # The payload for successful operations. The maximum payload size is 6
    # MB for synchronous `EXECUTION` operations (RequestResponse
    # invocationType), and 1 MB for asynchronous `EXECUTION` (Event
    # invocationType), `CHAINED_INVOKE`, `CONTEXT`, `STEP`, `WAIT`, and
    # `CALLBACK` operations.
    member payload : ::String, "Payload"

    # The error information for failed operations. The combined size of all
    # error fields is limited to 1 MB.
    member error : AWS::Lambda::ErrorObject, "Error"

    # Options for context operations.
    member context_options : AWS::Lambda::ContextOptions, "ContextOptions"

    # Options for step operations.
    member step_options : AWS::Lambda::StepOptions, "StepOptions"

    # Options for wait operations.
    member wait_options : AWS::Lambda::WaitOptions, "WaitOptions"

    member callback_options : AWS::Lambda::CallbackOptions, "CallbackOptions"

    member chained_invoke_options : AWS::Lambda::ChainedInvokeOptions, "ChainedInvokeOptions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", action="
      @action.inspect(io)
      io << ", parent_id="
      @parent_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", sub_type="
      @sub_type.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", error="
      io << "[REDACTED]"
      io << ", context_options="
      @context_options.inspect(io)
      io << ", step_options="
      @step_options.inspect(io)
      io << ", wait_options="
      @wait_options.inspect(io)
      io << ", callback_options="
      @callback_options.inspect(io)
      io << ", chained_invoke_options="
      @chained_invoke_options.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::PackageType, PackageType,
    {Zip, "Zip", ""},
    {Image, "Image", ""},
  )

  # Details about a [durable
  # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html)
  # that is pausing or paused.
  class PauseDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time when you requested the pause, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member pause_request_timestamp : ::Time, "PauseRequestTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies whether the pause also pauses the execution timeout.
    member execution_timeout_paused : ::Bool, "ExecutionTimeoutPaused", required: true

    # The reason that you provided when you paused the execution. This field
    # is only present if you set `IncludeExecutionData` to `true` in the
    # request.
    member reason : ::String, "Reason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pause_request_timestamp="
      @pause_request_timestamp.inspect(io)
      io << ", execution_timeout_paused="
      @execution_timeout_paused.inspect(io)
      io << ", reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PauseDurableExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the durable execution.
    member durable_execution_arn : ::String, "DurableExecutionArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DurableExecutionArn"}

    # A unique, case-sensitive identifier that you provide so that the
    # request completes no more than one time. If you repeat a request with
    # the same client token and parameters within 15 minutes, Lambda doesn't
    # pause the execution again and returns a successful response instead of
    # an error.
    member client_token : ::String, "ClientToken"

    # A description of why you're pausing the execution. Lambda records the
    # reason in the execution history.
    member reason : ::String, "Reason"

    # Specifies whether to pause the execution timeout while the execution
    # is paused. If `true`, Lambda extends the execution timeout by the time
    # the execution spends paused. An execution with a paused timeout still
    # times out 366 days after it started. The default value is `true`.
    member execution_timeout_paused : ::Bool, "ExecutionTimeoutPaused"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " durable_execution_arn="
      @durable_execution_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", reason="
      io << "[REDACTED]"
      io << ", execution_timeout_paused="
      @execution_timeout_paused.inspect(io)
      io << ">"
    end
  end

  class PauseDurableExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct PolicyLengthExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # The permissions policy for the resource is too large. For more
  # information, see [Lambda
  # quotas](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-limits.html).
  class PolicyLengthExceededException < ServiceError
    json_error PolicyLengthExceededExceptionPayload, message: message, message_key: "message"
  end

  struct PreconditionFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The RevisionId provided does not match the latest RevisionId for the
  # Lambda function or alias.
  #
  # - **For AddPermission and RemovePermission API operations:** Call
  #   `GetPolicy` to retrieve the latest RevisionId for your resource.
  # - **For all other API operations:** Call `GetFunction` or `GetAlias` to
  #   retrieve the latest RevisionId for your resource.
  class PreconditionFailedException < ServiceError
    json_error PreconditionFailedExceptionPayload, message: message, message_key: "message"
  end

  # Configuration for tag propagation to managed resources launched by the
  # capacity provider.
  class PropagateTags
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tag propagation mode. Set to `Explicit` to propagate the tags
    # specified in `ExplicitTags` to managed resources. Set to `None` to
    # disable tag propagation.
    member mode : (AWS::Lambda::PropagateTagsMode | ::String), "Mode", converter: AWS::Lambda::Converters::PropagateTagsMode

    # A list of tags to apply to managed resources when `Mode` is set to
    # `Explicit`. You can specify up to 40 tags.
    member explicit_tags : ::Hash(::String, ::String), "ExplicitTags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::PropagateTagsMode, PropagateTagsMode,
    {None, "None", "Tag propagation is disabled. No tags are applied to managed resources."},
    {Explicit, "Explicit", "Tags specified in `ExplicitTags` are applied to managed resources at\nlaunch."},
  )

  # Details about the provisioned concurrency configuration for a function
  # alias or version.
  class ProvisionedConcurrencyConfigListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the alias or version.
    member function_arn : ::String, "FunctionArn"

    # The amount of provisioned concurrency requested.
    member requested_provisioned_concurrent_executions : ::Int32, "RequestedProvisionedConcurrentExecutions"

    # The amount of provisioned concurrency available.
    member available_provisioned_concurrent_executions : ::Int32, "AvailableProvisionedConcurrentExecutions"

    # The amount of provisioned concurrency allocated. When a weighted alias
    # is used during linear and canary deployments, this value fluctuates
    # depending on the amount of concurrency that is provisioned for the
    # function versions.
    member allocated_provisioned_concurrent_executions : ::Int32, "AllocatedProvisionedConcurrentExecutions"

    # The status of the allocation process.
    member status : (AWS::Lambda::ProvisionedConcurrencyStatusEnum | ::String), "Status", converter: AWS::Lambda::Converters::ProvisionedConcurrencyStatusEnum

    # For failed allocations, the reason that provisioned concurrency could
    # not be allocated.
    member status_reason : ::String, "StatusReason"

    # The date and time that a user last updated the configuration, in [ISO
    # 8601 format](https://www.iso.org/iso-8601-date-and-time-format.html).
    member last_modified : ::String, "LastModified"

    define_shape_methods
  end

  struct ProvisionedConcurrencyConfigNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified configuration does not exist.
  class ProvisionedConcurrencyConfigNotFoundException < ServiceError
    json_error ProvisionedConcurrencyConfigNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::ProvisionedConcurrencyStatusEnum, ProvisionedConcurrencyStatusEnum,
    {InProgress, "IN_PROGRESS", ""},
    {Ready, "READY", ""},
    {Failed, "FAILED", ""},
  )

  # The [provisioned
  # mode](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventsourcemapping.html#invocation-eventsourcemapping-provisioned-mode)
  # configuration for the event source. Use Provisioned Mode to customize
  # the minimum and maximum number of event pollers for your event source.
  class ProvisionedPollerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The minimum number of event pollers this event source can scale down
    # to. For Amazon SQS events source mappings, default is 2, and minimum 2
    # required. For Amazon MSK and self-managed Apache Kafka event source
    # mappings, default is 1.
    member minimum_pollers : ::Int32, "MinimumPollers"

    # The maximum number of event pollers this event source can scale up to.
    # For Amazon SQS event source mappings, the accepted range is between 2
    # and 10,000, with a default of 200. For Amazon MSK and self-managed
    # Apache Kafka event source mappings, the accepted range is between 1
    # and 2,000, with a default of 200.
    member maximum_pollers : ::Int32, "MaximumPollers"

    # (Amazon MSK and self-managed Apache Kafka) The name of the provisioned
    # poller group. Use this option to group multiple ESMs within the event
    # source's VPC to share Event Poller Unit (EPU) capacity. You can use
    # this option to optimize Provisioned mode costs for your ESMs. You can
    # group up to 100 ESMs per poller group and aggregate maximum pollers
    # across all ESMs in a group cannot exceed 2000.
    member poller_group_name : ::String, "PollerGroupName"

    define_shape_methods
  end

  struct PublicPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource-based policy you tried to add to the Lambda resource would
  # grant public access to it, which isn't allowed.
  class PublicPolicyException < ServiceError
    json_error PublicPolicyExceptionPayload, message: message, message_key: "Message"
  end

  class PublishLayerVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the layer. If you specify
    # only the layer name, it is limited to 140 characters in length.
    member layer_name : ::String, "LayerName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayerName"}

    # The description of the version.
    member description : ::String, "Description"

    # **Required.**
    # The function layer archive.
    member content : AWS::Lambda::LayerVersionContentInput, "Content", required: true

    # A list of compatible [instruction set
    # architectures](https://docs.aws.amazon.com/lambda/latest/dg/foundation-arch.html).
    member compatible_architectures : ::Array((AWS::Lambda::Architecture | ::String)), "CompatibleArchitectures", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::Architecture)

    # A list of compatible [function
    # runtimes](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html).
    # Used for filtering with ListLayers and ListLayerVersions.
    #
    # The following list includes deprecated runtimes. For more information,
    # see [Runtime deprecation
    # policy](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtime-support-policy).
    member compatible_runtimes : ::Array((AWS::Lambda::Runtime | ::String)), "CompatibleRuntimes", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::Runtime)

    # The layer's software license. It can be any of the following:
    #
    # - An [SPDX license identifier](https://spdx.org/licenses/). For
    #   example, `MIT`.
    # - The URL of a license hosted on the internet. For example,
    #   `https://opensource.org/licenses/MIT`.
    # - The full text of the license.
    member license_info : ::String, "LicenseInfo"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " layer_name="
      @layer_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", compatible_architectures="
      @compatible_architectures.inspect(io)
      io << ", compatible_runtimes="
      @compatible_runtimes.inspect(io)
      io << ", license_info="
      @license_info.inspect(io)
      io << ">"
    end
  end

  class PublishLayerVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the layer version.
    member content : AWS::Lambda::LayerVersionContentOutput, "Content"

    # The ARN of the layer.
    member layer_arn : ::String, "LayerArn"

    # The ARN of the layer version.
    member layer_version_arn : ::String, "LayerVersionArn"

    # The description of the version.
    member description : ::String, "Description"

    # The date that the layer version was created, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member created_date : ::String, "CreatedDate"

    # The version number.
    member version : ::Int64, "Version", default: 0_i64

    # A list of compatible [instruction set
    # architectures](https://docs.aws.amazon.com/lambda/latest/dg/foundation-arch.html).
    member compatible_architectures : ::Array((AWS::Lambda::Architecture | ::String)), "CompatibleArchitectures", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::Architecture)

    # The layer's compatible runtimes.
    #
    # The following list includes deprecated runtimes. For more information,
    # see [Runtime use after
    # deprecation](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtime-deprecation-levels).
    #
    # For a list of all currently supported runtimes, see [Supported
    # runtimes](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtimes-supported).
    member compatible_runtimes : ::Array((AWS::Lambda::Runtime | ::String)), "CompatibleRuntimes", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::Runtime)

    # The layer's software license.
    member license_info : ::String, "LicenseInfo"

    define_shape_methods
  end

  class PublishVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `MyFunction`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Partial ARN** - `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Only publish a version if the hash value matches the value that's
    # specified. Use this option to avoid publishing a version if the
    # function code has changed since you last updated it. You can get the
    # hash for the version that you uploaded from the output of
    # UpdateFunctionCode.
    member code_sha256 : ::String, "CodeSha256"

    # A description for the version to override the description in the
    # function configuration.
    member description : ::String, "Description"

    # Only update the function if the revision ID matches the ID that's
    # specified. Use this option to avoid publishing a version if the
    # function configuration has changed since you last updated it.
    member revision_id : ::String, "RevisionId"

    # Specifies where to publish the function version or configuration.
    member publish_to : (AWS::Lambda::FunctionVersionLatestPublished | ::String), "PublishTo", converter: AWS::Lambda::Converters::FunctionVersionLatestPublished

    define_shape_methods
  end

  class PutFunctionCodeSigningConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The The Amazon Resource Name (ARN) of the code signing configuration.
    member code_signing_config_arn : ::String, "CodeSigningConfigArn", required: true

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `MyFunction`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Partial ARN** - `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    define_shape_methods
  end

  class PutFunctionCodeSigningConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The The Amazon Resource Name (ARN) of the code signing configuration.
    member code_signing_config_arn : ::String, "CodeSigningConfigArn", required: true

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `MyFunction`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Partial ARN** - `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", required: true

    define_shape_methods
  end

  class PutFunctionConcurrencyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # The number of simultaneous executions to reserve for the function.
    member reserved_concurrent_executions : ::Int32, "ReservedConcurrentExecutions", required: true

    define_shape_methods
  end

  class PutFunctionEventInvokeConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function, version, or alias.
    #
    # **Name formats**
    #
    # - **Function name** - `my-function` (name-only), `my-function:v1`
    #   (with alias).
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** - `123456789012:function:my-function`.
    #
    # You can append a version number or alias to any of the formats. The
    # length constraint applies only to the full ARN. If you specify only
    # the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # A version number or alias name.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    # The maximum number of times to retry when the function returns an
    # error.
    member maximum_retry_attempts : ::Int32, "MaximumRetryAttempts"

    # The maximum age of a request that Lambda sends to a function for
    # processing.
    member maximum_event_age_in_seconds : ::Int32, "MaximumEventAgeInSeconds"

    # A destination for events after they have been sent to a function for
    # processing.
    #
    # **Destinations**
    #
    # - **Function** - The Amazon Resource Name (ARN) of a Lambda function.
    # - **Queue** - The ARN of a standard SQS queue.
    # - **Bucket** - The ARN of an Amazon S3 bucket.
    # - **Topic** - The ARN of a standard SNS topic.
    # - **Event Bus** - The ARN of an Amazon EventBridge event bus.
    #
    # **Note:**
    #
    # S3 buckets are supported only for on-failure destinations. To retain
    # records of successful invocations, use another destination type.
    member destination_config : AWS::Lambda::DestinationConfig, "DestinationConfig"

    define_shape_methods
  end

  class PutFunctionRecursionConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # If you set your function's recursive loop detection configuration to
    # `Allow`, Lambda doesn't take any action when it detects your function
    # being invoked as part of a recursive loop. We recommend that you only
    # use this setting if your design intentionally uses a Lambda function
    # to write data back to the same Amazon Web Services resource that
    # invokes it.
    #
    # If you set your function's recursive loop detection configuration to
    # `Terminate`, Lambda stops your function being invoked and notifies you
    # when it detects your function being invoked as part of a recursive
    # loop.
    #
    # By default, Lambda sets your function's configuration to `Terminate`.
    #
    # **Important:**
    #
    # If your design intentionally uses a Lambda function to write data back
    # to the same Amazon Web Services resource that invokes the function,
    # then use caution and implement suitable guard rails to prevent
    # unexpected charges being billed to your Amazon Web Services account.
    # To learn more about best practices for using recursive invocation
    # patterns, see [Recursive patterns that cause run-away Lambda
    # functions](https://serverlessland.com/content/service/lambda/guides/aws-lambda-operator-guide/recursive-runaway)
    # in Serverless Land.
    member recursive_loop : (AWS::Lambda::RecursiveLoop | ::String), "RecursiveLoop", converter: AWS::Lambda::Converters::RecursiveLoop, required: true

    define_shape_methods
  end

  class PutFunctionRecursionConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of your function's recursive loop detection configuration.
    #
    # When this value is set to `Allow`and Lambda detects your function
    # being invoked as part of a recursive loop, it doesn't take any action.
    #
    # When this value is set to `Terminate` and Lambda detects your function
    # being invoked as part of a recursive loop, it stops your function
    # being invoked and notifies you.
    member recursive_loop : (AWS::Lambda::RecursiveLoop | ::String), "RecursiveLoop", converter: AWS::Lambda::Converters::RecursiveLoop

    define_shape_methods
  end

  class PutFunctionScalingConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # Specify a version or alias to set the scaling configuration for a
    # published version of the function.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, required: true, http: {location: :query, wire: "Qualifier"}

    # The scaling configuration to apply to the function, including minimum
    # and maximum execution environment limits.
    member function_scaling_config : AWS::Lambda::FunctionScalingConfig, "FunctionScalingConfig"

    define_shape_methods
  end

  class PutFunctionScalingConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the function after applying the scaling
    # configuration.
    member function_state : (AWS::Lambda::State | ::String), "FunctionState", converter: AWS::Lambda::Converters::State

    define_shape_methods
  end

  class PutProvisionedConcurrencyConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # The version number or alias name.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, required: true, http: {location: :query, wire: "Qualifier"}

    # **Required.**
    # The amount of provisioned concurrency to allocate for the version or
    # alias.
    member provisioned_concurrent_executions : ::Int32, "ProvisionedConcurrentExecutions", required: true

    define_shape_methods
  end

  class PutProvisionedConcurrencyConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of provisioned concurrency requested.
    member requested_provisioned_concurrent_executions : ::Int32, "RequestedProvisionedConcurrentExecutions"

    # The amount of provisioned concurrency allocated. When a weighted alias
    # is used during linear and canary deployments, this value fluctuates
    # depending on the amount of concurrency that is provisioned for the
    # function versions.
    member allocated_provisioned_concurrent_executions : ::Int32, "AllocatedProvisionedConcurrentExecutions"

    # The amount of provisioned concurrency available.
    member available_provisioned_concurrent_executions : ::Int32, "AvailableProvisionedConcurrentExecutions"

    # The status of the allocation process.
    member status : (AWS::Lambda::ProvisionedConcurrencyStatusEnum | ::String), "Status", converter: AWS::Lambda::Converters::ProvisionedConcurrencyStatusEnum

    # For failed allocations, the reason that provisioned concurrency could
    # not be allocated.
    member status_reason : ::String, "StatusReason"

    # The date and time that a user last updated the configuration, in [ISO
    # 8601 format](https://www.iso.org/iso-8601-date-and-time-format.html).
    member last_modified : ::String, "LastModified"

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda resource you want to add
    # the policy to. You can use a qualified or an unqualified ARN. The
    # value must be a complete ARN, and the operation does not accept
    # wildcard characters.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The policy document you want to add to your Lambda resource. This is
    # formatted as a JSON string.
    #
    # For more information, see [Working with resource-based policies in
    # Lambda](https://docs.aws.amazon.com/lambda/latest/dg/access-control-resource-based.html)
    # in the *Lambda Developer Guide*.
    member policy : ::String, "Policy", required: true

    # The revision ID that the existing policy must match for the
    # replacement to proceed. If the revision ID doesn't match, the
    # operation fails with a `PreconditionFailedException` error. To
    # retrieve the current revision ID, use the GetResourcePolicy operation.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource-based policy that Lambda adds to the resource.
    member policy : ::String, "Policy"

    # The revision ID of the policy that Lambda adds to your Lambda
    # resource.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  class PutRuntimeManagementConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # Specify a version of the function. This can be `$LATEST` or a
    # published version number. If no value is specified, the configuration
    # for the `$LATEST` version is returned.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    # **Required.**
    # Specify the runtime update mode.
    #
    # - **Auto (default)** - Automatically update to the most recent and
    #   secure runtime version using a [Two-phase runtime version
    #   rollout](https://docs.aws.amazon.com/lambda/latest/dg/runtimes-update.html#runtime-management-two-phase).
    #   This is the best choice for most customers to ensure they always
    #   benefit from runtime updates.
    # - **Function update** - Lambda updates the runtime of your function to
    #   the most recent and secure runtime version when you update your
    #   function. This approach synchronizes runtime updates with function
    #   deployments, giving you control over when runtime updates are
    #   applied and allowing you to detect and mitigate rare runtime update
    #   incompatibilities early. When using this setting, you need to
    #   regularly update your functions to keep their runtime up-to-date.
    # - **Manual** - You specify a runtime version in your function
    #   configuration. The function will use this runtime version
    #   indefinitely. In the rare case where a new runtime version is
    #   incompatible with an existing function, this allows you to roll back
    #   your function to an earlier runtime version. For more information,
    #   see [Roll back a runtime
    #   version](https://docs.aws.amazon.com/lambda/latest/dg/runtimes-update.html#runtime-management-rollback).
    member update_runtime_on : (AWS::Lambda::UpdateRuntimeOn | ::String), "UpdateRuntimeOn", converter: AWS::Lambda::Converters::UpdateRuntimeOn, required: true

    # The ARN of the runtime version you want the function to use.
    #
    # **Note:**
    #
    # This is only required if you're using the **Manual** runtime update
    # mode.
    member runtime_version_arn : ::String, "RuntimeVersionArn"

    define_shape_methods
  end

  class PutRuntimeManagementConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The runtime update mode.
    member update_runtime_on : (AWS::Lambda::UpdateRuntimeOn | ::String), "UpdateRuntimeOn", converter: AWS::Lambda::Converters::UpdateRuntimeOn, required: true

    # **Required.**
    # The ARN of the function
    member function_arn : ::String, "FunctionArn", required: true

    # The ARN of the runtime the function is configured to use. If the
    # runtime update mode is **manual**, the ARN is returned, otherwise
    # `null` is returned.
    member runtime_version_arn : ::String, "RuntimeVersionArn"

    define_shape_methods
  end

  struct RecursiveInvocationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Lambda has detected your function being invoked in a recursive loop with
  # other Amazon Web Services resources and stopped your function's
  # invocation.
  class RecursiveInvocationException < ServiceError
    json_error RecursiveInvocationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::RecursiveLoop, RecursiveLoop,
    {Allow, "Allow", ""},
    {Terminate, "Terminate", ""},
  )

  class RemoveLayerVersionPermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the layer. If you specify
    # only the layer name, it is limited to 140 characters in length.
    member layer_name : ::String, "LayerName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayerName"}

    # **Required.**
    # The version number.
    member version_number : ::Int64, "VersionNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionNumber"}

    # **Required.**
    # The identifier that was specified when the statement was added.
    member statement_id : ::String, "StatementId", ignore_serialize: true, required: true, http: {location: :label, wire: "StatementId"}

    # Only update the policy if the revision ID matches the ID specified.
    # Use this option to avoid modifying a policy that has changed since you
    # last read it.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, http: {location: :query, wire: "RevisionId"}

    define_shape_methods
  end

  class RemovePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function, version, or alias.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function` (name-only), `my-function:v1`
    #   (with alias).
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # You can append a version number or alias to any of the formats. The
    # length constraint applies only to the full ARN. If you specify only
    # the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # Statement ID of the permission to remove.
    member statement_id : ::String, "StatementId", ignore_serialize: true, required: true, http: {location: :label, wire: "StatementId"}

    # Specify a version or alias to remove permissions from a published
    # version of the function.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    # Update the policy only if the revision ID matches the ID that's
    # specified. Use this option to avoid modifying a policy that has
    # changed since you last read it.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, http: {location: :query, wire: "RevisionId"}

    define_shape_methods
  end

  struct RequestTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # The request payload exceeded the `Invoke` request body JSON input quota.
  # For more information, see [Lambda
  # quotas](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-limits.html).
  class RequestTooLargeException < ServiceError
    json_error RequestTooLargeExceptionPayload, message: message, message_key: "message"
  end

  # Details about the resolved Amazon S3 object that contains a function's
  # deployment package.
  class ResolvedS3Object
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 bucket that contains the deployment package.
    member s3_bucket : ::String, "S3Bucket"

    # The Amazon S3 key of the deployment package.
    member s3_key : ::String, "S3Key"

    # The version of the deployment package object.
    member s3_object_version : ::String, "S3ObjectVersion"

    define_shape_methods
  end

  struct ResourceConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource already exists, or another operation is in progress.
  class ResourceConflictException < ServiceError
    json_error ResourceConflictExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation conflicts with the resource's availability. For example,
  # you tried to update an event source mapping in the CREATING state, or
  # you tried to delete an event source mapping currently UPDATING.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource specified in the request does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotReadyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The function is inactive and its VPC connection is no longer available.
  # Wait for the VPC connection to reestablish and try again.
  class ResourceNotReadyException < ServiceError
    json_error ResourceNotReadyExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::ResponseStreamingInvocationType, ResponseStreamingInvocationType,
    {RequestResponse, "RequestResponse", ""},
    {DryRun, "DryRun", ""},
  )

  class ResumeDurableExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the durable execution.
    member durable_execution_arn : ::String, "DurableExecutionArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DurableExecutionArn"}

    # A unique, case-sensitive identifier that you provide so that the
    # request completes no more than one time. If you repeat a request with
    # the same client token and parameters within 15 minutes, Lambda doesn't
    # resume the execution again and returns a successful response instead
    # of an error.
    member client_token : ::String, "ClientToken"

    # A description of why you're resuming the execution. Lambda records the
    # reason in the execution history.
    member reason : ::String, "Reason"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " durable_execution_arn="
      @durable_execution_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ResumeDurableExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about retry attempts for an operation.
  class RetryDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current attempt number for this operation.
    member current_attempt : ::Int32, "CurrentAttempt", default: 0

    # The delay before the next retry attempt, in seconds.
    member next_attempt_delay_seconds : ::Int32, "NextAttemptDelaySeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::Runtime, Runtime,
    {Nodejs, "nodejs", ""},
    {Nodejs43, "nodejs4.3", ""},
    {Nodejs610, "nodejs6.10", ""},
    {Nodejs810, "nodejs8.10", ""},
    {Nodejs10x, "nodejs10.x", ""},
    {Nodejs12x, "nodejs12.x", ""},
    {Nodejs14x, "nodejs14.x", ""},
    {Nodejs16x, "nodejs16.x", ""},
    {Nodejs18x, "nodejs18.x", ""},
    {Nodejs20x, "nodejs20.x", ""},
    {Nodejs22x, "nodejs22.x", ""},
    {Nodejs24x, "nodejs24.x", ""},
    {Java8, "java8", ""},
    {Java8al2, "java8.al2", ""},
    {Java11, "java11", ""},
    {Java17, "java17", ""},
    {Java21, "java21", ""},
    {Java25, "java25", ""},
    {Python27, "python2.7", ""},
    {Python36, "python3.6", ""},
    {Python37, "python3.7", ""},
    {Python38, "python3.8", ""},
    {Python39, "python3.9", ""},
    {Python310, "python3.10", ""},
    {Python311, "python3.11", ""},
    {Python312, "python3.12", ""},
    {Python313, "python3.13", ""},
    {Python314, "python3.14", ""},
    {Dotnetcore10, "dotnetcore1.0", ""},
    {Dotnetcore20, "dotnetcore2.0", ""},
    {Dotnetcore21, "dotnetcore2.1", ""},
    {Dotnetcore31, "dotnetcore3.1", ""},
    {Dotnet6, "dotnet6", ""},
    {Dotnet8, "dotnet8", ""},
    {Dotnet10, "dotnet10", ""},
    {Nodejs43edge, "nodejs4.3-edge", ""},
    {Go1x, "go1.x", ""},
    {Ruby25, "ruby2.5", ""},
    {Ruby27, "ruby2.7", ""},
    {Ruby32, "ruby3.2", ""},
    {Ruby33, "ruby3.3", ""},
    {Ruby34, "ruby3.4", ""},
    {Ruby40, "ruby4.0", ""},
    {Provided, "provided", ""},
    {Providedal2, "provided.al2", ""},
    {Providedal2023, "provided.al2023", ""},
    {Nodejs26x, "nodejs26.x", ""},
    {Python315, "python3.15", ""},
    {Java8al2023, "java8.al2023", ""},
    {Java11al2023, "java11.al2023", ""},
    {Java17al2023, "java17.al2023", ""},
    {Custom, "custom", ""},
  )

  struct RuntimeAliasDeletedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the exception type for a deleted runtime alias.
    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # The runtime alias for your function is no longer available. Update your
  # function to use an available runtime alias.
  class RuntimeAliasDeletedException < ServiceError
    json_error RuntimeAliasDeletedExceptionPayload, message: message, message_key: "message"
  end

  # The ARN of the runtime and any errors that occured.
  class RuntimeVersionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the runtime version you want the function to use.
    member runtime_version_arn : ::String, "RuntimeVersionArn"

    # Error response when Lambda is unable to retrieve the runtime version
    # for a function.
    member error : AWS::Lambda::RuntimeVersionError, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " runtime_version_arn="
      @runtime_version_arn.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct RuntimeVersionDeletedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the exception type for a deleted runtime version.
    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # The runtime version used by your function is no longer available. Update
  # your function to use an available runtime version or runtime alias.
  class RuntimeVersionDeletedException < ServiceError
    json_error RuntimeVersionDeletedExceptionPayload, message: message, message_key: "message"
  end

  # Any error returned when the runtime version information for the function
  # could not be retrieved.
  class RuntimeVersionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code.
    member error_code : ::String, "ErrorCode"

    # The error message.
    member message : ::String, "Message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error_code="
      @error_code.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Setting controls how your function accesses data from an Amazon S3 file
  # system.
  class S3FilesConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies if a function reads from the file system for the lowest
    # latency, or through Amazon S3 Files feature "direct Amazon S3 bucket
    # reads" for the highest throughput. Valid values:
    #
    # - `AUTO` (default) – Direct reads are active for functions you
    #   configure with 512 MB or more of memory.
    # - `ENABLED` – Enforces all reads are directly from the Amazon S3
    #   bucket, regardless of available memory (less than 512 MB).
    # - `DISABLED` – Routes all reads through the file system, regardless
    #   of memory configuration.
    #
    # To use direct reads, you must grant the execution role the
    # `s3:GetObject` and `s3:GetObjectVersion` permissions. If a direct read
    # fails, Lambda automatically falls back to reading through the file
    # system.
    member direct_s3_read : (AWS::Lambda::DirectS3Read | ::String), "DirectS3Read", converter: AWS::Lambda::Converters::DirectS3Read

    define_shape_methods
  end

  struct S3FilesMountConnectivityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The Lambda function couldn't make a network connection to the configured
  # S3 Files access point.
  class S3FilesMountConnectivityException < ServiceError
    json_error S3FilesMountConnectivityExceptionPayload, message: message, message_key: "Message"
  end

  struct S3FilesMountFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The Lambda function couldn't mount the configured S3 Files access point
  # due to a permission or configuration issue.
  class S3FilesMountFailureException < ServiceError
    json_error S3FilesMountFailureExceptionPayload, message: message, message_key: "Message"
  end

  struct S3FilesMountTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The Lambda function made a network connection to the configured S3 Files
  # access point, but the mount operation timed out.
  class S3FilesMountTimeoutException < ServiceError
    json_error S3FilesMountTimeoutExceptionPayload, message: message, message_key: "Message"
  end

  # The method Lambda uses to store a function's deployment package —
  # either by copying the package into Lambda-managed storage (`COPY`) or by
  # referencing it directly from the source Amazon S3 bucket (`REFERENCE`).
  ::AWS::Core.define_aws_enum(::AWS::Lambda::S3ObjectStorageMode, S3ObjectStorageMode,
    {Copy, "COPY", "The default storage mode. Uploads a copy of your deployment package to\nLambda."},
    {Reference, "REFERENCE", "The reference storage mode. Lambda references the deployment package from\nthe specified Amazon S3 bucket without uploading a copy."},
  )

  # (Amazon SQS only) The scaling configuration for the event source. To
  # remove the configuration, pass an empty value.
  class ScalingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Limits the number of concurrent instances that the Amazon SQS event
    # source can invoke.
    member maximum_concurrency : ::Int32, "MaximumConcurrency"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::SchemaRegistryEventRecordFormat, SchemaRegistryEventRecordFormat,
    {Json, "JSON", ""},
    {Source, "SOURCE", ""},
  )

  # The self-managed Apache Kafka cluster for your event source.
  class SelfManagedEventSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of bootstrap servers for your Kafka brokers in the following
    # format: `"KAFKA_BOOTSTRAP_SERVERS":
    # ["abc.xyz.com:xxxx","abc2.xyz.com:xxxx"]`.
    member endpoints : ::Hash((AWS::Lambda::EndPointType | ::String), ::Array(::String)), "Endpoints", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Lambda::EndPointType, AWS::JSON::IdentityConverter(::Array(::String)))

    define_shape_methods
  end

  # Specific configuration settings for a self-managed Apache Kafka event
  # source.
  class SelfManagedKafkaEventSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Kafka consumer group to join. The consumer
    # group ID must be unique among all your Kafka event sources. After
    # creating a Kafka event source mapping with the consumer group ID
    # specified, you cannot update this value. For more information, see
    # [Customizable consumer group
    # ID](https://docs.aws.amazon.com/lambda/latest/dg/with-kafka-process.html#services-smaa-topic-add).
    member consumer_group_id : ::String, "ConsumerGroupId"

    # Specific configuration settings for a Kafka schema registry.
    member schema_registry_config : AWS::Lambda::KafkaSchemaRegistryConfig, "SchemaRegistryConfig"

    # The mode that Lambda uses to consume records from your self-managed
    # Apache Kafka topic. Valid values are the following:
    #
    # - `Stream` (default) – Lambda consumes records using a Kafka
    #   consumer group and preserves the order of records within each
    #   partition.
    # - `Queue` – Lambda consumes records using a Kafka share group.
    #   Multiple consumers can process records from the same partition
    #   concurrently, so Lambda doesn't preserve per-partition order. To use
    #   Queue mode, your cluster must run Apache Kafka version 4.2 or later
    #   with share groups enabled.
    #
    # If you omit this parameter, Lambda uses `Stream`.
    #
    # You cannot change `ConsumptionMode` after you create the event source
    # mapping. To use a different consumption mode, create a new event
    # source mapping.
    #
    # When `ConsumptionMode` is `Queue`, the `StartingPosition`,
    # `StartingPositionTimestamp`, and `MaximumBatchingWindowInSeconds`
    # parameters are not supported.
    member consumption_mode : (AWS::Lambda::KafkaEventSourceMappingConsumptionMode | ::String), "ConsumptionMode", converter: AWS::Lambda::Converters::KafkaEventSourceMappingConsumptionMode

    define_shape_methods
  end

  class SendDurableExecutionCallbackFailureRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the callback operation.
    member callback_id : ::String, "CallbackId", ignore_serialize: true, required: true, http: {location: :label, wire: "CallbackId"}

    # Error details describing why the callback operation failed. The
    # combined size of all error fields is limited to 1 MB.
    member error : AWS::Lambda::ErrorObject, "Error", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " callback_id="
      @callback_id.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SendDurableExecutionCallbackFailureResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class SendDurableExecutionCallbackHeartbeatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the callback operation.
    member callback_id : ::String, "CallbackId", ignore_serialize: true, required: true, http: {location: :label, wire: "CallbackId"}

    define_shape_methods
  end

  class SendDurableExecutionCallbackHeartbeatResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class SendDurableExecutionCallbackSuccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the callback operation.
    member callback_id : ::String, "CallbackId", ignore_serialize: true, required: true, http: {location: :label, wire: "CallbackId"}

    # The result data from the successful callback operation. Maximum size
    # is 1 MB.
    member result : ::Bytes, "Result", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " callback_id="
      @callback_id.inspect(io)
      io << ", result="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SendDurableExecutionCallbackSuccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct SerializedRequestEntityTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error type.
    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # The request payload exceeded the maximum allowed size for serialized
  # request entities.
  class SerializedRequestEntityTooLargeException < ServiceError
    json_error SerializedRequestEntityTooLargeExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Lambda service encountered an internal error.
  class ServiceException < ServiceError
    json_error ServiceExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request would exceed a service quota. For more information about
  # Lambda service quotas, see [Lambda
  # quotas](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-limits.html).
  # To request a quota increase, see [Requesting a quota
  # increase](https://docs.aws.amazon.com/servicequotas/latest/userguide/request-quota-increase.html)
  # in the *Service Quotas User Guide*.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # The function's [Lambda
  # SnapStart](https://docs.aws.amazon.com/lambda/latest/dg/snapstart.html)
  # setting. Set `ApplyOn` to `PublishedVersions` to create a snapshot of
  # the initialized execution environment when you publish a function
  # version.
  class SnapStart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Set to `PublishedVersions` to create a snapshot of the initialized
    # execution environment when you publish a function version.
    member apply_on : (AWS::Lambda::SnapStartApplyOn | ::String), "ApplyOn", converter: AWS::Lambda::Converters::SnapStartApplyOn

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::SnapStartApplyOn, SnapStartApplyOn,
    {PublishedVersions, "PublishedVersions", ""},
    {None, "None", ""},
  )

  struct SnapStartExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The `afterRestore()` [runtime
  # hook](https://docs.aws.amazon.com/lambda/latest/dg/snapstart-runtime-hooks.html)
  # encountered an error. For more information, check the Amazon CloudWatch
  # logs.
  class SnapStartException < ServiceError
    json_error SnapStartExceptionPayload, message: message, message_key: "Message"
  end

  struct SnapStartNotReadyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Lambda is initializing your function. You can invoke the function when
  # the [function
  # state](https://docs.aws.amazon.com/lambda/latest/dg/functions-states.html)
  # becomes `Active`.
  class SnapStartNotReadyException < ServiceError
    json_error SnapStartNotReadyExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::SnapStartOptimizationStatus, SnapStartOptimizationStatus,
    {On, "On", ""},
    {Off, "Off", ""},
  )

  struct SnapStartRegenerationFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The exception message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Lambda couldn't regenerate the SnapStart snapshot for the function.
  # SnapStart-enabled functions periodically regenerate snapshots when their
  # underlying runtime or dependencies change; this regeneration failed.
  # Wait for Lambda to retry, or update the function's configuration to
  # trigger a new snapshot. For more information, see [Lambda
  # SnapStart](https://docs.aws.amazon.com/lambda/latest/dg/snapstart.html).
  class SnapStartRegenerationFailureException < ServiceError
    json_error SnapStartRegenerationFailureExceptionPayload, message: message, message_key: "Message"
  end

  # The function's
  # [SnapStart](https://docs.aws.amazon.com/lambda/latest/dg/snapstart.html)
  # setting.
  class SnapStartResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When set to `PublishedVersions`, Lambda creates a snapshot of the
    # execution environment when you publish a function version.
    member apply_on : (AWS::Lambda::SnapStartApplyOn | ::String), "ApplyOn", converter: AWS::Lambda::Converters::SnapStartApplyOn

    # When you provide a [qualified Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/lambda/latest/dg/configuration-versions.html#versioning-versions-using),
    # this response element indicates whether SnapStart is activated for the
    # specified function version.
    member optimization_status : (AWS::Lambda::SnapStartOptimizationStatus | ::String), "OptimizationStatus", converter: AWS::Lambda::Converters::SnapStartOptimizationStatus

    define_shape_methods
  end

  struct SnapStartTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Lambda couldn't restore the snapshot within the timeout limit.
  class SnapStartTimeoutException < ServiceError
    json_error SnapStartTimeoutExceptionPayload, message: message, message_key: "Message"
  end

  # To secure and define access to your event source, you can specify the
  # authentication protocol, VPC components, or virtual host.
  class SourceAccessConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of authentication protocol, VPC components, or virtual host
    # for your event source. For example: `"Type":"SASL_SCRAM_512_AUTH"`.
    #
    # - `BASIC_AUTH` – (Amazon MQ) The Secrets Manager secret that stores
    #   your broker credentials.
    # - `BASIC_AUTH` – (Self-managed Apache Kafka) The Secrets Manager ARN
    #   of your secret key used for SASL/PLAIN authentication of your Apache
    #   Kafka brokers.
    # - `VPC_SUBNET` – (Self-managed Apache Kafka) The subnets associated
    #   with your VPC. Lambda connects to these subnets to fetch data from
    #   your self-managed Apache Kafka cluster.
    # - `VPC_SECURITY_GROUP` – (Self-managed Apache Kafka) The VPC
    #   security group used to manage access to your self-managed Apache
    #   Kafka brokers.
    # - `SASL_SCRAM_256_AUTH` – (Self-managed Apache Kafka) The Secrets
    #   Manager ARN of your secret key used for SASL SCRAM-256
    #   authentication of your self-managed Apache Kafka brokers.
    # - `SASL_SCRAM_512_AUTH` – (Amazon MSK, Self-managed Apache Kafka)
    #   The Secrets Manager ARN of your secret key used for SASL SCRAM-512
    #   authentication of your self-managed Apache Kafka brokers.
    # - `VIRTUAL_HOST` –- (RabbitMQ) The name of the virtual host in your
    #   RabbitMQ broker. Lambda uses this RabbitMQ host as the event source.
    #   This property cannot be specified in an UpdateEventSourceMapping API
    #   call.
    # - `CLIENT_CERTIFICATE_TLS_AUTH` – (Amazon MSK, self-managed Apache
    #   Kafka) The Secrets Manager ARN of your secret key containing the
    #   certificate chain (X.509 PEM), private key (PKCS#8 PEM), and private
    #   key password (optional) used for mutual TLS authentication of your
    #   MSK/Apache Kafka brokers.
    # - `SERVER_ROOT_CA_CERTIFICATE` – (Self-managed Apache Kafka) The
    #   Secrets Manager ARN of your secret key containing the root CA
    #   certificate (X.509 PEM) used for TLS encryption of your Apache Kafka
    #   brokers.
    # - `OAUTHBEARER_AUTH` – (Self-managed Apache Kafka) The Secrets
    #   Manager ARN of your secret key containing the OAuth 2.0 credentials
    #   that Lambda uses for SASL/OAUTHBEARER authentication with your
    #   Apache Kafka brokers. For the contents of the secret, see
    #   [Configuring the OAuth
    #   secret](https://docs.aws.amazon.com/lambda/latest/dg/kafka-cluster-auth.html#smaa-auth-oauth-secret).
    # - `OAUTHBEARER_SCOPE` – (Self-managed Apache Kafka) The OAuth 2.0
    #   scope that Lambda requests when it acquires an access token. The
    #   `URI` field holds the scope value, not a secret ARN. This type
    #   requires `OAUTHBEARER_AUTH`.
    # - `OAUTHBEARER_AUDIENCE` – (Self-managed Apache Kafka) The OAuth 2.0
    #   audience that Lambda requests when it acquires an access token. The
    #   `URI` field holds the audience value, not a secret ARN. This type
    #   requires either `OAUTHBEARER_AUTH` or `IAM_OAUTHBEARER_AUTH`.
    # - `OAUTHBEARER_LOGICAL_CLUSTER` – (Self-managed Apache Kafka) The
    #   logical cluster identifier that Lambda sends to a Confluent Cloud
    #   broker. The `URI` field holds the identifier, not a secret ARN. This
    #   type requires `OAUTHBEARER_AUTH`.
    # - `OAUTHBEARER_IDENTITY_POOL` – (Self-managed Apache Kafka) The
    #   identity pool identifier that Lambda sends to a Confluent Cloud
    #   broker. The `URI` field holds the identifier, not a secret ARN. This
    #   type requires `OAUTHBEARER_AUTH`.
    # - `IAM_AUTH` – (Self-managed Apache Kafka) Authenticate with
    #   Identity and Access Management (IAM). Your function's execution role
    #   signs each connection, so there is no secret to provide. Omit the
    #   `URI` field for this type.
    # - `IAM_OAUTHBEARER_AUTH` – (Self-managed Apache Kafka) Authenticate
    #   with an Amazon Web Services web identity token over
    #   SASL/OAUTHBEARER. Lambda requests the token for your function's
    #   execution role, so there is no secret to provide. Omit the `URI`
    #   field for this type. This type requires `OAUTHBEARER_AUDIENCE` and
    #   does not support the other `OAUTHBEARER` types.
    member type_ : (AWS::Lambda::SourceAccessType | ::String), "Type", converter: AWS::Lambda::Converters::SourceAccessType

    # The value for your chosen configuration in `Type`. For example:
    # `"URI":
    # "arn:aws:secretsmanager:us-east-1:01234567890:secret:MyBrokerSecretName"`.
    member uri : ::String, "URI"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::SourceAccessType, SourceAccessType,
    {BasicAuth, "BASIC_AUTH", ""},
    {VpcSubnet, "VPC_SUBNET", ""},
    {VpcSecurityGroup, "VPC_SECURITY_GROUP", ""},
    {SaslScram512Auth, "SASL_SCRAM_512_AUTH", ""},
    {SaslScram256Auth, "SASL_SCRAM_256_AUTH", ""},
    {VirtualHost, "VIRTUAL_HOST", ""},
    {ClientCertificateTlsAuth, "CLIENT_CERTIFICATE_TLS_AUTH", ""},
    {ServerRootCaCertificate, "SERVER_ROOT_CA_CERTIFICATE", ""},
    {OauthbearerAuth, "OAUTHBEARER_AUTH", ""},
    {OauthbearerScope, "OAUTHBEARER_SCOPE", ""},
    {OauthbearerAudience, "OAUTHBEARER_AUDIENCE", ""},
    {OauthbearerLogicalCluster, "OAUTHBEARER_LOGICAL_CLUSTER", ""},
    {OauthbearerIdentityPool, "OAUTHBEARER_IDENTITY_POOL", ""},
    {IamAuth, "IAM_AUTH", ""},
    {IamOauthbearerAuth, "IAM_OAUTHBEARER_AUTH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::State, State,
    {Pending, "Pending", ""},
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
    {Failed, "Failed", ""},
    {Deactivating, "Deactivating", ""},
    {Deactivated, "Deactivated", ""},
    {ActiveNonInvocable, "ActiveNonInvocable", ""},
    {Deleting, "Deleting", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::StateReasonCode, StateReasonCode,
    {Idle, "Idle", ""},
    {Creating, "Creating", ""},
    {Restoring, "Restoring", ""},
    {EniLimitExceeded, "EniLimitExceeded", ""},
    {InsufficientRolePermissions, "InsufficientRolePermissions", ""},
    {InvalidConfiguration, "InvalidConfiguration", ""},
    {InternalError, "InternalError", ""},
    {SubnetOutOfIpAddresses, "SubnetOutOfIPAddresses", ""},
    {InvalidSubnet, "InvalidSubnet", ""},
    {InvalidSecurityGroup, "InvalidSecurityGroup", ""},
    {ImageDeleted, "ImageDeleted", ""},
    {ImageAccessDenied, "ImageAccessDenied", ""},
    {InvalidImage, "InvalidImage", ""},
    {KmsKeyAccessDenied, "KMSKeyAccessDenied", ""},
    {KmsKeyNotFound, "KMSKeyNotFound", ""},
    {InvalidStateKmsKey, "InvalidStateKMSKey", ""},
    {DisabledKmsKey, "DisabledKMSKey", ""},
    {EfsioError, "EFSIOError", ""},
    {EfsMountConnectivityError, "EFSMountConnectivityError", ""},
    {EfsMountFailure, "EFSMountFailure", ""},
    {EfsMountTimeout, "EFSMountTimeout", ""},
    {InvalidRuntime, "InvalidRuntime", ""},
    {InvalidZipFileException, "InvalidZipFileException", ""},
    {FunctionError, "FunctionError", ""},
    {ServiceQuotaExceededException, "ServiceQuotaExceededException", ""},
    {VcpuLimitExceeded, "VcpuLimitExceeded", ""},
    {CapacityProviderScalingLimitExceeded, "CapacityProviderScalingLimitExceeded", ""},
    {InsufficientCapacity, "InsufficientCapacity", ""},
    {Ec2RequestLimitExceeded, "EC2RequestLimitExceeded", ""},
    {FunctionErrorInitTimeout, "FunctionError.InitTimeout", ""},
    {FunctionErrorRuntimeInitError, "FunctionError.RuntimeInitError", ""},
    {FunctionErrorExtensionInitError, "FunctionError.ExtensionInitError", ""},
    {FunctionErrorInvalidEntryPoint, "FunctionError.InvalidEntryPoint", ""},
    {FunctionErrorInvalidWorkingDirectory, "FunctionError.InvalidWorkingDirectory", ""},
    {FunctionErrorPermissionDenied, "FunctionError.PermissionDenied", ""},
    {FunctionErrorTooManyExtensions, "FunctionError.TooManyExtensions", ""},
    {FunctionErrorInitResourceExhausted, "FunctionError.InitResourceExhausted", ""},
    {DisallowedByVpcEncryptionControl, "DisallowedByVpcEncryptionControl", ""},
    {DrainingDurableExecutions, "DrainingDurableExecutions", ""},
    {IncompatibleAcceleratorInstanceTypes, "IncompatibleAcceleratorInstanceTypes", ""},
    {DependencyError, "DependencyError", ""},
  )

  # Details about a step operation.
  class StepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current attempt number for this step.
    member attempt : ::Int32, "Attempt", default: 0

    # The date and time when the next attempt is scheduled, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD). Only populated when the step is in a
    # pending state.
    member next_attempt_timestamp : ::Time, "NextAttemptTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The JSON response payload from the step operation.
    member result : ::String, "Result"

    # Details about the step failure.
    member error : AWS::Lambda::ErrorObject, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attempt="
      @attempt.inspect(io)
      io << ", next_attempt_timestamp="
      @next_attempt_timestamp.inspect(io)
      io << ", result="
      io << "[REDACTED]"
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a step that failed.
  class StepFailedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the step failure.
    member error : AWS::Lambda::EventError, "Error", required: true

    # **Required.**
    # Information about retry attempts for this step operation.
    member retry_details : AWS::Lambda::RetryDetails, "RetryDetails", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ", retry_details="
      @retry_details.inspect(io)
      io << ">"
    end
  end

  # Configuration options for a step operation.
  class StepOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The delay in seconds before the next retry attempt.
    member next_attempt_delay_seconds : ::Int32, "NextAttemptDelaySeconds"

    define_shape_methods
  end

  # Details about a step that has started.
  class StepStartedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Details about a step that succeeded.
  class StepSucceededDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The response payload from the successful operation.
    member result : AWS::Lambda::EventResult, "Result", required: true

    # **Required.**
    # Information about retry attempts for this step operation.
    member retry_details : AWS::Lambda::RetryDetails, "RetryDetails", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result="
      io << "[REDACTED]"
      io << ", retry_details="
      @retry_details.inspect(io)
      io << ">"
    end
  end

  class StopDurableExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the durable execution.
    member durable_execution_arn : ::String, "DurableExecutionArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DurableExecutionArn"}

    # Optional error details explaining why the execution is being stopped.
    # The combined size of all error fields is limited to 1 MB.
    member error : AWS::Lambda::ErrorObject, "Error", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " durable_execution_arn="
      @durable_execution_arn.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StopDurableExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp when the execution was stopped (ISO 8601 format).
    member stop_timestamp : ::Time, "StopTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The filters and progress of a job that `StopDurableExecutionsByFunction`
  # started. For more information, see [Stop job
  # progress](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-jobs-stop.html#durable-execution-jobs-stop-progress).
  class StopDurableExecutionsByFunctionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The function version whose executions the job stops. This field isn't
    # present for a job that covers all versions.
    member qualifier : ::String, "Qualifier"

    # The statuses of the executions that the job stops.
    member execution_statuses : ::Array((AWS::Lambda::StopDurableExecutionsByFunctionStatusFilter | ::String)), "ExecutionStatuses", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::StopDurableExecutionsByFunctionStatusFilter)

    # The job stops only executions that started before this time. If you
    # didn't specify `StartedBefore` in the request, this is the time when
    # Lambda received the request.
    member started_before : ::Time, "StartedBefore", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether the job is a dry run, which counts the matching
    # executions without stopping them.
    member dry_run : ::Bool, "DryRun", default: false

    # The approximate number of executions that matched the filters when the
    # job counted them, before it started stopping executions. While the job
    # is counting, this value increases. Because executions can start,
    # finish, or change status while the job runs, the number of executions
    # that the job stops can differ from this count.
    member approximate_executions_to_stop_count : ::Int64, "ApproximateExecutionsToStopCount", default: 0_i64

    # The number of executions that the job has stopped. This count also
    # includes executions that had already finished when the job reached
    # them, so it can be higher than the number of executions that the job
    # changed to `STOPPED`. For a dry run, this value is 0.
    member stopped_execution_count : ::Int64, "StoppedExecutionCount", default: 0_i64

    # The reason that you specified when you started the job.
    member stop_reason : ::String, "StopReason"

    define_shape_methods
  end

  class StopDurableExecutionsByFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda durable function. You can specify the
    # function in one of the following formats:
    #
    # - Function name, such as `my-function` or `my-function:1` with a
    #   version.
    # - Function ARN, such as
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - Partial ARN, such as `123456789012:function:my-function`.
    #
    # You can append a version number or `$LATEST` to any of the formats.
    # For a function that uses Lambda Managed Instances, you can also append
    # `$LATEST.PUBLISHED`. You can't specify an alias. The length constraint
    # applies only to the full ARN. If you specify only the function name,
    # it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # The statuses of the executions to stop. Specify `RUNNING`, `PAUSED`,
    # or both. Each status can appear only once. The job doesn't stop
    # executions in other statuses, including `PAUSING`.
    member execution_statuses : ::Array((AWS::Lambda::StopDurableExecutionsByFunctionStatusFilter | ::String)), "ExecutionStatuses", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::StopDurableExecutionsByFunctionStatusFilter), required: true

    # The function version whose executions to stop. Specify a version
    # number or `$LATEST`. For a function that uses Lambda Managed
    # Instances, you can also specify `$LATEST.PUBLISHED`. You can't specify
    # an alias. If you also specify a version in `FunctionName`, the two
    # values must match. If you don't specify a version, the job stops the
    # executions of all versions.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    # Stop only executions that started before this time. The default is the
    # time when Lambda receives the request, so the job doesn't stop
    # executions that start after you call this operation. Specify the time
    # in Unix timestamp format. To allow for clock differences, the value
    # can be up to 15 minutes later than the current time.
    member started_before : ::Time, "StartedBefore", converter: AWS::JSON::EpochSecondsConverter

    # A description of why you're stopping the executions.
    # `GetDurableExecutionJob` returns this value. Lambda doesn't add it to
    # the stopped executions. Don't include sensitive information.
    member stop_reason : ::String, "StopReason"

    # Specifies whether to count the executions that match the filters
    # without stopping them. `GetDurableExecutionJob` returns the count in
    # `ApproximateExecutionsToStopCount`. A dry-run job counts toward the
    # same job limits as a job that stops executions. The default value is
    # `false`. For more information, see [Preview a stop job with a dry
    # run](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-jobs-stop.html#durable-execution-jobs-stop-dry-run).
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class StopDurableExecutionsByFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the job. Use this ID to get or cancel the job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The status of the job. A new job has the status `IN_PROGRESS`.
    member job_status : (AWS::Lambda::DurableExecutionJobStatus | ::String), "JobStatus", converter: AWS::Lambda::Converters::DurableExecutionJobStatus, required: true

    # **Required.**
    # The type of job.
    member job_type : (AWS::Lambda::DurableExecutionJobType | ::String), "JobType", converter: AWS::Lambda::Converters::DurableExecutionJobType, required: true

    # **Required.**
    # The date and time when the job started, in Unix timestamp format.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An execution status that `StopDurableExecutionsByFunction` can stop.
  ::AWS::Core.define_aws_enum(::AWS::Lambda::StopDurableExecutionsByFunctionStatusFilter, StopDurableExecutionsByFunctionStatusFilter,
    {Running, "RUNNING", ""},
    {Paused, "PAUSED", ""},
  )

  struct SubnetIPAddressLimitReachedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Lambda couldn't set up VPC access for the Lambda function because one or
  # more configured subnets has no available IP addresses.
  class SubnetIPAddressLimitReachedException < ServiceError
    json_error SubnetIPAddressLimitReachedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::SystemLogLevel, SystemLogLevel,
    {Debug, "DEBUG", ""},
    {Info, "INFO", ""},
    {Warn, "WARN", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource's Amazon Resource Name (ARN). Note: Lambda does not
    # support adding tags to versions or aliases, for example function
    # versions or function aliases.
    member resource : ::String, "Resource", ignore_serialize: true, required: true, http: {location: :label, wire: "Resource"}

    # **Required.**
    # A list of tags to apply to the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  # An object that contains details about an error related to retrieving
  # tags.
  class TagsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member error_code : ::String, "ErrorCode", required: true

    # **Required.**
    # The error message.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  # A scaling policy for the capacity provider that automatically adjusts
  # capacity to maintain a target value for a specific metric.
  class TargetTrackingScalingPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The predefined metric type to track for scaling decisions. Use
    # `LambdaCapacityProviderAverageCPUUtilization` to scale on the average
    # CPU utilization of compute instances, or
    # `LambdaCapacityProviderAverageGPUUtilization` to scale on the average
    # GPU utilization of GPU instances.
    member predefined_metric_type : (AWS::Lambda::CapacityProviderPredefinedMetricType | ::String), "PredefinedMetricType", converter: AWS::Lambda::Converters::CapacityProviderPredefinedMetricType, required: true

    # **Required.**
    # The target value for the metric that the scaling policy attempts to
    # maintain through scaling actions.
    member target_value : ::Float64, "TargetValue", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Specifies the tenant isolation mode configuration for a Lambda function.
  # This allows you to configure specific tenant isolation strategies for
  # your function invocations. Tenant isolation configuration cannot be
  # modified after function creation.
  class TenancyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Tenant isolation mode allows for invocation to be sent to a
    # corresponding execution environment dedicated to a specific tenant ID.
    member tenant_isolation_mode : (AWS::Lambda::TenantIsolationMode | ::String), "TenantIsolationMode", converter: AWS::Lambda::Converters::TenantIsolationMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::TenantIsolationMode, TenantIsolationMode,
    {PerTenant, "PER_TENANT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lambda::ThrottleReason, ThrottleReason,
    {ConcurrentInvocationLimitExceeded, "ConcurrentInvocationLimitExceeded", ""},
    {FunctionInvocationRateLimitExceeded, "FunctionInvocationRateLimitExceeded", ""},
    {ReservedFunctionConcurrentInvocationLimitExceeded, "ReservedFunctionConcurrentInvocationLimitExceeded", ""},
    {ReservedFunctionInvocationRateLimitExceeded, "ReservedFunctionInvocationRateLimitExceeded", ""},
    {CallerRateLimitExceeded, "CallerRateLimitExceeded", ""},
    {ConcurrentSnapshotCreateLimitExceeded, "ConcurrentSnapshotCreateLimitExceeded", ""},
    {ConcurrentJobLimitExceeded, "ConcurrentJobLimitExceeded", ""},
  )

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of seconds the caller should wait before retrying.
    member retry_after_seconds : ::String, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    member type_ : ::String, "Type"

    member message : ::String, "message"

    member reason : (AWS::Lambda::ThrottleReason | ::String), "Reason", converter: AWS::Lambda::Converters::ThrottleReason

    define_shape_methods
  end

  # The request throughput limit was exceeded. For more information, see
  # [Lambda
  # quotas](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-limits.html#api-requests).
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message", http: true
  end

  # Contains trace headers for the Lambda durable execution.
  class TraceHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The X-Ray trace header associated with the durable execution.
    member x_amzn_trace_id : ::String, "XAmznTraceId"

    define_shape_methods
  end

  # The function's
  # [X-Ray](https://docs.aws.amazon.com/lambda/latest/dg/services-xray.html)
  # tracing configuration. To sample and record incoming requests, set
  # `Mode` to `Active`.
  class TracingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tracing mode.
    member mode : (AWS::Lambda::TracingMode | ::String), "Mode", converter: AWS::Lambda::Converters::TracingMode

    define_shape_methods
  end

  # The function's X-Ray tracing configuration.
  class TracingConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tracing mode.
    member mode : (AWS::Lambda::TracingMode | ::String), "Mode", converter: AWS::Lambda::Converters::TracingMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::TracingMode, TracingMode,
    {Active, "Active", ""},
    {PassThrough, "PassThrough", ""},
  )

  struct UnsupportedMediaTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "message"

    define_shape_methods
  end

  # The content type of the `Invoke` request body is not JSON.
  class UnsupportedMediaTypeException < ServiceError
    json_error UnsupportedMediaTypeExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource's Amazon Resource Name (ARN). Note: Lambda does not
    # support removing tags from versions or aliases, for example function
    # versions or function aliases.
    member resource : ::String, "Resource", ignore_serialize: true, required: true, http: {location: :label, wire: "Resource"}

    # **Required.**
    # A list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** - `MyFunction`.
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Partial ARN** - `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # **Required.**
    # The name of the alias.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The function version that the alias invokes.
    member function_version : ::String, "FunctionVersion"

    # A description of the alias.
    member description : ::String, "Description"

    # The [routing
    # configuration](https://docs.aws.amazon.com/lambda/latest/dg/configuration-aliases.html#configuring-alias-routing)
    # of the alias.
    member routing_config : AWS::Lambda::AliasRoutingConfiguration, "RoutingConfig"

    # Only update the alias if the revision ID matches the ID that's
    # specified. Use this option to avoid modifying an alias that has
    # changed since you last read it.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  class UpdateCapacityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the capacity provider to update.
    member capacity_provider_name : ::String, "CapacityProviderName", ignore_serialize: true, required: true, http: {location: :label, wire: "CapacityProviderName"}

    # The updated scaling configuration for the capacity provider.
    member capacity_provider_scaling_config : AWS::Lambda::CapacityProviderScalingConfig, "CapacityProviderScalingConfig"

    member propagate_tags : AWS::Lambda::PropagateTags, "PropagateTags"

    # The updated telemetry configuration for the capacity provider.
    member telemetry_config : AWS::Lambda::CapacityProviderTelemetryConfig, "TelemetryConfig"

    define_shape_methods
  end

  class UpdateCapacityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the updated capacity provider.
    member capacity_provider : AWS::Lambda::CapacityProvider, "CapacityProvider", required: true

    define_shape_methods
  end

  class UpdateCodeSigningConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The The Amazon Resource Name (ARN) of the code signing configuration.
    member code_signing_config_arn : ::String, "CodeSigningConfigArn", ignore_serialize: true, required: true, http: {location: :label, wire: "CodeSigningConfigArn"}

    # Descriptive name for this code signing configuration.
    member description : ::String, "Description"

    # Signing profiles for this code signing configuration.
    member allowed_publishers : AWS::Lambda::AllowedPublishers, "AllowedPublishers"

    # The code signing policy.
    member code_signing_policies : AWS::Lambda::CodeSigningPolicies, "CodeSigningPolicies"

    define_shape_methods
  end

  class UpdateCodeSigningConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The code signing configuration
    member code_signing_config : AWS::Lambda::CodeSigningConfig, "CodeSigningConfig", required: true

    define_shape_methods
  end

  class UpdateEventSourceMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the event source mapping.
    member uuid : ::String, "UUID", ignore_serialize: true, required: true, http: {location: :label, wire: "UUID"}

    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `MyFunction`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    # - **Version or Alias ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:MyFunction:PROD`.
    # - **Partial ARN** – `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it's limited to 64 characters in length.
    member function_name : ::String, "FunctionName"

    # When true, the event source mapping is active. When false, Lambda
    # pauses polling and invocation.
    #
    # Default: True
    member enabled : ::Bool, "Enabled"

    # The maximum number of records in each batch that Lambda pulls from
    # your stream or queue and sends to your function. Lambda passes all of
    # the records in the batch to the function in a single call, up to the
    # payload limit for synchronous invocation (6 MB).
    #
    # - **Amazon Kinesis** – Default 100. Max 10,000.
    # - **Amazon DynamoDB Streams** – Default 100. Max 10,000.
    # - **Amazon Simple Queue Service** – Default 10. For standard queues
    #   the max is 10,000. For FIFO queues, the max is 10,000 if the event
    #   source mapping uses provisioned mode. Otherwise, the max is 10.
    # - **Amazon Managed Streaming for Apache Kafka** – Default 100. Max
    #   10,000.
    # - **Self-managed Apache Kafka** – Default 100. Max 10,000.
    # - **Amazon MQ (ActiveMQ and RabbitMQ)** – Default 100. Max 10,000.
    # - **DocumentDB** – Default 100. Max 10,000.
    member batch_size : ::Int32, "BatchSize"

    # An object that defines the filter criteria that determine whether
    # Lambda should process an event. For more information, see [Lambda
    # event
    # filtering](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventfiltering.html).
    member filter_criteria : AWS::Lambda::FilterCriteria, "FilterCriteria"

    # The ARN of the Key Management Service (KMS) customer managed key that
    # Lambda uses to encrypt your function's [filter
    # criteria](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventfiltering.html#filtering-basics).
    # By default, Lambda does not encrypt your filter criteria object.
    # Specify this property to encrypt data using your own customer managed
    # key.
    member kms_key_arn : ::String, "KMSKeyArn"

    # The metrics configuration for your event source. For more information,
    # see [Event source mapping
    # metrics](https://docs.aws.amazon.com/lambda/latest/dg/monitoring-metrics-types.html#event-source-mapping-metrics).
    member metrics_config : AWS::Lambda::EventSourceMappingMetricsConfig, "MetricsConfig"

    member logging_config : AWS::Lambda::EventSourceMappingLoggingConfig, "LoggingConfig"

    # (Amazon SQS only) The scaling configuration for the event source. For
    # more information, see [Configuring maximum concurrency for Amazon SQS
    # event
    # sources](https://docs.aws.amazon.com/lambda/latest/dg/with-sqs.html#events-sqs-max-concurrency).
    member scaling_config : AWS::Lambda::ScalingConfig, "ScalingConfig"

    # The maximum amount of time, in seconds, that Lambda spends gathering
    # records before invoking the function. You can configure
    # `MaximumBatchingWindowInSeconds` to any value from 0 seconds to 300
    # seconds in increments of seconds.
    #
    # For Kinesis, DynamoDB, and Amazon SQS event sources, the default
    # batching window is 0 seconds. For Amazon MSK, Self-managed Apache
    # Kafka, Amazon MQ, and DocumentDB event sources, the default batching
    # window is 500 ms. Note that because you can only change
    # `MaximumBatchingWindowInSeconds` in increments of seconds, you cannot
    # revert back to the 500 ms default batching window after you have
    # changed it. To restore the default batching window, you must create a
    # new event source mapping.
    #
    # Related setting: For Kinesis, DynamoDB, and Amazon SQS event sources,
    # when you set `BatchSize` to a value greater than 10, you must set
    # `MaximumBatchingWindowInSeconds` to at least 1.
    #
    # For Amazon SQS FIFO queues, you can set a batching window greater than
    # 0 seconds only if the event source mapping uses provisioned mode.
    #
    # Not supported for Kafka event source mappings when `ConsumptionMode`
    # is `Queue`.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    # (Kinesis and DynamoDB Streams only) The number of batches to process
    # from each shard concurrently.
    member parallelization_factor : ::Int32, "ParallelizationFactor"

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka)
    # A configuration object that specifies the destination of an event
    # after Lambda processes it.
    member destination_config : AWS::Lambda::DestinationConfig, "DestinationConfig"

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka)
    # Discard records older than the specified age. The default value is
    # infinite (-1).
    member maximum_record_age_in_seconds : ::Int32, "MaximumRecordAgeInSeconds"

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka)
    # If the function returns an error, split the batch in two and retry.
    member bisect_batch_on_function_error : ::Bool, "BisectBatchOnFunctionError"

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka)
    # Discard records after the specified number of retries. The default
    # value is infinite (-1). When set to infinite (-1), failed records are
    # retried until the record expires.
    #
    # For Kafka event source mappings with `ConsumptionMode` set to `Queue`,
    # the value -1 (infinite retries) is not supported and the default is 0
    # (no retries). Lambda releases failed records back to the broker, which
    # redelivers them up to the share group's
    # `group.share.delivery.count.limit`.
    member maximum_retry_attempts : ::Int32, "MaximumRetryAttempts"

    # (Kinesis and DynamoDB Streams only) The duration in seconds of a
    # processing window for DynamoDB and Kinesis Streams event sources. A
    # value of 0 seconds indicates no tumbling window.
    member tumbling_window_in_seconds : ::Int32, "TumblingWindowInSeconds"

    # An array of authentication protocols or VPC components required to
    # secure your event source.
    member source_access_configurations : ::Array(AWS::Lambda::SourceAccessConfiguration), "SourceAccessConfigurations"

    # (Kinesis, DynamoDB Streams, Amazon MSK, self-managed Apache Kafka, and
    # Amazon SQS) A list of current response type enums applied to the event
    # source mapping.
    member function_response_types : ::Array((AWS::Lambda::FunctionResponseType | ::String)), "FunctionResponseTypes", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::FunctionResponseType)

    member amazon_managed_kafka_event_source_config : AWS::Lambda::AmazonManagedKafkaEventSourceConfig, "AmazonManagedKafkaEventSourceConfig"

    member self_managed_kafka_event_source_config : AWS::Lambda::SelfManagedKafkaEventSourceConfig, "SelfManagedKafkaEventSourceConfig"

    # Specific configuration settings for a DocumentDB event source.
    member document_db_event_source_config : AWS::Lambda::DocumentDBEventSourceConfig, "DocumentDBEventSourceConfig"

    # (Amazon SQS, Amazon MSK, and self-managed Apache Kafka only) The
    # provisioned mode configuration for the event source. For more
    # information, see [provisioned
    # mode](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventsourcemapping.html#invocation-eventsourcemapping-provisioned-mode).
    member provisioned_poller_config : AWS::Lambda::ProvisionedPollerConfig, "ProvisionedPollerConfig"

    define_shape_methods
  end

  class UpdateFunctionCodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # The base64-encoded contents of the deployment package. Amazon Web
    # Services SDK and CLI clients handle the encoding for you. Use only
    # with a function defined with a .zip file archive deployment package.
    member zip_file : ::Bytes, "ZipFile", converter: AWS::JSON::Base64Converter

    # An Amazon S3 bucket in the same Amazon Web Services Region as your
    # function. The bucket can be in a different Amazon Web Services
    # account. Use only with a function defined with a .zip file archive
    # deployment package.
    member s3_bucket : ::String, "S3Bucket"

    # The Amazon S3 key of the deployment package. Use only with a function
    # defined with a .zip file archive deployment package.
    member s3_key : ::String, "S3Key"

    # For versioned objects, the version of the deployment package object to
    # use.
    member s3_object_version : ::String, "S3ObjectVersion"

    # Specifies how the deployment package is stored. Valid values:
    #
    # - `COPY` (default) – Uploads a copy of your deployment package to
    #   Lambda.
    # - `REFERENCE` – Lambda references the deployment package from the
    #   specified Amazon S3 bucket.
    member s3_object_storage_mode : (AWS::Lambda::S3ObjectStorageMode | ::String), "S3ObjectStorageMode", converter: AWS::Lambda::Converters::S3ObjectStorageMode

    # URI of a container image in the Amazon ECR registry. Do not use for a
    # function defined with a .zip file archive.
    member image_uri : ::String, "ImageUri"

    # The instruction set architecture that the function supports. Enter a
    # string array with one of the valid values (arm64 or x86_64). The
    # default value is `x86_64`.
    member architectures : ::Array((AWS::Lambda::Architecture | ::String)), "Architectures", converter: ::JSON::ArrayConverter(AWS::Lambda::Converters::Architecture)

    # Set to true to publish a new version of the function after updating
    # the code. This has the same effect as calling PublishVersion
    # separately.
    member publish : ::Bool, "Publish"

    # Specifies where to publish the function version or configuration.
    member publish_to : (AWS::Lambda::FunctionVersionLatestPublished | ::String), "PublishTo", converter: AWS::Lambda::Converters::FunctionVersionLatestPublished

    # Set to true to validate the request parameters and access permissions
    # without modifying the function code.
    member dry_run : ::Bool, "DryRun"

    # Update the function only if the revision ID matches the ID that's
    # specified. Use this option to avoid modifying a function that has
    # changed since you last read it.
    member revision_id : ::String, "RevisionId"

    # The ARN of the Key Management Service (KMS) customer managed key
    # that's used to encrypt your function's .zip deployment package. If you
    # don't provide a customer managed key, Lambda uses an Amazon Web
    # Services managed key.
    member source_kms_key_arn : ::String, "SourceKMSKeyArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " function_name="
      @function_name.inspect(io)
      io << ", zip_file="
      io << "[REDACTED]"
      io << ", s3_bucket="
      @s3_bucket.inspect(io)
      io << ", s3_key="
      @s3_key.inspect(io)
      io << ", s3_object_version="
      @s3_object_version.inspect(io)
      io << ", s3_object_storage_mode="
      @s3_object_storage_mode.inspect(io)
      io << ", image_uri="
      @image_uri.inspect(io)
      io << ", architectures="
      @architectures.inspect(io)
      io << ", publish="
      @publish.inspect(io)
      io << ", publish_to="
      @publish_to.inspect(io)
      io << ", dry_run="
      @dry_run.inspect(io)
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ", source_kms_key_arn="
      @source_kms_key_arn.inspect(io)
      io << ">"
    end
  end

  class UpdateFunctionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # The Amazon Resource Name (ARN) of the function's execution role.
    member role : ::String, "Role"

    # The name of the method within your code that Lambda calls to run your
    # function. Handler is required if the deployment package is a .zip file
    # archive. The format includes the file name. It can also include
    # namespaces and other qualifiers, depending on the runtime. For more
    # information, see [Lambda programming
    # model](https://docs.aws.amazon.com/lambda/latest/dg/foundation-progmodel.html).
    member handler : ::String, "Handler"

    # A description of the function.
    member description : ::String, "Description"

    # The amount of time (in seconds) that Lambda allows a function to run
    # before stopping it. The default is 3 seconds, and the maximum allowed
    # value is 1,800 seconds. For functions using Lambda Managed Instances,
    # asynchronous invocations and event source mapping invocations (except
    # Amazon MQ and Amazon DocumentDB) support a maximum allowed value of
    # 5,400 seconds (90 minutes). For more information, see [Lambda
    # execution
    # environment](https://docs.aws.amazon.com/lambda/latest/dg/runtimes-context.html).
    member timeout : ::Int32, "Timeout"

    # The amount of [memory available to the
    # function](https://docs.aws.amazon.com/lambda/latest/dg/configuration-function-common.html#configuration-memory-console)
    # at runtime. Increasing the function memory also increases its CPU
    # allocation. The default value is 128 MB. The value can be any multiple
    # of 1 MB.
    member memory_size : ::Int32, "MemorySize"

    # For network connectivity to Amazon Web Services resources in a VPC,
    # specify a list of security groups and subnets in the VPC. When you
    # connect a function to a VPC, it can access resources and the internet
    # only through that VPC. For more information, see [Configuring a Lambda
    # function to access resources in a
    # VPC](https://docs.aws.amazon.com/lambda/latest/dg/configuration-vpc.html).
    member vpc_config : AWS::Lambda::VpcConfig, "VpcConfig"

    # Environment variables that are accessible from function code during
    # execution.
    member environment : AWS::Lambda::Environment, "Environment"

    # The identifier of the function's
    # [runtime](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html).
    # Runtime is required if the deployment package is a .zip file archive.
    # Specifying a runtime results in an error if you're deploying a
    # function using a container image.
    #
    # The following list includes deprecated runtimes. Lambda blocks
    # creating new functions and updating existing functions shortly after
    # each runtime is deprecated. For more information, see [Runtime use
    # after
    # deprecation](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtime-deprecation-levels).
    #
    # For a list of all currently supported runtimes, see [Supported
    # runtimes](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtimes-supported).
    member runtime : (AWS::Lambda::Runtime | ::String), "Runtime", converter: AWS::Lambda::Converters::Runtime

    # A dead-letter queue configuration that specifies the queue or topic
    # where Lambda sends asynchronous events when they fail processing. For
    # more information, see [Dead-letter
    # queues](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async.html#invocation-dlq).
    member dead_letter_config : AWS::Lambda::DeadLetterConfig, "DeadLetterConfig"

    # The ARN of the Key Management Service (KMS) customer managed key
    # that's used to encrypt the following resources:
    #
    # - The function's [environment
    #   variables](https://docs.aws.amazon.com/lambda/latest/dg/configuration-envvars.html#configuration-envvars-encryption).
    # - The function's [Lambda
    #   SnapStart](https://docs.aws.amazon.com/lambda/latest/dg/snapstart-security.html)
    #   snapshots.
    # - When used with `SourceKMSKeyArn`, the unzipped version of the .zip
    #   deployment package that's used for function invocations. For more
    #   information, see [Specifying a customer managed key for
    #   Lambda](https://docs.aws.amazon.com/lambda/latest/dg/encrypt-zip-package.html#enable-zip-custom-encryption).
    # - The optimized version of the container image that's used for
    #   function invocations. Note that this is not the same key that's used
    #   to protect your container image in the Amazon Elastic Container
    #   Registry (Amazon ECR). For more information, see [Function
    #   lifecycle](https://docs.aws.amazon.com/lambda/latest/dg/images-create.html#images-lifecycle).
    #
    # If you don't provide a customer managed key, Lambda uses an [Amazon
    # Web Services owned
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-cmk)
    # or an [Amazon Web Services managed
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-cmk).
    member kms_key_arn : ::String, "KMSKeyArn"

    # Set `Mode` to `Active` to sample and trace a subset of incoming
    # requests with
    # [X-Ray](https://docs.aws.amazon.com/lambda/latest/dg/services-xray.html).
    member tracing_config : AWS::Lambda::TracingConfig, "TracingConfig"

    # Update the function only if the revision ID matches the ID that's
    # specified. Use this option to avoid modifying a function that has
    # changed since you last read it.
    member revision_id : ::String, "RevisionId"

    # A list of [function
    # layers](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html)
    # to add to the function's execution environment. Specify each layer by
    # its ARN, including the version.
    member layers : ::Array(::String), "Layers"

    # Connection settings for an Amazon EFS file system or an Amazon S3
    # Files file system.
    member file_system_configs : ::Array(AWS::Lambda::FileSystemConfig), "FileSystemConfigs"

    # [Container image configuration
    # values](https://docs.aws.amazon.com/lambda/latest/dg/images-create.html#images-parms)
    # that override the values in the container image Docker file.
    member image_config : AWS::Lambda::ImageConfig, "ImageConfig"

    # The size of the function's `/tmp` directory in MB. The default value
    # is 512, but can be any whole number between 512 and 10,240 MB. For
    # functions that use `AcceleratorConfig`, the maximum is 32,768 MB. For
    # more information, see [Configuring ephemeral storage
    # (console)](https://docs.aws.amazon.com/lambda/latest/dg/configuration-function-common.html#configuration-ephemeral-storage).
    member ephemeral_storage : AWS::Lambda::EphemeralStorage, "EphemeralStorage"

    # The function's
    # [SnapStart](https://docs.aws.amazon.com/lambda/latest/dg/snapstart.html)
    # setting.
    member snap_start : AWS::Lambda::SnapStart, "SnapStart"

    # The function's Amazon CloudWatch Logs configuration settings.
    member logging_config : AWS::Lambda::LoggingConfig, "LoggingConfig"

    # Configuration for the capacity provider that manages compute resources
    # for Lambda functions.
    member capacity_provider_config : AWS::Lambda::CapacityProviderConfig, "CapacityProviderConfig"

    # Configuration settings for [durable
    # functions](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html),
    # including execution timeout, retention period for execution history,
    # and an optional ARN of the Key Management Service (KMS) customer
    # managed key that is used to encrypt your durable execution's payload
    # data, including input, output, and error payloads.
    member durable_config : AWS::Lambda::DurableConfig, "DurableConfig"

    # The customer-managed runtime configuration for your function.
    # Specifies the customer-managed runtime and the runtime alias that your
    # function uses.
    member runtime_config : AWS::Lambda::FunctionRuntimeConfig, "RuntimeConfig"

    # The accelerator resource settings for a Lambda execution environment,
    # including the amount of accelerator memory to allocate. To use an
    # accelerator, the function must also have a capacity provider
    # configuration (`CapacityProviderConfig`) for Lambda Managed Instances.
    member accelerator_config : AWS::Lambda::AcceleratorConfig, "AcceleratorConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " function_name="
      @function_name.inspect(io)
      io << ", role="
      @role.inspect(io)
      io << ", handler="
      @handler.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", timeout="
      @timeout.inspect(io)
      io << ", memory_size="
      @memory_size.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", environment="
      io << "[REDACTED]"
      io << ", runtime="
      @runtime.inspect(io)
      io << ", dead_letter_config="
      @dead_letter_config.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", tracing_config="
      @tracing_config.inspect(io)
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ", layers="
      @layers.inspect(io)
      io << ", file_system_configs="
      @file_system_configs.inspect(io)
      io << ", image_config="
      @image_config.inspect(io)
      io << ", ephemeral_storage="
      @ephemeral_storage.inspect(io)
      io << ", snap_start="
      @snap_start.inspect(io)
      io << ", logging_config="
      @logging_config.inspect(io)
      io << ", capacity_provider_config="
      @capacity_provider_config.inspect(io)
      io << ", durable_config="
      @durable_config.inspect(io)
      io << ", runtime_config="
      @runtime_config.inspect(io)
      io << ", accelerator_config="
      @accelerator_config.inspect(io)
      io << ">"
    end
  end

  class UpdateFunctionEventInvokeConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function, version, or alias.
    #
    # **Name formats**
    #
    # - **Function name** - `my-function` (name-only), `my-function:v1`
    #   (with alias).
    # - **Function ARN** -
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** - `123456789012:function:my-function`.
    #
    # You can append a version number or alias to any of the formats. The
    # length constraint applies only to the full ARN. If you specify only
    # the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # A version number or alias name.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    # The maximum number of times to retry when the function returns an
    # error.
    member maximum_retry_attempts : ::Int32, "MaximumRetryAttempts"

    # The maximum age of a request that Lambda sends to a function for
    # processing.
    member maximum_event_age_in_seconds : ::Int32, "MaximumEventAgeInSeconds"

    # A destination for events after they have been sent to a function for
    # processing.
    #
    # **Destinations**
    #
    # - **Function** - The Amazon Resource Name (ARN) of a Lambda function.
    # - **Queue** - The ARN of a standard SQS queue.
    # - **Bucket** - The ARN of an Amazon S3 bucket.
    # - **Topic** - The ARN of a standard SNS topic.
    # - **Event Bus** - The ARN of an Amazon EventBridge event bus.
    #
    # **Note:**
    #
    # S3 buckets are supported only for on-failure destinations. To retain
    # records of successful invocations, use another destination type.
    member destination_config : AWS::Lambda::DestinationConfig, "DestinationConfig"

    define_shape_methods
  end

  class UpdateFunctionUrlConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    # - **Function ARN** –
    #   `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "FunctionName", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionName"}

    # The alias name.
    member qualifier : ::String, "Qualifier", ignore_serialize: true, http: {location: :query, wire: "Qualifier"}

    # The type of authentication that your function URL uses. Set to
    # `AWS_IAM` if you want to restrict access to authenticated users only.
    # Set to `NONE` if you want to bypass IAM authentication to create a
    # public endpoint. For more information, see [Control access to Lambda
    # function
    # URLs](https://docs.aws.amazon.com/lambda/latest/dg/urls-auth.html).
    member auth_type : (AWS::Lambda::FunctionUrlAuthType | ::String), "AuthType", converter: AWS::Lambda::Converters::FunctionUrlAuthType

    # The [cross-origin resource sharing
    # (CORS)](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS)
    # settings for your function URL.
    member cors : AWS::Lambda::Cors, "Cors"

    # Use one of the following options:
    #
    # - `BUFFERED` – This is the default option. Lambda invokes your
    #   function using the `Invoke` API operation. Invocation results are
    #   available when the payload is complete. The maximum payload size is
    #   6 MB.
    # - `RESPONSE_STREAM` – Your function streams payload results as they
    #   become available. Lambda invokes your function using the
    #   `InvokeWithResponseStream` API operation. The maximum response
    #   payload size is 200 MB.
    member invoke_mode : (AWS::Lambda::InvokeMode | ::String), "InvokeMode", converter: AWS::Lambda::Converters::InvokeMode

    define_shape_methods
  end

  class UpdateFunctionUrlConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP URL endpoint for your function.
    member function_url : ::String, "FunctionUrl", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of your function.
    member function_arn : ::String, "FunctionArn", required: true

    # **Required.**
    # The type of authentication that your function URL uses. Set to
    # `AWS_IAM` if you want to restrict access to authenticated users only.
    # Set to `NONE` if you want to bypass IAM authentication to create a
    # public endpoint. For more information, see [Control access to Lambda
    # function
    # URLs](https://docs.aws.amazon.com/lambda/latest/dg/urls-auth.html).
    member auth_type : (AWS::Lambda::FunctionUrlAuthType | ::String), "AuthType", converter: AWS::Lambda::Converters::FunctionUrlAuthType, required: true

    # **Required.**
    # When the function URL was created, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member creation_time : ::String, "CreationTime", required: true

    # **Required.**
    # When the function URL configuration was last updated, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member last_modified_time : ::String, "LastModifiedTime", required: true

    # The [cross-origin resource sharing
    # (CORS)](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS)
    # settings for your function URL.
    member cors : AWS::Lambda::Cors, "Cors"

    # Use one of the following options:
    #
    # - `BUFFERED` – This is the default option. Lambda invokes your
    #   function using the `Invoke` API operation. Invocation results are
    #   available when the payload is complete. The maximum payload size is
    #   6 MB.
    # - `RESPONSE_STREAM` – Your function streams payload results as they
    #   become available. Lambda invokes your function using the
    #   `InvokeWithResponseStream` API operation. The maximum response
    #   payload size is 200 MB.
    member invoke_mode : (AWS::Lambda::InvokeMode | ::String), "InvokeMode", converter: AWS::Lambda::Converters::InvokeMode

    define_shape_methods
  end

  class UpdateLayerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the layer. If you specify
    # only the layer name, it is limited to 140 characters in length.
    member layer_name : ::String, "LayerName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayerName"}

    # A description of the layer. If you don't specify a description, Lambda
    # keeps the current one. To remove the description, specify an empty
    # string.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateLayerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the layer.
    member layer_name : ::String, "LayerName"

    # The ARN of the layer.
    member layer_arn : ::String, "LayerArn"

    # The description of the layer.
    member description : ::String, "Description"

    # The current state of the layer. Possible values are `Pending`,
    # `Active`, `Failed`, and `Deleting`.
    member state : (AWS::Lambda::LayerState | ::String), "State", converter: AWS::Lambda::Converters::LayerState

    # The date and time that the layer was last modified.
    member last_modified : ::String, "LastModified"

    # The reason for the layer's current state. You get this value only when
    # `State` is `Failed`.
    member state_reason : ::String, "StateReason"

    # The reason code for the layer's current state. You get this value only
    # when `State` is `Failed`.
    member state_reason_code : (AWS::Lambda::LayerStateReasonCode | ::String), "StateReasonCode", converter: AWS::Lambda::Converters::LayerStateReasonCode

    # The status of the last update to the layer.
    member last_update_status : (AWS::Lambda::LastUpdateStatus | ::String), "LastUpdateStatus", converter: AWS::Lambda::Converters::LastUpdateStatus

    # The reason for the last update to the layer. You get this value only
    # when `LastUpdateStatus` is `Failed`.
    member last_update_status_reason : ::String, "LastUpdateStatusReason"

    # The reason code for the last update to the layer. You get this value
    # only when `LastUpdateStatus` is `Failed`.
    member last_update_status_reason_code : (AWS::Lambda::LayerLastUpdateStatusReasonCode | ::String), "LastUpdateStatusReasonCode", converter: AWS::Lambda::Converters::LayerLastUpdateStatusReasonCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lambda::UpdateRuntimeOn, UpdateRuntimeOn,
    {Auto, "Auto", ""},
    {Manual, "Manual", ""},
    {FunctionUpdate, "FunctionUpdate", ""},
  )

  # The VPC security groups and subnets that are attached to a Lambda
  # function. For more information, see [Configuring a Lambda function to
  # access resources in a
  # VPC](https://docs.aws.amazon.com/lambda/latest/dg/configuration-vpc.html).
  class VpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of VPC subnet IDs.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # A list of VPC security group IDs.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # Allows outbound IPv6 traffic on VPC functions that are connected to
    # dual-stack subnets.
    member ipv6_allowed_for_dual_stack : ::Bool, "Ipv6AllowedForDualStack"

    define_shape_methods
  end

  # The VPC security groups and subnets that are attached to a Lambda
  # function.
  class VpcConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of VPC subnet IDs.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # A list of VPC security group IDs.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # The ID of the VPC.
    member vpc_id : ::String, "VpcId"

    # Allows outbound IPv6 traffic on VPC functions that are connected to
    # dual-stack subnets.
    member ipv6_allowed_for_dual_stack : ::Bool, "Ipv6AllowedForDualStack"

    define_shape_methods
  end

  # Details about a wait operation that was cancelled.
  class WaitCancelledDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about why the wait operation was cancelled.
    member error : AWS::Lambda::EventError, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a wait operation.
  class WaitDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time when the wait operation is scheduled to complete, in
    # [ISO-8601 format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member scheduled_end_timestamp : ::Time, "ScheduledEndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Specifies how long the durable execution waits.
  class WaitOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The duration to wait, in seconds.
    member wait_seconds : ::Int32, "WaitSeconds"

    define_shape_methods
  end

  # Details about a wait operation that has started.
  class WaitStartedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The duration to wait, in seconds.
    member duration : ::Int32, "Duration", required: true

    # **Required.**
    # The date and time when the wait operation is scheduled to complete, in
    # [ISO-8601 format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member scheduled_end_timestamp : ::Time, "ScheduledEndTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Details about a wait operation that succeeded.
  class WaitSucceededDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The wait duration, in seconds.
    member duration : ::Int32, "Duration"

    define_shape_methods
  end
end
