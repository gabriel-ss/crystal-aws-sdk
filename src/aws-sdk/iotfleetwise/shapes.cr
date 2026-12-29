require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IoTFleetWise
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient permission to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # A signal that represents a vehicle device such as the engine, heater,
  # and door locks. Data from an actuator reports the state of a certain
  # vehicle device.
  #
  # **Note:**
  #
  # Updating actuator data can change the state of a device. For example,
  # you can turn on or off the heater by updating its actuator data.
  class Actuator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified name of the actuator. For example, the fully
    # qualified name of an actuator might be `Vehicle.Front.Left.Door.Lock`.
    member fully_qualified_name : ::String, "fullyQualifiedName", required: true

    # **Required.**
    # The specified data type of the actuator.
    member data_type : (AWS::IoTFleetWise::NodeDataType | ::String), "dataType", converter: AWS::IoTFleetWise::Converters::NodeDataType, required: true

    # A brief description of the actuator.
    member description : ::String, "description"

    # The scientific unit for the actuator.
    member unit : ::String, "unit"

    # A list of possible values an actuator can take.
    member allowed_values : ::Array(::String), "allowedValues"

    # The specified possible minimum value of an actuator.
    member min : ::Float64, "min", converter: AWS::JSON::Float64Converter

    # The specified possible maximum value of an actuator.
    member max : ::Float64, "max", converter: AWS::JSON::Float64Converter

    # **Deprecated.** assignedValue is no longer in use
    #
    # A specified value for the actuator.
    member assigned_value : ::String, "assignedValue"

    # The deprecation message for the node or the branch that was moved or
    # deleted.
    member deprecation_message : ::String, "deprecationMessage"

    # A comment in addition to the description.
    member comment : ::String, "comment"

    # The fully qualified name of the struct node for the actuator if the
    # data type of the actuator is `Struct` or `StructArray`. For example,
    # the struct fully qualified name of an actuator might be
    # `Vehicle.Door.LockStruct`.
    member struct_fully_qualified_name : ::String, "structFullyQualifiedName"

    define_shape_methods
  end

  class AssociateVehicleFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the vehicle to associate with the fleet.
    member vehicle_name : ::String, "vehicleName", required: true

    # **Required.**
    # The ID of a fleet.
    member fleet_id : ::String, "fleetId", required: true

    define_shape_methods
  end

  class AssociateVehicleFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A signal that represents static information about the vehicle, such as
  # engine type or manufacturing date.
  class Attribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified name of the attribute. For example, the fully
    # qualified name of an attribute might be `Vehicle.Body.Engine.Type`.
    member fully_qualified_name : ::String, "fullyQualifiedName", required: true

    # **Required.**
    # The specified data type of the attribute.
    member data_type : (AWS::IoTFleetWise::NodeDataType | ::String), "dataType", converter: AWS::IoTFleetWise::Converters::NodeDataType, required: true

    # A brief description of the attribute.
    member description : ::String, "description"

    # The scientific unit for the attribute.
    member unit : ::String, "unit"

    # A list of possible values an attribute can be assigned.
    member allowed_values : ::Array(::String), "allowedValues"

    # The specified possible minimum value of the attribute.
    member min : ::Float64, "min", converter: AWS::JSON::Float64Converter

    # The specified possible maximum value of the attribute.
    member max : ::Float64, "max", converter: AWS::JSON::Float64Converter

    # **Deprecated.** assignedValue is no longer in use
    #
    # A specified value for the attribute.
    member assigned_value : ::String, "assignedValue"

    # The default value of the attribute.
    member default_value : ::String, "defaultValue"

    # The deprecation message for the node or the branch that was moved or
    # deleted.
    member deprecation_message : ::String, "deprecationMessage"

    # A comment in addition to the description.
    member comment : ::String, "comment"

    define_shape_methods
  end

  class BatchCreateVehicleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of information about each vehicle to create. For more
    # information, see the API data type.
    member vehicles : ::Array(AWS::IoTFleetWise::CreateVehicleRequestItem), "vehicles", required: true

    define_shape_methods
  end

  class BatchCreateVehicleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of information about a batch of created vehicles. For more
    # information, see the API data type.
    member vehicles : ::Array(AWS::IoTFleetWise::CreateVehicleResponseItem), "vehicles"

    # A list of information about creation errors, or an empty list if there
    # aren't any errors.
    member errors : ::Array(AWS::IoTFleetWise::CreateVehicleError), "errors"

    define_shape_methods
  end

  class BatchUpdateVehicleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of information about the vehicles to update. For more
    # information, see the API data type.
    member vehicles : ::Array(AWS::IoTFleetWise::UpdateVehicleRequestItem), "vehicles", required: true

    define_shape_methods
  end

  class BatchUpdateVehicleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of information about the batch of updated vehicles.
    #
    # **Note:**
    #
    # This list contains only unique IDs for the vehicles that were updated.
    member vehicles : ::Array(AWS::IoTFleetWise::UpdateVehicleResponseItem), "vehicles"

    # A list of information about errors returned while updating a batch of
    # vehicles, or, if there aren't any errors, an empty list.
    member errors : ::Array(AWS::IoTFleetWise::UpdateVehicleError), "errors"

    define_shape_methods
  end

  # A group of signals that are defined in a hierarchical structure.
  class Branch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified name of the branch. For example, the fully
    # qualified name of a branch might be `Vehicle.Body.Engine`.
    member fully_qualified_name : ::String, "fullyQualifiedName", required: true

    # A brief description of the branch.
    member description : ::String, "description"

    # The deprecation message for the node or the branch that was moved or
    # deleted.
    member deprecation_message : ::String, "deprecationMessage"

    # A comment in addition to the description.
    member comment : ::String, "comment"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::CampaignStatus, CampaignStatus,
    {Creating, "CREATING", ""},
    {WaitingForApproval, "WAITING_FOR_APPROVAL", ""},
    {Running, "RUNNING", ""},
    {Suspended, "SUSPENDED", ""},
  )

  # Information about a campaign.
  #
  # You can use the API operation to return this information about multiple
  # created campaigns.
  class CampaignSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time the campaign was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The last time the campaign was modified.
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Resource Name (ARN) of a campaign.
    member arn : ::String, "arn"

    # The name of a campaign.
    member name : ::String, "name"

    # The description of the campaign.
    member description : ::String, "description"

    # The ARN of the signal catalog associated with the campaign.
    member signal_catalog_arn : ::String, "signalCatalogArn"

    # The ARN of a vehicle or fleet to which the campaign is deployed.
    member target_arn : ::String, "targetArn"

    # The state of a campaign. The status can be one of the following:
    #
    # - `CREATING` - Amazon Web Services IoT FleetWise is processing your
    #   request to create the campaign.
    # - `WAITING_FOR_APPROVAL` - After a campaign is created, it enters the
    #   `WAITING_FOR_APPROVAL` state. To allow Amazon Web Services IoT
    #   FleetWise to deploy the campaign to the target vehicle or fleet, use
    #   the API operation to approve the campaign.
    # - `RUNNING` - The campaign is active.
    # - `SUSPENDED` - The campaign is suspended. To resume the campaign, use
    #   the API operation.
    member status : (AWS::IoTFleetWise::CampaignStatus | ::String), "status", converter: AWS::IoTFleetWise::Converters::CampaignStatus

    define_shape_methods
  end

  # Configurations used to create a decoder manifest.
  class CanDbcDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about a network interface.
    member network_interface : ::String, "networkInterface", required: true

    # **Required.**
    # A list of DBC files. You can upload only one DBC file for each network
    # interface and specify up to five (inclusive) files in the list. The
    # DBC file can be a maximum size of 200 MB.
    member can_dbc_files : ::Array(::Bytes), "canDbcFiles", converter: ::JSON::ArrayConverter(AWS::JSON::Base64Converter), required: true

    # Pairs every signal specified in your vehicle model with a signal
    # decoder.
    member signals_map : ::Hash(::String, ::String), "signalsMap"

    define_shape_methods
  end

  # A single controller area network (CAN) device interface.
  class CanInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the interface.
    member name : ::String, "name", required: true

    # The name of the communication protocol for the interface.
    member protocol_name : ::String, "protocolName"

    # The version of the communication protocol for the interface.
    member protocol_version : ::String, "protocolVersion"

    define_shape_methods
  end

  # Information about a single controller area network (CAN) signal and the
  # messages it receives and transmits.
  class CanSignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the message.
    member message_id : ::Int32, "messageId", default: 0, required: true

    # **Required.**
    # Whether the byte ordering of a CAN message is big-endian.
    member is_big_endian : ::Bool, "isBigEndian", default: false, required: true

    # **Required.**
    # Determines whether the message is signed (`true`) or not (`false`). If
    # it's signed, the message can represent both positive and negative
    # numbers. The `isSigned` parameter only applies to the `INTEGER` raw
    # signal type, and it doesn't affect the `FLOATING_POINT` raw signal
    # type.
    member is_signed : ::Bool, "isSigned", default: false, required: true

    # **Required.**
    # Indicates the beginning of the CAN signal. This should always be the
    # least significant bit (LSB).
    #
    # This value might be different from the value in a DBC file. For little
    # endian signals, `startBit` is the same value as in the DBC file. For
    # big endian signals in a DBC file, the start bit is the most
    # significant bit (MSB). You will have to calculate the LSB instead and
    # pass it as the `startBit`.
    member start_bit : ::Int32, "startBit", default: 0, required: true

    # **Required.**
    # The offset used to calculate the signal value. Combined with factor,
    # the calculation is `value = raw_value * factor + offset`.
    member offset : ::Float64, "offset", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # A multiplier used to decode the CAN message.
    member factor : ::Float64, "factor", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # How many bytes of data are in the message.
    member length : ::Int32, "length", default: 0, required: true

    # The name of the signal.
    member name : ::String, "name"

    # The value type of the signal. The default value is `INTEGER`.
    member signal_value_type : (AWS::IoTFleetWise::SignalValueType | ::String), "signalValueType", converter: AWS::IoTFleetWise::Converters::SignalValueType

    define_shape_methods
  end

  # The log delivery option to send data to Amazon CloudWatch Logs.
  class CloudWatchLogDeliveryOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of log to send data to Amazon CloudWatch Logs.
    member log_type : (AWS::IoTFleetWise::LogType | ::String), "logType", converter: AWS::IoTFleetWise::Converters::LogType, required: true

    # The Amazon CloudWatch Logs group the operation sends data to.
    member log_group_name : ::String, "logGroupName"

    define_shape_methods
  end

  # Specifies what data to collect and how often or when to collect it.
  module CollectionScheme
    module Readers
      define_variant_readers(
        {as_time_based_collection_scheme, Variants::TimeBasedCollectionScheme, AWS::IoTFleetWise::TimeBasedCollectionScheme},
        {as_condition_based_collection_scheme, Variants::ConditionBasedCollectionScheme, AWS::IoTFleetWise::ConditionBasedCollectionScheme},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about a collection scheme that uses a time period to
      # decide how often to collect data.
      class TimeBasedCollectionScheme
        getter value : AWS::IoTFleetWise::TimeBasedCollectionScheme

        def initialize(@value : AWS::IoTFleetWise::TimeBasedCollectionScheme)
        end

        include Readers
        override_variant_reader(as_time_based_collection_scheme, AWS::IoTFleetWise::TimeBasedCollectionScheme)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::TimeBasedCollectionScheme.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about a collection scheme that uses a simple logical
      # expression to recognize what data to collect.
      class ConditionBasedCollectionScheme
        getter value : AWS::IoTFleetWise::ConditionBasedCollectionScheme

        def initialize(@value : AWS::IoTFleetWise::ConditionBasedCollectionScheme)
        end

        include Readers
        override_variant_reader(as_condition_based_collection_scheme, AWS::IoTFleetWise::ConditionBasedCollectionScheme)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::ConditionBasedCollectionScheme.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TimeBasedCollectionScheme | Variants::ConditionBasedCollectionScheme | Unknown

    define_variant_factories(
      {time_based_collection_scheme, TimeBasedCollectionScheme, AWS::IoTFleetWise::TimeBasedCollectionScheme},
      {condition_based_collection_scheme, ConditionBasedCollectionScheme, AWS::IoTFleetWise::ConditionBasedCollectionScheme},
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
                 when "timeBasedCollectionScheme"      then Variants::TimeBasedCollectionScheme.new(pull)
                 when "conditionBasedCollectionScheme" then Variants::ConditionBasedCollectionScheme.new(pull)
                 else                                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CollectionScheme",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CollectionScheme",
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
              in Variants::TimeBasedCollectionScheme      then "timeBasedCollectionScheme"
              in Variants::ConditionBasedCollectionScheme then "conditionBasedCollectionScheme"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTFleetWise::CollectionScheme::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTFleetWise::CollectionScheme.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTFleetWise::CollectionScheme.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTFleetWise::CollectionScheme.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTFleetWise::CollectionScheme.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::Compression, Compression,
    {Off, "OFF", ""},
    {Snappy, "SNAPPY", ""},
  )

  # Information about a collection scheme that uses a simple logical
  # expression to recognize what data to collect.
  class ConditionBasedCollectionScheme
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The logical expression used to recognize what data to collect. For
    # example, `$variable.`Vehicle.OutsideAirTemperature` >= 105.0`.
    member expression : ::String, "expression", required: true

    # The minimum duration of time between two triggering events to collect
    # data, in milliseconds.
    #
    # **Note:**
    #
    # If a signal changes often, you might want to collect data at a slower
    # rate.
    member minimum_trigger_interval_ms : ::Int64, "minimumTriggerIntervalMs"

    # Whether to collect data for all triggering events (`ALWAYS`). Specify
    # (`RISING_EDGE`), or specify only when the condition first evaluates to
    # false. For example, triggering on "AirbagDeployed"; Users aren't
    # interested on triggering when the airbag is already exploded; they
    # only care about the change from not deployed => deployed.
    member trigger_mode : (AWS::IoTFleetWise::TriggerMode | ::String), "triggerMode", converter: AWS::IoTFleetWise::Converters::TriggerMode

    # Specifies the version of the conditional expression language.
    member condition_language_version : ::Int32, "conditionLanguageVersion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " expression="
      io << "[REDACTED]"
      io << ", minimum_trigger_interval_ms="
      @minimum_trigger_interval_ms.inspect(io)
      io << ", trigger_mode="
      @trigger_mode.inspect(io)
      io << ", condition_language_version="
      @condition_language_version.inspect(io)
      io << ">"
    end
  end

  # Specifies the condition under which a signal fetch occurs.
  class ConditionBasedSignalFetchConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The condition that must be satisfied to trigger a signal fetch.
    member condition_expression : ::String, "conditionExpression", required: true

    # **Required.**
    # Indicates the mode in which the signal fetch is triggered.
    member trigger_mode : (AWS::IoTFleetWise::TriggerMode | ::String), "triggerMode", converter: AWS::IoTFleetWise::Converters::TriggerMode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " condition_expression="
      io << "[REDACTED]"
      io << ", trigger_mode="
      @trigger_mode.inspect(io)
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The resource on which there are conflicting operations.
    member resource : ::String, "resource"

    # **Required.**
    # The type of resource on which there are conflicting operations..
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request has conflicting operations. This can occur if you're trying
  # to perform more than one operation on the same resource at the same
  # time.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the campaign to create.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the signal catalog to associate with
    # the campaign.
    member signal_catalog_arn : ::String, "signalCatalogArn", required: true

    # **Required.**
    # The ARN of the vehicle or fleet to deploy a campaign to.
    member target_arn : ::String, "targetArn", required: true

    # **Required.**
    # The data collection scheme associated with the campaign. You can
    # specify a scheme that collects data based on time or an event.
    member collection_scheme : AWS::IoTFleetWise::CollectionScheme::Type, "collectionScheme", converter: AWS::IoTFleetWise::CollectionScheme, required: true

    # An optional description of the campaign to help identify its purpose.
    member description : ::String, "description"

    # The time, in milliseconds, to deliver a campaign after it was
    # approved. If it's not specified, `0` is used.
    #
    # Default: `0`
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the campaign expires, in seconds since epoch (January 1, 1970
    # at midnight UTC time). Vehicle data isn't collected after the campaign
    # expires.
    #
    # Default: 253402214400 (December 31, 9999, 00:00:00 UTC)
    member expiry_time : ::Time, "expiryTime", converter: AWS::JSON::EpochSecondsConverter

    # How long (in milliseconds) to collect raw data after a triggering
    # event initiates the collection. If it's not specified, `0` is used.
    #
    # Default: `0`
    member post_trigger_collection_duration : ::Int64, "postTriggerCollectionDuration"

    # Option for a vehicle to send diagnostic trouble codes to Amazon Web
    # Services IoT FleetWise. If you want to send diagnostic trouble codes,
    # use `SEND_ACTIVE_DTCS`. If it's not specified, `OFF` is used.
    #
    # Default: `OFF`
    member diagnostics_mode : (AWS::IoTFleetWise::DiagnosticsMode | ::String), "diagnosticsMode", converter: AWS::IoTFleetWise::Converters::DiagnosticsMode

    # Determines whether to store collected data after a vehicle lost a
    # connection with the cloud. After a connection is re-established, the
    # data is automatically forwarded to Amazon Web Services IoT FleetWise.
    # If you want to store collected data when a vehicle loses connection
    # with the cloud, use `TO_DISK`. If it's not specified, `OFF` is used.
    #
    # Default: `OFF`
    member spooling_mode : (AWS::IoTFleetWise::SpoolingMode | ::String), "spoolingMode", converter: AWS::IoTFleetWise::Converters::SpoolingMode

    # Determines whether to compress signals before transmitting data to
    # Amazon Web Services IoT FleetWise. If you don't want to compress the
    # signals, use `OFF`. If it's not specified, `SNAPPY` is used.
    #
    # Default: `SNAPPY`
    member compression : (AWS::IoTFleetWise::Compression | ::String), "compression", converter: AWS::IoTFleetWise::Converters::Compression

    # **Deprecated.** priority is no longer used or needed as input
    #
    # A number indicating the priority of one campaign over another campaign
    # for a certain vehicle or fleet. A campaign with the lowest value is
    # deployed to vehicles before any other campaigns. If it's not
    # specified, `0` is used.
    #
    # Default: `0`
    member priority : ::Int32, "priority"

    # A list of information about signals to collect.
    #
    # **Note:**
    #
    # If you upload a signal as a condition in a data partition for a
    # campaign, then those same signals must be included in
    # `signalsToCollect`.
    member signals_to_collect : ::Array(AWS::IoTFleetWise::SignalInformation), "signalsToCollect"

    # A list of vehicle attributes to associate with a campaign.
    #
    # Enrich the data with specified vehicle attributes. For example, add
    # `make` and `model` to the campaign, and Amazon Web Services IoT
    # FleetWise will associate the data with those attributes as dimensions
    # in Amazon Timestream. You can then query the data against `make` and
    # `model`.
    #
    # Default: An empty array
    member data_extra_dimensions : ::Array(::String), "dataExtraDimensions"

    # Metadata that can be used to manage the campaign.
    member tags : ::Array(AWS::IoTFleetWise::Tag), "tags"

    # The destination where the campaign sends data. You can send data to an
    # MQTT topic, or store it in Amazon S3 or Amazon Timestream.
    #
    # MQTT is the publish/subscribe messaging protocol used by Amazon Web
    # Services IoT to communicate with your devices.
    #
    # Amazon S3 optimizes the cost of data storage and provides additional
    # mechanisms to use vehicle data, such as data lakes, centralized data
    # storage, data processing pipelines, and analytics. Amazon Web Services
    # IoT FleetWise supports at-least-once file delivery to S3. Your vehicle
    # data is stored on multiple Amazon Web Services IoT FleetWise servers
    # for redundancy and high availability.
    #
    # You can use Amazon Timestream to access and analyze time series data,
    # and Timestream to query vehicle data so that you can identify trends
    # and patterns.
    member data_destination_configs : ::Array(AWS::IoTFleetWise::DataDestinationConfig::Type), "dataDestinationConfigs", converter: AWS::IoTFleetWise::DataDestinationConfig::JSONArrayConverter

    # The data partitions associated with the signals collected from the
    # vehicle.
    member data_partitions : ::Array(AWS::IoTFleetWise::DataPartition), "dataPartitions"

    # A list of information about signals to fetch.
    member signals_to_fetch : ::Array(AWS::IoTFleetWise::SignalFetchInformation), "signalsToFetch"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", signal_catalog_arn="
      @signal_catalog_arn.inspect(io)
      io << ", target_arn="
      @target_arn.inspect(io)
      io << ", collection_scheme="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", expiry_time="
      @expiry_time.inspect(io)
      io << ", post_trigger_collection_duration="
      @post_trigger_collection_duration.inspect(io)
      io << ", diagnostics_mode="
      @diagnostics_mode.inspect(io)
      io << ", spooling_mode="
      @spooling_mode.inspect(io)
      io << ", compression="
      @compression.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", signals_to_collect="
      io << "[REDACTED]"
      io << ", data_extra_dimensions="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", data_destination_configs="
      @data_destination_configs.inspect(io)
      io << ", data_partitions="
      io << "[REDACTED]"
      io << ", signals_to_fetch="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the created campaign.
    member name : ::String, "name"

    # The ARN of the created campaign.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class CreateDecoderManifestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the decoder manifest to create.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the vehicle model (model manifest).
    member model_manifest_arn : ::String, "modelManifestArn", required: true

    # A brief description of the decoder manifest.
    member description : ::String, "description"

    # A list of information about signal decoders.
    member signal_decoders : ::Array(AWS::IoTFleetWise::SignalDecoder), "signalDecoders"

    # A list of information about available network interfaces.
    member network_interfaces : ::Array(AWS::IoTFleetWise::NetworkInterface), "networkInterfaces"

    # Use default decoders for all unmapped signals in the model. You don't
    # need to provide any detailed decoding information.
    #
    # **Important:**
    #
    # Access to certain Amazon Web Services IoT FleetWise features is
    # currently gated. For more information, see [Amazon Web Services Region
    # and feature
    # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    member default_for_unmapped_signals : (AWS::IoTFleetWise::DefaultForUnmappedSignalsType | ::String), "defaultForUnmappedSignals", converter: AWS::IoTFleetWise::Converters::DefaultForUnmappedSignalsType

    # Metadata that can be used to manage the decoder manifest.
    member tags : ::Array(AWS::IoTFleetWise::Tag), "tags"

    define_shape_methods
  end

  class CreateDecoderManifestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the created decoder manifest.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the created decoder manifest.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class CreateFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the fleet to create.
    member fleet_id : ::String, "fleetId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of a signal catalog.
    member signal_catalog_arn : ::String, "signalCatalogArn", required: true

    # A brief description of the fleet to create.
    member description : ::String, "description"

    # Metadata that can be used to manage the fleet.
    member tags : ::Array(AWS::IoTFleetWise::Tag), "tags"

    define_shape_methods
  end

  class CreateFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the created fleet.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the created fleet.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class CreateModelManifestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vehicle model to create.
    member name : ::String, "name", required: true

    # **Required.**
    # A list of nodes, which are a general abstraction of signals.
    member nodes : ::Array(::String), "nodes", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of a signal catalog.
    member signal_catalog_arn : ::String, "signalCatalogArn", required: true

    # A brief description of the vehicle model.
    member description : ::String, "description"

    # Metadata that can be used to manage the vehicle model.
    member tags : ::Array(AWS::IoTFleetWise::Tag), "tags"

    define_shape_methods
  end

  class CreateModelManifestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the created vehicle model.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the created vehicle model.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class CreateSignalCatalogRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the signal catalog to create.
    member name : ::String, "name", required: true

    # A brief description of the signal catalog.
    member description : ::String, "description"

    # A list of information about nodes, which are a general abstraction of
    # signals. For more information, see the API data type.
    member nodes : ::Array(AWS::IoTFleetWise::Node::Type), "nodes", converter: AWS::IoTFleetWise::Node::JSONArrayConverter

    # Metadata that can be used to manage the signal catalog.
    member tags : ::Array(AWS::IoTFleetWise::Tag), "tags"

    define_shape_methods
  end

  class CreateSignalCatalogResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the created signal catalog.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the created signal catalog.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class CreateStateTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the state template.
    member name : ::String, "name", required: true

    # A brief description of the state template.
    member description : ::String, "description"

    # **Required.**
    # The ARN of the signal catalog associated with the state template.
    member signal_catalog_arn : ::String, "signalCatalogArn", required: true

    # **Required.**
    # A list of signals from which data is collected. The state template
    # properties contain the fully qualified names of the signals.
    member state_template_properties : ::Array(::String), "stateTemplateProperties", required: true

    # A list of vehicle attributes to associate with the payload published
    # on the state template's MQTT topic. (See [Processing last known state
    # vehicle data using MQTT
    # messaging](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/process-visualize-data.html#process-last-known-state-vehicle-data)).
    # For example, if you add `Vehicle.Attributes.Make` and
    # `Vehicle.Attributes.Model` attributes, Amazon Web Services IoT
    # FleetWise will enrich the protobuf encoded payload with those
    # attributes in the `extraDimensions` field.
    member data_extra_dimensions : ::Array(::String), "dataExtraDimensions"

    # A list of vehicle attributes to associate with user properties of the
    # messages published on the state template's MQTT topic. (See
    # [Processing last known state vehicle data using MQTT
    # messaging](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/process-visualize-data.html#process-last-known-state-vehicle-data)).
    # For example, if you add `Vehicle.Attributes.Make` and
    # `Vehicle.Attributes.Model` attributes, Amazon Web Services IoT
    # FleetWise will include these attributes as User Properties with the
    # MQTT message.
    #
    # Default: An empty array
    member metadata_extra_dimensions : ::Array(::String), "metadataExtraDimensions"

    # Metadata that can be used to manage the state template.
    member tags : ::Array(AWS::IoTFleetWise::Tag), "tags"

    define_shape_methods
  end

  class CreateStateTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the state template.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the state template.
    member arn : ::String, "arn"

    # The unique ID of the state template.
    member id : ::String, "id"

    define_shape_methods
  end

  # An HTTP error resulting from creating a vehicle.
  class CreateVehicleError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the vehicle with the error.
    member vehicle_name : ::String, "vehicleName"

    # An HTTP error code.
    member code : ::String, "code"

    # A description of the HTTP error.
    member message : ::String, "message"

    define_shape_methods
  end

  class CreateVehicleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the vehicle to create.
    member vehicle_name : ::String, "vehicleName", required: true

    # **Required.**
    # The Amazon Resource Name ARN of a vehicle model.
    member model_manifest_arn : ::String, "modelManifestArn", required: true

    # **Required.**
    # The ARN of a decoder manifest.
    member decoder_manifest_arn : ::String, "decoderManifestArn", required: true

    # Static information about a vehicle in a key-value pair. For example:
    # `"engineType"` : `"1.3 L R2"`
    #
    # To use attributes with Campaigns or State Templates, you must include
    # them using the request parameters `dataExtraDimensions` and/or
    # `metadataExtraDimensions` (for state templates only) when creating
    # your campaign/state template.
    member attributes : ::Hash(::String, ::String), "attributes"

    # An option to create a new Amazon Web Services IoT thing when creating
    # a vehicle, or to validate an existing Amazon Web Services IoT thing as
    # a vehicle.
    #
    # Default:
    member association_behavior : (AWS::IoTFleetWise::VehicleAssociationBehavior | ::String), "associationBehavior", converter: AWS::IoTFleetWise::Converters::VehicleAssociationBehavior

    # Metadata that can be used to manage the vehicle.
    member tags : ::Array(AWS::IoTFleetWise::Tag), "tags"

    # Associate state templates with the vehicle. You can monitor the last
    # known state of the vehicle in near real time.
    member state_templates : ::Array(AWS::IoTFleetWise::StateTemplateAssociation), "stateTemplates"

    define_shape_methods
  end

  # Information about the vehicle to create.
  class CreateVehicleRequestItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the vehicle to create.
    member vehicle_name : ::String, "vehicleName", required: true

    # **Required.**
    # The ARN of the vehicle model (model manifest) to create the vehicle
    # from.
    member model_manifest_arn : ::String, "modelManifestArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of a decoder manifest associated with
    # the vehicle to create.
    member decoder_manifest_arn : ::String, "decoderManifestArn", required: true

    # Static information about a vehicle in a key-value pair. For example:
    # `"engine Type"` : `"v6"`
    member attributes : ::Hash(::String, ::String), "attributes"

    # An option to create a new Amazon Web Services IoT thing when creating
    # a vehicle, or to validate an existing thing as a vehicle.
    member association_behavior : (AWS::IoTFleetWise::VehicleAssociationBehavior | ::String), "associationBehavior", converter: AWS::IoTFleetWise::Converters::VehicleAssociationBehavior

    # Metadata which can be used to manage the vehicle.
    member tags : ::Array(AWS::IoTFleetWise::Tag), "tags"

    # Associate state templates to track the state of the vehicle. State
    # templates determine which signal updates the vehicle sends to the
    # cloud.
    member state_templates : ::Array(AWS::IoTFleetWise::StateTemplateAssociation), "stateTemplates"

    define_shape_methods
  end

  class CreateVehicleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the created vehicle.
    member vehicle_name : ::String, "vehicleName"

    # The ARN of the created vehicle.
    member arn : ::String, "arn"

    # The ARN of a created or validated Amazon Web Services IoT thing.
    member thing_arn : ::String, "thingArn"

    define_shape_methods
  end

  # Information about a created vehicle.
  class CreateVehicleResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the vehicle to create.
    member vehicle_name : ::String, "vehicleName"

    # The ARN of the created vehicle.
    member arn : ::String, "arn"

    # The ARN of a created or validated Amazon Web Services IoT thing.
    member thing_arn : ::String, "thingArn"

    define_shape_methods
  end

  # Represents a custom network interface as defined by the customer.
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is
  # currently gated. For more information, see [Amazon Web Services Region
  # and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  class CustomDecodingInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the interface.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Information about signals using a custom decoding protocol as defined by
  # the customer.
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is
  # currently gated. For more information, see [Amazon Web Services Region
  # and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  class CustomDecodingSignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the signal.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # Represents a member of the complex data structure. The data type of the
  # property can be either primitive or another `struct`.
  class CustomProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified name of the custom property. For example, the
    # fully qualified name of a custom property might be
    # `ComplexDataTypes.VehicleDataTypes.SVMCamera.FPS`.
    member fully_qualified_name : ::String, "fullyQualifiedName", required: true

    # **Required.**
    # The data type for the custom property.
    member data_type : (AWS::IoTFleetWise::NodeDataType | ::String), "dataType", converter: AWS::IoTFleetWise::Converters::NodeDataType, required: true

    # Indicates whether the property is binary data.
    member data_encoding : (AWS::IoTFleetWise::NodeDataEncoding | ::String), "dataEncoding", converter: AWS::IoTFleetWise::Converters::NodeDataEncoding

    # A brief description of the custom property.
    member description : ::String, "description"

    # The deprecation message for the node or the branch that was moved or
    # deleted.
    member deprecation_message : ::String, "deprecationMessage"

    # A comment in addition to the description.
    member comment : ::String, "comment"

    # The fully qualified name of the struct node for the custom property if
    # the data type of the custom property is `Struct` or `StructArray`.
    member struct_fully_qualified_name : ::String, "structFullyQualifiedName"

    define_shape_methods
  end

  # The custom structure represents a complex or higher-order data
  # structure.
  class CustomStruct
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified name of the custom structure. For example, the
    # fully qualified name of a custom structure might be
    # `ComplexDataTypes.VehicleDataTypes.SVMCamera`.
    member fully_qualified_name : ::String, "fullyQualifiedName", required: true

    # A brief description of the custom structure.
    member description : ::String, "description"

    # The deprecation message for the node or the branch that was moved or
    # deleted.
    member deprecation_message : ::String, "deprecationMessage"

    # A comment in addition to the description.
    member comment : ::String, "comment"

    define_shape_methods
  end

  # The destination where the campaign sends data. You can send data to an
  # MQTT topic, or store it in Amazon S3 or Amazon Timestream.
  module DataDestinationConfig
    module Readers
      define_variant_readers(
        {as_s3_config, Variants::S3Config, AWS::IoTFleetWise::S3Config},
        {as_timestream_config, Variants::TimestreamConfig, AWS::IoTFleetWise::TimestreamConfig},
        {as_mqtt_topic_config, Variants::MqttTopicConfig, AWS::IoTFleetWise::MqttTopicConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon S3 bucket where the Amazon Web Services IoT FleetWise
      # campaign sends data.
      class S3Config
        getter value : AWS::IoTFleetWise::S3Config

        def initialize(@value : AWS::IoTFleetWise::S3Config)
        end

        include Readers
        override_variant_reader(as_s3_config, AWS::IoTFleetWise::S3Config)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::S3Config.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon Timestream table where the campaign sends data.
      class TimestreamConfig
        getter value : AWS::IoTFleetWise::TimestreamConfig

        def initialize(@value : AWS::IoTFleetWise::TimestreamConfig)
        end

        include Readers
        override_variant_reader(as_timestream_config, AWS::IoTFleetWise::TimestreamConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::TimestreamConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The MQTT topic to which the Amazon Web Services IoT FleetWise campaign
      # routes data.
      #
      # **Important:**
      #
      # Access to certain Amazon Web Services IoT FleetWise features is
      # currently gated. For more information, see [Amazon Web Services Region
      # and feature
      # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
      # in the *Amazon Web Services IoT FleetWise Developer Guide*.
      class MqttTopicConfig
        getter value : AWS::IoTFleetWise::MqttTopicConfig

        def initialize(@value : AWS::IoTFleetWise::MqttTopicConfig)
        end

        include Readers
        override_variant_reader(as_mqtt_topic_config, AWS::IoTFleetWise::MqttTopicConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::MqttTopicConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Config | Variants::TimestreamConfig | Variants::MqttTopicConfig | Unknown

    define_variant_factories(
      {s3_config, S3Config, AWS::IoTFleetWise::S3Config},
      {timestream_config, TimestreamConfig, AWS::IoTFleetWise::TimestreamConfig},
      {mqtt_topic_config, MqttTopicConfig, AWS::IoTFleetWise::MqttTopicConfig},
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
                 when "s3Config"         then Variants::S3Config.new(pull)
                 when "timestreamConfig" then Variants::TimestreamConfig.new(pull)
                 when "mqttTopicConfig"  then Variants::MqttTopicConfig.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DataDestinationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DataDestinationConfig",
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
              in Variants::S3Config         then "s3Config"
              in Variants::TimestreamConfig then "timestreamConfig"
              in Variants::MqttTopicConfig  then "mqttTopicConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTFleetWise::DataDestinationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTFleetWise::DataDestinationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTFleetWise::DataDestinationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTFleetWise::DataDestinationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTFleetWise::DataDestinationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::DataFormat, DataFormat,
    {Json, "JSON", ""},
    {Parquet, "PARQUET", ""},
  )

  # The configuration for signal data storage and upload options. You can
  # only specify these options when the campaign's spooling mode is
  # `TO_DISK`.
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is
  # currently gated. For more information, see [Amazon Web Services Region
  # and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  class DataPartition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the data partition. The data partition ID must be unique
    # within a campaign. You can establish a data partition as the default
    # partition for a campaign by using `default` as the ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The storage options for a data partition.
    member storage_options : AWS::IoTFleetWise::DataPartitionStorageOptions, "storageOptions", required: true

    # The upload options for the data partition.
    member upload_options : AWS::IoTFleetWise::DataPartitionUploadOptions, "uploadOptions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", storage_options="
      io << "[REDACTED]"
      io << ", upload_options="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Size, time, and location options for the data partition.
  class DataPartitionStorageOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum storage size of the data stored in the data partition.
    #
    # **Note:**
    #
    # Newer data overwrites older data when the partition reaches the
    # maximum size.
    member maximum_size : AWS::IoTFleetWise::StorageMaximumSize, "maximumSize", required: true

    # **Required.**
    # The folder name for the data partition under the campaign storage
    # folder.
    member storage_location : ::String, "storageLocation", required: true

    # **Required.**
    # The amount of time that data in this partition will be kept on disk.
    #
    # - After the designated amount of time passes, the data can be removed,
    #   but it's not guaranteed to be removed.
    # - Before the time expires, data in this partition can still be deleted
    #   if the partition reaches its configured maximum size.
    # - Newer data will overwrite older data when the partition reaches the
    #   maximum size.
    member minimum_time_to_live : AWS::IoTFleetWise::StorageMinimumTimeToLive, "minimumTimeToLive", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " maximum_size="
      @maximum_size.inspect(io)
      io << ", storage_location="
      io << "[REDACTED]"
      io << ", minimum_time_to_live="
      @minimum_time_to_live.inspect(io)
      io << ">"
    end
  end

  # The upload options for the data partition. If upload options are
  # specified, you must also specify storage options. See
  # [DataPartitionStorageOptions](https://docs.aws.amazon.com/iot-fleetwise/latest/APIReference/API_DataPartitionStorageOptions.html).
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is
  # currently gated. For more information, see [Amazon Web Services Region
  # and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  class DataPartitionUploadOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The logical expression used to recognize what data to collect. For
    # example, `$variable.`Vehicle.OutsideAirTemperature` >= 105.0`.
    member expression : ::String, "expression", required: true

    # The version of the condition language. Defaults to the most recent
    # condition language version.
    member condition_language_version : ::Int32, "conditionLanguageVersion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " expression="
      io << "[REDACTED]"
      io << ", condition_language_version="
      @condition_language_version.inspect(io)
      io << ">"
    end
  end

  # Information about a created decoder manifest. You can use the API
  # operation to return this information about multiple decoder manifests.
  class DecoderManifestSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time the decoder manifest was created in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the decoder manifest was last updated in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the decoder manifest.
    member name : ::String, "name"

    # The ARN of a vehicle model (model manifest) associated with the
    # decoder manifest.
    member arn : ::String, "arn"

    # The ARN of a vehicle model (model manifest) associated with the
    # decoder manifest.
    member model_manifest_arn : ::String, "modelManifestArn"

    # A brief description of the decoder manifest.
    member description : ::String, "description"

    # The state of the decoder manifest. If the status is `ACTIVE`, the
    # decoder manifest can't be edited. If the status is marked `DRAFT`, you
    # can edit the decoder manifest.
    member status : (AWS::IoTFleetWise::ManifestStatus | ::String), "status", converter: AWS::IoTFleetWise::Converters::ManifestStatus

    # The detailed message for the decoder manifest. When a decoder manifest
    # is in an `INVALID` status, the message contains detailed reason and
    # help information.
    member message : ::String, "message"

    define_shape_methods
  end

  struct DecoderManifestValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request couldn't be completed because of invalid signals in the
    # request.
    member invalid_signals : ::Array(AWS::IoTFleetWise::InvalidSignalDecoder), "invalidSignals"

    # The request couldn't be completed because of invalid network
    # interfaces in the request.
    member invalid_network_interfaces : ::Array(AWS::IoTFleetWise::InvalidNetworkInterface), "invalidNetworkInterfaces"

    member message : ::String, "message"

    define_shape_methods
  end

  # The request couldn't be completed because it contains signal decoders
  # with one or more validation errors.
  class DecoderManifestValidationException < ServiceError
    json_error DecoderManifestValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::DefaultForUnmappedSignalsType, DefaultForUnmappedSignalsType,
    {CustomDecoding, "CUSTOM_DECODING", ""},
  )

  class DeleteCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the campaign to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the deleted campaign.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the deleted campaign.
    #
    # **Note:**
    #
    # The ARN isn’t returned if a campaign doesn’t exist.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class DeleteDecoderManifestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the decoder manifest to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteDecoderManifestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the deleted decoder manifest.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted decoder manifest.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the fleet to delete.
    member fleet_id : ::String, "fleetId", required: true

    define_shape_methods
  end

  class DeleteFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the deleted fleet.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the deleted fleet.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class DeleteModelManifestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the model manifest to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteModelManifestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the deleted model manifest.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted model manifest.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteSignalCatalogRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the signal catalog to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteSignalCatalogResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the deleted signal catalog.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted signal catalog.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteStateTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the state template.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class DeleteStateTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the state template.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the state template.
    member arn : ::String, "arn"

    # The unique ID of the state template.
    member id : ::String, "id"

    define_shape_methods
  end

  class DeleteVehicleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the vehicle to delete.
    member vehicle_name : ::String, "vehicleName", required: true

    define_shape_methods
  end

  class DeleteVehicleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deleted vehicle.
    member vehicle_name : ::String, "vehicleName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted vehicle.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::DiagnosticsMode, DiagnosticsMode,
    {Off, "OFF", ""},
    {SendActiveDtcs, "SEND_ACTIVE_DTCS", ""},
  )

  class DisassociateVehicleFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the vehicle to disassociate from the fleet.
    member vehicle_name : ::String, "vehicleName", required: true

    # **Required.**
    # The unique ID of a fleet.
    member fleet_id : ::String, "fleetId", required: true

    define_shape_methods
  end

  class DisassociateVehicleFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::EncryptionStatus, EncryptionStatus,
    {Pending, "PENDING", ""},
    {Success, "SUCCESS", ""},
    {Failure, "FAILURE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::EncryptionType, EncryptionType,
    {KmsBasedEncryption, "KMS_BASED_ENCRYPTION", ""},
    {FleetwiseDefaultEncryption, "FLEETWISE_DEFAULT_ENCRYPTION", ""},
  )

  # Information about a fleet.
  #
  # You can use the API operation to return this information about multiple
  # fleets.
  class FleetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the fleet.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the fleet.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ARN of the signal catalog associated with the fleet.
    member signal_catalog_arn : ::String, "signalCatalogArn", required: true

    # **Required.**
    # The time the fleet was created, in seconds since epoch (January 1,
    # 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A brief description of the fleet.
    member description : ::String, "description"

    # The time the fleet was last updated in seconds since epoch (January 1,
    # 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # [Vehicle Signal Specification
  # (VSS)](https://www.w3.org/auto/wg/wiki/Vehicle_Signal_Specification_(VSS)/Vehicle_Data_Spec)
  # is a precise language used to describe and model signals in vehicle
  # networks. The JSON file collects signal specificiations in a VSS format.
  module FormattedVss
    module Readers
      define_variant_readers(
        {as_vss_json, Variants::VssJson, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Provides the VSS in JSON format.
      class VssJson
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_vss_json, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::VssJson | Unknown

    define_variant_factories(
      {vss_json, VssJson, ::String},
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
                 when "vssJson" then Variants::VssJson.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FormattedVss",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FormattedVss",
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
              in Variants::VssJson then "vssJson"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTFleetWise::FormattedVss::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTFleetWise::FormattedVss.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTFleetWise::FormattedVss.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTFleetWise::FormattedVss.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTFleetWise::FormattedVss.to_json(__v, json) } }
        end
      end
    end
  end

  class GetCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the campaign to retrieve information about.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the campaign.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the campaign.
    member arn : ::String, "arn"

    # The description of the campaign.
    member description : ::String, "description"

    # The ARN of a signal catalog.
    member signal_catalog_arn : ::String, "signalCatalogArn"

    # The ARN of the vehicle or the fleet targeted by the campaign.
    member target_arn : ::String, "targetArn"

    # The state of the campaign. The status can be one of: `CREATING`,
    # `WAITING_FOR_APPROVAL`, `RUNNING`, and `SUSPENDED`.
    member status : (AWS::IoTFleetWise::CampaignStatus | ::String), "status", converter: AWS::IoTFleetWise::Converters::CampaignStatus

    # The time, in milliseconds, to deliver a campaign after it was
    # approved.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the campaign expires, in seconds since epoch (January 1, 1970
    # at midnight UTC time). Vehicle data won't be collected after the
    # campaign expires.
    member expiry_time : ::Time, "expiryTime", converter: AWS::JSON::EpochSecondsConverter

    # How long (in seconds) to collect raw data after a triggering event
    # initiates the collection.
    member post_trigger_collection_duration : ::Int64, "postTriggerCollectionDuration"

    # Option for a vehicle to send diagnostic trouble codes to Amazon Web
    # Services IoT FleetWise.
    member diagnostics_mode : (AWS::IoTFleetWise::DiagnosticsMode | ::String), "diagnosticsMode", converter: AWS::IoTFleetWise::Converters::DiagnosticsMode

    # Whether to store collected data after a vehicle lost a connection with
    # the cloud. After a connection is re-established, the data is
    # automatically forwarded to Amazon Web Services IoT FleetWise.
    member spooling_mode : (AWS::IoTFleetWise::SpoolingMode | ::String), "spoolingMode", converter: AWS::IoTFleetWise::Converters::SpoolingMode

    # Whether to compress signals before transmitting data to Amazon Web
    # Services IoT FleetWise. If `OFF` is specified, the signals aren't
    # compressed. If it's not specified, `SNAPPY` is used.
    member compression : (AWS::IoTFleetWise::Compression | ::String), "compression", converter: AWS::IoTFleetWise::Converters::Compression

    # A number indicating the priority of one campaign over another campaign
    # for a certain vehicle or fleet. A campaign with the lowest value is
    # deployed to vehicles before any other campaigns.
    member priority : ::Int32, "priority"

    # Information about a list of signals to collect data on.
    member signals_to_collect : ::Array(AWS::IoTFleetWise::SignalInformation), "signalsToCollect"

    # Information about the data collection scheme associated with the
    # campaign.
    member collection_scheme : AWS::IoTFleetWise::CollectionScheme::Type, "collectionScheme", converter: AWS::IoTFleetWise::CollectionScheme

    # A list of vehicle attributes associated with the campaign.
    member data_extra_dimensions : ::Array(::String), "dataExtraDimensions"

    # The time the campaign was created in seconds since epoch (January 1,
    # 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the campaign was modified.
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The destination where the campaign sends data. You can send data to an
    # MQTT topic, or store it in Amazon S3 or Amazon Timestream.
    #
    # MQTT is the publish/subscribe messaging protocol used by Amazon Web
    # Services IoT to communicate with your devices.
    #
    # Amazon S3 optimizes the cost of data storage and provides additional
    # mechanisms to use vehicle data, such as data lakes, centralized data
    # storage, data processing pipelines, and analytics.
    #
    # You can use Amazon Timestream to access and analyze time series data,
    # and Timestream to query vehicle data so that you can identify trends
    # and patterns.
    member data_destination_configs : ::Array(AWS::IoTFleetWise::DataDestinationConfig::Type), "dataDestinationConfigs", converter: AWS::IoTFleetWise::DataDestinationConfig::JSONArrayConverter

    # The data partitions associated with the signals collected from the
    # vehicle.
    member data_partitions : ::Array(AWS::IoTFleetWise::DataPartition), "dataPartitions"

    # Information about a list of signals to fetch data from.
    member signals_to_fetch : ::Array(AWS::IoTFleetWise::SignalFetchInformation), "signalsToFetch"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", signal_catalog_arn="
      @signal_catalog_arn.inspect(io)
      io << ", target_arn="
      @target_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", expiry_time="
      @expiry_time.inspect(io)
      io << ", post_trigger_collection_duration="
      @post_trigger_collection_duration.inspect(io)
      io << ", diagnostics_mode="
      @diagnostics_mode.inspect(io)
      io << ", spooling_mode="
      @spooling_mode.inspect(io)
      io << ", compression="
      @compression.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", signals_to_collect="
      io << "[REDACTED]"
      io << ", collection_scheme="
      io << "[REDACTED]"
      io << ", data_extra_dimensions="
      io << "[REDACTED]"
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modification_time="
      @last_modification_time.inspect(io)
      io << ", data_destination_configs="
      @data_destination_configs.inspect(io)
      io << ", data_partitions="
      io << "[REDACTED]"
      io << ", signals_to_fetch="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDecoderManifestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the decoder manifest to retrieve information about.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetDecoderManifestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the decoder manifest.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the decoder manifest.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time the decoder manifest was created in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the decoder manifest was last updated in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A brief description of the decoder manifest.
    member description : ::String, "description"

    # The ARN of a vehicle model (model manifest) associated with the
    # decoder manifest.
    member model_manifest_arn : ::String, "modelManifestArn"

    # The state of the decoder manifest. If the status is `ACTIVE`, the
    # decoder manifest can't be edited. If the status is marked `DRAFT`, you
    # can edit the decoder manifest.
    member status : (AWS::IoTFleetWise::ManifestStatus | ::String), "status", converter: AWS::IoTFleetWise::Converters::ManifestStatus

    # The detailed message for the decoder manifest. When a decoder manifest
    # is in an `INVALID` status, the message contains detailed reason and
    # help information.
    member message : ::String, "message"

    define_shape_methods
  end

  class GetEncryptionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetEncryptionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The encryption status.
    member encryption_status : (AWS::IoTFleetWise::EncryptionStatus | ::String), "encryptionStatus", converter: AWS::IoTFleetWise::Converters::EncryptionStatus, required: true

    # **Required.**
    # The type of encryption. Set to `KMS_BASED_ENCRYPTION` to use a KMS key
    # that you own and manage. Set to `FLEETWISE_DEFAULT_ENCRYPTION` to use
    # an Amazon Web Services managed key that is owned by the Amazon Web
    # Services IoT FleetWise service account.
    member encryption_type : (AWS::IoTFleetWise::EncryptionType | ::String), "encryptionType", converter: AWS::IoTFleetWise::Converters::EncryptionType, required: true

    # The ID of the KMS key that is used for encryption.
    member kms_key_id : ::String, "kmsKeyId"

    # The error message that describes why encryption settings couldn't be
    # configured, if applicable.
    member error_message : ::String, "errorMessage"

    # The time when encryption was configured in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when encryption was last updated in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the fleet to retrieve information about.
    member fleet_id : ::String, "fleetId", required: true

    define_shape_methods
  end

  class GetFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the fleet.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the fleet.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ARN of a signal catalog associated with the fleet.
    member signal_catalog_arn : ::String, "signalCatalogArn", required: true

    # **Required.**
    # The time the fleet was created in seconds since epoch (January 1, 1970
    # at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the fleet was last updated, in seconds since epoch (January
    # 1, 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A brief description of the fleet.
    member description : ::String, "description"

    define_shape_methods
  end

  class GetLoggingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetLoggingOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns information about log delivery to Amazon CloudWatch Logs.
    member cloud_watch_log_delivery : AWS::IoTFleetWise::CloudWatchLogDeliveryOptions, "cloudWatchLogDelivery", required: true

    define_shape_methods
  end

  class GetModelManifestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vehicle model to retrieve information about.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetModelManifestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vehicle model.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the vehicle model.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time the vehicle model was created, in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The last time the vehicle model was modified.
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A brief description of the vehicle model.
    member description : ::String, "description"

    # The ARN of the signal catalog associated with the vehicle model.
    member signal_catalog_arn : ::String, "signalCatalogArn"

    # The state of the vehicle model. If the status is `ACTIVE`, the vehicle
    # model can't be edited. You can edit the vehicle model if the status is
    # marked `DRAFT`.
    member status : (AWS::IoTFleetWise::ManifestStatus | ::String), "status", converter: AWS::IoTFleetWise::Converters::ManifestStatus

    define_shape_methods
  end

  class GetRegisterAccountStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetRegisterAccountStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the Amazon Web Services account, provided at account
    # creation.
    member customer_account_id : ::String, "customerAccountId", required: true

    # **Required.**
    # The status of registering your account and resources. The status can
    # be one of:
    #
    # - `REGISTRATION_SUCCESS` - The Amazon Web Services resource is
    #   successfully registered.
    # - `REGISTRATION_PENDING` - Amazon Web Services IoT FleetWise is
    #   processing the registration request. This process takes
    #   approximately five minutes to complete.
    # - `REGISTRATION_FAILURE` - Amazon Web Services IoT FleetWise can't
    #   register the AWS resource. Try again later.
    member account_status : (AWS::IoTFleetWise::RegistrationStatus | ::String), "accountStatus", converter: AWS::IoTFleetWise::Converters::RegistrationStatus, required: true

    # **Required.**
    # Information about the registered IAM resources or errors, if any.
    member iam_registration_response : AWS::IoTFleetWise::IamRegistrationResponse, "iamRegistrationResponse", required: true

    # **Required.**
    # The time the account was registered, in seconds since epoch (January
    # 1, 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time this registration was last updated, in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Information about the registered Amazon Timestream resources or
    # errors, if any.
    member timestream_registration_response : AWS::IoTFleetWise::TimestreamRegistrationResponse, "timestreamRegistrationResponse"

    define_shape_methods
  end

  class GetSignalCatalogRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the signal catalog to retrieve information about.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetSignalCatalogResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the signal catalog.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the signal catalog.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time the signal catalog was created in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The last time the signal catalog was modified.
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A brief description of the signal catalog.
    member description : ::String, "description"

    # The total number of network nodes specified in a signal catalog.
    member node_counts : AWS::IoTFleetWise::NodeCounts, "nodeCounts"

    define_shape_methods
  end

  class GetStateTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the state template.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetStateTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the state template.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the state template.
    member arn : ::String, "arn"

    # A brief description of the state template.
    member description : ::String, "description"

    # The ARN of the signal catalog associated with the state template.
    member signal_catalog_arn : ::String, "signalCatalogArn"

    # A list of signals from which data is collected. The state template
    # properties contain the fully qualified names of the signals.
    member state_template_properties : ::Array(::String), "stateTemplateProperties"

    # A list of vehicle attributes associated with the payload published on
    # the state template's MQTT topic.
    #
    # Default: An empty array
    member data_extra_dimensions : ::Array(::String), "dataExtraDimensions"

    # A list of vehicle attributes to associate with user properties of the
    # messages published on the state template's MQTT topic.
    #
    # Default: An empty array
    member metadata_extra_dimensions : ::Array(::String), "metadataExtraDimensions"

    # The time the state template was created in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the state template was last updated in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The unique ID of the state template.
    member id : ::String, "id"

    define_shape_methods
  end

  class GetVehicleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the vehicle to retrieve information about.
    member vehicle_name : ::String, "vehicleName", required: true

    define_shape_methods
  end

  class GetVehicleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the vehicle.
    member vehicle_name : ::String, "vehicleName"

    # The Amazon Resource Name (ARN) of the vehicle to retrieve information
    # about.
    member arn : ::String, "arn"

    # The ARN of a vehicle model (model manifest) associated with the
    # vehicle.
    member model_manifest_arn : ::String, "modelManifestArn"

    # The ARN of a decoder manifest associated with the vehicle.
    member decoder_manifest_arn : ::String, "decoderManifestArn"

    # Static information about a vehicle in a key-value pair. For example:
    #
    # `"engineType"` : `"1.3 L R2"`
    member attributes : ::Hash(::String, ::String), "attributes"

    # State templates associated with the vehicle.
    member state_templates : ::Array(AWS::IoTFleetWise::StateTemplateAssociation), "stateTemplates"

    # The time the vehicle was created in seconds since epoch (January 1,
    # 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the vehicle was last updated in seconds since epoch (January
    # 1, 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetVehicleStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the vehicle to retrieve information about.
    member vehicle_name : ::String, "vehicleName", required: true

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value. This
    # parameter is only supported for resources of type `CAMPAIGN`.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    # This parameter is only supported for resources of type `CAMPAIGN`.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetVehicleStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists information about the state of the vehicle with deployed
    # campaigns.
    member campaigns : ::Array(AWS::IoTFleetWise::VehicleStatus), "campaigns"

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Information about registering an Identity and Access Management (IAM)
  # resource so Amazon Web Services IoT FleetWise edge agent software can
  # transfer your vehicle data to Amazon Timestream.
  class IamRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to register.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The status of registering your IAM resource. The status can be one of
    # `REGISTRATION_SUCCESS`, `REGISTRATION_PENDING`,
    # `REGISTRATION_FAILURE`.
    member registration_status : (AWS::IoTFleetWise::RegistrationStatus | ::String), "registrationStatus", converter: AWS::IoTFleetWise::Converters::RegistrationStatus, required: true

    # A message associated with a registration error.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # The IAM resource that enables Amazon Web Services IoT FleetWise edge
  # agent software to send data to Amazon Timestream.
  #
  # For more information, see [IAM
  # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html)
  # in the *Identity and Access Management User Guide*.
  class IamResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM resource that allows Amazon
    # Web Services IoT FleetWise to send data to Amazon Timestream. For
    # example, `arn:aws:iam::123456789012:role/SERVICE-ROLE-ARN`.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  class ImportDecoderManifestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the decoder manifest to import.
    member name : ::String, "name", required: true

    # **Required.**
    # The file to load into an Amazon Web Services account.
    member network_file_definitions : ::Array(AWS::IoTFleetWise::NetworkFileDefinition::Type), "networkFileDefinitions", converter: AWS::IoTFleetWise::NetworkFileDefinition::JSONArrayConverter, required: true

    define_shape_methods
  end

  class ImportDecoderManifestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the imported decoder manifest.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the decoder manifest that was
    # imported.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class ImportSignalCatalogRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the signal catalog to import.
    member name : ::String, "name", required: true

    # A brief description of the signal catalog.
    member description : ::String, "description"

    # The contents of the Vehicle Signal Specification (VSS) configuration.
    # VSS is a precise language used to describe and model signals in
    # vehicle networks.
    member vss : AWS::IoTFleetWise::FormattedVss::Type, "vss", converter: AWS::IoTFleetWise::FormattedVss

    # Metadata that can be used to manage the signal catalog.
    member tags : ::Array(AWS::IoTFleetWise::Tag), "tags"

    define_shape_methods
  end

  class ImportSignalCatalogResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the imported signal catalog.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the imported signal catalog.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the command.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request couldn't be completed because the server temporarily failed.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # A reason a vehicle network interface isn't valid.
  class InvalidNetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the interface that isn't valid.
    member interface_id : ::String, "interfaceId"

    # A message about why the interface isn't valid.
    member reason : (AWS::IoTFleetWise::NetworkInterfaceFailureReason | ::String), "reason", converter: AWS::IoTFleetWise::Converters::NetworkInterfaceFailureReason

    define_shape_methods
  end

  struct InvalidNodeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The specified node type isn't valid.
    member invalid_nodes : ::Array(AWS::IoTFleetWise::Node::Type), "invalidNodes", converter: AWS::IoTFleetWise::Node::JSONArrayConverter

    # The reason the node validation failed.
    member reason : ::String, "reason"

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified node type doesn't match the expected node type for a node.
  # You can specify the node type as branch, sensor, actuator, or attribute.
  class InvalidNodeException < ServiceError
    json_error InvalidNodeExceptionPayload, message: message, message_key: "message"
  end

  # A reason that a signal isn't valid.
  class InvalidSignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the signal that isn't valid.
    member name : ::String, "name"

    # A message about why the signal isn't valid.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # A reason that a signal decoder isn't valid.
  class InvalidSignalDecoder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a signal decoder that isn't valid.
    member name : ::String, "name"

    # A message about why the signal decoder isn't valid.
    member reason : (AWS::IoTFleetWise::SignalDecoderFailureReason | ::String), "reason", converter: AWS::IoTFleetWise::Converters::SignalDecoderFailureReason

    # The possible cause for the invalid signal decoder.
    member hint : ::String, "hint"

    define_shape_methods
  end

  struct InvalidSignalsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The signals which caused the exception.
    member invalid_signals : ::Array(AWS::IoTFleetWise::InvalidSignal), "invalidSignals"

    define_shape_methods
  end

  # The request couldn't be completed because it contains signals that
  # aren't valid.
  class InvalidSignalsException < ServiceError
    json_error InvalidSignalsExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that was exceeded.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of resource that was exceeded.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # A service quota was exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListCampaignsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    # An optional parameter to filter the results by the status of each
    # created campaign in your account. The status can be one of:
    # `CREATING`, `WAITING_FOR_APPROVAL`, `RUNNING`, or `SUSPENDED`.
    member status : ::String, "status"

    # When you set the `listResponseScope` parameter to `METADATA_ONLY`, the
    # list response includes: campaign name, Amazon Resource Name (ARN),
    # creation time, and last modification time.
    member list_response_scope : (AWS::IoTFleetWise::ListResponseScope | ::String), "listResponseScope", converter: AWS::IoTFleetWise::Converters::ListResponseScope

    define_shape_methods
  end

  class ListCampaignsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of information about each campaign.
    member campaign_summaries : ::Array(AWS::IoTFleetWise::CampaignSummary), "campaignSummaries"

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDecoderManifestNetworkInterfacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the decoder manifest to list information about.
    member name : ::String, "name", required: true

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDecoderManifestNetworkInterfacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of information about network interfaces.
    member network_interfaces : ::Array(AWS::IoTFleetWise::NetworkInterface), "networkInterfaces"

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDecoderManifestSignalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the decoder manifest to list information about.
    member name : ::String, "name", required: true

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDecoderManifestSignalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a list of signals to decode.
    member signal_decoders : ::Array(AWS::IoTFleetWise::SignalDecoder), "signalDecoders"

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDecoderManifestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a vehicle model (model manifest)
    # associated with the decoder manifest.
    member model_manifest_arn : ::String, "modelManifestArn"

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    # When you set the `listResponseScope` parameter to `METADATA_ONLY`, the
    # list response includes: decoder manifest name, Amazon Resource Name
    # (ARN), creation time, and last modification time.
    member list_response_scope : (AWS::IoTFleetWise::ListResponseScope | ::String), "listResponseScope", converter: AWS::IoTFleetWise::Converters::ListResponseScope

    define_shape_methods
  end

  class ListDecoderManifestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of information about each decoder manifest.
    member summaries : ::Array(AWS::IoTFleetWise::DecoderManifestSummary), "summaries"

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFleetsForVehicleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the vehicle to retrieve information about.
    member vehicle_name : ::String, "vehicleName", required: true

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListFleetsForVehicleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of fleet IDs that the vehicle is associated with.
    member fleets : ::Array(::String), "fleets"

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFleetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    # When you set the `listResponseScope` parameter to `METADATA_ONLY`, the
    # list response includes: fleet ID, Amazon Resource Name (ARN), creation
    # time, and last modification time.
    member list_response_scope : (AWS::IoTFleetWise::ListResponseScope | ::String), "listResponseScope", converter: AWS::IoTFleetWise::Converters::ListResponseScope

    define_shape_methods
  end

  class ListFleetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of information for each fleet.
    member fleet_summaries : ::Array(AWS::IoTFleetWise::FleetSummary), "fleetSummaries"

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListModelManifestNodesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vehicle model to list information about.
    member name : ::String, "name", required: true

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListModelManifestNodesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of information about nodes.
    member nodes : ::Array(AWS::IoTFleetWise::Node::Type), "nodes", converter: AWS::IoTFleetWise::Node::JSONArrayConverter

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListModelManifestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of a signal catalog. If you specify a signal catalog, only the
    # vehicle models associated with it are returned.
    member signal_catalog_arn : ::String, "signalCatalogArn"

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    # When you set the `listResponseScope` parameter to `METADATA_ONLY`, the
    # list response includes: model manifest name, Amazon Resource Name
    # (ARN), creation time, and last modification time.
    member list_response_scope : (AWS::IoTFleetWise::ListResponseScope | ::String), "listResponseScope", converter: AWS::IoTFleetWise::Converters::ListResponseScope

    define_shape_methods
  end

  class ListModelManifestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of information about vehicle models.
    member summaries : ::Array(AWS::IoTFleetWise::ModelManifestSummary), "summaries"

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::ListResponseScope, ListResponseScope,
    {MetadataOnly, "METADATA_ONLY", ""},
  )

  class ListSignalCatalogNodesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the signal catalog to list information about.
    member name : ::String, "name", required: true

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    # The type of node in the signal catalog.
    member signal_node_type : (AWS::IoTFleetWise::SignalNodeType | ::String), "signalNodeType", converter: AWS::IoTFleetWise::Converters::SignalNodeType

    define_shape_methods
  end

  class ListSignalCatalogNodesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of information about nodes.
    member nodes : ::Array(AWS::IoTFleetWise::Node::Type), "nodes", converter: AWS::IoTFleetWise::Node::JSONArrayConverter

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSignalCatalogsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSignalCatalogsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of information about each signal catalog.
    member summaries : ::Array(AWS::IoTFleetWise::SignalCatalogSummary), "summaries"

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStateTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    # When you set the `listResponseScope` parameter to `METADATA_ONLY`, the
    # list response includes: state template ID, Amazon Resource Name (ARN),
    # creation time, and last modification time.
    member list_response_scope : (AWS::IoTFleetWise::ListResponseScope | ::String), "listResponseScope", converter: AWS::IoTFleetWise::Converters::ListResponseScope

    define_shape_methods
  end

  class ListStateTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of information about each state template.
    member summaries : ::Array(AWS::IoTFleetWise::StateTemplateSummary), "summaries"

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags assigned to the resource.
    member tags : ::Array(AWS::IoTFleetWise::Tag), "Tags"

    define_shape_methods
  end

  class ListVehiclesInFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of a fleet.
    member fleet_id : ::String, "fleetId", required: true

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListVehiclesInFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of vehicles associated with the fleet.
    member vehicles : ::Array(::String), "vehicles"

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListVehiclesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a vehicle model (model manifest).
    # You can use this optional parameter to list only the vehicles created
    # from a certain vehicle model.
    member model_manifest_arn : ::String, "modelManifestArn"

    # The fully qualified names of the attributes. You can use this optional
    # parameter to list the vehicles containing all the attributes in the
    # request. For example, `attributeNames` could be
    # "`Vehicle.Body.Engine.Type, Vehicle.Color`" and the corresponding
    # `attributeValues` could be "`1.3 L R2, Blue`" . In this case, the API
    # will filter vehicles with an attribute name `Vehicle.Body.Engine.Type`
    # that contains a value of `1.3 L R2` AND an attribute name
    # `Vehicle.Color` that contains a value of "`Blue`". A request must
    # contain unique values for the `attributeNames` filter and the matching
    # number of `attributeValues` filters to return the subset of vehicles
    # that match the attributes filter condition.
    member attribute_names : ::Array(::String), "attributeNames"

    # Static information about a vehicle attribute value in string format.
    # You can use this optional parameter in conjunction with
    # `attributeNames` to list the vehicles containing all the
    # `attributeValues` corresponding to the `attributeNames` filter. For
    # example, `attributeValues` could be "`1.3 L R2, Blue`" and the
    # corresponding `attributeNames` filter could be
    # "`Vehicle.Body.Engine.Type, Vehicle.Color`". In this case, the API
    # will filter vehicles with attribute name `Vehicle.Body.Engine.Type`
    # that contains a value of `1.3 L R2` AND an attribute name
    # `Vehicle.Color` that contains a value of "`Blue`". A request must
    # contain unique values for the `attributeNames` filter and the matching
    # number of `attributeValues` filter to return the subset of vehicles
    # that match the attributes filter condition.
    member attribute_values : ::Array(::String), "attributeValues"

    # A pagination token for the next set of results.
    #
    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next set of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return, between 1 and 100, inclusive.
    member max_results : ::Int32, "maxResults"

    # When you set the `listResponseScope` parameter to `METADATA_ONLY`, the
    # list response includes: vehicle name, Amazon Resource Name (ARN),
    # creation time, and last modification time.
    member list_response_scope : (AWS::IoTFleetWise::ListResponseScope | ::String), "listResponseScope", converter: AWS::IoTFleetWise::Converters::ListResponseScope

    define_shape_methods
  end

  class ListVehiclesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of vehicles and information about them.
    member vehicle_summaries : ::Array(AWS::IoTFleetWise::VehicleSummary), "vehicleSummaries"

    # The token to retrieve the next set of results, or `null` if there are
    # no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::LogType, LogType,
    {Off, "OFF", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::ManifestStatus, ManifestStatus,
    {Active, "ACTIVE", ""},
    {Draft, "DRAFT", ""},
    {Invalid, "INVALID", ""},
    {Validating, "VALIDATING", ""},
  )

  # The decoding information for a specific message which support higher
  # order data types.
  class MessageSignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The topic name for the message signal. It corresponds to topics in ROS
    # 2.
    member topic_name : ::String, "topicName", required: true

    # **Required.**
    # The structured message for the message signal. It can be defined with
    # either a `primitiveMessageDefinition`,
    # `structuredMessageListDefinition`, or `structuredMessageDefinition`
    # recursively.
    member structured_message : AWS::IoTFleetWise::StructuredMessage::Type, "structuredMessage", converter: AWS::IoTFleetWise::StructuredMessage, required: true

    define_shape_methods
  end

  # Information about a vehicle model (model manifest). You can use the API
  # operation to return this information about multiple vehicle models.
  class ModelManifestSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time the vehicle model was created, in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the vehicle model was last updated, in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the vehicle model.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the vehicle model.
    member arn : ::String, "arn"

    # The ARN of the signal catalog associated with the vehicle model.
    member signal_catalog_arn : ::String, "signalCatalogArn"

    # A brief description of the vehicle model.
    member description : ::String, "description"

    # The state of the vehicle model. If the status is `ACTIVE`, the vehicle
    # model can't be edited. If the status is `DRAFT`, you can edit the
    # vehicle model.
    member status : (AWS::IoTFleetWise::ManifestStatus | ::String), "status", converter: AWS::IoTFleetWise::Converters::ManifestStatus

    define_shape_methods
  end

  # The MQTT topic to which the Amazon Web Services IoT FleetWise campaign
  # routes data. For more information, see [Device communication
  # protocols](https://docs.aws.amazon.com/iot/latest/developerguide/protocols.html)
  # in the *Amazon Web Services IoT Core Developer Guide*.
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is
  # currently gated. For more information, see [Amazon Web Services Region
  # and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  class MqttTopicConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the MQTT topic.
    member mqtt_topic_arn : ::String, "mqttTopicArn", required: true

    # **Required.**
    # The ARN of the role that grants Amazon Web Services IoT FleetWise
    # permission to access and act on messages sent to the MQTT topic.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    define_shape_methods
  end

  # Specifications for defining a vehicle network.
  module NetworkFileDefinition
    module Readers
      define_variant_readers(
        {as_can_dbc, Variants::CanDbc, AWS::IoTFleetWise::CanDbcDefinition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information, including CAN DBC files, about the configurations used to
      # create a decoder manifest.
      class CanDbc
        getter value : AWS::IoTFleetWise::CanDbcDefinition

        def initialize(@value : AWS::IoTFleetWise::CanDbcDefinition)
        end

        include Readers
        override_variant_reader(as_can_dbc, AWS::IoTFleetWise::CanDbcDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::CanDbcDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CanDbc | Unknown

    define_variant_factories(
      {can_dbc, CanDbc, AWS::IoTFleetWise::CanDbcDefinition},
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
                 when "canDbc" then Variants::CanDbc.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NetworkFileDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NetworkFileDefinition",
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
              in Variants::CanDbc then "canDbc"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTFleetWise::NetworkFileDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTFleetWise::NetworkFileDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTFleetWise::NetworkFileDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTFleetWise::NetworkFileDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTFleetWise::NetworkFileDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a node and its specifications in an in-vehicle communication
  # network. All signal decoders must be associated with a network node.
  #
  # To return this information about all the network interfaces specified in
  # a decoder manifest, use the API operation.
  class NetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the network interface.
    member interface_id : ::String, "interfaceId", required: true

    # **Required.**
    # The network protocol for the vehicle. For example, `CAN_SIGNAL`
    # specifies a protocol that defines how data is communicated between
    # electronic control units (ECUs). `OBD_SIGNAL` specifies a protocol
    # that defines how self-diagnostic data is communicated between ECUs.
    member type_ : (AWS::IoTFleetWise::NetworkInterfaceType | ::String), "type", converter: AWS::IoTFleetWise::Converters::NetworkInterfaceType, required: true

    # Information about a network interface specified by the Controller Area
    # Network (CAN) protocol.
    member can_interface : AWS::IoTFleetWise::CanInterface, "canInterface"

    # Information about a network interface specified by the on-board
    # diagnostic (OBD) II protocol.
    member obd_interface : AWS::IoTFleetWise::ObdInterface, "obdInterface"

    # The vehicle middleware defined as a type of network interface.
    # Examples of vehicle middleware include `ROS2` and `SOME/IP`.
    member vehicle_middleware : AWS::IoTFleetWise::VehicleMiddleware, "vehicleMiddleware"

    # Information about a [custom network
    # interface](https://docs.aws.amazon.com/iot-fleetwise/latest/APIReference/API_CustomDecodingInterface.html).
    member custom_decoding_interface : AWS::IoTFleetWise::CustomDecodingInterface, "customDecodingInterface"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::NetworkInterfaceFailureReason, NetworkInterfaceFailureReason,
    {DuplicateInterface, "DUPLICATE_NETWORK_INTERFACE", ""},
    {ConflictingNetworkInterface, "CONFLICTING_NETWORK_INTERFACE", ""},
    {NetworkInterfaceToAddAlreadyExists, "NETWORK_INTERFACE_TO_ADD_ALREADY_EXISTS", ""},
    {CanNetworkInterfaceInfoIsNull, "CAN_NETWORK_INTERFACE_INFO_IS_NULL", ""},
    {ObdNetworkInterfaceInfoIsNull, "OBD_NETWORK_INTERFACE_INFO_IS_NULL", ""},
    {NetworkInterfaceToRemoveAssociatedWithSignals, "NETWORK_INTERFACE_TO_REMOVE_ASSOCIATED_WITH_SIGNALS", ""},
    {VehicleMiddlewareNetworkInterfaceInfoIsNull, "VEHICLE_MIDDLEWARE_NETWORK_INTERFACE_INFO_IS_NULL", ""},
    {CustomDecodingSignalNetworkInterfaceInfoIsNull, "CUSTOM_DECODING_SIGNAL_NETWORK_INTERFACE_INFO_IS_NULL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::NetworkInterfaceType, NetworkInterfaceType,
    {CanInterface, "CAN_INTERFACE", ""},
    {ObdInterface, "OBD_INTERFACE", ""},
    {VehicleMiddleware, "VEHICLE_MIDDLEWARE", ""},
    {CustomDecodingInterface, "CUSTOM_DECODING_INTERFACE", ""},
  )

  # A general abstraction of a signal. A node can be specified as an actuator,
  # attribute, branch, or sensor.
  module Node
    module Readers
      define_variant_readers(
        {as_branch, Variants::Branch, AWS::IoTFleetWise::Branch},
        {as_sensor, Variants::Sensor, AWS::IoTFleetWise::Sensor},
        {as_actuator, Variants::Actuator, AWS::IoTFleetWise::Actuator},
        {as_attribute, Variants::Attribute, AWS::IoTFleetWise::Attribute},
        {as_struct_v, Variants::Struct, AWS::IoTFleetWise::CustomStruct},
        {as_property, Variants::Property, AWS::IoTFleetWise::CustomProperty},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about a node specified as a branch.
      #
      # **Note:**
      #
      # A group of signals that are defined in a hierarchical structure.
      class Branch
        getter value : AWS::IoTFleetWise::Branch

        def initialize(@value : AWS::IoTFleetWise::Branch)
        end

        include Readers
        override_variant_reader(as_branch, AWS::IoTFleetWise::Branch)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::Branch.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Sensor
        getter value : AWS::IoTFleetWise::Sensor

        def initialize(@value : AWS::IoTFleetWise::Sensor)
        end

        include Readers
        override_variant_reader(as_sensor, AWS::IoTFleetWise::Sensor)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::Sensor.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about a node specified as an actuator.
      #
      # **Note:**
      #
      # An actuator is a digital representation of a vehicle device.
      class Actuator
        getter value : AWS::IoTFleetWise::Actuator

        def initialize(@value : AWS::IoTFleetWise::Actuator)
        end

        include Readers
        override_variant_reader(as_actuator, AWS::IoTFleetWise::Actuator)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::Actuator.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about a node specified as an attribute.
      #
      # **Note:**
      #
      # An attribute represents static information about a vehicle.
      class Attribute
        getter value : AWS::IoTFleetWise::Attribute

        def initialize(@value : AWS::IoTFleetWise::Attribute)
        end

        include Readers
        override_variant_reader(as_attribute, AWS::IoTFleetWise::Attribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::Attribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents a complex or higher-order data structure.
      class Struct
        getter value : AWS::IoTFleetWise::CustomStruct

        def initialize(@value : AWS::IoTFleetWise::CustomStruct)
        end

        include Readers
        override_variant_reader(as_struct_v, AWS::IoTFleetWise::CustomStruct)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::CustomStruct.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents a member of the complex data structure. The `datatype` of
      # the property can be either primitive or another `struct`.
      class Property
        getter value : AWS::IoTFleetWise::CustomProperty

        def initialize(@value : AWS::IoTFleetWise::CustomProperty)
        end

        include Readers
        override_variant_reader(as_property, AWS::IoTFleetWise::CustomProperty)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::CustomProperty.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Branch | Variants::Sensor | Variants::Actuator | Variants::Attribute | Variants::Struct | Variants::Property | Unknown

    define_variant_factories(
      {branch, Branch, AWS::IoTFleetWise::Branch},
      {sensor, Sensor, AWS::IoTFleetWise::Sensor},
      {actuator, Actuator, AWS::IoTFleetWise::Actuator},
      {attribute, Attribute, AWS::IoTFleetWise::Attribute},
      {struct_v, Struct, AWS::IoTFleetWise::CustomStruct},
      {property, Property, AWS::IoTFleetWise::CustomProperty},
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
                 when "branch"    then Variants::Branch.new(pull)
                 when "sensor"    then Variants::Sensor.new(pull)
                 when "actuator"  then Variants::Actuator.new(pull)
                 when "attribute" then Variants::Attribute.new(pull)
                 when "struct"    then Variants::Struct.new(pull)
                 when "property"  then Variants::Property.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Node",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Node",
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
              in Variants::Branch    then "branch"
              in Variants::Sensor    then "sensor"
              in Variants::Actuator  then "actuator"
              in Variants::Attribute then "attribute"
              in Variants::Struct    then "struct"
              in Variants::Property  then "property"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTFleetWise::Node::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTFleetWise::Node.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTFleetWise::Node.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTFleetWise::Node.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTFleetWise::Node.to_json(__v, json) } }
        end
      end
    end
  end

  # Information about the number of nodes and node types in a vehicle
  # network.
  class NodeCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of nodes in a vehicle network.
    member total_nodes : ::Int32, "totalNodes", default: 0

    # The total number of nodes in a vehicle network that represent
    # branches.
    member total_branches : ::Int32, "totalBranches", default: 0

    # The total number of nodes in a vehicle network that represent sensors.
    member total_sensors : ::Int32, "totalSensors", default: 0

    # The total number of nodes in a vehicle network that represent
    # attributes.
    member total_attributes : ::Int32, "totalAttributes", default: 0

    # The total number of nodes in a vehicle network that represent
    # actuators.
    member total_actuators : ::Int32, "totalActuators", default: 0

    # The total structure for the node.
    member total_structs : ::Int32, "totalStructs", default: 0

    # The total properties for the node.
    member total_properties : ::Int32, "totalProperties", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::NodeDataEncoding, NodeDataEncoding,
    {Binary, "BINARY", ""},
    {Typed, "TYPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::NodeDataType, NodeDataType,
    {Int8, "INT8", ""},
    {Uint8, "UINT8", ""},
    {Int16, "INT16", ""},
    {Uint16, "UINT16", ""},
    {Int32, "INT32", ""},
    {Uint32, "UINT32", ""},
    {Int64, "INT64", ""},
    {Uint64, "UINT64", ""},
    {Boolean, "BOOLEAN", ""},
    {Float, "FLOAT", ""},
    {Double, "DOUBLE", ""},
    {String, "STRING", ""},
    {UnixTimestamp, "UNIX_TIMESTAMP", ""},
    {Int8Array, "INT8_ARRAY", ""},
    {Uint8Array, "UINT8_ARRAY", ""},
    {Int16Array, "INT16_ARRAY", ""},
    {Uint16Array, "UINT16_ARRAY", ""},
    {Int32Array, "INT32_ARRAY", ""},
    {Uint32Array, "UINT32_ARRAY", ""},
    {Int64Array, "INT64_ARRAY", ""},
    {Uint64Array, "UINT64_ARRAY", ""},
    {BooleanArray, "BOOLEAN_ARRAY", ""},
    {FloatArray, "FLOAT_ARRAY", ""},
    {DoubleArray, "DOUBLE_ARRAY", ""},
    {StringArray, "STRING_ARRAY", ""},
    {UnixTimestampArray, "UNIX_TIMESTAMP_ARRAY", ""},
    {Unknown, "UNKNOWN", ""},
    {Struct, "STRUCT", ""},
    {StructArray, "STRUCT_ARRAY", ""},
  )

  # A network interface that specifies the on-board diagnostic (OBD) II
  # network protocol.
  class ObdInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the interface.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the message requesting vehicle data.
    member request_message_id : ::Int32, "requestMessageId", default: 0, required: true

    # The standard OBD II PID.
    member obd_standard : ::String, "obdStandard"

    # The maximum number message requests per second.
    member pid_request_interval_seconds : ::Int32, "pidRequestIntervalSeconds", default: 0

    # The maximum number message requests per diagnostic trouble code per
    # second.
    member dtc_request_interval_seconds : ::Int32, "dtcRequestIntervalSeconds", default: 0

    # Whether to use extended IDs in the message.
    member use_extended_ids : ::Bool, "useExtendedIds", default: false

    # Whether the vehicle has a transmission control module (TCM).
    member has_transmission_ecu : ::Bool, "hasTransmissionEcu", default: false

    define_shape_methods
  end

  # Information about signal messages using the on-board diagnostics (OBD)
  # II protocol in a vehicle.
  class ObdSignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The length of the requested data.
    member pid_response_length : ::Int32, "pidResponseLength", required: true

    # **Required.**
    # The mode of operation (diagnostic service) in a message.
    member service_mode : ::Int32, "serviceMode", default: 0, required: true

    # **Required.**
    # The diagnostic code used to request data from a vehicle for this
    # signal.
    member pid : ::Int32, "pid", default: 0, required: true

    # **Required.**
    # A multiplier used to decode the message.
    member scaling : ::Float64, "scaling", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The offset used to calculate the signal value. Combined with scaling,
    # the calculation is `value = raw_value * scaling + offset`.
    member offset : ::Float64, "offset", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Indicates the beginning of the message.
    member start_byte : ::Int32, "startByte", default: 0, required: true

    # **Required.**
    # The length of a message.
    member byte_length : ::Int32, "byteLength", required: true

    # The number of positions to shift bits in the message.
    member bit_right_shift : ::Int32, "bitRightShift", default: 0

    # The number of bits to mask in a message.
    member bit_mask_length : ::Int32, "bitMaskLength"

    # Determines whether the message is signed (`true`) or not (`false`). If
    # it's signed, the message can represent both positive and negative
    # numbers. The `isSigned` parameter only applies to the `INTEGER` raw
    # signal type, and it doesn't affect the `FLOATING_POINT` raw signal
    # type. The default value is `false`.
    member is_signed : ::Bool, "isSigned"

    # The value type of the signal. The default value is `INTEGER`.
    member signal_value_type : (AWS::IoTFleetWise::SignalValueType | ::String), "signalValueType", converter: AWS::IoTFleetWise::Converters::SignalValueType

    define_shape_methods
  end

  # Vehicles associated with the state template will stream telemetry data
  # when there is a change.
  class OnChangeStateTemplateUpdateStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Vehicles associated with the state template will stream telemetry data
  # during a specified time period.
  class PeriodicStateTemplateUpdateStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member state_template_update_rate : AWS::IoTFleetWise::TimePeriod, "stateTemplateUpdateRate", required: true

    define_shape_methods
  end

  # Represents a primitive type node of the complex data structure.
  module PrimitiveMessageDefinition
    module Readers
      define_variant_readers(
        {as_ros2_primitive_message_definition, Variants::Ros2PrimitiveMessageDefinition, AWS::IoTFleetWise::ROS2PrimitiveMessageDefinition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about a `PrimitiveMessage` using a ROS 2 compliant
      # primitive type message of the complex data structure.
      class Ros2PrimitiveMessageDefinition
        getter value : AWS::IoTFleetWise::ROS2PrimitiveMessageDefinition

        def initialize(@value : AWS::IoTFleetWise::ROS2PrimitiveMessageDefinition)
        end

        include Readers
        override_variant_reader(as_ros2_primitive_message_definition, AWS::IoTFleetWise::ROS2PrimitiveMessageDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::ROS2PrimitiveMessageDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Ros2PrimitiveMessageDefinition | Unknown

    define_variant_factories(
      {ros2_primitive_message_definition, Ros2PrimitiveMessageDefinition, AWS::IoTFleetWise::ROS2PrimitiveMessageDefinition},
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
                 when "ros2PrimitiveMessageDefinition" then Variants::Ros2PrimitiveMessageDefinition.new(pull)
                 else                                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrimitiveMessageDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrimitiveMessageDefinition",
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
              in Variants::Ros2PrimitiveMessageDefinition then "ros2PrimitiveMessageDefinition"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTFleetWise::PrimitiveMessageDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTFleetWise::PrimitiveMessageDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTFleetWise::PrimitiveMessageDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTFleetWise::PrimitiveMessageDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTFleetWise::PrimitiveMessageDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  class PutEncryptionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the KMS key that is used for encryption.
    member kms_key_id : ::String, "kmsKeyId"

    # **Required.**
    # The type of encryption. Choose `KMS_BASED_ENCRYPTION` to use a KMS key
    # or `FLEETWISE_DEFAULT_ENCRYPTION` to use an Amazon Web Services
    # managed key.
    member encryption_type : (AWS::IoTFleetWise::EncryptionType | ::String), "encryptionType", converter: AWS::IoTFleetWise::Converters::EncryptionType, required: true

    define_shape_methods
  end

  class PutEncryptionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The encryption status.
    member encryption_status : (AWS::IoTFleetWise::EncryptionStatus | ::String), "encryptionStatus", converter: AWS::IoTFleetWise::Converters::EncryptionStatus, required: true

    # **Required.**
    # The type of encryption. Set to `KMS_BASED_ENCRYPTION` to use an KMS
    # key that you own and manage. Set to `FLEETWISE_DEFAULT_ENCRYPTION` to
    # use an Amazon Web Services managed key that is owned by the Amazon Web
    # Services IoT FleetWise service account.
    member encryption_type : (AWS::IoTFleetWise::EncryptionType | ::String), "encryptionType", converter: AWS::IoTFleetWise::Converters::EncryptionType, required: true

    # The ID of the KMS key that is used for encryption.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  class PutLoggingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Creates or updates the log delivery option to Amazon CloudWatch Logs.
    member cloud_watch_log_delivery : AWS::IoTFleetWise::CloudWatchLogDeliveryOptions, "cloudWatchLogDelivery", required: true

    define_shape_methods
  end

  class PutLoggingOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a ROS 2 compliant primitive type message of the complex data
  # structure.
  class ROS2PrimitiveMessageDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The primitive type (integer, floating point, boolean, etc.) for the
    # ROS 2 primitive message definition.
    member primitive_type : (AWS::IoTFleetWise::ROS2PrimitiveType | ::String), "primitiveType", converter: AWS::IoTFleetWise::Converters::ROS2PrimitiveType, required: true

    # The offset used to calculate the signal value. Combined with scaling,
    # the calculation is `value = raw_value * scaling + offset`.
    member offset : ::Float64, "offset", converter: AWS::JSON::Float64Converter

    # A multiplier used to decode the message.
    member scaling : ::Float64, "scaling", converter: AWS::JSON::Float64Converter

    # An optional attribute specifying the upper bound for `STRING` and
    # `WSTRING`.
    member upper_bound : ::Int64, "upperBound"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::ROS2PrimitiveType, ROS2PrimitiveType,
    {Bool, "BOOL", ""},
    {Byte, "BYTE", ""},
    {Char, "CHAR", ""},
    {Float32, "FLOAT32", ""},
    {Float64, "FLOAT64", ""},
    {Int8, "INT8", ""},
    {Uint8, "UINT8", ""},
    {Int16, "INT16", ""},
    {Uint16, "UINT16", ""},
    {Int32, "INT32", ""},
    {Uint32, "UINT32", ""},
    {Int64, "INT64", ""},
    {Uint64, "UINT64", ""},
    {String, "STRING", ""},
    {Wstring, "WSTRING", ""},
  )

  class RegisterAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated.** Amazon Timestream metadata is now passed in the
    # CreateCampaign API.
    member timestream_resources : AWS::IoTFleetWise::TimestreamResources, "timestreamResources"

    # **Deprecated.** iamResources is no longer used or needed as input
    #
    # The IAM resource that allows Amazon Web Services IoT FleetWise to send
    # data to Amazon Timestream.
    member iam_resources : AWS::IoTFleetWise::IamResources, "iamResources"

    define_shape_methods
  end

  class RegisterAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of registering your Amazon Web Services account, IAM role,
    # and Timestream resources.
    member register_account_status : (AWS::IoTFleetWise::RegistrationStatus | ::String), "registerAccountStatus", converter: AWS::IoTFleetWise::Converters::RegistrationStatus, required: true

    # **Required.**
    # The registered IAM resource that allows Amazon Web Services IoT
    # FleetWise to send data to Amazon Timestream.
    member iam_resources : AWS::IoTFleetWise::IamResources, "iamResources", required: true

    # **Required.**
    # The time the account was registered, in seconds since epoch (January
    # 1, 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time this registration was last updated, in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    member timestream_resources : AWS::IoTFleetWise::TimestreamResources, "timestreamResources"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::RegistrationStatus, RegistrationStatus,
    {RegistrationPending, "REGISTRATION_PENDING", ""},
    {RegistrationSuccess, "REGISTRATION_SUCCESS", ""},
    {RegistrationFailure, "REGISTRATION_FAILURE", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that wasn't found.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of resource that wasn't found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The resource wasn't found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The Amazon S3 bucket where the Amazon Web Services IoT FleetWise
  # campaign sends data. Amazon S3 is an object storage service that stores
  # data as objects within buckets. For more information, see [Creating,
  # configuring, and working with Amazon S3
  # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/creating-buckets-s3.html)
  # in the *Amazon Simple Storage Service User Guide*.
  class S3Config
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 bucket.
    member bucket_arn : ::String, "bucketArn", required: true

    # Specify the format that files are saved in the Amazon S3 bucket. You
    # can save files in an Apache Parquet or JSON format.
    #
    # - Parquet - Store data in a columnar storage file format. Parquet is
    #   optimal for fast data retrieval and can reduce costs. This option is
    #   selected by default.
    # - JSON - Store data in a standard text-based JSON file format.
    member data_format : (AWS::IoTFleetWise::DataFormat | ::String), "dataFormat", converter: AWS::IoTFleetWise::Converters::DataFormat

    # By default, stored data is compressed as a .gzip file. Compressed
    # files have a reduced file size, which can optimize the cost of data
    # storage.
    member storage_compression_format : (AWS::IoTFleetWise::StorageCompressionFormat | ::String), "storageCompressionFormat", converter: AWS::IoTFleetWise::Converters::StorageCompressionFormat

    # Enter an S3 bucket prefix. The prefix is the string of characters
    # after the bucket name and before the object name. You can use the
    # prefix to organize data stored in Amazon S3 buckets. For more
    # information, see [Organizing objects using
    # prefixes](https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-prefixes.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # By default, Amazon Web Services IoT FleetWise sets the prefix
    # `processed-data/year=YY/month=MM/date=DD/hour=HH/` (in UTC) to data it
    # delivers to Amazon S3. You can enter a prefix to append it to this
    # default prefix. For example, if you enter the prefix `vehicles`, the
    # prefix will be
    # `vehicles/processed-data/year=YY/month=MM/date=DD/hour=HH/`.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # An input component that reports the environmental condition of a
  # vehicle.
  #
  # **Note:**
  #
  # You can collect data about fluid levels, temperatures, vibrations, or
  # battery voltage from sensors.
  class Sensor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified name of the sensor. For example, the fully
    # qualified name of a sensor might be `Vehicle.Body.Engine.Battery`.
    member fully_qualified_name : ::String, "fullyQualifiedName", required: true

    # **Required.**
    # The specified data type of the sensor.
    member data_type : (AWS::IoTFleetWise::NodeDataType | ::String), "dataType", converter: AWS::IoTFleetWise::Converters::NodeDataType, required: true

    # A brief description of a sensor.
    member description : ::String, "description"

    # The scientific unit of measurement for data collected by the sensor.
    member unit : ::String, "unit"

    # A list of possible values a sensor can take.
    member allowed_values : ::Array(::String), "allowedValues"

    # The specified possible minimum value of the sensor.
    member min : ::Float64, "min", converter: AWS::JSON::Float64Converter

    # The specified possible maximum value of the sensor.
    member max : ::Float64, "max", converter: AWS::JSON::Float64Converter

    # The deprecation message for the node or the branch that was moved or
    # deleted.
    member deprecation_message : ::String, "deprecationMessage"

    # A comment in addition to the description.
    member comment : ::String, "comment"

    # The fully qualified name of the struct node for a sensor if the data
    # type of the actuator is `Struct` or `StructArray`. For example, the
    # struct fully qualified name of a sensor might be
    # `Vehicle.ADAS.CameraStruct`.
    member struct_fully_qualified_name : ::String, "structFullyQualifiedName"

    define_shape_methods
  end

  # Information about a collection of standardized signals, which can be
  # attributes, branches, sensors, or actuators.
  class SignalCatalogSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the signal catalog.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the signal catalog.
    member arn : ::String, "arn"

    # The time the signal catalog was created in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the signal catalog was last updated in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about a signal decoder.
  class SignalDecoder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified name of a signal decoder as defined in a vehicle
    # model.
    member fully_qualified_name : ::String, "fullyQualifiedName", required: true

    # **Required.**
    # The network protocol for the vehicle. For example, `CAN_SIGNAL`
    # specifies a protocol that defines how data is communicated between
    # electronic control units (ECUs). `OBD_SIGNAL` specifies a protocol
    # that defines how self-diagnostic data is communicated between ECUs.
    member type_ : (AWS::IoTFleetWise::SignalDecoderType | ::String), "type", converter: AWS::IoTFleetWise::Converters::SignalDecoderType, required: true

    # **Required.**
    # The ID of a network interface that specifies what network protocol a
    # vehicle follows.
    member interface_id : ::String, "interfaceId", required: true

    # Information about signal decoder using the Controller Area Network
    # (CAN) protocol.
    member can_signal : AWS::IoTFleetWise::CanSignal, "canSignal"

    # Information about signal decoder using the on-board diagnostic (OBD)
    # II protocol.
    member obd_signal : AWS::IoTFleetWise::ObdSignal, "obdSignal"

    # The decoding information for a specific message which supports higher
    # order data types.
    member message_signal : AWS::IoTFleetWise::MessageSignal, "messageSignal"

    # Information about a [custom signal
    # decoder](https://docs.aws.amazon.com/iot-fleetwise/latest/APIReference/API_CustomDecodingSignal.html).
    #
    # **Important:**
    #
    # Access to certain Amazon Web Services IoT FleetWise features is
    # currently gated. For more information, see [Amazon Web Services Region
    # and feature
    # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    member custom_decoding_signal : AWS::IoTFleetWise::CustomDecodingSignal, "customDecodingSignal"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::SignalDecoderFailureReason, SignalDecoderFailureReason,
    {DuplicateSignal, "DUPLICATE_SIGNAL", ""},
    {ConflictingSignal, "CONFLICTING_SIGNAL", ""},
    {SignalToAddAlreadyExists, "SIGNAL_TO_ADD_ALREADY_EXISTS", ""},
    {SignalNotAssociatedWithNetworkInterface, "SIGNAL_NOT_ASSOCIATED_WITH_NETWORK_INTERFACE", ""},
    {NetworkInterfaceTypeIncompatibleWithSignalDecoderType, "NETWORK_INTERFACE_TYPE_INCOMPATIBLE_WITH_SIGNAL_DECODER_TYPE", ""},
    {SignalNotInModel, "SIGNAL_NOT_IN_MODEL", ""},
    {CanSignalInfoIsNull, "CAN_SIGNAL_INFO_IS_NULL", ""},
    {ObdSignalInfoIsNull, "OBD_SIGNAL_INFO_IS_NULL", ""},
    {NoDecoderInfoForSignalInModel, "NO_DECODER_INFO_FOR_SIGNAL_IN_MODEL", ""},
    {MessageSignalInfoIsNull, "MESSAGE_SIGNAL_INFO_IS_NULL", ""},
    {SignalDecoderTypeIncompatibleWithMessageSignalType, "SIGNAL_DECODER_TYPE_INCOMPATIBLE_WITH_MESSAGE_SIGNAL_TYPE", ""},
    {StructSizeMismatch, "STRUCT_SIZE_MISMATCH", ""},
    {NoSignalInCatalogForDecoderSignal, "NO_SIGNAL_IN_CATALOG_FOR_DECODER_SIGNAL", ""},
    {SignalDecoderIncompatibleWithSignalCatalog, "SIGNAL_DECODER_INCOMPATIBLE_WITH_SIGNAL_CATALOG", ""},
    {EmptyMessageSignal, "EMPTY_MESSAGE_SIGNAL", ""},
    {CustomDecodingSignalInfoIsNull, "CUSTOM_DECODING_SIGNAL_INFO_IS_NULL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::SignalDecoderType, SignalDecoderType,
    {CanSignal, "CAN_SIGNAL", ""},
    {ObdSignal, "OBD_SIGNAL", ""},
    {MessageSignal, "MESSAGE_SIGNAL", ""},
    {CustomDecodingSignal, "CUSTOM_DECODING_SIGNAL", ""},
  )

  # The configuration of the signal fetch operation.
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is currently
  # gated. For more information, see [Amazon Web Services Region and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  module SignalFetchConfig
    module Readers
      define_variant_readers(
        {as_time_based, Variants::TimeBased, AWS::IoTFleetWise::TimeBasedSignalFetchConfig},
        {as_condition_based, Variants::ConditionBased, AWS::IoTFleetWise::ConditionBasedSignalFetchConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration of a time-based signal fetch operation.
      class TimeBased
        getter value : AWS::IoTFleetWise::TimeBasedSignalFetchConfig

        def initialize(@value : AWS::IoTFleetWise::TimeBasedSignalFetchConfig)
        end

        include Readers
        override_variant_reader(as_time_based, AWS::IoTFleetWise::TimeBasedSignalFetchConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::TimeBasedSignalFetchConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration of a condition-based signal fetch operation.
      class ConditionBased
        getter value : AWS::IoTFleetWise::ConditionBasedSignalFetchConfig

        def initialize(@value : AWS::IoTFleetWise::ConditionBasedSignalFetchConfig)
        end

        include Readers
        override_variant_reader(as_condition_based, AWS::IoTFleetWise::ConditionBasedSignalFetchConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::ConditionBasedSignalFetchConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TimeBased | Variants::ConditionBased | Unknown

    define_variant_factories(
      {time_based, TimeBased, AWS::IoTFleetWise::TimeBasedSignalFetchConfig},
      {condition_based, ConditionBased, AWS::IoTFleetWise::ConditionBasedSignalFetchConfig},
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
                 when "timeBased"      then Variants::TimeBased.new(pull)
                 when "conditionBased" then Variants::ConditionBased.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SignalFetchConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SignalFetchConfig",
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
              in Variants::TimeBased      then "timeBased"
              in Variants::ConditionBased then "conditionBased"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTFleetWise::SignalFetchConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTFleetWise::SignalFetchConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTFleetWise::SignalFetchConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTFleetWise::SignalFetchConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTFleetWise::SignalFetchConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Information about the signal to be fetched.
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is
  # currently gated. For more information, see [Amazon Web Services Region
  # and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  class SignalFetchInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified name of the signal to be fetched.
    member fully_qualified_name : ::String, "fullyQualifiedName", required: true

    # **Required.**
    # The configuration of the signal fetch operation.
    member signal_fetch_config : AWS::IoTFleetWise::SignalFetchConfig::Type, "signalFetchConfig", converter: AWS::IoTFleetWise::SignalFetchConfig, required: true

    # **Required.**
    # The actions to be performed by the signal fetch.
    member actions : ::Array(::String), "actions", required: true

    # The version of the condition language used.
    member condition_language_version : ::Int32, "conditionLanguageVersion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fully_qualified_name="
      @fully_qualified_name.inspect(io)
      io << ", signal_fetch_config="
      io << "[REDACTED]"
      io << ", actions="
      io << "[REDACTED]"
      io << ", condition_language_version="
      @condition_language_version.inspect(io)
      io << ">"
    end
  end

  # Information about a signal.
  class SignalInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the signal.
    member name : ::String, "name", required: true

    # The maximum number of samples to collect.
    member max_sample_count : ::Int64, "maxSampleCount"

    # The minimum duration of time (in milliseconds) between two triggering
    # events to collect data.
    #
    # **Note:**
    #
    # If a signal changes often, you might want to collect data at a slower
    # rate.
    member minimum_sampling_interval_ms : ::Int64, "minimumSamplingIntervalMs"

    # The ID of the data partition this signal is associated with.
    #
    # The ID must match one of the IDs provided in `dataPartitions`. This is
    # accomplished either by specifying a particular data partition ID or by
    # using `default` for an established default partition. You can
    # establish a default partition in the `DataPartition` data type.
    #
    # **Note:**
    #
    # If you upload a signal as a condition for a campaign's data partition,
    # the same signal must be included in `signalsToCollect`.
    #
    # **Important:**
    #
    # Access to certain Amazon Web Services IoT FleetWise features is
    # currently gated. For more information, see [Amazon Web Services Region
    # and feature
    # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    member data_partition_id : ::String, "dataPartitionId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::SignalNodeType, SignalNodeType,
    {Sensor, "SENSOR", ""},
    {Actuator, "ACTUATOR", ""},
    {Attribute, "ATTRIBUTE", ""},
    {Branch, "BRANCH", ""},
    {CustomStruct, "CUSTOM_STRUCT", ""},
    {CustomProperty, "CUSTOM_PROPERTY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::SignalValueType, SignalValueType,
    {Integer, "INTEGER", ""},
    {FloatingPoint, "FLOATING_POINT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::SpoolingMode, SpoolingMode,
    {Off, "OFF", ""},
    {ToDisk, "TO_DISK", ""},
  )

  # The state template associated with a vehicle. State templates contain
  # state properties, which are signals that belong to a signal catalog that
  # is synchronized between the Amazon Web Services IoT FleetWise Edge and
  # the Amazon Web Services Cloud.
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is
  # currently gated. For more information, see [Amazon Web Services Region
  # and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  class StateTemplateAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the state template.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    member state_template_update_strategy : AWS::IoTFleetWise::StateTemplateUpdateStrategy::Type, "stateTemplateUpdateStrategy", converter: AWS::IoTFleetWise::StateTemplateUpdateStrategy, required: true

    define_shape_methods
  end

  # Information about a state template.
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is
  # currently gated. For more information, see [Amazon Web Services Region
  # and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  class StateTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the state template.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the state template.
    member arn : ::String, "arn"

    # The Amazon Resource Name (ARN) of the signal catalog associated with
    # the state template.
    member signal_catalog_arn : ::String, "signalCatalogArn"

    # A brief description of the state template.
    member description : ::String, "description"

    # The time the state template was created, in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the state template was last updated, in seconds since epoch
    # (January 1, 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The unique ID of the state template.
    member id : ::String, "id"

    define_shape_methods
  end

  # The update strategy for the state template. Vehicles associated with the
  # state template can stream telemetry data with either an `onChange` or
  # `periodic` update strategy.
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is currently
  # gated. For more information, see [Amazon Web Services Region and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  module StateTemplateUpdateStrategy
    module Readers
      define_variant_readers(
        {as_periodic, Variants::Periodic, AWS::IoTFleetWise::PeriodicStateTemplateUpdateStrategy},
        {as_on_change, Variants::OnChange, AWS::IoTFleetWise::OnChangeStateTemplateUpdateStrategy},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Periodic
        getter value : AWS::IoTFleetWise::PeriodicStateTemplateUpdateStrategy

        def initialize(@value : AWS::IoTFleetWise::PeriodicStateTemplateUpdateStrategy)
        end

        include Readers
        override_variant_reader(as_periodic, AWS::IoTFleetWise::PeriodicStateTemplateUpdateStrategy)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::PeriodicStateTemplateUpdateStrategy.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class OnChange
        getter value : AWS::IoTFleetWise::OnChangeStateTemplateUpdateStrategy

        def initialize(@value : AWS::IoTFleetWise::OnChangeStateTemplateUpdateStrategy)
        end

        include Readers
        override_variant_reader(as_on_change, AWS::IoTFleetWise::OnChangeStateTemplateUpdateStrategy)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::OnChangeStateTemplateUpdateStrategy.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Periodic | Variants::OnChange | Unknown

    define_variant_factories(
      {periodic, Periodic, AWS::IoTFleetWise::PeriodicStateTemplateUpdateStrategy},
      {on_change, OnChange, AWS::IoTFleetWise::OnChangeStateTemplateUpdateStrategy},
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
                 when "periodic" then Variants::Periodic.new(pull)
                 when "onChange" then Variants::OnChange.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StateTemplateUpdateStrategy",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StateTemplateUpdateStrategy",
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
              in Variants::Periodic then "periodic"
              in Variants::OnChange then "onChange"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTFleetWise::StateTemplateUpdateStrategy::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTFleetWise::StateTemplateUpdateStrategy.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTFleetWise::StateTemplateUpdateStrategy.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTFleetWise::StateTemplateUpdateStrategy.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTFleetWise::StateTemplateUpdateStrategy.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::StorageCompressionFormat, StorageCompressionFormat,
    {None, "NONE", ""},
    {Gzip, "GZIP", ""},
  )

  # The maximum storage size for the data partition.
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is
  # currently gated. For more information, see [Amazon Web Services Region
  # and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  class StorageMaximumSize
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data type of the data to store.
    member unit : (AWS::IoTFleetWise::StorageMaximumSizeUnit | ::String), "unit", converter: AWS::IoTFleetWise::Converters::StorageMaximumSizeUnit, required: true

    # **Required.**
    # The maximum amount of time to store data.
    member value : ::Int32, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::StorageMaximumSizeUnit, StorageMaximumSizeUnit,
    {Mb, "MB", ""},
    {Gb, "GB", ""},
    {Tb, "TB", ""},
  )

  # Information about the minimum amount of time that data will be kept.
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is
  # currently gated. For more information, see [Amazon Web Services Region
  # and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  class StorageMinimumTimeToLive
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time increment type.
    member unit : (AWS::IoTFleetWise::StorageMinimumTimeToLiveUnit | ::String), "unit", converter: AWS::IoTFleetWise::Converters::StorageMinimumTimeToLiveUnit, required: true

    # **Required.**
    # The minimum amount of time to store the data.
    member value : ::Int32, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::StorageMinimumTimeToLiveUnit, StorageMinimumTimeToLiveUnit,
    {Hours, "HOURS", ""},
    {Days, "DAYS", ""},
    {Weeks, "WEEKS", ""},
  )

  # The structured message for the message signal. It can be defined with
  # either a `primitiveMessageDefinition`, `structuredMessageListDefinition`,
  # or `structuredMessageDefinition` recursively.
  module StructuredMessage
    module Readers
      define_variant_readers(
        {as_primitive_message_definition, Variants::PrimitiveMessageDefinition, AWS::IoTFleetWise::PrimitiveMessageDefinition::Type},
        {as_structured_message_list_definition, Variants::StructuredMessageListDefinition, AWS::IoTFleetWise::StructuredMessageListDefinition},
        {as_structured_message_definition, Variants::StructuredMessageDefinition, ::Array(AWS::IoTFleetWise::StructuredMessageFieldNameAndDataTypePair)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Represents a primitive type node of the complex data structure.
      class PrimitiveMessageDefinition
        getter value : AWS::IoTFleetWise::PrimitiveMessageDefinition::Type

        def initialize(@value : AWS::IoTFleetWise::PrimitiveMessageDefinition::Type)
        end

        include Readers
        override_variant_reader(as_primitive_message_definition, AWS::IoTFleetWise::PrimitiveMessageDefinition::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::PrimitiveMessageDefinition.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::IoTFleetWise::PrimitiveMessageDefinition.to_json(value, json)
        end
      end

      # Represents a list type node of the complex data structure.
      class StructuredMessageListDefinition
        getter value : AWS::IoTFleetWise::StructuredMessageListDefinition

        def initialize(@value : AWS::IoTFleetWise::StructuredMessageListDefinition)
        end

        include Readers
        override_variant_reader(as_structured_message_list_definition, AWS::IoTFleetWise::StructuredMessageListDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTFleetWise::StructuredMessageListDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents a struct type node of the complex data structure.
      class StructuredMessageDefinition
        getter value : ::Array(AWS::IoTFleetWise::StructuredMessageFieldNameAndDataTypePair)

        def initialize(@value : ::Array(AWS::IoTFleetWise::StructuredMessageFieldNameAndDataTypePair))
        end

        include Readers
        override_variant_reader(as_structured_message_definition, ::Array(AWS::IoTFleetWise::StructuredMessageFieldNameAndDataTypePair))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::IoTFleetWise::StructuredMessageFieldNameAndDataTypePair
          pull.read_array { arr << AWS::IoTFleetWise::StructuredMessageFieldNameAndDataTypePair.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PrimitiveMessageDefinition | Variants::StructuredMessageListDefinition | Variants::StructuredMessageDefinition | Unknown

    define_variant_factories(
      {primitive_message_definition, PrimitiveMessageDefinition, AWS::IoTFleetWise::PrimitiveMessageDefinition::Type},
      {structured_message_list_definition, StructuredMessageListDefinition, AWS::IoTFleetWise::StructuredMessageListDefinition},
      {structured_message_definition, StructuredMessageDefinition, ::Array(AWS::IoTFleetWise::StructuredMessageFieldNameAndDataTypePair)},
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
                 when "primitiveMessageDefinition"      then Variants::PrimitiveMessageDefinition.new(pull)
                 when "structuredMessageListDefinition" then Variants::StructuredMessageListDefinition.new(pull)
                 when "structuredMessageDefinition"     then Variants::StructuredMessageDefinition.new(pull)
                 else                                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StructuredMessage",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StructuredMessage",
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
              in Variants::PrimitiveMessageDefinition      then "primitiveMessageDefinition"
              in Variants::StructuredMessageListDefinition then "structuredMessageListDefinition"
              in Variants::StructuredMessageDefinition     then "structuredMessageDefinition"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTFleetWise::StructuredMessage::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTFleetWise::StructuredMessage.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTFleetWise::StructuredMessage.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTFleetWise::StructuredMessage.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTFleetWise::StructuredMessage.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a `StructureMessageName` to `DataType` map element.
  class StructuredMessageFieldNameAndDataTypePair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name of the structured message. It determines how a data
    # value is referenced in the target language.
    member field_name : ::String, "fieldName", required: true

    # **Required.**
    # The data type.
    member data_type : AWS::IoTFleetWise::StructuredMessage::Type, "dataType", converter: AWS::IoTFleetWise::StructuredMessage, required: true

    define_shape_methods
  end

  # Represents a list type node of the complex data structure.
  class StructuredMessageListDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the structured message list definition.
    member name : ::String, "name", required: true

    # **Required.**
    # The member type of the structured message list definition.
    member member_type : AWS::IoTFleetWise::StructuredMessage::Type, "memberType", converter: AWS::IoTFleetWise::StructuredMessage, required: true

    # **Required.**
    # The type of list of the structured message list definition.
    member list_type : (AWS::IoTFleetWise::StructuredMessageListType | ::String), "listType", converter: AWS::IoTFleetWise::Converters::StructuredMessageListType, required: true

    # The capacity of the structured message list definition when the list
    # type is `FIXED_CAPACITY` or `DYNAMIC_BOUNDED_CAPACITY`.
    member capacity : ::Int32, "capacity", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::StructuredMessageListType, StructuredMessageListType,
    {FixedCapacity, "FIXED_CAPACITY", ""},
    {DynamicUnboundedCapacity, "DYNAMIC_UNBOUNDED_CAPACITY", ""},
    {DynamicBoundedCapacity, "DYNAMIC_BOUNDED_CAPACITY", ""},
  )

  # A set of key/value pairs that are used to manage the resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tag's key.
    member key : ::String, "Key", required: true

    # **Required.**
    # The tag's value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The new or modified tags for the resource.
    member tags : ::Array(AWS::IoTFleetWise::Tag), "Tags", required: true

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

    # **Required.**
    member message : ::String, "message"

    # The quota identifier of the applied throttling rules for this request.
    member quota_code : ::String, "quotaCode"

    # The code for the service that couldn't be completed due to throttling.
    member service_code : ::String, "serviceCode"

    # The number of seconds to wait before retrying the command.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request couldn't be completed due to throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Information about a collection scheme that uses a time period to decide
  # how often to collect data.
  class TimeBasedCollectionScheme
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time period (in milliseconds) to decide how often to collect data.
    # For example, if the time period is `60000`, the Edge Agent software
    # collects data once every minute.
    member period_ms : ::Int64, "periodMs", required: true

    define_shape_methods
  end

  # Used to configure a frequency-based vehicle signal fetch.
  class TimeBasedSignalFetchConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The frequency with which the signal fetch will be executed.
    member execution_frequency_ms : ::Int64, "executionFrequencyMs", required: true

    define_shape_methods
  end

  # The length of time between state template updates.
  class TimePeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unit of time.
    member unit : (AWS::IoTFleetWise::TimeUnit | ::String), "unit", converter: AWS::IoTFleetWise::Converters::TimeUnit, required: true

    # **Required.**
    # A number of time units.
    member value : ::Int32, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::TimeUnit, TimeUnit,
    {Millisecond, "MILLISECOND", ""},
    {Second, "SECOND", ""},
    {Minute, "MINUTE", ""},
    {Hour, "HOUR", ""},
  )

  # The Amazon Timestream table where the Amazon Web Services IoT FleetWise
  # campaign sends data. Timestream stores and organizes data to optimize
  # query processing time and to reduce storage costs. For more information,
  # see [Data
  # modeling](https://docs.aws.amazon.com/timestream/latest/developerguide/data-modeling.html)
  # in the *Amazon Timestream Developer Guide*.
  class TimestreamConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Timestream table.
    member timestream_table_arn : ::String, "timestreamTableArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the task execution role that grants
    # Amazon Web Services IoT FleetWise permission to deliver data to the
    # Amazon Timestream table.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    define_shape_methods
  end

  # Information about the registered Amazon Timestream resources or errors,
  # if any.
  class TimestreamRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Timestream database.
    member timestream_database_name : ::String, "timestreamDatabaseName", required: true

    # **Required.**
    # The name of the Timestream database table.
    member timestream_table_name : ::String, "timestreamTableName", required: true

    # **Required.**
    # The status of registering your Amazon Timestream resources. The status
    # can be one of `REGISTRATION_SUCCESS`, `REGISTRATION_PENDING`,
    # `REGISTRATION_FAILURE`.
    member registration_status : (AWS::IoTFleetWise::RegistrationStatus | ::String), "registrationStatus", converter: AWS::IoTFleetWise::Converters::RegistrationStatus, required: true

    # The Amazon Resource Name (ARN) of the Timestream database.
    member timestream_database_arn : ::String, "timestreamDatabaseArn"

    # The ARN of the Timestream database table.
    member timestream_table_arn : ::String, "timestreamTableArn"

    # A message associated with a registration error.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # The registered Amazon Timestream resources that Amazon Web Services IoT
  # FleetWise edge agent software can transfer your vehicle data to.
  class TimestreamResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the registered Amazon Timestream database.
    member timestream_database_name : ::String, "timestreamDatabaseName", required: true

    # **Required.**
    # The name of the registered Amazon Timestream database table.
    member timestream_table_name : ::String, "timestreamTableName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::TriggerMode, TriggerMode,
    {Always, "ALWAYS", ""},
    {RisingEdge, "RISING_EDGE", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of the keys of the tags to be removed from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::UpdateCampaignAction, UpdateCampaignAction,
    {Approve, "APPROVE", ""},
    {Suspend, "SUSPEND", ""},
    {Resume, "RESUME", ""},
    {Update, "UPDATE", ""},
  )

  class UpdateCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the campaign to update.
    member name : ::String, "name", required: true

    # **Required.**
    # Specifies how to update a campaign. The action can be one of the
    # following:
    #
    # - `APPROVE` - To approve delivering a data collection scheme to
    #   vehicles.
    # - `SUSPEND` - To suspend collecting signal data. The campaign is
    #   deleted from vehicles and all vehicles in the suspended campaign
    #   will stop sending data.
    # - `RESUME` - To reactivate the `SUSPEND` campaign. The campaign is
    #   redeployed to all vehicles and the vehicles will resume sending
    #   data.
    # - `UPDATE` - To update a campaign.
    member action : (AWS::IoTFleetWise::UpdateCampaignAction | ::String), "action", converter: AWS::IoTFleetWise::Converters::UpdateCampaignAction, required: true

    # The description of the campaign.
    member description : ::String, "description"

    # A list of vehicle attributes to associate with a signal.
    #
    # Default: An empty array
    member data_extra_dimensions : ::Array(::String), "dataExtraDimensions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", action="
      @action.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", data_extra_dimensions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the campaign.
    member arn : ::String, "arn"

    # The name of the updated campaign.
    member name : ::String, "name"

    # The state of a campaign. The status can be one of:
    #
    # - `CREATING` - Amazon Web Services IoT FleetWise is processing your
    #   request to create the campaign.
    # - `WAITING_FOR_APPROVAL` - After you create a campaign, it enters this
    #   state. Use the API operation to approve the campaign for deployment
    #   to the target vehicle or fleet.
    # - `RUNNING` - The campaign is active.
    # - `SUSPENDED` - The campaign is suspended. To resume the campaign, use
    #   the API operation.
    member status : (AWS::IoTFleetWise::CampaignStatus | ::String), "status", converter: AWS::IoTFleetWise::Converters::CampaignStatus

    define_shape_methods
  end

  class UpdateDecoderManifestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the decoder manifest to update.
    member name : ::String, "name", required: true

    # A brief description of the decoder manifest to update.
    member description : ::String, "description"

    # A list of information about decoding additional signals to add to the
    # decoder manifest.
    member signal_decoders_to_add : ::Array(AWS::IoTFleetWise::SignalDecoder), "signalDecodersToAdd"

    # A list of updated information about decoding signals to update in the
    # decoder manifest.
    member signal_decoders_to_update : ::Array(AWS::IoTFleetWise::SignalDecoder), "signalDecodersToUpdate"

    # A list of signal decoders to remove from the decoder manifest.
    member signal_decoders_to_remove : ::Array(::String), "signalDecodersToRemove"

    # A list of information about the network interfaces to add to the
    # decoder manifest.
    member network_interfaces_to_add : ::Array(AWS::IoTFleetWise::NetworkInterface), "networkInterfacesToAdd"

    # A list of information about the network interfaces to update in the
    # decoder manifest.
    member network_interfaces_to_update : ::Array(AWS::IoTFleetWise::NetworkInterface), "networkInterfacesToUpdate"

    # A list of network interfaces to remove from the decoder manifest.
    member network_interfaces_to_remove : ::Array(::String), "networkInterfacesToRemove"

    # The state of the decoder manifest. If the status is `ACTIVE`, the
    # decoder manifest can't be edited. If the status is `DRAFT`, you can
    # edit the decoder manifest.
    member status : (AWS::IoTFleetWise::ManifestStatus | ::String), "status", converter: AWS::IoTFleetWise::Converters::ManifestStatus

    # Use default decoders for all unmapped signals in the model. You don't
    # need to provide any detailed decoding information.
    #
    # **Important:**
    #
    # Access to certain Amazon Web Services IoT FleetWise features is
    # currently gated. For more information, see [Amazon Web Services Region
    # and feature
    # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    member default_for_unmapped_signals : (AWS::IoTFleetWise::DefaultForUnmappedSignalsType | ::String), "defaultForUnmappedSignals", converter: AWS::IoTFleetWise::Converters::DefaultForUnmappedSignalsType

    define_shape_methods
  end

  class UpdateDecoderManifestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the updated decoder manifest.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated decoder manifest.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class UpdateFleetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the fleet to update.
    member fleet_id : ::String, "fleetId", required: true

    # An updated description of the fleet.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateFleetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the updated fleet.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the updated fleet.
    member arn : ::String, "arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::UpdateMode, UpdateMode,
    {Overwrite, "Overwrite", ""},
    {Merge, "Merge", ""},
  )

  class UpdateModelManifestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vehicle model to update.
    member name : ::String, "name", required: true

    # A brief description of the vehicle model.
    member description : ::String, "description"

    # A list of `fullyQualifiedName` of nodes, which are a general
    # abstraction of signals, to add to the vehicle model.
    member nodes_to_add : ::Array(::String), "nodesToAdd"

    # A list of `fullyQualifiedName` of nodes, which are a general
    # abstraction of signals, to remove from the vehicle model.
    member nodes_to_remove : ::Array(::String), "nodesToRemove"

    # The state of the vehicle model. If the status is `ACTIVE`, the vehicle
    # model can't be edited. If the status is `DRAFT`, you can edit the
    # vehicle model.
    member status : (AWS::IoTFleetWise::ManifestStatus | ::String), "status", converter: AWS::IoTFleetWise::Converters::ManifestStatus

    define_shape_methods
  end

  class UpdateModelManifestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the updated vehicle model.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated vehicle model.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class UpdateSignalCatalogRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the signal catalog to update.
    member name : ::String, "name", required: true

    # A brief description of the signal catalog to update.
    member description : ::String, "description"

    # A list of information about nodes to add to the signal catalog.
    member nodes_to_add : ::Array(AWS::IoTFleetWise::Node::Type), "nodesToAdd", converter: AWS::IoTFleetWise::Node::JSONArrayConverter

    # A list of information about nodes to update in the signal catalog.
    member nodes_to_update : ::Array(AWS::IoTFleetWise::Node::Type), "nodesToUpdate", converter: AWS::IoTFleetWise::Node::JSONArrayConverter

    # A list of `fullyQualifiedName` of nodes to remove from the signal
    # catalog.
    member nodes_to_remove : ::Array(::String), "nodesToRemove"

    define_shape_methods
  end

  class UpdateSignalCatalogResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the updated signal catalog.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the updated signal catalog.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class UpdateStateTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the state template.
    member identifier : ::String, "identifier", required: true

    # A brief description of the state template.
    member description : ::String, "description"

    # Add signals from which data is collected as part of the state
    # template.
    member state_template_properties_to_add : ::Array(::String), "stateTemplatePropertiesToAdd"

    # Remove signals from which data is collected as part of the state
    # template.
    member state_template_properties_to_remove : ::Array(::String), "stateTemplatePropertiesToRemove"

    # A list of vehicle attributes to associate with the payload published
    # on the state template's MQTT topic. (See [Processing last known state
    # vehicle data using MQTT
    # messaging](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/process-visualize-data.html#process-last-known-state-vehicle-data)).
    # For example, if you add `Vehicle.Attributes.Make` and
    # `Vehicle.Attributes.Model` attributes, Amazon Web Services IoT
    # FleetWise will enrich the protobuf encoded payload with those
    # attributes in the `extraDimensions` field.
    #
    # Default: An empty array
    member data_extra_dimensions : ::Array(::String), "dataExtraDimensions"

    # A list of vehicle attributes to associate with user properties of the
    # messages published on the state template's MQTT topic. (See
    # [Processing last known state vehicle data using MQTT
    # messaging](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/process-visualize-data.html#process-last-known-state-vehicle-data)).
    # For example, if you add `Vehicle.Attributes.Make` and
    # `Vehicle.Attributes.Model` attributes, Amazon Web Services IoT
    # FleetWise will include these attributes as User Properties with the
    # MQTT message.
    member metadata_extra_dimensions : ::Array(::String), "metadataExtraDimensions"

    define_shape_methods
  end

  class UpdateStateTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the state template.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the state template.
    member arn : ::String, "arn"

    # The unique ID of the state template.
    member id : ::String, "id"

    define_shape_methods
  end

  # An HTTP error resulting from updating the description for a vehicle.
  class UpdateVehicleError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the vehicle with the error.
    member vehicle_name : ::String, "vehicleName"

    # The relevant HTTP error code (400+).
    member code : ::Int32, "code", default: 0

    # A message associated with the error.
    member message : ::String, "message"

    define_shape_methods
  end

  class UpdateVehicleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the vehicle to update.
    member vehicle_name : ::String, "vehicleName", required: true

    # The ARN of a vehicle model (model manifest) associated with the
    # vehicle.
    member model_manifest_arn : ::String, "modelManifestArn"

    # The ARN of the decoder manifest associated with this vehicle.
    member decoder_manifest_arn : ::String, "decoderManifestArn"

    # Static information about a vehicle in a key-value pair. For example:
    #
    # `"engineType"` : `"1.3 L R2"`
    member attributes : ::Hash(::String, ::String), "attributes"

    # The method the specified attributes will update the existing
    # attributes on the vehicle. Use`Overwite` to replace the vehicle
    # attributes with the specified attributes. Or use `Merge` to combine
    # all attributes.
    #
    # This is required if attributes are present in the input.
    member attribute_update_mode : (AWS::IoTFleetWise::UpdateMode | ::String), "attributeUpdateMode", converter: AWS::IoTFleetWise::Converters::UpdateMode

    # Associate state templates with the vehicle.
    member state_templates_to_add : ::Array(AWS::IoTFleetWise::StateTemplateAssociation), "stateTemplatesToAdd"

    # Remove state templates from the vehicle.
    member state_templates_to_remove : ::Array(::String), "stateTemplatesToRemove"

    # Change the `stateTemplateUpdateStrategy` of state templates already
    # associated with the vehicle.
    member state_templates_to_update : ::Array(AWS::IoTFleetWise::StateTemplateAssociation), "stateTemplatesToUpdate"

    define_shape_methods
  end

  # Information about the vehicle to update.
  #
  # **Important:**
  #
  # Access to certain Amazon Web Services IoT FleetWise features is
  # currently gated. For more information, see [Amazon Web Services Region
  # and feature
  # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
  # in the *Amazon Web Services IoT FleetWise Developer Guide*.
  class UpdateVehicleRequestItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the vehicle to update.
    member vehicle_name : ::String, "vehicleName", required: true

    # The ARN of the vehicle model (model manifest) associated with the
    # vehicle to update.
    member model_manifest_arn : ::String, "modelManifestArn"

    # The ARN of the signal decoder manifest associated with the vehicle to
    # update.
    member decoder_manifest_arn : ::String, "decoderManifestArn"

    # Static information about a vehicle in a key-value pair. For example:
    #
    # `"engineType"` : `"1.3 L R2"`
    member attributes : ::Hash(::String, ::String), "attributes"

    # The method the specified attributes will update the existing
    # attributes on the vehicle. Use`Overwite` to replace the vehicle
    # attributes with the specified attributes. Or use `Merge` to combine
    # all attributes.
    #
    # This is required if attributes are present in the input.
    member attribute_update_mode : (AWS::IoTFleetWise::UpdateMode | ::String), "attributeUpdateMode", converter: AWS::IoTFleetWise::Converters::UpdateMode

    # Associate additional state templates to track the state of the
    # vehicle. State templates determine which signal updates the vehicle
    # sends to the cloud.
    member state_templates_to_add : ::Array(AWS::IoTFleetWise::StateTemplateAssociation), "stateTemplatesToAdd"

    # Remove existing state template associations from the vehicle.
    member state_templates_to_remove : ::Array(::String), "stateTemplatesToRemove"

    # Change the `stateTemplateUpdateStrategy` of state templates already
    # associated with the vehicle.
    member state_templates_to_update : ::Array(AWS::IoTFleetWise::StateTemplateAssociation), "stateTemplatesToUpdate"

    define_shape_methods
  end

  class UpdateVehicleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the updated vehicle.
    member vehicle_name : ::String, "vehicleName"

    # The ARN of the updated vehicle.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # Information about the updated vehicle.
  class UpdateVehicleResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the updated vehicle.
    member vehicle_name : ::String, "vehicleName"

    # The Amazon Resource Name (ARN) of the updated vehicle.
    member arn : ::String, "arn"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The reason the input failed to satisfy the constraints specified by an
    # Amazon Web Services service.
    member reason : (AWS::IoTFleetWise::ValidationExceptionReason | ::String), "reason", converter: AWS::IoTFleetWise::Converters::ValidationExceptionReason

    # The list of fields that fail to satisfy the constraints specified by
    # an Amazon Web Services service.
    member field_list : ::Array(AWS::IoTFleetWise::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # A validation error due to mismatch between the expected data type,
  # length, or pattern of the parameter and the input.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter field with the validation error.
    member name : ::String, "name", required: true

    # **Required.**
    # A message about the validation error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::VehicleAssociationBehavior, VehicleAssociationBehavior,
    {CreateIotThing, "CreateIotThing", ""},
    {ValidateIotThingExists, "ValidateIotThingExists", ""},
  )

  # The vehicle middleware defined as a type of network interface. Examples
  # of vehicle middleware include `ROS2` and `SOME/IP`.
  class VehicleMiddleware
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vehicle middleware.
    member name : ::String, "name", required: true

    # **Required.**
    # The protocol name of the vehicle middleware.
    member protocol_name : (AWS::IoTFleetWise::VehicleMiddlewareProtocol | ::String), "protocolName", converter: AWS::IoTFleetWise::Converters::VehicleMiddlewareProtocol, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::VehicleMiddlewareProtocol, VehicleMiddlewareProtocol,
    {Ros2, "ROS_2", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTFleetWise::VehicleState, VehicleState,
    {Created, "CREATED", ""},
    {Ready, "READY", ""},
    {Healthy, "HEALTHY", ""},
    {Suspended, "SUSPENDED", ""},
    {Deleting, "DELETING", ""},
    {ReadyForCheckin, "READY_FOR_CHECKIN", ""},
  )

  # Information about a campaign associated with a vehicle.
  class VehicleStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a campaign.
    member campaign_name : ::String, "campaignName"

    # The unique ID of the vehicle.
    member vehicle_name : ::String, "vehicleName"

    # The status of a campaign, which can be one of the following:
    #
    # - `CREATED` - The campaign exists but is not yet approved.
    # - `READY` - The campaign is approved but has not been deployed to the
    #   vehicle. Data has not arrived at the vehicle yet.
    # - `HEALTHY` - The campaign is deployed to the vehicle.
    # - `SUSPENDED` - The campaign is suspended and data collection is
    #   paused.
    # - `DELETING` - The campaign is being removed from the vehicle.
    # - `READY_FOR_CHECKIN` - The campaign is approved and waiting for
    #   vehicle check-in before deployment.
    member status : (AWS::IoTFleetWise::VehicleState | ::String), "status", converter: AWS::IoTFleetWise::Converters::VehicleState

    define_shape_methods
  end

  # Information about a vehicle.
  #
  # To return this information about vehicles in your account, you can use
  # the API operation.
  class VehicleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the vehicle.
    member vehicle_name : ::String, "vehicleName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the vehicle.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ARN of a vehicle model (model manifest) associated with the
    # vehicle.
    member model_manifest_arn : ::String, "modelManifestArn", required: true

    # **Required.**
    # The ARN of a decoder manifest associated with the vehicle.
    member decoder_manifest_arn : ::String, "decoderManifestArn", required: true

    # **Required.**
    # The time the vehicle was created in seconds since epoch (January 1,
    # 1970 at midnight UTC time).
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the vehicle was last updated in seconds since epoch (January
    # 1, 1970 at midnight UTC time).
    member last_modification_time : ::Time, "lastModificationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Static information about a vehicle in a key-value pair. For example:
    #
    # `"engineType"` : `"1.3 L R2"`
    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods
  end
end
