require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ConnectCampaignsV2
  # Configuration for abandonment-rate-based dialer throttling.
  class AbandonmentRatePacingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member target_rate : ::Float64, "targetRate", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Event from which connectionThresholdSeconds is measured.
    member connection_start_point : (AWS::ConnectCampaignsV2::ConnectionStartPoint | ::String), "connectionStartPoint", converter: AWS::ConnectCampaignsV2::Converters::ConnectionStartPoint, required: true

    # **Required.**
    # Seconds after connectionStartPoint before a contact counts as
    # abandoned.
    member connection_threshold_seconds : ::Int32, "connectionThresholdSeconds", required: true

    # **Required.**
    # Rolling window over which abandonmentRate is computed.
    member evaluation_window : ::String, "evaluationWindow", required: true

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message", http: true
  end

  # Actions that can performed on a contact by an agent
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::AgentAction, AgentAction,
    {Discard, "DISCARD", ""},
  )

  # Agentless config
  class AgentlessConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Answering Machine Detection config
  class AnswerMachineDetectionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enable or disable answering machine detection
    member enable_answer_machine_detection : ::Bool, "enableAnswerMachineDetection", required: true

    # Enable or disable await answer machine prompt
    member await_answer_machine_prompt : ::Bool, "awaitAnswerMachinePrompt"

    define_shape_methods
  end

  # An Amazon Connect campaign.
  class Campaign
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member id : ::String, "id", required: true

    # **Required.**
    member arn : ::String, "arn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", required: true

    member channel_subtype_config : AWS::ConnectCampaignsV2::ChannelSubtypeConfig, "channelSubtypeConfig"

    member type_ : (AWS::ConnectCampaignsV2::ExternalCampaignType | ::String), "type", converter: AWS::ConnectCampaignsV2::Converters::ExternalCampaignType

    member source : AWS::ConnectCampaignsV2::Source::Type, "source", converter: AWS::ConnectCampaignsV2::Source

    member connect_campaign_flow_arn : ::String, "connectCampaignFlowArn"

    member schedule : AWS::ConnectCampaignsV2::Schedule, "schedule"

    member entry_limits_config : AWS::ConnectCampaignsV2::EntryLimitsConfig, "entryLimitsConfig"

    member communication_time_config : AWS::ConnectCampaignsV2::CommunicationTimeConfig, "communicationTimeConfig"

    member communication_limits_override : AWS::ConnectCampaignsV2::CommunicationLimitsConfig, "communicationLimitsOverride"

    # The timestamp of the most recent modification to the campaign or its
    # configuration. Null for campaigns created before this field was
    # introduced.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", connect_instance_id="
      @connect_instance_id.inspect(io)
      io << ", channel_subtype_config="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", connect_campaign_flow_arn="
      @connect_campaign_flow_arn.inspect(io)
      io << ", schedule="
      @schedule.inspect(io)
      io << ", entry_limits_config="
      @entry_limits_config.inspect(io)
      io << ", communication_time_config="
      @communication_time_config.inspect(io)
      io << ", communication_limits_override="
      @communication_limits_override.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Enumeration of the policies to enact on existing campaigns during
  # instance config deletion
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::CampaignDeletionPolicy, CampaignDeletionPolicy,
    {RetainAll, "RETAIN_ALL", ""},
    {DeleteAll, "DELETE_ALL", ""},
  )

  # Filter model by type
  class CampaignFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member instance_id_filter : AWS::ConnectCampaignsV2::InstanceIdFilter, "instanceIdFilter"

    define_shape_methods
  end

  # State of a campaign
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::CampaignState, CampaignState,
    {Initialized, "Initialized", "Campaign is in initialized state"},
    {Running, "Running", "Campaign is in running state"},
    {Paused, "Paused", "Campaign is in paused state"},
    {Stopped, "Stopped", "Campaign is in stopped state"},
    {Failed, "Failed", "Campaign is in failed state"},
    {Completed, "Completed", "Campaign is in completed state"},
  )

  # An Amazon Connect campaign summary.
  class CampaignSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member id : ::String, "id", required: true

    # **Required.**
    member arn : ::String, "arn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", required: true

    # **Required.**
    member channel_subtypes : ::Array((AWS::ConnectCampaignsV2::ChannelSubtype | ::String)), "channelSubtypes", converter: ::JSON::ArrayConverter(AWS::ConnectCampaignsV2::Converters::ChannelSubtype), required: true

    member type_ : (AWS::ConnectCampaignsV2::ExternalCampaignType | ::String), "type", converter: AWS::ConnectCampaignsV2::Converters::ExternalCampaignType

    member schedule : AWS::ConnectCampaignsV2::Schedule, "schedule"

    member entry_limits_config : AWS::ConnectCampaignsV2::EntryLimitsConfig, "entryLimitsConfig"

    member connect_campaign_flow_arn : ::String, "connectCampaignFlowArn"

    # The timestamp of the most recent modification to the campaign or its
    # configuration. Null for campaigns created before this field was
    # introduced.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Additional metadata related to the event trigger context
  class ChannelContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member web_notification_context : AWS::ConnectCampaignsV2::WebNotificationContext, "webNotificationContext"

    define_shape_methods
  end

  # The type of campaign channel subtype.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::ChannelSubtype, ChannelSubtype,
    {Telephony, "TELEPHONY", ""},
    {Sms, "SMS", ""},
    {Email, "EMAIL", ""},
    {Whatsapp, "WHATSAPP", ""},
  )

  # Campaign Channel Subtype config
  class ChannelSubtypeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member telephony : AWS::ConnectCampaignsV2::TelephonyChannelSubtypeConfig, "telephony"

    member sms : AWS::ConnectCampaignsV2::SmsChannelSubtypeConfig, "sms"

    member email : AWS::ConnectCampaignsV2::EmailChannelSubtypeConfig, "email"

    member whats_app : AWS::ConnectCampaignsV2::WhatsAppChannelSubtypeConfig, "whatsApp"

    member task : AWS::ConnectCampaignsV2::TaskChannelSubtypeConfig, "task"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " telephony="
      @telephony.inspect(io)
      io << ", sms="
      @sms.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", whats_app="
      @whats_app.inspect(io)
      io << ", task="
      @task.inspect(io)
      io << ">"
    end
  end

  # ChannelSubtypeParameters for an outbound request
  module ChannelSubtypeParameters
    module Readers
      define_variant_readers(
        {as_telephony, Variants::Telephony, AWS::ConnectCampaignsV2::TelephonyChannelSubtypeParameters},
        {as_sms, Variants::Sms, AWS::ConnectCampaignsV2::SmsChannelSubtypeParameters},
        {as_email, Variants::Email, AWS::ConnectCampaignsV2::EmailChannelSubtypeParameters},
        {as_whats_app, Variants::WhatsApp, AWS::ConnectCampaignsV2::WhatsAppChannelSubtypeParameters},
        {as_task, Variants::Task, AWS::ConnectCampaignsV2::TaskChannelSubtypeParameters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Telephony
        getter value : AWS::ConnectCampaignsV2::TelephonyChannelSubtypeParameters

        def initialize(@value : AWS::ConnectCampaignsV2::TelephonyChannelSubtypeParameters)
        end

        include Readers
        override_variant_reader(as_telephony, AWS::ConnectCampaignsV2::TelephonyChannelSubtypeParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::TelephonyChannelSubtypeParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Sms
        getter value : AWS::ConnectCampaignsV2::SmsChannelSubtypeParameters

        def initialize(@value : AWS::ConnectCampaignsV2::SmsChannelSubtypeParameters)
        end

        include Readers
        override_variant_reader(as_sms, AWS::ConnectCampaignsV2::SmsChannelSubtypeParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::SmsChannelSubtypeParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Email
        getter value : AWS::ConnectCampaignsV2::EmailChannelSubtypeParameters

        def initialize(@value : AWS::ConnectCampaignsV2::EmailChannelSubtypeParameters)
        end

        include Readers
        override_variant_reader(as_email, AWS::ConnectCampaignsV2::EmailChannelSubtypeParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::EmailChannelSubtypeParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class WhatsApp
        getter value : AWS::ConnectCampaignsV2::WhatsAppChannelSubtypeParameters

        def initialize(@value : AWS::ConnectCampaignsV2::WhatsAppChannelSubtypeParameters)
        end

        include Readers
        override_variant_reader(as_whats_app, AWS::ConnectCampaignsV2::WhatsAppChannelSubtypeParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::WhatsAppChannelSubtypeParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Task
        getter value : AWS::ConnectCampaignsV2::TaskChannelSubtypeParameters

        def initialize(@value : AWS::ConnectCampaignsV2::TaskChannelSubtypeParameters)
        end

        include Readers
        override_variant_reader(as_task, AWS::ConnectCampaignsV2::TaskChannelSubtypeParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::TaskChannelSubtypeParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Telephony | Variants::Sms | Variants::Email | Variants::WhatsApp | Variants::Task | Unknown

    define_variant_factories(
      {telephony, Telephony, AWS::ConnectCampaignsV2::TelephonyChannelSubtypeParameters},
      {sms, Sms, AWS::ConnectCampaignsV2::SmsChannelSubtypeParameters},
      {email, Email, AWS::ConnectCampaignsV2::EmailChannelSubtypeParameters},
      {whats_app, WhatsApp, AWS::ConnectCampaignsV2::WhatsAppChannelSubtypeParameters},
      {task, Task, AWS::ConnectCampaignsV2::TaskChannelSubtypeParameters},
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
                 when "telephony" then Variants::Telephony.new(pull)
                 when "sms"       then Variants::Sms.new(pull)
                 when "email"     then Variants::Email.new(pull)
                 when "whatsApp"  then Variants::WhatsApp.new(pull)
                 when "task"      then Variants::Task.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ChannelSubtypeParameters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ChannelSubtypeParameters",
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
              in Variants::Telephony then "telephony"
              in Variants::Sms       then "sms"
              in Variants::Email     then "email"
              in Variants::WhatsApp  then "whatsApp"
              in Variants::Task      then "task"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::ChannelSubtypeParameters::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::ChannelSubtypeParameters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::ChannelSubtypeParameters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::ChannelSubtypeParameters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::ChannelSubtypeParameters.to_json(__v, json) } }
        end
      end
    end
  end

  # Communication Limit
  class CommunicationLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Maximum number of contacts allowed for a given target within the given
    # frequency.
    member max_count_per_recipient : ::Int32, "maxCountPerRecipient", required: true

    # **Required.**
    # The number of days to consider with regards to this limit.
    member frequency : ::Int32, "frequency", required: true

    # **Required.**
    member unit : (AWS::ConnectCampaignsV2::CommunicationLimitTimeUnit | ::String), "unit", converter: AWS::ConnectCampaignsV2::Converters::CommunicationLimitTimeUnit, required: true

    define_shape_methods
  end

  # The communication limit time unit.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::CommunicationLimitTimeUnit, CommunicationLimitTimeUnit,
    {Day, "DAY", ""},
  )

  # Communication limits
  module CommunicationLimits
    module Readers
      define_variant_readers(
        {as_communication_limits_list, Variants::CommunicationLimitsList, ::Array(AWS::ConnectCampaignsV2::CommunicationLimit)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class CommunicationLimitsList
        getter value : ::Array(AWS::ConnectCampaignsV2::CommunicationLimit)

        def initialize(@value : ::Array(AWS::ConnectCampaignsV2::CommunicationLimit))
        end

        include Readers
        override_variant_reader(as_communication_limits_list, ::Array(AWS::ConnectCampaignsV2::CommunicationLimit))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ConnectCampaignsV2::CommunicationLimit
          pull.read_array { arr << AWS::ConnectCampaignsV2::CommunicationLimit.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CommunicationLimitsList | Unknown

    define_variant_factories(
      {communication_limits_list, CommunicationLimitsList, ::Array(AWS::ConnectCampaignsV2::CommunicationLimit)},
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
                 when "communicationLimitsList" then Variants::CommunicationLimitsList.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CommunicationLimits",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CommunicationLimits",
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
              in Variants::CommunicationLimitsList then "communicationLimitsList"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::CommunicationLimits::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::CommunicationLimits.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::CommunicationLimits.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::CommunicationLimits.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::CommunicationLimits.to_json(__v, json) } }
        end
      end
    end
  end

  # Communication limits config
  class CommunicationLimitsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member all_channel_subtypes : AWS::ConnectCampaignsV2::CommunicationLimits::Type, "allChannelSubtypes", converter: AWS::ConnectCampaignsV2::CommunicationLimits

    member instance_limits_handling : (AWS::ConnectCampaignsV2::InstanceLimitsHandling | ::String), "instanceLimitsHandling", converter: AWS::ConnectCampaignsV2::Converters::InstanceLimitsHandling

    define_shape_methods
  end

  # The type of campaign communication limits config.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::CommunicationLimitsConfigType, CommunicationLimitsConfigType,
    {AllChannelSubtypes, "ALL_CHANNEL_SUBTYPES", ""},
  )

  # Campaign communication time config
  class CommunicationTimeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member local_time_zone_config : AWS::ConnectCampaignsV2::LocalTimeZoneConfig, "localTimeZoneConfig", required: true

    member telephony : AWS::ConnectCampaignsV2::TimeWindow, "telephony"

    member sms : AWS::ConnectCampaignsV2::TimeWindow, "sms"

    member email : AWS::ConnectCampaignsV2::TimeWindow, "email"

    member whats_app : AWS::ConnectCampaignsV2::TimeWindow, "whatsApp"

    define_shape_methods
  end

  # The type of campaign communication time config
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::CommunicationTimeConfigType, CommunicationTimeConfigType,
    {Telephony, "TELEPHONY", ""},
    {Sms, "SMS", ""},
    {Email, "EMAIL", ""},
    {Whatsapp, "WHATSAPP", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message", http: true
  end

  # Reference point against which the connection threshold is measured.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::ConnectionStartPoint, ConnectionStartPoint,
    {ConnectedToSystem, "CONNECTED_TO_SYSTEM", "Threshold measured from when the contact connects to the telephony system."},
    {GreetingStart, "GREETING_START", "Threshold measured from when the customer-side greeting begins."},
    {GreetingEnd, "GREETING_END", "Threshold measured from when the customer-side greeting ends."},
  )

  # The request for CreateCampaign API.
  class CreateCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", required: true

    member channel_subtype_config : AWS::ConnectCampaignsV2::ChannelSubtypeConfig, "channelSubtypeConfig"

    member type_ : (AWS::ConnectCampaignsV2::ExternalCampaignType | ::String), "type", converter: AWS::ConnectCampaignsV2::Converters::ExternalCampaignType

    member source : AWS::ConnectCampaignsV2::Source::Type, "source", converter: AWS::ConnectCampaignsV2::Source

    member connect_campaign_flow_arn : ::String, "connectCampaignFlowArn"

    member schedule : AWS::ConnectCampaignsV2::Schedule, "schedule"

    member entry_limits_config : AWS::ConnectCampaignsV2::EntryLimitsConfig, "entryLimitsConfig"

    member communication_time_config : AWS::ConnectCampaignsV2::CommunicationTimeConfig, "communicationTimeConfig"

    member communication_limits_override : AWS::ConnectCampaignsV2::CommunicationLimitsConfig, "communicationLimitsOverride"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", connect_instance_id="
      @connect_instance_id.inspect(io)
      io << ", channel_subtype_config="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", connect_campaign_flow_arn="
      @connect_campaign_flow_arn.inspect(io)
      io << ", schedule="
      @schedule.inspect(io)
      io << ", entry_limits_config="
      @entry_limits_config.inspect(io)
      io << ", communication_time_config="
      @communication_time_config.inspect(io)
      io << ", communication_limits_override="
      @communication_limits_override.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The response for Create Campaign API
  class CreateCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member id : ::String, "id"

    member arn : ::String, "arn"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Customer Profiles integration config
  class CustomerProfilesIntegrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_arn : ::String, "domainArn", required: true

    # **Required.**
    member object_type_names : ::Hash((AWS::ConnectCampaignsV2::EventType | ::String), ::String), "objectTypeNames", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ConnectCampaignsV2::EventType, AWS::JSON::IdentityConverter(::String)), required: true

    define_shape_methods
  end

  # Customer Profiles integration identifier
  class CustomerProfilesIntegrationIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_arn : ::String, "domainArn", required: true

    define_shape_methods
  end

  # Customer Profiles integration summary
  class CustomerProfilesIntegrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member domain_arn : ::String, "domainArn", required: true

    # **Required.**
    member object_type_names : ::Hash((AWS::ConnectCampaignsV2::EventType | ::String), ::String), "objectTypeNames", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ConnectCampaignsV2::EventType, AWS::JSON::IdentityConverter(::String)), required: true

    define_shape_methods
  end

  # Day of week enum
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::DayOfWeek, DayOfWeek,
    {Monday, "MONDAY", ""},
    {Tuesday, "TUESDAY", ""},
    {Wednesday, "WEDNESDAY", ""},
    {Thursday, "THURSDAY", ""},
    {Friday, "FRIDAY", ""},
    {Saturday, "SATURDAY", ""},
    {Sunday, "SUNDAY", ""},
  )

  # The request for DeleteCampaignChannelSubtypeConfig API.
  class DeleteCampaignChannelSubtypeConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member channel_subtype : (AWS::ConnectCampaignsV2::ChannelSubtype | ::String), "channelSubtype", converter: AWS::ConnectCampaignsV2::Converters::ChannelSubtype, ignore_serialize: true, required: true, http: {location: :query, wire: "channelSubtype"}

    define_shape_methods
  end

  # The request for DeleteCampaignCommunicationLimits API.
  class DeleteCampaignCommunicationLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member config : (AWS::ConnectCampaignsV2::CommunicationLimitsConfigType | ::String), "config", converter: AWS::ConnectCampaignsV2::Converters::CommunicationLimitsConfigType, ignore_serialize: true, required: true, http: {location: :query, wire: "config"}

    define_shape_methods
  end

  # The request for DeleteCampaignCommunicationTime API.
  class DeleteCampaignCommunicationTimeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member config : (AWS::ConnectCampaignsV2::CommunicationTimeConfigType | ::String), "config", converter: AWS::ConnectCampaignsV2::Converters::CommunicationTimeConfigType, ignore_serialize: true, required: true, http: {location: :query, wire: "config"}

    define_shape_methods
  end

  # The request for DeleteCampaignEntryLimits API.
  class DeleteCampaignEntryLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # The request for DeleteCampaign API.
  class DeleteCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # The request for DeleteConnectInstanceConfig API.
  class DeleteConnectInstanceConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    member campaign_deletion_policy : (AWS::ConnectCampaignsV2::CampaignDeletionPolicy | ::String), "campaignDeletionPolicy", converter: AWS::ConnectCampaignsV2::Converters::CampaignDeletionPolicy, ignore_serialize: true, http: {location: :query, wire: "campaignDeletionPolicy"}

    define_shape_methods
  end

  # The request for DeleteConnectInstanceIntegration API.
  class DeleteConnectInstanceIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    # **Required.**
    member integration_identifier : AWS::ConnectCampaignsV2::IntegrationIdentifier::Type, "integrationIdentifier", converter: AWS::ConnectCampaignsV2::IntegrationIdentifier, required: true

    define_shape_methods
  end

  # The request for DeleteInstanceOnboardingJob API.
  class DeleteInstanceOnboardingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    define_shape_methods
  end

  # The request for DescribeCampaign API.
  class DescribeCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # The response for DescribeCampaign API.
  class DescribeCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member campaign : AWS::ConnectCampaignsV2::Campaign, "campaign"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " campaign="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Email Channel Subtype config
  class EmailChannelSubtypeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member outbound_mode : AWS::ConnectCampaignsV2::EmailOutboundMode::Type, "outboundMode", converter: AWS::ConnectCampaignsV2::EmailOutboundMode, required: true

    # **Required.**
    member default_outbound_config : AWS::ConnectCampaignsV2::EmailOutboundConfig, "defaultOutboundConfig", required: true

    member capacity : ::Float64, "capacity", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " outbound_mode="
      @outbound_mode.inspect(io)
      io << ", default_outbound_config="
      io << "[REDACTED]"
      io << ", capacity="
      @capacity.inspect(io)
      io << ">"
    end
  end

  # Parameters for the Email Channel Subtype
  class EmailChannelSubtypeParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member destination_email_address : ::String, "destinationEmailAddress", required: true

    # **Required.**
    member template_parameters : ::Hash(::String, ::String), "templateParameters", required: true

    member connect_source_email_address : ::String, "connectSourceEmailAddress"

    member template_arn : ::String, "templateArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination_email_address="
      io << "[REDACTED]"
      io << ", template_parameters="
      io << "[REDACTED]"
      io << ", connect_source_email_address="
      io << "[REDACTED]"
      io << ", template_arn="
      @template_arn.inspect(io)
      io << ">"
    end
  end

  # Default Email Outbound config
  class EmailOutboundConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_source_email_address : ::String, "connectSourceEmailAddress", required: true

    # **Required.**
    member wisdom_template_arn : ::String, "wisdomTemplateArn", required: true

    member source_email_address_display_name : ::String, "sourceEmailAddressDisplayName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connect_source_email_address="
      io << "[REDACTED]"
      io << ", wisdom_template_arn="
      @wisdom_template_arn.inspect(io)
      io << ", source_email_address_display_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Email Outbound Mode
  module EmailOutboundMode
    module Readers
      define_variant_readers(
        {as_agentless, Variants::Agentless, AWS::ConnectCampaignsV2::AgentlessConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Agentless
        getter value : AWS::ConnectCampaignsV2::AgentlessConfig

        def initialize(@value : AWS::ConnectCampaignsV2::AgentlessConfig)
        end

        include Readers
        override_variant_reader(as_agentless, AWS::ConnectCampaignsV2::AgentlessConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::AgentlessConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Agentless | Unknown

    define_variant_factories(
      {agentless, Agentless, AWS::ConnectCampaignsV2::AgentlessConfig},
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
                 when "agentless" then Variants::Agentless.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EmailOutboundMode",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EmailOutboundMode",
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
              in Variants::Agentless then "agentless"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::EmailOutboundMode::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::EmailOutboundMode.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::EmailOutboundMode.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::EmailOutboundMode.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::EmailOutboundMode.to_json(__v, json) } }
        end
      end
    end
  end

  # Encryption config for Connect Instance. Note that sensitive data will
  # always be encrypted. If disabled, service will perform encryption with
  # its own key. If enabled, a KMS key id needs to be provided and KMS
  # charges will apply. KMS is only type supported
  class EncryptionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member enabled : ::Bool, "enabled", default: false, required: true

    member encryption_type : (AWS::ConnectCampaignsV2::EncryptionType | ::String), "encryptionType", converter: AWS::ConnectCampaignsV2::Converters::EncryptionType

    member key_arn : ::String, "keyArn"

    define_shape_methods
  end

  # Server-side encryption type.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::EncryptionType, EncryptionType,
    {Kms, "KMS", ""},
  )

  # Campaign entry limits config
  class EntryLimitsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Maximum number of times a participant can enter the campaign. A value
    # of 0 indicates unlimited entries. Values of 1 or greater specify the
    # exact number of entries allowed.
    member max_entry_count : ::Int32, "maxEntryCount", required: true

    # **Required.**
    # Minimum time interval that must pass before a participant can enter
    # the campaign again.
    member min_entry_interval : ::String, "minEntryInterval", required: true

    define_shape_methods
  end

  # Event trigger of the campaign
  class EventTrigger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member customer_profiles_domain_arn : ::String, "customerProfilesDomainArn"

    define_shape_methods
  end

  # Event trigger context data
  class EventTriggerContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member source_event : ::String, "sourceEvent"

    member channel_context : AWS::ConnectCampaignsV2::ChannelContext, "channelContext"

    define_shape_methods
  end

  # Enumeration of Customer Profiles event type
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::EventType, EventType,
    {CampaignEmail, "Campaign-Email", ""},
    {CampaignSms, "Campaign-SMS", ""},
    {CampaignTelephony, "Campaign-Telephony", ""},
    {CampaignOrchestration, "Campaign-Orchestration", ""},
    {CampaignWhatsApp, "Campaign-WhatsApp", ""},
    {CampaignWebNotification, "Campaign-WebNotification", ""},
    {CampaignTask, "Campaign-Task", ""},
  )

  # The type of campaign externally exposed in APIs.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::ExternalCampaignType, ExternalCampaignType,
    {Managed, "MANAGED", ""},
    {Journey, "JOURNEY", ""},
  )

  # Failed response of campaign state
  class FailedCampaignStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member campaign_id : ::String, "campaignId"

    member failure_code : (AWS::ConnectCampaignsV2::GetCampaignStateBatchFailureCode | ::String), "failureCode", converter: AWS::ConnectCampaignsV2::Converters::GetCampaignStateBatchFailureCode

    define_shape_methods
  end

  # Failure details for a profile outbound request
  class FailedProfileOutboundRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_token : ::String, "clientToken"

    member id : ::String, "id"

    member failure_code : (AWS::ConnectCampaignsV2::ProfileOutboundRequestFailureCode | ::String), "failureCode", converter: AWS::ConnectCampaignsV2::Converters::ProfileOutboundRequestFailureCode

    define_shape_methods
  end

  # A failed request identified by the unique client token.
  class FailedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_token : ::String, "clientToken"

    member id : ::String, "id"

    member failure_code : (AWS::ConnectCampaignsV2::FailureCode | ::String), "failureCode", converter: AWS::ConnectCampaignsV2::Converters::FailureCode

    define_shape_methods
  end

  # A predefined code indicating the error that caused the failure.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::FailureCode, FailureCode,
    {InvalidInput, "InvalidInput", "The request failed to satisfy the constraints specified by the service"},
    {RequestThrottled, "RequestThrottled", "The request was throttled due to excessive usage"},
    {UnknownError, "UnknownError", "Unexpected error during processing of request"},
    {BufferLimitExceeded, "BufferLimitExceeded", "Request throttled due to large number of pending dial requests"},
  )

  # A predefined code indicating the error that caused the failure in
  # getting state of campaigns
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::GetCampaignStateBatchFailureCode, GetCampaignStateBatchFailureCode,
    {ResourceNotFound, "ResourceNotFound", "The specified resource was not found"},
    {UnknownError, "UnknownError", "Unexpected error during processing of request"},
  )

  # The request for GetCampaignStateBatch API.
  class GetCampaignStateBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member campaign_ids : ::Array(::String), "campaignIds", required: true

    define_shape_methods
  end

  # The response for GetCampaignStateBatch API.
  class GetCampaignStateBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member successful_requests : ::Array(AWS::ConnectCampaignsV2::SuccessfulCampaignStateResponse), "successfulRequests"

    member failed_requests : ::Array(AWS::ConnectCampaignsV2::FailedCampaignStateResponse), "failedRequests"

    define_shape_methods
  end

  # The request for GetCampaignState API.
  class GetCampaignStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # The response for GetCampaignState API.
  class GetCampaignStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member state : (AWS::ConnectCampaignsV2::CampaignState | ::String), "state", converter: AWS::ConnectCampaignsV2::Converters::CampaignState

    define_shape_methods
  end

  # The request for GetConnectInstanceConfig API.
  class GetConnectInstanceConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    define_shape_methods
  end

  # The response for GetConnectInstanceConfig API.
  class GetConnectInstanceConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member connect_instance_config : AWS::ConnectCampaignsV2::InstanceConfig, "connectInstanceConfig"

    define_shape_methods
  end

  # The request for GetInstanceCommunicationLimits API.
  class GetInstanceCommunicationLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    define_shape_methods
  end

  # The response for GetInstanceCommunicationLimits API.
  class GetInstanceCommunicationLimitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member communication_limits_config : AWS::ConnectCampaignsV2::InstanceCommunicationLimitsConfig, "communicationLimitsConfig"

    define_shape_methods
  end

  # The request for GetInstanceOnboardingJobStatus API.
  class GetInstanceOnboardingJobStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    define_shape_methods
  end

  # The response for GetInstanceOnboardingJobStatus API.
  class GetInstanceOnboardingJobStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member connect_instance_onboarding_job_status : AWS::ConnectCampaignsV2::InstanceOnboardingJobStatus, "connectInstanceOnboardingJobStatus"

    define_shape_methods
  end

  # Instance Communication limits config
  class InstanceCommunicationLimitsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member all_channel_subtypes : AWS::ConnectCampaignsV2::CommunicationLimits::Type, "allChannelSubtypes", converter: AWS::ConnectCampaignsV2::CommunicationLimits

    define_shape_methods
  end

  # Instance config object
  class InstanceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", required: true

    # **Required.**
    member service_linked_role_arn : ::String, "serviceLinkedRoleArn", required: true

    # **Required.**
    member encryption_config : AWS::ConnectCampaignsV2::EncryptionConfig, "encryptionConfig", required: true

    define_shape_methods
  end

  # Connect instance identifier filter
  class InstanceIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member value : ::String, "value", required: true

    # **Required.**
    member operator : (AWS::ConnectCampaignsV2::InstanceIdFilterOperator | ::String), "operator", converter: AWS::ConnectCampaignsV2::Converters::InstanceIdFilterOperator, required: true

    define_shape_methods
  end

  # Operators for Connect instance identifier filter
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::InstanceIdFilterOperator, InstanceIdFilterOperator,
    {Eq, "Eq", "Equals operator"},
  )

  # Instance limits handling
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::InstanceLimitsHandling, InstanceLimitsHandling,
    {OptIn, "OPT_IN", ""},
    {OptOut, "OPT_OUT", ""},
  )

  # Enumeration of the possible failure codes for instance onboarding job
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::InstanceOnboardingJobFailureCode, InstanceOnboardingJobFailureCode,
    {EventBridgeAccessDenied, "EVENT_BRIDGE_ACCESS_DENIED", ""},
    {EventBridgeManagedRuleLimitExceeded, "EVENT_BRIDGE_MANAGED_RULE_LIMIT_EXCEEDED", ""},
    {IamAccessDenied, "IAM_ACCESS_DENIED", ""},
    {KmsAccessDenied, "KMS_ACCESS_DENIED", ""},
    {KmsKeyNotFound, "KMS_KEY_NOT_FOUND", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
  )

  # Instance onboarding job status object
  class InstanceOnboardingJobStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", required: true

    # **Required.**
    member status : (AWS::ConnectCampaignsV2::InstanceOnboardingJobStatusCode | ::String), "status", converter: AWS::ConnectCampaignsV2::Converters::InstanceOnboardingJobStatusCode, required: true

    member failure_code : (AWS::ConnectCampaignsV2::InstanceOnboardingJobFailureCode | ::String), "failureCode", converter: AWS::ConnectCampaignsV2::Converters::InstanceOnboardingJobFailureCode

    define_shape_methods
  end

  # Enumeration of the possible states for instance onboarding job
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::InstanceOnboardingJobStatusCode, InstanceOnboardingJobStatusCode,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Integration config for Connect Instance
  module IntegrationConfig
    module Readers
      define_variant_readers(
        {as_customer_profiles, Variants::CustomerProfiles, AWS::ConnectCampaignsV2::CustomerProfilesIntegrationConfig},
        {as_q_connect, Variants::QConnect, AWS::ConnectCampaignsV2::QConnectIntegrationConfig},
        {as_lambda, Variants::Lambda, AWS::ConnectCampaignsV2::LambdaIntegrationConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class CustomerProfiles
        getter value : AWS::ConnectCampaignsV2::CustomerProfilesIntegrationConfig

        def initialize(@value : AWS::ConnectCampaignsV2::CustomerProfilesIntegrationConfig)
        end

        include Readers
        override_variant_reader(as_customer_profiles, AWS::ConnectCampaignsV2::CustomerProfilesIntegrationConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::CustomerProfilesIntegrationConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class QConnect
        getter value : AWS::ConnectCampaignsV2::QConnectIntegrationConfig

        def initialize(@value : AWS::ConnectCampaignsV2::QConnectIntegrationConfig)
        end

        include Readers
        override_variant_reader(as_q_connect, AWS::ConnectCampaignsV2::QConnectIntegrationConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::QConnectIntegrationConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Lambda
        getter value : AWS::ConnectCampaignsV2::LambdaIntegrationConfig

        def initialize(@value : AWS::ConnectCampaignsV2::LambdaIntegrationConfig)
        end

        include Readers
        override_variant_reader(as_lambda, AWS::ConnectCampaignsV2::LambdaIntegrationConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::LambdaIntegrationConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CustomerProfiles | Variants::QConnect | Variants::Lambda | Unknown

    define_variant_factories(
      {customer_profiles, CustomerProfiles, AWS::ConnectCampaignsV2::CustomerProfilesIntegrationConfig},
      {q_connect, QConnect, AWS::ConnectCampaignsV2::QConnectIntegrationConfig},
      {lambda, Lambda, AWS::ConnectCampaignsV2::LambdaIntegrationConfig},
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
                 when "customerProfiles" then Variants::CustomerProfiles.new(pull)
                 when "qConnect"         then Variants::QConnect.new(pull)
                 when "lambda"           then Variants::Lambda.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IntegrationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IntegrationConfig",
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
              in Variants::CustomerProfiles then "customerProfiles"
              in Variants::QConnect         then "qConnect"
              in Variants::Lambda           then "lambda"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::IntegrationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::IntegrationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::IntegrationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::IntegrationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::IntegrationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Integration identifier for Connect instance
  module IntegrationIdentifier
    module Readers
      define_variant_readers(
        {as_customer_profiles, Variants::CustomerProfiles, AWS::ConnectCampaignsV2::CustomerProfilesIntegrationIdentifier},
        {as_q_connect, Variants::QConnect, AWS::ConnectCampaignsV2::QConnectIntegrationIdentifier},
        {as_lambda, Variants::Lambda, AWS::ConnectCampaignsV2::LambdaIntegrationIdentifier},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class CustomerProfiles
        getter value : AWS::ConnectCampaignsV2::CustomerProfilesIntegrationIdentifier

        def initialize(@value : AWS::ConnectCampaignsV2::CustomerProfilesIntegrationIdentifier)
        end

        include Readers
        override_variant_reader(as_customer_profiles, AWS::ConnectCampaignsV2::CustomerProfilesIntegrationIdentifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::CustomerProfilesIntegrationIdentifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class QConnect
        getter value : AWS::ConnectCampaignsV2::QConnectIntegrationIdentifier

        def initialize(@value : AWS::ConnectCampaignsV2::QConnectIntegrationIdentifier)
        end

        include Readers
        override_variant_reader(as_q_connect, AWS::ConnectCampaignsV2::QConnectIntegrationIdentifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::QConnectIntegrationIdentifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Lambda
        getter value : AWS::ConnectCampaignsV2::LambdaIntegrationIdentifier

        def initialize(@value : AWS::ConnectCampaignsV2::LambdaIntegrationIdentifier)
        end

        include Readers
        override_variant_reader(as_lambda, AWS::ConnectCampaignsV2::LambdaIntegrationIdentifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::LambdaIntegrationIdentifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CustomerProfiles | Variants::QConnect | Variants::Lambda | Unknown

    define_variant_factories(
      {customer_profiles, CustomerProfiles, AWS::ConnectCampaignsV2::CustomerProfilesIntegrationIdentifier},
      {q_connect, QConnect, AWS::ConnectCampaignsV2::QConnectIntegrationIdentifier},
      {lambda, Lambda, AWS::ConnectCampaignsV2::LambdaIntegrationIdentifier},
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
                 when "customerProfiles" then Variants::CustomerProfiles.new(pull)
                 when "qConnect"         then Variants::QConnect.new(pull)
                 when "lambda"           then Variants::Lambda.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IntegrationIdentifier",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IntegrationIdentifier",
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
              in Variants::CustomerProfiles then "customerProfiles"
              in Variants::QConnect         then "qConnect"
              in Variants::Lambda           then "lambda"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::IntegrationIdentifier::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::IntegrationIdentifier.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::IntegrationIdentifier.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::IntegrationIdentifier.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::IntegrationIdentifier.to_json(__v, json) } }
        end
      end
    end
  end

  # Integration summary for Connect instance.
  module IntegrationSummary
    module Readers
      define_variant_readers(
        {as_customer_profiles, Variants::CustomerProfiles, AWS::ConnectCampaignsV2::CustomerProfilesIntegrationSummary},
        {as_q_connect, Variants::QConnect, AWS::ConnectCampaignsV2::QConnectIntegrationSummary},
        {as_lambda, Variants::Lambda, AWS::ConnectCampaignsV2::LambdaIntegrationSummary},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class CustomerProfiles
        getter value : AWS::ConnectCampaignsV2::CustomerProfilesIntegrationSummary

        def initialize(@value : AWS::ConnectCampaignsV2::CustomerProfilesIntegrationSummary)
        end

        include Readers
        override_variant_reader(as_customer_profiles, AWS::ConnectCampaignsV2::CustomerProfilesIntegrationSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::CustomerProfilesIntegrationSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class QConnect
        getter value : AWS::ConnectCampaignsV2::QConnectIntegrationSummary

        def initialize(@value : AWS::ConnectCampaignsV2::QConnectIntegrationSummary)
        end

        include Readers
        override_variant_reader(as_q_connect, AWS::ConnectCampaignsV2::QConnectIntegrationSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::QConnectIntegrationSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Lambda
        getter value : AWS::ConnectCampaignsV2::LambdaIntegrationSummary

        def initialize(@value : AWS::ConnectCampaignsV2::LambdaIntegrationSummary)
        end

        include Readers
        override_variant_reader(as_lambda, AWS::ConnectCampaignsV2::LambdaIntegrationSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::LambdaIntegrationSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CustomerProfiles | Variants::QConnect | Variants::Lambda | Unknown

    define_variant_factories(
      {customer_profiles, CustomerProfiles, AWS::ConnectCampaignsV2::CustomerProfilesIntegrationSummary},
      {q_connect, QConnect, AWS::ConnectCampaignsV2::QConnectIntegrationSummary},
      {lambda, Lambda, AWS::ConnectCampaignsV2::LambdaIntegrationSummary},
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
                 when "customerProfiles" then Variants::CustomerProfiles.new(pull)
                 when "qConnect"         then Variants::QConnect.new(pull)
                 when "lambda"           then Variants::Lambda.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IntegrationSummary",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IntegrationSummary",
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
              in Variants::CustomerProfiles then "customerProfiles"
              in Variants::QConnect         then "qConnect"
              in Variants::Lambda           then "lambda"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::IntegrationSummary::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::IntegrationSummary.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::IntegrationSummary.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::IntegrationSummary.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::IntegrationSummary.to_json(__v, json) } }
        end
      end
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # Request processing failed because of an error or failure with the
  # service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  struct InvalidCampaignStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::ConnectCampaignsV2::CampaignState | ::String), "state", converter: AWS::ConnectCampaignsV2::Converters::CampaignState

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the campaign.
  class InvalidCampaignStateException < ServiceError
    json_error InvalidCampaignStateExceptionPayload, message: message, message_key: "message", http: true
  end

  struct InvalidStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state.
  class InvalidStateException < ServiceError
    json_error InvalidStateExceptionPayload, message: message, message_key: "message", http: true
  end

  # Lambda integration config
  class LambdaIntegrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member function_arn : ::String, "functionArn", required: true

    define_shape_methods
  end

  # Lambda integration identifier
  class LambdaIntegrationIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member function_arn : ::String, "functionArn", required: true

    define_shape_methods
  end

  # Lambda integration summary
  class LambdaIntegrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member function_arn : ::String, "functionArn", required: true

    define_shape_methods
  end

  # The request for ListCampaigns API.
  class ListCampaignsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "maxResults"

    member next_token : ::String, "nextToken"

    member filters : AWS::ConnectCampaignsV2::CampaignFilters, "filters"

    define_shape_methods
  end

  # The response for ListCampaigns API.
  class ListCampaignsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "nextToken"

    member campaign_summary_list : ::Array(AWS::ConnectCampaignsV2::CampaignSummary), "campaignSummaryList"

    define_shape_methods
  end

  # The request for ListConnectInstanceIntegrations API.
  class ListConnectInstanceIntegrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # The response for ListConnectInstanceIntegrations API.
  class ListConnectInstanceIntegrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "nextToken"

    member integration_summary_list : ::Array(AWS::ConnectCampaignsV2::IntegrationSummary::Type), "integrationSummaryList", converter: AWS::ConnectCampaignsV2::IntegrationSummary::JSONArrayConverter

    define_shape_methods
  end

  # The request for ListTagsForResource API.
  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  # The request for ListTagsForResource API.
  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Local time zone config
  class LocalTimeZoneConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member default_time_zone : ::String, "defaultTimeZone"

    member local_time_zone_detection : ::Array((AWS::ConnectCampaignsV2::LocalTimeZoneDetectionType | ::String)), "localTimeZoneDetection", converter: ::JSON::ArrayConverter(AWS::ConnectCampaignsV2::Converters::LocalTimeZoneDetectionType)

    member local_time_zone_detection_scope : (AWS::ConnectCampaignsV2::LocalTimeZoneDetectionScope | ::String), "localTimeZoneDetectionScope", converter: AWS::ConnectCampaignsV2::Converters::LocalTimeZoneDetectionScope

    define_shape_methods
  end

  # Local TimeZone Detection scope.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::LocalTimeZoneDetectionScope, LocalTimeZoneDetectionScope,
    {PrimaryOnly, "PRIMARY_ONLY", ""},
    {AllAvailable, "ALL_AVAILABLE", ""},
  )

  # Local TimeZone Detection method.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::LocalTimeZoneDetectionType, LocalTimeZoneDetectionType,
    {ZipCode, "ZIP_CODE", ""},
    {AreaCode, "AREA_CODE", ""},
  )

  # Open Hours config
  module OpenHours
    module Readers
      define_variant_readers(
        {as_daily_hours, Variants::DailyHours, ::Hash((AWS::ConnectCampaignsV2::DayOfWeek | ::String), ::Array(AWS::ConnectCampaignsV2::TimeRange))},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class DailyHours
        getter value : ::Hash((AWS::ConnectCampaignsV2::DayOfWeek | ::String), ::Array(AWS::ConnectCampaignsV2::TimeRange))

        def initialize(@value : ::Hash((AWS::ConnectCampaignsV2::DayOfWeek | ::String), ::Array(AWS::ConnectCampaignsV2::TimeRange)))
        end

        include Readers
        override_variant_reader(as_daily_hours, ::Hash((AWS::ConnectCampaignsV2::DayOfWeek | ::String), ::Array(AWS::ConnectCampaignsV2::TimeRange)))

        def self.new(pull : ::JSON::PullParser)
          h = {} of (AWS::ConnectCampaignsV2::DayOfWeek | ::String) => ::Array(AWS::ConnectCampaignsV2::TimeRange)
          pull.read_object do |__key|
            h[__key] = ::Array(AWS::ConnectCampaignsV2::TimeRange).new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EnumKeyedHashConverter(::AWS::ConnectCampaignsV2::DayOfWeek, AWS::JSON::IdentityConverter(::Array(AWS::ConnectCampaignsV2::TimeRange))).to_json(value, json)
        end
      end
    end

    alias Type = Variants::DailyHours | Unknown

    define_variant_factories(
      {daily_hours, DailyHours, ::Hash((AWS::ConnectCampaignsV2::DayOfWeek | ::String), ::Array(AWS::ConnectCampaignsV2::TimeRange))},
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
                 when "dailyHours" then Variants::DailyHours.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OpenHours",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OpenHours",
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
              in Variants::DailyHours then "dailyHours"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::OpenHours::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::OpenHours.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::OpenHours.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::OpenHours.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::OpenHours.to_json(__v, json) } }
        end
      end
    end
  end

  # An outbound request for a campaign.
  class OutboundRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    member channel_subtype_parameters : AWS::ConnectCampaignsV2::ChannelSubtypeParameters::Type, "channelSubtypeParameters", converter: AWS::ConnectCampaignsV2::ChannelSubtypeParameters, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", expiration_time="
      @expiration_time.inspect(io)
      io << ", channel_subtype_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Pacing constraint the dialer may enforce.
  module PacingStrategy
    module Readers
      define_variant_readers(
        {as_abandonment_rate, Variants::AbandonmentRate, AWS::ConnectCampaignsV2::AbandonmentRatePacingConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class AbandonmentRate
        getter value : AWS::ConnectCampaignsV2::AbandonmentRatePacingConfig

        def initialize(@value : AWS::ConnectCampaignsV2::AbandonmentRatePacingConfig)
        end

        include Readers
        override_variant_reader(as_abandonment_rate, AWS::ConnectCampaignsV2::AbandonmentRatePacingConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::AbandonmentRatePacingConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AbandonmentRate | Unknown

    define_variant_factories(
      {abandonment_rate, AbandonmentRate, AWS::ConnectCampaignsV2::AbandonmentRatePacingConfig},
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
                 when "abandonmentRate" then Variants::AbandonmentRate.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PacingStrategy",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PacingStrategy",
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
              in Variants::AbandonmentRate then "abandonmentRate"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::PacingStrategy::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::PacingStrategy.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::PacingStrategy.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::PacingStrategy.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::PacingStrategy.to_json(__v, json) } }
        end
      end
    end
  end

  # The request for PauseCampaign API.
  class PauseCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # Predictive config
  class PredictiveConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member bandwidth_allocation : ::Float64, "bandwidthAllocation", converter: AWS::JSON::Float64Converter, required: true

    # Pacing strategies the dialer enforces simultaneously.
    member pacing_strategies : ::Array(AWS::ConnectCampaignsV2::PacingStrategy::Type), "pacingStrategies", converter: AWS::ConnectCampaignsV2::PacingStrategy::JSONArrayConverter

    define_shape_methods
  end

  # Preview config
  class PreviewConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member bandwidth_allocation : ::Float64, "bandwidthAllocation", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    member timeout_config : AWS::ConnectCampaignsV2::TimeoutConfig, "timeoutConfig", required: true

    member agent_actions : ::Array((AWS::ConnectCampaignsV2::AgentAction | ::String)), "agentActions", converter: ::JSON::ArrayConverter(AWS::ConnectCampaignsV2::Converters::AgentAction)

    define_shape_methods
  end

  # Information about a profile outbound request
  class ProfileOutboundRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    member profile_id : ::String, "profileId", required: true

    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::DateTimeStringConverter

    member event_trigger_context : AWS::ConnectCampaignsV2::EventTriggerContext, "eventTriggerContext"

    define_shape_methods
  end

  # Predefined code indicating the error that caused the failure
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::ProfileOutboundRequestFailureCode, ProfileOutboundRequestFailureCode,
    {UnknownError, "UnknownError", "Unexpected error during processing of request"},
    {ResourceNotFound, "ResourceNotFound", "The specified resource was not found"},
    {Conflict, "Conflict", "The specified resource conflicts with another resource"},
    {RequestThrottled, "RequestThrottled", "Request throttled due to large number of requests"},
    {InvalidInput, "InvalidInput", "The request failed to satisfy the constraints specified by the service"},
  )

  # Progressive config
  class ProgressiveConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member bandwidth_allocation : ::Float64, "bandwidthAllocation", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # The request for PutConnectInstanceIntegration API.
  class PutConnectInstanceIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    # **Required.**
    member integration_config : AWS::ConnectCampaignsV2::IntegrationConfig::Type, "integrationConfig", converter: AWS::ConnectCampaignsV2::IntegrationConfig, required: true

    define_shape_methods
  end

  # The request for PutInstanceCommunicationLimits API.
  class PutInstanceCommunicationLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    # **Required.**
    member communication_limits_config : AWS::ConnectCampaignsV2::InstanceCommunicationLimitsConfig, "communicationLimitsConfig", required: true

    define_shape_methods
  end

  # The request for PutOutboundRequestBatch API.
  class PutOutboundRequestBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member outbound_requests : ::Array(AWS::ConnectCampaignsV2::OutboundRequest), "outboundRequests", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", outbound_requests="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The response for PutOutboundRequestBatch API.
  class PutOutboundRequestBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member successful_requests : ::Array(AWS::ConnectCampaignsV2::SuccessfulRequest), "successfulRequests"

    member failed_requests : ::Array(AWS::ConnectCampaignsV2::FailedRequest), "failedRequests"

    define_shape_methods
  end

  # The request for PutProfileOutboundRequestBatch API
  class PutProfileOutboundRequestBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member profile_outbound_requests : ::Array(AWS::ConnectCampaignsV2::ProfileOutboundRequest), "profileOutboundRequests", required: true

    define_shape_methods
  end

  # The response for PutProfileOutboundRequestBatch API
  class PutProfileOutboundRequestBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member successful_requests : ::Array(AWS::ConnectCampaignsV2::SuccessfulProfileOutboundRequest), "successfulRequests"

    member failed_requests : ::Array(AWS::ConnectCampaignsV2::FailedProfileOutboundRequest), "failedRequests"

    define_shape_methods
  end

  # Q Connect integration config
  class QConnectIntegrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    define_shape_methods
  end

  # Q Connect integration identifier
  class QConnectIntegrationIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    define_shape_methods
  end

  # Q Connect integration summary
  class QConnectIntegrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    define_shape_methods
  end

  # Reference type
  ::AWS::Core.define_aws_enum(::AWS::ConnectCampaignsV2::ReferenceType, ReferenceType,
    {Url, "URL", ""},
    {Number, "NUMBER", ""},
    {String, "STRING", ""},
    {Date, "DATE", ""},
    {Email, "EMAIL", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message", http: true
  end

  # Restricted period
  class RestrictedPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member start_date : ::String, "startDate", required: true

    # **Required.**
    member end_date : ::String, "endDate", required: true

    member name : ::String, "name"

    define_shape_methods
  end

  # Restricted period config
  module RestrictedPeriods
    module Readers
      define_variant_readers(
        {as_restricted_period_list, Variants::RestrictedPeriodList, ::Array(AWS::ConnectCampaignsV2::RestrictedPeriod)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class RestrictedPeriodList
        getter value : ::Array(AWS::ConnectCampaignsV2::RestrictedPeriod)

        def initialize(@value : ::Array(AWS::ConnectCampaignsV2::RestrictedPeriod))
        end

        include Readers
        override_variant_reader(as_restricted_period_list, ::Array(AWS::ConnectCampaignsV2::RestrictedPeriod))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ConnectCampaignsV2::RestrictedPeriod
          pull.read_array { arr << AWS::ConnectCampaignsV2::RestrictedPeriod.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RestrictedPeriodList | Unknown

    define_variant_factories(
      {restricted_period_list, RestrictedPeriodList, ::Array(AWS::ConnectCampaignsV2::RestrictedPeriod)},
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
                 when "restrictedPeriodList" then Variants::RestrictedPeriodList.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RestrictedPeriods",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RestrictedPeriods",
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
              in Variants::RestrictedPeriodList then "restrictedPeriodList"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::RestrictedPeriods::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::RestrictedPeriods.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::RestrictedPeriods.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::RestrictedPeriods.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::RestrictedPeriods.to_json(__v, json) } }
        end
      end
    end
  end

  # The request for ResumeCampaign API.
  class ResumeCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # Campaign schedule
  class Schedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    member refresh_frequency : ::String, "refreshFrequency"

    define_shape_methods
  end

  # A segment attribute value. valueMap enables nested values such as
  # ContactExpiry.ExpiryDuration.
  class SegmentAttributeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string value.
    member value_string : ::String, "valueString"

    # An integer value, e.g. ContactExpiry.ExpiryDuration in minutes.
    member value_integer : ::Int32, "valueInteger"

    # A nested map of segment attribute values.
    member value_map : ::Hash(::String, AWS::ConnectCampaignsV2::SegmentAttributeValue), "valueMap"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # Request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message", http: true
  end

  # SMS Channel Subtype config
  class SmsChannelSubtypeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member outbound_mode : AWS::ConnectCampaignsV2::SmsOutboundMode::Type, "outboundMode", converter: AWS::ConnectCampaignsV2::SmsOutboundMode, required: true

    # **Required.**
    member default_outbound_config : AWS::ConnectCampaignsV2::SmsOutboundConfig, "defaultOutboundConfig", required: true

    member capacity : ::Float64, "capacity", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Parameters for the SMS Channel Subtype
  class SmsChannelSubtypeParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member destination_phone_number : ::String, "destinationPhoneNumber", required: true

    # **Required.**
    member template_parameters : ::Hash(::String, ::String), "templateParameters", required: true

    member connect_source_phone_number_arn : ::String, "connectSourcePhoneNumberArn"

    member template_arn : ::String, "templateArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination_phone_number="
      io << "[REDACTED]"
      io << ", template_parameters="
      io << "[REDACTED]"
      io << ", connect_source_phone_number_arn="
      @connect_source_phone_number_arn.inspect(io)
      io << ", template_arn="
      @template_arn.inspect(io)
      io << ">"
    end
  end

  # Default SMS Outbound config
  class SmsOutboundConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_source_phone_number_arn : ::String, "connectSourcePhoneNumberArn", required: true

    # **Required.**
    member wisdom_template_arn : ::String, "wisdomTemplateArn", required: true

    define_shape_methods
  end

  # SMS Outbound Mode
  module SmsOutboundMode
    module Readers
      define_variant_readers(
        {as_agentless, Variants::Agentless, AWS::ConnectCampaignsV2::AgentlessConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Agentless
        getter value : AWS::ConnectCampaignsV2::AgentlessConfig

        def initialize(@value : AWS::ConnectCampaignsV2::AgentlessConfig)
        end

        include Readers
        override_variant_reader(as_agentless, AWS::ConnectCampaignsV2::AgentlessConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::AgentlessConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Agentless | Unknown

    define_variant_factories(
      {agentless, Agentless, AWS::ConnectCampaignsV2::AgentlessConfig},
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
                 when "agentless" then Variants::Agentless.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SmsOutboundMode",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SmsOutboundMode",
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
              in Variants::Agentless then "agentless"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::SmsOutboundMode::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::SmsOutboundMode.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::SmsOutboundMode.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::SmsOutboundMode.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::SmsOutboundMode.to_json(__v, json) } }
        end
      end
    end
  end

  # Source of the campaign
  module Source
    module Readers
      define_variant_readers(
        {as_customer_profiles_segment_arn, Variants::CustomerProfilesSegmentArn, ::String},
        {as_event_trigger, Variants::EventTrigger, AWS::ConnectCampaignsV2::EventTrigger},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class CustomerProfilesSegmentArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_customer_profiles_segment_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class EventTrigger
        getter value : AWS::ConnectCampaignsV2::EventTrigger

        def initialize(@value : AWS::ConnectCampaignsV2::EventTrigger)
        end

        include Readers
        override_variant_reader(as_event_trigger, AWS::ConnectCampaignsV2::EventTrigger)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::EventTrigger.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CustomerProfilesSegmentArn | Variants::EventTrigger | Unknown

    define_variant_factories(
      {customer_profiles_segment_arn, CustomerProfilesSegmentArn, ::String},
      {event_trigger, EventTrigger, AWS::ConnectCampaignsV2::EventTrigger},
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
                 when "customerProfilesSegmentArn" then Variants::CustomerProfilesSegmentArn.new(pull)
                 when "eventTrigger"               then Variants::EventTrigger.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Source",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Source",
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
              in Variants::CustomerProfilesSegmentArn then "customerProfilesSegmentArn"
              in Variants::EventTrigger               then "eventTrigger"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::Source::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::Source.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::Source.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::Source.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::Source.to_json(__v, json) } }
        end
      end
    end
  end

  # The request for StartCampaign API.
  class StartCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # The request for StartInstanceOnboardingJob API.
  class StartInstanceOnboardingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_instance_id : ::String, "connectInstanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "connectInstanceId"}

    # **Required.**
    member encryption_config : AWS::ConnectCampaignsV2::EncryptionConfig, "encryptionConfig", required: true

    define_shape_methods
  end

  # The response for StartInstanceOnboardingJob API.
  class StartInstanceOnboardingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member connect_instance_onboarding_job_status : AWS::ConnectCampaignsV2::InstanceOnboardingJobStatus, "connectInstanceOnboardingJobStatus"

    define_shape_methods
  end

  # The request for StopCampaign API.
  class StopCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # Successful response of campaign state
  class SuccessfulCampaignStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member campaign_id : ::String, "campaignId"

    member state : (AWS::ConnectCampaignsV2::CampaignState | ::String), "state", converter: AWS::ConnectCampaignsV2::Converters::CampaignState

    define_shape_methods
  end

  # Success details for a profile outbound request
  class SuccessfulProfileOutboundRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_token : ::String, "clientToken"

    member id : ::String, "id"

    define_shape_methods
  end

  # A successful request identified by the unique client token.
  class SuccessfulRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member client_token : ::String, "clientToken"

    member id : ::String, "id"

    define_shape_methods
  end

  # The request for TagResource API.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # Task Channel Subtype config
  class TaskChannelSubtypeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member outbound_mode : AWS::ConnectCampaignsV2::TaskOutboundMode::Type, "outboundMode", converter: AWS::ConnectCampaignsV2::TaskOutboundMode, required: true

    # **Required.**
    member default_outbound_config : AWS::ConnectCampaignsV2::TaskOutboundConfig, "defaultOutboundConfig", required: true

    member capacity : ::Float64, "capacity", converter: AWS::JSON::Float64Converter

    member connect_queue_id : ::String, "connectQueueId"

    define_shape_methods
  end

  # Parameters for the Task Channel Subtype
  class TaskChannelSubtypeParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member task_name : ::String, "taskName", required: true

    member task_description : ::String, "taskDescription"

    member contact_flow_id : ::String, "contactFlowId"

    member quick_connect_id : ::String, "quickConnectId"

    member task_template_id : ::String, "taskTemplateId"

    member attributes : ::Hash(::String, ::String), "attributes"

    member references : ::Hash(::String, AWS::ConnectCampaignsV2::TaskReference), "references"

    member scheduled_time : ::Time, "scheduledTime", converter: AWS::JSON::DateTimeStringConverter

    member previous_contact_id : ::String, "previousContactId"

    member related_contact_id : ::String, "relatedContactId"

    member segment_attributes : ::Hash(::String, AWS::ConnectCampaignsV2::SegmentAttributeValue), "segmentAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_name="
      @task_name.inspect(io)
      io << ", task_description="
      @task_description.inspect(io)
      io << ", contact_flow_id="
      @contact_flow_id.inspect(io)
      io << ", quick_connect_id="
      @quick_connect_id.inspect(io)
      io << ", task_template_id="
      @task_template_id.inspect(io)
      io << ", attributes="
      io << "[REDACTED]"
      io << ", references="
      @references.inspect(io)
      io << ", scheduled_time="
      @scheduled_time.inspect(io)
      io << ", previous_contact_id="
      @previous_contact_id.inspect(io)
      io << ", related_contact_id="
      @related_contact_id.inspect(io)
      io << ", segment_attributes="
      @segment_attributes.inspect(io)
      io << ">"
    end
  end

  # Default Task Outbound config. At least one of contactFlowId or
  # taskTemplateId must be provided at task creation time; a contact flow is
  # not required when a task template is supplied.
  class TaskOutboundConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member contact_flow_id : ::String, "contactFlowId"

    member task_template_id : ::String, "taskTemplateId"

    define_shape_methods
  end

  # Task Outbound Mode
  module TaskOutboundMode
    module Readers
      define_variant_readers(
        {as_agentless, Variants::Agentless, AWS::ConnectCampaignsV2::AgentlessConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Agentless
        getter value : AWS::ConnectCampaignsV2::AgentlessConfig

        def initialize(@value : AWS::ConnectCampaignsV2::AgentlessConfig)
        end

        include Readers
        override_variant_reader(as_agentless, AWS::ConnectCampaignsV2::AgentlessConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::AgentlessConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Agentless | Unknown

    define_variant_factories(
      {agentless, Agentless, AWS::ConnectCampaignsV2::AgentlessConfig},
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
                 when "agentless" then Variants::Agentless.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TaskOutboundMode",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TaskOutboundMode",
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
              in Variants::Agentless then "agentless"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::TaskOutboundMode::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::TaskOutboundMode.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::TaskOutboundMode.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::TaskOutboundMode.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::TaskOutboundMode.to_json(__v, json) } }
        end
      end
    end
  end

  # A reference attached to a task
  class TaskReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member value : ::String, "value", required: true

    # **Required.**
    member type_ : (AWS::ConnectCampaignsV2::ReferenceType | ::String), "type", converter: AWS::ConnectCampaignsV2::Converters::ReferenceType, required: true

    define_shape_methods
  end

  # Telephony Channel Subtype config
  class TelephonyChannelSubtypeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member outbound_mode : AWS::ConnectCampaignsV2::TelephonyOutboundMode::Type, "outboundMode", converter: AWS::ConnectCampaignsV2::TelephonyOutboundMode, required: true

    # **Required.**
    member default_outbound_config : AWS::ConnectCampaignsV2::TelephonyOutboundConfig, "defaultOutboundConfig", required: true

    member capacity : ::Float64, "capacity", converter: AWS::JSON::Float64Converter

    member connect_queue_id : ::String, "connectQueueId"

    define_shape_methods
  end

  # Parameters for the Telephony Channel Subtype
  class TelephonyChannelSubtypeParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member destination_phone_number : ::String, "destinationPhoneNumber", required: true

    # **Required.**
    member attributes : ::Hash(::String, ::String), "attributes", required: true

    member connect_source_phone_number : ::String, "connectSourcePhoneNumber"

    member answer_machine_detection_config : AWS::ConnectCampaignsV2::AnswerMachineDetectionConfig, "answerMachineDetectionConfig"

    member ring_timeout : ::Int32, "ringTimeout"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination_phone_number="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ", connect_source_phone_number="
      @connect_source_phone_number.inspect(io)
      io << ", answer_machine_detection_config="
      @answer_machine_detection_config.inspect(io)
      io << ", ring_timeout="
      @ring_timeout.inspect(io)
      io << ">"
    end
  end

  # Default Telephony Outbound config
  class TelephonyOutboundConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_contact_flow_id : ::String, "connectContactFlowId", required: true

    member connect_source_phone_number : ::String, "connectSourcePhoneNumber"

    member answer_machine_detection_config : AWS::ConnectCampaignsV2::AnswerMachineDetectionConfig, "answerMachineDetectionConfig"

    member ring_timeout : ::Int32, "ringTimeout"

    define_shape_methods
  end

  # Telephony Outbound Mode
  module TelephonyOutboundMode
    module Readers
      define_variant_readers(
        {as_progressive, Variants::Progressive, AWS::ConnectCampaignsV2::ProgressiveConfig},
        {as_predictive, Variants::Predictive, AWS::ConnectCampaignsV2::PredictiveConfig},
        {as_agentless, Variants::Agentless, AWS::ConnectCampaignsV2::AgentlessConfig},
        {as_preview, Variants::Preview, AWS::ConnectCampaignsV2::PreviewConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Progressive
        getter value : AWS::ConnectCampaignsV2::ProgressiveConfig

        def initialize(@value : AWS::ConnectCampaignsV2::ProgressiveConfig)
        end

        include Readers
        override_variant_reader(as_progressive, AWS::ConnectCampaignsV2::ProgressiveConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::ProgressiveConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Predictive
        getter value : AWS::ConnectCampaignsV2::PredictiveConfig

        def initialize(@value : AWS::ConnectCampaignsV2::PredictiveConfig)
        end

        include Readers
        override_variant_reader(as_predictive, AWS::ConnectCampaignsV2::PredictiveConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::PredictiveConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Agentless
        getter value : AWS::ConnectCampaignsV2::AgentlessConfig

        def initialize(@value : AWS::ConnectCampaignsV2::AgentlessConfig)
        end

        include Readers
        override_variant_reader(as_agentless, AWS::ConnectCampaignsV2::AgentlessConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::AgentlessConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Preview
        getter value : AWS::ConnectCampaignsV2::PreviewConfig

        def initialize(@value : AWS::ConnectCampaignsV2::PreviewConfig)
        end

        include Readers
        override_variant_reader(as_preview, AWS::ConnectCampaignsV2::PreviewConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::PreviewConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Progressive | Variants::Predictive | Variants::Agentless | Variants::Preview | Unknown

    define_variant_factories(
      {progressive, Progressive, AWS::ConnectCampaignsV2::ProgressiveConfig},
      {predictive, Predictive, AWS::ConnectCampaignsV2::PredictiveConfig},
      {agentless, Agentless, AWS::ConnectCampaignsV2::AgentlessConfig},
      {preview, Preview, AWS::ConnectCampaignsV2::PreviewConfig},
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
                 when "progressive" then Variants::Progressive.new(pull)
                 when "predictive"  then Variants::Predictive.new(pull)
                 when "agentless"   then Variants::Agentless.new(pull)
                 when "preview"     then Variants::Preview.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TelephonyOutboundMode",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TelephonyOutboundMode",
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
              in Variants::Progressive then "progressive"
              in Variants::Predictive  then "predictive"
              in Variants::Agentless   then "agentless"
              in Variants::Preview     then "preview"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::TelephonyOutboundMode::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::TelephonyOutboundMode.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::TelephonyOutboundMode.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::TelephonyOutboundMode.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::TelephonyOutboundMode.to_json(__v, json) } }
        end
      end
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  # Time range in 24 hour format
  class TimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member start_time : ::String, "startTime", required: true

    # **Required.**
    member end_time : ::String, "endTime", required: true

    define_shape_methods
  end

  # Time window config
  class TimeWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member open_hours : AWS::ConnectCampaignsV2::OpenHours::Type, "openHours", converter: AWS::ConnectCampaignsV2::OpenHours, required: true

    member restricted_periods : AWS::ConnectCampaignsV2::RestrictedPeriods::Type, "restrictedPeriods", converter: AWS::ConnectCampaignsV2::RestrictedPeriods

    define_shape_methods
  end

  # Timeout Config for preview contacts.
  class TimeoutConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member duration_in_seconds : ::Int32, "durationInSeconds", required: true

    define_shape_methods
  end

  # The request for UntagResource API.
  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # The request for UpdateCampaignChannelSubtypeConfig API.
  class UpdateCampaignChannelSubtypeConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member channel_subtype_config : AWS::ConnectCampaignsV2::ChannelSubtypeConfig, "channelSubtypeConfig", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", channel_subtype_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request for UpdateCampaignCommunicationLimits API.
  class UpdateCampaignCommunicationLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member communication_limits_override : AWS::ConnectCampaignsV2::CommunicationLimitsConfig, "communicationLimitsOverride", required: true

    define_shape_methods
  end

  # The request for UpdateCampaignCommunicationTime API.
  class UpdateCampaignCommunicationTimeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member communication_time_config : AWS::ConnectCampaignsV2::CommunicationTimeConfig, "communicationTimeConfig", required: true

    define_shape_methods
  end

  # The request for UpdateCampaignEntryLimits API.
  class UpdateCampaignEntryLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member entry_limits_config : AWS::ConnectCampaignsV2::EntryLimitsConfig, "entryLimitsConfig", required: true

    define_shape_methods
  end

  # The request for UpdateCampaignFlowAssociation API.
  class UpdateCampaignFlowAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member connect_campaign_flow_arn : ::String, "connectCampaignFlowArn", required: true

    define_shape_methods
  end

  # The request for UpdateCampaignName API.
  class UpdateCampaignNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The request for UpdateCampaignSchedule API.
  class UpdateCampaignScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member schedule : AWS::ConnectCampaignsV2::Schedule, "schedule", required: true

    define_shape_methods
  end

  # The request for UpdateCampaignSource API.
  class UpdateCampaignSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member source : AWS::ConnectCampaignsV2::Source::Type, "source", converter: AWS::ConnectCampaignsV2::Source, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    member x_amz_error_type : ::String, "xAmzErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message", http: true
  end

  # Context metadata for the web notification type channel
  class WebNotificationContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member session_id : ::String, "sessionId"

    member browser_id : ::String, "browserId"

    define_shape_methods
  end

  # WhatsApp Channel Subtype config
  class WhatsAppChannelSubtypeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member outbound_mode : AWS::ConnectCampaignsV2::WhatsAppOutboundMode::Type, "outboundMode", converter: AWS::ConnectCampaignsV2::WhatsAppOutboundMode, required: true

    # **Required.**
    member default_outbound_config : AWS::ConnectCampaignsV2::WhatsAppOutboundConfig, "defaultOutboundConfig", required: true

    member capacity : ::Float64, "capacity", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Parameters for the WhatsApp Channel Subtype
  class WhatsAppChannelSubtypeParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member destination_phone_number : ::String, "destinationPhoneNumber", required: true

    # **Required.**
    member template_parameters : ::Hash(::String, ::String), "templateParameters", required: true

    member connect_source_phone_number_arn : ::String, "connectSourcePhoneNumberArn"

    member template_arn : ::String, "templateArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination_phone_number="
      io << "[REDACTED]"
      io << ", template_parameters="
      io << "[REDACTED]"
      io << ", connect_source_phone_number_arn="
      @connect_source_phone_number_arn.inspect(io)
      io << ", template_arn="
      @template_arn.inspect(io)
      io << ">"
    end
  end

  # Default WhatsApp Outbound config
  class WhatsAppOutboundConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member connect_source_phone_number_arn : ::String, "connectSourcePhoneNumberArn", required: true

    # **Required.**
    member wisdom_template_arn : ::String, "wisdomTemplateArn", required: true

    define_shape_methods
  end

  # WhatsApp Outbound Mode
  module WhatsAppOutboundMode
    module Readers
      define_variant_readers(
        {as_agentless, Variants::Agentless, AWS::ConnectCampaignsV2::AgentlessConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Agentless
        getter value : AWS::ConnectCampaignsV2::AgentlessConfig

        def initialize(@value : AWS::ConnectCampaignsV2::AgentlessConfig)
        end

        include Readers
        override_variant_reader(as_agentless, AWS::ConnectCampaignsV2::AgentlessConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCampaignsV2::AgentlessConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Agentless | Unknown

    define_variant_factories(
      {agentless, Agentless, AWS::ConnectCampaignsV2::AgentlessConfig},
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
                 when "agentless" then Variants::Agentless.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "WhatsAppOutboundMode",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "WhatsAppOutboundMode",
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
              in Variants::Agentless then "agentless"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCampaignsV2::WhatsAppOutboundMode::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCampaignsV2::WhatsAppOutboundMode.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCampaignsV2::WhatsAppOutboundMode.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCampaignsV2::WhatsAppOutboundMode.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCampaignsV2::WhatsAppOutboundMode.to_json(__v, json) } }
        end
      end
    end
  end
end
