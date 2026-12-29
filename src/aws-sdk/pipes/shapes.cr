require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Pipes
  ::AWS::Core.define_aws_enum(::AWS::Pipes::AssignPublicIp, AssignPublicIp,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # This structure specifies the VPC subnets and security groups for the
  # task, and whether a public IP address is to be used. This structure is
  # relevant only for ECS tasks that use the `awsvpc` network mode.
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
    member assign_public_ip : (AWS::Pipes::AssignPublicIp | ::String), "AssignPublicIp", converter: AWS::Pipes::Converters::AssignPublicIp

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " subnets="
      io << "[REDACTED]"
      io << ", security_groups="
      io << "[REDACTED]"
      io << ", assign_public_ip="
      @assign_public_ip.inspect(io)
      io << ">"
    end
  end

  # The array properties for the submitted job, such as the size of the
  # array. The array size can be between 2 and 10,000. If you specify array
  # properties for a job, it becomes an array job. This parameter is used
  # only if the target is an Batch job.
  class BatchArrayProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The size of the array, if this is an array batch job.
    member size : ::Int32, "Size"

    define_shape_methods
  end

  # The overrides that are sent to a container.
  class BatchContainerOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The command to send to the container that overrides the default
    # command from the Docker image or the task definition.
    member command : ::Array(::String), "Command"

    # The environment variables to send to the container. You can add new
    # environment variables, which are added to the container at launch, or
    # you can override the existing environment variables from the Docker
    # image or the task definition.
    #
    # **Note:**
    #
    # Environment variables cannot start with "`Batch`". This naming
    # convention is reserved for variables that Batch sets.
    member environment : ::Array(AWS::Pipes::BatchEnvironmentVariable), "Environment"

    # The instance type to use for a multi-node parallel job.
    #
    # **Note:**
    #
    # This parameter isn't applicable to single-node container jobs or jobs
    # that run on Fargate resources, and shouldn't be provided.
    member instance_type : ::String, "InstanceType"

    # The type and amount of resources to assign to a container. This
    # overrides the settings in the job definition. The supported resources
    # include `GPU`, `MEMORY`, and `VCPU`.
    member resource_requirements : ::Array(AWS::Pipes::BatchResourceRequirement), "ResourceRequirements"

    define_shape_methods
  end

  # The environment variables to send to the container. You can add new
  # environment variables, which are added to the container at launch, or
  # you can override the existing environment variables from the Docker
  # image or the task definition.
  #
  # **Note:**
  #
  # Environment variables cannot start with "`Batch`". This naming
  # convention is reserved for variables that Batch sets.
  class BatchEnvironmentVariable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the key-value pair. For environment variables, this is the
    # name of the environment variable.
    member name : ::String, "Name"

    # The value of the key-value pair. For environment variables, this is
    # the value of the environment variable.
    member value : ::String, "Value"

    define_shape_methods
  end

  # An object that represents an Batch job dependency.
  class BatchJobDependency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The job ID of the Batch job that's associated with this dependency.
    member job_id : ::String, "JobId"

    # The type of the job dependency.
    member type_ : (AWS::Pipes::BatchJobDependencyType | ::String), "Type", converter: AWS::Pipes::Converters::BatchJobDependencyType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::BatchJobDependencyType, BatchJobDependencyType,
    {NToN, "N_TO_N", ""},
    {Sequential, "SEQUENTIAL", ""},
  )

  # The type and amount of a resource to assign to a container. The
  # supported resources include `GPU`, `MEMORY`, and `VCPU`.
  class BatchResourceRequirement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of resource to assign to a container. The supported resources
    # include `GPU`, `MEMORY`, and `VCPU`.
    member type_ : (AWS::Pipes::BatchResourceRequirementType | ::String), "Type", converter: AWS::Pipes::Converters::BatchResourceRequirementType, required: true

    # **Required.**
    # The quantity of the specified resource to reserve for the container.
    # The values vary based on the `type` specified.
    #
    # type="GPU"
    #
    # The number of physical GPUs to reserve for the container. Make sure
    # that the number of GPUs reserved for all containers in a job doesn't
    # exceed the number of available GPUs on the compute resource that the
    # job is launched on.
    #
    # **Note:**
    #
    # GPUs aren't available for jobs that are running on Fargate resources.
    #
    # type="MEMORY"
    #
    # The memory hard limit (in MiB) present to the container. This
    # parameter is supported for jobs that are running on EC2 resources. If
    # your container attempts to exceed the memory specified, the container
    # is terminated. This parameter maps to `Memory` in the [Create a
    # container](https://docs.docker.com/engine/api/v1.23/#create-a-container)
    # section of the [Docker Remote
    # API](https://docs.docker.com/engine/api/v1.23/) and the `--memory`
    # option to [docker run](https://docs.docker.com/engine/reference/run/).
    # You must specify at least 4 MiB of memory for a job. This is required
    # but can be specified in several places for multi-node parallel (MNP)
    # jobs. It must be specified for each node at least once. This parameter
    # maps to `Memory` in the [Create a
    # container](https://docs.docker.com/engine/api/v1.23/#create-a-container)
    # section of the [Docker Remote
    # API](https://docs.docker.com/engine/api/v1.23/) and the `--memory`
    # option to [docker run](https://docs.docker.com/engine/reference/run/).
    #
    # **Note:**
    #
    # If you're trying to maximize your resource utilization by providing
    # your jobs as much memory as possible for a particular instance type,
    # see [Memory
    # management](https://docs.aws.amazon.com/batch/latest/userguide/memory-management.html)
    # in the *Batch User Guide*.
    #
    # For jobs that are running on Fargate resources, then `value` is the
    # hard limit (in MiB), and must match one of the supported values and
    # the `VCPU` values must be one of the values supported for that memory
    # value.
    #
    # value = 512
    #
    # `VCPU` = 0.25
    #
    # value = 1024
    #
    # `VCPU` = 0.25 or 0.5
    #
    # value = 2048
    #
    # `VCPU` = 0.25, 0.5, or 1
    #
    # value = 3072
    #
    # `VCPU` = 0.5, or 1
    #
    # value = 4096
    #
    # `VCPU` = 0.5, 1, or 2
    #
    # value = 5120, 6144, or 7168
    #
    # `VCPU` = 1 or 2
    #
    # value = 8192
    #
    # `VCPU` = 1, 2, 4, or 8
    #
    # value = 9216, 10240, 11264, 12288, 13312, 14336, or 15360
    #
    # `VCPU` = 2 or 4
    #
    # value = 16384
    #
    # `VCPU` = 2, 4, or 8
    #
    # value = 17408, 18432, 19456, 21504, 22528, 23552, 25600, 26624, 27648,
    # 29696, or 30720
    #
    # `VCPU` = 4
    #
    # value = 20480, 24576, or 28672
    #
    # `VCPU` = 4 or 8
    #
    # value = 36864, 45056, 53248, or 61440
    #
    # `VCPU` = 8
    #
    # value = 32768, 40960, 49152, or 57344
    #
    # `VCPU` = 8 or 16
    #
    # value = 65536, 73728, 81920, 90112, 98304, 106496, 114688, or 122880
    #
    # `VCPU` = 16
    #
    # type="VCPU"
    #
    # The number of vCPUs reserved for the container. This parameter maps to
    # `CpuShares` in the [Create a
    # container](https://docs.docker.com/engine/api/v1.23/#create-a-container)
    # section of the [Docker Remote
    # API](https://docs.docker.com/engine/api/v1.23/) and the `--cpu-shares`
    # option to [docker run](https://docs.docker.com/engine/reference/run/).
    # Each vCPU is equivalent to 1,024 CPU shares. For EC2 resources, you
    # must specify at least one vCPU. This is required but can be specified
    # in several places; it must be specified for each node at least once.
    #
    # The default for the Fargate On-Demand vCPU resource count quota is 6
    # vCPUs. For more information about Fargate quotas, see [Fargate
    # quotas](https://docs.aws.amazon.com/general/latest/gr/ecs-service.html#service-quotas-fargate)
    # in the *Amazon Web Services General Reference*.
    #
    # For jobs that are running on Fargate resources, then `value` must
    # match one of the supported values and the `MEMORY` values must be one
    # of the values supported for that `VCPU` value. The supported values
    # are 0.25, 0.5, 1, 2, 4, 8, and 16
    #
    # value = 0.25
    #
    # `MEMORY` = 512, 1024, or 2048
    #
    # value = 0.5
    #
    # `MEMORY` = 1024, 2048, 3072, or 4096
    #
    # value = 1
    #
    # `MEMORY` = 2048, 3072, 4096, 5120, 6144, 7168, or 8192
    #
    # value = 2
    #
    # `MEMORY` = 4096, 5120, 6144, 7168, 8192, 9216, 10240, 11264, 12288,
    # 13312, 14336, 15360, or 16384
    #
    # value = 4
    #
    # `MEMORY` = 8192, 9216, 10240, 11264, 12288, 13312, 14336, 15360,
    # 16384, 17408, 18432, 19456, 20480, 21504, 22528, 23552, 24576, 25600,
    # 26624, 27648, 28672, 29696, or 30720
    #
    # value = 8
    #
    # `MEMORY` = 16384, 20480, 24576, 28672, 32768, 36864, 40960, 45056,
    # 49152, 53248, 57344, or 61440
    #
    # value = 16
    #
    # `MEMORY` = 32768, 40960, 49152, 57344, 65536, 73728, 81920, 90112,
    # 98304, 106496, 114688, or 122880
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::BatchResourceRequirementType, BatchResourceRequirementType,
    {Gpu, "GPU", ""},
    {Memory, "MEMORY", ""},
    {Vcpu, "VCPU", ""},
  )

  # The retry strategy that's associated with a job. For more information,
  # see [Automated job
  # retries](https://docs.aws.amazon.com/batch/latest/userguide/job_retries.html)
  # in the *Batch User Guide*.
  class BatchRetryStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of times to move a job to the `RUNNABLE` status. If the
    # value of `attempts` is greater than one, the job is retried on failure
    # the same number of attempts as the value.
    member attempts : ::Int32, "Attempts"

    define_shape_methods
  end

  # The details of a capacity provider strategy. To learn more, see
  # [CapacityProviderStrategyItem](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CapacityProviderStrategyItem.html)
  # in the Amazon ECS API Reference.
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
    # the default value of 0 is used.
    member base : ::Int32, "base", default: 0

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " capacity_provider="
      io << "[REDACTED]"
      io << ", weight="
      @weight.inspect(io)
      io << ", base="
      @base.inspect(io)
      io << ">"
    end
  end

  # The Amazon CloudWatch Logs logging configuration settings for the pipe.
  class CloudwatchLogsLogDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Resource Name (ARN) for the CloudWatch log
    # group to which EventBridge sends the log records.
    member log_group_arn : ::String, "LogGroupArn"

    define_shape_methods
  end

  # The Amazon CloudWatch Logs logging configuration settings for the pipe.
  class CloudwatchLogsLogDestinationParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Resource Name (ARN) for the CloudWatch log
    # group to which EventBridge sends the log records.
    member log_group_arn : ::String, "LogGroupArn", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that caused the exception.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of resource that caused the exception.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # An action you attempted resulted in an exception.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreatePipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pipe.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # A description of the pipe.
    member description : ::String, "Description"

    # The state the pipe should be in.
    member desired_state : (AWS::Pipes::RequestedPipeState | ::String), "DesiredState", converter: AWS::Pipes::Converters::RequestedPipeState

    # **Required.**
    # The ARN of the source resource.
    member source : ::String, "Source", required: true

    # The parameters required to set up a source for your pipe.
    member source_parameters : AWS::Pipes::PipeSourceParameters, "SourceParameters"

    # The ARN of the enrichment resource.
    member enrichment : ::String, "Enrichment"

    # The parameters required to set up enrichment on your pipe.
    member enrichment_parameters : AWS::Pipes::PipeEnrichmentParameters, "EnrichmentParameters"

    # **Required.**
    # The ARN of the target resource.
    member target : ::String, "Target", required: true

    # The parameters required to set up a target for your pipe.
    #
    # For more information about pipe target parameters, including how to
    # use dynamic path parameters, see [Target
    # parameters](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes-event-target.html)
    # in the *Amazon EventBridge User Guide*.
    member target_parameters : AWS::Pipes::PipeTargetParameters, "TargetParameters"

    # **Required.**
    # The ARN of the role that allows the pipe to send data to the target.
    member role_arn : ::String, "RoleArn", required: true

    # The list of key-value pairs to associate with the pipe.
    member tags : ::Hash(::String, ::String), "Tags"

    # The logging configuration settings for the pipe.
    member log_configuration : AWS::Pipes::PipeLogConfigurationParameters, "LogConfiguration"

    # The identifier of the KMS customer managed key for EventBridge to use,
    # if you choose to use a customer managed key to encrypt pipe data. The
    # identifier can be the key Amazon Resource Name (ARN), KeyId, key
    # alias, or key alias ARN.
    #
    # If you do not specify a customer managed key identifier, EventBridge
    # uses an Amazon Web Services owned key to encrypt pipe data.
    #
    # For more information, see [Managing
    # keys](https://docs.aws.amazon.com/kms/latest/developerguide/getting-started.html)
    # in the *Key Management Service Developer Guide*.
    member kms_key_identifier : ::String, "KmsKeyIdentifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", desired_state="
      @desired_state.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", source_parameters="
      io << "[REDACTED]"
      io << ", enrichment="
      @enrichment.inspect(io)
      io << ", enrichment_parameters="
      io << "[REDACTED]"
      io << ", target="
      @target.inspect(io)
      io << ", target_parameters="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ">"
    end
  end

  class CreatePipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the pipe.
    member arn : ::String, "Arn"

    # The name of the pipe.
    member name : ::String, "Name"

    # The state the pipe should be in.
    member desired_state : (AWS::Pipes::RequestedPipeState | ::String), "DesiredState", converter: AWS::Pipes::Converters::RequestedPipeState

    # The state the pipe is in.
    member current_state : (AWS::Pipes::PipeState | ::String), "CurrentState", converter: AWS::Pipes::Converters::PipeState

    # The time the pipe was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # When the pipe was last updated, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A `DeadLetterConfig` object that contains information about a
  # dead-letter queue configuration.
  class DeadLetterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the specified target for the dead-letter queue.
    #
    # For Amazon Kinesis stream and Amazon DynamoDB stream sources, specify
    # either an Amazon SNS topic or Amazon SQS queue ARN.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class DeletePipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pipe.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeletePipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the pipe.
    member arn : ::String, "Arn"

    # The name of the pipe.
    member name : ::String, "Name"

    # The state the pipe should be in.
    member desired_state : (AWS::Pipes::RequestedPipeStateDescribeResponse | ::String), "DesiredState", converter: AWS::Pipes::Converters::RequestedPipeStateDescribeResponse

    # The state the pipe is in.
    member current_state : (AWS::Pipes::PipeState | ::String), "CurrentState", converter: AWS::Pipes::Converters::PipeState

    # The time the pipe was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # When the pipe was last updated, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribePipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pipe.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DescribePipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the pipe.
    member arn : ::String, "Arn"

    # The name of the pipe.
    member name : ::String, "Name"

    # A description of the pipe.
    member description : ::String, "Description"

    # The state the pipe should be in.
    member desired_state : (AWS::Pipes::RequestedPipeStateDescribeResponse | ::String), "DesiredState", converter: AWS::Pipes::Converters::RequestedPipeStateDescribeResponse

    # The state the pipe is in.
    member current_state : (AWS::Pipes::PipeState | ::String), "CurrentState", converter: AWS::Pipes::Converters::PipeState

    # The reason the pipe is in its current state.
    member state_reason : ::String, "StateReason"

    # The ARN of the source resource.
    member source : ::String, "Source"

    # The parameters required to set up a source for your pipe.
    member source_parameters : AWS::Pipes::PipeSourceParameters, "SourceParameters"

    # The ARN of the enrichment resource.
    member enrichment : ::String, "Enrichment"

    # The parameters required to set up enrichment on your pipe.
    member enrichment_parameters : AWS::Pipes::PipeEnrichmentParameters, "EnrichmentParameters"

    # The ARN of the target resource.
    member target : ::String, "Target"

    # The parameters required to set up a target for your pipe.
    #
    # For more information about pipe target parameters, including how to
    # use dynamic path parameters, see [Target
    # parameters](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes-event-target.html)
    # in the *Amazon EventBridge User Guide*.
    member target_parameters : AWS::Pipes::PipeTargetParameters, "TargetParameters"

    # The ARN of the role that allows the pipe to send data to the target.
    member role_arn : ::String, "RoleArn"

    # The list of key-value pairs to associate with the pipe.
    member tags : ::Hash(::String, ::String), "Tags"

    # The time the pipe was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # When the pipe was last updated, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The logging configuration settings for the pipe.
    member log_configuration : AWS::Pipes::PipeLogConfiguration, "LogConfiguration"

    # The identifier of the KMS customer managed key for EventBridge to use
    # to encrypt pipe data, if one has been specified.
    #
    # For more information, see [Data encryption in
    # EventBridge](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-encryption.html)
    # in the *Amazon EventBridge User Guide*.
    member kms_key_identifier : ::String, "KmsKeyIdentifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", desired_state="
      @desired_state.inspect(io)
      io << ", current_state="
      @current_state.inspect(io)
      io << ", state_reason="
      @state_reason.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", source_parameters="
      io << "[REDACTED]"
      io << ", enrichment="
      @enrichment.inspect(io)
      io << ", enrichment_parameters="
      io << "[REDACTED]"
      io << ", target="
      @target.inspect(io)
      io << ", target_parameters="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ">"
    end
  end

  # Maps source data to a dimension in the target Timestream for
  # LiveAnalytics table.
  #
  # For more information, see [Amazon Timestream for LiveAnalytics
  # concepts](https://docs.aws.amazon.com/timestream/latest/developerguide/concepts.html)
  class DimensionMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Dynamic path to the dimension value in the source event.
    member dimension_value : ::String, "DimensionValue", required: true

    # **Required.**
    # The data type of the dimension for the time-series data.
    member dimension_value_type : (AWS::Pipes::DimensionValueType | ::String), "DimensionValueType", converter: AWS::Pipes::Converters::DimensionValueType, required: true

    # **Required.**
    # The metadata attributes of the time series. For example, the name and
    # Availability Zone of an Amazon EC2 instance or the name of the
    # manufacturer of a wind turbine are dimensions.
    member dimension_name : ::String, "DimensionName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::DimensionValueType, DimensionValueType,
    {Varchar, "VARCHAR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Pipes::DynamoDBStreamStartPosition, DynamoDBStreamStartPosition,
    {TrimHorizon, "TRIM_HORIZON", ""},
    {Latest, "LATEST", ""},
  )

  # The overrides that are sent to a container. An empty container override
  # can be passed in. An example of an empty container override is
  # `{"containerOverrides": [ ] }`. If a non-empty container override is
  # specified, the `name` parameter must be included.
  class EcsContainerOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The command to send to the container that overrides the default
    # command from the Docker image or the task definition. You must also
    # specify a container name.
    member command : ::Array(::String), "Command"

    # The number of `cpu` units reserved for the container, instead of the
    # default value from the task definition. You must also specify a
    # container name.
    member cpu : ::Int32, "Cpu"

    # The environment variables to send to the container. You can add new
    # environment variables, which are added to the container at launch, or
    # you can override the existing environment variables from the Docker
    # image or the task definition. You must also specify a container name.
    member environment : ::Array(AWS::Pipes::EcsEnvironmentVariable), "Environment"

    # A list of files containing the environment variables to pass to a
    # container, instead of the value from the container definition.
    member environment_files : ::Array(AWS::Pipes::EcsEnvironmentFile), "EnvironmentFiles"

    # The hard limit (in MiB) of memory to present to the container, instead
    # of the default value from the task definition. If your container
    # attempts to exceed the memory specified here, the container is killed.
    # You must also specify a container name.
    member memory : ::Int32, "Memory"

    # The soft limit (in MiB) of memory to reserve for the container,
    # instead of the default value from the task definition. You must also
    # specify a container name.
    member memory_reservation : ::Int32, "MemoryReservation"

    # The name of the container that receives the override. This parameter
    # is required if any override is specified.
    member name : ::String, "Name"

    # The type and amount of a resource to assign to a container, instead of
    # the default value from the task definition. The only supported
    # resource is a GPU.
    member resource_requirements : ::Array(AWS::Pipes::EcsResourceRequirement), "ResourceRequirements"

    define_shape_methods
  end

  # A list of files containing the environment variables to pass to a
  # container. You can specify up to ten environment files. The file must
  # have a `.env` file extension. Each line in an environment file should
  # contain an environment variable in `VARIABLE=VALUE` format. Lines
  # beginning with `#` are treated as comments and are ignored. For more
  # information about the environment variable file syntax, see [Declare
  # default environment variables in
  # file](https://docs.docker.com/compose/env-file/).
  #
  # If there are environment variables specified using the `environment`
  # parameter in a container definition, they take precedence over the
  # variables contained within an environment file. If multiple environment
  # files are specified that contain the same variable, they're processed
  # from the top down. We recommend that you use unique variable names. For
  # more information, see [Specifying environment
  # variables](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/taskdef-envfiles.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  #
  # This parameter is only supported for tasks hosted on Fargate using the
  # following platform versions:
  #
  # - Linux platform version `1.4.0` or later.
  # - Windows platform version `1.0.0` or later.
  class EcsEnvironmentFile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file type to use. The only supported value is `s3`.
    member type_ : (AWS::Pipes::EcsEnvironmentFileType | ::String), "type", converter: AWS::Pipes::Converters::EcsEnvironmentFileType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 object containing the
    # environment variable file.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::EcsEnvironmentFileType, EcsEnvironmentFileType,
    {S3, "s3", ""},
  )

  # The environment variables to send to the container. You can add new
  # environment variables, which are added to the container at launch, or
  # you can override the existing environment variables from the Docker
  # image or the task definition. You must also specify a container name.
  class EcsEnvironmentVariable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the key-value pair. For environment variables, this is the
    # name of the environment variable.
    member name : ::String, "name"

    # The value of the key-value pair. For environment variables, this is
    # the value of the environment variable.
    member value : ::String, "value"

    define_shape_methods
  end

  # The amount of ephemeral storage to allocate for the task. This parameter
  # is used to expand the total amount of ephemeral storage available,
  # beyond the default amount, for tasks hosted on Fargate. For more
  # information, see [Fargate task
  # storage](https://docs.aws.amazon.com/AmazonECS/latest/userguide/using_data_volumes.html)
  # in the *Amazon ECS User Guide for Fargate*.
  #
  # **Note:**
  #
  # This parameter is only supported for tasks hosted on Fargate using Linux
  # platform version `1.4.0` or later. This parameter is not supported for
  # Windows containers on Fargate.
  class EcsEphemeralStorage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The total amount, in GiB, of ephemeral storage to set for the task.
    # The minimum supported value is `21` GiB and the maximum supported
    # value is `200` GiB.
    member size_in_gi_b : ::Int32, "sizeInGiB", required: true

    define_shape_methods
  end

  # Details on an Elastic Inference accelerator task override. This
  # parameter is used to override the Elastic Inference accelerator
  # specified in the task definition. For more information, see [Working
  # with Amazon Elastic Inference on Amazon
  # ECS](https://docs.aws.amazon.com/AmazonECS/latest/userguide/ecs-inference.html)
  # in the *Amazon Elastic Container Service Developer Guide*.
  class EcsInferenceAcceleratorOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Elastic Inference accelerator device name to override for the
    # task. This parameter must match a `deviceName` specified in the task
    # definition.
    member device_name : ::String, "deviceName"

    # The Elastic Inference accelerator type to use.
    member device_type : ::String, "deviceType"

    define_shape_methods
  end

  # The type and amount of a resource to assign to a container. The
  # supported resource types are GPUs and Elastic Inference accelerators.
  # For more information, see [Working with GPUs on Amazon
  # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-gpu.html)
  # or [Working with Amazon Elastic Inference on Amazon
  # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-inference.html)
  # in the *Amazon Elastic Container Service Developer Guide*
  class EcsResourceRequirement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of resource to assign to a container. The supported values
    # are `GPU` or `InferenceAccelerator`.
    member type_ : (AWS::Pipes::EcsResourceRequirementType | ::String), "type", converter: AWS::Pipes::Converters::EcsResourceRequirementType, required: true

    # **Required.**
    # The value for the specified resource type.
    #
    # If the `GPU` type is used, the value is the number of physical `GPUs`
    # the Amazon ECS container agent reserves for the container. The number
    # of GPUs that's reserved for all containers in a task can't exceed the
    # number of available GPUs on the container instance that the task is
    # launched on.
    #
    # If the `InferenceAccelerator` type is used, the `value` matches the
    # `deviceName` for an InferenceAccelerator specified in a task
    # definition.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::EcsResourceRequirementType, EcsResourceRequirementType,
    {Gpu, "GPU", ""},
    {InferenceAccelerator, "InferenceAccelerator", ""},
  )

  # The overrides that are associated with a task.
  class EcsTaskOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # One or more container overrides that are sent to a task.
    member container_overrides : ::Array(AWS::Pipes::EcsContainerOverride), "ContainerOverrides"

    # The cpu override for the task.
    member cpu : ::String, "Cpu"

    # The ephemeral storage setting override for the task.
    #
    # **Note:**
    #
    # This parameter is only supported for tasks hosted on Fargate that use
    # the following platform versions:
    #
    # - Linux platform version `1.4.0` or later.
    # - Windows platform version `1.0.0` or later.
    member ephemeral_storage : AWS::Pipes::EcsEphemeralStorage, "EphemeralStorage"

    # The Amazon Resource Name (ARN) of the task execution IAM role override
    # for the task. For more information, see [Amazon ECS task execution IAM
    # role](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_execution_IAM_role.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    # The Elastic Inference accelerator override for the task.
    member inference_accelerator_overrides : ::Array(AWS::Pipes::EcsInferenceAcceleratorOverride), "InferenceAcceleratorOverrides"

    # The memory override for the task.
    member memory : ::String, "Memory"

    # The Amazon Resource Name (ARN) of the IAM role that containers in this
    # task can assume. All containers in this task are granted the
    # permissions that are specified in this role. For more information, see
    # [IAM Role for
    # Tasks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-iam-roles.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member task_role_arn : ::String, "TaskRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::EpochTimeUnit, EpochTimeUnit,
    {Milliseconds, "MILLISECONDS", ""},
    {Seconds, "SECONDS", ""},
    {Microseconds, "MICROSECONDS", ""},
    {Nanoseconds, "NANOSECONDS", ""},
  )

  # Filter events using an event pattern. For more information, see [Events
  # and Event
  # Patterns](https://docs.aws.amazon.com/eventbridge/latest/userguide/eventbridge-and-event-patterns.html)
  # in the *Amazon EventBridge User Guide*.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The event pattern.
    member pattern : ::String, "Pattern"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pattern="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The collection of event patterns used to filter events.
  #
  # To remove a filter, specify a `FilterCriteria` object with an empty
  # array of `Filter` objects.
  #
  # For more information, see [Events and Event
  # Patterns](https://docs.aws.amazon.com/eventbridge/latest/userguide/eventbridge-and-event-patterns.html)
  # in the *Amazon EventBridge User Guide*.
  class FilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The event patterns.
    member filters : ::Array(AWS::Pipes::Filter), "Filters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The Amazon Data Firehose logging configuration settings for the pipe.
  class FirehoseLogDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Firehose delivery stream to
    # which EventBridge delivers the pipe log records.
    member delivery_stream_arn : ::String, "DeliveryStreamArn"

    define_shape_methods
  end

  # The Amazon Data Firehose logging configuration settings for the pipe.
  class FirehoseLogDestinationParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the Firehose delivery
    # stream to which EventBridge delivers the pipe log records.
    member delivery_stream_arn : ::String, "DeliveryStreamArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::IncludeExecutionDataOption, IncludeExecutionDataOption,
    {All, "ALL", ""},
  )

  struct InternalExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the action that caused
    # the exception.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # This exception occurs due to unexpected causes.
  class InternalException < ServiceError
    json_error InternalExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::KinesisStreamStartPosition, KinesisStreamStartPosition,
    {TrimHorizon, "TRIM_HORIZON", ""},
    {Latest, "LATEST", ""},
    {AtTimestamp, "AT_TIMESTAMP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Pipes::LaunchType, LaunchType,
    {Ec2, "EC2", ""},
    {Fargate, "FARGATE", ""},
    {External, "EXTERNAL", ""},
  )

  class ListPipesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A value that will return a subset of the pipes associated with this
    # account. For example, `"NamePrefix": "ABC"` will return all endpoints
    # with "ABC" in the name.
    member name_prefix : ::String, "NamePrefix", ignore_serialize: true, http: {location: :query, wire: "NamePrefix"}

    # The state the pipe should be in.
    member desired_state : (AWS::Pipes::RequestedPipeState | ::String), "DesiredState", converter: AWS::Pipes::Converters::RequestedPipeState, ignore_serialize: true, http: {location: :query, wire: "DesiredState"}

    # The state the pipe is in.
    member current_state : (AWS::Pipes::PipeState | ::String), "CurrentState", converter: AWS::Pipes::Converters::PipeState, ignore_serialize: true, http: {location: :query, wire: "CurrentState"}

    # The prefix matching the pipe source.
    member source_prefix : ::String, "SourcePrefix", ignore_serialize: true, http: {location: :query, wire: "SourcePrefix"}

    # The prefix matching the pipe target.
    member target_prefix : ::String, "TargetPrefix", ignore_serialize: true, http: {location: :query, wire: "TargetPrefix"}

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an HTTP
    # 400 InvalidToken error.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of pipes to include in the response.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "Limit"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name_prefix="
      @name_prefix.inspect(io)
      io << ", desired_state="
      @desired_state.inspect(io)
      io << ", current_state="
      @current_state.inspect(io)
      io << ", source_prefix="
      @source_prefix.inspect(io)
      io << ", target_prefix="
      @target_prefix.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", limit="
      @limit.inspect(io)
      io << ">"
    end
  end

  class ListPipesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pipes returned by the call.
    member pipes : ::Array(AWS::Pipes::Pipe), "Pipes"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an HTTP
    # 400 InvalidToken error.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pipes="
      @pipes.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the pipe for which you want to view tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of key-value pairs to associate with the pipe.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::LogLevel, LogLevel,
    {Off, "OFF", ""},
    {Error, "ERROR", ""},
    {Info, "INFO", ""},
    {Trace, "TRACE", ""},
  )

  # The Secrets Manager secret that stores your broker credentials.
  module MQBrokerAccessCredentials
    module Readers
      define_variant_readers(
        {as_basic_auth, Variants::BasicAuth, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The ARN of the Secrets Manager secret.
      class BasicAuth
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_basic_auth, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::BasicAuth | Unknown

    define_variant_factories(
      {basic_auth, BasicAuth, ::String},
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
                 when "BasicAuth" then Variants::BasicAuth.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MQBrokerAccessCredentials",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MQBrokerAccessCredentials",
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
              in Variants::BasicAuth then "BasicAuth"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Pipes::MQBrokerAccessCredentials::Unknown"))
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
        pull.read_array { arr << ::AWS::Pipes::MQBrokerAccessCredentials.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Pipes::MQBrokerAccessCredentials.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Pipes::MQBrokerAccessCredentials.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Pipes::MQBrokerAccessCredentials.to_json(__v, json) } }
        end
      end
    end
  end

  # The Secrets Manager secret that stores your stream credentials.
  module MSKAccessCredentials
    module Readers
      define_variant_readers(
        {as_sasl_scram512_auth, Variants::SaslScram512Auth, ::String},
        {as_client_certificate_tls_auth, Variants::ClientCertificateTlsAuth, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The ARN of the Secrets Manager secret.
      class SaslScram512Auth
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_sasl_scram512_auth, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ARN of the Secrets Manager secret.
      class ClientCertificateTlsAuth
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_client_certificate_tls_auth, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SaslScram512Auth | Variants::ClientCertificateTlsAuth | Unknown

    define_variant_factories(
      {sasl_scram512_auth, SaslScram512Auth, ::String},
      {client_certificate_tls_auth, ClientCertificateTlsAuth, ::String},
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
                 when "SaslScram512Auth"         then Variants::SaslScram512Auth.new(pull)
                 when "ClientCertificateTlsAuth" then Variants::ClientCertificateTlsAuth.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MSKAccessCredentials",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MSKAccessCredentials",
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
              in Variants::SaslScram512Auth         then "SaslScram512Auth"
              in Variants::ClientCertificateTlsAuth then "ClientCertificateTlsAuth"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Pipes::MSKAccessCredentials::Unknown"))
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
        pull.read_array { arr << ::AWS::Pipes::MSKAccessCredentials.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Pipes::MSKAccessCredentials.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Pipes::MSKAccessCredentials.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Pipes::MSKAccessCredentials.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::MSKStartPosition, MSKStartPosition,
    {TrimHorizon, "TRIM_HORIZON", ""},
    {Latest, "LATEST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Pipes::MeasureValueType, MeasureValueType,
    {Double, "DOUBLE", ""},
    {Bigint, "BIGINT", ""},
    {Varchar, "VARCHAR", ""},
    {Boolean, "BOOLEAN", ""},
    {Timestamp, "TIMESTAMP", ""},
  )

  # A mapping of a source event data field to a measure in a Timestream for
  # LiveAnalytics record.
  class MultiMeasureAttributeMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Dynamic path to the measurement attribute in the source event.
    member measure_value : ::String, "MeasureValue", required: true

    # **Required.**
    # Data type of the measurement attribute in the source event.
    member measure_value_type : (AWS::Pipes::MeasureValueType | ::String), "MeasureValueType", converter: AWS::Pipes::Converters::MeasureValueType, required: true

    # **Required.**
    # Target measure name to be used.
    member multi_measure_attribute_name : ::String, "MultiMeasureAttributeName", required: true

    define_shape_methods
  end

  # Maps multiple measures from the source event to the same Timestream for
  # LiveAnalytics record.
  #
  # For more information, see [Amazon Timestream for LiveAnalytics
  # concepts](https://docs.aws.amazon.com/timestream/latest/developerguide/concepts.html)
  class MultiMeasureMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the multiple measurements per record (multi-measure).
    member multi_measure_name : ::String, "MultiMeasureName", required: true

    # **Required.**
    # Mappings that represent multiple source event fields mapped to
    # measures in the same Timestream for LiveAnalytics record.
    member multi_measure_attribute_mappings : ::Array(AWS::Pipes::MultiMeasureAttributeMapping), "MultiMeasureAttributeMappings", required: true

    define_shape_methods
  end

  # This structure specifies the network configuration for an Amazon ECS
  # task.
  class NetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Use this structure to specify the VPC subnets and security groups for
    # the task, and whether a public IP address is to be used. This
    # structure is relevant only for ECS tasks that use the `awsvpc` network
    # mode.
    member awsvpc_configuration : AWS::Pipes::AwsVpcConfiguration, "awsvpcConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " awsvpc_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An entity that you specified does not exist.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::OnPartialBatchItemFailureStreams, OnPartialBatchItemFailureStreams,
    {AutomaticBisect, "AUTOMATIC_BISECT", ""},
  )

  # An object that represents a pipe. Amazon EventBridgePipes connect event
  # sources to targets and reduces the need for specialized knowledge and
  # integration code.
  class Pipe
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the pipe.
    member name : ::String, "Name"

    # The ARN of the pipe.
    member arn : ::String, "Arn"

    # The state the pipe should be in.
    member desired_state : (AWS::Pipes::RequestedPipeState | ::String), "DesiredState", converter: AWS::Pipes::Converters::RequestedPipeState

    # The state the pipe is in.
    member current_state : (AWS::Pipes::PipeState | ::String), "CurrentState", converter: AWS::Pipes::Converters::PipeState

    # The reason the pipe is in its current state.
    member state_reason : ::String, "StateReason"

    # The time the pipe was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # When the pipe was last updated, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the source resource.
    member source : ::String, "Source"

    # The ARN of the target resource.
    member target : ::String, "Target"

    # The ARN of the enrichment resource.
    member enrichment : ::String, "Enrichment"

    define_shape_methods
  end

  # These are custom parameter to be used when the target is an API Gateway
  # REST APIs or EventBridge ApiDestinations. In the latter case, these are
  # merged with any InvocationParameters specified on the Connection, with
  # any values from the Connection taking precedence.
  class PipeEnrichmentHttpParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The path parameter values to be used to populate API Gateway REST API
    # or EventBridge ApiDestination path wildcards ("*").
    member path_parameter_values : ::Array(::String), "PathParameterValues"

    # The headers that need to be sent as part of request invoking the API
    # Gateway REST API or EventBridge ApiDestination.
    member header_parameters : ::Hash(::String, ::String), "HeaderParameters"

    # The query string keys/values that need to be sent as part of request
    # invoking the API Gateway REST API or EventBridge ApiDestination.
    member query_string_parameters : ::Hash(::String, ::String), "QueryStringParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " path_parameter_values="
      io << "[REDACTED]"
      io << ", header_parameters="
      io << "[REDACTED]"
      io << ", query_string_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The parameters required to set up enrichment on your pipe.
  class PipeEnrichmentParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Valid JSON text passed to the enrichment. In this case, nothing from
    # the event itself is passed to the enrichment. For more information,
    # see [The JavaScript Object Notation (JSON) Data Interchange
    # Format](http://www.rfc-editor.org/rfc/rfc7159.txt).
    #
    # To remove an input template, specify an empty string.
    member input_template : ::String, "InputTemplate"

    # Contains the HTTP parameters to use when the target is a API Gateway
    # REST endpoint or EventBridge ApiDestination.
    #
    # If you specify an API Gateway REST API or EventBridge ApiDestination
    # as a target, you can use this parameter to specify headers, path
    # parameters, and query string keys/values as part of your target
    # invoking request. If you're using ApiDestinations, the corresponding
    # Connection can also have these values configured. In case of any
    # conflicting keys, values from the Connection take precedence.
    member http_parameters : AWS::Pipes::PipeEnrichmentHttpParameters, "HttpParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_template="
      io << "[REDACTED]"
      io << ", http_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The logging configuration settings for the pipe.
  class PipeLogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 logging configuration settings for the pipe.
    member s3_log_destination : AWS::Pipes::S3LogDestination, "S3LogDestination"

    # The Amazon Data Firehose logging configuration settings for the pipe.
    member firehose_log_destination : AWS::Pipes::FirehoseLogDestination, "FirehoseLogDestination"

    # The Amazon CloudWatch Logs logging configuration settings for the
    # pipe.
    member cloudwatch_logs_log_destination : AWS::Pipes::CloudwatchLogsLogDestination, "CloudwatchLogsLogDestination"

    # The level of logging detail to include. This applies to all log
    # destinations for the pipe.
    member level : (AWS::Pipes::LogLevel | ::String), "Level", converter: AWS::Pipes::Converters::LogLevel

    # Whether the execution data (specifically, the `payload`, `awsRequest`,
    # and `awsResponse` fields) is included in the log messages for this
    # pipe.
    #
    # This applies to all log destinations for the pipe.
    #
    # For more information, see [Including execution data in
    # logs](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes-logs.html#eb-pipes-logs-execution-data)
    # in the *Amazon EventBridge User Guide*.
    member include_execution_data : ::Array((AWS::Pipes::IncludeExecutionDataOption | ::String)), "IncludeExecutionData", converter: ::JSON::ArrayConverter(AWS::Pipes::Converters::IncludeExecutionDataOption)

    define_shape_methods
  end

  # Specifies the logging configuration settings for the pipe.
  #
  # When you call `UpdatePipe`, EventBridge updates the fields in the
  # `PipeLogConfigurationParameters` object atomically as one and overrides
  # existing values. This is by design. If you don't specify an optional
  # field in any of the Amazon Web Services service parameters objects
  # (`CloudwatchLogsLogDestinationParameters`,
  # `FirehoseLogDestinationParameters`, or `S3LogDestinationParameters`),
  # EventBridge sets that field to its system-default value during the
  # update.
  #
  # For example, suppose when you created the pipe you specified a Firehose
  # stream log destination. You then update the pipe to add an Amazon S3 log
  # destination. In addition to specifying the `S3LogDestinationParameters`
  # for the new log destination, you must also specify the fields in the
  # `FirehoseLogDestinationParameters` object in order to retain the
  # Firehose stream log destination.
  #
  # For more information on generating pipe log records, see [Log
  # EventBridge Pipes](eventbridge/latest/userguide/eb-pipes-logs.html) in
  # the *Amazon EventBridge User Guide*.
  class PipeLogConfigurationParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The level of logging detail to include. This applies to all log
    # destinations for the pipe.
    #
    # For more information, see [Specifying EventBridge Pipes log
    # level](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes-logs.html#eb-pipes-logs-level)
    # in the *Amazon EventBridge User Guide*.
    member level : (AWS::Pipes::LogLevel | ::String), "Level", converter: AWS::Pipes::Converters::LogLevel, required: true

    # The Amazon S3 logging configuration settings for the pipe.
    member s3_log_destination : AWS::Pipes::S3LogDestinationParameters, "S3LogDestination"

    # The Amazon Data Firehose logging configuration settings for the pipe.
    member firehose_log_destination : AWS::Pipes::FirehoseLogDestinationParameters, "FirehoseLogDestination"

    # The Amazon CloudWatch Logs logging configuration settings for the
    # pipe.
    member cloudwatch_logs_log_destination : AWS::Pipes::CloudwatchLogsLogDestinationParameters, "CloudwatchLogsLogDestination"

    # Specify `ALL` to include the execution data (specifically, the
    # `payload`, `awsRequest`, and `awsResponse` fields) in the log messages
    # for this pipe.
    #
    # This applies to all log destinations for the pipe.
    #
    # For more information, see [Including execution data in
    # logs](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes-logs.html#eb-pipes-logs-execution-data)
    # in the *Amazon EventBridge User Guide*.
    #
    # By default, execution data is not included.
    member include_execution_data : ::Array((AWS::Pipes::IncludeExecutionDataOption | ::String)), "IncludeExecutionData", converter: ::JSON::ArrayConverter(AWS::Pipes::Converters::IncludeExecutionDataOption)

    define_shape_methods
  end

  # The parameters for using an Active MQ broker as a source.
  class PipeSourceActiveMQBrokerParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The credentials needed to access the resource.
    member credentials : AWS::Pipes::MQBrokerAccessCredentials::Type, "Credentials", converter: AWS::Pipes::MQBrokerAccessCredentials, required: true

    # **Required.**
    # The name of the destination queue to consume.
    member queue_name : ::String, "QueueName", required: true

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials="
      @credentials.inspect(io)
      io << ", queue_name="
      io << "[REDACTED]"
      io << ", batch_size="
      @batch_size.inspect(io)
      io << ", maximum_batching_window_in_seconds="
      @maximum_batching_window_in_seconds.inspect(io)
      io << ">"
    end
  end

  # The parameters for using a DynamoDB stream as a source.
  class PipeSourceDynamoDBStreamParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The position in a stream from which to start reading.
    member starting_position : (AWS::Pipes::DynamoDBStreamStartPosition | ::String), "StartingPosition", converter: AWS::Pipes::Converters::DynamoDBStreamStartPosition, required: true

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # Define the target queue to send dead-letter queue events to.
    member dead_letter_config : AWS::Pipes::DeadLetterConfig, "DeadLetterConfig"

    # Define how to handle item process failures. `AUTOMATIC_BISECT` halves
    # each batch and retry each half until all the records are processed or
    # there is one failed message left in the batch.
    member on_partial_batch_item_failure : (AWS::Pipes::OnPartialBatchItemFailureStreams | ::String), "OnPartialBatchItemFailure", converter: AWS::Pipes::Converters::OnPartialBatchItemFailureStreams

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    # Discard records older than the specified age. The default value is -1,
    # which sets the maximum age to infinite. When the value is set to
    # infinite, EventBridge never discards old records.
    member maximum_record_age_in_seconds : ::Int32, "MaximumRecordAgeInSeconds"

    # Discard records after the specified number of retries. The default
    # value is -1, which sets the maximum number of retries to infinite.
    # When MaximumRetryAttempts is infinite, EventBridge retries failed
    # records until the record expires in the event source.
    member maximum_retry_attempts : ::Int32, "MaximumRetryAttempts"

    # The number of batches to process concurrently from each shard. The
    # default value is 1.
    member parallelization_factor : ::Int32, "ParallelizationFactor"

    define_shape_methods
  end

  # The parameters for using a Kinesis stream as a source.
  class PipeSourceKinesisStreamParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The position in a stream from which to start reading.
    member starting_position : (AWS::Pipes::KinesisStreamStartPosition | ::String), "StartingPosition", converter: AWS::Pipes::Converters::KinesisStreamStartPosition, required: true

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # Define the target queue to send dead-letter queue events to.
    member dead_letter_config : AWS::Pipes::DeadLetterConfig, "DeadLetterConfig"

    # Define how to handle item process failures. `AUTOMATIC_BISECT` halves
    # each batch and retry each half until all the records are processed or
    # there is one failed message left in the batch.
    member on_partial_batch_item_failure : (AWS::Pipes::OnPartialBatchItemFailureStreams | ::String), "OnPartialBatchItemFailure", converter: AWS::Pipes::Converters::OnPartialBatchItemFailureStreams

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    # Discard records older than the specified age. The default value is -1,
    # which sets the maximum age to infinite. When the value is set to
    # infinite, EventBridge never discards old records.
    member maximum_record_age_in_seconds : ::Int32, "MaximumRecordAgeInSeconds"

    # Discard records after the specified number of retries. The default
    # value is -1, which sets the maximum number of retries to infinite.
    # When MaximumRetryAttempts is infinite, EventBridge retries failed
    # records until the record expires in the event source.
    member maximum_retry_attempts : ::Int32, "MaximumRetryAttempts"

    # The number of batches to process concurrently from each shard. The
    # default value is 1.
    member parallelization_factor : ::Int32, "ParallelizationFactor"

    # With `StartingPosition` set to `AT_TIMESTAMP`, the time from which to
    # start reading, in Unix time seconds.
    member starting_position_timestamp : ::Time, "StartingPositionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The parameters for using an MSK stream as a source.
  class PipeSourceManagedStreamingKafkaParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the topic that the pipe will read from.
    member topic_name : ::String, "TopicName", required: true

    # The position in a stream from which to start reading.
    member starting_position : (AWS::Pipes::MSKStartPosition | ::String), "StartingPosition", converter: AWS::Pipes::Converters::MSKStartPosition

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    # The name of the destination queue to consume.
    member consumer_group_id : ::String, "ConsumerGroupID"

    # The credentials needed to access the resource.
    member credentials : AWS::Pipes::MSKAccessCredentials::Type, "Credentials", converter: AWS::Pipes::MSKAccessCredentials

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " topic_name="
      io << "[REDACTED]"
      io << ", starting_position="
      @starting_position.inspect(io)
      io << ", batch_size="
      @batch_size.inspect(io)
      io << ", maximum_batching_window_in_seconds="
      @maximum_batching_window_in_seconds.inspect(io)
      io << ", consumer_group_id="
      io << "[REDACTED]"
      io << ", credentials="
      @credentials.inspect(io)
      io << ">"
    end
  end

  # The parameters required to set up a source for your pipe.
  class PipeSourceParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The collection of event patterns used to filter events.
    #
    # To remove a filter, specify a `FilterCriteria` object with an empty
    # array of `Filter` objects.
    #
    # For more information, see [Events and Event
    # Patterns](https://docs.aws.amazon.com/eventbridge/latest/userguide/eventbridge-and-event-patterns.html)
    # in the *Amazon EventBridge User Guide*.
    member filter_criteria : AWS::Pipes::FilterCriteria, "FilterCriteria"

    # The parameters for using a Kinesis stream as a source.
    member kinesis_stream_parameters : AWS::Pipes::PipeSourceKinesisStreamParameters, "KinesisStreamParameters"

    # The parameters for using a DynamoDB stream as a source.
    member dynamo_db_stream_parameters : AWS::Pipes::PipeSourceDynamoDBStreamParameters, "DynamoDBStreamParameters"

    # The parameters for using a Amazon SQS stream as a source.
    member sqs_queue_parameters : AWS::Pipes::PipeSourceSqsQueueParameters, "SqsQueueParameters"

    # The parameters for using an Active MQ broker as a source.
    member active_mq_broker_parameters : AWS::Pipes::PipeSourceActiveMQBrokerParameters, "ActiveMQBrokerParameters"

    # The parameters for using a Rabbit MQ broker as a source.
    member rabbit_mq_broker_parameters : AWS::Pipes::PipeSourceRabbitMQBrokerParameters, "RabbitMQBrokerParameters"

    # The parameters for using an MSK stream as a source.
    member managed_streaming_kafka_parameters : AWS::Pipes::PipeSourceManagedStreamingKafkaParameters, "ManagedStreamingKafkaParameters"

    # The parameters for using a self-managed Apache Kafka stream as a
    # source.
    #
    # A *self managed* cluster refers to any Apache Kafka cluster not hosted
    # by Amazon Web Services. This includes both clusters you manage
    # yourself, as well as those hosted by a third-party provider, such as
    # [Confluent Cloud](https://www.confluent.io/),
    # [CloudKarafka](https://www.cloudkarafka.com/), or
    # [Redpanda](https://redpanda.com/). For more information, see [Apache
    # Kafka streams as a
    # source](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes-kafka.html)
    # in the *Amazon EventBridge User Guide*.
    member self_managed_kafka_parameters : AWS::Pipes::PipeSourceSelfManagedKafkaParameters, "SelfManagedKafkaParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filter_criteria="
      io << "[REDACTED]"
      io << ", kinesis_stream_parameters="
      @kinesis_stream_parameters.inspect(io)
      io << ", dynamo_db_stream_parameters="
      @dynamo_db_stream_parameters.inspect(io)
      io << ", sqs_queue_parameters="
      @sqs_queue_parameters.inspect(io)
      io << ", active_mq_broker_parameters="
      io << "[REDACTED]"
      io << ", rabbit_mq_broker_parameters="
      io << "[REDACTED]"
      io << ", managed_streaming_kafka_parameters="
      io << "[REDACTED]"
      io << ", self_managed_kafka_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The parameters for using a Rabbit MQ broker as a source.
  class PipeSourceRabbitMQBrokerParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The credentials needed to access the resource.
    member credentials : AWS::Pipes::MQBrokerAccessCredentials::Type, "Credentials", converter: AWS::Pipes::MQBrokerAccessCredentials, required: true

    # **Required.**
    # The name of the destination queue to consume.
    member queue_name : ::String, "QueueName", required: true

    # The name of the virtual host associated with the source broker.
    member virtual_host : ::String, "VirtualHost"

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials="
      @credentials.inspect(io)
      io << ", queue_name="
      io << "[REDACTED]"
      io << ", virtual_host="
      io << "[REDACTED]"
      io << ", batch_size="
      @batch_size.inspect(io)
      io << ", maximum_batching_window_in_seconds="
      @maximum_batching_window_in_seconds.inspect(io)
      io << ">"
    end
  end

  # The parameters for using a self-managed Apache Kafka stream as a source.
  #
  # A *self managed* cluster refers to any Apache Kafka cluster not hosted
  # by Amazon Web Services. This includes both clusters you manage yourself,
  # as well as those hosted by a third-party provider, such as [Confluent
  # Cloud](https://www.confluent.io/),
  # [CloudKarafka](https://www.cloudkarafka.com/), or
  # [Redpanda](https://redpanda.com/). For more information, see [Apache
  # Kafka streams as a
  # source](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes-kafka.html)
  # in the *Amazon EventBridge User Guide*.
  class PipeSourceSelfManagedKafkaParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the topic that the pipe will read from.
    member topic_name : ::String, "TopicName", required: true

    # The position in a stream from which to start reading.
    member starting_position : (AWS::Pipes::SelfManagedKafkaStartPosition | ::String), "StartingPosition", converter: AWS::Pipes::Converters::SelfManagedKafkaStartPosition

    # An array of server URLs.
    member additional_bootstrap_servers : ::Array(::String), "AdditionalBootstrapServers"

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    # The name of the destination queue to consume.
    member consumer_group_id : ::String, "ConsumerGroupID"

    # The credentials needed to access the resource.
    member credentials : AWS::Pipes::SelfManagedKafkaAccessConfigurationCredentials::Type, "Credentials", converter: AWS::Pipes::SelfManagedKafkaAccessConfigurationCredentials

    # The ARN of the Secrets Manager secret used for certification.
    member server_root_ca_certificate : ::String, "ServerRootCaCertificate"

    # This structure specifies the VPC subnets and security groups for the
    # stream, and whether a public IP address is to be used.
    member vpc : AWS::Pipes::SelfManagedKafkaAccessConfigurationVpc, "Vpc"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " topic_name="
      io << "[REDACTED]"
      io << ", starting_position="
      @starting_position.inspect(io)
      io << ", additional_bootstrap_servers="
      io << "[REDACTED]"
      io << ", batch_size="
      @batch_size.inspect(io)
      io << ", maximum_batching_window_in_seconds="
      @maximum_batching_window_in_seconds.inspect(io)
      io << ", consumer_group_id="
      io << "[REDACTED]"
      io << ", credentials="
      @credentials.inspect(io)
      io << ", server_root_ca_certificate="
      @server_root_ca_certificate.inspect(io)
      io << ", vpc="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The parameters for using a Amazon SQS stream as a source.
  class PipeSourceSqsQueueParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::PipeState, PipeState,
    {Running, "RUNNING", ""},
    {Stopped, "STOPPED", ""},
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Starting, "STARTING", ""},
    {Stopping, "STOPPING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {StartFailed, "START_FAILED", ""},
    {StopFailed, "STOP_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {CreateRollbackFailed, "CREATE_ROLLBACK_FAILED", ""},
    {DeleteRollbackFailed, "DELETE_ROLLBACK_FAILED", ""},
    {UpdateRollbackFailed, "UPDATE_ROLLBACK_FAILED", ""},
  )

  # The parameters for using an Batch job as a target.
  class PipeTargetBatchJobParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job definition used by this job. This value can be one of `name`,
    # `name:revision`, or the Amazon Resource Name (ARN) for the job
    # definition. If name is specified without a revision then the latest
    # active revision is used.
    member job_definition : ::String, "JobDefinition", required: true

    # **Required.**
    # The name of the job. It can be up to 128 letters long. The first
    # character must be alphanumeric, can contain uppercase and lowercase
    # letters, numbers, hyphens (-), and underscores (_).
    member job_name : ::String, "JobName", required: true

    # The array properties for the submitted job, such as the size of the
    # array. The array size can be between 2 and 10,000. If you specify
    # array properties for a job, it becomes an array job. This parameter is
    # used only if the target is an Batch job.
    member array_properties : AWS::Pipes::BatchArrayProperties, "ArrayProperties"

    # The retry strategy to use for failed jobs. When a retry strategy is
    # specified here, it overrides the retry strategy defined in the job
    # definition.
    member retry_strategy : AWS::Pipes::BatchRetryStrategy, "RetryStrategy"

    # The overrides that are sent to a container.
    member container_overrides : AWS::Pipes::BatchContainerOverrides, "ContainerOverrides"

    # A list of dependencies for the job. A job can depend upon a maximum of
    # 20 jobs. You can specify a `SEQUENTIAL` type dependency without
    # specifying a job ID for array jobs so that each child array job
    # completes sequentially, starting at index 0. You can also specify an
    # `N_TO_N` type dependency with a job ID for array jobs. In that case,
    # each index child of this job must wait for the corresponding index
    # child of each dependency to complete before it can begin.
    member depends_on : ::Array(AWS::Pipes::BatchJobDependency), "DependsOn"

    # Additional parameters passed to the job that replace parameter
    # substitution placeholders that are set in the job definition.
    # Parameters are specified as a key and value pair mapping. Parameters
    # included here override any corresponding parameter defaults from the
    # job definition.
    member parameters : ::Hash(::String, ::String), "Parameters"

    define_shape_methods
  end

  # The parameters for using an CloudWatch Logs log stream as a target.
  class PipeTargetCloudWatchLogsParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the log stream.
    member log_stream_name : ::String, "LogStreamName"

    # The time the event occurred, expressed as the number of milliseconds
    # after Jan 1, 1970 00:00:00 UTC.
    member timestamp : ::String, "Timestamp"

    define_shape_methods
  end

  # The parameters for using an Amazon ECS task as a target.
  class PipeTargetEcsTaskParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the task definition to use if the event target is an Amazon
    # ECS task.
    member task_definition_arn : ::String, "TaskDefinitionArn", required: true

    # The number of tasks to create based on `TaskDefinition`. The default
    # is 1.
    member task_count : ::Int32, "TaskCount"

    # Specifies the launch type on which your task is running. The launch
    # type that you specify here must match one of the launch type
    # (compatibilities) of the target task. The `FARGATE` value is supported
    # only in the Regions where Fargate with Amazon ECS is supported. For
    # more information, see [Fargate on Amazon
    # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/AWS-Fargate.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member launch_type : (AWS::Pipes::LaunchType | ::String), "LaunchType", converter: AWS::Pipes::Converters::LaunchType

    # Use this structure if the Amazon ECS task uses the `awsvpc` network
    # mode. This structure specifies the VPC subnets and security groups
    # associated with the task, and whether a public IP address is to be
    # used. This structure is required if `LaunchType` is `FARGATE` because
    # the `awsvpc` mode is required for Fargate tasks.
    #
    # If you specify `NetworkConfiguration` when the target ECS task does
    # not use the `awsvpc` network mode, the task fails.
    member network_configuration : AWS::Pipes::NetworkConfiguration, "NetworkConfiguration"

    # Specifies the platform version for the task. Specify only the numeric
    # portion of the platform version, such as `1.1.0`.
    #
    # This structure is used only if `LaunchType` is `FARGATE`. For more
    # information about valid platform versions, see [Fargate Platform
    # Versions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/platform_versions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member platform_version : ::String, "PlatformVersion"

    # Specifies an Amazon ECS task group for the task. The maximum length is
    # 255 characters.
    member group : ::String, "Group"

    # The capacity provider strategy to use for the task.
    #
    # If a `capacityProviderStrategy` is specified, the `launchType`
    # parameter must be omitted. If no `capacityProviderStrategy` or
    # launchType is specified, the `defaultCapacityProviderStrategy` for the
    # cluster is used.
    member capacity_provider_strategy : ::Array(AWS::Pipes::CapacityProviderStrategyItem), "CapacityProviderStrategy"

    # Specifies whether to enable Amazon ECS managed tags for the task. For
    # more information, see [Tagging Your Amazon ECS
    # Resources](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-using-tags.html)
    # in the Amazon Elastic Container Service Developer Guide.
    member enable_ecs_managed_tags : ::Bool, "EnableECSManagedTags", default: false

    # Whether or not to enable the execute command functionality for the
    # containers in this task. If true, this enables execute command
    # functionality on all containers in the task.
    member enable_execute_command : ::Bool, "EnableExecuteCommand", default: false

    # An array of placement constraint objects to use for the task. You can
    # specify up to 10 constraints per task (including constraints in the
    # task definition and those specified at runtime).
    member placement_constraints : ::Array(AWS::Pipes::PlacementConstraint), "PlacementConstraints"

    # The placement strategy objects to use for the task. You can specify a
    # maximum of five strategy rules per task.
    member placement_strategy : ::Array(AWS::Pipes::PlacementStrategy), "PlacementStrategy"

    # Specifies whether to propagate the tags from the task definition to
    # the task. If no value is specified, the tags are not propagated. Tags
    # can only be propagated to the task during task creation. To add tags
    # to a task after task creation, use the `TagResource` API action.
    member propagate_tags : (AWS::Pipes::PropagateTags | ::String), "PropagateTags", converter: AWS::Pipes::Converters::PropagateTags

    # The reference ID to use for the task.
    member reference_id : ::String, "ReferenceId"

    # The overrides that are associated with a task.
    member overrides : AWS::Pipes::EcsTaskOverride, "Overrides"

    # The metadata that you apply to the task to help you categorize and
    # organize them. Each tag consists of a key and an optional value, both
    # of which you define. To learn more, see
    # [RunTask](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_RunTask.html#ECS-RunTask-request-tags)
    # in the Amazon ECS API Reference.
    member tags : ::Array(AWS::Pipes::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_definition_arn="
      @task_definition_arn.inspect(io)
      io << ", task_count="
      @task_count.inspect(io)
      io << ", launch_type="
      @launch_type.inspect(io)
      io << ", network_configuration="
      io << "[REDACTED]"
      io << ", platform_version="
      @platform_version.inspect(io)
      io << ", group="
      @group.inspect(io)
      io << ", capacity_provider_strategy="
      io << "[REDACTED]"
      io << ", enable_ecs_managed_tags="
      @enable_ecs_managed_tags.inspect(io)
      io << ", enable_execute_command="
      @enable_execute_command.inspect(io)
      io << ", placement_constraints="
      io << "[REDACTED]"
      io << ", placement_strategy="
      io << "[REDACTED]"
      io << ", propagate_tags="
      @propagate_tags.inspect(io)
      io << ", reference_id="
      io << "[REDACTED]"
      io << ", overrides="
      @overrides.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The parameters for using an EventBridge event bus as a target.
  class PipeTargetEventBridgeEventBusParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The URL subdomain of the endpoint. For example, if the URL for
    # Endpoint is https://abcde.veo.endpoints.event.amazonaws.com, then the
    # EndpointId is `abcde.veo`.
    member endpoint_id : ::String, "EndpointId"

    # A free-form string, with a maximum of 128 characters, used to decide
    # what fields to expect in the event detail.
    member detail_type : ::String, "DetailType"

    # The source of the event.
    member source : ::String, "Source"

    # Amazon Web Services resources, identified by Amazon Resource Name
    # (ARN), which the event primarily concerns. Any number, including zero,
    # may be present.
    member resources : ::Array(::String), "Resources"

    # The time stamp of the event, per
    # [RFC3339](https://www.rfc-editor.org/rfc/rfc3339.txt). If no time
    # stamp is provided, the time stamp of the
    # [PutEvents](https://docs.aws.amazon.com/eventbridge/latest/APIReference/API_PutEvents.html)
    # call is used.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_id="
      io << "[REDACTED]"
      io << ", detail_type="
      io << "[REDACTED]"
      io << ", source="
      io << "[REDACTED]"
      io << ", resources="
      @resources.inspect(io)
      io << ", time="
      @time.inspect(io)
      io << ">"
    end
  end

  # These are custom parameter to be used when the target is an API Gateway
  # REST APIs or EventBridge ApiDestinations.
  class PipeTargetHttpParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The path parameter values to be used to populate API Gateway REST API
    # or EventBridge ApiDestination path wildcards ("*").
    member path_parameter_values : ::Array(::String), "PathParameterValues"

    # The headers that need to be sent as part of request invoking the API
    # Gateway REST API or EventBridge ApiDestination.
    member header_parameters : ::Hash(::String, ::String), "HeaderParameters"

    # The query string keys/values that need to be sent as part of request
    # invoking the API Gateway REST API or EventBridge ApiDestination.
    member query_string_parameters : ::Hash(::String, ::String), "QueryStringParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " path_parameter_values="
      io << "[REDACTED]"
      io << ", header_parameters="
      io << "[REDACTED]"
      io << ", query_string_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::PipeTargetInvocationType, PipeTargetInvocationType,
    {RequestResponse, "REQUEST_RESPONSE", ""},
    {FireAndForget, "FIRE_AND_FORGET", ""},
  )

  # The parameters for using a Kinesis stream as a target.
  class PipeTargetKinesisStreamParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Determines which shard in the stream the data record is assigned to.
    # Partition keys are Unicode strings with a maximum length limit of 256
    # characters for each key. Amazon Kinesis Data Streams uses the
    # partition key as input to a hash function that maps the partition key
    # and associated data to a specific shard. Specifically, an MD5 hash
    # function is used to map partition keys to 128-bit integer values and
    # to map associated data records to shards. As a result of this hashing
    # mechanism, all data records with the same partition key map to the
    # same shard within the stream.
    member partition_key : ::String, "PartitionKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " partition_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The parameters for using a Lambda function as a target.
  class PipeTargetLambdaFunctionParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify whether to invoke the function synchronously or
    # asynchronously.
    #
    # - `REQUEST_RESPONSE` (default) - Invoke synchronously. This
    #   corresponds to the `RequestResponse` option in the `InvocationType`
    #   parameter for the Lambda
    #   [Invoke](https://docs.aws.amazon.com/lambda/latest/dg/API_Invoke.html#API_Invoke_RequestSyntax)
    #   API.
    # - `FIRE_AND_FORGET` - Invoke asynchronously. This corresponds to the
    #   `Event` option in the `InvocationType` parameter for the Lambda
    #   [Invoke](https://docs.aws.amazon.com/lambda/latest/dg/API_Invoke.html#API_Invoke_RequestSyntax)
    #   API.
    #
    # For more information, see [Invocation
    # types](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes.html#pipes-invocation)
    # in the *Amazon EventBridge User Guide*.
    member invocation_type : (AWS::Pipes::PipeTargetInvocationType | ::String), "InvocationType", converter: AWS::Pipes::Converters::PipeTargetInvocationType

    define_shape_methods
  end

  # The parameters required to set up a target for your pipe.
  #
  # For more information about pipe target parameters, including how to use
  # dynamic path parameters, see [Target
  # parameters](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes-event-target.html)
  # in the *Amazon EventBridge User Guide*.
  class PipeTargetParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Valid JSON text passed to the target. In this case, nothing from the
    # event itself is passed to the target. For more information, see [The
    # JavaScript Object Notation (JSON) Data Interchange
    # Format](http://www.rfc-editor.org/rfc/rfc7159.txt).
    #
    # To remove an input template, specify an empty string.
    member input_template : ::String, "InputTemplate"

    # The parameters for using a Lambda function as a target.
    member lambda_function_parameters : AWS::Pipes::PipeTargetLambdaFunctionParameters, "LambdaFunctionParameters"

    # The parameters for using a Step Functions state machine as a target.
    member step_function_state_machine_parameters : AWS::Pipes::PipeTargetStateMachineParameters, "StepFunctionStateMachineParameters"

    # The parameters for using a Kinesis stream as a target.
    member kinesis_stream_parameters : AWS::Pipes::PipeTargetKinesisStreamParameters, "KinesisStreamParameters"

    # The parameters for using an Amazon ECS task as a target.
    member ecs_task_parameters : AWS::Pipes::PipeTargetEcsTaskParameters, "EcsTaskParameters"

    # The parameters for using an Batch job as a target.
    member batch_job_parameters : AWS::Pipes::PipeTargetBatchJobParameters, "BatchJobParameters"

    # The parameters for using a Amazon SQS stream as a target.
    member sqs_queue_parameters : AWS::Pipes::PipeTargetSqsQueueParameters, "SqsQueueParameters"

    # These are custom parameter to be used when the target is an API
    # Gateway REST APIs or EventBridge ApiDestinations.
    member http_parameters : AWS::Pipes::PipeTargetHttpParameters, "HttpParameters"

    # These are custom parameters to be used when the target is a Amazon
    # Redshift cluster to invoke the Amazon Redshift Data API
    # BatchExecuteStatement.
    member redshift_data_parameters : AWS::Pipes::PipeTargetRedshiftDataParameters, "RedshiftDataParameters"

    # The parameters for using a SageMaker pipeline as a target.
    member sage_maker_pipeline_parameters : AWS::Pipes::PipeTargetSageMakerPipelineParameters, "SageMakerPipelineParameters"

    # The parameters for using an EventBridge event bus as a target.
    member event_bridge_event_bus_parameters : AWS::Pipes::PipeTargetEventBridgeEventBusParameters, "EventBridgeEventBusParameters"

    # The parameters for using an CloudWatch Logs log stream as a target.
    member cloud_watch_logs_parameters : AWS::Pipes::PipeTargetCloudWatchLogsParameters, "CloudWatchLogsParameters"

    # The parameters for using a Timestream for LiveAnalytics table as a
    # target.
    member timestream_parameters : AWS::Pipes::PipeTargetTimestreamParameters, "TimestreamParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_template="
      io << "[REDACTED]"
      io << ", lambda_function_parameters="
      @lambda_function_parameters.inspect(io)
      io << ", step_function_state_machine_parameters="
      @step_function_state_machine_parameters.inspect(io)
      io << ", kinesis_stream_parameters="
      io << "[REDACTED]"
      io << ", ecs_task_parameters="
      io << "[REDACTED]"
      io << ", batch_job_parameters="
      @batch_job_parameters.inspect(io)
      io << ", sqs_queue_parameters="
      io << "[REDACTED]"
      io << ", http_parameters="
      io << "[REDACTED]"
      io << ", redshift_data_parameters="
      io << "[REDACTED]"
      io << ", sage_maker_pipeline_parameters="
      io << "[REDACTED]"
      io << ", event_bridge_event_bus_parameters="
      io << "[REDACTED]"
      io << ", cloud_watch_logs_parameters="
      @cloud_watch_logs_parameters.inspect(io)
      io << ", timestream_parameters="
      @timestream_parameters.inspect(io)
      io << ">"
    end
  end

  # These are custom parameters to be used when the target is a Amazon
  # Redshift cluster to invoke the Amazon Redshift Data API
  # BatchExecuteStatement.
  class PipeTargetRedshiftDataParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the database. Required when authenticating using temporary
    # credentials.
    member database : ::String, "Database", required: true

    # **Required.**
    # The SQL statement text to run.
    member sqls : ::Array(::String), "Sqls", required: true

    # The name or ARN of the secret that enables access to the database.
    # Required when authenticating using Secrets Manager.
    member secret_manager_arn : ::String, "SecretManagerArn"

    # The database user name. Required when authenticating using temporary
    # credentials.
    member db_user : ::String, "DbUser"

    # The name of the SQL statement. You can name the SQL statement when you
    # create it to identify the query.
    member statement_name : ::String, "StatementName"

    # Indicates whether to send an event back to EventBridge after the SQL
    # statement runs.
    member with_event : ::Bool, "WithEvent", default: false

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " database="
      io << "[REDACTED]"
      io << ", sqls="
      io << "[REDACTED]"
      io << ", secret_manager_arn="
      @secret_manager_arn.inspect(io)
      io << ", db_user="
      io << "[REDACTED]"
      io << ", statement_name="
      io << "[REDACTED]"
      io << ", with_event="
      @with_event.inspect(io)
      io << ">"
    end
  end

  # The parameters for using a SageMaker pipeline as a target.
  class PipeTargetSageMakerPipelineParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of Parameter names and values for SageMaker Model Building
    # Pipeline execution.
    member pipeline_parameter_list : ::Array(AWS::Pipes::SageMakerPipelineParameter), "PipelineParameterList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pipeline_parameter_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The parameters for using a Amazon SQS stream as a target.
  class PipeTargetSqsQueueParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The FIFO message group ID to use as the target.
    member message_group_id : ::String, "MessageGroupId"

    # This parameter applies only to FIFO (first-in-first-out) queues.
    #
    # The token used for deduplication of sent messages.
    member message_deduplication_id : ::String, "MessageDeduplicationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_group_id="
      io << "[REDACTED]"
      io << ", message_deduplication_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The parameters for using a Step Functions state machine as a target.
  class PipeTargetStateMachineParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify whether to invoke the Step Functions state machine
    # synchronously or asynchronously.
    #
    # - `REQUEST_RESPONSE` (default) - Invoke synchronously. For more
    #   information, see
    #   [StartSyncExecution](https://docs.aws.amazon.com/step-functions/latest/apireference/API_StartSyncExecution.html)
    #   in the *Step Functions API Reference*. `REQUEST_RESPONSE` is not
    #   supported for `STANDARD` state machine workflows.
    # - `FIRE_AND_FORGET` - Invoke asynchronously. For more information, see
    #   [StartExecution](https://docs.aws.amazon.com/step-functions/latest/apireference/API_StartExecution.html)
    #   in the *Step Functions API Reference*.
    #
    # For more information, see [Invocation
    # types](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes.html#pipes-invocation)
    # in the *Amazon EventBridge User Guide*.
    member invocation_type : (AWS::Pipes::PipeTargetInvocationType | ::String), "InvocationType", converter: AWS::Pipes::Converters::PipeTargetInvocationType

    define_shape_methods
  end

  # The parameters for using a Timestream for LiveAnalytics table as a
  # target.
  class PipeTargetTimestreamParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Dynamic path to the source data field that represents the time value
    # for your data.
    member time_value : ::String, "TimeValue", required: true

    # **Required.**
    # 64 bit version value or source data field that represents the version
    # value for your data.
    #
    # Write requests with a higher version number will update the existing
    # measure values of the record and version. In cases where the measure
    # value is the same, the version will still be updated.
    #
    # Default value is 1.
    #
    # Timestream for LiveAnalytics does not support updating partial measure
    # values in a record.
    #
    # Write requests for duplicate data with a higher version number will
    # update the existing measure value and version. In cases where the
    # measure value is the same, `Version` will still be updated. Default
    # value is `1`.
    #
    # **Note:**
    #
    # `Version` must be `1` or greater, or you will receive a
    # `ValidationException` error.
    member version_value : ::String, "VersionValue", required: true

    # **Required.**
    # Map source data to dimensions in the target Timestream for
    # LiveAnalytics table.
    #
    # For more information, see [Amazon Timestream for LiveAnalytics
    # concepts](https://docs.aws.amazon.com/timestream/latest/developerguide/concepts.html)
    member dimension_mappings : ::Array(AWS::Pipes::DimensionMapping), "DimensionMappings", required: true

    # The granularity of the time units used. Default is `MILLISECONDS`.
    #
    # Required if `TimeFieldType` is specified as `EPOCH`.
    member epoch_time_unit : (AWS::Pipes::EpochTimeUnit | ::String), "EpochTimeUnit", converter: AWS::Pipes::Converters::EpochTimeUnit

    # The type of time value used.
    #
    # The default is `EPOCH`.
    member time_field_type : (AWS::Pipes::TimeFieldType | ::String), "TimeFieldType", converter: AWS::Pipes::Converters::TimeFieldType

    # How to format the timestamps. For example, `yyyy-MM-dd'T'HH:mm:ss'Z'`.
    #
    # Required if `TimeFieldType` is specified as `TIMESTAMP_FORMAT`.
    member timestamp_format : ::String, "TimestampFormat"

    # Mappings of single source data fields to individual records in the
    # specified Timestream for LiveAnalytics table.
    member single_measure_mappings : ::Array(AWS::Pipes::SingleMeasureMapping), "SingleMeasureMappings"

    # Maps multiple measures from the source event to the same record in the
    # specified Timestream for LiveAnalytics table.
    member multi_measure_mappings : ::Array(AWS::Pipes::MultiMeasureMapping), "MultiMeasureMappings"

    define_shape_methods
  end

  # An object representing a constraint on task placement. To learn more,
  # see [Task Placement
  # Constraints](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-placement-constraints.html)
  # in the Amazon Elastic Container Service Developer Guide.
  class PlacementConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of constraint. Use distinctInstance to ensure that each task
    # in a particular group is running on a different container instance.
    # Use memberOf to restrict the selection to a group of valid candidates.
    member type_ : (AWS::Pipes::PlacementConstraintType | ::String), "type", converter: AWS::Pipes::Converters::PlacementConstraintType

    # A cluster query language expression to apply to the constraint. You
    # cannot specify an expression if the constraint type is
    # `distinctInstance`. To learn more, see [Cluster Query
    # Language](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/cluster-query-language.html)
    # in the Amazon Elastic Container Service Developer Guide.
    member expression : ::String, "expression"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::PlacementConstraintType, PlacementConstraintType,
    {DistinctInstance, "distinctInstance", ""},
    {MemberOf, "memberOf", ""},
  )

  # The task placement strategy for a task or service. To learn more, see
  # [Task Placement
  # Strategies](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-placement-strategies.html)
  # in the Amazon Elastic Container Service Service Developer Guide.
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
    member type_ : (AWS::Pipes::PlacementStrategyType | ::String), "type", converter: AWS::Pipes::Converters::PlacementStrategyType

    # The field to apply the placement strategy against. For the spread
    # placement strategy, valid values are instanceId (or host, which has
    # the same effect), or any platform or custom attribute that is applied
    # to a container instance, such as attribute:ecs.availability-zone. For
    # the binpack placement strategy, valid values are cpu and memory. For
    # the random placement strategy, this field is not used.
    member field : ::String, "field"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", field="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::PlacementStrategyType, PlacementStrategyType,
    {Random, "random", ""},
    {Spread, "spread", ""},
    {Binpack, "binpack", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Pipes::PropagateTags, PropagateTags,
    {TaskDefinition, "TASK_DEFINITION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Pipes::RequestedPipeState, RequestedPipeState,
    {Running, "RUNNING", ""},
    {Stopped, "STOPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Pipes::RequestedPipeStateDescribeResponse, RequestedPipeStateDescribeResponse,
    {Running, "RUNNING", ""},
    {Stopped, "STOPPED", ""},
    {Deleted, "DELETED", ""},
  )

  # The Amazon S3 logging configuration settings for the pipe.
  class S3LogDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon S3 bucket to which EventBridge delivers the log
    # records for the pipe.
    member bucket_name : ::String, "BucketName"

    # The prefix text with which to begin Amazon S3 log object names.
    #
    # For more information, see [Organizing objects using
    # prefixes](https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-prefixes.html)
    # in the *Amazon Simple Storage Service User Guide*.
    member prefix : ::String, "Prefix"

    # The Amazon Web Services account that owns the Amazon S3 bucket to
    # which EventBridge delivers the log records for the pipe.
    member bucket_owner : ::String, "BucketOwner"

    # The format EventBridge uses for the log records.
    #
    # EventBridge currently only supports `json` formatting.
    member output_format : (AWS::Pipes::S3OutputFormat | ::String), "OutputFormat", converter: AWS::Pipes::Converters::S3OutputFormat

    define_shape_methods
  end

  # The Amazon S3 logging configuration settings for the pipe.
  class S3LogDestinationParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the name of the Amazon S3 bucket to which EventBridge
    # delivers the log records for the pipe.
    member bucket_name : ::String, "BucketName", required: true

    # **Required.**
    # Specifies the Amazon Web Services account that owns the Amazon S3
    # bucket to which EventBridge delivers the log records for the pipe.
    member bucket_owner : ::String, "BucketOwner", required: true

    # How EventBridge should format the log records.
    #
    # EventBridge currently only supports `json` formatting.
    member output_format : (AWS::Pipes::S3OutputFormat | ::String), "OutputFormat", converter: AWS::Pipes::Converters::S3OutputFormat

    # Specifies any prefix text with which to begin Amazon S3 log object
    # names.
    #
    # You can use prefixes to organize the data that you store in Amazon S3
    # buckets. A prefix is a string of characters at the beginning of the
    # object key name. A prefix can be any length, subject to the maximum
    # length of the object key name (1,024 bytes). For more information, see
    # [Organizing objects using
    # prefixes](https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-prefixes.html)
    # in the *Amazon Simple Storage Service User Guide*.
    member prefix : ::String, "Prefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::S3OutputFormat, S3OutputFormat,
    {Json, "json", ""},
    {Plain, "plain", ""},
    {W3C, "w3c", ""},
  )

  # Name/Value pair of a parameter to start execution of a SageMaker Model
  # Building Pipeline.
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

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The Secrets Manager secret that stores your stream credentials.
  module SelfManagedKafkaAccessConfigurationCredentials
    module Readers
      define_variant_readers(
        {as_basic_auth, Variants::BasicAuth, ::String},
        {as_sasl_scram512_auth, Variants::SaslScram512Auth, ::String},
        {as_sasl_scram256_auth, Variants::SaslScram256Auth, ::String},
        {as_client_certificate_tls_auth, Variants::ClientCertificateTlsAuth, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The ARN of the Secrets Manager secret.
      class BasicAuth
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_basic_auth, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ARN of the Secrets Manager secret.
      class SaslScram512Auth
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_sasl_scram512_auth, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ARN of the Secrets Manager secret.
      class SaslScram256Auth
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_sasl_scram256_auth, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ARN of the Secrets Manager secret.
      class ClientCertificateTlsAuth
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_client_certificate_tls_auth, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::BasicAuth | Variants::SaslScram512Auth | Variants::SaslScram256Auth | Variants::ClientCertificateTlsAuth | Unknown

    define_variant_factories(
      {basic_auth, BasicAuth, ::String},
      {sasl_scram512_auth, SaslScram512Auth, ::String},
      {sasl_scram256_auth, SaslScram256Auth, ::String},
      {client_certificate_tls_auth, ClientCertificateTlsAuth, ::String},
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
                 when "BasicAuth"                then Variants::BasicAuth.new(pull)
                 when "SaslScram512Auth"         then Variants::SaslScram512Auth.new(pull)
                 when "SaslScram256Auth"         then Variants::SaslScram256Auth.new(pull)
                 when "ClientCertificateTlsAuth" then Variants::ClientCertificateTlsAuth.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SelfManagedKafkaAccessConfigurationCredentials",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SelfManagedKafkaAccessConfigurationCredentials",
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
              in Variants::BasicAuth                then "BasicAuth"
              in Variants::SaslScram512Auth         then "SaslScram512Auth"
              in Variants::SaslScram256Auth         then "SaslScram256Auth"
              in Variants::ClientCertificateTlsAuth then "ClientCertificateTlsAuth"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Pipes::SelfManagedKafkaAccessConfigurationCredentials::Unknown"))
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
        pull.read_array { arr << ::AWS::Pipes::SelfManagedKafkaAccessConfigurationCredentials.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Pipes::SelfManagedKafkaAccessConfigurationCredentials.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Pipes::SelfManagedKafkaAccessConfigurationCredentials.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Pipes::SelfManagedKafkaAccessConfigurationCredentials.to_json(__v, json) } }
        end
      end
    end
  end

  # This structure specifies the VPC subnets and security groups for the
  # stream, and whether a public IP address is to be used.
  class SelfManagedKafkaAccessConfigurationVpc
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the subnets associated with the stream. These subnets must
    # all be in the same VPC. You can specify as many as 16 subnets.
    member subnets : ::Array(::String), "Subnets"

    # Specifies the security groups associated with the stream. These
    # security groups must all be in the same VPC. You can specify as many
    # as five security groups.
    member security_group : ::Array(::String), "SecurityGroup"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " subnets="
      io << "[REDACTED]"
      io << ", security_group="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::SelfManagedKafkaStartPosition, SelfManagedKafkaStartPosition,
    {TrimHorizon, "TRIM_HORIZON", ""},
    {Latest, "LATEST", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that caused the exception.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of resource that caused the exception.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The identifier of the service that caused the exception.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The identifier of the quota that caused the exception.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # A quota has been exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Maps a single source data field to a single record in the specified
  # Timestream for LiveAnalytics table.
  #
  # For more information, see [Amazon Timestream for LiveAnalytics
  # concepts](https://docs.aws.amazon.com/timestream/latest/developerguide/concepts.html)
  class SingleMeasureMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Dynamic path of the source field to map to the measure in the record.
    member measure_value : ::String, "MeasureValue", required: true

    # **Required.**
    # Data type of the source field.
    member measure_value_type : (AWS::Pipes::MeasureValueType | ::String), "MeasureValueType", converter: AWS::Pipes::Converters::MeasureValueType, required: true

    # **Required.**
    # Target measure name for the measurement attribute in the Timestream
    # table.
    member measure_name : ::String, "MeasureName", required: true

    define_shape_methods
  end

  class StartPipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pipe.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class StartPipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the pipe.
    member arn : ::String, "Arn"

    # The name of the pipe.
    member name : ::String, "Name"

    # The state the pipe should be in.
    member desired_state : (AWS::Pipes::RequestedPipeState | ::String), "DesiredState", converter: AWS::Pipes::Converters::RequestedPipeState

    # The state the pipe is in.
    member current_state : (AWS::Pipes::PipeState | ::String), "CurrentState", converter: AWS::Pipes::Converters::PipeState

    # The time the pipe was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # When the pipe was last updated, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class StopPipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pipe.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class StopPipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the pipe.
    member arn : ::String, "Arn"

    # The name of the pipe.
    member name : ::String, "Name"

    # The state the pipe should be in.
    member desired_state : (AWS::Pipes::RequestedPipeState | ::String), "DesiredState", converter: AWS::Pipes::Converters::RequestedPipeState

    # The state the pipe is in.
    member current_state : (AWS::Pipes::PipeState | ::String), "CurrentState", converter: AWS::Pipes::Converters::PipeState

    # The time the pipe was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # When the pipe was last updated, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A key-value pair associated with an Amazon Web Services resource. In
  # EventBridge, rules and event buses support tagging.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A string you can use to assign a value. The combination of tag keys
    # and values can help you organize and categorize your resources.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value for the specified tag key.
    member value : ::String, "Value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the pipe.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of key-value pairs associated with the pipe.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The identifier of the service that caused the exception.
    member service_code : ::String, "serviceCode"

    # The identifier of the quota that caused the exception.
    member quota_code : ::String, "quotaCode"

    # The number of seconds to wait before retrying the action that caused
    # the exception.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An action was throttled.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::Pipes::TimeFieldType, TimeFieldType,
    {Epoch, "EPOCH", ""},
    {TimestampFormat, "TIMESTAMP_FORMAT", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the pipe.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of tag keys to remove from the pipe.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pipe.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # A description of the pipe.
    member description : ::String, "Description"

    # The state the pipe should be in.
    member desired_state : (AWS::Pipes::RequestedPipeState | ::String), "DesiredState", converter: AWS::Pipes::Converters::RequestedPipeState

    # The parameters required to set up a source for your pipe.
    member source_parameters : AWS::Pipes::UpdatePipeSourceParameters, "SourceParameters"

    # The ARN of the enrichment resource.
    member enrichment : ::String, "Enrichment"

    # The parameters required to set up enrichment on your pipe.
    member enrichment_parameters : AWS::Pipes::PipeEnrichmentParameters, "EnrichmentParameters"

    # The ARN of the target resource.
    member target : ::String, "Target"

    # The parameters required to set up a target for your pipe.
    #
    # For more information about pipe target parameters, including how to
    # use dynamic path parameters, see [Target
    # parameters](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes-event-target.html)
    # in the *Amazon EventBridge User Guide*.
    member target_parameters : AWS::Pipes::PipeTargetParameters, "TargetParameters"

    # **Required.**
    # The ARN of the role that allows the pipe to send data to the target.
    member role_arn : ::String, "RoleArn", required: true

    # The logging configuration settings for the pipe.
    member log_configuration : AWS::Pipes::PipeLogConfigurationParameters, "LogConfiguration"

    # The identifier of the KMS customer managed key for EventBridge to use,
    # if you choose to use a customer managed key to encrypt pipe data. The
    # identifier can be the key Amazon Resource Name (ARN), KeyId, key
    # alias, or key alias ARN.
    #
    # To update a pipe that is using the default Amazon Web Services owned
    # key to use a customer managed key instead, or update a pipe that is
    # using a customer managed key to use a different customer managed key,
    # specify a customer managed key identifier.
    #
    # To update a pipe that is using a customer managed key to use the
    # default Amazon Web Services owned key, specify an empty string.
    #
    # For more information, see [Managing
    # keys](https://docs.aws.amazon.com/kms/latest/developerguide/getting-started.html)
    # in the *Key Management Service Developer Guide*.
    member kms_key_identifier : ::String, "KmsKeyIdentifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", desired_state="
      @desired_state.inspect(io)
      io << ", source_parameters="
      io << "[REDACTED]"
      io << ", enrichment="
      @enrichment.inspect(io)
      io << ", enrichment_parameters="
      io << "[REDACTED]"
      io << ", target="
      @target.inspect(io)
      io << ", target_parameters="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ">"
    end
  end

  class UpdatePipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the pipe.
    member arn : ::String, "Arn"

    # The name of the pipe.
    member name : ::String, "Name"

    # The state the pipe should be in.
    member desired_state : (AWS::Pipes::RequestedPipeState | ::String), "DesiredState", converter: AWS::Pipes::Converters::RequestedPipeState

    # The state the pipe is in.
    member current_state : (AWS::Pipes::PipeState | ::String), "CurrentState", converter: AWS::Pipes::Converters::PipeState

    # The time the pipe was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # When the pipe was last updated, in [ISO-8601
    # format](https://www.w3.org/TR/NOTE-datetime)
    # (YYYY-MM-DDThh:mm:ss.sTZD).
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The parameters for using an Active MQ broker as a source.
  class UpdatePipeSourceActiveMQBrokerParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The credentials needed to access the resource.
    member credentials : AWS::Pipes::MQBrokerAccessCredentials::Type, "Credentials", converter: AWS::Pipes::MQBrokerAccessCredentials, required: true

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    define_shape_methods
  end

  # The parameters for using a DynamoDB stream as a source.
  class UpdatePipeSourceDynamoDBStreamParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # Define the target queue to send dead-letter queue events to.
    member dead_letter_config : AWS::Pipes::DeadLetterConfig, "DeadLetterConfig"

    # Define how to handle item process failures. `AUTOMATIC_BISECT` halves
    # each batch and retry each half until all the records are processed or
    # there is one failed message left in the batch.
    member on_partial_batch_item_failure : (AWS::Pipes::OnPartialBatchItemFailureStreams | ::String), "OnPartialBatchItemFailure", converter: AWS::Pipes::Converters::OnPartialBatchItemFailureStreams

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    # Discard records older than the specified age. The default value is -1,
    # which sets the maximum age to infinite. When the value is set to
    # infinite, EventBridge never discards old records.
    member maximum_record_age_in_seconds : ::Int32, "MaximumRecordAgeInSeconds"

    # Discard records after the specified number of retries. The default
    # value is -1, which sets the maximum number of retries to infinite.
    # When MaximumRetryAttempts is infinite, EventBridge retries failed
    # records until the record expires in the event source.
    member maximum_retry_attempts : ::Int32, "MaximumRetryAttempts"

    # The number of batches to process concurrently from each shard. The
    # default value is 1.
    member parallelization_factor : ::Int32, "ParallelizationFactor"

    define_shape_methods
  end

  # The parameters for using a Kinesis stream as a source.
  class UpdatePipeSourceKinesisStreamParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # Define the target queue to send dead-letter queue events to.
    member dead_letter_config : AWS::Pipes::DeadLetterConfig, "DeadLetterConfig"

    # Define how to handle item process failures. `AUTOMATIC_BISECT` halves
    # each batch and retry each half until all the records are processed or
    # there is one failed message left in the batch.
    member on_partial_batch_item_failure : (AWS::Pipes::OnPartialBatchItemFailureStreams | ::String), "OnPartialBatchItemFailure", converter: AWS::Pipes::Converters::OnPartialBatchItemFailureStreams

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    # Discard records older than the specified age. The default value is -1,
    # which sets the maximum age to infinite. When the value is set to
    # infinite, EventBridge never discards old records.
    member maximum_record_age_in_seconds : ::Int32, "MaximumRecordAgeInSeconds"

    # Discard records after the specified number of retries. The default
    # value is -1, which sets the maximum number of retries to infinite.
    # When MaximumRetryAttempts is infinite, EventBridge retries failed
    # records until the record expires in the event source.
    member maximum_retry_attempts : ::Int32, "MaximumRetryAttempts"

    # The number of batches to process concurrently from each shard. The
    # default value is 1.
    member parallelization_factor : ::Int32, "ParallelizationFactor"

    define_shape_methods
  end

  # The parameters for using an MSK stream as a source.
  class UpdatePipeSourceManagedStreamingKafkaParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # The credentials needed to access the resource.
    member credentials : AWS::Pipes::MSKAccessCredentials::Type, "Credentials", converter: AWS::Pipes::MSKAccessCredentials

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    define_shape_methods
  end

  # The parameters required to set up a source for your pipe.
  class UpdatePipeSourceParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The collection of event patterns used to filter events.
    #
    # To remove a filter, specify a `FilterCriteria` object with an empty
    # array of `Filter` objects.
    #
    # For more information, see [Events and Event
    # Patterns](https://docs.aws.amazon.com/eventbridge/latest/userguide/eventbridge-and-event-patterns.html)
    # in the *Amazon EventBridge User Guide*.
    member filter_criteria : AWS::Pipes::FilterCriteria, "FilterCriteria"

    # The parameters for using a Kinesis stream as a source.
    member kinesis_stream_parameters : AWS::Pipes::UpdatePipeSourceKinesisStreamParameters, "KinesisStreamParameters"

    # The parameters for using a DynamoDB stream as a source.
    member dynamo_db_stream_parameters : AWS::Pipes::UpdatePipeSourceDynamoDBStreamParameters, "DynamoDBStreamParameters"

    # The parameters for using a Amazon SQS stream as a source.
    member sqs_queue_parameters : AWS::Pipes::UpdatePipeSourceSqsQueueParameters, "SqsQueueParameters"

    # The parameters for using an Active MQ broker as a source.
    member active_mq_broker_parameters : AWS::Pipes::UpdatePipeSourceActiveMQBrokerParameters, "ActiveMQBrokerParameters"

    # The parameters for using a Rabbit MQ broker as a source.
    member rabbit_mq_broker_parameters : AWS::Pipes::UpdatePipeSourceRabbitMQBrokerParameters, "RabbitMQBrokerParameters"

    # The parameters for using an MSK stream as a source.
    member managed_streaming_kafka_parameters : AWS::Pipes::UpdatePipeSourceManagedStreamingKafkaParameters, "ManagedStreamingKafkaParameters"

    # The parameters for using a self-managed Apache Kafka stream as a
    # source.
    #
    # A *self managed* cluster refers to any Apache Kafka cluster not hosted
    # by Amazon Web Services. This includes both clusters you manage
    # yourself, as well as those hosted by a third-party provider, such as
    # [Confluent Cloud](https://www.confluent.io/),
    # [CloudKarafka](https://www.cloudkarafka.com/), or
    # [Redpanda](https://redpanda.com/). For more information, see [Apache
    # Kafka streams as a
    # source](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes-kafka.html)
    # in the *Amazon EventBridge User Guide*.
    member self_managed_kafka_parameters : AWS::Pipes::UpdatePipeSourceSelfManagedKafkaParameters, "SelfManagedKafkaParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filter_criteria="
      io << "[REDACTED]"
      io << ", kinesis_stream_parameters="
      @kinesis_stream_parameters.inspect(io)
      io << ", dynamo_db_stream_parameters="
      @dynamo_db_stream_parameters.inspect(io)
      io << ", sqs_queue_parameters="
      @sqs_queue_parameters.inspect(io)
      io << ", active_mq_broker_parameters="
      @active_mq_broker_parameters.inspect(io)
      io << ", rabbit_mq_broker_parameters="
      @rabbit_mq_broker_parameters.inspect(io)
      io << ", managed_streaming_kafka_parameters="
      @managed_streaming_kafka_parameters.inspect(io)
      io << ", self_managed_kafka_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The parameters for using a Rabbit MQ broker as a source.
  class UpdatePipeSourceRabbitMQBrokerParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The credentials needed to access the resource.
    member credentials : AWS::Pipes::MQBrokerAccessCredentials::Type, "Credentials", converter: AWS::Pipes::MQBrokerAccessCredentials, required: true

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    define_shape_methods
  end

  # The parameters for using a self-managed Apache Kafka stream as a source.
  #
  # A *self managed* cluster refers to any Apache Kafka cluster not hosted
  # by Amazon Web Services. This includes both clusters you manage yourself,
  # as well as those hosted by a third-party provider, such as [Confluent
  # Cloud](https://www.confluent.io/),
  # [CloudKarafka](https://www.cloudkarafka.com/), or
  # [Redpanda](https://redpanda.com/). For more information, see [Apache
  # Kafka streams as a
  # source](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes-kafka.html)
  # in the *Amazon EventBridge User Guide*.
  class UpdatePipeSourceSelfManagedKafkaParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    # The credentials needed to access the resource.
    member credentials : AWS::Pipes::SelfManagedKafkaAccessConfigurationCredentials::Type, "Credentials", converter: AWS::Pipes::SelfManagedKafkaAccessConfigurationCredentials

    # The ARN of the Secrets Manager secret used for certification.
    member server_root_ca_certificate : ::String, "ServerRootCaCertificate"

    # This structure specifies the VPC subnets and security groups for the
    # stream, and whether a public IP address is to be used.
    member vpc : AWS::Pipes::SelfManagedKafkaAccessConfigurationVpc, "Vpc"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " batch_size="
      @batch_size.inspect(io)
      io << ", maximum_batching_window_in_seconds="
      @maximum_batching_window_in_seconds.inspect(io)
      io << ", credentials="
      @credentials.inspect(io)
      io << ", server_root_ca_certificate="
      @server_root_ca_certificate.inspect(io)
      io << ", vpc="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The parameters for using a Amazon SQS stream as a source.
  class UpdatePipeSourceSqsQueueParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of records to include in each batch.
    member batch_size : ::Int32, "BatchSize"

    # The maximum length of a time to wait for events.
    member maximum_batching_window_in_seconds : ::Int32, "MaximumBatchingWindowInSeconds"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The list of fields for which validation failed and the corresponding
    # failure messages.
    member field_list : ::Array(AWS::Pipes::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # Indicates that an error has occurred while performing a validate
  # operation.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Indicates that an error has occurred while performing a validate
  # operation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the exception.
    member name : ::String, "name", required: true

    # **Required.**
    # The message of the exception.
    member message : ::String, "message", required: true

    define_shape_methods
  end
end
