require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Deadline
  # Provides information about the GPU accelerators used for jobs processed
  # by a fleet.
  #
  # **Important:**
  #
  # Accelerator capabilities cannot be used with wait-and-save fleets. If
  # you specify accelerator capabilities, you must use either spot or
  # on-demand instance market options.
  #
  # **Note:**
  #
  # Each accelerator type maps to specific EC2 instance families:
  #
  # - `t4`: Uses G4dn instance family
  # - `a10g`: Uses G5 instance family
  # - `l4`: Uses G6, G6f, Gr6, and Gr6f instance families
  # - `l40s`: Uses G6e instance family
  # - `rtx-pro-server-6000`: Uses G7e instance family
  # - `rtx-pro-4500`: Uses G7 instance family
  class AcceleratorCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of accelerator capabilities requested for this fleet. Only
    # Amazon Elastic Compute Cloud instances that provide these capabilities
    # will be used. For example, if you specify both L4 and T4 chips, Amazon
    # Web Services Deadline Cloud will use Amazon EC2 instances that have
    # either the L4 or the T4 chip installed.
    #
    # **Important:**
    #
    # - You must specify at least one accelerator selection.
    # - You cannot specify the same accelerator name multiple times in the
    #   selections list.
    # - All accelerators in the selections must use the same runtime
    #   version.
    member selections : ::Array(AWS::Deadline::AcceleratorSelection), "selections", required: true

    # The number of GPU accelerators specified for worker hosts in this
    # fleet.
    #
    # **Important:**
    #
    # You must specify either `acceleratorCapabilities.count.max` or
    # `allowedInstanceTypes` when using accelerator capabilities. If you
    # don't specify a maximum count, Amazon Web Services Deadline Cloud uses
    # the instance types you specify in `allowedInstanceTypes` to determine
    # the maximum number of accelerators.
    member count : AWS::Deadline::AcceleratorCountRange, "count"

    define_shape_methods
  end

  # Defines the maximum and minimum number of GPU accelerators required for
  # a worker instance..
  class AcceleratorCountRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum number of GPU accelerators in the worker host.
    member min : ::Int32, "min", required: true

    # The maximum number of GPU accelerators in the worker host.
    member max : ::Int32, "max"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::AcceleratorName, AcceleratorName,
    {T4, "t4", ""},
    {A10G, "a10g", ""},
    {L4, "l4", ""},
    {L40S, "l40s", ""},
    {RtxProServer6000, "rtx-pro-server-6000", ""},
    {RtxPro4500, "rtx-pro-4500", ""},
  )

  # Describes a specific GPU accelerator required for an Amazon Elastic
  # Compute Cloud worker host.
  class AcceleratorSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the chip used by the GPU accelerator.
    #
    # The available GPU accelerators are:
    #
    # - `t4` - NVIDIA T4 Tensor Core GPU (16 GiB memory)
    # - `a10g` - NVIDIA A10G Tensor Core GPU (24 GiB memory)
    # - `l4` - NVIDIA L4 Tensor Core GPU (24 GiB memory)
    # - `l40s` - NVIDIA L40S Tensor Core GPU (48 GiB memory)
    # - `rtx-pro-server-6000` - NVIDIA RTX PRO Server 6000 GPU (96 GiB
    #   memory)
    # - `rtx-pro-4500` - NVIDIA RTX PRO 4500 GPU (32 GiB memory)
    member name : (AWS::Deadline::AcceleratorName | ::String), "name", converter: AWS::Deadline::Converters::AcceleratorName, required: true

    # Specifies the runtime driver to use for the GPU accelerator. You must
    # use the same runtime for all GPUs in a fleet.
    #
    # You can choose from the following runtimes:
    #
    # - `latest` - Use the latest runtime available for the chip. If you
    #   specify `latest` and a new version of the runtime is released, the
    #   new version of the runtime is used.
    # - `grid:r595` - [NVIDIA vGPU software
    #   20](https://docs.nvidia.com/vgpu/20.0/index.html)
    # - `grid:r580` - [NVIDIA vGPU software
    #   19](https://docs.nvidia.com/vgpu/19.0/index.html)
    #
    # If you don't specify a runtime, Amazon Web Services Deadline Cloud
    # uses `latest` as the default. However, if you have multiple
    # accelerators and specify `latest` for some and leave others blank,
    # Amazon Web Services Deadline Cloud raises an exception.
    #
    # **Important:**
    #
    # Most accelerator types support `grid:r595` and `grid:r580`. The
    # `rtx-pro-4500` accelerator requires the `latest` runtime and does not
    # support setting `grid:r595` or `grid:r580` directly.
    #
    # All accelerators in a fleet must use the same runtime version. You
    # cannot mix different runtime versions within a single fleet.
    #
    # **Note:**
    #
    # When you specify `latest`, it resolves to `grid:r595` for all
    # currently supported accelerators.
    member runtime : ::String, "runtime", default: "latest"

    define_shape_methods
  end

  # Defines the maximum and minimum amount of memory, in MiB, to use for the
  # accelerator.
  class AcceleratorTotalMemoryMiBRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum amount of memory to use for the accelerator, measured in
    # MiB.
    member min : ::Int32, "min", required: true

    # The maximum amount of memory to use for the accelerator, measured in
    # MiB.
    member max : ::Int32, "max"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::AcceleratorType, AcceleratorType,
    {Gpu, "gpu", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # Information about the resources in use when the exception was thrown.
    member context : ::Hash(::String, ::String), "context"

    define_shape_methods
  end

  # You don't have permission to perform the action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Provides information about the number of resources used.
  class AcquiredLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the limit.
    member limit_id : ::String, "limitId", required: true

    # **Required.**
    # The number of limit resources used.
    member count : ::Int32, "count", required: true

    define_shape_methods
  end

  # The assigned starting environment for a worker during session.
  class AssignedEnvironmentEnterSessionActionDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment ID of the assigned environment at the start of a
    # session.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  # The assigned environment when a worker exits a session.
  class AssignedEnvironmentExitSessionActionDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment ID of the assigned environment when exiting a session.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  # The assigned session for the worker.
  class AssignedSession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The queue ID of the assigned session.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID for the assigned session.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The session actions to apply to the assigned session.
    member session_actions : ::Array(AWS::Deadline::AssignedSessionAction), "sessionActions", required: true

    # **Required.**
    # The log configuration for the worker's assigned session.
    member log_configuration : AWS::Deadline::LogConfiguration, "logConfiguration", required: true

    # Key-value hints that the service provides to guide how the session
    # runs. This value is used by the worker agent.
    member metadata : ::Hash(::String, ::String), "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " queue_id="
      @queue_id.inspect(io)
      io << ", job_id="
      @job_id.inspect(io)
      io << ", session_actions="
      io << "[REDACTED]"
      io << ", log_configuration="
      @log_configuration.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ">"
    end
  end

  # The action for a session defined by the session action ID.
  class AssignedSessionAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session action ID for the assigned session.
    member session_action_id : ::String, "sessionActionId", required: true

    # **Required.**
    # The definition of the assigned session action.
    member definition : AWS::Deadline::AssignedSessionActionDefinition::Type, "definition", converter: AWS::Deadline::AssignedSessionActionDefinition, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_action_id="
      @session_action_id.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The definition of the assigned session action.
  module AssignedSessionActionDefinition
    module Readers
      define_variant_readers(
        {as_env_enter, Variants::EnvEnter, AWS::Deadline::AssignedEnvironmentEnterSessionActionDefinition},
        {as_env_exit, Variants::EnvExit, AWS::Deadline::AssignedEnvironmentExitSessionActionDefinition},
        {as_task_run, Variants::TaskRun, AWS::Deadline::AssignedTaskRunSessionActionDefinition},
        {as_sync_input_job_attachments, Variants::SyncInputJobAttachments, AWS::Deadline::AssignedSyncInputJobAttachmentsSessionActionDefinition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The environment a session starts on.
      class EnvEnter
        getter value : AWS::Deadline::AssignedEnvironmentEnterSessionActionDefinition

        def initialize(@value : AWS::Deadline::AssignedEnvironmentEnterSessionActionDefinition)
        end

        include Readers
        override_variant_reader(as_env_enter, AWS::Deadline::AssignedEnvironmentEnterSessionActionDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::AssignedEnvironmentEnterSessionActionDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The environment a session exits from.
      class EnvExit
        getter value : AWS::Deadline::AssignedEnvironmentExitSessionActionDefinition

        def initialize(@value : AWS::Deadline::AssignedEnvironmentExitSessionActionDefinition)
        end

        include Readers
        override_variant_reader(as_env_exit, AWS::Deadline::AssignedEnvironmentExitSessionActionDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::AssignedEnvironmentExitSessionActionDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The task run.
      class TaskRun
        getter value : AWS::Deadline::AssignedTaskRunSessionActionDefinition

        def initialize(@value : AWS::Deadline::AssignedTaskRunSessionActionDefinition)
        end

        include Readers
        override_variant_reader(as_task_run, AWS::Deadline::AssignedTaskRunSessionActionDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::AssignedTaskRunSessionActionDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The job attachments to sync for the assigned session action.
      class SyncInputJobAttachments
        getter value : AWS::Deadline::AssignedSyncInputJobAttachmentsSessionActionDefinition

        def initialize(@value : AWS::Deadline::AssignedSyncInputJobAttachmentsSessionActionDefinition)
        end

        include Readers
        override_variant_reader(as_sync_input_job_attachments, AWS::Deadline::AssignedSyncInputJobAttachmentsSessionActionDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::AssignedSyncInputJobAttachmentsSessionActionDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EnvEnter | Variants::EnvExit | Variants::TaskRun | Variants::SyncInputJobAttachments | Unknown

    define_variant_factories(
      {env_enter, EnvEnter, AWS::Deadline::AssignedEnvironmentEnterSessionActionDefinition},
      {env_exit, EnvExit, AWS::Deadline::AssignedEnvironmentExitSessionActionDefinition},
      {task_run, TaskRun, AWS::Deadline::AssignedTaskRunSessionActionDefinition},
      {sync_input_job_attachments, SyncInputJobAttachments, AWS::Deadline::AssignedSyncInputJobAttachmentsSessionActionDefinition},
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
                 when "envEnter"                then Variants::EnvEnter.new(pull)
                 when "envExit"                 then Variants::EnvExit.new(pull)
                 when "taskRun"                 then Variants::TaskRun.new(pull)
                 when "syncInputJobAttachments" then Variants::SyncInputJobAttachments.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AssignedSessionActionDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AssignedSessionActionDefinition",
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
              in Variants::EnvEnter                then "envEnter"
              in Variants::EnvExit                 then "envExit"
              in Variants::TaskRun                 then "taskRun"
              in Variants::SyncInputJobAttachments then "syncInputJobAttachments"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::AssignedSessionActionDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::AssignedSessionActionDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::AssignedSessionActionDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::AssignedSessionActionDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::AssignedSessionActionDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  # The assigned session action definition for syncing input job
  # attachments.
  class AssignedSyncInputJobAttachmentsSessionActionDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The step ID for the assigned sync input job attachments session
    # action.
    member step_id : ::String, "stepId"

    define_shape_methods
  end

  # The specific task, step, and parameters to include.
  class AssignedTaskRunSessionActionDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The parameters to include.
    member parameters : ::Hash(::String, AWS::Deadline::TaskParameterValue::Type), "parameters", converter: AWS::Deadline::TaskParameterValue::JSONHashValueConverter, required: true

    # The task ID.
    member task_id : ::String, "taskId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " step_id="
      @step_id.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", task_id="
      @task_id.inspect(io)
      io << ">"
    end
  end

  class AssociateMemberToFarmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the farm to associate with the member.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The principal type of the member to associate with the farm.
    member principal_type : (AWS::Deadline::DeadlinePrincipalType | ::String), "principalType", converter: AWS::Deadline::Converters::DeadlinePrincipalType, required: true

    # **Required.**
    # The identity store ID of the member to associate with the farm.
    member identity_store_id : ::String, "identityStoreId", required: true

    # **Required.**
    # The principal's membership level for the associated farm.
    member membership_level : (AWS::Deadline::MembershipLevel | ::String), "membershipLevel", converter: AWS::Deadline::Converters::MembershipLevel, required: true

    # **Required.**
    # The member's principal ID to associate with the farm.
    member principal_id : ::String, "principalId", ignore_serialize: true, required: true, http: {location: :label, wire: "principalId"}

    # The Region of the IAM Identity Center instance. If not provided, the
    # service defaults to the Region of the farm.
    member identity_center_region : ::String, "identityCenterRegion"

    define_shape_methods
  end

  class AssociateMemberToFarmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateMemberToFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the fleet to associate with the member.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The ID of the fleet to associate with a member.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # The member's principal type to associate with the fleet.
    member principal_type : (AWS::Deadline::DeadlinePrincipalType | ::String), "principalType", converter: AWS::Deadline::Converters::DeadlinePrincipalType, required: true

    # **Required.**
    # The member's identity store ID to associate with the fleet.
    member identity_store_id : ::String, "identityStoreId", required: true

    # **Required.**
    # The principal's membership level for the associated fleet.
    member membership_level : (AWS::Deadline::MembershipLevel | ::String), "membershipLevel", converter: AWS::Deadline::Converters::MembershipLevel, required: true

    # **Required.**
    # The member's principal ID to associate with a fleet.
    member principal_id : ::String, "principalId", ignore_serialize: true, required: true, http: {location: :label, wire: "principalId"}

    # The Region of the IAM Identity Center instance. If not provided, the
    # service defaults to the Region of the farm.
    member identity_center_region : ::String, "identityCenterRegion"

    define_shape_methods
  end

  class AssociateMemberToFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateMemberToJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the job to associate with the member.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID to associate to the member.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID to associate with the member.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The member's principal type to associate with the job.
    member principal_type : (AWS::Deadline::DeadlinePrincipalType | ::String), "principalType", converter: AWS::Deadline::Converters::DeadlinePrincipalType, required: true

    # **Required.**
    # The member's identity store ID to associate with the job.
    member identity_store_id : ::String, "identityStoreId", required: true

    # **Required.**
    # The principal's membership level for the associated job.
    member membership_level : (AWS::Deadline::MembershipLevel | ::String), "membershipLevel", converter: AWS::Deadline::Converters::MembershipLevel, required: true

    # **Required.**
    # The member's principal ID to associate with the job.
    member principal_id : ::String, "principalId", ignore_serialize: true, required: true, http: {location: :label, wire: "principalId"}

    # The Region of the IAM Identity Center instance. If not provided, the
    # service defaults to the Region of the farm.
    member identity_center_region : ::String, "identityCenterRegion"

    define_shape_methods
  end

  class AssociateMemberToJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateMemberToQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the queue to associate with the member.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The ID of the queue to associate to the member.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The member's principal type to associate with the queue.
    member principal_type : (AWS::Deadline::DeadlinePrincipalType | ::String), "principalType", converter: AWS::Deadline::Converters::DeadlinePrincipalType, required: true

    # **Required.**
    # The member's identity store ID to associate with the queue.
    member identity_store_id : ::String, "identityStoreId", required: true

    # **Required.**
    # The principal's membership level for the associated queue.
    member membership_level : (AWS::Deadline::MembershipLevel | ::String), "membershipLevel", converter: AWS::Deadline::Converters::MembershipLevel, required: true

    # **Required.**
    # The member's principal ID to associate with the queue.
    member principal_id : ::String, "principalId", ignore_serialize: true, required: true, http: {location: :label, wire: "principalId"}

    # The Region of the IAM Identity Center instance. If not provided, the
    # service defaults to the Region of the farm.
    member identity_center_region : ::String, "identityCenterRegion"

    define_shape_methods
  end

  class AssociateMemberToQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssumeFleetRoleForReadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the fleet's farm.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    define_shape_methods
  end

  class AssumeFleetRoleForReadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The credentials for the fleet role.
    member credentials : AWS::Deadline::AwsCredentials, "credentials", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssumeFleetRoleForWorkerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the fleet's farm.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID that contains the worker.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # The ID of the worker assuming the fleet role.
    member worker_id : ::String, "workerId", ignore_serialize: true, required: true, http: {location: :label, wire: "workerId"}

    define_shape_methods
  end

  class AssumeFleetRoleForWorkerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The credentials for the worker.
    member credentials : AWS::Deadline::AwsCredentials, "credentials", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssumeQueueRoleForReadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm containing the queue.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    define_shape_methods
  end

  class AssumeQueueRoleForReadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The credentials for the queue role.
    member credentials : AWS::Deadline::AwsCredentials, "credentials", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssumeQueueRoleForUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the queue that the user assumes the role for.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID of the queue that the user assumes the role for.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    define_shape_methods
  end

  class AssumeQueueRoleForUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The credentials for the queue role that a user has access to.
    member credentials : AWS::Deadline::AwsCredentials, "credentials", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssumeQueueRoleForWorkerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the worker assuming the queue role.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID of the worker assuming the queue role.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # The worker ID of the worker assuming the queue role.
    member worker_id : ::String, "workerId", ignore_serialize: true, required: true, http: {location: :label, wire: "workerId"}

    # **Required.**
    # The queue ID of the worker assuming the queue role.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :query, wire: "queueId"}

    define_shape_methods
  end

  class AssumeQueueRoleForWorkerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services credentials for the role that the worker is
    # assuming.
    member credentials : AWS::Deadline::AwsCredentials, "credentials"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The job attachments.
  class Attachments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The manifest properties for the attachments.
    member manifests : ::Array(AWS::Deadline::ManifestProperties), "manifests", required: true

    # The file system location for the attachments.
    member file_system : (AWS::Deadline::JobAttachmentsFileSystem | ::String), "fileSystem", default: AWS::Deadline::JobAttachmentsFileSystem::Copied, converter: AWS::Deadline::Converters::JobAttachmentsFileSystem

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " manifests="
      io << "[REDACTED]"
      io << ", file_system="
      @file_system.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::AutoScalingMode, AutoScalingMode,
    {NoScaling, "NO_SCALING", ""},
    {EventBasedAutoScaling, "EVENT_BASED_AUTO_SCALING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Deadline::AutoScalingStatus, AutoScalingStatus,
    {Growing, "GROWING", ""},
    {Steady, "STEADY", ""},
    {Shrinking, "SHRINKING", ""},
  )

  # The Identity and Access Management credentials.
  class AwsCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IAM access key ID.
    member access_key_id : ::String, "accessKeyId", required: true

    # **Required.**
    # The IAM secret access key.
    member secret_access_key : ::String, "secretAccessKey", required: true

    # **Required.**
    # The IAM session token
    member session_token : ::String, "sessionToken", required: true

    # **Required.**
    # The expiration date and time of the IAM credentials.
    member expiration : ::Time, "expiration", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_id="
      io << "[REDACTED]"
      io << ", secret_access_key="
      io << "[REDACTED]"
      io << ", session_token="
      io << "[REDACTED]"
      io << ", expiration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchGetJobEntityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the worker that's fetching job details. The worker must
    # have an assignment on a job to fetch job details.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID of the worker that's fetching job details. The worker
    # must have an assignment on a job to fetch job details.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # The worker ID of the worker containing the job details to get.
    member worker_id : ::String, "workerId", ignore_serialize: true, required: true, http: {location: :label, wire: "workerId"}

    # **Required.**
    # The job identifiers to include within the job entity batch details.
    member identifiers : ::Array(AWS::Deadline::JobEntityIdentifiersUnion::Type), "identifiers", converter: AWS::Deadline::JobEntityIdentifiersUnion::JSONArrayConverter, required: true

    define_shape_methods
  end

  class BatchGetJobEntityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the job entities, or details, in the batch.
    member entities : ::Array(AWS::Deadline::JobEntity::Type), "entities", converter: AWS::Deadline::JobEntity::JSONArrayConverter, required: true

    # **Required.**
    # A list of errors from the job error logs for the batch.
    member errors : ::Array(AWS::Deadline::GetJobEntityError::Type), "errors", converter: AWS::Deadline::GetJobEntityError::JSONArrayConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entities="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # The error details for a job that could not be retrieved in a batch get
  # operation.
  class BatchGetJobError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the job that could not be retrieved.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the job that could not be retrieved.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the job that could not be retrieved.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Deadline::BatchGetJobErrorCode | ::String), "code", converter: AWS::Deadline::Converters::BatchGetJobErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::BatchGetJobErrorCode, BatchGetJobErrorCode,
    {InternalServerErrorException, "InternalServerErrorException", ""},
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {ValidationException, "ValidationException", ""},
    {AccessDeniedException, "AccessDeniedException", ""},
    {ThrottlingException, "ThrottlingException", ""},
  )

  # The identifiers for a job.
  class BatchGetJobIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the job.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the job.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  # The details of a job returned in a batch get operation.
  class BatchGetJobItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the job.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the job.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The name of the job.
    member name : ::String, "name", required: true

    # **Required.**
    # The life cycle status of the job.
    member lifecycle_status : (AWS::Deadline::JobLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::JobLifecycleStatus, required: true

    # **Required.**
    # A message that communicates the status of the life cycle.
    member lifecycle_status_message : ::String, "lifecycleStatusMessage", required: true

    # **Required.**
    # The job priority.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # The date and time the resource was updated. Task status changes don't
    # update this value.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The date and time the resource started running. Requeuing the job
    # doesn't change this value.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running. Returned only when the
    # job has finished.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The task run status for the job.
    member task_run_status : (AWS::Deadline::TaskRunStatus | ::String), "taskRunStatus", converter: AWS::Deadline::Converters::TaskRunStatus

    # The task status to start with on the job.
    member target_task_run_status : (AWS::Deadline::JobTargetTaskRunStatus | ::String), "targetTaskRunStatus", converter: AWS::Deadline::Converters::JobTargetTaskRunStatus

    # The number of tasks for each run status for the job.
    member task_run_status_counts : ::Hash((AWS::Deadline::TaskRunStatus | ::String), ::Int32), "taskRunStatusCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Deadline::TaskRunStatus, AWS::JSON::IdentityConverter(::Int32))

    # The number of times that tasks failed and were retried.
    member task_failure_retry_count : ::Int32, "taskFailureRetryCount"

    # The storage profile ID associated with the job.
    member storage_profile_id : ::String, "storageProfileId"

    # The number of task failures before the job stops running and is marked
    # as `FAILED`.
    member max_failed_tasks_count : ::Int32, "maxFailedTasksCount"

    # The maximum number of retries per failed tasks.
    member max_retries_per_task : ::Int32, "maxRetriesPerTask"

    # The parameters for the job.
    member parameters : ::Hash(::String, AWS::Deadline::JobParameter::Type), "parameters", converter: AWS::Deadline::JobParameter::JSONHashValueConverter

    # The attachments for the job.
    member attachments : AWS::Deadline::Attachments, "attachments"

    # The description of the job.
    member description : ::String, "description"

    # The maximum number of worker hosts that can concurrently process a
    # job.
    member max_worker_count : ::Int32, "maxWorkerCount"

    # The job ID for the source job.
    member source_job_id : ::String, "sourceJobId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", job_id="
      @job_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", lifecycle_status="
      @lifecycle_status.inspect(io)
      io << ", lifecycle_status_message="
      @lifecycle_status_message.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", task_run_status="
      @task_run_status.inspect(io)
      io << ", target_task_run_status="
      @target_task_run_status.inspect(io)
      io << ", task_run_status_counts="
      @task_run_status_counts.inspect(io)
      io << ", task_failure_retry_count="
      @task_failure_retry_count.inspect(io)
      io << ", storage_profile_id="
      @storage_profile_id.inspect(io)
      io << ", max_failed_tasks_count="
      @max_failed_tasks_count.inspect(io)
      io << ", max_retries_per_task="
      @max_retries_per_task.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", attachments="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", max_worker_count="
      @max_worker_count.inspect(io)
      io << ", source_job_id="
      @source_job_id.inspect(io)
      io << ">"
    end
  end

  class BatchGetJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of job identifiers to retrieve. You can specify up to 100
    # identifiers per request.
    member identifiers : ::Array(AWS::Deadline::BatchGetJobIdentifier), "identifiers", required: true

    define_shape_methods
  end

  class BatchGetJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of jobs that were successfully retrieved.
    member jobs : ::Array(AWS::Deadline::BatchGetJobItem), "jobs", required: true

    # **Required.**
    # A list of errors for jobs that could not be retrieved.
    member errors : ::Array(AWS::Deadline::BatchGetJobError), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " jobs="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # The error details for a session action that could not be retrieved in a
  # batch get operation.
  class BatchGetSessionActionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the session action that could not be retrieved.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the session action that could not be retrieved.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the session action that could not be retrieved.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The session action ID of the session action that could not be
    # retrieved.
    member session_action_id : ::String, "sessionActionId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Deadline::BatchGetSessionActionErrorCode | ::String), "code", converter: AWS::Deadline::Converters::BatchGetSessionActionErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::BatchGetSessionActionErrorCode, BatchGetSessionActionErrorCode,
    {InternalServerErrorException, "InternalServerErrorException", ""},
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {ValidationException, "ValidationException", ""},
  )

  # The identifiers for a session action.
  class BatchGetSessionActionIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the session action.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the session action.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the session action.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The session action ID.
    member session_action_id : ::String, "sessionActionId", required: true

    define_shape_methods
  end

  # The details of a session action returned in a batch get operation.
  class BatchGetSessionActionItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the session action.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the session action.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the session action.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The session action ID.
    member session_action_id : ::String, "sessionActionId", required: true

    # **Required.**
    # The status of the session action.
    member status : (AWS::Deadline::SessionActionStatus | ::String), "status", converter: AWS::Deadline::Converters::SessionActionStatus, required: true

    # **Required.**
    # The session ID for the session action.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The session action definition.
    member definition : AWS::Deadline::SessionActionDefinition::Type, "definition", converter: AWS::Deadline::SessionActionDefinition, required: true

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource was updated by a worker.
    member worker_updated_at : ::Time, "workerUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The completion percentage for the session action.
    member progress_percent : ::Float32, "progressPercent", converter: AWS::JSON::Float32Converter

    # The manifests for the session action.
    member manifests : ::Array(AWS::Deadline::TaskRunManifestPropertiesResponse), "manifests"

    # The exit code to apply to the session action.
    member process_exit_code : ::Int32, "processExitCode"

    # The message that communicates the progress of the session action.
    member progress_message : ::String, "progressMessage"

    # The limits that were acquired for the session action.
    member acquired_limits : ::Array(AWS::Deadline::AcquiredLimit), "acquiredLimits"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", job_id="
      @job_id.inspect(io)
      io << ", session_action_id="
      @session_action_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", worker_updated_at="
      @worker_updated_at.inspect(io)
      io << ", progress_percent="
      @progress_percent.inspect(io)
      io << ", manifests="
      @manifests.inspect(io)
      io << ", process_exit_code="
      @process_exit_code.inspect(io)
      io << ", progress_message="
      io << "[REDACTED]"
      io << ", acquired_limits="
      @acquired_limits.inspect(io)
      io << ">"
    end
  end

  class BatchGetSessionActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of session action identifiers to retrieve. You can specify up
    # to 100 identifiers per request.
    member identifiers : ::Array(AWS::Deadline::BatchGetSessionActionIdentifier), "identifiers", required: true

    define_shape_methods
  end

  class BatchGetSessionActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of session actions that were successfully retrieved.
    member session_actions : ::Array(AWS::Deadline::BatchGetSessionActionItem), "sessionActions", required: true

    # **Required.**
    # A list of errors for session actions that could not be retrieved.
    member errors : ::Array(AWS::Deadline::BatchGetSessionActionError), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_actions="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # The error details for a session that could not be retrieved in a batch
  # get operation.
  class BatchGetSessionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the session that could not be retrieved.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the session that could not be retrieved.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the session that could not be retrieved.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The session ID of the session that could not be retrieved.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Deadline::BatchGetSessionErrorCode | ::String), "code", converter: AWS::Deadline::Converters::BatchGetSessionErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::BatchGetSessionErrorCode, BatchGetSessionErrorCode,
    {InternalServerErrorException, "InternalServerErrorException", ""},
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {ValidationException, "ValidationException", ""},
  )

  # The identifiers for a session.
  class BatchGetSessionIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the session.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the session.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the session.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The session ID.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  # The details of a session returned in a batch get operation.
  class BatchGetSessionItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the session.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the session.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the session.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The session ID.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The fleet ID of the session.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The worker ID of the session.
    member worker_id : ::String, "workerId", required: true

    # **Required.**
    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The life cycle status of the session.
    member lifecycle_status : (AWS::Deadline::SessionLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::SessionLifecycleStatus, required: true

    # **Required.**
    # The session log.
    member log : AWS::Deadline::LogConfiguration, "log", required: true

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The target life cycle status for the session.
    member target_lifecycle_status : (AWS::Deadline::SessionLifecycleTargetStatus | ::String), "targetLifecycleStatus", converter: AWS::Deadline::Converters::SessionLifecycleTargetStatus

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The host properties for the session.
    member host_properties : AWS::Deadline::HostPropertiesResponse, "hostProperties"

    # The worker log for the session.
    member worker_log : AWS::Deadline::LogConfiguration, "workerLog"

    define_shape_methods
  end

  class BatchGetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of session identifiers to retrieve. You can specify up to 100
    # identifiers per request.
    member identifiers : ::Array(AWS::Deadline::BatchGetSessionIdentifier), "identifiers", required: true

    define_shape_methods
  end

  class BatchGetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of sessions that were successfully retrieved.
    member sessions : ::Array(AWS::Deadline::BatchGetSessionItem), "sessions", required: true

    # **Required.**
    # A list of errors for sessions that could not be retrieved.
    member errors : ::Array(AWS::Deadline::BatchGetSessionError), "errors", required: true

    define_shape_methods
  end

  # The error details for a step that could not be retrieved in a batch get
  # operation.
  class BatchGetStepError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the step that could not be retrieved.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the step that could not be retrieved.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the step that could not be retrieved.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The step ID of the step that could not be retrieved.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Deadline::BatchGetStepErrorCode | ::String), "code", converter: AWS::Deadline::Converters::BatchGetStepErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::BatchGetStepErrorCode, BatchGetStepErrorCode,
    {InternalServerErrorException, "InternalServerErrorException", ""},
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {ValidationException, "ValidationException", ""},
    {AccessDeniedException, "AccessDeniedException", ""},
    {ThrottlingException, "ThrottlingException", ""},
  )

  # The identifiers for a step.
  class BatchGetStepIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the step.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the step.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the step.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", required: true

    define_shape_methods
  end

  # The details of a step returned in a batch get operation.
  class BatchGetStepItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the step.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the step.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the step.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The name of the step.
    member name : ::String, "name", required: true

    # **Required.**
    # The life cycle status of the step.
    member lifecycle_status : (AWS::Deadline::StepLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::StepLifecycleStatus, required: true

    # **Required.**
    # The task run status for the step.
    member task_run_status : (AWS::Deadline::TaskRunStatus | ::String), "taskRunStatus", converter: AWS::Deadline::Converters::TaskRunStatus, required: true

    # **Required.**
    # The number of tasks for each run status for the step.
    member task_run_status_counts : ::Hash((AWS::Deadline::TaskRunStatus | ::String), ::Int32), "taskRunStatusCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Deadline::TaskRunStatus, AWS::JSON::IdentityConverter(::Int32)), required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # A message that communicates the status of the life cycle.
    member lifecycle_status_message : ::String, "lifecycleStatusMessage"

    # The number of times that tasks failed and were retried.
    member task_failure_retry_count : ::Int32, "taskFailureRetryCount"

    # The task status to start with on the step.
    member target_task_run_status : (AWS::Deadline::StepTargetTaskRunStatus | ::String), "targetTaskRunStatus", converter: AWS::Deadline::Converters::StepTargetTaskRunStatus

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The number of dependencies for the step.
    member dependency_counts : AWS::Deadline::DependencyCounts, "dependencyCounts"

    # The required capabilities for the step.
    member required_capabilities : AWS::Deadline::StepRequiredCapabilities, "requiredCapabilities"

    # The parameter space for the step.
    member parameter_space : AWS::Deadline::ParameterSpace, "parameterSpace"

    # The description of the step.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", job_id="
      @job_id.inspect(io)
      io << ", step_id="
      @step_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", lifecycle_status="
      @lifecycle_status.inspect(io)
      io << ", task_run_status="
      @task_run_status.inspect(io)
      io << ", task_run_status_counts="
      @task_run_status_counts.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", lifecycle_status_message="
      @lifecycle_status_message.inspect(io)
      io << ", task_failure_retry_count="
      @task_failure_retry_count.inspect(io)
      io << ", target_task_run_status="
      @target_task_run_status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", dependency_counts="
      @dependency_counts.inspect(io)
      io << ", required_capabilities="
      @required_capabilities.inspect(io)
      io << ", parameter_space="
      @parameter_space.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchGetStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of step identifiers to retrieve. You can specify up to 100
    # identifiers per request.
    member identifiers : ::Array(AWS::Deadline::BatchGetStepIdentifier), "identifiers", required: true

    define_shape_methods
  end

  class BatchGetStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of steps that were successfully retrieved.
    member steps : ::Array(AWS::Deadline::BatchGetStepItem), "steps", required: true

    # **Required.**
    # A list of errors for steps that could not be retrieved.
    member errors : ::Array(AWS::Deadline::BatchGetStepError), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " steps="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # The error details for a task that could not be retrieved in a batch get
  # operation.
  class BatchGetTaskError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the task that could not be retrieved.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the task that could not be retrieved.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the task that could not be retrieved.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The step ID of the task that could not be retrieved.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The task ID of the task that could not be retrieved.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Deadline::BatchGetTaskErrorCode | ::String), "code", converter: AWS::Deadline::Converters::BatchGetTaskErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::BatchGetTaskErrorCode, BatchGetTaskErrorCode,
    {InternalServerErrorException, "InternalServerErrorException", ""},
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {ValidationException, "ValidationException", ""},
    {AccessDeniedException, "AccessDeniedException", ""},
    {ThrottlingException, "ThrottlingException", ""},
  )

  # The identifiers for a task.
  class BatchGetTaskIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the task.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the task.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the task.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The step ID of the task.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The task ID.
    member task_id : ::String, "taskId", required: true

    define_shape_methods
  end

  # The details of a task returned in a batch get operation.
  class BatchGetTaskItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the task.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the task.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the task.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The step ID of the task.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The task ID.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The run status of the task.
    member run_status : (AWS::Deadline::TaskRunStatus | ::String), "runStatus", converter: AWS::Deadline::Converters::TaskRunStatus, required: true

    # The run status with which to start the task.
    member target_run_status : (AWS::Deadline::TaskTargetRunStatus | ::String), "targetRunStatus", converter: AWS::Deadline::Converters::TaskTargetRunStatus

    # The number of times the task failed and was retried.
    member failure_retry_count : ::Int32, "failureRetryCount"

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The latest session action for the task.
    member latest_session_action_id : ::String, "latestSessionActionId"

    # The parameters for the task.
    member parameters : ::Hash(::String, AWS::Deadline::TaskParameterValue::Type), "parameters", converter: AWS::Deadline::TaskParameterValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", job_id="
      @job_id.inspect(io)
      io << ", step_id="
      @step_id.inspect(io)
      io << ", task_id="
      @task_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", run_status="
      @run_status.inspect(io)
      io << ", target_run_status="
      @target_run_status.inspect(io)
      io << ", failure_retry_count="
      @failure_retry_count.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", latest_session_action_id="
      @latest_session_action_id.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchGetTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of task identifiers to retrieve. You can specify up to 100
    # identifiers per request.
    member identifiers : ::Array(AWS::Deadline::BatchGetTaskIdentifier), "identifiers", required: true

    define_shape_methods
  end

  class BatchGetTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of tasks that were successfully retrieved.
    member tasks : ::Array(AWS::Deadline::BatchGetTaskItem), "tasks", required: true

    # **Required.**
    # A list of errors for tasks that could not be retrieved.
    member errors : ::Array(AWS::Deadline::BatchGetTaskError), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tasks="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # The error details for a worker that could not be retrieved in a batch
  # get operation.
  class BatchGetWorkerError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the worker that could not be retrieved.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The fleet ID of the worker that could not be retrieved.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The worker ID of the worker that could not be retrieved.
    member worker_id : ::String, "workerId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Deadline::BatchGetWorkerErrorCode | ::String), "code", converter: AWS::Deadline::Converters::BatchGetWorkerErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::BatchGetWorkerErrorCode, BatchGetWorkerErrorCode,
    {InternalServerErrorException, "InternalServerErrorException", ""},
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {ValidationException, "ValidationException", ""},
  )

  # The identifiers for a worker.
  class BatchGetWorkerIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the worker.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The fleet ID of the worker.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The worker ID.
    member worker_id : ::String, "workerId", required: true

    define_shape_methods
  end

  # The details of a worker returned in a batch get operation.
  class BatchGetWorkerItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the worker.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The fleet ID of the worker.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The worker ID.
    member worker_id : ::String, "workerId", required: true

    # **Required.**
    # The status of the worker.
    member status : (AWS::Deadline::WorkerStatus | ::String), "status", converter: AWS::Deadline::Converters::WorkerStatus, required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # The host properties for the worker.
    member host_properties : AWS::Deadline::HostPropertiesResponse, "hostProperties"

    # The log configuration for the worker.
    member log : AWS::Deadline::LogConfiguration, "log"

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  class BatchGetWorkerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of worker identifiers to retrieve. You can specify up to 100
    # identifiers per request.
    member identifiers : ::Array(AWS::Deadline::BatchGetWorkerIdentifier), "identifiers", required: true

    define_shape_methods
  end

  class BatchGetWorkerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of workers that were successfully retrieved.
    member workers : ::Array(AWS::Deadline::BatchGetWorkerItem), "workers", required: true

    # **Required.**
    # A list of errors for workers that could not be retrieved.
    member errors : ::Array(AWS::Deadline::BatchGetWorkerError), "errors", required: true

    define_shape_methods
  end

  # The error details for a job that could not be updated in a batch update
  # operation.
  class BatchUpdateJobError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the job that could not be updated.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the job that could not be updated.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the job that could not be updated.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Deadline::BatchUpdateJobErrorCode | ::String), "code", converter: AWS::Deadline::Converters::BatchUpdateJobErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::BatchUpdateJobErrorCode, BatchUpdateJobErrorCode,
    {ConflictException, "ConflictException", ""},
    {InternalServerErrorException, "InternalServerErrorException", ""},
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {ValidationException, "ValidationException", ""},
    {AccessDeniedException, "AccessDeniedException", ""},
    {ThrottlingException, "ThrottlingException", ""},
  )

  # The details of a job to update in a batch update operation.
  class BatchUpdateJobItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the job to update.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the job to update.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the job to update.
    member job_id : ::String, "jobId", required: true

    # The task status to update the job's tasks to.
    member target_task_run_status : (AWS::Deadline::JobTargetTaskRunStatus | ::String), "targetTaskRunStatus", converter: AWS::Deadline::Converters::JobTargetTaskRunStatus

    # The job priority to update.
    member priority : ::Int32, "priority"

    # The number of task failures before the job stops running and is marked
    # as `FAILED`.
    member max_failed_tasks_count : ::Int32, "maxFailedTasksCount"

    # The maximum number of retries per failed tasks.
    member max_retries_per_task : ::Int32, "maxRetriesPerTask"

    # The status of a job in its lifecycle. When you change the status of
    # the job to `ARCHIVED`, the job can't be scheduled or archived.
    #
    # **Important:**
    #
    # An archived job and its steps and tasks are deleted after 120 days.
    # The job can't be recovered.
    member lifecycle_status : (AWS::Deadline::UpdateJobLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::UpdateJobLifecycleStatus

    # The maximum number of worker hosts that can concurrently process a
    # job.
    member max_worker_count : ::Int32, "maxWorkerCount"

    # The name of the job to update.
    member name : ::String, "name"

    # The description of the job to update.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", job_id="
      @job_id.inspect(io)
      io << ", target_task_run_status="
      @target_task_run_status.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", max_failed_tasks_count="
      @max_failed_tasks_count.inspect(io)
      io << ", max_retries_per_task="
      @max_retries_per_task.inspect(io)
      io << ", lifecycle_status="
      @lifecycle_status.inspect(io)
      io << ", max_worker_count="
      @max_worker_count.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchUpdateJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The list of jobs to update. You can specify up to 100 jobs per
    # request.
    member jobs : ::Array(AWS::Deadline::BatchUpdateJobItem), "jobs", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", jobs="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchUpdateJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of errors for jobs that could not be updated.
    member errors : ::Array(AWS::Deadline::BatchUpdateJobError), "errors", required: true

    define_shape_methods
  end

  # The error details for a task that could not be updated in a batch update
  # operation.
  class BatchUpdateTaskError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the task that could not be updated.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the task that could not be updated.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the task that could not be updated.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The step ID of the task that could not be updated.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The task ID of the task that could not be updated.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Deadline::BatchUpdateTaskErrorCode | ::String), "code", converter: AWS::Deadline::Converters::BatchUpdateTaskErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::BatchUpdateTaskErrorCode, BatchUpdateTaskErrorCode,
    {ConflictException, "ConflictException", ""},
    {InternalServerErrorException, "InternalServerErrorException", ""},
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {ValidationException, "ValidationException", ""},
    {AccessDeniedException, "AccessDeniedException", ""},
    {ThrottlingException, "ThrottlingException", ""},
  )

  # The details of a task to update in a batch update operation.
  class BatchUpdateTaskItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the task to update.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID of the task to update.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID of the task to update.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The step ID of the task to update.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The task ID of the task to update.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The run status with which to start the task.
    member target_run_status : (AWS::Deadline::TaskTargetRunStatus | ::String), "targetRunStatus", converter: AWS::Deadline::Converters::TaskTargetRunStatus, required: true

    define_shape_methods
  end

  class BatchUpdateTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The list of tasks to update. You can specify up to 100 tasks per
    # request.
    member tasks : ::Array(AWS::Deadline::BatchUpdateTaskItem), "tasks", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class BatchUpdateTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of errors for tasks that could not be updated.
    member errors : ::Array(AWS::Deadline::BatchUpdateTaskError), "errors", required: true

    define_shape_methods
  end

  # The budget action to add.
  class BudgetActionToAdd
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of budget action to add.
    member type_ : (AWS::Deadline::BudgetActionType | ::String), "type", converter: AWS::Deadline::Converters::BudgetActionType, required: true

    # **Required.**
    # The percentage threshold for the budget action to add.
    member threshold_percentage : ::Float32, "thresholdPercentage", converter: AWS::JSON::Float32Converter, required: true

    # A description for the budget action to add.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", threshold_percentage="
      @threshold_percentage.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The budget action to remove.
  class BudgetActionToRemove
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of budget action to remove.
    member type_ : (AWS::Deadline::BudgetActionType | ::String), "type", converter: AWS::Deadline::Converters::BudgetActionType, required: true

    # **Required.**
    # The percentage threshold for the budget action to remove.
    member threshold_percentage : ::Float32, "thresholdPercentage", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::BudgetActionType, BudgetActionType,
    {StopSchedulingAndCompleteTasks, "STOP_SCHEDULING_AND_COMPLETE_TASKS", ""},
    {StopSchedulingAndCancelTasks, "STOP_SCHEDULING_AND_CANCEL_TASKS", ""},
  )

  # The start and end time of the budget.
  module BudgetSchedule
    module Readers
      define_variant_readers(
        {as_fixed, Variants::Fixed, AWS::Deadline::FixedBudgetSchedule},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The fixed start and end time of the budget's schedule.
      class Fixed
        getter value : AWS::Deadline::FixedBudgetSchedule

        def initialize(@value : AWS::Deadline::FixedBudgetSchedule)
        end

        include Readers
        override_variant_reader(as_fixed, AWS::Deadline::FixedBudgetSchedule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::FixedBudgetSchedule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Fixed | Unknown

    define_variant_factories(
      {fixed, Fixed, AWS::Deadline::FixedBudgetSchedule},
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
                 when "fixed" then Variants::Fixed.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "BudgetSchedule",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BudgetSchedule",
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
              in Variants::Fixed then "fixed"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::BudgetSchedule::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::BudgetSchedule.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::BudgetSchedule.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::BudgetSchedule.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::BudgetSchedule.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::BudgetStatus, BudgetStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # The budget summary.
  class BudgetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The budget ID.
    member budget_id : ::String, "budgetId", required: true

    # **Required.**
    # The resource used to track expenditure in the budget.
    member usage_tracking_resource : AWS::Deadline::UsageTrackingResource::Type, "usageTrackingResource", converter: AWS::Deadline::UsageTrackingResource, required: true

    # **Required.**
    # The status of the budget.
    #
    # - `ACTIVE` - The budget is being evaluated.
    # - `INACTIVE` - The budget is inactive. This can include Expired,
    #   Canceled, or deleted Deleted statuses.
    member status : (AWS::Deadline::BudgetStatus | ::String), "status", converter: AWS::Deadline::Converters::BudgetStatus, required: true

    # **Required.**
    # The display name of the budget summary to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The approximate dollar limit of the budget.
    member approximate_dollar_limit : ::Float32, "approximateDollarLimit", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The consumed usage for the budget.
    member usages : AWS::Deadline::ConsumedUsages, "usages", required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # **Deprecated.** ListBudgets no longer supports description. Use
    # GetBudget if description is needed.
    #
    # The description of the budget summary.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " budget_id="
      @budget_id.inspect(io)
      io << ", usage_tracking_resource="
      @usage_tracking_resource.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", approximate_dollar_limit="
      @approximate_dollar_limit.inspect(io)
      io << ", usages="
      @usages.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::ComparisonOperator, ComparisonOperator,
    {Equal, "EQUAL", ""},
    {NotEqual, "NOT_EQUAL", ""},
    {GreaterThanEqualTo, "GREATER_THAN_EQUAL_TO", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {LessThanEqualTo, "LESS_THAN_EQUAL_TO", ""},
    {LessThan, "LESS_THAN", ""},
    {AnyEquals, "ANY_EQUALS", ""},
    {AllNotEquals, "ALL_NOT_EQUALS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Deadline::CompletedStatus, CompletedStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Interrupted, "INTERRUPTED", ""},
    {Canceled, "CANCELED", ""},
    {NeverAttempted, "NEVER_ATTEMPTED", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # A description of the error.
    member reason : (AWS::Deadline::ConflictExceptionReason | ::String), "reason", converter: AWS::Deadline::Converters::ConflictExceptionReason

    # **Required.**
    # The identifier of the resource in use.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource in use.
    member resource_type : ::String, "resourceType"

    # Information about the resources in use when the exception was thrown.
    member context : ::Hash(::String, ::String), "context"

    define_shape_methods
  end

  # Your request has conflicting operations. This can occur if you're trying
  # to perform more than one operation on the same resource at the same
  # time.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::ConflictExceptionReason, ConflictExceptionReason,
    {ConflictException, "CONFLICT_EXCEPTION", ""},
    {ConcurrentModification, "CONCURRENT_MODIFICATION", ""},
    {ResourceAlreadyExists, "RESOURCE_ALREADY_EXISTS", ""},
    {ResourceInUse, "RESOURCE_IN_USE", ""},
    {StatusConflict, "STATUS_CONFLICT", ""},
  )

  # The consumed usage for the resource.
  class ConsumedUsages
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The amount of the budget consumed.
    member approximate_dollar_usage : ::Float32, "approximateDollarUsage", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  class CopyJobTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to copy.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID to copy.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID to copy.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The Amazon S3 bucket name and key where you would like to add a copy
    # of the job template.
    member target_s3_location : AWS::Deadline::S3Location, "targetS3Location", required: true

    define_shape_methods
  end

  class CopyJobTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format of the job template, either `JSON` or `YAML`.
    member template_type : (AWS::Deadline::JobTemplateType | ::String), "templateType", converter: AWS::Deadline::Converters::JobTemplateType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::CpuArchitectureType, CpuArchitectureType,
    {X8664, "x86_64", ""},
    {Arm64, "arm64", ""},
  )

  class CreateBudgetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to include in this budget.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The display name of the budget.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # The description of the budget.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The queue ID provided to this budget to track usage.
    member usage_tracking_resource : AWS::Deadline::UsageTrackingResource::Type, "usageTrackingResource", converter: AWS::Deadline::UsageTrackingResource, required: true

    # **Required.**
    # The dollar limit based on consumed usage.
    member approximate_dollar_limit : ::Float32, "approximateDollarLimit", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The budget actions to specify what happens when the budget runs out.
    member actions : ::Array(AWS::Deadline::BudgetActionToAdd), "actions", required: true

    # **Required.**
    # The schedule to associate with this budget.
    member schedule : AWS::Deadline::BudgetSchedule::Type, "schedule", converter: AWS::Deadline::BudgetSchedule, required: true

    # Each tag consists of a tag key and a tag value. Tag keys and values
    # are both required, but tag values can be empty strings.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", usage_tracking_resource="
      @usage_tracking_resource.inspect(io)
      io << ", approximate_dollar_limit="
      @approximate_dollar_limit.inspect(io)
      io << ", actions="
      io << "[REDACTED]"
      io << ", schedule="
      @schedule.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateBudgetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The budget ID.
    member budget_id : ::String, "budgetId", required: true

    define_shape_methods
  end

  class CreateFarmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The display name of the farm.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # The description of the farm.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # The ARN of the KMS key to use on the farm.
    member kms_key_arn : ::String, "kmsKeyArn"

    # A multiplier applied to the farm's calculated costs for usage data and
    # budget tracking. A value less than 1 represents a discount, a value
    # greater than 1 represents a premium, and a value of 1 represents no
    # adjustment. The default value is 1.
    member cost_scale_factor : ::Float32, "costScaleFactor", converter: AWS::JSON::Float32Converter

    # The tags to add to your farm. Each tag consists of a tag key and a tag
    # value. Tag keys and values are both required, but tag values can be
    # empty strings.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", cost_scale_factor="
      @cost_scale_factor.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateFarmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID.
    member farm_id : ::String, "farmId", required: true

    define_shape_methods
  end

  class CreateFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm to connect to the fleet.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The display name of the fleet.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # The description of the fleet.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # **Required.**
    # The IAM role ARN for the role that the fleet's workers will use.
    member role_arn : ::String, "roleArn", required: true

    # The minimum number of workers for the fleet.
    member min_worker_count : ::Int32, "minWorkerCount"

    # **Required.**
    # The maximum number of workers for the fleet.
    #
    # Deadline Cloud limits the number of workers to less than or equal to
    # the fleet's maximum worker count. The service maintains eventual
    # consistency for the worker count. If you make multiple rapid calls to
    # `CreateWorker` before the field updates, you might exceed your fleet's
    # maximum worker count. For example, if your `maxWorkerCount` is 10 and
    # you currently have 9 workers, making two quick `CreateWorker` calls
    # might successfully create 2 workers instead of 1, resulting in 11
    # total workers.
    member max_worker_count : ::Int32, "maxWorkerCount", required: true

    # **Required.**
    # The configuration settings for the fleet. Customer managed fleets are
    # self-managed. Service managed Amazon EC2 fleets are managed by
    # Deadline Cloud.
    member configuration : AWS::Deadline::FleetConfiguration::Type, "configuration", converter: AWS::Deadline::FleetConfiguration, required: true

    # Each tag consists of a tag key and a tag value. Tag keys and values
    # are both required, but tag values can be empty strings.
    member tags : ::Hash(::String, ::String), "tags"

    # Provides a script that runs as a worker is starting up that you can
    # use to provide additional configuration for workers in your fleet.
    member host_configuration : AWS::Deadline::HostConfiguration, "hostConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", min_worker_count="
      @min_worker_count.inspect(io)
      io << ", max_worker_count="
      @max_worker_count.inspect(io)
      io << ", configuration="
      @configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", host_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fleet ID.
    member fleet_id : ::String, "fleetId", required: true

    define_shape_methods
  end

  class CreateJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm to connect to the job.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The ID of the queue that the job is submitted to.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # The job template to use for this job.
    member template : ::String, "template"

    # The file type for the job template.
    member template_type : (AWS::Deadline::JobTemplateType | ::String), "templateType", converter: AWS::Deadline::Converters::JobTemplateType

    # **Required.**
    # The priority of the job. The highest priority (first scheduled) is
    # 100. When two jobs have the same priority, the oldest job is scheduled
    # first.
    member priority : ::Int32, "priority", required: true

    # The parameters for the job.
    member parameters : ::Hash(::String, AWS::Deadline::JobParameter::Type), "parameters", converter: AWS::Deadline::JobParameter::JSONHashValueConverter

    # The attachments for the job. Attach files required for the job to run
    # to a render job.
    member attachments : AWS::Deadline::Attachments, "attachments"

    # The storage profile ID for the storage profile to connect to the job.
    member storage_profile_id : ::String, "storageProfileId"

    # The initial job status when it is created. Jobs that are created with
    # a `SUSPENDED` status will not run until manually requeued.
    member target_task_run_status : (AWS::Deadline::CreateJobTargetTaskRunStatus | ::String), "targetTaskRunStatus", converter: AWS::Deadline::Converters::CreateJobTargetTaskRunStatus

    # The number of task failures before the job stops running and is marked
    # as `FAILED`.
    member max_failed_tasks_count : ::Int32, "maxFailedTasksCount"

    # The maximum number of retries for each task.
    member max_retries_per_task : ::Int32, "maxRetriesPerTask"

    # The maximum number of worker hosts that can concurrently process a
    # job. When the `maxWorkerCount` is reached, no more workers will be
    # assigned to process the job, even if the fleets assigned to the job's
    # queue has available workers.
    #
    # You can't set the `maxWorkerCount` to 0. If you set it to -1, there is
    # no maximum number of workers.
    #
    # If you don't specify the `maxWorkerCount`, Deadline Cloud won't
    # throttle the number of workers used to process the job.
    member max_worker_count : ::Int32, "maxWorkerCount"

    # The job ID for the source job.
    member source_job_id : ::String, "sourceJobId"

    # A custom name to override the job name derived from the job template.
    member name_override : ::String, "nameOverride"

    # A custom description to override the job description derived from the
    # job template.
    member description_override : ::String, "descriptionOverride"

    # The tags to add to your job. Each tag consists of a tag key and a tag
    # value. Tag keys and values are both required, but tag values can be
    # empty strings.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", template="
      io << "[REDACTED]"
      io << ", template_type="
      @template_type.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", attachments="
      io << "[REDACTED]"
      io << ", storage_profile_id="
      @storage_profile_id.inspect(io)
      io << ", target_task_run_status="
      @target_task_run_status.inspect(io)
      io << ", max_failed_tasks_count="
      @max_failed_tasks_count.inspect(io)
      io << ", max_retries_per_task="
      @max_retries_per_task.inspect(io)
      io << ", max_worker_count="
      @max_worker_count.inspect(io)
      io << ", source_job_id="
      @source_job_id.inspect(io)
      io << ", name_override="
      @name_override.inspect(io)
      io << ", description_override="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::CreateJobTargetTaskRunStatus, CreateJobTargetTaskRunStatus,
    {Ready, "READY", ""},
    {Suspended, "SUSPENDED", ""},
  )

  class CreateLicenseEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The VPC (virtual private cloud) ID to use with the license endpoint.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The subnet IDs.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The security group IDs.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # Each tag consists of a tag key and a tag value. Tag keys and values
    # are both required, but tag values can be empty strings.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateLicenseEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The license endpoint ID.
    member license_endpoint_id : ::String, "licenseEndpointId", required: true

    define_shape_methods
  end

  class CreateLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm that contains the limit.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The display name of the limit.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The value that you specify as the `name` in the `amounts` field of the
    # `hostRequirements` in a step of a job template to declare the limit
    # requirement.
    member amount_requirement_name : ::String, "amountRequirementName", required: true

    # **Required.**
    # The maximum number of resources constrained by this limit. When all of
    # the resources are in use, steps that require the limit won't be
    # scheduled until the resource is available.
    #
    # The `maxCount` must not be 0. If the value is -1, there is no
    # restriction on the number of resources that can be acquired for this
    # limit.
    member max_count : ::Int32, "maxCount", required: true

    # A description of the limit. A description helps you identify the
    # purpose of the limit.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", amount_requirement_name="
      @amount_requirement_name.inspect(io)
      io << ", max_count="
      @max_count.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the limit. Use this identifier in other
    # operations, such as `CreateQueueLimitAssociation` and `DeleteLimit`.
    member limit_id : ::String, "limitId", required: true

    define_shape_methods
  end

  class CreateMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The name that you give the monitor that is displayed in the Deadline
    # Cloud console.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The Amazon Resource Name of the IAM Identity Center instance that
    # authenticates monitor users.
    member identity_center_instance_arn : ::String, "identityCenterInstanceArn", required: true

    # The Region where IAM Identity Center is enabled. Required when IAM
    # Identity Center is in a different Region than the monitor.
    member identity_center_region : ::String, "identityCenterRegion"

    # **Required.**
    # The subdomain to use when creating the monitor URL. The full URL of
    # the monitor is subdomain.Region.deadlinecloud.amazonaws.com.
    member subdomain : ::String, "subdomain", required: true

    # **Required.**
    # The Amazon Resource Name of the IAM role that the monitor uses to
    # connect to Deadline Cloud. Every user that signs in to the monitor
    # using IAM Identity Center uses this role to access Deadline Cloud
    # resources.
    member role_arn : ::String, "roleArn", required: true

    # The tags to add to your monitor. Each tag consists of a tag key and a
    # tag value. Tag keys and values are both required, but tag values can
    # be empty strings.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the monitor.
    member monitor_id : ::String, "monitorId", required: true

    # **Required.**
    # The Amazon Resource Name that IAM Identity Center assigns to the
    # monitor.
    member identity_center_application_arn : ::String, "identityCenterApplicationArn", required: true

    define_shape_methods
  end

  class CreateQueueEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm to connect to the environment.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID to connect the queue and environment.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # Sets the priority of the environments in the queue from 0 to 10,000,
    # where 0 is the highest priority (activated first and deactivated
    # last). If two environments share the same priority value, the
    # environment created first takes higher priority.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The template's file type, `JSON` or `YAML`.
    member template_type : (AWS::Deadline::EnvironmentTemplateType | ::String), "templateType", converter: AWS::Deadline::Converters::EnvironmentTemplateType, required: true

    # **Required.**
    # The environment template to use in the queue.
    member template : ::String, "template", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", template_type="
      @template_type.inspect(io)
      io << ", template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateQueueEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The queue environment ID.
    member queue_environment_id : ::String, "queueEnvironmentId", required: true

    define_shape_methods
  end

  class CreateQueueFleetAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the farm that the queue and fleet belong to.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The fleet ID.
    member fleet_id : ::String, "fleetId", required: true

    define_shape_methods
  end

  class CreateQueueFleetAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateQueueLimitAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the farm that contains the queue and limit to
    # associate.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The unique identifier of the queue to associate with the limit.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The unique identifier of the limit to associate with the queue.
    member limit_id : ::String, "limitId", required: true

    define_shape_methods
  end

  class CreateQueueLimitAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm to connect to the queue.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The display name of the queue.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # The description of the queue.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # The default action to take on a queue if a budget isn't configured.
    member default_budget_action : (AWS::Deadline::DefaultQueueBudgetAction | ::String), "defaultBudgetAction", converter: AWS::Deadline::Converters::DefaultQueueBudgetAction

    # The job attachment settings for the queue. These are the Amazon S3
    # bucket name and the Amazon S3 prefix.
    member job_attachment_settings : AWS::Deadline::JobAttachmentSettings, "jobAttachmentSettings"

    # The IAM role ARN that workers will use while running jobs for this
    # queue.
    member role_arn : ::String, "roleArn"

    # The jobs in the queue run as the specified POSIX user.
    member job_run_as_user : AWS::Deadline::JobRunAsUser, "jobRunAsUser"

    # The file system location name to include in the queue.
    member required_file_system_location_names : ::Array(::String), "requiredFileSystemLocationNames"

    # The storage profile IDs to include in the queue.
    member allowed_storage_profile_ids : ::Array(::String), "allowedStorageProfileIds"

    # Each tag consists of a tag key and a tag value. Tag keys and values
    # are both required, but tag values can be empty strings.
    member tags : ::Hash(::String, ::String), "tags"

    # The scheduling configuration for the queue. This configuration
    # determines how workers are assigned to jobs in the queue.
    #
    # If not specified, the queue defaults to the `priorityFifo` scheduling
    # configuration.
    member scheduling_configuration : AWS::Deadline::SchedulingConfiguration::Type, "schedulingConfiguration", converter: AWS::Deadline::SchedulingConfiguration

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", default_budget_action="
      @default_budget_action.inspect(io)
      io << ", job_attachment_settings="
      @job_attachment_settings.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", job_run_as_user="
      @job_run_as_user.inspect(io)
      io << ", required_file_system_location_names="
      @required_file_system_location_names.inspect(io)
      io << ", allowed_storage_profile_ids="
      @allowed_storage_profile_ids.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", scheduling_configuration="
      @scheduling_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The queue ID.
    member queue_id : ::String, "queueId", required: true

    define_shape_methods
  end

  class CreateStorageProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm to connect to the storage profile.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The display name of the storage profile.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The type of operating system (OS) for the storage profile.
    member os_family : (AWS::Deadline::StorageProfileOperatingSystemFamily | ::String), "osFamily", converter: AWS::Deadline::Converters::StorageProfileOperatingSystemFamily, required: true

    # File system paths to include in the storage profile.
    member file_system_locations : ::Array(AWS::Deadline::FileSystemLocation), "fileSystemLocations"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", os_family="
      @os_family.inspect(io)
      io << ", file_system_locations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateStorageProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The storage profile ID.
    member storage_profile_id : ::String, "storageProfileId", required: true

    define_shape_methods
  end

  class CreateWorkerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm to connect to the worker.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID to connect to the worker.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # The IP address and host name of the worker.
    member host_properties : AWS::Deadline::HostPropertiesRequest, "hostProperties"

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # Each tag consists of a tag key and a tag value. Tag keys and values
    # are both required, but tag values can be empty strings.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateWorkerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The worker ID.
    member worker_id : ::String, "workerId", required: true

    define_shape_methods
  end

  # The auto scaling configuration settings for a customer managed fleet.
  class CustomerManagedAutoScalingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of idle workers maintained and ready to process incoming
    # tasks. The default is 0.
    member standby_worker_count : ::Int32, "standbyWorkerCount"

    # The number of seconds that a worker can remain idle before it is shut
    # down. The default is 300 seconds (5 minutes).
    member worker_idle_duration_seconds : ::Int32, "workerIdleDurationSeconds", default: 300

    # The number of workers that can be added per minute to the fleet. The
    # default is 10 workers per minute.
    member scale_out_workers_per_minute : ::Int32, "scaleOutWorkersPerMinute"

    define_shape_methods
  end

  # The configuration details for a customer managed fleet.
  class CustomerManagedFleetConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Auto Scaling mode for the customer managed fleet.
    member mode : (AWS::Deadline::AutoScalingMode | ::String), "mode", converter: AWS::Deadline::Converters::AutoScalingMode, required: true

    # **Required.**
    # The worker capabilities for the customer managed fleet.
    member worker_capabilities : AWS::Deadline::CustomerManagedWorkerCapabilities, "workerCapabilities", required: true

    # The auto scaling configuration settings for the customer managed
    # fleet.
    member auto_scaling_configuration : AWS::Deadline::CustomerManagedAutoScalingConfiguration, "autoScalingConfiguration"

    # The storage profile ID for the customer managed fleet.
    member storage_profile_id : ::String, "storageProfileId"

    # The tag propagation mode for the customer managed fleet.
    member tag_propagation_mode : (AWS::Deadline::TagPropagationMode | ::String), "tagPropagationMode", converter: AWS::Deadline::Converters::TagPropagationMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::CustomerManagedFleetOperatingSystemFamily, CustomerManagedFleetOperatingSystemFamily,
    {Windows, "WINDOWS", ""},
    {Linux, "LINUX", ""},
    {Macos, "MACOS", ""},
  )

  # The worker capabilities for a customer managed workflow.
  class CustomerManagedWorkerCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The vCPU count for the customer manged worker capabilities.
    member v_cpu_count : AWS::Deadline::VCpuCountRange, "vCpuCount", required: true

    # **Required.**
    # The memory (MiB).
    member memory_mi_b : AWS::Deadline::MemoryMiBRange, "memoryMiB", required: true

    # **Required.**
    # The operating system (OS) family.
    member os_family : (AWS::Deadline::CustomerManagedFleetOperatingSystemFamily | ::String), "osFamily", converter: AWS::Deadline::Converters::CustomerManagedFleetOperatingSystemFamily, required: true

    # **Required.**
    # The CPU architecture type for the customer managed worker
    # capabilities.
    member cpu_architecture_type : (AWS::Deadline::CpuArchitectureType | ::String), "cpuArchitectureType", converter: AWS::Deadline::Converters::CpuArchitectureType, required: true

    # The accelerator types for the customer managed worker capabilities.
    member accelerator_types : ::Array((AWS::Deadline::AcceleratorType | ::String)), "acceleratorTypes", converter: ::JSON::ArrayConverter(AWS::Deadline::Converters::AcceleratorType)

    # The range of the accelerator.
    member accelerator_count : AWS::Deadline::AcceleratorCountRange, "acceleratorCount"

    # The total memory (MiB) for the customer managed worker capabilities.
    member accelerator_total_memory_mi_b : AWS::Deadline::AcceleratorTotalMemoryMiBRange, "acceleratorTotalMemoryMiB"

    # Custom requirement ranges for customer managed worker capabilities.
    member custom_amounts : ::Array(AWS::Deadline::FleetAmountCapability), "customAmounts"

    # Custom attributes for the customer manged worker capabilities.
    member custom_attributes : ::Array(AWS::Deadline::FleetAttributeCapability), "customAttributes"

    define_shape_methods
  end

  # The timestamp in date-time format.
  class DateTimeFilterExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the date-time field to filter on.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of comparison to use to filter the results. `NOT_EQUAL`,
    # `ANY_EQUALS`, and `ALL_NOT_EQUALS` aren't supported.
    member operator : (AWS::Deadline::ComparisonOperator | ::String), "operator", converter: AWS::Deadline::Converters::ComparisonOperator, required: true

    # **Required.**
    # The date and time.
    member date_time : ::Time, "dateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::DeadlinePrincipalType, DeadlinePrincipalType,
    {User, "USER", ""},
    {Group, "GROUP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Deadline::DefaultQueueBudgetAction, DefaultQueueBudgetAction,
    {None, "NONE", ""},
    {StopSchedulingAndCompleteTasks, "STOP_SCHEDULING_AND_COMPLETE_TASKS", ""},
    {StopSchedulingAndCancelTasks, "STOP_SCHEDULING_AND_CANCEL_TASKS", ""},
  )

  class DeleteBudgetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm to remove from the budget.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The budget ID of the budget to delete.
    member budget_id : ::String, "budgetId", ignore_serialize: true, required: true, http: {location: :label, wire: "budgetId"}

    define_shape_methods
  end

  class DeleteBudgetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFarmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm to delete.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    define_shape_methods
  end

  class DeleteFarmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm to remove from the fleet.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID of the fleet to delete.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLicenseEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The license endpoint ID of the license endpoint to delete.
    member license_endpoint_id : ::String, "licenseEndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "licenseEndpointId"}

    define_shape_methods
  end

  class DeleteLicenseEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the farm that contains the limit to delete.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The unique identifier of the limit to delete.
    member limit_id : ::String, "limitId", ignore_serialize: true, required: true, http: {location: :label, wire: "limitId"}

    define_shape_methods
  end

  class DeleteLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMeteredProductRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the license endpoint from which to remove the metered
    # product.
    member license_endpoint_id : ::String, "licenseEndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "licenseEndpointId"}

    # **Required.**
    # The product ID to remove from the license endpoint.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    define_shape_methods
  end

  class DeleteMeteredProductResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the monitor to delete. This ID is returned by
    # the `CreateMonitor` operation, and is included in the response to the
    # `GetMonitor` operation.
    member monitor_id : ::String, "monitorId", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorId"}

    define_shape_methods
  end

  class DeleteMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteQueueEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm from which to remove the queue environment.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID of the queue environment to delete.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The queue environment ID of the queue environment to delete.
    member queue_environment_id : ::String, "queueEnvironmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueEnvironmentId"}

    define_shape_methods
  end

  class DeleteQueueEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteQueueFleetAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm that holds the queue-fleet association.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID of the queue-fleet association.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The fleet ID of the queue-fleet association.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    define_shape_methods
  end

  class DeleteQueueFleetAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteQueueLimitAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the farm that contains the queue and limit to
    # disassociate.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The unique identifier of the queue to disassociate.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The unique identifier of the limit to disassociate.
    member limit_id : ::String, "limitId", ignore_serialize: true, required: true, http: {location: :label, wire: "limitId"}

    define_shape_methods
  end

  class DeleteQueueLimitAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the farm from which to remove the queue.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID of the queue to delete.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    define_shape_methods
  end

  class DeleteQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteStorageProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm from which to remove the storage profile.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The storage profile ID of the storage profile to delete.
    member storage_profile_id : ::String, "storageProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "storageProfileId"}

    define_shape_methods
  end

  class DeleteStorageProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteVolumeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm that contains the fleet.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID of the fleet that contains the volume.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # The volume ID of the volume to delete.
    member volume_id : ::String, "volumeId", ignore_serialize: true, required: true, http: {location: :label, wire: "volumeId"}

    define_shape_methods
  end

  class DeleteVolumeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWorkerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the worker to delete.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID of the worker to delete.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # The worker ID of the worker to delete.
    member worker_id : ::String, "workerId", ignore_serialize: true, required: true, http: {location: :label, wire: "workerId"}

    define_shape_methods
  end

  class DeleteWorkerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::DependencyConsumerResolutionStatus, DependencyConsumerResolutionStatus,
    {Resolved, "RESOLVED", ""},
    {Unresolved, "UNRESOLVED", ""},
  )

  # The number of dependencies for the consumer.
  class DependencyCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of resolved dependencies.
    member dependencies_resolved : ::Int32, "dependenciesResolved", required: true

    # **Required.**
    # The number of unresolved dependencies.
    member dependencies_unresolved : ::Int32, "dependenciesUnresolved", required: true

    # **Required.**
    # The number of consumers resolved.
    member consumers_resolved : ::Int32, "consumersResolved", required: true

    # **Required.**
    # The number of unresolved consumers.
    member consumers_unresolved : ::Int32, "consumersUnresolved", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::DesiredWorkerStatus, DesiredWorkerStatus,
    {Stopped, "STOPPED", ""},
  )

  class DisassociateMemberFromFarmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm to disassociate from the member.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # A member's principal ID to disassociate from a farm.
    member principal_id : ::String, "principalId", ignore_serialize: true, required: true, http: {location: :label, wire: "principalId"}

    define_shape_methods
  end

  class DisassociateMemberFromFarmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateMemberFromFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the fleet to disassociate a member from.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID of the fleet to from which to disassociate a member.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # A member's principal ID to disassociate from a fleet.
    member principal_id : ::String, "principalId", ignore_serialize: true, required: true, http: {location: :label, wire: "principalId"}

    define_shape_methods
  end

  class DisassociateMemberFromFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateMemberFromJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the job to disassociate from the member.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID connected to a job for which you're disassociating a
    # member.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID to disassociate from a member in a job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # A member's principal ID to disassociate from a job.
    member principal_id : ::String, "principalId", ignore_serialize: true, required: true, http: {location: :label, wire: "principalId"}

    define_shape_methods
  end

  class DisassociateMemberFromJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateMemberFromQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the queue to disassociate from a member.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID of the queue in which you're disassociating from a
    # member.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # A member's principal ID to disassociate from a queue.
    member principal_id : ::String, "principalId", ignore_serialize: true, required: true, http: {location: :label, wire: "principalId"}

    define_shape_methods
  end

  class DisassociateMemberFromQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The EBS volume type.
  ::AWS::Core.define_aws_enum(::AWS::Deadline::EbsVolumeType, EbsVolumeType,
    {Gp3, "gp3", ""},
  )

  # Specifies the EBS volume.
  class Ec2EbsVolume
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The EBS volume size in GiB.
    member size_gi_b : ::Int32, "sizeGiB", default: 250

    # The IOPS per volume.
    member iops : ::Int32, "iops", default: 3000

    # The throughput per volume in MiB.
    member throughput_mi_b : ::Int32, "throughputMiB", default: 125

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::Ec2MarketType, Ec2MarketType,
    {OnDemand, "on-demand", ""},
    {Spot, "spot", ""},
    {WaitAndSave, "wait-and-save", ""},
  )

  # The details of a specified environment.
  class EnvironmentDetailsEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The environment ID.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The schema version in the environment.
    member schema_version : ::String, "schemaVersion", required: true

    # **Required.**
    # The template used for the environment.
    member template : ::AWS::Document, "template", required: true

    # The Open Job Description extensions that the environment uses. This
    # value is used by the worker agent.
    member extensions : ::Array(::String), "extensions"

    # The resolved symbol table for the environment's expressions,
    # serialized as JSON. This value is used by the worker agent.
    member resolved_symbol_table : ::String, "resolvedSymbolTable"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", schema_version="
      @schema_version.inspect(io)
      io << ", template="
      io << "[REDACTED]"
      io << ", extensions="
      @extensions.inspect(io)
      io << ", resolved_symbol_table="
      @resolved_symbol_table.inspect(io)
      io << ">"
    end
  end

  # The error details for the environment.
  class EnvironmentDetailsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The environment ID.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Deadline::JobEntityErrorCode | ::String), "code", converter: AWS::Deadline::Converters::JobEntityErrorCode, required: true

    # **Required.**
    # The error message detailing the error's cause.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The IDs of the job and environment.
  class EnvironmentDetailsIdentifiers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The environment ID.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  # The environment ID to use to enter a session action.
  class EnvironmentEnterSessionActionDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment ID.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  # Defines the environment a session action enters in.
  class EnvironmentEnterSessionActionDefinitionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment ID.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  # Defines the environment a session action exits from.
  class EnvironmentExitSessionActionDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment ID.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  # A summary of the environment details for which a session action to
  # exits.
  class EnvironmentExitSessionActionDefinitionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment ID.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::EnvironmentTemplateType, EnvironmentTemplateType,
    {Json, "JSON", ""},
    {Yaml, "YAML", ""},
  )

  # The member of a farm.
  class FarmMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the farm member.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The principal ID of the farm member.
    member principal_id : ::String, "principalId", required: true

    # **Required.**
    # The principal type of the farm member.
    member principal_type : (AWS::Deadline::DeadlinePrincipalType | ::String), "principalType", converter: AWS::Deadline::Converters::DeadlinePrincipalType, required: true

    # **Required.**
    # The identity store ID of the farm member.
    member identity_store_id : ::String, "identityStoreId", required: true

    # **Required.**
    # The farm member's membership level.
    member membership_level : (AWS::Deadline::MembershipLevel | ::String), "membershipLevel", converter: AWS::Deadline::Converters::MembershipLevel, required: true

    define_shape_methods
  end

  # The summary of details for a farm.
  class FarmSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The display name of the farm.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # The ARN for the KMS key.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  # The field sorting order and name of the field.
  class FieldSortExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sort order for the field.
    member sort_order : (AWS::Deadline::SortOrder | ::String), "sortOrder", converter: AWS::Deadline::Converters::SortOrder, required: true

    # **Required.**
    # The name of the field.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The details of the file system location for the resource.
  class FileSystemLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location name.
    member name : ::String, "name", required: true

    # **Required.**
    # The file path.
    member path : ::String, "path", required: true

    # **Required.**
    # The type of file.
    member type_ : (AWS::Deadline::FileSystemLocationType | ::String), "type", converter: AWS::Deadline::Converters::FileSystemLocationType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", path="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::FileSystemLocationType, FileSystemLocationType,
    {Shared, "SHARED", ""},
    {Local, "LOCAL", ""},
  )

  # The details of a fixed budget schedule.
  class FixedBudgetSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # When the budget starts.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the budget ends.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The fleet amount and attribute capabilities.
  class FleetAmountCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the fleet capability.
    member name : ::String, "name", required: true

    # **Required.**
    # The minimum amount of fleet worker capability.
    member min : ::Float32, "min", converter: AWS::JSON::Float32Converter, required: true

    # The maximum amount of the fleet worker capability.
    member max : ::Float32, "max", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Defines the fleet's capability name, minimum, and maximum.
  class FleetAttributeCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the fleet attribute capability for the worker.
    member name : ::String, "name", required: true

    # **Required.**
    # The number of fleet attribute capabilities.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # The amounts and attributes of fleets.
  class FleetCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amount capabilities of the fleet.
    member amounts : ::Array(AWS::Deadline::FleetAmountCapability), "amounts"

    # Attribute capabilities of the fleet.
    member attributes : ::Array(AWS::Deadline::FleetAttributeCapability), "attributes"

    define_shape_methods
  end

  # Fleet configuration details.
  module FleetConfiguration
    module Readers
      define_variant_readers(
        {as_customer_managed, Variants::CustomerManaged, AWS::Deadline::CustomerManagedFleetConfiguration},
        {as_service_managed_ec2, Variants::ServiceManagedEc2, AWS::Deadline::ServiceManagedEc2FleetConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The customer managed fleets within a fleet configuration.
      class CustomerManaged
        getter value : AWS::Deadline::CustomerManagedFleetConfiguration

        def initialize(@value : AWS::Deadline::CustomerManagedFleetConfiguration)
        end

        include Readers
        override_variant_reader(as_customer_managed, AWS::Deadline::CustomerManagedFleetConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::CustomerManagedFleetConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The service managed Amazon EC2 instances for a fleet configuration.
      class ServiceManagedEc2
        getter value : AWS::Deadline::ServiceManagedEc2FleetConfiguration

        def initialize(@value : AWS::Deadline::ServiceManagedEc2FleetConfiguration)
        end

        include Readers
        override_variant_reader(as_service_managed_ec2, AWS::Deadline::ServiceManagedEc2FleetConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::ServiceManagedEc2FleetConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CustomerManaged | Variants::ServiceManagedEc2 | Unknown

    define_variant_factories(
      {customer_managed, CustomerManaged, AWS::Deadline::CustomerManagedFleetConfiguration},
      {service_managed_ec2, ServiceManagedEc2, AWS::Deadline::ServiceManagedEc2FleetConfiguration},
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
                 when "customerManaged"   then Variants::CustomerManaged.new(pull)
                 when "serviceManagedEc2" then Variants::ServiceManagedEc2.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FleetConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FleetConfiguration",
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
              in Variants::CustomerManaged   then "customerManaged"
              in Variants::ServiceManagedEc2 then "serviceManagedEc2"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::FleetConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::FleetConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::FleetConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::FleetConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::FleetConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The fleet member.
  class FleetMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The fleet ID.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The principal ID of the fleet member.
    member principal_id : ::String, "principalId", required: true

    # **Required.**
    # The principal type of the fleet member.
    member principal_type : (AWS::Deadline::DeadlinePrincipalType | ::String), "principalType", converter: AWS::Deadline::Converters::DeadlinePrincipalType, required: true

    # **Required.**
    # The identity store ID.
    member identity_store_id : ::String, "identityStoreId", required: true

    # **Required.**
    # The fleet member's membership level.
    member membership_level : (AWS::Deadline::MembershipLevel | ::String), "membershipLevel", converter: AWS::Deadline::Converters::MembershipLevel, required: true

    define_shape_methods
  end

  # Software that the service installs on worker hosts in a service-managed
  # fleet.
  class FleetSoftwareAddOn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the software add-on. The supported value is `docker`.
    member name : (AWS::Deadline::FleetSoftwareAddOnName | ::String), "name", converter: AWS::Deadline::Converters::FleetSoftwareAddOnName, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::FleetSoftwareAddOnName, FleetSoftwareAddOnName,
    {Docker, "docker", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Deadline::FleetStatus, FleetStatus,
    {Active, "ACTIVE", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Suspended, "SUSPENDED", ""},
  )

  # The details of a fleet.
  class FleetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fleet ID.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The farm ID.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The display name of the fleet summary to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The status of the fleet.
    member status : (AWS::Deadline::FleetStatus | ::String), "status", converter: AWS::Deadline::Converters::FleetStatus, required: true

    # **Required.**
    # The number of workers in the fleet summary.
    member worker_count : ::Int32, "workerCount", required: true

    # **Required.**
    # The minimum number of workers in the fleet.
    member min_worker_count : ::Int32, "minWorkerCount", required: true

    # **Required.**
    # The maximum number of workers specified in the fleet.
    member max_worker_count : ::Int32, "maxWorkerCount", required: true

    # **Required.**
    # The configuration details for the fleet.
    member configuration : AWS::Deadline::FleetConfiguration::Type, "configuration", converter: AWS::Deadline::FleetConfiguration, required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # A message that communicates a suspended status of the fleet.
    member status_message : ::String, "statusMessage"

    # The Auto Scaling status of a fleet.
    member auto_scaling_status : (AWS::Deadline::AutoScalingStatus | ::String), "autoScalingStatus", converter: AWS::Deadline::Converters::AutoScalingStatus

    # The target number of workers in a fleet.
    member target_worker_count : ::Int32, "targetWorkerCount"

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  class GetBudgetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm connected to the budget.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The budget ID.
    member budget_id : ::String, "budgetId", ignore_serialize: true, required: true, http: {location: :label, wire: "budgetId"}

    define_shape_methods
  end

  class GetBudgetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The budget ID.
    member budget_id : ::String, "budgetId", required: true

    # **Required.**
    # The resource that the budget is tracking usage for.
    member usage_tracking_resource : AWS::Deadline::UsageTrackingResource::Type, "usageTrackingResource", converter: AWS::Deadline::UsageTrackingResource, required: true

    # **Required.**
    # The status of the budget.
    #
    # - `ACTIVE` - Get a budget being evaluated.
    # - `INACTIVE` - Get an inactive budget. This can include expired,
    #   canceled, or deleted statuses.
    member status : (AWS::Deadline::BudgetStatus | ::String), "status", converter: AWS::Deadline::Converters::BudgetStatus, required: true

    # **Required.**
    # The display name of the budget.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The consumed usage limit for the budget.
    member approximate_dollar_limit : ::Float32, "approximateDollarLimit", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The usages of the budget.
    member usages : AWS::Deadline::ConsumedUsages, "usages", required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The budget actions for the budget.
    member actions : ::Array(AWS::Deadline::ResponseBudgetAction), "actions", required: true

    # **Required.**
    # The budget schedule.
    member schedule : AWS::Deadline::BudgetSchedule::Type, "schedule", converter: AWS::Deadline::BudgetSchedule, required: true

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The description of the budget.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # The date and time the queue stopped.
    member queue_stopped_at : ::Time, "queueStoppedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " budget_id="
      @budget_id.inspect(io)
      io << ", usage_tracking_resource="
      @usage_tracking_resource.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", approximate_dollar_limit="
      @approximate_dollar_limit.inspect(io)
      io << ", usages="
      @usages.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", actions="
      io << "[REDACTED]"
      io << ", schedule="
      @schedule.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", queue_stopped_at="
      @queue_stopped_at.inspect(io)
      io << ">"
    end
  end

  class GetFarmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    define_shape_methods
  end

  class GetFarmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID of the farm to get.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The display name of the farm.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # A multiplier applied to the farm's calculated costs for usage data and
    # budget tracking. A value less than 1 represents a discount, a value
    # greater than 1 represents a premium, and a value of 1 represents no
    # adjustment.
    member cost_scale_factor : ::Float32, "costScaleFactor", default: 1.0_f32, converter: AWS::JSON::Float32Converter, required: true

    # The ARN of the KMS key used on the farm.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The description of the farm.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", cost_scale_factor="
      @cost_scale_factor.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm in the fleet.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID of the fleet to get.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    define_shape_methods
  end

  class GetFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fleet ID.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The farm ID of the farm in the fleet.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The display name of the fleet.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The status of the fleet.
    member status : (AWS::Deadline::FleetStatus | ::String), "status", converter: AWS::Deadline::Converters::FleetStatus, required: true

    # **Required.**
    # The number of workers in the fleet.
    member worker_count : ::Int32, "workerCount", required: true

    # **Required.**
    # The minimum number of workers specified in the fleet.
    member min_worker_count : ::Int32, "minWorkerCount", required: true

    # **Required.**
    # The maximum number of workers specified in the fleet.
    member max_worker_count : ::Int32, "maxWorkerCount", required: true

    # **Required.**
    # The configuration setting for the fleet.
    member configuration : AWS::Deadline::FleetConfiguration::Type, "configuration", converter: AWS::Deadline::FleetConfiguration, required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The IAM role ARN.
    member role_arn : ::String, "roleArn", required: true

    # A message that communicates a suspended status of the fleet.
    member status_message : ::String, "statusMessage"

    # The Auto Scaling status of the fleet. Either `GROWING`, `STEADY`, or
    # `SHRINKING`.
    member auto_scaling_status : (AWS::Deadline::AutoScalingStatus | ::String), "autoScalingStatus", converter: AWS::Deadline::Converters::AutoScalingStatus

    # The number of target workers in the fleet.
    member target_worker_count : ::Int32, "targetWorkerCount"

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The description of the fleet.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # The script that runs as a worker is starting up that you can use to
    # provide additional configuration for workers in your fleet.
    member host_configuration : AWS::Deadline::HostConfiguration, "hostConfiguration"

    # Outlines what the fleet is capable of for minimums, maximums, and
    # naming, in addition to attribute names and values.
    member capabilities : AWS::Deadline::FleetCapabilities, "capabilities"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fleet_id="
      @fleet_id.inspect(io)
      io << ", farm_id="
      @farm_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", worker_count="
      @worker_count.inspect(io)
      io << ", min_worker_count="
      @min_worker_count.inspect(io)
      io << ", max_worker_count="
      @max_worker_count.inspect(io)
      io << ", configuration="
      @configuration.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", auto_scaling_status="
      @auto_scaling_status.inspect(io)
      io << ", target_worker_count="
      @target_worker_count.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", host_configuration="
      io << "[REDACTED]"
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ">"
    end
  end

  # The error for the job entity.
  module GetJobEntityError
    module Readers
      define_variant_readers(
        {as_job_details, Variants::JobDetails, AWS::Deadline::JobDetailsError},
        {as_job_attachment_details, Variants::JobAttachmentDetails, AWS::Deadline::JobAttachmentDetailsError},
        {as_step_details, Variants::StepDetails, AWS::Deadline::StepDetailsError},
        {as_environment_details, Variants::EnvironmentDetails, AWS::Deadline::EnvironmentDetailsError},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The job details for the failed job entity.
      class JobDetails
        getter value : AWS::Deadline::JobDetailsError

        def initialize(@value : AWS::Deadline::JobDetailsError)
        end

        include Readers
        override_variant_reader(as_job_details, AWS::Deadline::JobDetailsError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::JobDetailsError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The job attachment details for the failed job entity.
      class JobAttachmentDetails
        getter value : AWS::Deadline::JobAttachmentDetailsError

        def initialize(@value : AWS::Deadline::JobAttachmentDetailsError)
        end

        include Readers
        override_variant_reader(as_job_attachment_details, AWS::Deadline::JobAttachmentDetailsError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::JobAttachmentDetailsError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The step details for the failed job entity.
      class StepDetails
        getter value : AWS::Deadline::StepDetailsError

        def initialize(@value : AWS::Deadline::StepDetailsError)
        end

        include Readers
        override_variant_reader(as_step_details, AWS::Deadline::StepDetailsError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::StepDetailsError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The environment details for the failed job entity.
      class EnvironmentDetails
        getter value : AWS::Deadline::EnvironmentDetailsError

        def initialize(@value : AWS::Deadline::EnvironmentDetailsError)
        end

        include Readers
        override_variant_reader(as_environment_details, AWS::Deadline::EnvironmentDetailsError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::EnvironmentDetailsError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::JobDetails | Variants::JobAttachmentDetails | Variants::StepDetails | Variants::EnvironmentDetails | Unknown

    define_variant_factories(
      {job_details, JobDetails, AWS::Deadline::JobDetailsError},
      {job_attachment_details, JobAttachmentDetails, AWS::Deadline::JobAttachmentDetailsError},
      {step_details, StepDetails, AWS::Deadline::StepDetailsError},
      {environment_details, EnvironmentDetails, AWS::Deadline::EnvironmentDetailsError},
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
                 when "jobDetails"           then Variants::JobDetails.new(pull)
                 when "jobAttachmentDetails" then Variants::JobAttachmentDetails.new(pull)
                 when "stepDetails"          then Variants::StepDetails.new(pull)
                 when "environmentDetails"   then Variants::EnvironmentDetails.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GetJobEntityError",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GetJobEntityError",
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
              in Variants::JobDetails           then "jobDetails"
              in Variants::JobAttachmentDetails then "jobAttachmentDetails"
              in Variants::StepDetails          then "stepDetails"
              in Variants::EnvironmentDetails   then "environmentDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::GetJobEntityError::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::GetJobEntityError.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::GetJobEntityError.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::GetJobEntityError.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::GetJobEntityError.to_json(__v, json) } }
        end
      end
    end
  end

  class GetJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm in the job.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID associated with the job.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class GetJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The name of the job.
    member name : ::String, "name", required: true

    # **Required.**
    # The life cycle status for the job.
    member lifecycle_status : (AWS::Deadline::JobLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::JobLifecycleStatus, required: true

    # **Required.**
    # A message that communicates the status of the life cycle for the job.
    member lifecycle_status_message : ::String, "lifecycleStatusMessage", required: true

    # **Required.**
    # The job priority.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # The date and time the resource was updated. Task status changes don't
    # update this value.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The date and time the resource started running. Requeuing the job
    # doesn't change this value.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running. Returned only when the
    # job has finished.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The task run status for the job.
    member task_run_status : (AWS::Deadline::TaskRunStatus | ::String), "taskRunStatus", converter: AWS::Deadline::Converters::TaskRunStatus

    # The task status with which the job started.
    member target_task_run_status : (AWS::Deadline::JobTargetTaskRunStatus | ::String), "targetTaskRunStatus", converter: AWS::Deadline::Converters::JobTargetTaskRunStatus

    # The number of tasks running on the job.
    member task_run_status_counts : ::Hash((AWS::Deadline::TaskRunStatus | ::String), ::Int32), "taskRunStatusCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Deadline::TaskRunStatus, AWS::JSON::IdentityConverter(::Int32))

    # The total number of times tasks from the job failed and were retried.
    member task_failure_retry_count : ::Int32, "taskFailureRetryCount"

    # The storage profile ID associated with the job.
    member storage_profile_id : ::String, "storageProfileId"

    # The number of task failures before the job stops running and is marked
    # as `FAILED`.
    member max_failed_tasks_count : ::Int32, "maxFailedTasksCount"

    # The maximum number of retries per failed tasks.
    member max_retries_per_task : ::Int32, "maxRetriesPerTask"

    # The parameters for the job.
    member parameters : ::Hash(::String, AWS::Deadline::JobParameter::Type), "parameters", converter: AWS::Deadline::JobParameter::JSONHashValueConverter

    # The attachments for the job.
    member attachments : AWS::Deadline::Attachments, "attachments"

    # The description of the job.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # The maximum number of worker hosts that can concurrently process a
    # job. When the `maxWorkerCount` is reached, no more workers will be
    # assigned to process the job, even if the fleets assigned to the job's
    # queue has available workers.
    #
    # If you don't set the `maxWorkerCount` when you create a job, this
    # value is not returned in the response.
    member max_worker_count : ::Int32, "maxWorkerCount"

    # The job ID for the source job.
    member source_job_id : ::String, "sourceJobId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", lifecycle_status="
      @lifecycle_status.inspect(io)
      io << ", lifecycle_status_message="
      @lifecycle_status_message.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", task_run_status="
      @task_run_status.inspect(io)
      io << ", target_task_run_status="
      @target_task_run_status.inspect(io)
      io << ", task_run_status_counts="
      @task_run_status_counts.inspect(io)
      io << ", task_failure_retry_count="
      @task_failure_retry_count.inspect(io)
      io << ", storage_profile_id="
      @storage_profile_id.inspect(io)
      io << ", max_failed_tasks_count="
      @max_failed_tasks_count.inspect(io)
      io << ", max_retries_per_task="
      @max_retries_per_task.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", attachments="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", max_worker_count="
      @max_worker_count.inspect(io)
      io << ", source_job_id="
      @source_job_id.inspect(io)
      io << ">"
    end
  end

  class GetLicenseEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The license endpoint ID.
    member license_endpoint_id : ::String, "licenseEndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "licenseEndpointId"}

    define_shape_methods
  end

  class GetLicenseEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The license endpoint ID.
    member license_endpoint_id : ::String, "licenseEndpointId", required: true

    # **Required.**
    # The status of the license endpoint.
    member status : (AWS::Deadline::LicenseEndpointStatus | ::String), "status", converter: AWS::Deadline::Converters::LicenseEndpointStatus, required: true

    # **Required.**
    # The status message of the license endpoint.
    member status_message : ::String, "statusMessage", required: true

    # The VPC (virtual private cloud) ID associated with the license
    # endpoint.
    member vpc_id : ::String, "vpcId"

    # The DNS name.
    member dns_name : ::String, "dnsName"

    # The subnet IDs.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The security group IDs for the license endpoint.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    define_shape_methods
  end

  class GetLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the farm that contains the limit.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The unique identifier of the limit to return.
    member limit_id : ::String, "limitId", ignore_serialize: true, required: true, http: {location: :label, wire: "limitId"}

    define_shape_methods
  end

  class GetLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the farm that contains the limit.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The unique identifier of the limit.
    member limit_id : ::String, "limitId", required: true

    # **Required.**
    # The number of resources from the limit that are being used by jobs.
    # The result is delayed and may not be the count at the time that you
    # called the operation.
    member current_count : ::Int32, "currentCount", required: true

    # **Required.**
    # The Unix timestamp of the date and time that the limit was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user identifier of the person that created the limit.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The display name of the limit.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The value that you specify as the `name` in the `amounts` field of the
    # `hostRequirements` in a step of a job template to declare the limit
    # requirement.
    member amount_requirement_name : ::String, "amountRequirementName", required: true

    # **Required.**
    # The maximum number of resources constrained by this limit. When all of
    # the resources are in use, steps that require the limit won't be
    # scheduled until the resource is available.
    #
    # The `maxValue` must not be 0. If the value is -1, there is no
    # restriction on the number of resources that can be acquired for this
    # limit.
    member max_count : ::Int32, "maxCount", required: true

    # The Unix timestamp of the date and time that the limit was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user identifier of the person that last updated the limit.
    member updated_by : ::String, "updatedBy"

    # The description of the limit that helps identify what the limit is
    # used for.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", limit_id="
      @limit_id.inspect(io)
      io << ", current_count="
      @current_count.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", amount_requirement_name="
      @amount_requirement_name.inspect(io)
      io << ", max_count="
      @max_count.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the monitor. This ID is returned by the
    # `CreateMonitor` operation.
    member monitor_id : ::String, "monitorId", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorId"}

    define_shape_methods
  end

  class GetMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the monitor.
    member monitor_id : ::String, "monitorId", required: true

    # **Required.**
    # The name used to identify the monitor on the Deadline Cloud console.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The subdomain used for the monitor URL. The full URL of the monitor is
    # subdomain.Region.deadlinecloud.amazonaws.com.
    member subdomain : ::String, "subdomain", required: true

    # **Required.**
    # The complete URL of the monitor. The full URL of the monitor is
    # subdomain.Region.deadlinecloud.amazonaws.com.
    member url : ::String, "url", required: true

    # **Required.**
    # The Amazon Resource Name of the IAM role for the monitor. Users of the
    # monitor use this role to access Deadline Cloud resources.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The Amazon Resource Name of the IAM Identity Center instance
    # responsible for authenticating monitor users.
    member identity_center_instance_arn : ::String, "identityCenterInstanceArn", required: true

    # **Required.**
    # The Amazon Resource Name that the IAM Identity Center assigned to the
    # monitor when it was created.
    member identity_center_application_arn : ::String, "identityCenterApplicationArn", required: true

    # **Required.**
    # The UNIX timestamp of the date and time that the monitor was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user name of the person that created the monitor.
    member created_by : ::String, "createdBy", required: true

    # The Region where IAM Identity Center is enabled.
    member identity_center_region : ::String, "identityCenterRegion"

    # The UNIX timestamp of the last date and time that the monitor was
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user name of the person that last updated the monitor.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  class GetMonitorSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the monitor. This ID is returned by the
    # `CreateMonitor` operation, and is included in the response to the
    # `ListMonitors` operation.
    member monitor_id : ::String, "monitorId", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorId"}

    define_shape_methods
  end

  class GetMonitorSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The monitor settings as key-value pairs.
    member settings : ::Hash(::String, ::String), "settings", required: true

    define_shape_methods
  end

  class GetQueueEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the queue environment.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the queue environment.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The queue environment ID.
    member queue_environment_id : ::String, "queueEnvironmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueEnvironmentId"}

    define_shape_methods
  end

  class GetQueueEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The queue environment ID.
    member queue_environment_id : ::String, "queueEnvironmentId", required: true

    # **Required.**
    # The name of the queue environment.
    member name : ::String, "name", required: true

    # **Required.**
    # The priority of the queue environment.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The type of template for the queue environment.
    member template_type : (AWS::Deadline::EnvironmentTemplateType | ::String), "templateType", converter: AWS::Deadline::Converters::EnvironmentTemplateType, required: true

    # **Required.**
    # The template for the queue environment.
    member template : ::String, "template", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.>
    member created_by : ::String, "createdBy", required: true

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " queue_environment_id="
      @queue_environment_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", template_type="
      @template_type.inspect(io)
      io << ", template="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ">"
    end
  end

  class GetQueueFleetAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm that contains the queue-fleet association.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the queue-fleet association.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The fleet ID for the queue-fleet association.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    define_shape_methods
  end

  class GetQueueFleetAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The queue ID for the queue-fleet association.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The fleet ID for the queue-fleet association.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The status of the queue-fleet association.
    member status : (AWS::Deadline::QueueFleetAssociationStatus | ::String), "status", converter: AWS::Deadline::Converters::QueueFleetAssociationStatus, required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  class GetQueueLimitAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the farm that contains the associated queue
    # and limit.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The unique identifier of the queue associated with the limit.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The unique identifier of the limit associated with the queue.
    member limit_id : ::String, "limitId", ignore_serialize: true, required: true, http: {location: :label, wire: "limitId"}

    define_shape_methods
  end

  class GetQueueLimitAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the queue associated with the limit.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The unique identifier of the limit associated with the queue.
    member limit_id : ::String, "limitId", required: true

    # **Required.**
    # The current status of the limit.
    member status : (AWS::Deadline::QueueLimitAssociationStatus | ::String), "status", converter: AWS::Deadline::Converters::QueueLimitAssociationStatus, required: true

    # **Required.**
    # The Unix timestamp of the date and time that the association was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user identifier of the person that created the association.
    member created_by : ::String, "createdBy", required: true

    # The Unix timestamp of the date and time that the association was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user identifier of the person that last updated the association.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  class GetQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm in the queue.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the queue to retrieve.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    define_shape_methods
  end

  class GetQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID for the queue.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The display name of the queue.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The status of the queue.
    #
    # - `ACTIVE` - The queue is active.
    # - `SCHEDULING` - The queue is scheduling.
    # - `SCHEDULING_BLOCKED` - The queue scheduling is blocked. See the
    #   provided reason.
    member status : (AWS::Deadline::QueueStatus | ::String), "status", converter: AWS::Deadline::Converters::QueueStatus, required: true

    # **Required.**
    # The default action taken on a queue if a budget wasn't configured.
    member default_budget_action : (AWS::Deadline::DefaultQueueBudgetAction | ::String), "defaultBudgetAction", converter: AWS::Deadline::Converters::DefaultQueueBudgetAction, required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # The reason the queue was blocked.
    member blocked_reason : (AWS::Deadline::QueueBlockedReason | ::String), "blockedReason", converter: AWS::Deadline::Converters::QueueBlockedReason

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The description of the queue.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # The job attachment settings for the queue.
    member job_attachment_settings : AWS::Deadline::JobAttachmentSettings, "jobAttachmentSettings"

    # The IAM role ARN.
    member role_arn : ::String, "roleArn"

    # A list of the required file system location names in the queue.
    member required_file_system_location_names : ::Array(::String), "requiredFileSystemLocationNames"

    # The storage profile IDs for the queue.
    member allowed_storage_profile_ids : ::Array(::String), "allowedStorageProfileIds"

    # The jobs in the queue ran as this specified POSIX user.
    member job_run_as_user : AWS::Deadline::JobRunAsUser, "jobRunAsUser"

    # The scheduling configuration for the queue. This configuration
    # determines how workers are assigned to jobs in the queue.
    member scheduling_configuration : AWS::Deadline::SchedulingConfiguration::Type, "schedulingConfiguration", converter: AWS::Deadline::SchedulingConfiguration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", default_budget_action="
      @default_budget_action.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", blocked_reason="
      @blocked_reason.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", job_attachment_settings="
      @job_attachment_settings.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", required_file_system_location_names="
      @required_file_system_location_names.inspect(io)
      io << ", allowed_storage_profile_ids="
      @allowed_storage_profile_ids.inspect(io)
      io << ", job_run_as_user="
      @job_run_as_user.inspect(io)
      io << ", scheduling_configuration="
      @scheduling_configuration.inspect(io)
      io << ">"
    end
  end

  class GetSessionActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the session action.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the session action.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID for the session.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The session action ID for the session.
    member session_action_id : ::String, "sessionActionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionActionId"}

    define_shape_methods
  end

  class GetSessionActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session action ID.
    member session_action_id : ::String, "sessionActionId", required: true

    # **Required.**
    # The status of the session action.
    member status : (AWS::Deadline::SessionActionStatus | ::String), "status", converter: AWS::Deadline::Converters::SessionActionStatus, required: true

    # **Required.**
    # The session ID for the session action.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The session action definition.
    member definition : AWS::Deadline::SessionActionDefinition::Type, "definition", converter: AWS::Deadline::SessionActionDefinition, required: true

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The Linux timestamp of the date and time the session action was last
    # updated.
    member worker_updated_at : ::Time, "workerUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The percentage completed for a session action.
    member progress_percent : ::Float32, "progressPercent", converter: AWS::JSON::Float32Converter

    # The list of manifest properties that describe file attachments for the
    # task run.
    member manifests : ::Array(AWS::Deadline::TaskRunManifestPropertiesResponse), "manifests"

    # The process exit code. The default Deadline Cloud worker agent
    # converts unsigned 32-bit exit codes to signed 32-bit exit codes.
    member process_exit_code : ::Int32, "processExitCode"

    # The message that communicates the progress of the session action.
    member progress_message : ::String, "progressMessage"

    # The limits and their amounts acquired during a session action. If no
    # limits were acquired during the session, this field isn't returned.
    member acquired_limits : ::Array(AWS::Deadline::AcquiredLimit), "acquiredLimits"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_action_id="
      @session_action_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", worker_updated_at="
      @worker_updated_at.inspect(io)
      io << ", progress_percent="
      @progress_percent.inspect(io)
      io << ", manifests="
      @manifests.inspect(io)
      io << ", process_exit_code="
      @process_exit_code.inspect(io)
      io << ", progress_message="
      io << "[REDACTED]"
      io << ", acquired_limits="
      @acquired_limits.inspect(io)
      io << ">"
    end
  end

  class GetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the session.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the session.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID for the session.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The session ID.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    define_shape_methods
  end

  class GetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session ID.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The fleet ID for the session.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The worker ID for the session.
    member worker_id : ::String, "workerId", required: true

    # **Required.**
    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The life cycle status of the session.
    member lifecycle_status : (AWS::Deadline::SessionLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::SessionLifecycleStatus, required: true

    # **Required.**
    # The session log.
    member log : AWS::Deadline::LogConfiguration, "log", required: true

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The life cycle status with which the session started.
    member target_lifecycle_status : (AWS::Deadline::SessionLifecycleTargetStatus | ::String), "targetLifecycleStatus", converter: AWS::Deadline::Converters::SessionLifecycleTargetStatus

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # Provides the Amazon EC2 properties of the host.
    member host_properties : AWS::Deadline::HostPropertiesResponse, "hostProperties"

    # The worker log for the session.
    member worker_log : AWS::Deadline::LogConfiguration, "workerLog"

    define_shape_methods
  end

  class GetSessionsStatisticsAggregationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the farm to include in the statistics. This should
    # be the same as the farm ID used in the call to the
    # `StartSessionsStatisticsAggregation` operation.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The identifier returned by the `StartSessionsStatisticsAggregation`
    # operation that identifies the aggregated statistics.
    member aggregation_id : ::String, "aggregationId", ignore_serialize: true, required: true, http: {location: :query, wire: "aggregationId"}

    define_shape_methods
  end

  class GetSessionsStatisticsAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the aggregated results. An aggregation may fail or time
    # out if the results are too large. If this happens, you can call the
    # `StartSessionsStatisticsAggregation` operation after you reduce the
    # aggregation time frame, reduce the number of queues or fleets in the
    # aggregation, or increase the period length.
    #
    # If you call the `StartSessionsStatisticsAggregation` operation when
    # the status is `IN_PROGRESS`, you will receive a `ThrottlingException`.
    member status : (AWS::Deadline::SessionsStatisticsAggregationStatus | ::String), "status", converter: AWS::Deadline::Converters::SessionsStatisticsAggregationStatus, required: true

    # The statistics for the specified fleets or queues.
    member statistics : ::Array(AWS::Deadline::Statistics), "statistics"

    # A message that describes the status.
    member status_message : ::String, "statusMessage"

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the step.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the step.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID for the step.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", ignore_serialize: true, required: true, http: {location: :label, wire: "stepId"}

    define_shape_methods
  end

  class GetStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The name of the step.
    member name : ::String, "name", required: true

    # **Required.**
    # The life cycle status of the step.
    member lifecycle_status : (AWS::Deadline::StepLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::StepLifecycleStatus, required: true

    # **Required.**
    # The task run status for the job.
    member task_run_status : (AWS::Deadline::TaskRunStatus | ::String), "taskRunStatus", converter: AWS::Deadline::Converters::TaskRunStatus, required: true

    # **Required.**
    # The number of tasks running on the job.
    member task_run_status_counts : ::Hash((AWS::Deadline::TaskRunStatus | ::String), ::Int32), "taskRunStatusCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Deadline::TaskRunStatus, AWS::JSON::IdentityConverter(::Int32)), required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # A message that describes the lifecycle status of the step.
    member lifecycle_status_message : ::String, "lifecycleStatusMessage"

    # The total number of times tasks from the step failed and were retried.
    member task_failure_retry_count : ::Int32, "taskFailureRetryCount"

    # The task status with which the job started.
    member target_task_run_status : (AWS::Deadline::StepTargetTaskRunStatus | ::String), "targetTaskRunStatus", converter: AWS::Deadline::Converters::StepTargetTaskRunStatus

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The number of dependencies in the step.
    member dependency_counts : AWS::Deadline::DependencyCounts, "dependencyCounts"

    # The required capabilities of the step.
    member required_capabilities : AWS::Deadline::StepRequiredCapabilities, "requiredCapabilities"

    # A list of step parameters and the combination expression for the step.
    member parameter_space : AWS::Deadline::ParameterSpace, "parameterSpace"

    # The description of the step.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " step_id="
      @step_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", lifecycle_status="
      @lifecycle_status.inspect(io)
      io << ", task_run_status="
      @task_run_status.inspect(io)
      io << ", task_run_status_counts="
      @task_run_status_counts.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", lifecycle_status_message="
      @lifecycle_status_message.inspect(io)
      io << ", task_failure_retry_count="
      @task_failure_retry_count.inspect(io)
      io << ", target_task_run_status="
      @target_task_run_status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", dependency_counts="
      @dependency_counts.inspect(io)
      io << ", required_capabilities="
      @required_capabilities.inspect(io)
      io << ", parameter_space="
      @parameter_space.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetStorageProfileForQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the queue in storage profile.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID the queue in the storage profile.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The storage profile ID for the storage profile in the queue.
    member storage_profile_id : ::String, "storageProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "storageProfileId"}

    define_shape_methods
  end

  class GetStorageProfileForQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The storage profile ID.
    member storage_profile_id : ::String, "storageProfileId", required: true

    # **Required.**
    # The display name of the storage profile connected to a queue.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The operating system of the storage profile in the queue.
    member os_family : (AWS::Deadline::StorageProfileOperatingSystemFamily | ::String), "osFamily", converter: AWS::Deadline::Converters::StorageProfileOperatingSystemFamily, required: true

    # The location of the files for the storage profile within the queue.
    member file_system_locations : ::Array(AWS::Deadline::FileSystemLocation), "fileSystemLocations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " storage_profile_id="
      @storage_profile_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", os_family="
      @os_family.inspect(io)
      io << ", file_system_locations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetStorageProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the storage profile.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The storage profile ID.
    member storage_profile_id : ::String, "storageProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "storageProfileId"}

    define_shape_methods
  end

  class GetStorageProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The storage profile ID.
    member storage_profile_id : ::String, "storageProfileId", required: true

    # **Required.**
    # The display name of the storage profile.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The operating system (OS) for the storage profile.
    member os_family : (AWS::Deadline::StorageProfileOperatingSystemFamily | ::String), "osFamily", converter: AWS::Deadline::Converters::StorageProfileOperatingSystemFamily, required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The location of the files for the storage profile.
    member file_system_locations : ::Array(AWS::Deadline::FileSystemLocation), "fileSystemLocations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " storage_profile_id="
      @storage_profile_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", os_family="
      @os_family.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", file_system_locations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm connected to the task.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the queue connected to the task.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID of the job connected to the task.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The step ID for the step connected to the task.
    member step_id : ::String, "stepId", ignore_serialize: true, required: true, http: {location: :label, wire: "stepId"}

    # **Required.**
    # The task ID.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class GetTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The task ID.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The run status for the task.
    member run_status : (AWS::Deadline::TaskRunStatus | ::String), "runStatus", converter: AWS::Deadline::Converters::TaskRunStatus, required: true

    # The run status with which to start the task.
    member target_run_status : (AWS::Deadline::TaskTargetRunStatus | ::String), "targetRunStatus", converter: AWS::Deadline::Converters::TaskTargetRunStatus

    # The number of times that the task failed and was retried.
    member failure_retry_count : ::Int32, "failureRetryCount"

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The latest session action ID for the task.
    member latest_session_action_id : ::String, "latestSessionActionId"

    # The parameters for the task.
    member parameters : ::Hash(::String, AWS::Deadline::TaskParameterValue::Type), "parameters", converter: AWS::Deadline::TaskParameterValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_id="
      @task_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", run_status="
      @run_status.inspect(io)
      io << ", target_run_status="
      @target_run_status.inspect(io)
      io << ", failure_retry_count="
      @failure_retry_count.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", latest_session_action_id="
      @latest_session_action_id.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetVolumeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm that contains the fleet.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID of the fleet that contains the volume.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # The volume ID of the volume to retrieve.
    member volume_id : ::String, "volumeId", ignore_serialize: true, required: true, http: {location: :label, wire: "volumeId"}

    define_shape_methods
  end

  class GetVolumeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The volume ID.
    member volume_id : ::String, "volumeId", required: true

    # **Required.**
    # The farm ID of the farm that contains the fleet.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The fleet ID of the fleet that contains the volume.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The state of the volume.
    member state : (AWS::Deadline::VolumeState | ::String), "state", converter: AWS::Deadline::Converters::VolumeState, required: true

    # **Required.**
    # The volume size in GiB.
    member size_gi_b : ::Int32, "sizeGiB", required: true

    # **Required.**
    # The Availability Zone ID of the volume.
    member availability_zone_id : ::String, "availabilityZoneId", required: true

    # **Required.**
    # The EBS volume type.
    member volume_type : (AWS::Deadline::EbsVolumeType | ::String), "volumeType", converter: AWS::Deadline::Converters::EbsVolumeType, required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The worker ID of the worker the volume is attached to.
    member attached_worker_id : ::String, "attachedWorkerId"

    # The IOPS of the volume.
    member iops : ::Int32, "iops"

    # The throughput of the volume in MiB.
    member throughput_mi_b : ::Int32, "throughputMiB"

    # The date and time the volume was last assigned to a worker.
    member last_assigned_at : ::Time, "lastAssignedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the volume was last released from a worker.
    member last_released_at : ::Time, "lastReleasedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the volume expires and will be deleted.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetWorkerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the worker.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID of the worker.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # The worker ID.
    member worker_id : ::String, "workerId", ignore_serialize: true, required: true, http: {location: :label, wire: "workerId"}

    define_shape_methods
  end

  class GetWorkerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The fleet ID.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The worker ID.
    member worker_id : ::String, "workerId", required: true

    # **Required.**
    # The status of the worker.
    member status : (AWS::Deadline::WorkerStatus | ::String), "status", converter: AWS::Deadline::Converters::WorkerStatus, required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # The host properties for the worker.
    member host_properties : AWS::Deadline::HostPropertiesResponse, "hostProperties"

    # The logs for the associated worker.
    member log : AWS::Deadline::LogConfiguration, "log"

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  # Provides a script that runs as a worker is starting up that you can use
  # to provide additional configuration for workers in your fleet.
  #
  # To remove a script from a fleet, use the
  # [UpdateFleet](https://docs.aws.amazon.com/deadline-cloud/latest/APIReference/API_UpdateFleet.html)
  # operation with the `hostConfiguration` `scriptBody` parameter set to an
  # empty string ("").
  class HostConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The text of the script that runs as a worker is starting up that you
    # can use to provide additional configuration for workers in your fleet.
    # The script runs after a worker enters the `STARTING` state and before
    # the worker processes tasks.
    #
    # For more information about using the script, see [Run scripts as an
    # administrator to configure
    # workers](https://docs.aws.amazon.com/deadline-cloud/latest/developerguide/smf-admin.html)
    # in the *Deadline Cloud Developer Guide*.
    #
    # **Important:**
    #
    # The script runs as an administrative user (`sudo root` on Linux, as an
    # Administrator on Windows).
    member script_body : ::String, "scriptBody", required: true

    # The maximum time that the host configuration can run. If the timeout
    # expires, the worker enters the `NOT RESPONDING` state and shuts down.
    # You are charged for the time that the worker is running the host
    # configuration script.
    #
    # **Note:**
    #
    # You should configure your fleet for a maximum of one worker while
    # testing your host configuration script to avoid starting additional
    # workers.
    #
    # The default is 300 seconds (5 minutes).
    member script_timeout_seconds : ::Int32, "scriptTimeoutSeconds", default: 300

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " script_body="
      io << "[REDACTED]"
      io << ", script_timeout_seconds="
      @script_timeout_seconds.inspect(io)
      io << ">"
    end
  end

  # The host property details.
  class HostPropertiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IP address of the host.
    member ip_addresses : AWS::Deadline::IpAddresses, "ipAddresses"

    # The host name.
    member host_name : ::String, "hostName"

    define_shape_methods
  end

  # The host property details.
  class HostPropertiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address of the host.
    member ip_addresses : AWS::Deadline::IpAddresses, "ipAddresses"

    # The host name.
    member host_name : ::String, "hostName"

    # The ARN of the host EC2 instance.
    member ec2_instance_arn : ::String, "ec2InstanceArn"

    # The instance type of the host EC2 instance.
    member ec2_instance_type : ::String, "ec2InstanceType"

    # The Amazon Web Services Region (for example, `us-west-2`) in which the
    # host is running. For a worker in a multi-Region fleet, this can differ
    # from the Region of the fleet's farm.
    member region : ::String, "region"

    define_shape_methods
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds a client should wait before retrying the
    # request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # Deadline Cloud can't process your request right now. Try again later.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message", http: true
  end

  # The IP addresses for a host.
  class IpAddresses
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IpV4 address of the network.
    member ip_v4_addresses : ::Array(::String), "ipV4Addresses"

    # The IpV6 address for the network and node component.
    member ip_v6_addresses : ::Array(::String), "ipV6Addresses"

    define_shape_methods
  end

  # The job attachments.
  class JobAttachmentDetailsEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The job attachments.
    member attachments : AWS::Deadline::Attachments, "attachments", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", attachments="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The error details for job attachments.
  class JobAttachmentDetailsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Deadline::JobEntityErrorCode | ::String), "code", converter: AWS::Deadline::Converters::JobEntityErrorCode, required: true

    # **Required.**
    # The error message detailing the error's cause.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Identifier details for job attachments.
  class JobAttachmentDetailsIdentifiers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  # The job attachment settings. These are the Amazon S3 bucket name and the
  # Amazon S3 prefix.
  class JobAttachmentSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 bucket name.
    member s3_bucket_name : ::String, "s3BucketName", required: true

    # **Required.**
    # The root prefix.
    member root_prefix : ::String, "rootPrefix", required: true

    # The job attachment storage for additional Amazon Web Services Regions
    # when the queue is associated with a multi-Region fleet. Workers in
    # each additional Region read job attachments data from the bucket
    # configured for that Region instead of accessing the home Region's
    # bucket. If not provided, the queue has no additional-Region job
    # attachment storage and can't be associated with a multi-Region fleet.
    member multi_region_settings : AWS::Deadline::MultiRegionJobAttachmentSettings, "multiRegionSettings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::JobAttachmentsFileSystem, JobAttachmentsFileSystem,
    {Copied, "COPIED", ""},
    {Virtual, "VIRTUAL", ""},
  )

  # The job details for a specific job.
  class JobDetailsEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The log group name.
    member log_group_name : ::String, "logGroupName", required: true

    # **Required.**
    # The schema version.
    member schema_version : ::String, "schemaVersion", required: true

    # The job attachment settings.
    member job_attachment_settings : AWS::Deadline::JobDetailsJobAttachmentSettings, "jobAttachmentSettings"

    # The user name and group that the job uses when run.
    member job_run_as_user : AWS::Deadline::JobRunAsUser, "jobRunAsUser"

    # The queue role ARN.
    member queue_role_arn : ::String, "queueRoleArn"

    # The parameters.
    member parameters : ::Hash(::String, AWS::Deadline::JobParameter::Type), "parameters", converter: AWS::Deadline::JobParameter::JSONHashValueConverter

    # The Open Job Description extensions that the job template uses. This
    # value is used by the worker agent.
    member extensions : ::Array(::String), "extensions"

    # The path mapping rules.
    member path_mapping_rules : ::Array(AWS::Deadline::PathMappingRule), "pathMappingRules"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", log_group_name="
      @log_group_name.inspect(io)
      io << ", schema_version="
      @schema_version.inspect(io)
      io << ", job_attachment_settings="
      @job_attachment_settings.inspect(io)
      io << ", job_run_as_user="
      @job_run_as_user.inspect(io)
      io << ", queue_role_arn="
      @queue_role_arn.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", extensions="
      @extensions.inspect(io)
      io << ", path_mapping_rules="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The details of a job error.
  class JobDetailsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Deadline::JobEntityErrorCode | ::String), "code", converter: AWS::Deadline::Converters::JobEntityErrorCode, required: true

    # **Required.**
    # The error message detailing the error's cause.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The identifiers for a job.
  class JobDetailsIdentifiers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  # The job attachment settings returned to workers for a job. These are the
  # Amazon S3 bucket name and the Amazon S3 prefix.
  class JobDetailsJobAttachmentSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 bucket name.
    member s3_bucket_name : ::String, "s3BucketName", required: true

    # **Required.**
    # The root prefix.
    member root_prefix : ::String, "rootPrefix", required: true

    define_shape_methods
  end

  # The details of a job entity.
  module JobEntity
    module Readers
      define_variant_readers(
        {as_job_details, Variants::JobDetails, AWS::Deadline::JobDetailsEntity},
        {as_job_attachment_details, Variants::JobAttachmentDetails, AWS::Deadline::JobAttachmentDetailsEntity},
        {as_step_details, Variants::StepDetails, AWS::Deadline::StepDetailsEntity},
        {as_environment_details, Variants::EnvironmentDetails, AWS::Deadline::EnvironmentDetailsEntity},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The job details.
      class JobDetails
        getter value : AWS::Deadline::JobDetailsEntity

        def initialize(@value : AWS::Deadline::JobDetailsEntity)
        end

        include Readers
        override_variant_reader(as_job_details, AWS::Deadline::JobDetailsEntity)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::JobDetailsEntity.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The job attachment details.
      class JobAttachmentDetails
        getter value : AWS::Deadline::JobAttachmentDetailsEntity

        def initialize(@value : AWS::Deadline::JobAttachmentDetailsEntity)
        end

        include Readers
        override_variant_reader(as_job_attachment_details, AWS::Deadline::JobAttachmentDetailsEntity)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::JobAttachmentDetailsEntity.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The step details.
      class StepDetails
        getter value : AWS::Deadline::StepDetailsEntity

        def initialize(@value : AWS::Deadline::StepDetailsEntity)
        end

        include Readers
        override_variant_reader(as_step_details, AWS::Deadline::StepDetailsEntity)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::StepDetailsEntity.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The environment details for the job entity.
      class EnvironmentDetails
        getter value : AWS::Deadline::EnvironmentDetailsEntity

        def initialize(@value : AWS::Deadline::EnvironmentDetailsEntity)
        end

        include Readers
        override_variant_reader(as_environment_details, AWS::Deadline::EnvironmentDetailsEntity)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::EnvironmentDetailsEntity.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::JobDetails | Variants::JobAttachmentDetails | Variants::StepDetails | Variants::EnvironmentDetails | Unknown

    define_variant_factories(
      {job_details, JobDetails, AWS::Deadline::JobDetailsEntity},
      {job_attachment_details, JobAttachmentDetails, AWS::Deadline::JobAttachmentDetailsEntity},
      {step_details, StepDetails, AWS::Deadline::StepDetailsEntity},
      {environment_details, EnvironmentDetails, AWS::Deadline::EnvironmentDetailsEntity},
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
                 when "jobDetails"           then Variants::JobDetails.new(pull)
                 when "jobAttachmentDetails" then Variants::JobAttachmentDetails.new(pull)
                 when "stepDetails"          then Variants::StepDetails.new(pull)
                 when "environmentDetails"   then Variants::EnvironmentDetails.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "JobEntity",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "JobEntity",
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
              in Variants::JobDetails           then "jobDetails"
              in Variants::JobAttachmentDetails then "jobAttachmentDetails"
              in Variants::StepDetails          then "stepDetails"
              in Variants::EnvironmentDetails   then "environmentDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::JobEntity::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::JobEntity.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::JobEntity.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::JobEntity.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::JobEntity.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::JobEntityErrorCode, JobEntityErrorCode,
    {AccessDeniedException, "AccessDeniedException", ""},
    {InternalServerException, "InternalServerException", ""},
    {ValidationException, "ValidationException", ""},
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {MaxPayloadSizeExceeded, "MaxPayloadSizeExceeded", ""},
    {ConflictException, "ConflictException", ""},
  )

  # The details of a job entity identifier.
  module JobEntityIdentifiersUnion
    module Readers
      define_variant_readers(
        {as_job_details, Variants::JobDetails, AWS::Deadline::JobDetailsIdentifiers},
        {as_job_attachment_details, Variants::JobAttachmentDetails, AWS::Deadline::JobAttachmentDetailsIdentifiers},
        {as_step_details, Variants::StepDetails, AWS::Deadline::StepDetailsIdentifiers},
        {as_environment_details, Variants::EnvironmentDetails, AWS::Deadline::EnvironmentDetailsIdentifiers},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The job details.
      class JobDetails
        getter value : AWS::Deadline::JobDetailsIdentifiers

        def initialize(@value : AWS::Deadline::JobDetailsIdentifiers)
        end

        include Readers
        override_variant_reader(as_job_details, AWS::Deadline::JobDetailsIdentifiers)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::JobDetailsIdentifiers.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The job attachment details.
      class JobAttachmentDetails
        getter value : AWS::Deadline::JobAttachmentDetailsIdentifiers

        def initialize(@value : AWS::Deadline::JobAttachmentDetailsIdentifiers)
        end

        include Readers
        override_variant_reader(as_job_attachment_details, AWS::Deadline::JobAttachmentDetailsIdentifiers)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::JobAttachmentDetailsIdentifiers.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The step details.
      class StepDetails
        getter value : AWS::Deadline::StepDetailsIdentifiers

        def initialize(@value : AWS::Deadline::StepDetailsIdentifiers)
        end

        include Readers
        override_variant_reader(as_step_details, AWS::Deadline::StepDetailsIdentifiers)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::StepDetailsIdentifiers.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The environment details.
      class EnvironmentDetails
        getter value : AWS::Deadline::EnvironmentDetailsIdentifiers

        def initialize(@value : AWS::Deadline::EnvironmentDetailsIdentifiers)
        end

        include Readers
        override_variant_reader(as_environment_details, AWS::Deadline::EnvironmentDetailsIdentifiers)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::EnvironmentDetailsIdentifiers.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::JobDetails | Variants::JobAttachmentDetails | Variants::StepDetails | Variants::EnvironmentDetails | Unknown

    define_variant_factories(
      {job_details, JobDetails, AWS::Deadline::JobDetailsIdentifiers},
      {job_attachment_details, JobAttachmentDetails, AWS::Deadline::JobAttachmentDetailsIdentifiers},
      {step_details, StepDetails, AWS::Deadline::StepDetailsIdentifiers},
      {environment_details, EnvironmentDetails, AWS::Deadline::EnvironmentDetailsIdentifiers},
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
                 when "jobDetails"           then Variants::JobDetails.new(pull)
                 when "jobAttachmentDetails" then Variants::JobAttachmentDetails.new(pull)
                 when "stepDetails"          then Variants::StepDetails.new(pull)
                 when "environmentDetails"   then Variants::EnvironmentDetails.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "JobEntityIdentifiersUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "JobEntityIdentifiersUnion",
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
              in Variants::JobDetails           then "jobDetails"
              in Variants::JobAttachmentDetails then "jobAttachmentDetails"
              in Variants::StepDetails          then "stepDetails"
              in Variants::EnvironmentDetails   then "environmentDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::JobEntityIdentifiersUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::JobEntityIdentifiersUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::JobEntityIdentifiersUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::JobEntityIdentifiersUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::JobEntityIdentifiersUnion.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::JobLifecycleStatus, JobLifecycleStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {UploadInProgress, "UPLOAD_IN_PROGRESS", ""},
    {UploadFailed, "UPLOAD_FAILED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {UpdateSucceeded, "UPDATE_SUCCEEDED", ""},
    {Archived, "ARCHIVED", ""},
  )

  # The details for a job member.
  class JobMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The principal ID of the job member.
    member principal_id : ::String, "principalId", required: true

    # **Required.**
    # The principal type of the job member.
    member principal_type : (AWS::Deadline::DeadlinePrincipalType | ::String), "principalType", converter: AWS::Deadline::Converters::DeadlinePrincipalType, required: true

    # **Required.**
    # The identity store ID.
    member identity_store_id : ::String, "identityStoreId", required: true

    # **Required.**
    # The job member's membership level.
    member membership_level : (AWS::Deadline::MembershipLevel | ::String), "membershipLevel", converter: AWS::Deadline::Converters::MembershipLevel, required: true

    define_shape_methods
  end

  # The details of job parameters.
  module JobParameter
    module Readers
      define_variant_readers(
        {as_int, Variants::Int_, ::String},
        {as_float, Variants::Float_, ::String},
        {as_string, Variants::String_, ::String},
        {as_path, Variants::Path, ::String},
        {as_bool, Variants::Bool_, ::String},
        {as_range_expr, Variants::RangeExpr, ::String},
        {as_string_list, Variants::StringList, ::Array(::String)},
        {as_path_list, Variants::PathList, ::Array(::String)},
        {as_int_list, Variants::IntList, ::Array(::String)},
        {as_float_list, Variants::FloatList, ::Array(::String)},
        {as_bool_list, Variants::BoolList, ::Array(::String)},
        {as_int_list_list, Variants::IntListList, ::Array(::Array(::String))},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A signed integer represented as a string.
      class Int_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_int, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A double precision IEEE-754 floating point number represented as a
      # string.
      class Float_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_float, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A UTF-8 string.
      class String_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A file system path represented as a string.
      class Path
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_path, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A boolean value represented as a string. Accepted values are `true`,
      # `false`, `yes`, `no`, `on`, `off`, `1`, and `0`, case-insensitive.
      class Bool_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_bool, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An Open Job Description range expression represented as a string, such
      # as `1-10:2`.
      class RangeExpr
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_range_expr, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of UTF-8 strings.
      class StringList
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_list, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of file system paths, each represented as a string.
      class PathList
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_path_list, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of signed integers, each represented as a string.
      class IntList
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_int_list, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of double precision IEEE-754 floating point numbers, each
      # represented as a string.
      class FloatList
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_float_list, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of boolean values, each represented as a string.
      class BoolList
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_bool_list, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of lists of signed integers, each represented as a string.
      class IntListList
        getter value : ::Array(::Array(::String))

        def initialize(@value : ::Array(::Array(::String)))
        end

        include Readers
        override_variant_reader(as_int_list_list, ::Array(::Array(::String)))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::Array(::String)
          pull.read_array { arr << ::Array(::String).new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Int_ | Variants::Float_ | Variants::String_ | Variants::Path | Variants::Bool_ | Variants::RangeExpr | Variants::StringList | Variants::PathList | Variants::IntList | Variants::FloatList | Variants::BoolList | Variants::IntListList | Unknown

    define_variant_factories(
      {int, Int_, ::String},
      {float, Float_, ::String},
      {string, String_, ::String},
      {path, Path, ::String},
      {bool, Bool_, ::String},
      {range_expr, RangeExpr, ::String},
      {string_list, StringList, ::Array(::String)},
      {path_list, PathList, ::Array(::String)},
      {int_list, IntList, ::Array(::String)},
      {float_list, FloatList, ::Array(::String)},
      {bool_list, BoolList, ::Array(::String)},
      {int_list_list, IntListList, ::Array(::Array(::String))},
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
                 when "int"         then Variants::Int_.new(pull)
                 when "float"       then Variants::Float_.new(pull)
                 when "string"      then Variants::String_.new(pull)
                 when "path"        then Variants::Path.new(pull)
                 when "bool"        then Variants::Bool_.new(pull)
                 when "rangeExpr"   then Variants::RangeExpr.new(pull)
                 when "stringList"  then Variants::StringList.new(pull)
                 when "pathList"    then Variants::PathList.new(pull)
                 when "intList"     then Variants::IntList.new(pull)
                 when "floatList"   then Variants::FloatList.new(pull)
                 when "boolList"    then Variants::BoolList.new(pull)
                 when "intListList" then Variants::IntListList.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "JobParameter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "JobParameter",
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
              in Variants::Int_        then "int"
              in Variants::Float_      then "float"
              in Variants::String_     then "string"
              in Variants::Path        then "path"
              in Variants::Bool_       then "bool"
              in Variants::RangeExpr   then "rangeExpr"
              in Variants::StringList  then "stringList"
              in Variants::PathList    then "pathList"
              in Variants::IntList     then "intList"
              in Variants::FloatList   then "floatList"
              in Variants::BoolList    then "boolList"
              in Variants::IntListList then "intListList"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::JobParameter::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::JobParameter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::JobParameter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::JobParameter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::JobParameter.to_json(__v, json) } }
        end
      end
    end
  end

  # Identifies the user for a job.
  class JobRunAsUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether the job should run using the queue's system user or
    # if the job should run using the worker agent system user.
    member run_as : (AWS::Deadline::RunAs | ::String), "runAs", converter: AWS::Deadline::Converters::RunAs, required: true

    # The user and group that the jobs in the queue run as.
    member posix : AWS::Deadline::PosixUser, "posix"

    # Identifies a Microsoft Windows user.
    member windows : AWS::Deadline::WindowsUser, "windows"

    define_shape_methods
  end

  # The details of a job search.
  class JobSearchSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The job ID.
    member job_id : ::String, "jobId"

    # The queue ID.
    member queue_id : ::String, "queueId"

    # The job name.
    member name : ::String, "name"

    # The life cycle status.
    member lifecycle_status : (AWS::Deadline::JobLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::JobLifecycleStatus

    # The life cycle status message.
    member lifecycle_status_message : ::String, "lifecycleStatusMessage"

    # The task run status for the job.
    #
    # - `PENDING` - pending and waiting for resources.
    # - `READY` - ready to be processed.
    # - `ASSIGNED` - assigned and will run next on a worker.
    # - `SCHEDULED` - scheduled to be run on a worker.
    # - `INTERRUPTING` - being interrupted.
    # - `RUNNING` - running on a worker.
    # - `SUSPENDED` - the task is suspended.
    # - `CANCELED` - the task has been canceled.
    # - `FAILED` - the task has failed.
    # - `SUCCEEDED` - the task has succeeded.
    member task_run_status : (AWS::Deadline::TaskRunStatus | ::String), "taskRunStatus", converter: AWS::Deadline::Converters::TaskRunStatus

    # The task status to update the job's tasks to.
    member target_task_run_status : (AWS::Deadline::JobTargetTaskRunStatus | ::String), "targetTaskRunStatus", converter: AWS::Deadline::Converters::JobTargetTaskRunStatus

    # The number of tasks running on the job.
    member task_run_status_counts : ::Hash((AWS::Deadline::TaskRunStatus | ::String), ::Int32), "taskRunStatusCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Deadline::TaskRunStatus, AWS::JSON::IdentityConverter(::Int32))

    # The total number of times tasks from the job failed and were retried.
    member task_failure_retry_count : ::Int32, "taskFailureRetryCount"

    # The job priority.
    member priority : ::Int32, "priority"

    # The number of task failures before the job stops running and is marked
    # as `FAILED`.
    member max_failed_tasks_count : ::Int32, "maxFailedTasksCount"

    # The maximum number of retries for a job.
    member max_retries_per_task : ::Int32, "maxRetriesPerTask"

    # The user or system that created this resource.
    member created_by : ::String, "createdBy"

    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The job parameters.
    member job_parameters : ::Hash(::String, AWS::Deadline::JobParameter::Type), "jobParameters", converter: AWS::Deadline::JobParameter::JSONHashValueConverter

    # The maximum number of worker hosts that can concurrently process a
    # job. When the `maxWorkerCount` is reached, no more workers will be
    # assigned to process the job, even if the fleets assigned to the job's
    # queue has available workers.
    #
    # You can't set the `maxWorkerCount` to 0. If you set it to -1, there is
    # no maximum number of workers.
    #
    # If you don't specify the `maxWorkerCount`, the default is -1.
    member max_worker_count : ::Int32, "maxWorkerCount"

    # The job ID for the source job.
    member source_job_id : ::String, "sourceJobId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", lifecycle_status="
      @lifecycle_status.inspect(io)
      io << ", lifecycle_status_message="
      @lifecycle_status_message.inspect(io)
      io << ", task_run_status="
      @task_run_status.inspect(io)
      io << ", target_task_run_status="
      @target_task_run_status.inspect(io)
      io << ", task_run_status_counts="
      @task_run_status_counts.inspect(io)
      io << ", task_failure_retry_count="
      @task_failure_retry_count.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", max_failed_tasks_count="
      @max_failed_tasks_count.inspect(io)
      io << ", max_retries_per_task="
      @max_retries_per_task.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", job_parameters="
      io << "[REDACTED]"
      io << ", max_worker_count="
      @max_worker_count.inspect(io)
      io << ", source_job_id="
      @source_job_id.inspect(io)
      io << ">"
    end
  end

  # A summary of job details.
  class JobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The job name.
    member name : ::String, "name", required: true

    # **Required.**
    # The life cycle status.
    member lifecycle_status : (AWS::Deadline::JobLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::JobLifecycleStatus, required: true

    # **Required.**
    # The life cycle status message.
    member lifecycle_status_message : ::String, "lifecycleStatusMessage", required: true

    # **Required.**
    # The job priority.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The task run status for the job.
    #
    # - `PENDING` - pending and waiting for resources.
    # - `READY` - ready to be processed.
    # - `ASSIGNED` - assigned and will run next on a worker.
    # - `SCHEDULED` - scheduled to be run on a worker.
    # - `INTERRUPTING` - being interrupted.
    # - `RUNNING` - running on a worker.
    # - `SUSPENDED` - the task is suspended.
    # - `CANCELED` - the task has been canceled.
    # - `FAILED` - the task has failed.
    # - `SUCCEEDED` - the task has succeeded.
    member task_run_status : (AWS::Deadline::TaskRunStatus | ::String), "taskRunStatus", converter: AWS::Deadline::Converters::TaskRunStatus

    # The task status to update the job's tasks to.
    member target_task_run_status : (AWS::Deadline::JobTargetTaskRunStatus | ::String), "targetTaskRunStatus", converter: AWS::Deadline::Converters::JobTargetTaskRunStatus

    # The number of tasks running on the job.
    member task_run_status_counts : ::Hash((AWS::Deadline::TaskRunStatus | ::String), ::Int32), "taskRunStatusCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Deadline::TaskRunStatus, AWS::JSON::IdentityConverter(::Int32))

    # The total number of times tasks from the job failed and were retried.
    member task_failure_retry_count : ::Int32, "taskFailureRetryCount"

    # The number of task failures before the job stops running and is marked
    # as `FAILED`.
    member max_failed_tasks_count : ::Int32, "maxFailedTasksCount"

    # The maximum number of retries for a job.
    member max_retries_per_task : ::Int32, "maxRetriesPerTask"

    # The maximum number of worker hosts that can concurrently process a
    # job. When the `maxWorkerCount` is reached, no more workers will be
    # assigned to process the job, even if the fleets assigned to the job's
    # queue has available workers.
    #
    # You can't set the `maxWorkerCount` to 0. If you set it to -1, there is
    # no maximum number of workers.
    #
    # If you don't specify the `maxWorkerCount`, the default is -1.
    member max_worker_count : ::Int32, "maxWorkerCount"

    # The job ID for the source job.
    member source_job_id : ::String, "sourceJobId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::JobTargetTaskRunStatus, JobTargetTaskRunStatus,
    {Ready, "READY", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Canceled, "CANCELED", ""},
    {Suspended, "SUSPENDED", ""},
    {Pending, "PENDING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Deadline::JobTemplateType, JobTemplateType,
    {Json, "JSON", ""},
    {Yaml, "YAML", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Deadline::LicenseEndpointStatus, LicenseEndpointStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {Ready, "READY", ""},
    {NotReady, "NOT_READY", ""},
  )

  # The details for a license endpoint.
  class LicenseEndpointSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The license endpoint ID.
    member license_endpoint_id : ::String, "licenseEndpointId"

    # The status of the license endpoint.
    member status : (AWS::Deadline::LicenseEndpointStatus | ::String), "status", converter: AWS::Deadline::Converters::LicenseEndpointStatus

    # The status message of the license endpoint.
    member status_message : ::String, "statusMessage"

    # The VPC (virtual private cloud) ID associated with the license
    # endpoint.
    member vpc_id : ::String, "vpcId"

    define_shape_methods
  end

  # Provides information about a specific limit.
  class LimitSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the farm that contains the limit.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The unique identifier of the limit.
    member limit_id : ::String, "limitId", required: true

    # **Required.**
    # The number of resources from the limit that are being used by jobs.
    # The result is delayed and may not be the count at the time that you
    # called the operation.
    member current_count : ::Int32, "currentCount", required: true

    # **Required.**
    # The Unix timestamp of the date and time that the limit was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user identifier of the person that created the limit.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The name of the limit used in lists to identify the limit.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The value that you specify as the `name` in the `amounts` field of the
    # `hostRequirements` in a step of a job template to declare the limit
    # requirement.
    member amount_requirement_name : ::String, "amountRequirementName", required: true

    # **Required.**
    # The maximum number of resources constrained by this limit. When all of
    # the resources are in use, steps that require the limit won't be
    # scheduled until the resource is available.
    #
    # The `maxValue` must not be 0. If the value is -1, there is no
    # restriction on the number of resources that can be acquired for this
    # limit.
    member max_count : ::Int32, "maxCount", required: true

    # The Unix timestamp of the date and time that the limit was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user identifier of the person that last updated the limit.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  class ListAvailableMeteredProductsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAvailableMeteredProductsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metered products.
    member metered_products : ::Array(AWS::Deadline::MeteredProductSummary), "meteredProducts", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBudgetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID associated with the budgets.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The status to list for the budgets.
    member status : (AWS::Deadline::BudgetStatus | ::String), "status", converter: AWS::Deadline::Converters::BudgetStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListBudgetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The budgets to include on the list.
    member budgets : ::Array(AWS::Deadline::BudgetSummary), "budgets", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " budgets="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListFarmMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListFarmMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The members on the list.
    member members : ::Array(AWS::Deadline::FarmMember), "members", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFarmsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The principal ID of the member to list on the farm.
    member principal_id : ::String, "principalId", ignore_serialize: true, http: {location: :query, wire: "principalId"}

    define_shape_methods
  end

  class ListFarmsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Farms on the list.
    member farms : ::Array(AWS::Deadline::FarmSummary), "farms", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFleetMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the fleet.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID to include on the list.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListFleetMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The members on the list.
    member members : ::Array(AWS::Deadline::FleetMember), "members", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFleetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the fleets.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The principal ID of the members to include in the fleet.
    member principal_id : ::String, "principalId", ignore_serialize: true, http: {location: :query, wire: "principalId"}

    # The display names of a list of fleets.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", ignore_serialize: true, http: {location: :query, wire: "displayName"}

    # The status of the fleet.
    member status : (AWS::Deadline::FleetStatus | ::String), "status", converter: AWS::Deadline::Converters::FleetStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListFleetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fleets on the list.
    member fleets : ::Array(AWS::Deadline::FleetSummary), "fleets", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListJobMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the job to list.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID to include on the list.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID to include on the list.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListJobMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The members on the list.
    member members : ::Array(AWS::Deadline::JobMember), "members", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListJobParameterDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the job to list.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID to include on the list.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID to include on the list.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListJobParameterDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists parameter definitions of a job.
    member job_parameter_definitions : ::Array(::AWS::Document), "jobParameterDefinitions", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the jobs.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the job.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The principal ID of the members on the jobs.
    member principal_id : ::String, "principalId", ignore_serialize: true, http: {location: :query, wire: "principalId"}

    define_shape_methods
  end

  class ListJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The jobs on the list.
    member jobs : ::Array(AWS::Deadline::JobSummary), "jobs", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLicenseEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListLicenseEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The license endpoints.
    member license_endpoints : ::Array(AWS::Deadline::LicenseEndpointSummary), "licenseEndpoints", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the farm that contains the limits.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of limits to return in each page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListLimitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of limits that the farm contains.
    member limits : ::Array(AWS::Deadline::LimitSummary), "limits", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMembershipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The ID of the IAM Identity Center principal whose Deadline Cloud
    # resource memberships you want to list.
    member principal_id : ::String, "principalId", ignore_serialize: true, required: true, http: {location: :query, wire: "principalId"}

    # The identity store ID that contains the principal. This parameter is
    # required for callers that do not use a monitor session.
    member identity_store_id : ::String, "identityStoreId", ignore_serialize: true, http: {location: :query, wire: "identityStoreId"}

    # The Region of the IAM Identity Center instance. If not provided, the
    # service defaults to the Amazon Web Services Region in which you make
    # the request.
    member identity_center_region : ::String, "identityCenterRegion", ignore_serialize: true, http: {location: :query, wire: "identityCenterRegion"}

    # The resource types to include when listing the principal's
    # memberships. If not specified, memberships for all supported resource
    # types are returned.
    member resource_types : ::Array((AWS::Deadline::MembershipResourceType | ::String)), "resourceTypes", converter: ::JSON::ArrayConverter(AWS::Deadline::Converters::MembershipResourceType), ignore_serialize: true, http: {location: :query, wire: "resourceTypes", list: true}

    define_shape_methods
  end

  class ListMembershipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The memberships associated with the specified principal.
    member memberships : ::Array(AWS::Deadline::MembershipSummary::Type), "memberships", converter: AWS::Deadline::MembershipSummary::JSONArrayConverter, required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMeteredProductsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The license endpoint ID to include on the list of metered products.
    member license_endpoint_id : ::String, "licenseEndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "licenseEndpointId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListMeteredProductsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metered products to list.
    member metered_products : ::Array(AWS::Deadline::MeteredProductSummary), "meteredProducts", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMonitorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListMonitorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `MonitorSummary` objects that describe your monitors in the
    # Deadline Cloud.
    member monitors : ::Array(AWS::Deadline::MonitorSummary), "monitors", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQueueEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the queue environment list.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the queue environment list.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListQueueEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environments to include in the queue environments list.
    member environments : ::Array(AWS::Deadline::QueueEnvironmentSummary), "environments", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQueueFleetAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the queue-fleet association list.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The queue ID for the queue-fleet association list.
    member queue_id : ::String, "queueId", ignore_serialize: true, http: {location: :query, wire: "queueId"}

    # The fleet ID for the queue-fleet association list.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, http: {location: :query, wire: "fleetId"}

    define_shape_methods
  end

  class ListQueueFleetAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The queue-fleet associations on the list.
    member queue_fleet_associations : ::Array(AWS::Deadline::QueueFleetAssociationSummary), "queueFleetAssociations", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQueueLimitAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the farm that contains the limits and
    # associations.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of associations to return in each page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specifies that the operation should return only the queue limit
    # associations for the specified queue. If you specify both the
    # `queueId` and the `limitId`, only the specified limit is returned if
    # it exists.
    member queue_id : ::String, "queueId", ignore_serialize: true, http: {location: :query, wire: "queueId"}

    # Specifies that the operation should return only the queue limit
    # associations for the specified limit. If you specify both the
    # `queueId` and the `limitId`, only the specified limit is returned if
    # it exists.
    member limit_id : ::String, "limitId", ignore_serialize: true, http: {location: :query, wire: "limitId"}

    define_shape_methods
  end

  class ListQueueLimitAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of associations between limits and queues in the farm specified
    # in the request.
    member queue_limit_associations : ::Array(AWS::Deadline::QueueLimitAssociationSummary), "queueLimitAssociations", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQueueMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the queue.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID to include on the list.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListQueueMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The members on the list.
    member members : ::Array(AWS::Deadline::QueueMember), "members", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQueuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the queue.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The principal IDs to include in the list of queues.
    member principal_id : ::String, "principalId", ignore_serialize: true, http: {location: :query, wire: "principalId"}

    # The status of the queues listed.
    #
    # - `ACTIVE` - The queues are active.
    # - `SCHEDULING` - The queues are scheduling.
    # - `SCHEDULING_BLOCKED` - The queue scheduling is blocked for these
    #   queues.
    member status : (AWS::Deadline::QueueStatus | ::String), "status", converter: AWS::Deadline::Converters::QueueStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListQueuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The queues on the list.
    member queues : ::Array(AWS::Deadline::QueueSummary), "queues", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSessionActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the session actions list.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the session actions list.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID for the session actions list.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The session ID to include on the sessions action list.
    member session_id : ::String, "sessionId", ignore_serialize: true, http: {location: :query, wire: "sessionId"}

    # The task ID for the session actions list.
    member task_id : ::String, "taskId", ignore_serialize: true, http: {location: :query, wire: "taskId"}

    define_shape_methods
  end

  class ListSessionActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session actions.
    member session_actions : ::Array(AWS::Deadline::SessionActionSummary), "sessionActions", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_actions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSessionsForWorkerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the session.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID for the session.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # The worker ID for the session.
    member worker_id : ::String, "workerId", ignore_serialize: true, required: true, http: {location: :label, wire: "workerId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSessionsForWorkerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sessions in the response.
    member sessions : ::Array(AWS::Deadline::WorkerSessionSummary), "sessions", required: true

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the list of sessions.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the list of sessions
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID for the list of sessions.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sessions on the list.
    member sessions : ::Array(AWS::Deadline::SessionSummary), "sessions", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStepConsumersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the list of step consumers.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the step consumer.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID for the step consumer.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The step ID to include on the list.
    member step_id : ::String, "stepId", ignore_serialize: true, required: true, http: {location: :label, wire: "stepId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListStepConsumersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The consumers on the list.
    member consumers : ::Array(AWS::Deadline::StepConsumer), "consumers", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStepDependenciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID for the step dependencies list.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the step dependencies list.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID for the step dependencies list.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The step ID to include on the list.
    member step_id : ::String, "stepId", ignore_serialize: true, required: true, http: {location: :label, wire: "stepId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListStepDependenciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The dependencies on the list.
    member dependencies : ::Array(AWS::Deadline::StepDependency), "dependencies", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to include on the list of steps.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID to include on the list of steps.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID to include on the list of steps.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The steps on the list.
    member steps : ::Array(AWS::Deadline::StepSummary), "steps", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStorageProfilesForQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the queue's storage profile.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID for the storage profile.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListStorageProfilesForQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The storage profiles in the queue.
    member storage_profiles : ::Array(AWS::Deadline::StorageProfileSummary), "storageProfiles", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStorageProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the storage profile.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListStorageProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The storage profiles.
    member storage_profiles : ::Array(AWS::Deadline::StorageProfileSummary), "storageProfiles", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN to list tags for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Each tag consists of a tag key and a tag value. Tag keys and values
    # are both required, but tag values can be empty strings.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID connected to the tasks.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID connected to the tasks.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID for the tasks.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The step ID for the tasks.
    member step_id : ::String, "stepId", ignore_serialize: true, required: true, http: {location: :label, wire: "stepId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Tasks for the job.
    member tasks : ::Array(AWS::Deadline::TaskSummary), "tasks", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tasks="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListVolumesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the farm that contains the fleet.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID of the fleet that contains the volumes.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListVolumesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The volumes on the list.
    member volumes : ::Array(AWS::Deadline::VolumeSummary), "volumes", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID connected to the workers.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID of the workers.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # The token for the next set of results, or `null` to start from the
    # beginning.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return. Use this parameter with
    # `NextToken` to get results as a set of sequential pages.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListWorkersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The workers on the list.
    member workers : ::Array(AWS::Deadline::WorkerSummary), "workers", required: true

    # If Deadline Cloud returns `nextToken`, then there are more results
    # available. The value of `nextToken` is a unique pagination token for
    # each page. To retrieve the next page, call the operation again using
    # the returned token. Keep all other arguments unchanged. If no results
    # remain, then `nextToken` is set to `null`. Each pagination token
    # expires after 24 hours. If you provide a token that isn't valid, then
    # you receive an HTTP 400 `ValidationException` error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Log configuration details.
  class LogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The log drivers for worker related logs.
    member log_driver : ::String, "logDriver", required: true

    # The options for a log driver.
    member options : ::Hash(::String, ::String), "options"

    # The parameters for the log configuration.
    member parameters : ::Hash(::String, ::String), "parameters"

    # The log configuration error details.
    member error : ::String, "error"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::LogicalOperator, LogicalOperator,
    {And, "AND", ""},
    {Or, "OR", ""},
  )

  # The details of the manifest that links a job's source information.
  class ManifestProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file's root path.
    member root_path : ::String, "rootPath", required: true

    # **Required.**
    # The format of the root path.
    member root_path_format : (AWS::Deadline::PathFormat | ::String), "rootPathFormat", converter: AWS::Deadline::Converters::PathFormat, required: true

    # The file system location name.
    member file_system_location_name : ::String, "fileSystemLocationName"

    # The file path relative to the directory.
    member output_relative_directories : ::Array(::String), "outputRelativeDirectories"

    # The file path.
    member input_manifest_path : ::String, "inputManifestPath"

    # The hash value of the file.
    member input_manifest_hash : ::String, "inputManifestHash"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " root_path="
      io << "[REDACTED]"
      io << ", root_path_format="
      io << "[REDACTED]"
      io << ", file_system_location_name="
      io << "[REDACTED]"
      io << ", output_relative_directories="
      io << "[REDACTED]"
      io << ", input_manifest_path="
      io << "[REDACTED]"
      io << ", input_manifest_hash="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::MembershipLevel, MembershipLevel,
    {Viewer, "VIEWER", ""},
    {Contributor, "CONTRIBUTOR", ""},
    {Owner, "OWNER", ""},
    {Manager, "MANAGER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Deadline::MembershipResourceType, MembershipResourceType,
    {Farm, "FARM", ""},
    {Queue, "QUEUE", ""},
    {Fleet, "FLEET", ""},
    {Job, "JOB", ""},
  )

  # A membership record for a principal on a single Deadline Cloud resource.
  # The summary identifies the resource that the principal is a member of and
  # the principal's membership level for that resource.
  module MembershipSummary
    module Readers
      define_variant_readers(
        {as_farm, Variants::Farm, AWS::Deadline::FarmMember},
        {as_queue, Variants::Queue, AWS::Deadline::QueueMember},
        {as_fleet, Variants::Fleet, AWS::Deadline::FleetMember},
        {as_job, Variants::Job, AWS::Deadline::JobMember},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A membership on a farm.
      class Farm
        getter value : AWS::Deadline::FarmMember

        def initialize(@value : AWS::Deadline::FarmMember)
        end

        include Readers
        override_variant_reader(as_farm, AWS::Deadline::FarmMember)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::FarmMember.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A membership on a queue.
      class Queue
        getter value : AWS::Deadline::QueueMember

        def initialize(@value : AWS::Deadline::QueueMember)
        end

        include Readers
        override_variant_reader(as_queue, AWS::Deadline::QueueMember)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::QueueMember.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A membership on a fleet.
      class Fleet
        getter value : AWS::Deadline::FleetMember

        def initialize(@value : AWS::Deadline::FleetMember)
        end

        include Readers
        override_variant_reader(as_fleet, AWS::Deadline::FleetMember)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::FleetMember.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A membership on a job.
      class Job
        getter value : AWS::Deadline::JobMember

        def initialize(@value : AWS::Deadline::JobMember)
        end

        include Readers
        override_variant_reader(as_job, AWS::Deadline::JobMember)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::JobMember.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Farm | Variants::Queue | Variants::Fleet | Variants::Job | Unknown

    define_variant_factories(
      {farm, Farm, AWS::Deadline::FarmMember},
      {queue, Queue, AWS::Deadline::QueueMember},
      {fleet, Fleet, AWS::Deadline::FleetMember},
      {job, Job, AWS::Deadline::JobMember},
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
                 when "farm"  then Variants::Farm.new(pull)
                 when "queue" then Variants::Queue.new(pull)
                 when "fleet" then Variants::Fleet.new(pull)
                 when "job"   then Variants::Job.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MembershipSummary",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MembershipSummary",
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
              in Variants::Farm  then "farm"
              in Variants::Queue then "queue"
              in Variants::Fleet then "fleet"
              in Variants::Job   then "job"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::MembershipSummary::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::MembershipSummary.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::MembershipSummary.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::MembershipSummary.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::MembershipSummary.to_json(__v, json) } }
        end
      end
    end
  end

  # The range of memory in MiB.
  class MemoryMiBRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum amount of memory (in MiB).
    member min : ::Int32, "min", required: true

    # The maximum amount of memory (in MiB).
    member max : ::Int32, "max"

    define_shape_methods
  end

  # The details of a metered product.
  class MeteredProductSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The product ID.
    member product_id : ::String, "productId", required: true

    # **Required.**
    # The family to which the metered product belongs.
    member family : ::String, "family", required: true

    # **Required.**
    # The vendor.
    member vendor : ::String, "vendor", required: true

    # **Required.**
    # The port on which the metered product should run.
    member port : ::Int32, "port", required: true

    define_shape_methods
  end

  # Provides information about a monitor in Deadline Cloud.
  class MonitorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the monitor.
    member monitor_id : ::String, "monitorId", required: true

    # **Required.**
    # The name of the monitor that displays on the Deadline Cloud console.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The subdomain used for the monitor URL. The full URL of the monitor is
    # subdomain.Region.deadlinecloud.amazonaws.com.
    member subdomain : ::String, "subdomain", required: true

    # **Required.**
    # The complete URL of the monitor. The full URL of the monitor is
    # subdomain.Region.deadlinecloud.amazonaws.com.
    member url : ::String, "url", required: true

    # **Required.**
    # The Amazon Resource Name of the IAM role for the monitor. Users of the
    # monitor use this role to access Deadline Cloud resources.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The Amazon Resource Name of the IAM Identity Center instance
    # responsible for authenticating monitor users.
    member identity_center_instance_arn : ::String, "identityCenterInstanceArn", required: true

    # **Required.**
    # The Amazon Resource Name that the IAM Identity Center assigned to the
    # monitor when it was created.
    member identity_center_application_arn : ::String, "identityCenterApplicationArn", required: true

    # **Required.**
    # The UNIX timestamp of the date and time that the monitor was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user name of the person that created the monitor.
    member created_by : ::String, "createdBy", required: true

    # The Region where IAM Identity Center is enabled.
    member identity_center_region : ::String, "identityCenterRegion"

    # The UNIX timestamp of the date and time that the monitor was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user name of the person that last updated the monitor.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  # Defines how a multi-Region service managed Amazon EC2 fleet selects the
  # Amazon Web Services Regions in which it launches workers.
  module MultiRegionConfiguration
    module Readers
      define_variant_readers(
        {as_region_selection, Variants::RegionSelection, AWS::Deadline::RegionSelectionConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies the Amazon Web Services Regions in which the fleet can
      # launch workers in addition to the Region of the fleet's farm.
      class RegionSelection
        getter value : AWS::Deadline::RegionSelectionConfiguration

        def initialize(@value : AWS::Deadline::RegionSelectionConfiguration)
        end

        include Readers
        override_variant_reader(as_region_selection, AWS::Deadline::RegionSelectionConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::RegionSelectionConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RegionSelection | Unknown

    define_variant_factories(
      {region_selection, RegionSelection, AWS::Deadline::RegionSelectionConfiguration},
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
                 when "regionSelection" then Variants::RegionSelection.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MultiRegionConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MultiRegionConfiguration",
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
              in Variants::RegionSelection then "regionSelection"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::MultiRegionConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::MultiRegionConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::MultiRegionConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::MultiRegionConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::MultiRegionConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes where a queue's job attachments data is stored across
  # additional Amazon Web Services Regions for use with a multi-Region
  # fleet.
  class MultiRegionJobAttachmentSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The per-Region job attachment storage settings. When the queue is
    # associated with a multi-Region fleet, every additional Region of the
    # fleet must have an entry.
    member regions : ::Array(AWS::Deadline::RegionalJobAttachmentSetting), "regions", required: true

    define_shape_methods
  end

  # The details of a filtered search for parameters.
  class ParameterFilterExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the parameter to filter on.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of comparison to use to filter results.
    member operator : (AWS::Deadline::ComparisonOperator | ::String), "operator", converter: AWS::Deadline::Converters::ComparisonOperator, required: true

    # **Required.**
    # The parameter's value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Organizes parameters according to your specifications.
  class ParameterSortExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sort order for the parameter.
    member sort_order : (AWS::Deadline::SortOrder | ::String), "sortOrder", converter: AWS::Deadline::Converters::SortOrder, required: true

    # **Required.**
    # The parameter name to sort by.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The details of a search for two or more step parameters.
  class ParameterSpace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The parameters to search for.
    member parameters : ::Array(AWS::Deadline::StepParameter), "parameters", required: true

    # The combination expression to use in the search.
    member combination : ::String, "combination"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::PathFormat, PathFormat,
    {Windows, "windows", ""},
    {Posix, "posix", ""},
  )

  # The details of a source and destination path.
  class PathMappingRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source path format.
    member source_path_format : (AWS::Deadline::PathFormat | ::String), "sourcePathFormat", converter: AWS::Deadline::Converters::PathFormat, required: true

    # **Required.**
    # The source path.
    member source_path : ::String, "sourcePath", required: true

    # **Required.**
    # The destination path.
    member destination_path : ::String, "destinationPath", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_path_format="
      io << "[REDACTED]"
      io << ", source_path="
      io << "[REDACTED]"
      io << ", destination_path="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::Period, Period,
    {Hourly, "HOURLY", ""},
    {Daily, "DAILY", ""},
    {Weekly, "WEEKLY", ""},
    {Monthly, "MONTHLY", ""},
  )

  # Specifies the persistent EBS volume configuration for workers in a
  # service managed fleet.
  class PersistentVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file system path where the persistent volume is mounted on the
    # worker instance.
    member mount_path : ::String, "mountPath", required: true

    # The persistent volume size in GiB. The default is 250.
    member size_gi_b : ::Int32, "sizeGiB", default: 250

    # The IOPS per persistent volume. The default is 3000.
    member iops : ::Int32, "iops", default: 3000

    # The throughput per persistent volume in MiB. The default is 125.
    member throughput_mi_b : ::Int32, "throughputMiB", default: 125

    # The number of hours a persistent volume can remain unused before it is
    # deleted. The default is 12.
    member last_used_ttl_hours : ::Int32, "lastUsedTtlHours", default: 12

    define_shape_methods
  end

  # The POSIX user.
  class PosixUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the POSIX user.
    member user : ::String, "user", required: true

    # **Required.**
    # The name of the POSIX user's group.
    member group : ::String, "group", required: true

    define_shape_methods
  end

  # Configuration for priority balanced scheduling. Workers are distributed
  # evenly across all jobs at the highest priority level.
  class PriorityBalancedSchedulingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The rendering task buffer controls worker stickiness. A worker only
    # switches from its current job to another job at the same priority if
    # the other job has fewer rendering tasks by more than this buffer
    # value. Higher values make workers stickier to their current jobs. The
    # default value is `1`.
    member rendering_task_buffer : ::Int32, "renderingTaskBuffer", default: 1

    define_shape_methods
  end

  # Configuration for priority first-in, first-out (FIFO) scheduling.
  # Workers are assigned to the highest-priority job first. When multiple
  # jobs share the same priority, the job submitted earliest receives
  # workers first.
  class PriorityFifoSchedulingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class PutMeteredProductRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The license endpoint ID to add to the metered product.
    member license_endpoint_id : ::String, "licenseEndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "licenseEndpointId"}

    # **Required.**
    # The product ID to add to the metered product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    define_shape_methods
  end

  class PutMeteredProductResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::QueueBlockedReason, QueueBlockedReason,
    {NoBudgetConfigured, "NO_BUDGET_CONFIGURED", ""},
    {BudgetThresholdReached, "BUDGET_THRESHOLD_REACHED", ""},
  )

  # The summary of a queue environment.
  class QueueEnvironmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The queue environment ID.
    member queue_environment_id : ::String, "queueEnvironmentId", required: true

    # **Required.**
    # The name of the queue environment.
    member name : ::String, "name", required: true

    # **Required.**
    # The queue environment's priority.
    member priority : ::Int32, "priority", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::QueueFleetAssociationStatus, QueueFleetAssociationStatus,
    {Active, "ACTIVE", ""},
    {StopSchedulingAndCompleteTasks, "STOP_SCHEDULING_AND_COMPLETE_TASKS", ""},
    {StopSchedulingAndCancelTasks, "STOP_SCHEDULING_AND_CANCEL_TASKS", ""},
    {Stopped, "STOPPED", ""},
  )

  # The details of a queue-fleet association.
  class QueueFleetAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The queue ID.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The fleet ID.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The status of task scheduling in the queue-fleet association.
    #
    # - `ACTIVE` - Association is active.
    # - `STOP_SCHEDULING_AND_COMPLETE_TASKS` - Association has stopped
    #   scheduling new tasks and is completing current tasks.
    # - `STOP_SCHEDULING_AND_CANCEL_TASKS` - Association has stopped
    #   scheduling new tasks and is canceling current tasks.
    # - `STOPPED` - Association has been stopped.
    member status : (AWS::Deadline::QueueFleetAssociationStatus | ::String), "status", converter: AWS::Deadline::Converters::QueueFleetAssociationStatus, required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::QueueLimitAssociationStatus, QueueLimitAssociationStatus,
    {Active, "ACTIVE", ""},
    {StopLimitUsageAndCompleteTasks, "STOP_LIMIT_USAGE_AND_COMPLETE_TASKS", ""},
    {StopLimitUsageAndCancelTasks, "STOP_LIMIT_USAGE_AND_CANCEL_TASKS", ""},
    {Stopped, "STOPPED", ""},
  )

  # Provides information about the association between a queue and a limit.
  class QueueLimitAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the queue in the association.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The unique identifier of the limit in the association.
    member limit_id : ::String, "limitId", required: true

    # **Required.**
    # The status of task scheduling in the queue-limit association.
    #
    # - `ACTIVE` - Association is active.
    # - `STOP_LIMIT_USAGE_AND_COMPLETE_TASKS` - Association has stopped
    #   scheduling new tasks and is completing current tasks.
    # - `STOP_LIMIT_USAGE_AND_CANCEL_TASKS` - Association has stopped
    #   scheduling new tasks and is canceling current tasks.
    # - `STOPPED` - Association has been stopped.
    member status : (AWS::Deadline::QueueLimitAssociationStatus | ::String), "status", converter: AWS::Deadline::Converters::QueueLimitAssociationStatus, required: true

    # **Required.**
    # The Unix timestamp of the date and time that the association was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user identifier of the person that created the association.
    member created_by : ::String, "createdBy", required: true

    # The Unix timestamp of the date and time that the association was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user identifier of the person that updated the association.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  # The details of a queue member.
  class QueueMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The principal ID of the queue member.
    member principal_id : ::String, "principalId", required: true

    # **Required.**
    # The principal type of the queue member.
    member principal_type : (AWS::Deadline::DeadlinePrincipalType | ::String), "principalType", converter: AWS::Deadline::Converters::DeadlinePrincipalType, required: true

    # **Required.**
    # The identity store ID.
    member identity_store_id : ::String, "identityStoreId", required: true

    # **Required.**
    # The queue member's membership level.
    member membership_level : (AWS::Deadline::MembershipLevel | ::String), "membershipLevel", converter: AWS::Deadline::Converters::MembershipLevel, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::QueueStatus, QueueStatus,
    {Idle, "IDLE", ""},
    {Scheduling, "SCHEDULING", ""},
    {SchedulingBlocked, "SCHEDULING_BLOCKED", ""},
  )

  # The details of a queue summary.
  class QueueSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The queue ID.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The display name of the queue summary to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # That status of the queue.
    member status : (AWS::Deadline::QueueStatus | ::String), "status", converter: AWS::Deadline::Converters::QueueStatus, required: true

    # **Required.**
    # The default action taken on a queue summary if a budget wasn't
    # configured.
    member default_budget_action : (AWS::Deadline::DefaultQueueBudgetAction | ::String), "defaultBudgetAction", converter: AWS::Deadline::Converters::DefaultQueueBudgetAction, required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # The reason the queue is blocked, if applicable.
    member blocked_reason : (AWS::Deadline::QueueBlockedReason | ::String), "blockedReason", converter: AWS::Deadline::Converters::QueueBlockedReason

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::RangeConstraint, RangeConstraint,
    {Contiguous, "CONTIGUOUS", ""},
    {Noncontiguous, "NONCONTIGUOUS", ""},
  )

  # Identifies an Amazon Web Services Region in which a multi-Region fleet
  # can launch workers.
  class RegionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Region (for example, `us-west-2`) in which the
    # fleet can launch workers.
    member region : ::String, "region", required: true

    define_shape_methods
  end

  # Configures multi-Region selection using an explicit list of additional
  # Amazon Web Services Regions, beyond the Region of the fleet's farm.
  class RegionSelectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of additional Amazon Web Services Regions in which the fleet
    # can launch workers. Each entry identifies one Region. To make the
    # fleet single-Region, omit `multiRegionConfiguration`.
    member regions : ::Array(AWS::Deadline::RegionConfiguration), "regions", required: true

    define_shape_methods
  end

  # The job attachments storage settings for a single additional Amazon Web
  # Services Region, including the Amazon S3 bucket name and an optional
  # Amazon S3 prefix.
  class RegionalJobAttachmentSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Region (for example, `us-west-2`) that these
    # job attachments storage settings apply to.
    member region : ::String, "region", required: true

    # **Required.**
    # The Amazon S3 bucket name for job attachments storage in this Region.
    member s3_bucket_name : ::String, "s3BucketName", required: true

    # **Required.**
    # The root prefix for job attachments storage in this Region.
    member root_prefix : ::String, "rootPrefix", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that couldn't be found.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that couldn't be found.
    member resource_type : ::String, "resourceType"

    # Information about the resources in use when the exception was thrown.
    member context : ::Hash(::String, ::String), "context"

    define_shape_methods
  end

  # The requested resource can't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The details of a budget action.
  class ResponseBudgetAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action taken on the budget once scheduling stops.
    member type_ : (AWS::Deadline::BudgetActionType | ::String), "type", converter: AWS::Deadline::Converters::BudgetActionType, required: true

    # **Required.**
    # The percentage threshold for the budget.
    member threshold_percentage : ::Float32, "thresholdPercentage", converter: AWS::JSON::Float32Converter, required: true

    # The budget action description.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", threshold_percentage="
      @threshold_percentage.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::RunAs, RunAs,
    {QueueConfiguredUser, "QUEUE_CONFIGURED_USER", ""},
    {WorkerAgentUser, "WORKER_AGENT_USER", ""},
  )

  # The Amazon S3 location information.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The Amazon S3 object key that uniquely identifies the Amazon S3
    # bucket.
    member key : ::String, "key", required: true

    define_shape_methods
  end

  # The scheduling configuration for a queue. Defines the strategy used to
  # assign workers to jobs.
  module SchedulingConfiguration
    module Readers
      define_variant_readers(
        {as_priority_fifo, Variants::PriorityFifo, AWS::Deadline::PriorityFifoSchedulingConfiguration},
        {as_priority_balanced, Variants::PriorityBalanced, AWS::Deadline::PriorityBalancedSchedulingConfiguration},
        {as_weighted_balanced, Variants::WeightedBalanced, AWS::Deadline::WeightedBalancedSchedulingConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Workers are assigned to the highest-priority job first. When multiple
      # jobs share the same priority, the job submitted earliest receives
      # workers first. This is the default scheduling configuration for new
      # queues.
      class PriorityFifo
        getter value : AWS::Deadline::PriorityFifoSchedulingConfiguration

        def initialize(@value : AWS::Deadline::PriorityFifoSchedulingConfiguration)
        end

        include Readers
        override_variant_reader(as_priority_fifo, AWS::Deadline::PriorityFifoSchedulingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::PriorityFifoSchedulingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Workers are distributed evenly across all jobs at the highest priority
      # level. When workers cannot be evenly divided, the extra workers are
      # assigned to the jobs submitted earliest. If a job has fewer remaining
      # tasks than its share of workers, the surplus workers are redistributed
      # to other jobs at the same priority level.
      class PriorityBalanced
        getter value : AWS::Deadline::PriorityBalancedSchedulingConfiguration

        def initialize(@value : AWS::Deadline::PriorityBalancedSchedulingConfiguration)
        end

        include Readers
        override_variant_reader(as_priority_balanced, AWS::Deadline::PriorityBalancedSchedulingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::PriorityBalancedSchedulingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Workers are assigned to jobs based on a weighted formula that
      # considers job priority, error count, submission time, and the number
      # of tasks currently rendering. Each factor has a configurable weight
      # that determines its influence on scheduling decisions.
      class WeightedBalanced
        getter value : AWS::Deadline::WeightedBalancedSchedulingConfiguration

        def initialize(@value : AWS::Deadline::WeightedBalancedSchedulingConfiguration)
        end

        include Readers
        override_variant_reader(as_weighted_balanced, AWS::Deadline::WeightedBalancedSchedulingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::WeightedBalancedSchedulingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PriorityFifo | Variants::PriorityBalanced | Variants::WeightedBalanced | Unknown

    define_variant_factories(
      {priority_fifo, PriorityFifo, AWS::Deadline::PriorityFifoSchedulingConfiguration},
      {priority_balanced, PriorityBalanced, AWS::Deadline::PriorityBalancedSchedulingConfiguration},
      {weighted_balanced, WeightedBalanced, AWS::Deadline::WeightedBalancedSchedulingConfiguration},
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
                 when "priorityFifo"     then Variants::PriorityFifo.new(pull)
                 when "priorityBalanced" then Variants::PriorityBalanced.new(pull)
                 when "weightedBalanced" then Variants::WeightedBalanced.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SchedulingConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SchedulingConfiguration",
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
              in Variants::PriorityFifo     then "priorityFifo"
              in Variants::PriorityBalanced then "priorityBalanced"
              in Variants::WeightedBalanced then "weightedBalanced"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::SchedulingConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::SchedulingConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::SchedulingConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::SchedulingConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::SchedulingConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Defines the override behavior for jobs at the maximum priority (100) in
  # weighted balanced scheduling.
  module SchedulingMaxPriorityOverride
    module Readers
      define_variant_readers(
        {as_always_schedule_first, Variants::AlwaysScheduleFirst, AWS::Deadline::SchedulingMaxPriorityOverrideAlwaysScheduleFirst},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Jobs at the maximum priority (100) are always scheduled before other
      # jobs, regardless of the weighted scheduling formula. If multiple jobs
      # have priority 100, ties are broken using the standard weighted
      # formula.
      class AlwaysScheduleFirst
        getter value : AWS::Deadline::SchedulingMaxPriorityOverrideAlwaysScheduleFirst

        def initialize(@value : AWS::Deadline::SchedulingMaxPriorityOverrideAlwaysScheduleFirst)
        end

        include Readers
        override_variant_reader(as_always_schedule_first, AWS::Deadline::SchedulingMaxPriorityOverrideAlwaysScheduleFirst)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::SchedulingMaxPriorityOverrideAlwaysScheduleFirst.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AlwaysScheduleFirst | Unknown

    define_variant_factories(
      {always_schedule_first, AlwaysScheduleFirst, AWS::Deadline::SchedulingMaxPriorityOverrideAlwaysScheduleFirst},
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
                 when "alwaysScheduleFirst" then Variants::AlwaysScheduleFirst.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SchedulingMaxPriorityOverride",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SchedulingMaxPriorityOverride",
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
              in Variants::AlwaysScheduleFirst then "alwaysScheduleFirst"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::SchedulingMaxPriorityOverride::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::SchedulingMaxPriorityOverride.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::SchedulingMaxPriorityOverride.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::SchedulingMaxPriorityOverride.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::SchedulingMaxPriorityOverride.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies that jobs at the maximum priority (100) are always scheduled
  # first.
  class SchedulingMaxPriorityOverrideAlwaysScheduleFirst
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Defines the override behavior for jobs at the minimum priority (0) in
  # weighted balanced scheduling.
  module SchedulingMinPriorityOverride
    module Readers
      define_variant_readers(
        {as_always_schedule_last, Variants::AlwaysScheduleLast, AWS::Deadline::SchedulingMinPriorityOverrideAlwaysScheduleLast},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Jobs at the minimum priority (0) are always scheduled after all other
      # jobs, regardless of the weighted scheduling formula. If multiple jobs
      # have priority 0, ties are broken using the standard weighted formula.
      class AlwaysScheduleLast
        getter value : AWS::Deadline::SchedulingMinPriorityOverrideAlwaysScheduleLast

        def initialize(@value : AWS::Deadline::SchedulingMinPriorityOverrideAlwaysScheduleLast)
        end

        include Readers
        override_variant_reader(as_always_schedule_last, AWS::Deadline::SchedulingMinPriorityOverrideAlwaysScheduleLast)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::SchedulingMinPriorityOverrideAlwaysScheduleLast.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AlwaysScheduleLast | Unknown

    define_variant_factories(
      {always_schedule_last, AlwaysScheduleLast, AWS::Deadline::SchedulingMinPriorityOverrideAlwaysScheduleLast},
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
                 when "alwaysScheduleLast" then Variants::AlwaysScheduleLast.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SchedulingMinPriorityOverride",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SchedulingMinPriorityOverride",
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
              in Variants::AlwaysScheduleLast then "alwaysScheduleLast"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::SchedulingMinPriorityOverride::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::SchedulingMinPriorityOverride.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::SchedulingMinPriorityOverride.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::SchedulingMinPriorityOverride.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::SchedulingMinPriorityOverride.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies that jobs at the minimum priority (0) are always scheduled
  # last.
  class SchedulingMinPriorityOverrideAlwaysScheduleLast
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The type of search filter to apply.
  module SearchFilterExpression
    module Readers
      define_variant_readers(
        {as_date_time_filter, Variants::DateTimeFilter, AWS::Deadline::DateTimeFilterExpression},
        {as_parameter_filter, Variants::ParameterFilter, AWS::Deadline::ParameterFilterExpression},
        {as_search_term_filter, Variants::SearchTermFilter, AWS::Deadline::SearchTermFilterExpression},
        {as_string_filter, Variants::StringFilter, AWS::Deadline::StringFilterExpression},
        {as_string_list_filter, Variants::StringListFilter, AWS::Deadline::StringListFilterExpression},
        {as_group_filter, Variants::GroupFilter, AWS::Deadline::SearchGroupedFilterExpressions},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filters based on date and time.
      class DateTimeFilter
        getter value : AWS::Deadline::DateTimeFilterExpression

        def initialize(@value : AWS::Deadline::DateTimeFilterExpression)
        end

        include Readers
        override_variant_reader(as_date_time_filter, AWS::Deadline::DateTimeFilterExpression)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::DateTimeFilterExpression.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filters by parameter.
      class ParameterFilter
        getter value : AWS::Deadline::ParameterFilterExpression

        def initialize(@value : AWS::Deadline::ParameterFilterExpression)
        end

        include Readers
        override_variant_reader(as_parameter_filter, AWS::Deadline::ParameterFilterExpression)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::ParameterFilterExpression.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filters by a specified search term.
      class SearchTermFilter
        getter value : AWS::Deadline::SearchTermFilterExpression

        def initialize(@value : AWS::Deadline::SearchTermFilterExpression)
        end

        include Readers
        override_variant_reader(as_search_term_filter, AWS::Deadline::SearchTermFilterExpression)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::SearchTermFilterExpression.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filters by a string.
      class StringFilter
        getter value : AWS::Deadline::StringFilterExpression

        def initialize(@value : AWS::Deadline::StringFilterExpression)
        end

        include Readers
        override_variant_reader(as_string_filter, AWS::Deadline::StringFilterExpression)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::StringFilterExpression.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filters by a list of strings.
      class StringListFilter
        getter value : AWS::Deadline::StringListFilterExpression

        def initialize(@value : AWS::Deadline::StringListFilterExpression)
        end

        include Readers
        override_variant_reader(as_string_list_filter, AWS::Deadline::StringListFilterExpression)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::StringListFilterExpression.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filters by group.
      class GroupFilter
        getter value : AWS::Deadline::SearchGroupedFilterExpressions

        def initialize(@value : AWS::Deadline::SearchGroupedFilterExpressions)
        end

        include Readers
        override_variant_reader(as_group_filter, AWS::Deadline::SearchGroupedFilterExpressions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::SearchGroupedFilterExpressions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DateTimeFilter | Variants::ParameterFilter | Variants::SearchTermFilter | Variants::StringFilter | Variants::StringListFilter | Variants::GroupFilter | Unknown

    define_variant_factories(
      {date_time_filter, DateTimeFilter, AWS::Deadline::DateTimeFilterExpression},
      {parameter_filter, ParameterFilter, AWS::Deadline::ParameterFilterExpression},
      {search_term_filter, SearchTermFilter, AWS::Deadline::SearchTermFilterExpression},
      {string_filter, StringFilter, AWS::Deadline::StringFilterExpression},
      {string_list_filter, StringListFilter, AWS::Deadline::StringListFilterExpression},
      {group_filter, GroupFilter, AWS::Deadline::SearchGroupedFilterExpressions},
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
                 when "dateTimeFilter"   then Variants::DateTimeFilter.new(pull)
                 when "parameterFilter"  then Variants::ParameterFilter.new(pull)
                 when "searchTermFilter" then Variants::SearchTermFilter.new(pull)
                 when "stringFilter"     then Variants::StringFilter.new(pull)
                 when "stringListFilter" then Variants::StringListFilter.new(pull)
                 when "groupFilter"      then Variants::GroupFilter.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SearchFilterExpression",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SearchFilterExpression",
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
              in Variants::DateTimeFilter   then "dateTimeFilter"
              in Variants::ParameterFilter  then "parameterFilter"
              in Variants::SearchTermFilter then "searchTermFilter"
              in Variants::StringFilter     then "stringFilter"
              in Variants::StringListFilter then "stringListFilter"
              in Variants::GroupFilter      then "groupFilter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::SearchFilterExpression::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::SearchFilterExpression.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::SearchFilterExpression.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::SearchFilterExpression.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::SearchFilterExpression.to_json(__v, json) } }
        end
      end
    end
  end

  # The search terms for a resource.
  class SearchGroupedFilterExpressions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The filters to use for the search.
    member filters : ::Array(AWS::Deadline::SearchFilterExpression::Type), "filters", converter: AWS::Deadline::SearchFilterExpression::JSONArrayConverter, required: true

    # **Required.**
    # The operators to include in the search.
    member operator : (AWS::Deadline::LogicalOperator | ::String), "operator", converter: AWS::Deadline::Converters::LogicalOperator, required: true

    define_shape_methods
  end

  class SearchJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the job.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The search terms for a resource.
    member filter_expressions : AWS::Deadline::SearchGroupedFilterExpressions, "filterExpressions"

    # The search terms for a resource.
    member sort_expressions : ::Array(AWS::Deadline::SearchSortExpression::Type), "sortExpressions", converter: AWS::Deadline::SearchSortExpression::JSONArrayConverter

    # **Required.**
    # The offset for the search results.
    member item_offset : ::Int32, "itemOffset", required: true

    # Specifies the number of results to return.
    member page_size : ::Int32, "pageSize"

    # **Required.**
    # The queue ID to use in the job search.
    member queue_ids : ::Array(::String), "queueIds", required: true

    define_shape_methods
  end

  class SearchJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The jobs in the search.
    member jobs : ::Array(AWS::Deadline::JobSearchSummary), "jobs", required: true

    # **Required.**
    # The total number of results in the search.
    member total_results : ::Int32, "totalResults", required: true

    # The next item offset for the search results.
    member next_item_offset : ::Int32, "nextItemOffset"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " jobs="
      io << "[REDACTED]"
      io << ", total_results="
      @total_results.inspect(io)
      io << ", next_item_offset="
      @next_item_offset.inspect(io)
      io << ">"
    end
  end

  # The resources to search.
  module SearchSortExpression
    module Readers
      define_variant_readers(
        {as_user_jobs_first, Variants::UserJobsFirst, AWS::Deadline::UserJobsFirst},
        {as_field_sort, Variants::FieldSort, AWS::Deadline::FieldSortExpression},
        {as_parameter_sort, Variants::ParameterSort, AWS::Deadline::ParameterSortExpression},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Options for sorting a particular user's jobs first.
      class UserJobsFirst
        getter value : AWS::Deadline::UserJobsFirst

        def initialize(@value : AWS::Deadline::UserJobsFirst)
        end

        include Readers
        override_variant_reader(as_user_jobs_first, AWS::Deadline::UserJobsFirst)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::UserJobsFirst.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Options for sorting by a field.
      class FieldSort
        getter value : AWS::Deadline::FieldSortExpression

        def initialize(@value : AWS::Deadline::FieldSortExpression)
        end

        include Readers
        override_variant_reader(as_field_sort, AWS::Deadline::FieldSortExpression)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::FieldSortExpression.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Options for sorting by a parameter.
      class ParameterSort
        getter value : AWS::Deadline::ParameterSortExpression

        def initialize(@value : AWS::Deadline::ParameterSortExpression)
        end

        include Readers
        override_variant_reader(as_parameter_sort, AWS::Deadline::ParameterSortExpression)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::ParameterSortExpression.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::UserJobsFirst | Variants::FieldSort | Variants::ParameterSort | Unknown

    define_variant_factories(
      {user_jobs_first, UserJobsFirst, AWS::Deadline::UserJobsFirst},
      {field_sort, FieldSort, AWS::Deadline::FieldSortExpression},
      {parameter_sort, ParameterSort, AWS::Deadline::ParameterSortExpression},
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
                 when "userJobsFirst" then Variants::UserJobsFirst.new(pull)
                 when "fieldSort"     then Variants::FieldSort.new(pull)
                 when "parameterSort" then Variants::ParameterSort.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SearchSortExpression",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SearchSortExpression",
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
              in Variants::UserJobsFirst then "userJobsFirst"
              in Variants::FieldSort     then "fieldSort"
              in Variants::ParameterSort then "parameterSort"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::SearchSortExpression::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::SearchSortExpression.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::SearchSortExpression.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::SearchSortExpression.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::SearchSortExpression.to_json(__v, json) } }
        end
      end
    end
  end

  class SearchStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to use for the step search.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The search terms for a resource.
    member filter_expressions : AWS::Deadline::SearchGroupedFilterExpressions, "filterExpressions"

    # The search terms for a resource.
    member sort_expressions : ::Array(AWS::Deadline::SearchSortExpression::Type), "sortExpressions", converter: AWS::Deadline::SearchSortExpression::JSONArrayConverter

    # **Required.**
    # The offset for the search results.
    member item_offset : ::Int32, "itemOffset", required: true

    # Specifies the number of results to return.
    member page_size : ::Int32, "pageSize"

    # **Required.**
    # The queue IDs in the step search.
    member queue_ids : ::Array(::String), "queueIds", required: true

    # The job ID to use in the step search.
    member job_id : ::String, "jobId"

    define_shape_methods
  end

  class SearchStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The steps in the search.
    member steps : ::Array(AWS::Deadline::StepSearchSummary), "steps", required: true

    # **Required.**
    # The total number of results in the search.
    member total_results : ::Int32, "totalResults", required: true

    # The next item offset for the search results.
    member next_item_offset : ::Int32, "nextItemOffset"

    define_shape_methods
  end

  class SearchTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the task.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The search terms for a resource.
    member filter_expressions : AWS::Deadline::SearchGroupedFilterExpressions, "filterExpressions"

    # The search terms for a resource.
    member sort_expressions : ::Array(AWS::Deadline::SearchSortExpression::Type), "sortExpressions", converter: AWS::Deadline::SearchSortExpression::JSONArrayConverter

    # **Required.**
    # The offset for the search results.
    member item_offset : ::Int32, "itemOffset", required: true

    # Specifies the number of results to return.
    member page_size : ::Int32, "pageSize"

    # **Required.**
    # The queue IDs to include in the search.
    member queue_ids : ::Array(::String), "queueIds", required: true

    # The job ID for the task search.
    member job_id : ::String, "jobId"

    define_shape_methods
  end

  class SearchTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Tasks in the search.
    member tasks : ::Array(AWS::Deadline::TaskSearchSummary), "tasks", required: true

    # **Required.**
    # The total number of results in the search.
    member total_results : ::Int32, "totalResults", required: true

    # The next item offset for the search results.
    member next_item_offset : ::Int32, "nextItemOffset"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tasks="
      io << "[REDACTED]"
      io << ", total_results="
      @total_results.inspect(io)
      io << ", next_item_offset="
      @next_item_offset.inspect(io)
      io << ">"
    end
  end

  # Searches for a particular search term.
  class SearchTermFilterExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The term to search for.
    member search_term : ::String, "searchTerm", required: true

    # Specifies how Deadline Cloud matches your search term in the results.
    # If you don't specify a `matchType` the default is `FUZZY_MATCH`.
    #
    # - `FUZZY_MATCH` - Matches if a portion of the search term is found in
    #   the result.
    # - `CONTAINS` - Matches if the exact search term is contained in the
    #   result.
    member match_type : (AWS::Deadline::SearchTermMatchingType | ::String), "matchType", default: AWS::Deadline::SearchTermMatchingType::FuzzyMatch, converter: AWS::Deadline::Converters::SearchTermMatchingType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::SearchTermMatchingType, SearchTermMatchingType,
    {FuzzyMatch, "FUZZY_MATCH", ""},
    {Contains, "CONTAINS", ""},
  )

  class SearchWorkersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID in the workers search.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The search terms for a resource.
    member filter_expressions : AWS::Deadline::SearchGroupedFilterExpressions, "filterExpressions"

    # The search terms for a resource.
    member sort_expressions : ::Array(AWS::Deadline::SearchSortExpression::Type), "sortExpressions", converter: AWS::Deadline::SearchSortExpression::JSONArrayConverter

    # **Required.**
    # The offset for the search results.
    member item_offset : ::Int32, "itemOffset", required: true

    # Specifies the number of results to return.
    member page_size : ::Int32, "pageSize"

    # **Required.**
    # The fleet ID of the workers to search for.
    member fleet_ids : ::Array(::String), "fleetIds", required: true

    define_shape_methods
  end

  class SearchWorkersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The workers for the search.
    member workers : ::Array(AWS::Deadline::WorkerSearchSummary), "workers", required: true

    # **Required.**
    # The total number of results in the search.
    member total_results : ::Int32, "totalResults", required: true

    # The next item offset for the search results.
    member next_item_offset : ::Int32, "nextItemOffset"

    define_shape_methods
  end

  # The auto scaling configuration settings for a service managed EC2 fleet.
  class ServiceManagedEc2AutoScalingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of idle workers maintained and ready to process incoming
    # tasks. The default is 0.
    member standby_worker_count : ::Int32, "standbyWorkerCount"

    # The number of seconds that a worker can remain idle before it is shut
    # down. The default is 300 seconds (5 minutes).
    member worker_idle_duration_seconds : ::Int32, "workerIdleDurationSeconds", default: 300

    # The number of workers that can be added per minute to the fleet. The
    # default is 10 workers per minute.
    member scale_out_workers_per_minute : ::Int32, "scaleOutWorkersPerMinute"

    define_shape_methods
  end

  # The configuration details for a service managed EC2 fleet.
  class ServiceManagedEc2FleetConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The instance capabilities for the service managed EC2 fleet.
    member instance_capabilities : AWS::Deadline::ServiceManagedEc2InstanceCapabilities, "instanceCapabilities", required: true

    # **Required.**
    # The instance market options for the service managed EC2 fleet.
    member instance_market_options : AWS::Deadline::ServiceManagedEc2InstanceMarketOptions, "instanceMarketOptions", required: true

    # The VPC configuration for the service managed EC2 fleet.
    member vpc_configuration : AWS::Deadline::VpcConfiguration, "vpcConfiguration"

    # The storage profile ID for the service managed EC2 fleet.
    member storage_profile_id : ::String, "storageProfileId"

    # The persistent volume configuration for the service managed EC2 fleet.
    member persistent_volume_configuration : AWS::Deadline::PersistentVolumeConfiguration, "persistentVolumeConfiguration"

    # The auto scaling configuration settings for the service managed EC2
    # fleet.
    member auto_scaling_configuration : AWS::Deadline::ServiceManagedEc2AutoScalingConfiguration, "autoScalingConfiguration"

    # The multi-Region configuration for the service managed Amazon EC2
    # fleet, which controls the Amazon Web Services Regions in which the
    # fleet can launch workers.
    member multi_region_configuration : AWS::Deadline::MultiRegionConfiguration::Type, "multiRegionConfiguration", converter: AWS::Deadline::MultiRegionConfiguration

    define_shape_methods
  end

  # The Amazon EC2 instance capabilities.
  class ServiceManagedEc2InstanceCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The amount of vCPU to require for instances in this fleet.
    member v_cpu_count : AWS::Deadline::VCpuCountRange, "vCpuCount", required: true

    # **Required.**
    # The memory, as MiB, for the Amazon EC2 instance type.
    member memory_mi_b : AWS::Deadline::MemoryMiBRange, "memoryMiB", required: true

    # **Required.**
    # The operating system (OS) family.
    member os_family : (AWS::Deadline::ServiceManagedFleetOperatingSystemFamily | ::String), "osFamily", converter: AWS::Deadline::Converters::ServiceManagedFleetOperatingSystemFamily, required: true

    # **Required.**
    # The CPU architecture type.
    member cpu_architecture_type : (AWS::Deadline::CpuArchitectureType | ::String), "cpuArchitectureType", converter: AWS::Deadline::Converters::CpuArchitectureType, required: true

    # The root EBS volume.
    member root_ebs_volume : AWS::Deadline::Ec2EbsVolume, "rootEbsVolume"

    # Describes the GPU accelerator capabilities required for worker host
    # instances in this fleet.
    member accelerator_capabilities : AWS::Deadline::AcceleratorCapabilities, "acceleratorCapabilities"

    # The allowable Amazon EC2 instance types.
    #
    # **Note:**
    #
    # If you specify `allowedInstanceTypes`, you can't specify
    # `excludedInstanceTypes`.
    member allowed_instance_types : ::Array(::String), "allowedInstanceTypes"

    # The instance types to exclude from the fleet.
    #
    # **Note:**
    #
    # If you specify `excludedInstanceTypes`, you can't specify
    # `allowedInstanceTypes`.
    member excluded_instance_types : ::Array(::String), "excludedInstanceTypes"

    # The custom capability amounts to require for instances in this fleet.
    member custom_amounts : ::Array(AWS::Deadline::FleetAmountCapability), "customAmounts"

    # The custom capability attributes to require for instances in this
    # fleet.
    member custom_attributes : ::Array(AWS::Deadline::FleetAttributeCapability), "customAttributes"

    # The software add-ons that the service installs on worker hosts when
    # they launch.
    member software_add_ons : ::Array(AWS::Deadline::FleetSoftwareAddOn), "softwareAddOns"

    define_shape_methods
  end

  # The details of the Amazon EC2 instance market options for a service
  # managed fleet.
  class ServiceManagedEc2InstanceMarketOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon EC2 instance type.
    member type_ : (AWS::Deadline::Ec2MarketType | ::String), "type", converter: AWS::Deadline::Converters::Ec2MarketType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::ServiceManagedFleetOperatingSystemFamily, ServiceManagedFleetOperatingSystemFamily,
    {Windows, "WINDOWS", ""},
    {Linux, "LINUX", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # A string that describes the reason the quota was exceeded.
    member reason : (AWS::Deadline::ServiceQuotaExceededExceptionReason | ::String), "reason", converter: AWS::Deadline::Converters::ServiceQuotaExceededExceptionReason

    # **Required.**
    # The type of the affected resource
    member resource_type : ::String, "resourceType"

    # **Required.**
    # Identifies the service that exceeded the quota.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # Identifies the quota that has been exceeded.
    member quota_code : ::String, "quotaCode"

    # The identifier of the affected resource.
    member resource_id : ::String, "resourceId"

    # Information about the resources in use when the exception was thrown.
    member context : ::Hash(::String, ::String), "context"

    define_shape_methods
  end

  # You exceeded your service quota. Service quotas, also referred to as
  # limits, are the maximum number of service resources or operations for
  # your Amazon Web Services account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::ServiceQuotaExceededExceptionReason, ServiceQuotaExceededExceptionReason,
    {ServiceQuotaExceededException, "SERVICE_QUOTA_EXCEEDED_EXCEPTION", ""},
    {KmsKeyLimitExceeded, "KMS_KEY_LIMIT_EXCEEDED", ""},
    {DependencyLimitExceeded, "DEPENDENCY_LIMIT_EXCEEDED", ""},
  )

  # The definition of the session action.
  module SessionActionDefinition
    module Readers
      define_variant_readers(
        {as_env_enter, Variants::EnvEnter, AWS::Deadline::EnvironmentEnterSessionActionDefinition},
        {as_env_exit, Variants::EnvExit, AWS::Deadline::EnvironmentExitSessionActionDefinition},
        {as_task_run, Variants::TaskRun, AWS::Deadline::TaskRunSessionActionDefinition},
        {as_sync_input_job_attachments, Variants::SyncInputJobAttachments, AWS::Deadline::SyncInputJobAttachmentsSessionActionDefinition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The environment to enter into.
      class EnvEnter
        getter value : AWS::Deadline::EnvironmentEnterSessionActionDefinition

        def initialize(@value : AWS::Deadline::EnvironmentEnterSessionActionDefinition)
        end

        include Readers
        override_variant_reader(as_env_enter, AWS::Deadline::EnvironmentEnterSessionActionDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::EnvironmentEnterSessionActionDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The environment to exit from.
      class EnvExit
        getter value : AWS::Deadline::EnvironmentExitSessionActionDefinition

        def initialize(@value : AWS::Deadline::EnvironmentExitSessionActionDefinition)
        end

        include Readers
        override_variant_reader(as_env_exit, AWS::Deadline::EnvironmentExitSessionActionDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::EnvironmentExitSessionActionDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The task run in the session.
      class TaskRun
        getter value : AWS::Deadline::TaskRunSessionActionDefinition

        def initialize(@value : AWS::Deadline::TaskRunSessionActionDefinition)
        end

        include Readers
        override_variant_reader(as_task_run, AWS::Deadline::TaskRunSessionActionDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::TaskRunSessionActionDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The session action definition for syncing input job attachments.
      class SyncInputJobAttachments
        getter value : AWS::Deadline::SyncInputJobAttachmentsSessionActionDefinition

        def initialize(@value : AWS::Deadline::SyncInputJobAttachmentsSessionActionDefinition)
        end

        include Readers
        override_variant_reader(as_sync_input_job_attachments, AWS::Deadline::SyncInputJobAttachmentsSessionActionDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::SyncInputJobAttachmentsSessionActionDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EnvEnter | Variants::EnvExit | Variants::TaskRun | Variants::SyncInputJobAttachments | Unknown

    define_variant_factories(
      {env_enter, EnvEnter, AWS::Deadline::EnvironmentEnterSessionActionDefinition},
      {env_exit, EnvExit, AWS::Deadline::EnvironmentExitSessionActionDefinition},
      {task_run, TaskRun, AWS::Deadline::TaskRunSessionActionDefinition},
      {sync_input_job_attachments, SyncInputJobAttachments, AWS::Deadline::SyncInputJobAttachmentsSessionActionDefinition},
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
                 when "envEnter"                then Variants::EnvEnter.new(pull)
                 when "envExit"                 then Variants::EnvExit.new(pull)
                 when "taskRun"                 then Variants::TaskRun.new(pull)
                 when "syncInputJobAttachments" then Variants::SyncInputJobAttachments.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SessionActionDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SessionActionDefinition",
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
              in Variants::EnvEnter                then "envEnter"
              in Variants::EnvExit                 then "envExit"
              in Variants::TaskRun                 then "taskRun"
              in Variants::SyncInputJobAttachments then "syncInputJobAttachments"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::SessionActionDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::SessionActionDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::SessionActionDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::SessionActionDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::SessionActionDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  # The details of a session action definition.
  module SessionActionDefinitionSummary
    module Readers
      define_variant_readers(
        {as_env_enter, Variants::EnvEnter, AWS::Deadline::EnvironmentEnterSessionActionDefinitionSummary},
        {as_env_exit, Variants::EnvExit, AWS::Deadline::EnvironmentExitSessionActionDefinitionSummary},
        {as_task_run, Variants::TaskRun, AWS::Deadline::TaskRunSessionActionDefinitionSummary},
        {as_sync_input_job_attachments, Variants::SyncInputJobAttachments, AWS::Deadline::SyncInputJobAttachmentsSessionActionDefinitionSummary},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The environment to enter into.
      class EnvEnter
        getter value : AWS::Deadline::EnvironmentEnterSessionActionDefinitionSummary

        def initialize(@value : AWS::Deadline::EnvironmentEnterSessionActionDefinitionSummary)
        end

        include Readers
        override_variant_reader(as_env_enter, AWS::Deadline::EnvironmentEnterSessionActionDefinitionSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::EnvironmentEnterSessionActionDefinitionSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The environment to exit from.
      class EnvExit
        getter value : AWS::Deadline::EnvironmentExitSessionActionDefinitionSummary

        def initialize(@value : AWS::Deadline::EnvironmentExitSessionActionDefinitionSummary)
        end

        include Readers
        override_variant_reader(as_env_exit, AWS::Deadline::EnvironmentExitSessionActionDefinitionSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::EnvironmentExitSessionActionDefinitionSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The task run.
      class TaskRun
        getter value : AWS::Deadline::TaskRunSessionActionDefinitionSummary

        def initialize(@value : AWS::Deadline::TaskRunSessionActionDefinitionSummary)
        end

        include Readers
        override_variant_reader(as_task_run, AWS::Deadline::TaskRunSessionActionDefinitionSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::TaskRunSessionActionDefinitionSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The session action definition summary for syncing input job
      # attachments.
      class SyncInputJobAttachments
        getter value : AWS::Deadline::SyncInputJobAttachmentsSessionActionDefinitionSummary

        def initialize(@value : AWS::Deadline::SyncInputJobAttachmentsSessionActionDefinitionSummary)
        end

        include Readers
        override_variant_reader(as_sync_input_job_attachments, AWS::Deadline::SyncInputJobAttachmentsSessionActionDefinitionSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Deadline::SyncInputJobAttachmentsSessionActionDefinitionSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EnvEnter | Variants::EnvExit | Variants::TaskRun | Variants::SyncInputJobAttachments | Unknown

    define_variant_factories(
      {env_enter, EnvEnter, AWS::Deadline::EnvironmentEnterSessionActionDefinitionSummary},
      {env_exit, EnvExit, AWS::Deadline::EnvironmentExitSessionActionDefinitionSummary},
      {task_run, TaskRun, AWS::Deadline::TaskRunSessionActionDefinitionSummary},
      {sync_input_job_attachments, SyncInputJobAttachments, AWS::Deadline::SyncInputJobAttachmentsSessionActionDefinitionSummary},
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
                 when "envEnter"                then Variants::EnvEnter.new(pull)
                 when "envExit"                 then Variants::EnvExit.new(pull)
                 when "taskRun"                 then Variants::TaskRun.new(pull)
                 when "syncInputJobAttachments" then Variants::SyncInputJobAttachments.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SessionActionDefinitionSummary",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SessionActionDefinitionSummary",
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
              in Variants::EnvEnter                then "envEnter"
              in Variants::EnvExit                 then "envExit"
              in Variants::TaskRun                 then "taskRun"
              in Variants::SyncInputJobAttachments then "syncInputJobAttachments"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::SessionActionDefinitionSummary::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::SessionActionDefinitionSummary.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::SessionActionDefinitionSummary.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::SessionActionDefinitionSummary.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::SessionActionDefinitionSummary.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::SessionActionStatus, SessionActionStatus,
    {Assigned, "ASSIGNED", ""},
    {Running, "RUNNING", ""},
    {Canceling, "CANCELING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Interrupted, "INTERRUPTED", ""},
    {Canceled, "CANCELED", ""},
    {NeverAttempted, "NEVER_ATTEMPTED", ""},
    {Scheduled, "SCHEDULED", ""},
    {Reclaiming, "RECLAIMING", ""},
    {Reclaimed, "RECLAIMED", ""},
  )

  # The details of a session action.
  class SessionActionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session action ID.
    member session_action_id : ::String, "sessionActionId", required: true

    # **Required.**
    # The status of the session action.
    member status : (AWS::Deadline::SessionActionStatus | ::String), "status", converter: AWS::Deadline::Converters::SessionActionStatus, required: true

    # **Required.**
    # The session action definition.
    member definition : AWS::Deadline::SessionActionDefinitionSummary::Type, "definition", converter: AWS::Deadline::SessionActionDefinitionSummary, required: true

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The Linux timestamp of the last date and time that the session action
    # was updated.
    member worker_updated_at : ::Time, "workerUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The completion percentage for the session action.
    member progress_percent : ::Float32, "progressPercent", converter: AWS::JSON::Float32Converter

    # The list of manifest properties that describe file attachments for the
    # task run.
    member manifests : ::Array(AWS::Deadline::TaskRunManifestPropertiesResponse), "manifests"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_action_id="
      @session_action_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", worker_updated_at="
      @worker_updated_at.inspect(io)
      io << ", progress_percent="
      @progress_percent.inspect(io)
      io << ", manifests="
      @manifests.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::SessionLifecycleStatus, SessionLifecycleStatus,
    {Started, "STARTED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateSucceeded, "UPDATE_SUCCEEDED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Ended, "ENDED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Deadline::SessionLifecycleTargetStatus, SessionLifecycleTargetStatus,
    {Ended, "ENDED", ""},
  )

  # The summary of a session.
  class SessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session ID.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The fleet ID.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The worker ID.
    member worker_id : ::String, "workerId", required: true

    # **Required.**
    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The life cycle status for the session.
    member lifecycle_status : (AWS::Deadline::SessionLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::SessionLifecycleStatus, required: true

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The target life cycle status for the session.
    member target_lifecycle_status : (AWS::Deadline::SessionLifecycleTargetStatus | ::String), "targetLifecycleStatus", converter: AWS::Deadline::Converters::SessionLifecycleTargetStatus

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::SessionsStatisticsAggregationStatus, SessionsStatisticsAggregationStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Timeout, "TIMEOUT", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Specifies the fleet IDs or queue IDs to return statistics. You can specify
  # only fleet IDs or queue IDS, not both.
  module SessionsStatisticsResources
    module Readers
      define_variant_readers(
        {as_queue_ids, Variants::QueueIds, ::Array(::String)},
        {as_fleet_ids, Variants::FleetIds, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # One to 10 queue IDs that specify the queues to return statistics for.
      # If you specify the `queueIds` field, you can't specify the `fleetIds`
      # field.
      class QueueIds
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_queue_ids, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # One to 10 fleet IDs that specify the fleets to return statistics for.
      # If you specify the `fleetIds` field, you can't specify the `queueIds`
      # field.
      class FleetIds
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_fleet_ids, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::QueueIds | Variants::FleetIds | Unknown

    define_variant_factories(
      {queue_ids, QueueIds, ::Array(::String)},
      {fleet_ids, FleetIds, ::Array(::String)},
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
                 when "queueIds" then Variants::QueueIds.new(pull)
                 when "fleetIds" then Variants::FleetIds.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SessionsStatisticsResources",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SessionsStatisticsResources",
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
              in Variants::QueueIds then "queueIds"
              in Variants::FleetIds then "fleetIds"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::SessionsStatisticsResources::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::SessionsStatisticsResources.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::SessionsStatisticsResources.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::SessionsStatisticsResources.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::SessionsStatisticsResources.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  class StartSessionsStatisticsAggregationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the farm that contains queues or fleets to return
    # statistics for.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # A list of fleet IDs or queue IDs to gather statistics for.
    member resource_ids : AWS::Deadline::SessionsStatisticsResources::Type, "resourceIds", converter: AWS::Deadline::SessionsStatisticsResources, required: true

    # **Required.**
    # The Linux timestamp of the date and time that the statistics start.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Linux timestamp of the date and time that the statistics end.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The time zone to use for the statistics. Use UTC notation such as
    # "UTC+8."
    member timezone : ::String, "timezone"

    # The period to aggregate the statistics.
    member period : (AWS::Deadline::Period | ::String), "period", converter: AWS::Deadline::Converters::Period

    # **Required.**
    # The field to use to group the statistics.
    member group_by : ::Array((AWS::Deadline::UsageGroupByField | ::String)), "groupBy", converter: ::JSON::ArrayConverter(AWS::Deadline::Converters::UsageGroupByField), required: true

    # **Required.**
    # One to four statistics to return.
    member statistics : ::Array((AWS::Deadline::UsageStatistic | ::String)), "statistics", converter: ::JSON::ArrayConverter(AWS::Deadline::Converters::UsageStatistic), required: true

    define_shape_methods
  end

  class StartSessionsStatisticsAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the aggregated statistics. Use this identifier
    # with the `GetAggregatedStatisticsForSessions` operation to return the
    # statistics.
    member aggregation_id : ::String, "aggregationId", required: true

    define_shape_methods
  end

  # A list of statistics for a session.
  class Statistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of instances in a list of statistics.
    member count : ::Int32, "count", required: true

    # **Required.**
    # How the statistics should appear in USD. Options include: minimum,
    # maximum, average or sum.
    member cost_in_usd : AWS::Deadline::Stats, "costInUsd", required: true

    # **Required.**
    # The total aggregated runtime.
    member runtime_in_seconds : AWS::Deadline::Stats, "runtimeInSeconds", required: true

    # The queue ID.
    member queue_id : ::String, "queueId"

    # The fleet ID.
    member fleet_id : ::String, "fleetId"

    # The job ID.
    member job_id : ::String, "jobId"

    # The job name.
    member job_name : ::String, "jobName"

    # The user ID.
    member user_id : ::String, "userId"

    # The type of usage for the statistics.
    member usage_type : (AWS::Deadline::UsageType | ::String), "usageType", converter: AWS::Deadline::Converters::UsageType

    # The licensed product.
    member license_product : ::String, "licenseProduct"

    # The type of instance.
    member instance_type : ::String, "instanceType"

    # The start time for the aggregation.
    member aggregation_start_time : ::Time, "aggregationStartTime", converter: AWS::JSON::DateTimeStringConverter

    # The end time for the aggregation.
    member aggregation_end_time : ::Time, "aggregationEndTime", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Web Services Region (for example, `us-west-2`) in which the
    # usage occurred.
    member region : ::String, "region"

    define_shape_methods
  end

  # The minimum, maximum, average, and sum.
  class Stats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum of the usage statistics.
    member min : ::Float64, "min", converter: AWS::JSON::Float64Converter

    # The maximum among the usage statistics.
    member max : ::Float64, "max", converter: AWS::JSON::Float64Converter

    # The average of the usage statistics.
    member avg : ::Float64, "avg", converter: AWS::JSON::Float64Converter

    # The sum of the usage statistics.
    member sum : ::Float64, "sum", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The details outlining the minimum and maximum capability of a step.
  class StepAmountCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the step.
    member name : ::String, "name", required: true

    # The minimum amount.
    member min : ::Float64, "min", converter: AWS::JSON::Float64Converter

    # The maximum amount.
    member max : ::Float64, "max", converter: AWS::JSON::Float64Converter

    # The amount value.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The list of step attributes.
  class StepAttributeCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the step attribute.
    member name : ::String, "name", required: true

    # Requires any of the step attributes in a given list.
    member any_of : ::Array(::String), "anyOf"

    # Requires all of the step attribute values.
    member all_of : ::Array(::String), "allOf"

    define_shape_methods
  end

  # The details of a step consumer.
  class StepConsumer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The step consumer status.
    member status : (AWS::Deadline::DependencyConsumerResolutionStatus | ::String), "status", converter: AWS::Deadline::Converters::DependencyConsumerResolutionStatus, required: true

    define_shape_methods
  end

  # The details of step dependency.
  class StepDependency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The step dependency status.
    member status : (AWS::Deadline::DependencyConsumerResolutionStatus | ::String), "status", converter: AWS::Deadline::Converters::DependencyConsumerResolutionStatus, required: true

    define_shape_methods
  end

  # The details of a step entity.
  class StepDetailsEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The schema version for a step template.
    member schema_version : ::String, "schemaVersion", required: true

    # **Required.**
    # The template for a step.
    member template : ::AWS::Document, "template", required: true

    # **Required.**
    # The dependencies for a step.
    member dependencies : ::Array(::String), "dependencies", required: true

    # The Open Job Description extensions that the step uses. This value is
    # used by the worker agent.
    member extensions : ::Array(::String), "extensions"

    # The resolved symbol table for the step's expressions, serialized as
    # JSON. This value is used by the worker agent.
    member resolved_symbol_table : ::String, "resolvedSymbolTable"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", step_id="
      @step_id.inspect(io)
      io << ", schema_version="
      @schema_version.inspect(io)
      io << ", template="
      io << "[REDACTED]"
      io << ", dependencies="
      @dependencies.inspect(io)
      io << ", extensions="
      @extensions.inspect(io)
      io << ", resolved_symbol_table="
      @resolved_symbol_table.inspect(io)
      io << ">"
    end
  end

  # The details of the step error.
  class StepDetailsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Deadline::JobEntityErrorCode | ::String), "code", converter: AWS::Deadline::Converters::JobEntityErrorCode, required: true

    # **Required.**
    # The error message detailing the error's cause.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The details of identifiers for a step.
  class StepDetailsIdentifiers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The job ID.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::StepLifecycleStatus, StepLifecycleStatus,
    {CreateComplete, "CREATE_COMPLETE", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {UpdateSucceeded, "UPDATE_SUCCEEDED", ""},
  )

  # The details of a step parameter.
  class StepParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the parameter.
    member type_ : (AWS::Deadline::StepParameterType | ::String), "type", converter: AWS::Deadline::Converters::StepParameterType, required: true

    # The configuration for task chunking.
    member chunks : AWS::Deadline::StepParameterChunks, "chunks"

    define_shape_methods
  end

  # Defines how a step parameter range should be divided into chunks.
  class StepParameterChunks
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of tasks to combine into a single chunk by default.
    member default_task_count : ::Int32, "defaultTaskCount", required: true

    # **Required.**
    # Specifies whether the chunked ranges must be contiguous or can have
    # gaps between them.
    member range_constraint : (AWS::Deadline::RangeConstraint | ::String), "rangeConstraint", converter: AWS::Deadline::Converters::RangeConstraint, required: true

    # The number of seconds to aim for when forming chunks.
    member target_runtime_seconds : ::Int32, "targetRuntimeSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::StepParameterType, StepParameterType,
    {Int, "INT", ""},
    {Float, "FLOAT", ""},
    {String, "STRING", ""},
    {Path, "PATH", ""},
    {ChunkInt, "CHUNK_INT", ""},
  )

  # The details of required step capabilities.
  class StepRequiredCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The capability attributes that the step requires.
    member attributes : ::Array(AWS::Deadline::StepAttributeCapability), "attributes", required: true

    # **Required.**
    # The capability amounts that the step requires.
    member amounts : ::Array(AWS::Deadline::StepAmountCapability), "amounts", required: true

    define_shape_methods
  end

  # The details of a step search.
  class StepSearchSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The step ID.
    member step_id : ::String, "stepId"

    # The job ID.
    member job_id : ::String, "jobId"

    # The queue ID.
    member queue_id : ::String, "queueId"

    # The step name.
    member name : ::String, "name"

    # The life cycle status.
    member lifecycle_status : (AWS::Deadline::StepLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::StepLifecycleStatus

    # The life cycle status message.
    member lifecycle_status_message : ::String, "lifecycleStatusMessage"

    # The task run status for the job.
    #
    # - `PENDING` - pending and waiting for resources.
    # - `READY` - ready to be processed.
    # - `ASSIGNED` - assigned and will run next on a worker.
    # - `SCHEDULED` - scheduled to be run on a worker.
    # - `INTERRUPTING` - being interrupted.
    # - `RUNNING` - running on a worker.
    # - `SUSPENDED` - the task is suspended.
    # - `CANCELED` - the task has been canceled.
    # - `FAILED` - the task has failed.
    # - `SUCCEEDED` - the task has succeeded.
    member task_run_status : (AWS::Deadline::TaskRunStatus | ::String), "taskRunStatus", converter: AWS::Deadline::Converters::TaskRunStatus

    # The task status to update the job's tasks to.
    member target_task_run_status : (AWS::Deadline::StepTargetTaskRunStatus | ::String), "targetTaskRunStatus", converter: AWS::Deadline::Converters::StepTargetTaskRunStatus

    # The number of tasks running on the job.
    member task_run_status_counts : ::Hash((AWS::Deadline::TaskRunStatus | ::String), ::Int32), "taskRunStatusCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Deadline::TaskRunStatus, AWS::JSON::IdentityConverter(::Int32))

    # The total number of times tasks from the step failed and were retried.
    member task_failure_retry_count : ::Int32, "taskFailureRetryCount"

    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that created this resource.
    member created_by : ::String, "createdBy"

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The parameters and combination expressions for the search.
    member parameter_space : AWS::Deadline::ParameterSpace, "parameterSpace"

    define_shape_methods
  end

  # The details for a step.
  class StepSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The name of the step.
    member name : ::String, "name", required: true

    # **Required.**
    # The life cycle status.
    member lifecycle_status : (AWS::Deadline::StepLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::StepLifecycleStatus, required: true

    # **Required.**
    # The task run status for the job.
    #
    # - `PENDING` - pending and waiting for resources.
    # - `READY` - ready to process.
    # - `ASSIGNED` - assigned and will run next on a worker.
    # - `SCHEDULED` - scheduled to run on a worker.
    # - `INTERRUPTING` - being interrupted.
    # - `RUNNING` - running on a worker.
    # - `SUSPENDED` - the task is suspended.
    # - `CANCELED` - the task has been canceled.
    # - `FAILED` - the task has failed.
    # - `SUCCEEDED` - the task has succeeded.
    member task_run_status : (AWS::Deadline::TaskRunStatus | ::String), "taskRunStatus", converter: AWS::Deadline::Converters::TaskRunStatus, required: true

    # **Required.**
    # The number of tasks running on the job.
    member task_run_status_counts : ::Hash((AWS::Deadline::TaskRunStatus | ::String), ::Int32), "taskRunStatusCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Deadline::TaskRunStatus, AWS::JSON::IdentityConverter(::Int32)), required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # A message that describes the lifecycle of the step.
    member lifecycle_status_message : ::String, "lifecycleStatusMessage"

    # The total number of times tasks from the step failed and were retried.
    member task_failure_retry_count : ::Int32, "taskFailureRetryCount"

    # The task status to update the job's tasks to.
    member target_task_run_status : (AWS::Deadline::StepTargetTaskRunStatus | ::String), "targetTaskRunStatus", converter: AWS::Deadline::Converters::StepTargetTaskRunStatus

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The number of dependencies for the step.
    member dependency_counts : AWS::Deadline::DependencyCounts, "dependencyCounts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::StepTargetTaskRunStatus, StepTargetTaskRunStatus,
    {Ready, "READY", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Canceled, "CANCELED", ""},
    {Suspended, "SUSPENDED", ""},
    {Pending, "PENDING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Deadline::StorageProfileOperatingSystemFamily, StorageProfileOperatingSystemFamily,
    {Windows, "WINDOWS", ""},
    {Linux, "LINUX", ""},
    {Macos, "MACOS", ""},
  )

  # The details of a storage profile.
  class StorageProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The storage profile ID.
    member storage_profile_id : ::String, "storageProfileId", required: true

    # **Required.**
    # The display name of the storage profile summary to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The operating system (OS) family.
    member os_family : (AWS::Deadline::StorageProfileOperatingSystemFamily | ::String), "osFamily", converter: AWS::Deadline::Converters::StorageProfileOperatingSystemFamily, required: true

    define_shape_methods
  end

  # Searches for a particular string.
  class StringFilterExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The field name to search.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of comparison to use for this search. Only `EQUAL` and
    # `NOT_EQUAL` are supported.
    member operator : (AWS::Deadline::ComparisonOperator | ::String), "operator", converter: AWS::Deadline::Converters::ComparisonOperator, required: true

    # **Required.**
    # The string to search for.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Searches for a particular list of strings.
  class StringListFilterExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The field name to search.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of comparison to use for this search. Only `ANY_EQUALS` and
    # `ALL_NOT_EQUALS` are supported.
    member operator : (AWS::Deadline::ComparisonOperator | ::String), "operator", converter: AWS::Deadline::Converters::ComparisonOperator, required: true

    # **Required.**
    # The list of string values to search for.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # The session action definition for syncing input job attachments.
  class SyncInputJobAttachmentsSessionActionDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The step ID for the sync input job attachments session action.
    member step_id : ::String, "stepId"

    define_shape_methods
  end

  # The summary of the session action definition for syncing input job
  # attachments.
  class SyncInputJobAttachmentsSessionActionDefinitionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The step ID for the sync input job attachments session action summary.
    member step_id : ::String, "stepId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::TagPropagationMode, TagPropagationMode,
    {NoPropagation, "NO_PROPAGATION", ""},
    {PropagateTagsToWorkersAtLaunch, "PROPAGATE_TAGS_TO_WORKERS_AT_LAUNCH", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to apply tags to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # Each tag consists of a tag key and a tag value. Tag keys and values
    # are both required, but tag values can be empty strings.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The data types for the task parameters.
  module TaskParameterValue
    module Readers
      define_variant_readers(
        {as_int, Variants::Int_, ::String},
        {as_float, Variants::Float_, ::String},
        {as_string, Variants::String_, ::String},
        {as_path, Variants::Path, ::String},
        {as_chunk_int, Variants::ChunkInt, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A signed integer represented as a string.
      class Int_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_int, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A double precision IEEE-754 floating point number represented as a
      # string.
      class Float_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_float, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A UTF-8 string.
      class String_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A file system path represented as a string.
      class Path
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_path, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A range (for example 1-10) or selection of specific (for example
      # 1,3,7,8,10) integers represented as a string.
      class ChunkInt
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_chunk_int, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Int_ | Variants::Float_ | Variants::String_ | Variants::Path | Variants::ChunkInt | Unknown

    define_variant_factories(
      {int, Int_, ::String},
      {float, Float_, ::String},
      {string, String_, ::String},
      {path, Path, ::String},
      {chunk_int, ChunkInt, ::String},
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
                 when "int"      then Variants::Int_.new(pull)
                 when "float"    then Variants::Float_.new(pull)
                 when "string"   then Variants::String_.new(pull)
                 when "path"     then Variants::Path.new(pull)
                 when "chunkInt" then Variants::ChunkInt.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TaskParameterValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TaskParameterValue",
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
              in Variants::Int_     then "int"
              in Variants::Float_   then "float"
              in Variants::String_  then "string"
              in Variants::Path     then "path"
              in Variants::ChunkInt then "chunkInt"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::TaskParameterValue::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::TaskParameterValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::TaskParameterValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::TaskParameterValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::TaskParameterValue.to_json(__v, json) } }
        end
      end
    end
  end

  # The output manifest properties reported by the worker agent for a
  # completed task run.
  class TaskRunManifestPropertiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The manifest file path.
    member output_manifest_path : ::String, "outputManifestPath"

    # The hash value of the file.
    member output_manifest_hash : ::String, "outputManifestHash"

    define_shape_methods
  end

  # The manifest properties for a task run, corresponding to the manifest
  # properties in the job.
  class TaskRunManifestPropertiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The manifest file path.
    member output_manifest_path : ::String, "outputManifestPath"

    # The hash value of the file.
    member output_manifest_hash : ::String, "outputManifestHash"

    define_shape_methods
  end

  # The task, step, and parameters for the task run in the session action.
  class TaskRunSessionActionDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", required: true

    # **Required.**
    # The task parameters.
    member parameters : ::Hash(::String, AWS::Deadline::TaskParameterValue::Type), "parameters", converter: AWS::Deadline::TaskParameterValue::JSONHashValueConverter, required: true

    # The task ID.
    member task_id : ::String, "taskId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " step_id="
      @step_id.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", task_id="
      @task_id.inspect(io)
      io << ">"
    end
  end

  # The details of a task run in a session action.
  class TaskRunSessionActionDefinitionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The step ID.
    member step_id : ::String, "stepId", required: true

    # The task ID.
    member task_id : ::String, "taskId"

    # The parameters of a task run in a session action.
    member parameters : ::Hash(::String, AWS::Deadline::TaskParameterValue::Type), "parameters", converter: AWS::Deadline::TaskParameterValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " step_id="
      @step_id.inspect(io)
      io << ", task_id="
      @task_id.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::TaskRunStatus, TaskRunStatus,
    {Pending, "PENDING", ""},
    {Ready, "READY", ""},
    {Assigned, "ASSIGNED", ""},
    {Starting, "STARTING", ""},
    {Scheduled, "SCHEDULED", ""},
    {Interrupting, "INTERRUPTING", ""},
    {Running, "RUNNING", ""},
    {Suspended, "SUSPENDED", ""},
    {Canceled, "CANCELED", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {NotCompatible, "NOT_COMPATIBLE", ""},
  )

  # The details of a task search.
  class TaskSearchSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The task ID.
    member task_id : ::String, "taskId"

    # The step ID.
    member step_id : ::String, "stepId"

    # The job ID.
    member job_id : ::String, "jobId"

    # The queue ID.
    member queue_id : ::String, "queueId"

    # The run status of the task.
    member run_status : (AWS::Deadline::TaskRunStatus | ::String), "runStatus", converter: AWS::Deadline::Converters::TaskRunStatus

    # The run status that the task is being updated to.
    member target_run_status : (AWS::Deadline::TaskTargetRunStatus | ::String), "targetRunStatus", converter: AWS::Deadline::Converters::TaskTargetRunStatus

    # The parameters to search for.
    member parameters : ::Hash(::String, AWS::Deadline::TaskParameterValue::Type), "parameters", converter: AWS::Deadline::TaskParameterValue::JSONHashValueConverter

    # The number of times that the task failed and was retried.
    member failure_retry_count : ::Int32, "failureRetryCount"

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The latest session action ID for the task.
    member latest_session_action_id : ::String, "latestSessionActionId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_id="
      @task_id.inspect(io)
      io << ", step_id="
      @step_id.inspect(io)
      io << ", job_id="
      @job_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", run_status="
      @run_status.inspect(io)
      io << ", target_run_status="
      @target_run_status.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", failure_retry_count="
      @failure_retry_count.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", latest_session_action_id="
      @latest_session_action_id.inspect(io)
      io << ">"
    end
  end

  # The details of a task.
  class TaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The task ID.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The run status of the task.
    member run_status : (AWS::Deadline::TaskRunStatus | ::String), "runStatus", converter: AWS::Deadline::Converters::TaskRunStatus, required: true

    # The run status on which the started.
    member target_run_status : (AWS::Deadline::TaskTargetRunStatus | ::String), "targetRunStatus", converter: AWS::Deadline::Converters::TaskTargetRunStatus

    # The number of times that the task failed and was retried.
    member failure_retry_count : ::Int32, "failureRetryCount"

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The latest session action ID for the task.
    member latest_session_action_id : ::String, "latestSessionActionId"

    # The task parameters.
    member parameters : ::Hash(::String, AWS::Deadline::TaskParameterValue::Type), "parameters", converter: AWS::Deadline::TaskParameterValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_id="
      @task_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", run_status="
      @run_status.inspect(io)
      io << ", target_run_status="
      @target_run_status.inspect(io)
      io << ", failure_retry_count="
      @failure_retry_count.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", updated_by="
      @updated_by.inspect(io)
      io << ", latest_session_action_id="
      @latest_session_action_id.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::TaskTargetRunStatus, TaskTargetRunStatus,
    {Ready, "READY", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Canceled, "CANCELED", ""},
    {Suspended, "SUSPENDED", ""},
    {Pending, "PENDING", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # Identifies the service that is being throttled.
    member service_code : ::String, "serviceCode"

    # Identifies the quota that is being throttled.
    member quota_code : ::String, "quotaCode"

    # The number of seconds a client should wait before retrying the
    # request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    # Information about the resources in use when the exception was thrown.
    member context : ::Hash(::String, ::String), "context"

    define_shape_methods
  end

  # Your request exceeded a request rate quota.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to remove the tag from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # They keys of the tag.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateBudgetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the budget to update.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The budget ID to update.
    member budget_id : ::String, "budgetId", ignore_serialize: true, required: true, http: {location: :label, wire: "budgetId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # The display name of the budget to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName"

    # The description of the budget to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # Updates the status of the budget.
    #
    # - `ACTIVE` - The budget is being evaluated.
    # - `INACTIVE` - The budget is inactive. This can include Expired,
    #   Canceled, or deleted Deleted statuses.
    member status : (AWS::Deadline::BudgetStatus | ::String), "status", converter: AWS::Deadline::Converters::BudgetStatus

    # The dollar limit to update on the budget. Based on consumed usage.
    member approximate_dollar_limit : ::Float32, "approximateDollarLimit", converter: AWS::JSON::Float32Converter

    # The budget actions to add. Budget actions specify what happens when
    # the budget runs out.
    member actions_to_add : ::Array(AWS::Deadline::BudgetActionToAdd), "actionsToAdd"

    # The budget actions to remove from the budget.
    member actions_to_remove : ::Array(AWS::Deadline::BudgetActionToRemove), "actionsToRemove"

    # The schedule to update.
    member schedule : AWS::Deadline::BudgetSchedule::Type, "schedule", converter: AWS::Deadline::BudgetSchedule

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", budget_id="
      @budget_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", approximate_dollar_limit="
      @approximate_dollar_limit.inspect(io)
      io << ", actions_to_add="
      io << "[REDACTED]"
      io << ", actions_to_remove="
      @actions_to_remove.inspect(io)
      io << ", schedule="
      @schedule.inspect(io)
      io << ">"
    end
  end

  class UpdateBudgetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateFarmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to update.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # The display name of the farm to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName"

    # The description of the farm to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # A multiplier applied to the farm's calculated costs for usage data and
    # budget tracking. A value less than 1 represents a discount, a value
    # greater than 1 represents a premium, and a value of 1 represents no
    # adjustment.
    member cost_scale_factor : ::Float32, "costScaleFactor", converter: AWS::JSON::Float32Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", cost_scale_factor="
      @cost_scale_factor.inspect(io)
      io << ">"
    end
  end

  class UpdateFarmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to update.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID to update.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # The display name of the fleet to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName"

    # The description of the fleet to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # The IAM role ARN that the fleet's workers assume while running jobs.
    member role_arn : ::String, "roleArn"

    # The minimum number of workers in the fleet.
    member min_worker_count : ::Int32, "minWorkerCount"

    # The maximum number of workers in the fleet.
    #
    # Deadline Cloud limits the number of workers to less than or equal to
    # the fleet's maximum worker count. The service maintains eventual
    # consistency for the worker count. If you make multiple rapid calls to
    # `CreateWorker` before the field updates, you might exceed your fleet's
    # maximum worker count. For example, if your `maxWorkerCount` is 10 and
    # you currently have 9 workers, making two quick `CreateWorker` calls
    # might successfully create 2 workers instead of 1, resulting in 11
    # total workers.
    member max_worker_count : ::Int32, "maxWorkerCount"

    # The fleet configuration to update. The new configuration replaces the
    # existing one, so include every setting you want to keep. Settings that
    # you omit revert to their defaults.
    member configuration : AWS::Deadline::FleetConfiguration::Type, "configuration", converter: AWS::Deadline::FleetConfiguration

    # Provides a script that runs as a worker is starting up that you can
    # use to provide additional configuration for workers in your fleet.
    member host_configuration : AWS::Deadline::HostConfiguration, "hostConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", fleet_id="
      @fleet_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", min_worker_count="
      @min_worker_count.inspect(io)
      io << ", max_worker_count="
      @max_worker_count.inspect(io)
      io << ", configuration="
      @configuration.inspect(io)
      io << ", host_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::UpdateJobLifecycleStatus, UpdateJobLifecycleStatus,
    {Archived, "ARCHIVED", ""},
  )

  class UpdateJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the job to update.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID of the job to update.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID to update.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # The task status to update the job's tasks to.
    member target_task_run_status : (AWS::Deadline::JobTargetTaskRunStatus | ::String), "targetTaskRunStatus", converter: AWS::Deadline::Converters::JobTargetTaskRunStatus

    # The updated job priority.
    member priority : ::Int32, "priority"

    # The number of task failures before the job stops running and is marked
    # as `FAILED`.
    member max_failed_tasks_count : ::Int32, "maxFailedTasksCount"

    # The maximum number of retries for a job.
    member max_retries_per_task : ::Int32, "maxRetriesPerTask"

    # The status of a job in its lifecycle. When you change the status of
    # the job to `ARCHIVED`, the job can't be scheduled or archived.
    #
    # **Important:**
    #
    # An archived jobs and its steps and tasks are deleted after 120 days.
    # The job can't be recovered.
    member lifecycle_status : (AWS::Deadline::UpdateJobLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::UpdateJobLifecycleStatus

    # The maximum number of worker hosts that can concurrently process a
    # job. When the `maxWorkerCount` is reached, no more workers will be
    # assigned to process the job, even if the fleets assigned to the job's
    # queue has available workers.
    #
    # You can't set the `maxWorkerCount` to 0. If you set it to -1, there is
    # no maximum number of workers.
    #
    # If you don't specify the `maxWorkerCount`, the default is -1.
    #
    # The maximum number of workers that can process tasks in the job.
    member max_worker_count : ::Int32, "maxWorkerCount"

    # The updated job name.
    member name : ::String, "name"

    # The updated job description.
    member description : ::String, "description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", job_id="
      @job_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", target_task_run_status="
      @target_task_run_status.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", max_failed_tasks_count="
      @max_failed_tasks_count.inspect(io)
      io << ", max_retries_per_task="
      @max_retries_per_task.inspect(io)
      io << ", lifecycle_status="
      @lifecycle_status.inspect(io)
      io << ", max_worker_count="
      @max_worker_count.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the farm that contains the limit.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The unique identifier of the limit to update.
    member limit_id : ::String, "limitId", ignore_serialize: true, required: true, http: {location: :label, wire: "limitId"}

    # The new display name of the limit.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName"

    # The new description of the limit.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # The maximum number of resources constrained by this limit. When all of
    # the resources are in use, steps that require the limit won't be
    # scheduled until the resource is available.
    #
    # If more than the new maximum number is currently in use, running jobs
    # finish but no new jobs are started until the number of resources in
    # use is below the new maximum number.
    #
    # The `maxCount` must not be 0. If the value is -1, there is no
    # restriction on the number of resources that can be acquired for this
    # limit.
    member max_count : ::Int32, "maxCount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", limit_id="
      @limit_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", max_count="
      @max_count.inspect(io)
      io << ">"
    end
  end

  class UpdateLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the monitor to update.
    member monitor_id : ::String, "monitorId", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorId"}

    # The new value of the subdomain to use when forming the monitor URL.
    member subdomain : ::String, "subdomain"

    # The new value to use for the monitor's display name.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName"

    # The Amazon Resource Name of the new IAM role to use with the monitor.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  class UpdateMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMonitorSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the monitor to update settings for.
    member monitor_id : ::String, "monitorId", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorId"}

    # **Required.**
    # The monitor settings to update as key-value pairs. Keys present in the
    # request are upserted; keys absent are left unchanged. Send an empty
    # string value to delete a key.
    member settings : ::Hash(::String, ::String), "settings", required: true

    define_shape_methods
  end

  class UpdateMonitorSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateQueueEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID of the queue environment to update.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID of the queue environment to update.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The queue environment ID to update.
    member queue_environment_id : ::String, "queueEnvironmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueEnvironmentId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # The priority to update.
    member priority : ::Int32, "priority"

    # The template type to update.
    member template_type : (AWS::Deadline::EnvironmentTemplateType | ::String), "templateType", converter: AWS::Deadline::Converters::EnvironmentTemplateType

    # The template to update.
    member template : ::String, "template"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", queue_environment_id="
      @queue_environment_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", template_type="
      @template_type.inspect(io)
      io << ", template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateQueueEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateQueueFleetAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to update.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID to update.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The fleet ID to update.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # The status to update.
    member status : (AWS::Deadline::UpdateQueueFleetAssociationStatus | ::String), "status", converter: AWS::Deadline::Converters::UpdateQueueFleetAssociationStatus, required: true

    define_shape_methods
  end

  class UpdateQueueFleetAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::UpdateQueueFleetAssociationStatus, UpdateQueueFleetAssociationStatus,
    {Active, "ACTIVE", ""},
    {StopSchedulingAndCompleteTasks, "STOP_SCHEDULING_AND_COMPLETE_TASKS", ""},
    {StopSchedulingAndCancelTasks, "STOP_SCHEDULING_AND_CANCEL_TASKS", ""},
  )

  class UpdateQueueLimitAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the farm that contains the associated queues
    # and limits.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The unique identifier of the queue associated to the limit.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The unique identifier of the limit associated to the queue.
    member limit_id : ::String, "limitId", ignore_serialize: true, required: true, http: {location: :label, wire: "limitId"}

    # **Required.**
    # Sets the status of the limit. You can mark the limit active, or you
    # can stop usage of the limit and either complete existing tasks or
    # cancel any existing tasks immediately.
    member status : (AWS::Deadline::UpdateQueueLimitAssociationStatus | ::String), "status", converter: AWS::Deadline::Converters::UpdateQueueLimitAssociationStatus, required: true

    define_shape_methods
  end

  class UpdateQueueLimitAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::UpdateQueueLimitAssociationStatus, UpdateQueueLimitAssociationStatus,
    {Active, "ACTIVE", ""},
    {StopLimitUsageAndCompleteTasks, "STOP_LIMIT_USAGE_AND_COMPLETE_TASKS", ""},
    {StopLimitUsageAndCancelTasks, "STOP_LIMIT_USAGE_AND_CANCEL_TASKS", ""},
  )

  class UpdateQueueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to update in the queue.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID to update.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # The idempotency token to update in the queue.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # The display name of the queue to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName"

    # The description of the queue to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member description : ::String, "description"

    # The default action to take for a queue update if a budget isn't
    # configured.
    member default_budget_action : (AWS::Deadline::DefaultQueueBudgetAction | ::String), "defaultBudgetAction", converter: AWS::Deadline::Converters::DefaultQueueBudgetAction

    # The job attachment settings to update for the queue.
    member job_attachment_settings : AWS::Deadline::JobAttachmentSettings, "jobAttachmentSettings"

    # The IAM role ARN that's used to run jobs from this queue.
    member role_arn : ::String, "roleArn"

    # Update the jobs in the queue to run as a specified POSIX user.
    member job_run_as_user : AWS::Deadline::JobRunAsUser, "jobRunAsUser"

    # The required file system location names to add to the queue.
    member required_file_system_location_names_to_add : ::Array(::String), "requiredFileSystemLocationNamesToAdd"

    # The required file system location names to remove from the queue.
    member required_file_system_location_names_to_remove : ::Array(::String), "requiredFileSystemLocationNamesToRemove"

    # The storage profile IDs to add.
    member allowed_storage_profile_ids_to_add : ::Array(::String), "allowedStorageProfileIdsToAdd"

    # The storage profile ID to remove.
    member allowed_storage_profile_ids_to_remove : ::Array(::String), "allowedStorageProfileIdsToRemove"

    # The scheduling configuration for the queue. This configuration
    # determines how workers are assigned to jobs in the queue.
    #
    # When updating the scheduling configuration, the entire configuration
    # is replaced.
    #
    # In-progress tasks run to completion before the new scheduling
    # configuration takes effect.
    member scheduling_configuration : AWS::Deadline::SchedulingConfiguration::Type, "schedulingConfiguration", converter: AWS::Deadline::SchedulingConfiguration

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", queue_id="
      @queue_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", default_budget_action="
      @default_budget_action.inspect(io)
      io << ", job_attachment_settings="
      @job_attachment_settings.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", job_run_as_user="
      @job_run_as_user.inspect(io)
      io << ", required_file_system_location_names_to_add="
      @required_file_system_location_names_to_add.inspect(io)
      io << ", required_file_system_location_names_to_remove="
      @required_file_system_location_names_to_remove.inspect(io)
      io << ", allowed_storage_profile_ids_to_add="
      @allowed_storage_profile_ids_to_add.inspect(io)
      io << ", allowed_storage_profile_ids_to_remove="
      @allowed_storage_profile_ids_to_remove.inspect(io)
      io << ", scheduling_configuration="
      @scheduling_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateQueueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to update in the session.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID to update in the session.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID to update in the session.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The session ID to update.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The life cycle status to update in the session.
    member target_lifecycle_status : (AWS::Deadline::SessionLifecycleTargetStatus | ::String), "targetLifecycleStatus", converter: AWS::Deadline::Converters::SessionLifecycleTargetStatus, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to update.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID to update.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID to update.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The step ID to update.
    member step_id : ::String, "stepId", ignore_serialize: true, required: true, http: {location: :label, wire: "stepId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The task status to update the step's tasks to.
    member target_task_run_status : (AWS::Deadline::StepTargetTaskRunStatus | ::String), "targetTaskRunStatus", converter: AWS::Deadline::Converters::StepTargetTaskRunStatus, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateStorageProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to update.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The storage profile ID to update.
    member storage_profile_id : ::String, "storageProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "storageProfileId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # The display name of the storage profile to update.
    #
    # **Important:**
    #
    # This field can store any content. Escape or encode this content before
    # displaying it on a webpage or any other system that might interpret
    # the content of this field.
    member display_name : ::String, "displayName"

    # The OS system to update.
    member os_family : (AWS::Deadline::StorageProfileOperatingSystemFamily | ::String), "osFamily", converter: AWS::Deadline::Converters::StorageProfileOperatingSystemFamily

    # The file system location names to add.
    member file_system_locations_to_add : ::Array(AWS::Deadline::FileSystemLocation), "fileSystemLocationsToAdd"

    # The file system location names to remove.
    member file_system_locations_to_remove : ::Array(AWS::Deadline::FileSystemLocation), "fileSystemLocationsToRemove"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", storage_profile_id="
      @storage_profile_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", os_family="
      @os_family.inspect(io)
      io << ", file_system_locations_to_add="
      io << "[REDACTED]"
      io << ", file_system_locations_to_remove="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateStorageProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to update.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The queue ID to update.
    member queue_id : ::String, "queueId", ignore_serialize: true, required: true, http: {location: :label, wire: "queueId"}

    # **Required.**
    # The job ID to update.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The step ID to update.
    member step_id : ::String, "stepId", ignore_serialize: true, required: true, http: {location: :label, wire: "stepId"}

    # **Required.**
    # The task ID to update.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    # The unique token which the server uses to recognize retries of the
    # same request.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Client-Token"}

    # **Required.**
    # The run status with which to start the task.
    member target_run_status : (AWS::Deadline::TaskTargetRunStatus | ::String), "targetRunStatus", converter: AWS::Deadline::Converters::TaskTargetRunStatus, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateWorkerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to update.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID to update.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # The worker ID to update.
    member worker_id : ::String, "workerId", ignore_serialize: true, required: true, http: {location: :label, wire: "workerId"}

    # The worker status to update.
    member status : (AWS::Deadline::UpdatedWorkerStatus | ::String), "status", converter: AWS::Deadline::Converters::UpdatedWorkerStatus

    # The worker capabilities to update.
    member capabilities : AWS::Deadline::WorkerCapabilities, "capabilities"

    # The host properties to update.
    member host_properties : AWS::Deadline::HostPropertiesRequest, "hostProperties"

    define_shape_methods
  end

  class UpdateWorkerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The worker log to update.
    member log : AWS::Deadline::LogConfiguration, "log"

    # The script that runs as a worker is starting up that you can use to
    # provide additional configuration for workers in your fleet.
    member host_configuration : AWS::Deadline::HostConfiguration, "hostConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " log="
      @log.inspect(io)
      io << ", host_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateWorkerScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The farm ID to update.
    member farm_id : ::String, "farmId", ignore_serialize: true, required: true, http: {location: :label, wire: "farmId"}

    # **Required.**
    # The fleet ID to update.
    member fleet_id : ::String, "fleetId", ignore_serialize: true, required: true, http: {location: :label, wire: "fleetId"}

    # **Required.**
    # The worker ID to update.
    member worker_id : ::String, "workerId", ignore_serialize: true, required: true, http: {location: :label, wire: "workerId"}

    # The session actions associated with the worker schedule to update.
    member updated_session_actions : ::Hash(::String, AWS::Deadline::UpdatedSessionActionInfo), "updatedSessionActions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " farm_id="
      @farm_id.inspect(io)
      io << ", fleet_id="
      @fleet_id.inspect(io)
      io << ", worker_id="
      @worker_id.inspect(io)
      io << ", updated_session_actions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateWorkerScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The assigned sessions to update.
    member assigned_sessions : ::Hash(::String, AWS::Deadline::AssignedSession), "assignedSessions", required: true

    # **Required.**
    # The session actions associated with the worker schedule to cancel.
    member cancel_session_actions : ::Hash(::String, ::Array(::String)), "cancelSessionActions", required: true

    # **Required.**
    # Updates the time interval (in seconds) for the schedule.
    member update_interval_seconds : ::Int32, "updateIntervalSeconds", required: true

    # The status to update the worker to.
    member desired_worker_status : (AWS::Deadline::DesiredWorkerStatus | ::String), "desiredWorkerStatus", converter: AWS::Deadline::Converters::DesiredWorkerStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assigned_sessions="
      io << "[REDACTED]"
      io << ", cancel_session_actions="
      @cancel_session_actions.inspect(io)
      io << ", update_interval_seconds="
      @update_interval_seconds.inspect(io)
      io << ", desired_worker_status="
      @desired_worker_status.inspect(io)
      io << ">"
    end
  end

  # The updated session action information as it relates to completion and
  # progress of the session.
  class UpdatedSessionActionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of the session upon completion.
    member completed_status : (AWS::Deadline::CompletedStatus | ::String), "completedStatus", converter: AWS::Deadline::Converters::CompletedStatus

    # The process exit code. The default Deadline Cloud worker agent
    # converts unsigned 32-bit exit codes to signed 32-bit exit codes.
    member process_exit_code : ::Int32, "processExitCode"

    # A message to indicate the progress of the updated session action.
    member progress_message : ::String, "progressMessage"

    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The updated time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The percentage completed.
    member progress_percent : ::Float32, "progressPercent", converter: AWS::JSON::Float32Converter

    # A list of output manifest properties reported by the worker agent,
    # with each entry corresponding to a manifest property in the job.
    member manifests : ::Array(AWS::Deadline::TaskRunManifestPropertiesRequest), "manifests"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " completed_status="
      @completed_status.inspect(io)
      io << ", process_exit_code="
      @process_exit_code.inspect(io)
      io << ", progress_message="
      io << "[REDACTED]"
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", progress_percent="
      @progress_percent.inspect(io)
      io << ", manifests="
      @manifests.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::UpdatedWorkerStatus, UpdatedWorkerStatus,
    {Started, "STARTED", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Deadline::UsageGroupByField, UsageGroupByField,
    {QueueId, "QUEUE_ID", ""},
    {FleetId, "FLEET_ID", ""},
    {JobId, "JOB_ID", ""},
    {UserId, "USER_ID", ""},
    {UsageType, "USAGE_TYPE", ""},
    {InstanceType, "INSTANCE_TYPE", ""},
    {LicenseProduct, "LICENSE_PRODUCT", ""},
    {Region, "REGION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Deadline::UsageStatistic, UsageStatistic,
    {Sum, "SUM", ""},
    {Min, "MIN", ""},
    {Max, "MAX", ""},
    {Avg, "AVG", ""},
  )

  # The usage details of the allotted budget.
  module UsageTrackingResource
    module Readers
      define_variant_readers(
        {as_queue_id, Variants::QueueId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The queue ID.
      class QueueId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_queue_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::QueueId | Unknown

    define_variant_factories(
      {queue_id, QueueId, ::String},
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
                 when "queueId" then Variants::QueueId.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UsageTrackingResource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UsageTrackingResource",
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
              in Variants::QueueId then "queueId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Deadline::UsageTrackingResource::Unknown"))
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
        pull.read_array { arr << ::AWS::Deadline::UsageTrackingResource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Deadline::UsageTrackingResource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Deadline::UsageTrackingResource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Deadline::UsageTrackingResource.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::UsageType, UsageType,
    {Compute, "COMPUTE", ""},
    {License, "LICENSE", ""},
    {PersistentVolume, "PERSISTENT_VOLUME", ""},
    {ComputeIdle, "COMPUTE_IDLE", ""},
  )

  # Allows setting a specific user's job to run first.
  class UserJobsFirst
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The user's ID.
    member user_identity_id : ::String, "userIdentityId", required: true

    define_shape_methods
  end

  # The allowable range of vCPU processing power for the fleet.
  class VCpuCountRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum amount of vCPU.
    member min : ::Int32, "min", required: true

    # The maximum amount of vCPU.
    member max : ::Int32, "max"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason that the request failed validation.
    member reason : (AWS::Deadline::ValidationExceptionReason | ::String), "reason", converter: AWS::Deadline::Converters::ValidationExceptionReason

    # A list of fields that failed validation.
    member field_list : ::Array(AWS::Deadline::ValidationExceptionField), "fieldList"

    # Information about the resources in use when the exception was thrown.
    member context : ::Hash(::String, ::String), "context"

    define_shape_methods
  end

  # The request isn't valid. This can occur if your request contains
  # malformed JSON or unsupported characters.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The details of a validation exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the validation exception.
    member name : ::String, "name", required: true

    # **Required.**
    # The error message for the validation exception.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )

  # The state of a persistent volume.
  ::AWS::Core.define_aws_enum(::AWS::Deadline::VolumeState, VolumeState,
    {PendingCreation, "PENDING_CREATION", ""},
    {PendingAttachment, "PENDING_ATTACHMENT", ""},
    {InUse, "IN_USE", ""},
    {Available, "AVAILABLE", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
  )

  # The summary of a persistent volume.
  class VolumeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The volume ID.
    member volume_id : ::String, "volumeId", required: true

    # **Required.**
    # The farm ID of the farm that contains the fleet.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The fleet ID of the fleet that contains the volume.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The state of the volume.
    member state : (AWS::Deadline::VolumeState | ::String), "state", converter: AWS::Deadline::Converters::VolumeState, required: true

    # **Required.**
    # The volume size in GiB.
    member size_gi_b : ::Int32, "sizeGiB", required: true

    # **Required.**
    # The Availability Zone ID of the volume.
    member availability_zone_id : ::String, "availabilityZoneId", required: true

    # The worker ID of the worker the volume is attached to.
    member attached_worker_id : ::String, "attachedWorkerId"

    define_shape_methods
  end

  # The configuration options for a service managed fleet's VPC.
  class VpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARNs of the VPC Lattice resource configurations attached to the
    # fleet.
    member resource_configuration_arns : ::Array(::String), "resourceConfigurationArns"

    define_shape_methods
  end

  # Configuration for weighted balanced scheduling. Workers are assigned to
  # jobs based on a weighted formula:
  #
  # `weight = (priority * priorityWeight) + (errors * errorWeight) +
  # ((currentTime - submissionTime) * submissionTimeWeight) +
  # ((renderingTasks - renderingTaskBuffer) * renderingTaskWeight)`
  #
  # The job with the highest calculated weight is scheduled first. Workers
  # are distributed evenly amongst jobs with the same weight.
  class WeightedBalancedSchedulingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The weight applied to job priority in the scheduling formula. Higher
    # values give more influence to job priority. A value of `0` means
    # priority is ignored. The default value is `100.0`.
    member priority_weight : ::Float64, "priorityWeight", default: 100.0, converter: AWS::JSON::Float64Converter

    # The weight applied to the number of errors on a job. A negative value
    # means jobs without errors are scheduled first. A value of `0` means
    # errors are ignored. The default value is `-10.0`.
    member error_weight : ::Float64, "errorWeight", default: -10.0, converter: AWS::JSON::Float64Converter

    # The weight applied to job submission time. A positive value means
    # earlier jobs are scheduled first. A value of `0` means submission time
    # is ignored. The default value is `3.0`.
    member submission_time_weight : ::Float64, "submissionTimeWeight", default: 3.0, converter: AWS::JSON::Float64Converter

    # The weight applied to the number of tasks currently rendering on a
    # job. A negative value means jobs that are not already rendering are
    # scheduled next. A value of `0` means the rendering state is ignored.
    # The default value is `-100.0`.
    member rendering_task_weight : ::Float64, "renderingTaskWeight", default: -100.0, converter: AWS::JSON::Float64Converter

    # The rendering task buffer is subtracted from the number of rendering
    # tasks before applying the rendering task weight. This creates a
    # stickiness effect where workers prefer to stay with their current job.
    # Higher values make workers stickier. The default value is `1`. The
    # buffer is only applied in the weight calculation for a job if the
    # worker is currently assigned to that job.
    member rendering_task_buffer : ::Int32, "renderingTaskBuffer", default: 1

    # Overrides the weighted scheduling formula for jobs at the maximum
    # priority (100). When set, jobs with priority 100 are always scheduled
    # first regardless of their calculated weight. When absent, maximum
    # priority jobs use the standard weighted formula.
    member max_priority_override : AWS::Deadline::SchedulingMaxPriorityOverride::Type, "maxPriorityOverride", converter: AWS::Deadline::SchedulingMaxPriorityOverride

    # Overrides the weighted scheduling formula for jobs at the minimum
    # priority (0). When set, jobs with priority 0 are always scheduled last
    # regardless of their calculated weight. When absent, minimum priority
    # jobs use the standard weighted formula.
    member min_priority_override : AWS::Deadline::SchedulingMinPriorityOverride::Type, "minPriorityOverride", converter: AWS::Deadline::SchedulingMinPriorityOverride

    define_shape_methods
  end

  # The Windows user details.
  class WindowsUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The user.
    member user : ::String, "user", required: true

    # **Required.**
    # The password ARN for the Windows user.
    member password_arn : ::String, "passwordArn", required: true

    define_shape_methods
  end

  # The details of the worker amount capability.
  class WorkerAmountCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the worker amount capability.
    member name : ::String, "name", required: true

    # **Required.**
    # The value of the worker amount capability.
    member value : ::Float32, "value", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  # The details of the worker attribute capability.
  class WorkerAttributeCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the worker attribute capability.
    member name : ::String, "name", required: true

    # **Required.**
    # The values of the worker amount capability.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # The details for worker capabilities.
  class WorkerCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The worker capabilities amounts on a list of worker capabilities.
    member amounts : ::Array(AWS::Deadline::WorkerAmountCapability), "amounts", required: true

    # **Required.**
    # The worker attribute capabilities in the list of attribute
    # capabilities.
    member attributes : ::Array(AWS::Deadline::WorkerAttributeCapability), "attributes", required: true

    define_shape_methods
  end

  # The details of a worker search.
  class WorkerSearchSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The fleet ID.
    member fleet_id : ::String, "fleetId"

    # The worker ID.
    member worker_id : ::String, "workerId"

    # The status of the worker search.
    member status : (AWS::Deadline::WorkerStatus | ::String), "status", converter: AWS::Deadline::Converters::WorkerStatus

    # Provides the Amazon EC2 instance properties of the worker host.
    member host_properties : AWS::Deadline::HostPropertiesResponse, "hostProperties"

    # The user or system that created this resource.
    member created_by : ::String, "createdBy"

    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Summarizes the session for a particular worker.
  class WorkerSessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session ID for the session action.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The queue ID for the queue associated to the worker.
    member queue_id : ::String, "queueId", required: true

    # **Required.**
    # The job ID for the job associated with the worker's session.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The date and time the resource started running.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The life cycle status for the worker's session.
    member lifecycle_status : (AWS::Deadline::SessionLifecycleStatus | ::String), "lifecycleStatus", converter: AWS::Deadline::Converters::SessionLifecycleStatus, required: true

    # The date and time the resource ended running.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The life cycle status
    member target_lifecycle_status : (AWS::Deadline::SessionLifecycleTargetStatus | ::String), "targetLifecycleStatus", converter: AWS::Deadline::Converters::SessionLifecycleTargetStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Deadline::WorkerStatus, WorkerStatus,
    {Created, "CREATED", ""},
    {Started, "STARTED", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {NotResponding, "NOT_RESPONDING", ""},
    {NotCompatible, "NOT_COMPATIBLE", ""},
    {Running, "RUNNING", ""},
    {Idle, "IDLE", ""},
  )

  # The summary of details for a worker.
  class WorkerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The farm ID.
    member farm_id : ::String, "farmId", required: true

    # **Required.**
    # The fleet ID.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The worker ID.
    member worker_id : ::String, "workerId", required: true

    # **Required.**
    # The status of the worker.
    member status : (AWS::Deadline::WorkerStatus | ::String), "status", converter: AWS::Deadline::Converters::WorkerStatus, required: true

    # **Required.**
    # The date and time the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # The host properties of the worker.
    member host_properties : AWS::Deadline::HostPropertiesResponse, "hostProperties"

    # The log configuration for the worker.
    member log : AWS::Deadline::LogConfiguration, "log"

    # The date and time the resource was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user or system that updated this resource.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end
end
