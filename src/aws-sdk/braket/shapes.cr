require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Braket
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Contains metadata about the quantum task action, including the action
  # type and program statistics.
  class ActionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of action associated with the quantum task.
    member action_type : ::String, "actionType", required: true

    # The number of programs in a program set. This is only available for a
    # program set.
    member program_count : ::Int64, "programCount"

    # The number of executables in a program set. This is only available for
    # a program set.
    member executable_count : ::Int64, "executableCount"

    define_shape_methods
  end

  # Defines the Amazon Braket hybrid job to be created. Specifies the
  # container image the job uses and the paths to the Python scripts used
  # for entry and training.
  class AlgorithmSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configures the paths to the Python scripts used for entry and
    # training.
    member script_mode_config : AWS::Braket::ScriptModeConfig, "scriptModeConfig"

    # The container image used to create an Amazon Braket hybrid job.
    member container_image : AWS::Braket::ContainerImage, "containerImage"

    define_shape_methods
  end

  # The Amazon Braket resource and the association type.
  class Association
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Braket resource arn.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The association type for the specified Amazon Braket resource arn.
    member type_ : (AWS::Braket::AssociationType | ::String), "type", converter: AWS::Braket::Converters::AssociationType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::AssociationType, AssociationType,
    {ReservationTimeWindowArn, "RESERVATION_TIME_WINDOW_ARN", ""},
  )

  class CancelJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Amazon Braket hybrid job to cancel.
    member job_arn : ::String, "jobArn", ignore_serialize: true, required: true, http: {location: :label, wire: "jobArn"}

    define_shape_methods
  end

  class CancelJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon Braket job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The status of the hybrid job.
    member cancellation_status : (AWS::Braket::CancellationStatus | ::String), "cancellationStatus", converter: AWS::Braket::Converters::CancellationStatus, required: true

    define_shape_methods
  end

  class CancelQuantumTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the quantum task to cancel.
    member quantum_task_arn : ::String, "quantumTaskArn", ignore_serialize: true, required: true, http: {location: :label, wire: "quantumTaskArn"}

    # **Required.**
    # The client token associated with the cancellation request.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelQuantumTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the quantum task.
    member quantum_task_arn : ::String, "quantumTaskArn", required: true

    # **Required.**
    # The status of the quantum task.
    member cancellation_status : (AWS::Braket::CancellationStatus | ::String), "cancellationStatus", converter: AWS::Braket::Converters::CancellationStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::CancellationStatus, CancellationStatus,
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Braket::CompressionType, CompressionType,
    {None, "NONE", ""},
    {Gzip, "GZIP", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An error occurred due to a conflict.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The container image used to create an Amazon Braket hybrid job.
  class ContainerImage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URI locating the container image.
    member uri : ::String, "uri", required: true

    define_shape_methods
  end

  class CreateJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The client token associated with this request that guarantees that the
    # request is idempotent.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # Definition of the Amazon Braket job to be created. Specifies the
    # container image the job uses and information about the Python scripts
    # used for entry and training.
    member algorithm_specification : AWS::Braket::AlgorithmSpecification, "algorithmSpecification", required: true

    # **Required.**
    # The path to the S3 location where you want to store hybrid job
    # artifacts and the encryption key used to store them.
    member output_data_config : AWS::Braket::JobOutputDataConfig, "outputDataConfig", required: true

    # **Required.**
    # The name of the Amazon Braket hybrid job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that Amazon Braket can
    # assume to perform tasks on behalf of a user. It can access user
    # resources, run an Amazon Braket job container on behalf of user, and
    # output results and hybrid job details to the users' s3 buckets.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Configuration of the resource instances to use while running the
    # hybrid job on Amazon Braket.
    member instance_config : AWS::Braket::InstanceConfig, "instanceConfig", required: true

    # **Required.**
    # The quantum processing unit (QPU) or simulator used to create an
    # Amazon Braket hybrid job.
    member device_config : AWS::Braket::DeviceConfig, "deviceConfig", required: true

    # A list of parameters that specify the name and type of input data and
    # where it is located.
    member input_data_config : ::Array(AWS::Braket::InputFileConfig), "inputDataConfig"

    # Information about the output locations for hybrid job checkpoint data.
    member checkpoint_config : AWS::Braket::JobCheckpointConfig, "checkpointConfig"

    # The user-defined criteria that specifies when a hybrid job stops
    # running.
    member stopping_condition : AWS::Braket::JobStoppingCondition, "stoppingCondition"

    # Algorithm-specific parameters used by an Amazon Braket hybrid job that
    # influence the quality of the training job. The values are set with a
    # map of JSON key:value pairs, where the key is the name of the
    # hyperparameter and the value is the value of the hyperparameter.
    #
    # **Important:**
    #
    # Do not include any security-sensitive information including account
    # access IDs, secrets, or tokens in any hyperparameter fields. As part
    # of the shared responsibility model, you are responsible for any
    # potential exposure, unauthorized access, or compromise of your
    # sensitive data if caused by security-sensitive information included in
    # the request hyperparameter variable or plain text fields.
    member hyper_parameters : ::Hash(::String, ::String), "hyperParameters"

    # Tags to be added to the hybrid job you're creating.
    member tags : ::Hash(::String, ::String), "tags"

    # The list of Amazon Braket resources associated with the hybrid job.
    member associations : ::Array(AWS::Braket::Association), "associations"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon Braket hybrid job created.
    member job_arn : ::String, "jobArn", required: true

    define_shape_methods
  end

  class CreateQuantumTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The client token associated with the request.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The ARN of the device to run the quantum task on.
    member device_arn : ::String, "deviceArn", required: true

    # **Required.**
    # The number of shots to use for the quantum task.
    member shots : ::Int64, "shots", required: true

    # **Required.**
    # The S3 bucket to store quantum task result files in.
    member output_s3_bucket : ::String, "outputS3Bucket", required: true

    # **Required.**
    # The key prefix for the location in the S3 bucket to store quantum task
    # results in. For example, `results/`. Must not contain path traversal
    # sequences such as `../` or `./`. The following characters are not
    # valid in the key prefix:
    #
    # - Braces (`{` or `}`)
    # - Brackets (`[` or `]`)
    # - Less than or greater than sign (``)
    # - Backslash (`\`)
    # - Vertical bar or pipe (`|`)
    # - Caret or circumflex (`^`)
    # - Tilde (`~`)
    # - Grave accent or backtick (```)
    # - Percent character (`%`)
    # - Pound sign (`#`)
    # - Quotation mark (`"`)
    # - Non-printable ASCII characters (128–255 decimal characters)
    member output_s3_key_prefix : ::String, "outputS3KeyPrefix", required: true

    # **Required.**
    # The action associated with the quantum task.
    member action : ::String, "action", required: true

    # The parameters for the device to run the quantum task on.
    member device_parameters : ::String, "deviceParameters"

    # Tags to be added to the quantum task you're creating.
    member tags : ::Hash(::String, ::String), "tags"

    # The token for an Amazon Braket hybrid job that associates it with the
    # quantum task.
    member job_token : ::String, "jobToken"

    # The list of Amazon Braket resources associated with the quantum task.
    member associations : ::Array(AWS::Braket::Association), "associations"

    # Enable experimental capabilities for the quantum task.
    member experimental_capabilities : AWS::Braket::ExperimentalCapabilities::Type, "experimentalCapabilities", converter: AWS::Braket::ExperimentalCapabilities

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateQuantumTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the quantum task created by the request.
    member quantum_task_arn : ::String, "quantumTaskArn", required: true

    define_shape_methods
  end

  class CreateSpendingLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, Amazon Braket ignores the request, but does not return an
    # error.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the quantum device to apply the
    # spending limit to.
    member device_arn : ::String, "deviceArn", required: true

    # **Required.**
    # The maximum amount that can be spent on the specified device, in USD.
    member spending_limit : ::String, "spendingLimit", required: true

    # The time period during which the spending limit is active, including
    # start and end dates.
    member time_period : AWS::Braket::TimePeriod, "timePeriod"

    # The tags to apply to the spending limit. Each tag consists of a key
    # and an optional value.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSpendingLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the created spending limit.
    member spending_limit_arn : ::String, "spendingLimitArn", required: true

    define_shape_methods
  end

  # Information about the source of the input data used by the Amazon Braket
  # hybrid job.
  class DataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon S3 path of the input data used by the hybrid job.
    member s3_data_source : AWS::Braket::S3DataSource, "s3DataSource", required: true

    define_shape_methods
  end

  class DeleteSpendingLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the spending limit to delete.
    member spending_limit_arn : ::String, "spendingLimitArn", ignore_serialize: true, required: true, http: {location: :label, wire: "spendingLimitArn"}

    define_shape_methods
  end

  class DeleteSpendingLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Configures the primary device used to create and run an Amazon Braket
  # hybrid job.
  class DeviceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The primary device ARN used to create and run an Amazon Braket hybrid
    # job.
    member device : ::String, "device", required: true

    define_shape_methods
  end

  struct DeviceOfflineExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified device is currently offline.
  class DeviceOfflineException < ServiceError
    json_error DeviceOfflineExceptionPayload, message: message, message_key: "message"
  end

  # Information about quantum tasks and hybrid jobs queued on a device.
  class DeviceQueueInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the queue.
    member queue : (AWS::Braket::QueueName | ::String), "queue", converter: AWS::Braket::Converters::QueueName, required: true

    # **Required.**
    # The number of hybrid jobs or quantum tasks in the queue for a given
    # device.
    member queue_size : ::String, "queueSize", required: true

    # Optional. Specifies the priority of the queue. Quantum tasks in a
    # priority queue are processed before the quantum tasks in a normal
    # queue.
    member queue_priority : (AWS::Braket::QueuePriority | ::String), "queuePriority", converter: AWS::Braket::Converters::QueuePriority

    define_shape_methods
  end

  struct DeviceRetiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified device has been retired.
  class DeviceRetiredException < ServiceError
    json_error DeviceRetiredExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::DeviceStatus, DeviceStatus,
    {Online, "ONLINE", ""},
    {Offline, "OFFLINE", ""},
    {Retired, "RETIRED", ""},
    {Paused, "PAUSED", ""},
  )

  # Provides information about the reason for the current status of a
  # device.
  class DeviceStatusReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason code for the current status of the device.
    member reason : (AWS::Braket::DeviceStatusReasonCode | ::String), "reason", converter: AWS::Braket::Converters::DeviceStatusReasonCode, required: true

    # **Required.**
    # The time of the most recent update to the device status reason.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The time at which the device status reason started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The estimated time at which the current status reason will end.
    member estimated_end_at : ::Time, "estimatedEndAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::DeviceStatusReasonCode, DeviceStatusReasonCode,
    {OutsideAvailabilityWindow, "OUTSIDE_AVAILABILITY_WINDOW", ""},
    {Maintenance, "MAINTENANCE", ""},
    {Reservation, "RESERVATION", ""},
  )

  # Includes information about the device.
  class DeviceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the device.
    member device_arn : ::String, "deviceArn", required: true

    # **Required.**
    # The name of the device.
    member device_name : ::String, "deviceName", required: true

    # **Required.**
    # The provider of the device.
    member provider_name : ::String, "providerName", required: true

    # **Required.**
    # The type of the device.
    member device_type : (AWS::Braket::DeviceType | ::String), "deviceType", converter: AWS::Braket::Converters::DeviceType, required: true

    # **Required.**
    # The status of the device.
    member device_status : (AWS::Braket::DeviceStatus | ::String), "deviceStatus", converter: AWS::Braket::Converters::DeviceStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::DeviceType, DeviceType,
    {Qpu, "QPU", ""},
    {Simulator, "SIMULATOR", ""},
  )

  # Enabled experimental capabilities for quantum hardware. Note that the use
  # of these features may impact device capabilities and performance beyond
  # its standard specifications.
  module ExperimentalCapabilities
    module Readers
      define_variant_readers(
        {as_enabled, Variants::Enabled, (AWS::Braket::ExperimentalCapabilitiesEnablementType | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Enabled experimental capabilities.
      class Enabled
        getter value : (AWS::Braket::ExperimentalCapabilitiesEnablementType | ::String)

        def initialize(@value : (AWS::Braket::ExperimentalCapabilitiesEnablementType | ::String))
        end

        include Readers
        override_variant_reader(as_enabled, (AWS::Braket::ExperimentalCapabilitiesEnablementType | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Braket::Converters::ExperimentalCapabilitiesEnablementType.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::Braket::Converters::ExperimentalCapabilitiesEnablementType.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Enabled | Unknown

    define_variant_factories(
      {enabled, Enabled, (AWS::Braket::ExperimentalCapabilitiesEnablementType | ::String)},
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
                 when "enabled" then Variants::Enabled.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ExperimentalCapabilities",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ExperimentalCapabilities",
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
              in Variants::Enabled then "enabled"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Braket::ExperimentalCapabilities::Unknown"))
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
        pull.read_array { arr << ::AWS::Braket::ExperimentalCapabilities.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Braket::ExperimentalCapabilities.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Braket::ExperimentalCapabilities.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Braket::ExperimentalCapabilities.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::ExperimentalCapabilitiesEnablementType, ExperimentalCapabilitiesEnablementType,
    {All, "ALL", ""},
    {None, "NONE", ""},
  )

  class GetDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the device to retrieve.
    member device_arn : ::String, "deviceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "deviceArn"}

    define_shape_methods
  end

  class GetDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the device.
    member device_arn : ::String, "deviceArn", required: true

    # **Required.**
    # The name of the device.
    member device_name : ::String, "deviceName", required: true

    # **Required.**
    # The name of the partner company for the device.
    member provider_name : ::String, "providerName", required: true

    # **Required.**
    # The type of the device.
    member device_type : (AWS::Braket::DeviceType | ::String), "deviceType", converter: AWS::Braket::Converters::DeviceType, required: true

    # **Required.**
    # The status of the device.
    member device_status : (AWS::Braket::DeviceStatus | ::String), "deviceStatus", converter: AWS::Braket::Converters::DeviceStatus, required: true

    # **Required.**
    # Details about the capabilities of the device.
    member device_capabilities : ::String, "deviceCapabilities", required: true

    # The reason for the current status of the device, including status
    # reason codes and timestamps.
    member device_status_reason : AWS::Braket::DeviceStatusReason, "deviceStatusReason"

    # The number of quantum tasks and hybrid jobs currently queued on the
    # device.
    member device_queue_info : ::Array(AWS::Braket::DeviceQueueInfo), "deviceQueueInfo"

    define_shape_methods
  end

  class GetJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the hybrid job to retrieve.
    member job_arn : ::String, "jobArn", ignore_serialize: true, required: true, http: {location: :label, wire: "jobArn"}

    # A list of attributes to return additional information for. Only the
    # QueueInfo additional attribute name is currently supported.
    member additional_attribute_names : ::Array((AWS::Braket::HybridJobAdditionalAttributeName | ::String)), "additionalAttributeNames", converter: ::JSON::ArrayConverter(AWS::Braket::Converters::HybridJobAdditionalAttributeName), ignore_serialize: true, http: {location: :query, wire: "additionalAttributeNames", list: true}

    define_shape_methods
  end

  class GetJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the Amazon Braket hybrid job.
    member status : (AWS::Braket::JobPrimaryStatus | ::String), "status", converter: AWS::Braket::Converters::JobPrimaryStatus, required: true

    # **Required.**
    # The ARN of the Amazon Braket hybrid job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that Amazon Braket can
    # assume to perform tasks on behalf of a user. It can access user
    # resources, run an Amazon Braket job container on behalf of user, and
    # output results and other hybrid job details to the s3 buckets of a
    # user.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The name of the Amazon Braket hybrid job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The path to the S3 location where hybrid job artifacts are stored and
    # the encryption key used to store them there.
    member output_data_config : AWS::Braket::JobOutputDataConfig, "outputDataConfig", required: true

    # **Required.**
    # Definition of the Amazon Braket hybrid job created. Provides
    # information about the container image used, and the Python scripts
    # used for training.
    member algorithm_specification : AWS::Braket::AlgorithmSpecification, "algorithmSpecification", required: true

    # **Required.**
    # The resource instances to use while running the hybrid job on Amazon
    # Braket.
    member instance_config : AWS::Braket::InstanceConfig, "instanceConfig", required: true

    # **Required.**
    # The time at which the Amazon Braket hybrid job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A description of the reason why an Amazon Braket hybrid job failed, if
    # it failed.
    member failure_reason : ::String, "failureReason"

    # Algorithm-specific parameters used by an Amazon Braket hybrid job that
    # influence the quality of the traiing job. The values are set with a
    # map of JSON key:value pairs, where the key is the name of the
    # hyperparameter and the value is the value of th hyperparameter.
    member hyper_parameters : ::Hash(::String, ::String), "hyperParameters"

    # A list of parameters that specify the name and type of input data and
    # where it is located.
    member input_data_config : ::Array(AWS::Braket::InputFileConfig), "inputDataConfig"

    # The user-defined criteria that specifies when to stop a running hybrid
    # job.
    member stopping_condition : AWS::Braket::JobStoppingCondition, "stoppingCondition"

    # Information about the output locations for hybrid job checkpoint data.
    member checkpoint_config : AWS::Braket::JobCheckpointConfig, "checkpointConfig"

    # The time at which the Amazon Braket hybrid job was started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the Amazon Braket hybrid job ended.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The billable time for which the Amazon Braket hybrid job used to
    # complete.
    member billable_duration : ::Int32, "billableDuration"

    # The primary device used by the Amazon Braket hybrid job.
    member device_config : AWS::Braket::DeviceConfig, "deviceConfig"

    # Details about the time and type of events occurred related to the
    # Amazon Braket hybrid job.
    member events : ::Array(AWS::Braket::JobEventDetails), "events"

    # The tags associated with this hybrid job.
    member tags : ::Hash(::String, ::String), "tags"

    # Queue information for the requested hybrid job. Only returned if
    # `QueueInfo` is specified in the `additionalAttributeNames"` field in
    # the `GetJob` API request.
    member queue_info : AWS::Braket::HybridJobQueueInfo, "queueInfo"

    # The list of Amazon Braket resources associated with the hybrid job.
    member associations : ::Array(AWS::Braket::Association), "associations"

    define_shape_methods
  end

  class GetQuantumTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the quantum task to retrieve.
    member quantum_task_arn : ::String, "quantumTaskArn", ignore_serialize: true, required: true, http: {location: :label, wire: "quantumTaskArn"}

    # A list of attributes to return additional information for. Only the
    # QueueInfo additional attribute name is currently supported.
    member additional_attribute_names : ::Array((AWS::Braket::QuantumTaskAdditionalAttributeName | ::String)), "additionalAttributeNames", converter: ::JSON::ArrayConverter(AWS::Braket::Converters::QuantumTaskAdditionalAttributeName), ignore_serialize: true, http: {location: :query, wire: "additionalAttributeNames", list: true}

    define_shape_methods
  end

  class GetQuantumTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the quantum task.
    member quantum_task_arn : ::String, "quantumTaskArn", required: true

    # **Required.**
    # The status of the quantum task.
    member status : (AWS::Braket::QuantumTaskStatus | ::String), "status", converter: AWS::Braket::Converters::QuantumTaskStatus, required: true

    # **Required.**
    # The ARN of the device the quantum task was run on.
    member device_arn : ::String, "deviceArn", required: true

    # **Required.**
    # The parameters for the device on which the quantum task ran.
    member device_parameters : ::String, "deviceParameters", required: true

    # **Required.**
    # The number of shots used in the quantum task.
    member shots : ::Int64, "shots", required: true

    # **Required.**
    # The S3 bucket where quantum task results are stored.
    member output_s3_bucket : ::String, "outputS3Bucket", required: true

    # **Required.**
    # The folder in the S3 bucket where quantum task results are stored.
    member output_s3_directory : ::String, "outputS3Directory", required: true

    # **Required.**
    # The time at which the quantum task was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The reason that a quantum task failed.
    member failure_reason : ::String, "failureReason"

    # The time at which the quantum task ended.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The tags that belong to this quantum task.
    member tags : ::Hash(::String, ::String), "tags"

    # The ARN of the Amazon Braket job associated with the quantum task.
    member job_arn : ::String, "jobArn"

    # Queue information for the requested quantum task. Only returned if
    # `QueueInfo` is specified in the `additionalAttributeNames"` field in
    # the `GetQuantumTask` API request.
    member queue_info : AWS::Braket::QuantumTaskQueueInfo, "queueInfo"

    # The list of Amazon Braket resources associated with the quantum task.
    member associations : ::Array(AWS::Braket::Association), "associations"

    # The number of successful shots for the quantum task. This is available
    # after a successfully completed quantum task.
    member num_successful_shots : ::Int64, "numSuccessfulShots"

    # Metadata about the action performed by the quantum task, including
    # information about the type of action and program counts.
    member action_metadata : AWS::Braket::ActionMetadata, "actionMetadata"

    # Enabled experimental capabilities for the quantum task, if any.
    member experimental_capabilities : AWS::Braket::ExperimentalCapabilities::Type, "experimentalCapabilities", converter: AWS::Braket::ExperimentalCapabilities

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::HybridJobAdditionalAttributeName, HybridJobAdditionalAttributeName,
    {QueueInfo, "QueueInfo", ""},
  )

  # Information about the queue for a specified hybrid job.
  class HybridJobQueueInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the queue.
    member queue : (AWS::Braket::QueueName | ::String), "queue", converter: AWS::Braket::Converters::QueueName, required: true

    # **Required.**
    # Current position of the hybrid job in the jobs queue.
    member position : ::String, "position", required: true

    # Optional. Provides more information about the queue position. For
    # example, if the hybrid job is complete and no longer in the queue, the
    # message field contains that information.
    member message : ::String, "message"

    define_shape_methods
  end

  # A list of parameters that specify the input channels, type of input
  # data, and where it is located.
  class InputFileConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A named input source that an Amazon Braket hybrid job can consume.
    member channel_name : ::String, "channelName", required: true

    # **Required.**
    # The location of the input data.
    member data_source : AWS::Braket::DataSource, "dataSource", required: true

    # The MIME type of the data.
    member content_type : ::String, "contentType"

    define_shape_methods
  end

  # Configures the resource instances to use while running the Amazon Braket
  # hybrid job on Amazon Braket.
  class InstanceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configures the type of resource instances to use while running an
    # Amazon Braket hybrid job.
    member instance_type : (AWS::Braket::InstanceType | ::String), "instanceType", converter: AWS::Braket::Converters::InstanceType, required: true

    # **Required.**
    # The size of the storage volume, in GB, to provision.
    member volume_size_in_gb : ::Int32, "volumeSizeInGb", required: true

    # Configures the number of resource instances to use while running an
    # Amazon Braket hybrid job on Amazon Braket. The default value is 1.
    member instance_count : ::Int32, "instanceCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::InstanceType, InstanceType,
    {MlT3Large, "ml.t3.large", ""},
    {MlT3Xlarge, "ml.t3.xlarge", ""},
    {MlT32Xlarge, "ml.t3.2xlarge", ""},
    {MlM4Xlarge, "ml.m4.xlarge", ""},
    {MlM42Xlarge, "ml.m4.2xlarge", ""},
    {MlM44Xlarge, "ml.m4.4xlarge", ""},
    {MlM410Xlarge, "ml.m4.10xlarge", ""},
    {MlM416Xlarge, "ml.m4.16xlarge", ""},
    {MlM5Large, "ml.m5.large", ""},
    {MlM5Xlarge, "ml.m5.xlarge", ""},
    {MlM52Xlarge, "ml.m5.2xlarge", ""},
    {MlM54Xlarge, "ml.m5.4xlarge", ""},
    {MlM512Xlarge, "ml.m5.12xlarge", ""},
    {MlM524Xlarge, "ml.m5.24xlarge", ""},
    {MlC4Xlarge, "ml.c4.xlarge", ""},
    {MlC42Xlarge, "ml.c4.2xlarge", ""},
    {MlC44Xlarge, "ml.c4.4xlarge", ""},
    {MlC48Xlarge, "ml.c4.8xlarge", ""},
    {MlC5Xlarge, "ml.c5.xlarge", ""},
    {MlC52Xlarge, "ml.c5.2xlarge", ""},
    {MlC54Xlarge, "ml.c5.4xlarge", ""},
    {MlC59Xlarge, "ml.c5.9xlarge", ""},
    {MlC518Xlarge, "ml.c5.18xlarge", ""},
    {MlC5NXlarge, "ml.c5n.xlarge", ""},
    {MlC5N2Xlarge, "ml.c5n.2xlarge", ""},
    {MlC5N4Xlarge, "ml.c5n.4xlarge", ""},
    {MlC5N9Xlarge, "ml.c5n.9xlarge", ""},
    {MlC5N18Xlarge, "ml.c5n.18xlarge", ""},
    {MlP4D24Xlarge, "ml.p4d.24xlarge", ""},
    {MlG4DnXlarge, "ml.g4dn.xlarge", ""},
    {MlG4Dn2Xlarge, "ml.g4dn.2xlarge", ""},
    {MlG4Dn4Xlarge, "ml.g4dn.4xlarge", ""},
    {MlG4Dn8Xlarge, "ml.g4dn.8xlarge", ""},
    {MlG4Dn12Xlarge, "ml.g4dn.12xlarge", ""},
    {MlG4Dn16Xlarge, "ml.g4dn.16xlarge", ""},
    {MlG6Xlarge, "ml.g6.xlarge", ""},
    {MlG62Xlarge, "ml.g6.2xlarge", ""},
    {MlG64Xlarge, "ml.g6.4xlarge", ""},
    {MlG68Xlarge, "ml.g6.8xlarge", ""},
    {MlG612Xlarge, "ml.g6.12xlarge", ""},
    {MlG616Xlarge, "ml.g6.16xlarge", ""},
    {MlG624Xlarge, "ml.g6.24xlarge", ""},
    {MlG648Xlarge, "ml.g6.48xlarge", ""},
    {MlG6EXlarge, "ml.g6e.xlarge", ""},
    {MlG6E2Xlarge, "ml.g6e.2xlarge", ""},
    {MlG6E4Xlarge, "ml.g6e.4xlarge", ""},
    {MlG6E8Xlarge, "ml.g6e.8xlarge", ""},
    {MlG6E12Xlarge, "ml.g6e.12xlarge", ""},
    {MlG6E16Xlarge, "ml.g6e.16xlarge", ""},
    {MlG6E24Xlarge, "ml.g6e.24xlarge", ""},
    {MlG6E48Xlarge, "ml.g6e.48xlarge", ""},
  )

  struct InternalServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because of an unknown error.
  class InternalServiceException < ServiceError
    json_error InternalServiceExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about the output locations for hybrid job
  # checkpoint data.
  class JobCheckpointConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies the S3 path where you want Amazon Braket to store
    # checkpoint data. For example, `s3://bucket-name/key-name-prefix`.
    member s3_uri : ::String, "s3Uri", required: true

    # (Optional) The local directory where checkpoint data is stored. The
    # default directory is `/opt/braket/checkpoints/`.
    member local_path : ::String, "localPath"

    define_shape_methods
  end

  # Details about the type and time events that occurred related to the
  # Amazon Braket hybrid job.
  class JobEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of event that occurred related to the Amazon Braket hybrid
    # job.
    member event_type : (AWS::Braket::JobEventType | ::String), "eventType", converter: AWS::Braket::Converters::JobEventType

    # The time of the event that occurred related to the Amazon Braket
    # hybrid job.
    member time_of_event : ::Time, "timeOfEvent", converter: AWS::JSON::DateTimeStringConverter

    # A message describing the event that occurred related to the Amazon
    # Braket hybrid job.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::JobEventType, JobEventType,
    {WaitingForPriority, "WAITING_FOR_PRIORITY", ""},
    {QueuedForExecution, "QUEUED_FOR_EXECUTION", ""},
    {StartingInstance, "STARTING_INSTANCE", ""},
    {DownloadingData, "DOWNLOADING_DATA", ""},
    {Running, "RUNNING", ""},
    {DeprioritizedDueToInactivity, "DEPRIORITIZED_DUE_TO_INACTIVITY", ""},
    {UploadingResults, "UPLOADING_RESULTS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {MaxRuntimeExceeded, "MAX_RUNTIME_EXCEEDED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Specifies the path to the S3 location where you want to store hybrid job
  # artifacts and the encryption key used to store them.
  class JobOutputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies the S3 path where you want Amazon Braket to store the
    # hybrid job training artifacts. For example,
    # `s3://bucket-name/key-name-prefix`.
    member s3_path : ::String, "s3Path", required: true

    # The AWS Key Management Service (AWS KMS) key that Amazon Braket uses
    # to encrypt the hybrid job training artifacts at rest using Amazon S3
    # server-side encryption.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::JobPrimaryStatus, JobPrimaryStatus,
    {Queued, "QUEUED", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Specifies limits for how long an Amazon Braket hybrid job can run.
  class JobStoppingCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum length of time, in seconds, that an Amazon Braket hybrid
    # job can run.
    member max_runtime_in_seconds : ::Int32, "maxRuntimeInSeconds"

    define_shape_methods
  end

  # Provides summary information about an Amazon Braket hybrid job.
  class JobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the Amazon Braket hybrid job.
    member status : (AWS::Braket::JobPrimaryStatus | ::String), "status", converter: AWS::Braket::Converters::JobPrimaryStatus, required: true

    # **Required.**
    # The ARN of the Amazon Braket hybrid job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The name of the Amazon Braket hybrid job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The primary device used by an Amazon Braket hybrid job.
    member device : ::String, "device", required: true

    # **Required.**
    # The time at which the Amazon Braket hybrid job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The time at which the Amazon Braket hybrid job was started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the Amazon Braket hybrid job ended.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # Displays the key, value pairs of tags associated with this hybrid job.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the `resourceArn` for the resource whose tags to display.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Displays the key, value pairs of tags associated with this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Contains information about validation failures that occurred during the
  # processing of a program set in a quantum task.
  class ProgramSetValidationFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The index of the program within the program set that failed
    # validation.
    member program_index : ::Int64, "programIndex", required: true

    # The index of the input within the program set that failed validation.
    member inputs_index : ::Int64, "inputsIndex"

    # A list of error messages describing the validation failures that
    # occurred.
    member errors : ::Array(::String), "errors"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::QuantumTaskAdditionalAttributeName, QuantumTaskAdditionalAttributeName,
    {QueueInfo, "QueueInfo", ""},
  )

  # The queue information for the specified quantum task.
  class QuantumTaskQueueInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the queue.
    member queue : (AWS::Braket::QueueName | ::String), "queue", converter: AWS::Braket::Converters::QueueName, required: true

    # **Required.**
    # Current position of the quantum task in the quantum tasks queue.
    member position : ::String, "position", required: true

    # Optional. Specifies the priority of the queue. Quantum tasks in a
    # priority queue are processed before the quantum tasks in a normal
    # queue.
    member queue_priority : (AWS::Braket::QueuePriority | ::String), "queuePriority", converter: AWS::Braket::Converters::QueuePriority

    # Optional. Provides more information about the queue position. For
    # example, if the quantum task is complete and no longer in the queue,
    # the message field contains that information.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::QuantumTaskStatus, QuantumTaskStatus,
    {Created, "CREATED", ""},
    {Queued, "QUEUED", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Includes information about a quantum task.
  class QuantumTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the quantum task.
    member quantum_task_arn : ::String, "quantumTaskArn", required: true

    # **Required.**
    # The status of the quantum task.
    member status : (AWS::Braket::QuantumTaskStatus | ::String), "status", converter: AWS::Braket::Converters::QuantumTaskStatus, required: true

    # **Required.**
    # The ARN of the device the quantum task ran on.
    member device_arn : ::String, "deviceArn", required: true

    # **Required.**
    # The shots used for the quantum task.
    member shots : ::Int64, "shots", required: true

    # **Required.**
    # The S3 bucket where the quantum task result file is stored.
    member output_s3_bucket : ::String, "outputS3Bucket", required: true

    # **Required.**
    # The folder in the S3 bucket where the quantum task result file is
    # stored.
    member output_s3_directory : ::String, "outputS3Directory", required: true

    # **Required.**
    # The time at which the quantum task was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The time at which the quantum task finished.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # Displays the key, value pairs of tags associated with this quantum
    # task.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::QueueName, QueueName,
    {QuantumTasksQueue, "QUANTUM_TASKS_QUEUE", ""},
    {JobsQueue, "JOBS_QUEUE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Braket::QueuePriority, QueuePriority,
    {Normal, "Normal", ""},
    {Priority, "Priority", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Information about the Amazon S3 storage used by the Amazon Braket hybrid
  # job.
  class S3DataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Depending on the value specified for the `S3DataType`, identifies
    # either a key name prefix or a manifest that locates the S3 data
    # source.
    member s3_uri : ::String, "s3Uri", required: true

    define_shape_methods
  end

  # Contains information about algorithm scripts used for the Amazon Braket
  # hybrid job.
  class ScriptModeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entry point in the algorithm scripts from where the execution
    # begins in the hybrid job.
    member entry_point : ::String, "entryPoint", required: true

    # **Required.**
    # The URI that specifies the S3 path to the algorithm scripts used by an
    # Amazon Braket hybrid job.
    member s3_uri : ::String, "s3Uri", required: true

    # The type of compression used to store the algorithm scripts in Amazon
    # S3 storage.
    member compression_type : (AWS::Braket::CompressionType | ::String), "compressionType", converter: AWS::Braket::Converters::CompressionType

    define_shape_methods
  end

  # The filter used to search for devices.
  class SearchDevicesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the device parameter to filter based on. Only `deviceArn`
    # filter name is currently supported.
    member name : ::String, "name", required: true

    # **Required.**
    # The values used to filter devices based on the filter name.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  class SearchDevicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Array of SearchDevicesFilter objects to use when searching for
    # devices.
    member filters : ::Array(AWS::Braket::SearchDevicesFilter), "filters", required: true

    # A token used for pagination of results returned in the response. Use
    # the token returned from the previous request to continue search where
    # the previous request ended.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class SearchDevicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of `DeviceSummary` objects for devices that match the
    # specified filter values.
    member devices : ::Array(AWS::Braket::DeviceSummary), "devices", required: true

    # A token used for pagination of results, or null if there are no
    # additional results. Use the token value in a subsequent request to
    # continue search where the previous request ended.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A filter used to search for Amazon Braket hybrid jobs. You can combine
  # multiple filters in a single request, except that `jobArn` cannot be
  # combined with any other filter.
  class SearchJobsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the hybrid job parameter to filter based on. Supported
    # filter names:
    #
    # `jobArn` — Filter by the job ARN. Supports the `EQUAL` operator
    # only. Cannot be combined with other filters.
    #
    # `jobName` — Filter by the job name. Supports the `EQUAL` operator
    # for exact match, or the `CONTAINS` operator for substring match. For
    # example, use `CONTAINS` with a value of `my-experiment` to find all
    # jobs whose name includes "my-experiment".
    #
    # `deviceArn` — Filter by the target device. Supports the `EQUAL`
    # operator only. The value can be a device ARN (for example,
    # `arn:aws:braket:us-east-1::device/qpu/ionq/Aria-1`) or a local
    # simulator identifier (for example, `local:braket/default`).
    #
    # `createdAt` — Filter by the job creation time. Supports the `EQUAL`,
    # `GT`, `GTE`, `LT`, `LTE`, and `BETWEEN` operators. Values must be in
    # RFC 3339 date-time format.
    member name : ::String, "name", required: true

    # **Required.**
    # The values used to filter hybrid jobs based on the filter name and
    # operator. Each filter accepts an array of values. Most filters accept
    # a single value, except `createdAt` with the `BETWEEN` operator, which
    # requires exactly two values.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # An operator to use for the filter. The supported operators depend on
    # the filter name. See the `name` parameter for details.
    member operator : (AWS::Braket::SearchJobsFilterOperator | ::String), "operator", converter: AWS::Braket::Converters::SearchJobsFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::SearchJobsFilterOperator, SearchJobsFilterOperator,
    {Lt, "LT", ""},
    {Lte, "LTE", ""},
    {Equal, "EQUAL", ""},
    {Gt, "GT", ""},
    {Gte, "GTE", ""},
    {Between, "BETWEEN", ""},
    {Contains, "CONTAINS", ""},
  )

  class SearchJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Array of SearchJobsFilter objects to use when searching for hybrid
    # jobs.
    member filters : ::Array(AWS::Braket::SearchJobsFilter), "filters", required: true

    # A token used for pagination of results returned in the response. Use
    # the token returned from the previous request to continue search where
    # the previous request ended.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class SearchJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of `JobSummary` objects for devices that match the specified
    # filter values.
    member jobs : ::Array(AWS::Braket::JobSummary), "jobs", required: true

    # A token used for pagination of results, or `null` if there are no
    # additional results. Use the token value in a subsequent request to
    # continue search where the previous request ended.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A filter used to search for quantum tasks.
  class SearchQuantumTasksFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the quantum task parameter to filter based on. Filter name
    # can be either `quantumTaskArn`, `deviceArn`, `jobArn`, `status` or
    # `createdAt`.
    member name : ::String, "name", required: true

    # **Required.**
    # The values used to filter quantum tasks based on the filter name and
    # operator.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # An operator to use for the filter.
    member operator : (AWS::Braket::SearchQuantumTasksFilterOperator | ::String), "operator", converter: AWS::Braket::Converters::SearchQuantumTasksFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::SearchQuantumTasksFilterOperator, SearchQuantumTasksFilterOperator,
    {Lt, "LT", ""},
    {Lte, "LTE", ""},
    {Equal, "EQUAL", ""},
    {Gt, "GT", ""},
    {Gte, "GTE", ""},
    {Between, "BETWEEN", ""},
  )

  class SearchQuantumTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Array of `SearchQuantumTasksFilter` objects to use when searching for
    # quantum tasks.
    member filters : ::Array(AWS::Braket::SearchQuantumTasksFilter), "filters", required: true

    # A token used for pagination of results returned in the response. Use
    # the token returned from the previous request to continue search where
    # the previous request ended.
    member next_token : ::String, "nextToken"

    # Maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class SearchQuantumTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of `QuantumTaskSummary` objects for quantum tasks that match
    # the specified filters.
    member quantum_tasks : ::Array(AWS::Braket::QuantumTaskSummary), "quantumTasks", required: true

    # A token used for pagination of results, or null if there are no
    # additional results. Use the token value in a subsequent request to
    # continue search where the previous request ended.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Specifies filter criteria for searching spending limits. Use filters to
  # narrow down results based on specific attributes.
  class SearchSpendingLimitsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field to filter on. Currently supports `deviceArn` and
    # `spendingLimitArn`.
    member name : ::String, "name", required: true

    # **Required.**
    # An array of values to match against the specified field.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # The comparison operator to use when filtering.
    member operator : (AWS::Braket::SearchSpendingLimitsFilterOperator | ::String), "operator", converter: AWS::Braket::Converters::SearchSpendingLimitsFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::SearchSpendingLimitsFilterOperator, SearchSpendingLimitsFilterOperator,
    {Equal, "EQUAL", ""},
  )

  class SearchSpendingLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to retrieve the next page of results. This value is returned
    # from a previous call to SearchSpendingLimits when there are more
    # results available.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call. Minimum
    # value of 1, maximum value of 100. Default is 20.
    member max_results : ::Int32, "maxResults"

    # The filters to apply when searching for spending limits. Use filters
    # to narrow down the results based on specific criteria.
    member filters : ::Array(AWS::Braket::SearchSpendingLimitsFilter), "filters"

    define_shape_methods
  end

  class SearchSpendingLimitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of spending limit summaries that match the specified filters.
    member spending_limits : ::Array(AWS::Braket::SpendingLimitSummary), "spendingLimits", required: true

    # The token to retrieve the next page of results. This value is null
    # when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because a service quota is exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Contains summary information about a spending limit, including current
  # spending status and configuration details.
  class SpendingLimitSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the spending
    # limit.
    member spending_limit_arn : ::String, "spendingLimitArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the quantum device associated with
    # this spending limit.
    member device_arn : ::String, "deviceArn", required: true

    # **Required.**
    # The time period during which the spending limit is active.
    member time_period : AWS::Braket::TimePeriod, "timePeriod", required: true

    # **Required.**
    # The maximum spending amount allowed for the device during the
    # specified time period, in USD.
    member spending_limit : ::String, "spendingLimit", required: true

    # **Required.**
    # The amount currently queued for spending on the device, in USD.
    member queued_spend : ::String, "queuedSpend", required: true

    # **Required.**
    # The total amount spent on the device so far during the current time
    # period, in USD.
    member total_spend : ::String, "totalSpend", required: true

    # **Required.**
    # The date and time when the spending limit was created, in epoch
    # seconds.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the spending limit was last modified, in epoch
    # seconds.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The tags associated with the spending limit. Each tag consists of a
    # key and an optional value.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the `resourceArn` of the resource to which a tag will be
    # added.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Specify the tags to add to the resource. Tags can be specified as a
    # key-value map.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The API throttling rate limit is exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Defines a time range for spending limits, specifying when the limit is
  # active.
  class TimePeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start date and time for the spending limit period, in epoch
    # seconds.
    member start_at : ::Time, "startAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end date and time for the spending limit period, in epoch seconds.
    member end_at : ::Time, "endAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the `resourceArn` for the resource from which to remove the
    # tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Specify the keys for the tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateSpendingLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the spending limit to update.
    member spending_limit_arn : ::String, "spendingLimitArn", ignore_serialize: true, required: true, http: {location: :label, wire: "spendingLimitArn"}

    # **Required.**
    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, Amazon Braket ignores the request, but does not return an
    # error.
    member client_token : ::String, "clientToken", required: true

    # The new maximum amount that can be spent on the specified device, in
    # USD.
    member spending_limit : ::String, "spendingLimit"

    # The new time period during which the spending limit is active,
    # including start and end dates.
    member time_period : AWS::Braket::TimePeriod, "timePeriod"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSpendingLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The reason for validation failure.
    member reason : (AWS::Braket::ValidationExceptionReason | ::String), "reason", converter: AWS::Braket::Converters::ValidationExceptionReason

    # The validation failures in the program set submitted in the request.
    member program_set_validation_failures : ::Array(AWS::Braket::ProgramSetValidationFailure), "programSetValidationFailures"

    define_shape_methods
  end

  # The input request failed to satisfy constraints expected by Amazon
  # Braket.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Braket::ValidationExceptionReason, ValidationExceptionReason,
    {ProgramSetValidationFailed, "ProgramSetValidationFailed", ""},
  )
end
