require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SSMIncidents
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The action that starts at the beginning of an incident. The response plan
  # defines the action.
  module Action
    module Readers
      define_variant_readers(
        {as_ssm_automation, Variants::SsmAutomation, AWS::SSMIncidents::SsmAutomation},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Systems Manager automation document to start as the runbook at the
      # beginning of the incident.
      class SsmAutomation
        getter value : AWS::SSMIncidents::SsmAutomation

        def initialize(@value : AWS::SSMIncidents::SsmAutomation)
        end

        include Readers
        override_variant_reader(as_ssm_automation, AWS::SSMIncidents::SsmAutomation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSMIncidents::SsmAutomation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SsmAutomation | Unknown

    define_variant_factories(
      {ssm_automation, SsmAutomation, AWS::SSMIncidents::SsmAutomation},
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
                 when "ssmAutomation" then Variants::SsmAutomation.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Action",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Action",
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
              in Variants::SsmAutomation then "ssmAutomation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::Action::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::Action.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::Action.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::Action.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::Action.to_json(__v, json) } }
        end
      end
    end
  end

  # Defines the Amazon Web Services Region and KMS key to add to the
  # replication set.
  class AddRegionAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Region name to add to the replication set.
    member region_name : ::String, "regionName", required: true

    # The KMS key ID to use to encrypt your replication set.
    member sse_kms_key_id : ::String, "sseKmsKeyId"

    define_shape_methods
  end

  # Use the AttributeValueList to filter by string or integer values.
  module AttributeValueList
    module Readers
      define_variant_readers(
        {as_string_values, Variants::StringValues, ::Array(::String)},
        {as_integer_values, Variants::IntegerValues, ::Array(::Int32)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The list of string values that the filter matches.
      class StringValues
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_values, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The list of integer values that the filter matches.
      class IntegerValues
        getter value : ::Array(::Int32)

        def initialize(@value : ::Array(::Int32))
        end

        include Readers
        override_variant_reader(as_integer_values, ::Array(::Int32))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::Int32
          pull.read_array { arr << ::Int32.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StringValues | Variants::IntegerValues | Unknown

    define_variant_factories(
      {string_values, StringValues, ::Array(::String)},
      {integer_values, IntegerValues, ::Array(::Int32)},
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
                 when "stringValues"  then Variants::StringValues.new(pull)
                 when "integerValues" then Variants::IntegerValues.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AttributeValueList",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AttributeValueList",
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
              in Variants::StringValues  then "stringValues"
              in Variants::IntegerValues then "integerValues"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::AttributeValueList::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::AttributeValueList.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::AttributeValueList.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::AttributeValueList.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::AttributeValueList.to_json(__v, json) } }
        end
      end
    end
  end

  # The Systems Manager automation document process to start as the runbook at
  # the beginning of the incident.
  module AutomationExecution
    module Readers
      define_variant_readers(
        {as_ssm_execution_arn, Variants::SsmExecutionArn, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon Resource Name (ARN) of the automation process.
      class SsmExecutionArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_ssm_execution_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SsmExecutionArn | Unknown

    define_variant_factories(
      {ssm_execution_arn, SsmExecutionArn, ::String},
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
                 when "ssmExecutionArn" then Variants::SsmExecutionArn.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AutomationExecution",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AutomationExecution",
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
              in Variants::SsmExecutionArn then "ssmExecutionArn"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::AutomationExecution::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::AutomationExecution.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::AutomationExecution.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::AutomationExecution.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::AutomationExecution.to_json(__v, json) } }
        end
      end
    end
  end

  # Details about an error returned for a BatchGetIncidentFindings
  # operation.
  class BatchGetIncidentFindingsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of a specified finding for which an error was returned for a
    # `BatchGetIncidentFindings` operation.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # The code associated with an error that was returned for a
    # `BatchGetIncidentFindings` operation.
    member code : ::String, "code", required: true

    # **Required.**
    # The description for an error that was returned for a
    # `BatchGetIncidentFindings` operation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetIncidentFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident for which you want to
    # view finding details.
    member incident_record_arn : ::String, "incidentRecordArn", required: true

    # **Required.**
    # A list of IDs of findings for which you want to view details.
    member finding_ids : ::Array(::String), "findingIds", required: true

    define_shape_methods
  end

  class BatchGetIncidentFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the requested findings.
    member findings : ::Array(AWS::SSMIncidents::Finding), "findings", required: true

    # **Required.**
    # A list of errors encountered during the operation.
    member errors : ::Array(AWS::SSMIncidents::BatchGetIncidentFindingsError), "errors", required: true

    define_shape_methods
  end

  # The Chatbot chat channel used for collaboration during an incident.
  module ChatChannel
    module Readers
      define_variant_readers(
        {as_empty, Variants::Empty, AWS::SSMIncidents::EmptyChatChannel},
        {as_chatbot_sns, Variants::ChatbotSns, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Used to remove the chat channel from an incident record or response
      # plan.
      class Empty
        getter value : AWS::SSMIncidents::EmptyChatChannel

        def initialize(@value : AWS::SSMIncidents::EmptyChatChannel)
        end

        include Readers
        override_variant_reader(as_empty, AWS::SSMIncidents::EmptyChatChannel)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSMIncidents::EmptyChatChannel.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon SNS targets that Chatbot uses to notify the chat channel of
      # updates to an incident. You can also make updates to the incident
      # through the chat channel by using the Amazon SNS topics.
      class ChatbotSns
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_chatbot_sns, ::Array(::String))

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

    alias Type = Variants::Empty | Variants::ChatbotSns | Unknown

    define_variant_factories(
      {empty, Empty, AWS::SSMIncidents::EmptyChatChannel},
      {chatbot_sns, ChatbotSns, ::Array(::String)},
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
                 when "empty"      then Variants::Empty.new(pull)
                 when "chatbotSns" then Variants::ChatbotSns.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ChatChannel",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ChatChannel",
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
              in Variants::Empty      then "empty"
              in Variants::ChatbotSns then "chatbotSns"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::ChatChannel::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::ChatChannel.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::ChatChannel.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::ChatChannel.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::ChatChannel.to_json(__v, json) } }
        end
      end
    end
  end

  # Information about an CloudFormation stack creation or update that
  # occurred around the time of an incident and could be a potential cause
  # of the incident.
  class CloudFormationStackUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp for when the CloudFormation stack creation or update
    # began.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the CloudFormation stack involved in
    # the update.
    member stack_arn : ::String, "stackArn", required: true

    # The timestamp for when the CloudFormation stack creation or update
    # ended. Not reported for deployments that are still in progress.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about a CodeDeploy deployment that occurred around the time
  # of an incident and could be a possible cause of the incident.
  class CodeDeployDeployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp for when the CodeDeploy deployment began.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the CodeDeploy deployment group
    # associated with the deployment.
    member deployment_group_arn : ::String, "deploymentGroupArn", required: true

    # **Required.**
    # The ID of the CodeDeploy deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # The timestamp for when the CodeDeploy deployment ended. Not reported
    # for deployments that are still in progress.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A conditional statement with which to compare a value, after a timestamp,
  # before a timestamp, or equal to a string or integer. If multiple
  # conditions are specified, the conditionals become an `AND`ed statement. If
  # multiple values are specified for a conditional, the values are `OR`d.
  module Condition
    module Readers
      define_variant_readers(
        {as_before, Variants::Before, ::Time},
        {as_after, Variants::After, ::Time},
        {as_equals, Variants::Equals, AWS::SSMIncidents::AttributeValueList::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Before the specified timestamp
      class Before
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_before, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end
      end

      # After the specified timestamp.
      class After
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_after, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end
      end

      # The value is equal to the provided string or integer.
      class Equals
        getter value : AWS::SSMIncidents::AttributeValueList::Type

        def initialize(@value : AWS::SSMIncidents::AttributeValueList::Type)
        end

        include Readers
        override_variant_reader(as_equals, AWS::SSMIncidents::AttributeValueList::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSMIncidents::AttributeValueList.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::SSMIncidents::AttributeValueList.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Before | Variants::After | Variants::Equals | Unknown

    define_variant_factories(
      {before, Before, ::Time},
      {after, After, ::Time},
      {equals, Equals, AWS::SSMIncidents::AttributeValueList::Type},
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
                 when "before" then Variants::Before.new(pull)
                 when "after"  then Variants::After.new(pull)
                 when "equals" then Variants::Equals.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Condition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Condition",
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
              in Variants::Before then "before"
              in Variants::After  then "after"
              in Variants::Equals then "equals"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::Condition::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::Condition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::Condition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::Condition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::Condition.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The identifier of the requested resource
    member resource_identifier : ::String, "resourceIdentifier"

    # The resource type
    member resource_type : (AWS::SSMIncidents::ResourceType | ::String), "resourceType", converter: AWS::SSMIncidents::Converters::ResourceType

    # If present in the output, the operation can be retried after this time
    member retry_after : ::Time, "retryAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Updating or deleting a resource causes an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateReplicationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Regions that Incident Manager replicates your data to. You can
    # have up to three Regions in your replication set.
    member regions : ::Hash(::String, AWS::SSMIncidents::RegionMapInputValue), "regions", required: true

    # A token that ensures that the operation is called only once with the
    # specified details.
    member client_token : ::String, "clientToken"

    # A list of tags to add to the replication set.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateReplicationSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication set.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class CreateResponsePlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The short format name of the response plan. Can't include spaces.
    member name : ::String, "name", required: true

    # **Required.**
    # Details used to create an incident when using this response plan.
    member incident_template : AWS::SSMIncidents::IncidentTemplate, "incidentTemplate", required: true

    # A token ensuring that the operation is called only once with the
    # specified details.
    member client_token : ::String, "clientToken"

    # The long format of the response plan name. This field can contain
    # spaces.
    member display_name : ::String, "displayName"

    # The Chatbot chat channel used for collaboration during an incident.
    member chat_channel : AWS::SSMIncidents::ChatChannel::Type, "chatChannel", converter: AWS::SSMIncidents::ChatChannel

    # The Amazon Resource Name (ARN) for the contacts and escalation plans
    # that the response plan engages during an incident.
    member engagements : ::Array(::String), "engagements"

    # The actions that the response plan starts at the beginning of an
    # incident.
    member actions : ::Array(AWS::SSMIncidents::Action::Type), "actions", converter: AWS::SSMIncidents::Action::JSONArrayConverter

    # A list of tags that you are adding to the response plan.
    member tags : ::Hash(::String, ::String), "tags"

    # Information about third-party services integrated into the response
    # plan.
    member integrations : ::Array(AWS::SSMIncidents::Integration::Type), "integrations", converter: AWS::SSMIncidents::Integration::JSONArrayConverter

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateResponsePlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the response plan.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class CreateTimelineEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident record that the action
    # adds the incident to.
    member incident_record_arn : ::String, "incidentRecordArn", required: true

    # **Required.**
    # The timestamp for when the event occurred.
    member event_time : ::Time, "eventTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of event. You can create timeline events of type `Custom
    # Event` and `Note`.
    #
    # To make a Note-type event appear on the *Incident notes* panel in the
    # console, specify `eventType` as `Note`and enter the Amazon Resource
    # Name (ARN) of the incident as the value for `eventReference`.
    member event_type : ::String, "eventType", required: true

    # **Required.**
    # A short description of the event.
    member event_data : ::String, "eventData", required: true

    # A token that ensures that a client calls the action only once with the
    # specified details.
    member client_token : ::String, "clientToken"

    # Adds one or more references to the `TimelineEvent`. A reference is an
    # Amazon Web Services resource involved or associated with the incident.
    # To specify a reference, enter its Amazon Resource Name (ARN). You can
    # also specify a related item associated with a resource. For example,
    # to specify an Amazon DynamoDB (DynamoDB) table as a resource, use the
    # table's ARN. You can also specify an Amazon CloudWatch metric
    # associated with the DynamoDB table as a related item.
    member event_references : ::Array(AWS::SSMIncidents::EventReference::Type), "eventReferences", converter: AWS::SSMIncidents::EventReference::JSONArrayConverter

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTimelineEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the incident record that you added the event to.
    member incident_record_arn : ::String, "incidentRecordArn", required: true

    # **Required.**
    # The ID of the event for easy reference later.
    member event_id : ::String, "eventId", required: true

    define_shape_methods
  end

  class DeleteIncidentRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident record you are
    # deleting.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteIncidentRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Defines the information about the Amazon Web Services Region you're
  # deleting from your replication set.
  class DeleteRegionAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon Web Services Region you're deleting from the
    # replication set.
    member region_name : ::String, "regionName", required: true

    define_shape_methods
  end

  class DeleteReplicationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication set you're deleting.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods
  end

  class DeleteReplicationSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource you're deleting the
    # policy from.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The ID of the resource policy you're deleting.
    member policy_id : ::String, "policyId", required: true

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResponsePlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the response plan.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteResponsePlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTimelineEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident that includes the
    # timeline event.
    member incident_record_arn : ::String, "incidentRecordArn", required: true

    # **Required.**
    # The ID of the event to update. You can use `ListTimelineEvents` to
    # find an event's ID.
    member event_id : ::String, "eventId", required: true

    define_shape_methods
  end

  class DeleteTimelineEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The dynamic SSM parameter value.
  module DynamicSsmParameterValue
    module Readers
      define_variant_readers(
        {as_variable, Variants::Variable, (AWS::SSMIncidents::VariableType | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Variable dynamic parameters. A parameter value is determined when an
      # incident is created.
      class Variable
        getter value : (AWS::SSMIncidents::VariableType | ::String)

        def initialize(@value : (AWS::SSMIncidents::VariableType | ::String))
        end

        include Readers
        override_variant_reader(as_variable, (AWS::SSMIncidents::VariableType | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSMIncidents::Converters::VariableType.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::SSMIncidents::Converters::VariableType.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Variable | Unknown

    define_variant_factories(
      {variable, Variable, (AWS::SSMIncidents::VariableType | ::String)},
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
                 when "variable" then Variants::Variable.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DynamicSsmParameterValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DynamicSsmParameterValue",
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
              in Variants::Variable then "variable"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::DynamicSsmParameterValue::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::DynamicSsmParameterValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::DynamicSsmParameterValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::DynamicSsmParameterValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::DynamicSsmParameterValue.to_json(__v, json) } }
        end
      end
    end
  end

  # Used to remove the chat channel from an incident record or response
  # plan.
  class EmptyChatChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # An item referenced in a `TimelineEvent` that is involved in or somehow
  # associated with an incident. You can specify an Amazon Resource Name (ARN)
  # for an Amazon Web Services resource or a `RelatedItem` ID.
  module EventReference
    module Readers
      define_variant_readers(
        {as_resource, Variants::Resource, ::String},
        {as_related_item_id, Variants::RelatedItemId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon Resource Name (ARN) of an Amazon Web Services resource
      # referenced in a `TimelineEvent`.
      class Resource
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_resource, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ID of a `RelatedItem` referenced in a `TimelineEvent`.
      class RelatedItemId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_related_item_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Resource | Variants::RelatedItemId | Unknown

    define_variant_factories(
      {resource, Resource, ::String},
      {related_item_id, RelatedItemId, ::String},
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
                 when "resource"      then Variants::Resource.new(pull)
                 when "relatedItemId" then Variants::RelatedItemId.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EventReference",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EventReference",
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
              in Variants::Resource      then "resource"
              in Variants::RelatedItemId then "relatedItemId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::EventReference::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::EventReference.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::EventReference.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::EventReference.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::EventReference.to_json(__v, json) } }
        end
      end
    end
  end

  # Details about a timeline event during an incident.
  class EventSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident that the event happened
    # during.
    member incident_record_arn : ::String, "incidentRecordArn", required: true

    # **Required.**
    # The timeline event ID.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The timestamp for when the event occurred.
    member event_time : ::Time, "eventTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp for when the timeline event was last updated.
    member event_updated_time : ::Time, "eventUpdatedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of event. The timeline event must be `Custom Event` or
    # `Note`.
    member event_type : ::String, "eventType", required: true

    # A list of references in a `TimelineEvent`.
    member event_references : ::Array(AWS::SSMIncidents::EventReference::Type), "eventReferences", converter: AWS::SSMIncidents::EventReference::JSONArrayConverter

    define_shape_methods
  end

  # Filter the selection by using a condition.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key that you're filtering on.
    member key : ::String, "key", required: true

    # **Required.**
    # The condition accepts before or after a specified time, equal to a
    # string, or equal to an integer.
    member condition : AWS::SSMIncidents::Condition::Type, "condition", converter: AWS::SSMIncidents::Condition, required: true

    define_shape_methods
  end

  # Information about a specific CodeDeploy deployment or CloudFormation
  # stack creation or update that occurred around the time of a reported
  # incident. These activities can be investigated as a potential cause of
  # the incident.
  class Finding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID assigned to the finding.
    member id : ::String, "id", required: true

    # **Required.**
    # The timestamp for when a finding was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp for when the finding was most recently updated with
    # additional information.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Details about the finding.
    member details : AWS::SSMIncidents::FindingDetails::Type, "details", converter: AWS::SSMIncidents::FindingDetails

    define_shape_methods
  end

  # Extended textual information about the finding.
  module FindingDetails
    module Readers
      define_variant_readers(
        {as_code_deploy_deployment, Variants::CodeDeployDeployment, AWS::SSMIncidents::CodeDeployDeployment},
        {as_cloud_formation_stack_update, Variants::CloudFormationStackUpdate, AWS::SSMIncidents::CloudFormationStackUpdate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about the CodeDeploy deployment associated with the
      # finding.
      class CodeDeployDeployment
        getter value : AWS::SSMIncidents::CodeDeployDeployment

        def initialize(@value : AWS::SSMIncidents::CodeDeployDeployment)
        end

        include Readers
        override_variant_reader(as_code_deploy_deployment, AWS::SSMIncidents::CodeDeployDeployment)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSMIncidents::CodeDeployDeployment.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about the CloudFormation stack creation or update
      # associated with the finding.
      class CloudFormationStackUpdate
        getter value : AWS::SSMIncidents::CloudFormationStackUpdate

        def initialize(@value : AWS::SSMIncidents::CloudFormationStackUpdate)
        end

        include Readers
        override_variant_reader(as_cloud_formation_stack_update, AWS::SSMIncidents::CloudFormationStackUpdate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSMIncidents::CloudFormationStackUpdate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CodeDeployDeployment | Variants::CloudFormationStackUpdate | Unknown

    define_variant_factories(
      {code_deploy_deployment, CodeDeployDeployment, AWS::SSMIncidents::CodeDeployDeployment},
      {cloud_formation_stack_update, CloudFormationStackUpdate, AWS::SSMIncidents::CloudFormationStackUpdate},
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
                 when "codeDeployDeployment"      then Variants::CodeDeployDeployment.new(pull)
                 when "cloudFormationStackUpdate" then Variants::CloudFormationStackUpdate.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FindingDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FindingDetails",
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
              in Variants::CodeDeployDeployment      then "codeDeployDeployment"
              in Variants::CloudFormationStackUpdate then "cloudFormationStackUpdate"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::FindingDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::FindingDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::FindingDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::FindingDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::FindingDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Identifying information about the finding.
  class FindingSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the finding.
    member id : ::String, "id", required: true

    # **Required.**
    # The timestamp for when the finding was last updated.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class GetIncidentRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident record.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods
  end

  class GetIncidentRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details the structure of the incident record.
    member incident_record : AWS::SSMIncidents::IncidentRecord, "incidentRecord", required: true

    define_shape_methods
  end

  class GetReplicationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication set you want to
    # retrieve.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods
  end

  class GetReplicationSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the replication set.
    member replication_set : AWS::SSMIncidents::ReplicationSet, "replicationSet", required: true

    define_shape_methods
  end

  class GetResourcePoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the response plan with the attached
    # resource policy.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # The maximum number of resource policies to display for each page of
    # results.
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next set of items to return. (You
    # received this token from a previous call.)
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetResourcePoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the resource policy attached to the response plan.
    member resource_policies : ::Array(AWS::SSMIncidents::ResourcePolicy), "resourcePolicies", required: true

    # The pagination token to use when requesting the next set of items. If
    # there are no additional items to return, the string is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetResponsePlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the response plan.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods
  end

  class GetResponsePlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the response plan.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The short format name of the response plan. The name can't contain
    # spaces.
    member name : ::String, "name", required: true

    # **Required.**
    # Details used to create the incident when using this response plan.
    member incident_template : AWS::SSMIncidents::IncidentTemplate, "incidentTemplate", required: true

    # The long format name of the response plan. Can contain spaces.
    member display_name : ::String, "displayName"

    # The Chatbot chat channel used for collaboration during an incident.
    member chat_channel : AWS::SSMIncidents::ChatChannel::Type, "chatChannel", converter: AWS::SSMIncidents::ChatChannel

    # The Amazon Resource Name (ARN) for the contacts and escalation plans
    # that the response plan engages during an incident.
    member engagements : ::Array(::String), "engagements"

    # The actions that this response plan takes at the beginning of the
    # incident.
    member actions : ::Array(AWS::SSMIncidents::Action::Type), "actions", converter: AWS::SSMIncidents::Action::JSONArrayConverter

    # Information about third-party services integrated into the Incident
    # Manager response plan.
    member integrations : ::Array(AWS::SSMIncidents::Integration::Type), "integrations", converter: AWS::SSMIncidents::Integration::JSONArrayConverter

    define_shape_methods
  end

  class GetTimelineEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident that includes the
    # timeline event.
    member incident_record_arn : ::String, "incidentRecordArn", ignore_serialize: true, required: true, http: {location: :query, wire: "incidentRecordArn"}

    # **Required.**
    # The ID of the event. You can get an event's ID when you create it, or
    # by using `ListTimelineEvents`.
    member event_id : ::String, "eventId", ignore_serialize: true, required: true, http: {location: :query, wire: "eventId"}

    define_shape_methods
  end

  class GetTimelineEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the timeline event.
    member event : AWS::SSMIncidents::TimelineEvent, "event", required: true

    define_shape_methods
  end

  # The record of the incident that's created when an incident occurs.
  class IncidentRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident record.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The title of the incident.
    member title : ::String, "title", required: true

    # **Required.**
    # The current status of the incident.
    member status : (AWS::SSMIncidents::IncidentRecordStatus | ::String), "status", converter: AWS::SSMIncidents::Converters::IncidentRecordStatus, required: true

    # **Required.**
    # The impact of the incident on customers and applications.
    #
    # **Supported impact codes**
    #
    # - `1` - Critical
    # - `2` - High
    # - `3` - Medium
    # - `4` - Low
    # - `5` - No Impact
    member impact : ::Int32, "impact", required: true

    # **Required.**
    # The timestamp for when Incident Manager created the incident record.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp for when the incident was most recently modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Who modified the incident most recently.
    member last_modified_by : ::String, "lastModifiedBy", required: true

    # **Required.**
    # Details about the action that started the incident.
    member incident_record_source : AWS::SSMIncidents::IncidentRecordSource, "incidentRecordSource", required: true

    # **Required.**
    # The string Incident Manager uses to prevent duplicate incidents from
    # being created by the same incident in the same account.
    member dedupe_string : ::String, "dedupeString", required: true

    # The summary of the incident. The summary is a brief synopsis of what
    # occurred, what's currently happening, and context of the incident.
    member summary : ::String, "summary"

    # The timestamp for when the incident was resolved. This appears as a
    # timeline event.
    member resolved_time : ::Time, "resolvedTime", converter: AWS::JSON::EpochSecondsConverter

    # The runbook, or automation document, that's run at the beginning of
    # the incident.
    member automation_executions : ::Array(AWS::SSMIncidents::AutomationExecution::Type), "automationExecutions", converter: AWS::SSMIncidents::AutomationExecution::JSONArrayConverter

    # The chat channel used for collaboration during an incident.
    member chat_channel : AWS::SSMIncidents::ChatChannel::Type, "chatChannel", converter: AWS::SSMIncidents::ChatChannel

    # The Amazon SNS targets that are notified when updates are made to an
    # incident.
    member notification_targets : ::Array(AWS::SSMIncidents::NotificationTargetItem::Type), "notificationTargets", converter: AWS::SSMIncidents::NotificationTargetItem::JSONArrayConverter

    define_shape_methods
  end

  # Details about what created the incident record and when it was created.
  class IncidentRecordSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The principal that started the incident.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The service that started the incident. This can be manually created
    # from Incident Manager, automatically created using an Amazon
    # CloudWatch alarm, or Amazon EventBridge event.
    member source : ::String, "source", required: true

    # The service principal that assumed the role specified in `createdBy`.
    # If no service principal assumed the role this will be left blank.
    member invoked_by : ::String, "invokedBy"

    # The resource that caused the incident to be created.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMIncidents::IncidentRecordStatus, IncidentRecordStatus,
    {Open, "OPEN", ""},
    {Resolved, "RESOLVED", ""},
  )

  # Details describing an incident record.
  class IncidentRecordSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The title of the incident. This value is either provided by the
    # response plan or overwritten on creation.
    member title : ::String, "title", required: true

    # **Required.**
    # The current status of the incident.
    member status : (AWS::SSMIncidents::IncidentRecordStatus | ::String), "status", converter: AWS::SSMIncidents::Converters::IncidentRecordStatus, required: true

    # **Required.**
    # Defines the impact to customers and applications.
    member impact : ::Int32, "impact", required: true

    # **Required.**
    # The timestamp for when the incident was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # What caused Incident Manager to create the incident.
    member incident_record_source : AWS::SSMIncidents::IncidentRecordSource, "incidentRecordSource", required: true

    # The timestamp for when the incident was resolved.
    member resolved_time : ::Time, "resolvedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Basic details used in creating a response plan. The response plan is
  # then used to create an incident record.
  class IncidentTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The title of the incident.
    member title : ::String, "title", required: true

    # **Required.**
    # The impact of the incident on your customers and applications.
    #
    # **Supported impact codes**
    #
    # - `1` - Critical
    # - `2` - High
    # - `3` - Medium
    # - `4` - Low
    # - `5` - No Impact
    member impact : ::Int32, "impact", required: true

    # The summary of the incident. The summary is a brief synopsis of what
    # occurred, what's currently happening, and context.
    member summary : ::String, "summary"

    # The string Incident Manager uses to prevent the same root cause from
    # creating multiple incidents in the same account.
    #
    # A deduplication string is a term or phrase the system uses to check
    # for duplicate incidents. If you specify a deduplication string,
    # Incident Manager searches for open incidents that contain the same
    # string in the `dedupeString` field when it creates the incident. If a
    # duplicate is detected, Incident Manager deduplicates the newer
    # incident into the existing incident.
    #
    # **Note:**
    #
    # By default, Incident Manager automatically deduplicates multiple
    # incidents created by the same Amazon CloudWatch alarm or Amazon
    # EventBridge event. You don't have to enter your own deduplication
    # string to prevent duplication for these resource types.
    member dedupe_string : ::String, "dedupeString"

    # The Amazon SNS targets that are notified when updates are made to an
    # incident.
    member notification_targets : ::Array(AWS::SSMIncidents::NotificationTargetItem::Type), "notificationTargets", converter: AWS::SSMIncidents::NotificationTargetItem::JSONArrayConverter

    # Tags to assign to the template. When the `StartIncident` API action is
    # called, Incident Manager assigns the tags specified in the template to
    # the incident.
    member incident_tags : ::Hash(::String, ::String), "incidentTags"

    define_shape_methods
  end

  # Information about third-party services integrated into a response plan.
  module Integration
    module Readers
      define_variant_readers(
        {as_pager_duty_configuration, Variants::PagerDutyConfiguration, AWS::SSMIncidents::PagerDutyConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about the PagerDuty service where the response plan
      # creates an incident.
      class PagerDutyConfiguration
        getter value : AWS::SSMIncidents::PagerDutyConfiguration

        def initialize(@value : AWS::SSMIncidents::PagerDutyConfiguration)
        end

        include Readers
        override_variant_reader(as_pager_duty_configuration, AWS::SSMIncidents::PagerDutyConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSMIncidents::PagerDutyConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PagerDutyConfiguration | Unknown

    define_variant_factories(
      {pager_duty_configuration, PagerDutyConfiguration, AWS::SSMIncidents::PagerDutyConfiguration},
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
                 when "pagerDutyConfiguration" then Variants::PagerDutyConfiguration.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Integration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Integration",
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
              in Variants::PagerDutyConfiguration then "pagerDutyConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::Integration::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::Integration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::Integration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::Integration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::Integration.to_json(__v, json) } }
        end
      end
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Details and type of a related item.
  class ItemIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Details about the related item.
    member value : AWS::SSMIncidents::ItemValue::Type, "value", converter: AWS::SSMIncidents::ItemValue, required: true

    # **Required.**
    # The type of related item.
    member type_ : (AWS::SSMIncidents::ItemType | ::String), "type", converter: AWS::SSMIncidents::Converters::ItemType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMIncidents::ItemType, ItemType,
    {Analysis, "ANALYSIS", ""},
    {Incident, "INCIDENT", ""},
    {Metric, "METRIC", ""},
    {Parent, "PARENT", ""},
    {Attachment, "ATTACHMENT", ""},
    {Other, "OTHER", ""},
    {Automation, "AUTOMATION", ""},
    {InvolvedResource, "INVOLVED_RESOURCE", ""},
    {Task, "TASK", ""},
  )

  # Describes a related item.
  module ItemValue
    module Readers
      define_variant_readers(
        {as_arn, Variants::Arn, ::String},
        {as_url, Variants::Url, ::String},
        {as_metric_definition, Variants::MetricDefinition, ::String},
        {as_pager_duty_incident_detail, Variants::PagerDutyIncidentDetail, AWS::SSMIncidents::PagerDutyIncidentDetail},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon Resource Name (ARN) of the related item, if the related
      # item is an Amazon resource.
      class Arn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The URL, if the related item is a non-Amazon Web Services resource.
      class Url
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_url, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The metric definition, if the related item is a metric in Amazon
      # CloudWatch.
      class MetricDefinition
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_metric_definition, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about an incident that is associated with a PagerDuty
      # incident.
      class PagerDutyIncidentDetail
        getter value : AWS::SSMIncidents::PagerDutyIncidentDetail

        def initialize(@value : AWS::SSMIncidents::PagerDutyIncidentDetail)
        end

        include Readers
        override_variant_reader(as_pager_duty_incident_detail, AWS::SSMIncidents::PagerDutyIncidentDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSMIncidents::PagerDutyIncidentDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Arn | Variants::Url | Variants::MetricDefinition | Variants::PagerDutyIncidentDetail | Unknown

    define_variant_factories(
      {arn, Arn, ::String},
      {url, Url, ::String},
      {metric_definition, MetricDefinition, ::String},
      {pager_duty_incident_detail, PagerDutyIncidentDetail, AWS::SSMIncidents::PagerDutyIncidentDetail},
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
                 when "arn"                     then Variants::Arn.new(pull)
                 when "url"                     then Variants::Url.new(pull)
                 when "metricDefinition"        then Variants::MetricDefinition.new(pull)
                 when "pagerDutyIncidentDetail" then Variants::PagerDutyIncidentDetail.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ItemValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ItemValue",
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
              in Variants::Arn                     then "arn"
              in Variants::Url                     then "url"
              in Variants::MetricDefinition        then "metricDefinition"
              in Variants::PagerDutyIncidentDetail then "pagerDutyIncidentDetail"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::ItemValue::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::ItemValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::ItemValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::ItemValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::ItemValue.to_json(__v, json) } }
        end
      end
    end
  end

  class ListIncidentFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident for which you want to
    # view associated findings.
    member incident_record_arn : ::String, "incidentRecordArn", required: true

    # The maximum number of findings to retrieve per call.
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next set of items to return. (You
    # received this token from a previous call.)
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIncidentFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of findings that represent deployments that might be the
    # potential cause of the incident.
    member findings : ::Array(AWS::SSMIncidents::FindingSummary), "findings", required: true

    # The pagination token to use when requesting the next set of items. If
    # there are no additional items to return, the string is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIncidentRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the list of incident records you want to search through. You
    # can filter on the following keys:
    #
    # - `creationTime`
    # - `impact`
    # - `status`
    # - `createdBy`
    #
    # Note the following when when you use Filters:
    #
    # - If you don't specify a Filter, the response includes all incident
    #   records.
    # - If you specify more than one filter in a single request, the
    #   response returns incident records that match all filters.
    # - If you specify a filter with more than one value, the response
    #   returns incident records that match any of the values provided.
    member filters : ::Array(AWS::SSMIncidents::Filter), "filters"

    # The maximum number of results per page.
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next set of items to return. (You
    # received this token from a previous call.)
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIncidentRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of each listed incident record.
    member incident_record_summaries : ::Array(AWS::SSMIncidents::IncidentRecordSummary), "incidentRecordSummaries", required: true

    # The pagination token to use when requesting the next set of items. If
    # there are no additional items to return, the string is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRelatedItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident record containing the
    # listed related items.
    member incident_record_arn : ::String, "incidentRecordArn", required: true

    # The maximum number of related items per page.
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next set of items to return. (You
    # received this token from a previous call.)
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRelatedItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about each related item.
    member related_items : ::Array(AWS::SSMIncidents::RelatedItem), "relatedItems", required: true

    # The pagination token to use when requesting the next set of items. If
    # there are no additional items to return, the string is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReplicationSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results per page.
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next set of items to return. (You
    # received this token from a previous call.)
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReplicationSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the list replication set.
    member replication_set_arns : ::Array(::String), "replicationSetArns", required: true

    # The pagination token to use when requesting the next set of items. If
    # there are no additional items to return, the string is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResponsePlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of response plans per page.
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next set of items to return. (You
    # received this token from a previous call.)
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResponsePlansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of each response plan.
    member response_plan_summaries : ::Array(AWS::SSMIncidents::ResponsePlanSummary), "responsePlanSummaries", required: true

    # The pagination token to use when requesting the next set of items. If
    # there are no additional items to return, the string is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the response plan or incident.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of tags for the response plan or incident.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class ListTimelineEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident that includes the
    # timeline event.
    member incident_record_arn : ::String, "incidentRecordArn", required: true

    # Filters the timeline events based on the provided conditional values.
    # You can filter timeline events with the following keys:
    #
    # - `eventReference`
    # - `eventTime`
    # - `eventType`
    #
    # Note the following when deciding how to use Filters:
    #
    # - If you don't specify a Filter, the response includes all timeline
    #   events.
    # - If you specify more than one filter in a single request, the
    #   response returns timeline events that match all filters.
    # - If you specify a filter with more than one value, the response
    #   returns timeline events that match any of the values provided.
    member filters : ::Array(AWS::SSMIncidents::Filter), "filters"

    # Sort timeline events by the specified key value pair.
    member sort_by : (AWS::SSMIncidents::TimelineEventSort | ::String), "sortBy", converter: AWS::SSMIncidents::Converters::TimelineEventSort

    # Sorts the order of timeline events by the value specified in the
    # `sortBy` field.
    member sort_order : (AWS::SSMIncidents::SortOrder | ::String), "sortOrder", converter: AWS::SSMIncidents::Converters::SortOrder

    # The maximum number of results per page.
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next set of items to return. (You
    # received this token from a previous call.)
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTimelineEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about each event that occurred during the incident.
    member event_summaries : ::Array(AWS::SSMIncidents::EventSummary), "eventSummaries", required: true

    # The pagination token to use when requesting the next set of items. If
    # there are no additional items to return, the string is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The SNS targets that are notified when updates are made to an incident.
  module NotificationTargetItem
    module Readers
      define_variant_readers(
        {as_sns_topic_arn, Variants::SnsTopicArn, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon Resource Name (ARN) of the SNS topic.
      class SnsTopicArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_sns_topic_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SnsTopicArn | Unknown

    define_variant_factories(
      {sns_topic_arn, SnsTopicArn, ::String},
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
                 when "snsTopicArn" then Variants::SnsTopicArn.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NotificationTargetItem",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NotificationTargetItem",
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
              in Variants::SnsTopicArn then "snsTopicArn"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::NotificationTargetItem::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::NotificationTargetItem.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::NotificationTargetItem.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::NotificationTargetItem.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::NotificationTargetItem.to_json(__v, json) } }
        end
      end
    end
  end

  # Details about the PagerDuty configuration for a response plan.
  class PagerDutyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the PagerDuty configuration.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the Amazon Web Services Secrets Manager secret that stores
    # your PagerDuty key, either a General Access REST API Key or User Token
    # REST API Key, and other user credentials.
    member secret_id : ::String, "secretId", required: true

    # **Required.**
    # Details about the PagerDuty service associated with the configuration.
    member pager_duty_incident_configuration : AWS::SSMIncidents::PagerDutyIncidentConfiguration, "pagerDutyIncidentConfiguration", required: true

    define_shape_methods
  end

  # Details about the PagerDuty service where the response plan creates an
  # incident.
  class PagerDutyIncidentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the PagerDuty service that the response plan associates with
    # an incident when it launches.
    member service_id : ::String, "serviceId", required: true

    define_shape_methods
  end

  # Details about the PagerDuty incident associated with an incident created
  # by an Incident Manager response plan.
  class PagerDutyIncidentDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the incident associated with the PagerDuty service for the
    # response plan.
    member id : ::String, "id", required: true

    # Indicates whether to resolve the PagerDuty incident when you resolve
    # the associated Incident Manager incident.
    member auto_resolve : ::Bool, "autoResolve"

    # The ID of the Amazon Web Services Secrets Manager secret that stores
    # your PagerDuty key, either a General Access REST API Key or User Token
    # REST API Key, and other user credentials.
    member secret_id : ::String, "secretId"

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the response plan to add the
    # resource policy to.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # Details of the resource policy.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the resource policy.
    member policy_id : ::String, "policyId", required: true

    define_shape_methods
  end

  # Information about a Amazon Web Services Region in your replication set.
  class RegionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the Amazon Web Services Region in the replication set.
    member status : (AWS::SSMIncidents::RegionStatus | ::String), "status", converter: AWS::SSMIncidents::Converters::RegionStatus, required: true

    # **Required.**
    # The timestamp for when Incident Manager updated the status of the
    # Amazon Web Services Region.
    member status_update_date_time : ::Time, "statusUpdateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ID of the KMS key used to encrypt the data in this Amazon Web
    # Services Region.
    member sse_kms_key_id : ::String, "sseKmsKeyId"

    # Information displayed about the status of the Amazon Web Services
    # Region.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  # The mapping between a Amazon Web Services Region and the key that's used
  # to encrypt the data.
  class RegionMapInputValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The KMS key used to encrypt the data in your replication set.
    member sse_kms_key_id : ::String, "sseKmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMIncidents::RegionStatus, RegionStatus,
    {Active, "ACTIVE", "All operations have completed successfully and the region is ready to use"},
    {Creating, "CREATING", "The region is in the process of being created."},
    {Deleting, "DELETING", "The region is in the process of being deleted."},
    {Failed, "FAILED", "The region is not healthy and we cannot automatically fix it."},
  )

  # Resources that responders use to triage and mitigate the incident.
  class RelatedItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Details about the related item.
    member identifier : AWS::SSMIncidents::ItemIdentifier, "identifier", required: true

    # The title of the related item.
    member title : ::String, "title"

    # A unique ID for a `RelatedItem`.
    #
    # **Important:**
    #
    # Don't specify this parameter when you add a `RelatedItem` by using the
    # UpdateRelatedItems API action.
    member generated_id : ::String, "generatedId"

    define_shape_methods
  end

  # Details about the related item you're adding.
  module RelatedItemsUpdate
    module Readers
      define_variant_readers(
        {as_item_to_add, Variants::ItemToAdd, AWS::SSMIncidents::RelatedItem},
        {as_item_to_remove, Variants::ItemToRemove, AWS::SSMIncidents::ItemIdentifier},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details about the related item you're adding.
      class ItemToAdd
        getter value : AWS::SSMIncidents::RelatedItem

        def initialize(@value : AWS::SSMIncidents::RelatedItem)
        end

        include Readers
        override_variant_reader(as_item_to_add, AWS::SSMIncidents::RelatedItem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSMIncidents::RelatedItem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about the related item you're deleting.
      class ItemToRemove
        getter value : AWS::SSMIncidents::ItemIdentifier

        def initialize(@value : AWS::SSMIncidents::ItemIdentifier)
        end

        include Readers
        override_variant_reader(as_item_to_remove, AWS::SSMIncidents::ItemIdentifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSMIncidents::ItemIdentifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ItemToAdd | Variants::ItemToRemove | Unknown

    define_variant_factories(
      {item_to_add, ItemToAdd, AWS::SSMIncidents::RelatedItem},
      {item_to_remove, ItemToRemove, AWS::SSMIncidents::ItemIdentifier},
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
                 when "itemToAdd"    then Variants::ItemToAdd.new(pull)
                 when "itemToRemove" then Variants::ItemToRemove.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RelatedItemsUpdate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RelatedItemsUpdate",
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
              in Variants::ItemToAdd    then "itemToAdd"
              in Variants::ItemToRemove then "itemToRemove"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::RelatedItemsUpdate::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::RelatedItemsUpdate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::RelatedItemsUpdate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::RelatedItemsUpdate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::RelatedItemsUpdate.to_json(__v, json) } }
        end
      end
    end
  end

  # The set of Amazon Web Services Region that your Incident Manager data
  # will be replicated to and the KMS key used to encrypt the data.
  class ReplicationSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The map between each Amazon Web Services Region in your replication
    # set and the KMS key that's used to encrypt the data in that Region.
    member region_map : ::Hash(::String, AWS::SSMIncidents::RegionInfo), "regionMap", required: true

    # **Required.**
    # The status of the replication set. If the replication set is still
    # pending, you can't use Incident Manager functionality.
    member status : (AWS::SSMIncidents::ReplicationSetStatus | ::String), "status", converter: AWS::SSMIncidents::Converters::ReplicationSetStatus, required: true

    # **Required.**
    # Determines if the replication set deletion protection is enabled or
    # not. If deletion protection is enabled, you can't delete the last
    # Amazon Web Services Region in the replication set.
    member deletion_protected : ::Bool, "deletionProtected", required: true

    # **Required.**
    # When the replication set was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Details about who created the replication set.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # When the replication set was last updated.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Who last modified the replication set.
    member last_modified_by : ::String, "lastModifiedBy", required: true

    # The Amazon Resource Name (ARN) of the replication set.
    member arn : ::String, "arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMIncidents::ReplicationSetStatus, ReplicationSetStatus,
    {Active, "ACTIVE", "All operations have completed successfully and the replication set is\nready to use"},
    {Creating, "CREATING", "Replication set is in the process of being created."},
    {Updating, "UPDATING", "Replication set is in the process of being updated."},
    {Deleting, "DELETING", "Replication set is in the process of being deleted."},
    {Failed, "FAILED", "Replication set is not healthy and we cannot fix it."},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The identifier for the requested resource
    member resource_identifier : ::String, "resourceIdentifier"

    # The resource type
    member resource_type : (AWS::SSMIncidents::ResourceType | ::String), "resourceType", converter: AWS::SSMIncidents::Converters::ResourceType

    define_shape_methods
  end

  # Request references a resource which doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The resource policy that allows Incident Manager to perform actions on
  # resources on your behalf.
  class ResourcePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The JSON blob that describes the policy.
    member policy_document : ::String, "policyDocument", required: true

    # **Required.**
    # The ID of the resource policy.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The Amazon Web Services Region that policy allows resources to be used
    # in.
    member ram_resource_share_region : ::String, "ramResourceShareRegion", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMIncidents::ResourceType, ResourceType,
    {ResponsePlan, "RESPONSE_PLAN", ""},
    {IncidentRecord, "INCIDENT_RECORD", ""},
    {TimelineEvent, "TIMELINE_EVENT", ""},
    {ReplicationSet, "REPLICATION_SET", ""},
    {ResourcePolicy, "RESOURCE_POLICY", ""},
  )

  # Details of the response plan that are used when creating an incident.
  class ResponsePlanSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the response plan.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the response plan. This can't include spaces.
    member name : ::String, "name", required: true

    # The human readable name of the response plan. This can include spaces.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMIncidents::ServiceCode, ServiceCode,
    {SsmIncidents, "ssm-incidents", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # Originating service code
    member service_code : (AWS::SSMIncidents::ServiceCode | ::String), "serviceCode", converter: AWS::SSMIncidents::Converters::ServiceCode

    # **Required.**
    # Originating quota code
    member quota_code : ::String, "quotaCode"

    # The identifier for the requested resource
    member resource_identifier : ::String, "resourceIdentifier"

    # The resource type
    member resource_type : (AWS::SSMIncidents::ResourceType | ::String), "resourceType", converter: AWS::SSMIncidents::Converters::ResourceType

    define_shape_methods
  end

  # Request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMIncidents::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # Details about the Systems Manager automation document that will be used
  # as a runbook during an incident.
  class SsmAutomation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the role that the automation
    # document will assume when running commands.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The automation document's name.
    member document_name : ::String, "documentName", required: true

    # The automation document's version to use when running.
    member document_version : ::String, "documentVersion"

    # The account that the automation document will be run in. This can be
    # in either the management account or an application account.
    member target_account : (AWS::SSMIncidents::SsmTargetAccount | ::String), "targetAccount", converter: AWS::SSMIncidents::Converters::SsmTargetAccount

    # The key-value pair parameters to use when running the automation
    # document.
    member parameters : ::Hash(::String, ::Array(::String)), "parameters"

    # The key-value pair to resolve dynamic parameter values when processing
    # a Systems Manager Automation runbook.
    member dynamic_parameters : ::Hash(::String, AWS::SSMIncidents::DynamicSsmParameterValue::Type), "dynamicParameters", converter: AWS::SSMIncidents::DynamicSsmParameterValue::JSONHashValueConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMIncidents::SsmTargetAccount, SsmTargetAccount,
    {ResponsePlanOwnerAccount, "RESPONSE_PLAN_OWNER_ACCOUNT", ""},
    {ImpactedAccount, "IMPACTED_ACCOUNT", ""},
  )

  class StartIncidentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the response plan that pre-defines
    # summary, chat channels, Amazon SNS topics, runbooks, title, and impact
    # of the incident.
    member response_plan_arn : ::String, "responsePlanArn", required: true

    # A token ensuring that the operation is called only once with the
    # specified details.
    member client_token : ::String, "clientToken"

    # Provide a title for the incident. Providing a title overwrites the
    # title provided by the response plan.
    member title : ::String, "title"

    # Defines the impact to the customers. Providing an impact overwrites
    # the impact provided by a response plan.
    #
    # **Supported impact codes**
    #
    # - `1` - Critical
    # - `2` - High
    # - `3` - Medium
    # - `4` - Low
    # - `5` - No Impact
    member impact : ::Int32, "impact"

    # Details of what created the incident record in Incident Manager.
    member trigger_details : AWS::SSMIncidents::TriggerDetails, "triggerDetails"

    # Add related items to the incident for other responders to use. Related
    # items are Amazon Web Services resources, external links, or files
    # uploaded to an Amazon S3 bucket.
    member related_items : ::Array(AWS::SSMIncidents::RelatedItem), "relatedItems"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartIncidentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the newly created incident record.
    member incident_record_arn : ::String, "incidentRecordArn", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the response plan you're adding the
    # tags to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of tags to add to the response plan.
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

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # Originating service code
    member service_code : (AWS::SSMIncidents::ServiceCode | ::String), "serviceCode", converter: AWS::SSMIncidents::Converters::ServiceCode

    # **Required.**
    # Originating quota code
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # A significant event that happened during the incident.
  class TimelineEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident that the event occurred
    # during.
    member incident_record_arn : ::String, "incidentRecordArn", required: true

    # **Required.**
    # The ID of the timeline event.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The timestamp for when the event occurred.
    member event_time : ::Time, "eventTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp for when the timeline event was last updated.
    member event_updated_time : ::Time, "eventUpdatedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of event that occurred. Currently Incident Manager supports
    # only the `Custom Event` and `Note` types.
    member event_type : ::String, "eventType", required: true

    # **Required.**
    # A short description of the event.
    member event_data : ::String, "eventData", required: true

    # A list of references in a `TimelineEvent`.
    member event_references : ::Array(AWS::SSMIncidents::EventReference::Type), "eventReferences", converter: AWS::SSMIncidents::EventReference::JSONArrayConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMIncidents::TimelineEventSort, TimelineEventSort,
    {EventTime, "EVENT_TIME", ""},
  )

  # Details about what caused the incident to be created in Incident
  # Manager.
  class TriggerDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies the service that sourced the event. All events sourced from
    # within Amazon Web Services begin with "`aws.`" Customer-generated
    # events can have any value here, as long as it doesn't begin with
    # "`aws.`" We recommend the use of Java package-name style reverse
    # domain-name strings.
    member source : ::String, "source", required: true

    # **Required.**
    # The timestamp for when the incident was detected.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Resource Name (ARN) of the source that detected the
    # incident.
    member trigger_arn : ::String, "triggerArn"

    # Raw data passed from either Amazon EventBridge, Amazon CloudWatch, or
    # Incident Manager when an incident is created.
    member raw_data : ::String, "rawData"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the response plan you're removing a
    # tag from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The name of the tag to remove from the response plan.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDeletionProtectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication set to update.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Specifies if deletion protection is turned on or off in your account.
    member deletion_protected : ::Bool, "deletionProtected", required: true

    # A token that ensures that the operation is called only once with the
    # specified details.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateDeletionProtectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateIncidentRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident record you are
    # updating.
    member arn : ::String, "arn", required: true

    # A token that ensures that a client calls the operation only once with
    # the specified details.
    member client_token : ::String, "clientToken"

    # A brief description of the incident.
    member title : ::String, "title"

    # A longer description of what occurred during the incident.
    member summary : ::String, "summary"

    # Defines the impact of the incident to customers and applications. If
    # you provide an impact for an incident, it overwrites the impact
    # provided by the response plan.
    #
    # **Supported impact codes**
    #
    # - `1` - Critical
    # - `2` - High
    # - `3` - Medium
    # - `4` - Low
    # - `5` - No Impact
    member impact : ::Int32, "impact"

    # The status of the incident. Possible statuses are `Open` or
    # `Resolved`.
    member status : (AWS::SSMIncidents::IncidentRecordStatus | ::String), "status", converter: AWS::SSMIncidents::Converters::IncidentRecordStatus

    # The Chatbot chat channel where responders can collaborate.
    member chat_channel : AWS::SSMIncidents::ChatChannel::Type, "chatChannel", converter: AWS::SSMIncidents::ChatChannel

    # The Amazon SNS targets that Incident Manager notifies when a client
    # updates an incident.
    #
    # Using multiple SNS topics creates redundancy in the event that a
    # Region is down during the incident.
    member notification_targets : ::Array(AWS::SSMIncidents::NotificationTargetItem::Type), "notificationTargets", converter: AWS::SSMIncidents::NotificationTargetItem::JSONArrayConverter

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateIncidentRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRelatedItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident record that contains
    # the related items that you update.
    member incident_record_arn : ::String, "incidentRecordArn", required: true

    # **Required.**
    # Details about the item that you are add to, or delete from, an
    # incident.
    member related_items_update : AWS::SSMIncidents::RelatedItemsUpdate::Type, "relatedItemsUpdate", converter: AWS::SSMIncidents::RelatedItemsUpdate, required: true

    # A token that ensures that a client calls the operation only once with
    # the specified details.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateRelatedItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Details used when updating the replication set.
  module UpdateReplicationSetAction
    module Readers
      define_variant_readers(
        {as_add_region_action, Variants::AddRegionAction, AWS::SSMIncidents::AddRegionAction},
        {as_delete_region_action, Variants::DeleteRegionAction, AWS::SSMIncidents::DeleteRegionAction},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details about the Amazon Web Services Region that you're adding to the
      # replication set.
      class AddRegionAction
        getter value : AWS::SSMIncidents::AddRegionAction

        def initialize(@value : AWS::SSMIncidents::AddRegionAction)
        end

        include Readers
        override_variant_reader(as_add_region_action, AWS::SSMIncidents::AddRegionAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSMIncidents::AddRegionAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about the Amazon Web Services Region that you're deleting to
      # the replication set.
      class DeleteRegionAction
        getter value : AWS::SSMIncidents::DeleteRegionAction

        def initialize(@value : AWS::SSMIncidents::DeleteRegionAction)
        end

        include Readers
        override_variant_reader(as_delete_region_action, AWS::SSMIncidents::DeleteRegionAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSMIncidents::DeleteRegionAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AddRegionAction | Variants::DeleteRegionAction | Unknown

    define_variant_factories(
      {add_region_action, AddRegionAction, AWS::SSMIncidents::AddRegionAction},
      {delete_region_action, DeleteRegionAction, AWS::SSMIncidents::DeleteRegionAction},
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
                 when "addRegionAction"    then Variants::AddRegionAction.new(pull)
                 when "deleteRegionAction" then Variants::DeleteRegionAction.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateReplicationSetAction",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateReplicationSetAction",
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
              in Variants::AddRegionAction    then "addRegionAction"
              in Variants::DeleteRegionAction then "deleteRegionAction"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSMIncidents::UpdateReplicationSetAction::Unknown"))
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
        pull.read_array { arr << ::AWS::SSMIncidents::UpdateReplicationSetAction.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSMIncidents::UpdateReplicationSetAction.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSMIncidents::UpdateReplicationSetAction.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSMIncidents::UpdateReplicationSetAction.to_json(__v, json) } }
        end
      end
    end
  end

  class UpdateReplicationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the replication set you're updating.
    member arn : ::String, "arn", required: true

    # **Required.**
    # An action to add or delete a Region.
    member actions : ::Array(AWS::SSMIncidents::UpdateReplicationSetAction::Type), "actions", converter: AWS::SSMIncidents::UpdateReplicationSetAction::JSONArrayConverter, required: true

    # A token that ensures that the operation is called only once with the
    # specified details.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateReplicationSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateResponsePlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the response plan.
    member arn : ::String, "arn", required: true

    # A token ensuring that the operation is called only once with the
    # specified details.
    member client_token : ::String, "clientToken"

    # The long format name of the response plan. The display name can't
    # contain spaces.
    member display_name : ::String, "displayName"

    # The short format name of the incident. The title can't contain spaces.
    member incident_template_title : ::String, "incidentTemplateTitle"

    # Defines the impact to the customers. Providing an impact overwrites
    # the impact provided by a response plan.
    #
    # **Supported impact codes**
    #
    # - `1` - Critical
    # - `2` - High
    # - `3` - Medium
    # - `4` - Low
    # - `5` - No Impact
    member incident_template_impact : ::Int32, "incidentTemplateImpact"

    # A brief summary of the incident. This typically contains what has
    # happened, what's currently happening, and next steps.
    member incident_template_summary : ::String, "incidentTemplateSummary"

    # The string Incident Manager uses to prevent duplicate incidents from
    # being created by the same incident in the same account.
    member incident_template_dedupe_string : ::String, "incidentTemplateDedupeString"

    # The Amazon SNS targets that are notified when updates are made to an
    # incident.
    member incident_template_notification_targets : ::Array(AWS::SSMIncidents::NotificationTargetItem::Type), "incidentTemplateNotificationTargets", converter: AWS::SSMIncidents::NotificationTargetItem::JSONArrayConverter

    # The Chatbot chat channel used for collaboration during an incident.
    #
    # Use the empty structure to remove the chat channel from the response
    # plan.
    member chat_channel : AWS::SSMIncidents::ChatChannel::Type, "chatChannel", converter: AWS::SSMIncidents::ChatChannel

    # The Amazon Resource Name (ARN) for the contacts and escalation plans
    # that the response plan engages during an incident.
    member engagements : ::Array(::String), "engagements"

    # The actions that this response plan takes at the beginning of an
    # incident.
    member actions : ::Array(AWS::SSMIncidents::Action::Type), "actions", converter: AWS::SSMIncidents::Action::JSONArrayConverter

    # Tags to assign to the template. When the `StartIncident` API action is
    # called, Incident Manager assigns the tags specified in the template to
    # the incident. To call this action, you must also have permission to
    # call the `TagResource` API action for the incident record resource.
    member incident_template_tags : ::Hash(::String, ::String), "incidentTemplateTags"

    # Information about third-party services integrated into the response
    # plan.
    member integrations : ::Array(AWS::SSMIncidents::Integration::Type), "integrations", converter: AWS::SSMIncidents::Integration::JSONArrayConverter

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateResponsePlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateTimelineEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the incident that includes the
    # timeline event.
    member incident_record_arn : ::String, "incidentRecordArn", required: true

    # **Required.**
    # The ID of the event to update. You can use `ListTimelineEvents` to
    # find an event's ID.
    member event_id : ::String, "eventId", required: true

    # A token that ensures that a client calls the operation only once with
    # the specified details.
    member client_token : ::String, "clientToken"

    # The timestamp for when the event occurred.
    member event_time : ::Time, "eventTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of event. You can update events of type `Custom Event` and
    # `Note`.
    member event_type : ::String, "eventType"

    # A short description of the event.
    member event_data : ::String, "eventData"

    # Updates all existing references in a `TimelineEvent`. A reference is
    # an Amazon Web Services resource involved or associated with the
    # incident. To specify a reference, enter its Amazon Resource Name
    # (ARN). You can also specify a related item associated with that
    # resource. For example, to specify an Amazon DynamoDB (DynamoDB) table
    # as a resource, use its ARN. You can also specify an Amazon CloudWatch
    # metric associated with the DynamoDB table as a related item.
    #
    # **Important:**
    #
    # This update action overrides all existing references. If you want to
    # keep existing references, you must specify them in the call. If you
    # don't, this action removes any existing references and enters only new
    # references.
    member event_references : ::Array(AWS::SSMIncidents::EventReference::Type), "eventReferences", converter: AWS::SSMIncidents::EventReference::JSONArrayConverter

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateTimelineEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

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

  ::AWS::Core.define_aws_enum(::AWS::SSMIncidents::VariableType, VariableType,
    {IncidentRecordArn, "INCIDENT_RECORD_ARN", ""},
    {InvolvedResources, "INVOLVED_RESOURCES", ""},
  )
end
