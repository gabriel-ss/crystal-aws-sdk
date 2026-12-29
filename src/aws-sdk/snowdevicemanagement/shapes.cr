require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SnowDeviceManagement
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SnowDeviceManagement::AttachmentStatus, AttachmentStatus,
    {Attaching, "ATTACHING", ""},
    {Attached, "ATTACHED", ""},
    {Detaching, "DETACHING", ""},
    {Detached, "DETACHED", ""},
  )

  class CancelTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the task that you are attempting to cancel. You can retrieve
    # a task ID by using the `ListTasks` operation.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class CancelTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the task that you are attempting to cancel.
    member task_id : ::String, "taskId"

    define_shape_methods
  end

  # The physical capacity of the Amazon Web Services Snow Family device.
  class Capacity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the type of capacity, such as memory.
    member name : ::String, "name"

    # The unit of measure for the type of capacity.
    member unit : ::String, "unit"

    # The total capacity on the device.
    member total : ::Int64, "total"

    # The amount of capacity used on the device.
    member used : ::Int64, "used"

    # The amount of capacity available for use on the device.
    member available : ::Int64, "available"

    define_shape_methods
  end

  # The command given to the device to execute.
  module Command
    module Readers
      define_variant_readers(
        {as_unlock, Variants::Unlock, AWS::SnowDeviceManagement::Unlock},
        {as_reboot, Variants::Reboot, AWS::SnowDeviceManagement::Reboot},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Unlocks the device.
      class Unlock
        getter value : AWS::SnowDeviceManagement::Unlock

        def initialize(@value : AWS::SnowDeviceManagement::Unlock)
        end

        include Readers
        override_variant_reader(as_unlock, AWS::SnowDeviceManagement::Unlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SnowDeviceManagement::Unlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Reboots the device.
      class Reboot
        getter value : AWS::SnowDeviceManagement::Reboot

        def initialize(@value : AWS::SnowDeviceManagement::Reboot)
        end

        include Readers
        override_variant_reader(as_reboot, AWS::SnowDeviceManagement::Reboot)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SnowDeviceManagement::Reboot.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Unlock | Variants::Reboot | Unknown

    define_variant_factories(
      {unlock, Unlock, AWS::SnowDeviceManagement::Unlock},
      {reboot, Reboot, AWS::SnowDeviceManagement::Reboot},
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
                 when "unlock" then Variants::Unlock.new(pull)
                 when "reboot" then Variants::Reboot.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Command",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Command",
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
              in Variants::Unlock then "unlock"
              in Variants::Reboot then "reboot"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SnowDeviceManagement::Command::Unknown"))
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
        pull.read_array { arr << ::AWS::SnowDeviceManagement::Command.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SnowDeviceManagement::Command.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SnowDeviceManagement::Command.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SnowDeviceManagement::Command.to_json(__v, json) } }
        end
      end
    end
  end

  # The options for how a device's CPU is configured.
  class CpuOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of cores that the CPU can use.
    member core_count : ::Int32, "coreCount"

    # The number of threads per core in the CPU.
    member threads_per_core : ::Int32, "threadsPerCore"

    define_shape_methods
  end

  class CreateTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of managed device IDs.
    member targets : ::Array(::String), "targets", required: true

    # **Required.**
    # The task to be performed. Only one task is executed on a device at a
    # time.
    member command : AWS::SnowDeviceManagement::Command::Type, "command", converter: AWS::SnowDeviceManagement::Command, required: true

    # A description of the task and its targets.
    member description : ::String, "description"

    # Optional metadata that you assign to a resource. You can use tags to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment.
    member tags : ::Hash(::String, ::String), "tags"

    # A token ensuring that the action is called only once with the
    # specified details.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the task that you created.
    member task_id : ::String, "taskId"

    # The Amazon Resource Name (ARN) of the task that you created.
    member task_arn : ::String, "taskArn"

    define_shape_methods
  end

  class DescribeDeviceEc2Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the managed device.
    member managed_device_id : ::String, "managedDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "managedDeviceId"}

    # **Required.**
    # A list of instance IDs associated with the managed device.
    member instance_ids : ::Array(::String), "instanceIds", required: true

    define_shape_methods
  end

  class DescribeDeviceEc2Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of structures containing information about each instance.
    member instances : ::Array(AWS::SnowDeviceManagement::InstanceSummary), "instances"

    define_shape_methods
  end

  class DescribeDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the device that you are checking the information of.
    member managed_device_id : ::String, "managedDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "managedDeviceId"}

    define_shape_methods
  end

  class DescribeDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When the device last contacted the Amazon Web Services Cloud.
    # Indicates that the device is online.
    member last_reached_out_at : ::Time, "lastReachedOutAt", converter: AWS::JSON::EpochSecondsConverter

    # When the device last pushed an update to the Amazon Web Services
    # Cloud. Indicates when the device cache was refreshed.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Optional metadata that you assign to a resource. You can use tags to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment.
    member tags : ::Hash(::String, ::String), "tags"

    # The ID of the device that you checked the information for.
    member managed_device_id : ::String, "managedDeviceId"

    # The Amazon Resource Name (ARN) of the device.
    member managed_device_arn : ::String, "managedDeviceArn"

    # The type of Amazon Web Services Snow Family device.
    member device_type : ::String, "deviceType"

    # The ID of the job used when ordering the device.
    member associated_with_job : ::String, "associatedWithJob"

    # The current state of the device.
    member device_state : (AWS::SnowDeviceManagement::UnlockState | ::String), "deviceState", converter: AWS::SnowDeviceManagement::Converters::UnlockState

    # The network interfaces available on the device.
    member physical_network_interfaces : ::Array(AWS::SnowDeviceManagement::PhysicalNetworkInterface), "physicalNetworkInterfaces"

    # The hardware specifications of the device.
    member device_capacities : ::Array(AWS::SnowDeviceManagement::Capacity), "deviceCapacities"

    # The software installed on the device.
    member software : AWS::SnowDeviceManagement::SoftwareInformation, "software"

    define_shape_methods
  end

  class DescribeExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the task that the action is describing.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    # **Required.**
    # The ID of the managed device.
    member managed_device_id : ::String, "managedDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "managedDeviceId"}

    define_shape_methods
  end

  class DescribeExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the task being executed on the device.
    member task_id : ::String, "taskId"

    # The ID of the execution.
    member execution_id : ::String, "executionId"

    # The ID of the managed device that the task is being executed on.
    member managed_device_id : ::String, "managedDeviceId"

    # The current state of the execution.
    member state : (AWS::SnowDeviceManagement::ExecutionState | ::String), "state", converter: AWS::SnowDeviceManagement::Converters::ExecutionState

    # When the execution began.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # When the status of the execution was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the task to be described.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class DescribeTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the task.
    member task_id : ::String, "taskId"

    # The Amazon Resource Name (ARN) of the task.
    member task_arn : ::String, "taskArn"

    # The managed devices that the task was sent to.
    member targets : ::Array(::String), "targets"

    # The current state of the task.
    member state : (AWS::SnowDeviceManagement::TaskState | ::String), "state", converter: AWS::SnowDeviceManagement::Converters::TaskState

    # When the `CreateTask` operation was called.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the state of the task was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # When the task was completed.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    # The description provided of the task and managed devices.
    member description : ::String, "description"

    # Optional metadata that you assign to a resource. You can use tags to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Identifying information about the device.
  class DeviceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the device.
    member managed_device_id : ::String, "managedDeviceId"

    # The Amazon Resource Name (ARN) of the device.
    member managed_device_arn : ::String, "managedDeviceArn"

    # The ID of the job used to order the device.
    member associated_with_job : ::String, "associatedWithJob"

    # Optional metadata that you assign to a resource. You can use tags to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Describes a parameter used to set up an Amazon Elastic Block Store
  # (Amazon EBS) volume in a block device mapping.
  class EbsInstanceBlockDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When the attachment was initiated.
    member attach_time : ::Time, "attachTime", converter: AWS::JSON::EpochSecondsConverter

    # A value that indicates whether the volume is deleted on instance
    # termination.
    member delete_on_termination : ::Bool, "deleteOnTermination"

    # The attachment state.
    member status : (AWS::SnowDeviceManagement::AttachmentStatus | ::String), "status", converter: AWS::SnowDeviceManagement::Converters::AttachmentStatus

    # The ID of the Amazon EBS volume.
    member volume_id : ::String, "volumeId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SnowDeviceManagement::ExecutionState, ExecutionState,
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Canceled, "CANCELED", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Rejected, "REJECTED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # The summary of a task execution on a specified device.
  class ExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the task.
    member task_id : ::String, "taskId"

    # The ID of the execution.
    member execution_id : ::String, "executionId"

    # The ID of the managed device that the task is being executed on.
    member managed_device_id : ::String, "managedDeviceId"

    # The state of the execution.
    member state : (AWS::SnowDeviceManagement::ExecutionState | ::String), "state", converter: AWS::SnowDeviceManagement::Converters::ExecutionState

    define_shape_methods
  end

  # The description of an instance. Currently, Amazon EC2 instances are the
  # only supported instance type.
  class Instance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the AMI used to launch the instance.
    member image_id : ::String, "imageId"

    # The Amazon Machine Image (AMI) launch index, which you can use to find
    # this instance in the launch group.
    member ami_launch_index : ::Int32, "amiLaunchIndex"

    # The ID of the instance.
    member instance_id : ::String, "instanceId"

    member state : AWS::SnowDeviceManagement::InstanceState, "state"

    # The instance type.
    member instance_type : ::String, "instanceType"

    # The private IPv4 address assigned to the instance.
    member private_ip_address : ::String, "privateIpAddress"

    # The public IPv4 address assigned to the instance.
    member public_ip_address : ::String, "publicIpAddress"

    # When the instance was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the instance was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Any block device mapping entries for the instance.
    member block_device_mappings : ::Array(AWS::SnowDeviceManagement::InstanceBlockDeviceMapping), "blockDeviceMappings"

    # The security groups for the instance.
    member security_groups : ::Array(AWS::SnowDeviceManagement::SecurityGroupIdentifier), "securityGroups"

    # The CPU options for the instance.
    member cpu_options : AWS::SnowDeviceManagement::CpuOptions, "cpuOptions"

    # The device name of the root device volume (for example, `/dev/sda1`).
    member root_device_name : ::String, "rootDeviceName"

    define_shape_methods
  end

  # The description of a block device mapping.
  class InstanceBlockDeviceMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The block device name.
    member device_name : ::String, "deviceName"

    # The parameters used to automatically set up Amazon Elastic Block Store
    # (Amazon EBS) volumes when the instance is launched.
    member ebs : AWS::SnowDeviceManagement::EbsInstanceBlockDevice, "ebs"

    define_shape_methods
  end

  # The description of the current state of an instance.
  class InstanceState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the instance as a 16-bit unsigned integer.
    #
    # The high byte is all of the bits between 2^8 and (2^16)-1, which
    # equals decimal values between 256 and 65,535. These numerical values
    # are used for internal purposes and should be ignored.
    #
    # The low byte is all of the bits between 2^0 and (2^8)-1, which equals
    # decimal values between 0 and 255.
    #
    # The valid values for the instance state code are all in the range of
    # the low byte. These values are:
    #
    # - `0` : `pending`
    # - `16` : `running`
    # - `32` : `shutting-down`
    # - `48` : `terminated`
    # - `64` : `stopping`
    # - `80` : `stopped`
    #
    # You can ignore the high byte value by zeroing out all of the bits
    # above 2^8 or 256 in decimal.
    member code : ::Int32, "code"

    # The current state of the instance.
    member name : (AWS::SnowDeviceManagement::InstanceStateName | ::String), "name", converter: AWS::SnowDeviceManagement::Converters::InstanceStateName

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SnowDeviceManagement::InstanceStateName, InstanceStateName,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {ShuttingDown, "SHUTTING_DOWN", ""},
    {Terminated, "TERMINATED", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
  )

  # The details about the instance.
  class InstanceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure containing details about the instance.
    member instance : AWS::SnowDeviceManagement::Instance, "instance"

    # When the instance summary was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred while processing the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SnowDeviceManagement::IpAddressAssignment, IpAddressAssignment,
    {Dhcp, "DHCP", ""},
    {Static, "STATIC", ""},
  )

  class ListDeviceResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the managed device that you are listing the resources of.
    member managed_device_id : ::String, "managedDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "managedDeviceId"}

    # A structure used to filter the results by type of resource.
    member type_ : ::String, "type", ignore_serialize: true, http: {location: :query, wire: "type"}

    # The maximum number of resources per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token to continue to the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDeviceResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure defining the resource's type, Amazon Resource Name (ARN),
    # and ID.
    member resources : ::Array(AWS::SnowDeviceManagement::ResourceSummary), "resources"

    # A pagination token to continue to the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDevicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the job used to order the device.
    member job_id : ::String, "jobId", ignore_serialize: true, http: {location: :query, wire: "jobId"}

    # The maximum number of devices to list per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token to continue to the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDevicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of device structures that contain information about the device.
    member devices : ::Array(AWS::SnowDeviceManagement::DeviceSummary), "devices"

    # A pagination token to continue to the next page of devices.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the task.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :query, wire: "taskId"}

    # A structure used to filter the tasks by their current state.
    member state : (AWS::SnowDeviceManagement::ExecutionState | ::String), "state", converter: AWS::SnowDeviceManagement::Converters::ExecutionState, ignore_serialize: true, http: {location: :query, wire: "state"}

    # The maximum number of tasks to list per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token to continue to the next page of tasks.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of executions. Each execution contains the task ID, the device
    # that the task is executing on, the execution ID, and the status of the
    # execution.
    member executions : ::Array(AWS::SnowDeviceManagement::ExecutionSummary), "executions"

    # A pagination token to continue to the next page of executions.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the device or task.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags for the device or task.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A structure used to filter the list of tasks.
    member state : (AWS::SnowDeviceManagement::TaskState | ::String), "state", converter: AWS::SnowDeviceManagement::Converters::TaskState, ignore_serialize: true, http: {location: :query, wire: "state"}

    # The maximum number of tasks per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token to continue to the next page of tasks.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of task structures containing details about each task.
    member tasks : ::Array(AWS::SnowDeviceManagement::TaskSummary), "tasks"

    # A pagination token to continue to the next page of tasks.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SnowDeviceManagement::PhysicalConnectorType, PhysicalConnectorType,
    {Rj45, "RJ45", ""},
    {SfpPlus, "SFP_PLUS", ""},
    {Qsfp, "QSFP", ""},
    {Rj452, "RJ45_2", ""},
    {Wifi, "WIFI", ""},
  )

  # The details about the physical network interface for the device.
  class PhysicalNetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The physical network interface ID.
    member physical_network_interface_id : ::String, "physicalNetworkInterfaceId"

    # The physical connector type.
    member physical_connector_type : (AWS::SnowDeviceManagement::PhysicalConnectorType | ::String), "physicalConnectorType", converter: AWS::SnowDeviceManagement::Converters::PhysicalConnectorType

    # A value that describes whether the IP address is dynamic or
    # persistent.
    member ip_address_assignment : (AWS::SnowDeviceManagement::IpAddressAssignment | ::String), "ipAddressAssignment", converter: AWS::SnowDeviceManagement::Converters::IpAddressAssignment

    # The IP address of the device.
    member ip_address : ::String, "ipAddress"

    # The netmask used to divide the IP address into subnets.
    member netmask : ::String, "netmask"

    # The default gateway of the device.
    member default_gateway : ::String, "defaultGateway"

    # The MAC address of the device.
    member mac_address : ::String, "macAddress"

    define_shape_methods
  end

  # A structure used to reboot the device.
  class Reboot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request references a resource that doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A summary of a resource available on the device.
  class ResourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource type.
    member resource_type : ::String, "resourceType", required: true

    # The Amazon Resource Name (ARN) of the resource.
    member arn : ::String, "arn"

    # The ID of the resource.
    member id : ::String, "id"

    define_shape_methods
  end

  # Information about the device's security group.
  class SecurityGroupIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The security group ID.
    member group_id : ::String, "groupId"

    # The security group name.
    member group_name : ::String, "groupName"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Information about the software on the device.
  class SoftwareInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the software currently installed on the device.
    member installed_version : ::String, "installedVersion"

    # The version of the software being installed on the device.
    member installing_version : ::String, "installingVersion"

    # The state of the software that is installed or that is being installed
    # on the device.
    member install_state : ::String, "installState"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the device or task.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Optional metadata that you assign to a resource. You can use tags to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SnowDeviceManagement::TaskState, TaskState,
    {InProgress, "IN_PROGRESS", ""},
    {Canceled, "CANCELED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Information about the task assigned to one or many devices.
  class TaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The task ID.
    member task_id : ::String, "taskId", required: true

    # The Amazon Resource Name (ARN) of the task.
    member task_arn : ::String, "taskArn"

    # The state of the task assigned to one or many devices.
    member state : (AWS::SnowDeviceManagement::TaskState | ::String), "state", converter: AWS::SnowDeviceManagement::Converters::TaskState

    # Optional metadata that you assign to a resource. You can use tags to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # A structure used to unlock a device.
  class Unlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SnowDeviceManagement::UnlockState, UnlockState,
    {Unlocked, "UNLOCKED", ""},
    {Locked, "LOCKED", ""},
    {Unlocking, "UNLOCKING", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the device or task.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Optional metadata that you assign to a resource. You can use tags to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
