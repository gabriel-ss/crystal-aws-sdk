require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MailManager
  ::AWS::Core.define_aws_enum(::AWS::MailManager::AcceptAction, AcceptAction,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs when a user is denied access to a specific resource or action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::ActionFailurePolicy, ActionFailurePolicy,
    {Continue, "CONTINUE", ""},
    {Drop, "DROP", ""},
  )

  # The action to add a header to a message. When executed, this action will
  # add the given header to the message.
  class AddHeaderAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the header to add to an email. The header must be prefixed
    # with "X-". Headers are added regardless of whether the header name
    # pre-existed in the email.
    member header_name : ::String, "HeaderName", required: true

    # **Required.**
    # The value of the header to add to the email.
    member header_value : ::String, "HeaderValue", required: true

    define_shape_methods
  end

  # An Add On instance represents a specific configuration of an Add On.
  class AddonInstance
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of the Add On instance.
    member addon_instance_id : ::String, "AddonInstanceId"

    # The subscription ID for the instance.
    member addon_subscription_id : ::String, "AddonSubscriptionId"

    # The name of the Add On for the instance.
    member addon_name : ::String, "AddonName"

    # The Amazon Resource Name (ARN) of the Add On instance.
    member addon_instance_arn : ::String, "AddonInstanceArn"

    # The timestamp of when the Add On instance was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A subscription for an Add On representing the acceptance of its terms of
  # use and additional pricing.
  class AddonSubscription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique ID of the Add On subscription.
    member addon_subscription_id : ::String, "AddonSubscriptionId"

    # The name of the Add On.
    member addon_name : ::String, "AddonName"

    # The Amazon Resource Name (ARN) of the Add On subscription.
    member addon_subscription_arn : ::String, "AddonSubscriptionArn"

    # The timestamp of when the Add On subscription was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Filtering options for ListMembersOfAddressList operation.
  class AddressFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filter to limit the results to addresses having the provided prefix.
    member address_prefix : ::String, "AddressPrefix"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address_prefix="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An address list contains a list of emails and domains that are used in
  # MailManager Ingress endpoints and Rules for email management.
  class AddressList
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the address list.
    member address_list_id : ::String, "AddressListId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the address list.
    member address_list_arn : ::String, "AddressListArn", required: true

    # **Required.**
    # The user-friendly name of the address list.
    member address_list_name : ::String, "AddressListName", required: true

    # **Required.**
    # The timestamp of when the address list was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the address list was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The Amazon Bedrock AgentCore harness that generates the reply.
  class AgentCoreHarnessReplyEngine
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the AgentCore harness that generates
    # the reply.
    member agent_harness_arn : ::String, "AgentHarnessArn", required: true

    # The name of the AgentCore harness endpoint. AgentCore uses `DEFAULT`
    # when you omit this value.
    member harness_qualifier : ::String, "HarnessQualifier"

    define_shape_methods
  end

  # The Amazon Bedrock AgentCore Runtime that generates the reply.
  class AgentCoreRuntimeReplyEngine
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the AgentCore Runtime that generates
    # the reply.
    member agent_runtime_arn : ::String, "AgentRuntimeArn", required: true

    # The name of the AgentCore Runtime endpoint. AgentCore uses `DEFAULT`
    # when you omit this value.
    member runtime_qualifier : ::String, "RuntimeQualifier"

    define_shape_methods
  end

  # The result of an analysis can be used in conditions to trigger actions.
  # Analyses can inspect the email content and report a certain aspect of
  # the email.
  class Analysis
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of an Add On.
    member analyzer : ::String, "Analyzer", required: true

    # **Required.**
    # The returned value from an Add On.
    member result_field : ::String, "ResultField", required: true

    define_shape_methods
  end

  # An archive resource for storing and retaining emails.
  class Archive
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the archive.
    member archive_id : ::String, "ArchiveId", required: true

    # The unique name assigned to the archive.
    member archive_name : ::String, "ArchiveName"

    # The current state of the archive:
    #
    # - `ACTIVE` – The archive is ready and available for use.
    # - `PENDING_DELETION` – The archive has been marked for deletion and
    #   will be permanently deleted in 30 days. No further modifications can
    #   be made in this state.
    member archive_state : (AWS::MailManager::ArchiveState | ::String), "ArchiveState", converter: AWS::MailManager::Converters::ArchiveState

    # The timestamp of when the archive was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The action to archive the email by delivering the email to an Amazon SES
  # archive.
  class ArchiveAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the archive to send the email to.
    member target_archive : ::String, "TargetArchive", required: true

    # A policy that states what to do in the case of failure. The action
    # will fail if there are configuration errors. For example, the
    # specified archive has been deleted.
    member action_failure_policy : (AWS::MailManager::ActionFailurePolicy | ::String), "ActionFailurePolicy", converter: AWS::MailManager::Converters::ActionFailurePolicy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::ArchiveBooleanEmailAttribute, ArchiveBooleanEmailAttribute,
    {HasAttachments, "HAS_ATTACHMENTS", ""},
  )

  # A boolean expression to evaluate email attribute values.
  class ArchiveBooleanExpression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The email attribute value to evaluate.
    member evaluate : AWS::MailManager::ArchiveBooleanToEvaluate::Type, "Evaluate", converter: AWS::MailManager::ArchiveBooleanToEvaluate, required: true

    # **Required.**
    # The boolean operator to use for evaluation.
    member operator : (AWS::MailManager::ArchiveBooleanOperator | ::String), "Operator", converter: AWS::MailManager::Converters::ArchiveBooleanOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::ArchiveBooleanOperator, ArchiveBooleanOperator,
    {IsTrue, "IS_TRUE", ""},
    {IsFalse, "IS_FALSE", ""},
  )

  # The attribute to evaluate in a boolean expression.
  module ArchiveBooleanToEvaluate
    module Readers
      define_variant_readers(
        {as_attribute, Variants::Attribute, (AWS::MailManager::ArchiveBooleanEmailAttribute | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The name of the email attribute to evaluate.
      class Attribute
        getter value : (AWS::MailManager::ArchiveBooleanEmailAttribute | ::String)

        def initialize(@value : (AWS::MailManager::ArchiveBooleanEmailAttribute | ::String))
        end

        include Readers
        override_variant_reader(as_attribute, (AWS::MailManager::ArchiveBooleanEmailAttribute | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Attribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Attribute | Unknown

    define_variant_factories(
      {attribute, Attribute, (AWS::MailManager::ArchiveBooleanEmailAttribute | ::String)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Attribute" then Variants::Attribute.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::ArchiveBooleanEmailAttribute | ::String)))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ArchiveBooleanToEvaluate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ArchiveBooleanToEvaluate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A filter condition used to include or exclude emails when exporting from
  # or searching an archive.
  module ArchiveFilterCondition
    module Readers
      define_variant_readers(
        {as_string_expression, Variants::StringExpression, AWS::MailManager::ArchiveStringExpression},
        {as_boolean_expression, Variants::BooleanExpression, AWS::MailManager::ArchiveBooleanExpression},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A string expression to evaluate against email attributes.
      class StringExpression
        getter value : AWS::MailManager::ArchiveStringExpression

        def initialize(@value : AWS::MailManager::ArchiveStringExpression)
        end

        include Readers
        override_variant_reader(as_string_expression, AWS::MailManager::ArchiveStringExpression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("StringExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A boolean expression to evaluate against email attributes.
      class BooleanExpression
        getter value : AWS::MailManager::ArchiveBooleanExpression

        def initialize(@value : AWS::MailManager::ArchiveBooleanExpression)
        end

        include Readers
        override_variant_reader(as_boolean_expression, AWS::MailManager::ArchiveBooleanExpression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("BooleanExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::StringExpression | Variants::BooleanExpression | Unknown

    define_variant_factories(
      {string_expression, StringExpression, AWS::MailManager::ArchiveStringExpression},
      {boolean_expression, BooleanExpression, AWS::MailManager::ArchiveBooleanExpression},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "StringExpression"  then Variants::StringExpression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::ArchiveStringExpression))
                 when "BooleanExpression" then Variants::BooleanExpression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::ArchiveBooleanExpression))
                 else                          (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ArchiveFilterCondition", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ArchiveFilterCondition", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A set of filter conditions to include and/or exclude emails.
  class ArchiveFilters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The filter conditions for emails to include.
    member include_ : ::Array(AWS::MailManager::ArchiveFilterCondition::Type), "Include", converter: AWS::MailManager::ArchiveFilterCondition::JSONArrayConverter

    # The filter conditions for emails to exclude.
    member unless_ : ::Array(AWS::MailManager::ArchiveFilterCondition::Type), "Unless", converter: AWS::MailManager::ArchiveFilterCondition::JSONArrayConverter

    define_shape_methods
  end

  # Contains the archived messages that belong to one conversation in one
  # archive, along with status information about completeness.
  class ArchiveMessageThread
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies whether `Messages` holds every archived message of the
    # conversation. Valid values:
    #
    # - `COMPLETE` – `Messages` holds every archived message of the
    #   conversation.
    # - `TRUNCATED` – The conversation has more archived messages than
    #   `Messages` holds.
    member status : (AWS::MailManager::ArchiveThreadStatus | ::String), "Status", converter: AWS::MailManager::Converters::ArchiveThreadStatus, required: true

    # **Required.**
    # The entries of the thread, ordered by `ReceivedTimestamp` and then by
    # `ArchivedMessageId`. When `Status` is `TRUNCATED`, this list holds at
    # most 100 consecutive entries around the requested message.
    member messages : ::Array(AWS::MailManager::ArchiveThreadMessage), "Messages", required: true

    define_shape_methods
  end

  # The retention policy for an email archive that specifies how long emails
  # are kept before being automatically deleted.
  module ArchiveRetention
    module Readers
      define_variant_readers(
        {as_retention_period, Variants::RetentionPeriod, (AWS::MailManager::RetentionPeriod | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The enum value sets the period for retaining emails in an archive.
      class RetentionPeriod
        getter value : (AWS::MailManager::RetentionPeriod | ::String)

        def initialize(@value : (AWS::MailManager::RetentionPeriod | ::String))
        end

        include Readers
        override_variant_reader(as_retention_period, (AWS::MailManager::RetentionPeriod | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("RetentionPeriod")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::RetentionPeriod | Unknown

    define_variant_factories(
      {retention_period, RetentionPeriod, (AWS::MailManager::RetentionPeriod | ::String)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "RetentionPeriod" then Variants::RetentionPeriod.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::RetentionPeriod | ::String)))
                 else                        (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ArchiveRetention", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ArchiveRetention", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::ArchiveState, ArchiveState,
    {Active, "ACTIVE", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::ArchiveStringEmailAttribute, ArchiveStringEmailAttribute,
    {To, "TO", ""},
    {From, "FROM", ""},
    {Cc, "CC", ""},
    {Subject, "SUBJECT", ""},
    {MessageId, "MESSAGE_ID", ""},
    {InReplyTo, "IN_REPLY_TO", ""},
    {References, "REFERENCES", ""},
    {ReplyTo, "REPLY_TO", ""},
    {EnvelopeTo, "ENVELOPE_TO", ""},
    {EnvelopeFrom, "ENVELOPE_FROM", ""},
  )

  # A string expression to evaluate an email attribute value against one or
  # more string values.
  class ArchiveStringExpression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The attribute of the email to evaluate.
    member evaluate : AWS::MailManager::ArchiveStringToEvaluate::Type, "Evaluate", converter: AWS::MailManager::ArchiveStringToEvaluate, required: true

    # **Required.**
    # The operator to use when evaluating the string values.
    member operator : (AWS::MailManager::ArchiveStringOperator | ::String), "Operator", converter: AWS::MailManager::Converters::ArchiveStringOperator, required: true

    # **Required.**
    # The list of string values to evaluate the email attribute against.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::ArchiveStringOperator, ArchiveStringOperator,
    {Contains, "CONTAINS", ""},
  )

  # Specifies the email attribute to evaluate in a string expression.
  module ArchiveStringToEvaluate
    module Readers
      define_variant_readers(
        {as_attribute, Variants::Attribute, (AWS::MailManager::ArchiveStringEmailAttribute | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The name of the email attribute to evaluate.
      class Attribute
        getter value : (AWS::MailManager::ArchiveStringEmailAttribute | ::String)

        def initialize(@value : (AWS::MailManager::ArchiveStringEmailAttribute | ::String))
        end

        include Readers
        override_variant_reader(as_attribute, (AWS::MailManager::ArchiveStringEmailAttribute | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Attribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Attribute | Unknown

    define_variant_factories(
      {attribute, Attribute, (AWS::MailManager::ArchiveStringEmailAttribute | ::String)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Attribute" then Variants::Attribute.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::ArchiveStringEmailAttribute | ::String)))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ArchiveStringToEvaluate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ArchiveStringToEvaluate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # How a thread entry links to its parent. ParentArchivedMessageId is
  # absent for ROOT, UNLINKED, and CONFLICT. This value lets a client tell a
  # conversation root from an entry whose parent is not in this archive or
  # matches more than one archived message, so it can show holes in the
  # tree.
  ::AWS::Core.define_aws_enum(::AWS::MailManager::ArchiveThreadLinkState, ArchiveThreadLinkState,
    {Root, "ROOT", "The entry has no parent."},
    {Linked, "LINKED", "Exactly one entry of the thread is the parent."},
    {Unlinked, "UNLINKED", "The entry has a parent, and no entry of the thread is that parent."},
    {Conflict, "CONFLICT", "The entry has a parent, and more than one entry of the thread matches it."},
  )

  # Contains information about one archived message in a thread, including
  # its identifier, timestamp, and link state.
  class ArchiveThreadMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The archived message ID of the entry. You can use this ID with
    # `GetArchiveMessage` and `GetArchiveMessageContent`.
    member archived_message_id : ::String, "ArchivedMessageId", required: true

    # **Required.**
    # The time that orders the entry in the thread.
    member received_timestamp : ::Time, "ReceivedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # How the entry relates to its parent entry in the thread. This is a
    # logical parent-child relationship, not a hyperlink. Valid values:
    #
    # - `ROOT` – The entry has no parent.
    # - `LINKED` – Exactly one entry of the thread is the parent.
    # - `UNLINKED` – The entry has a parent, but no entry of the thread is
    #   that parent.
    # - `CONFLICT` – The entry has a parent, and more than one entry of
    #   the thread matches it.
    member link_state : (AWS::MailManager::ArchiveThreadLinkState | ::String), "LinkState", converter: AWS::MailManager::Converters::ArchiveThreadLinkState, required: true

    # The archived message ID of the parent entry. This member is present
    # only when `LinkState` is `LINKED`. When the thread `Status` is
    # `TRUNCATED`, the parent can be outside `Messages`.
    member parent_archived_message_id : ::String, "ParentArchivedMessageId"

    define_shape_methods
  end

  # Whether a thread holds every archived message of the conversation.
  ::AWS::Core.define_aws_enum(::AWS::MailManager::ArchiveThreadStatus, ArchiveThreadStatus,
    {Complete, "COMPLETE", "Messages holds every archived message of the conversation."},
    {Truncated, "TRUNCATED", "The conversation has more archived messages than Messages holds. Messages\nholds the entries around the requested message, or the newest entries when\nthe requested message has no entry. Maps from the internal PARTIAL value."},
  )

  # The action to send a bounce response for the email. When executed, this
  # action generates a non-delivery report (bounce) back to the sender.
  class BounceAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to use to send the
    # bounce message.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The sender email address of the bounce message.
    member sender : ::String, "Sender", required: true

    # **Required.**
    # The enhanced status code for the bounce, in the format of x.y.z (e.g.
    # 5.1.1).
    member status_code : ::String, "StatusCode", required: true

    # **Required.**
    # The SMTP reply code for the bounce, as defined by RFC 5321.
    member smtp_reply_code : ::String, "SmtpReplyCode", required: true

    # **Required.**
    # The diagnostic message included in the Diagnostic-Code header of the
    # bounce.
    member diagnostic_message : ::String, "DiagnosticMessage", required: true

    # A policy that states what to do in the case of failure. The action
    # will fail if there are configuration errors. For example, the caller
    # does not have the permissions to call the SendBounce API.
    member action_failure_policy : (AWS::MailManager::ActionFailurePolicy | ::String), "ActionFailurePolicy", converter: AWS::MailManager::Converters::ActionFailurePolicy

    # The human-readable text to include in the bounce message.
    member message : ::String, "Message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_arn="
      @role_arn.inspect(io)
      io << ", sender="
      io << "[REDACTED]"
      io << ", status_code="
      @status_code.inspect(io)
      io << ", smtp_reply_code="
      @smtp_reply_code.inspect(io)
      io << ", diagnostic_message="
      io << "[REDACTED]"
      io << ", action_failure_policy="
      @action_failure_policy.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request configuration has conflicts. For details, see the
  # accompanying error message.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  class CreateAddonInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique token that Amazon SES uses to recognize subsequent retries of
    # the same request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The unique ID of a previously created subscription that an Add On
    # instance is created for. You can only have one instance per
    # subscription.
    member addon_subscription_id : ::String, "AddonSubscriptionId", required: true

    # The tags used to organize, track, or control access for the resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Array(AWS::MailManager::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAddonInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the Add On instance created by this API.
    member addon_instance_id : ::String, "AddonInstanceId", required: true

    define_shape_methods
  end

  class CreateAddonSubscriptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique token that Amazon SES uses to recognize subsequent retries of
    # the same request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The name of the Add On to subscribe to. You can only have one
    # subscription for each Add On name.
    member addon_name : ::String, "AddonName", required: true

    # The tags used to organize, track, or control access for the resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Array(AWS::MailManager::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAddonSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique ID of the Add On subscription created by this API.
    member addon_subscription_id : ::String, "AddonSubscriptionId", required: true

    define_shape_methods
  end

  class CreateAddressListImportJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique token that Amazon SES uses to recognize subsequent retries of
    # the same request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The unique identifier of the address list for importing addresses to.
    member address_list_id : ::String, "AddressListId", required: true

    # **Required.**
    # A user-friendly name for the import job.
    member name : ::String, "Name", required: true

    # **Required.**
    # The format of the input for an import job.
    member import_data_format : AWS::MailManager::ImportDataFormat, "ImportDataFormat", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAddressListImportJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the created import job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The pre-signed URL target for uploading the input file.
    member pre_signed_url : ::String, "PreSignedUrl", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", pre_signed_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAddressListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique token that Amazon SES uses to recognize subsequent retries of
    # the same request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # A user-friendly name for the address list.
    member address_list_name : ::String, "AddressListName", required: true

    # The tags used to organize, track, or control access for the resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Array(AWS::MailManager::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAddressListResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the created address list.
    member address_list_id : ::String, "AddressListId", required: true

    define_shape_methods
  end

  # The request to create a new email archive.
  class CreateArchiveRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique token Amazon SES uses to recognize retries of this request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # A unique name for the new archive.
    member archive_name : ::String, "ArchiveName", required: true

    # The period for retaining emails in the archive before automatic
    # deletion.
    member retention : AWS::MailManager::ArchiveRetention::Type, "Retention", converter: AWS::MailManager::ArchiveRetention

    # The Amazon Resource Name (ARN) of the KMS key for encrypting emails in
    # the archive.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The tags used to organize, track, or control access for the resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Array(AWS::MailManager::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The response from creating a new email archive.
  class CreateArchiveResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for the newly created archive.
    member archive_id : ::String, "ArchiveId", required: true

    define_shape_methods
  end

  class CreateIngressPointRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique token that Amazon SES uses to recognize subsequent retries of
    # the same request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # A user friendly name for an ingress endpoint resource.
    member ingress_point_name : ::String, "IngressPointName", required: true

    # **Required.**
    # The type of the ingress endpoint to create.
    member type_ : (AWS::MailManager::IngressPointType | ::String), "Type", converter: AWS::MailManager::Converters::IngressPointType, required: true

    # **Required.**
    # The identifier of an existing rule set that you attach to an ingress
    # endpoint resource.
    member rule_set_id : ::String, "RuleSetId", required: true

    # **Required.**
    # The identifier of an existing traffic policy that you attach to an
    # ingress endpoint resource.
    member traffic_policy_id : ::String, "TrafficPolicyId", required: true

    # If you choose an Authenticated ingress endpoint, you must configure
    # either an SMTP password or a secret ARN.
    member ingress_point_configuration : AWS::MailManager::IngressPointConfiguration::Type, "IngressPointConfiguration", converter: AWS::MailManager::IngressPointConfiguration

    # Specifies the network configuration for the ingress point. This allows
    # you to create an IPv4-only, Dual-Stack, or PrivateLink type of ingress
    # point. If not specified, the default network type is IPv4-only.
    member network_configuration : AWS::MailManager::NetworkConfiguration::Type, "NetworkConfiguration", converter: AWS::MailManager::NetworkConfiguration

    # The Transport Layer Security (TLS) policy for the ingress point. The
    # FIPS value is only valid in US and Canada regions.
    member tls_policy : (AWS::MailManager::TlsPolicy | ::String), "TlsPolicy", converter: AWS::MailManager::Converters::TlsPolicy

    # The tags used to organize, track, or control access for the resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Array(AWS::MailManager::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", ingress_point_name="
      @ingress_point_name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", rule_set_id="
      @rule_set_id.inspect(io)
      io << ", traffic_policy_id="
      @traffic_policy_id.inspect(io)
      io << ", ingress_point_configuration="
      io << "[REDACTED]"
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", tls_policy="
      @tls_policy.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateIngressPointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for a previously created ingress endpoint.
    member ingress_point_id : ::String, "IngressPointId", required: true

    define_shape_methods
  end

  class CreateRelayRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique token that Amazon SES uses to recognize subsequent retries of
    # the same request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The unique name of the relay resource.
    member relay_name : ::String, "RelayName", required: true

    # **Required.**
    # The destination relay server address.
    member server_name : ::String, "ServerName", required: true

    # **Required.**
    # The destination relay server port.
    member server_port : ::Int32, "ServerPort", required: true

    # **Required.**
    # Authentication for the relay destination server—specify the
    # secretARN where the SMTP credentials are stored.
    member authentication : AWS::MailManager::RelayAuthentication::Type, "Authentication", converter: AWS::MailManager::RelayAuthentication, required: true

    # The tags used to organize, track, or control access for the resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Array(AWS::MailManager::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRelayResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier of the created relay resource.
    member relay_id : ::String, "RelayId", required: true

    define_shape_methods
  end

  class CreateRuleSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique token that Amazon SES uses to recognize subsequent retries of
    # the same request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # A user-friendly name for the rule set.
    member rule_set_name : ::String, "RuleSetName", required: true

    # **Required.**
    # Conditional rules that are evaluated for determining actions on email.
    member rules : ::Array(AWS::MailManager::Rule), "Rules", required: true

    # The tags used to organize, track, or control access for the resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Array(AWS::MailManager::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", rule_set_name="
      @rule_set_name.inspect(io)
      io << ", rules="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the created rule set.
    member rule_set_id : ::String, "RuleSetId", required: true

    define_shape_methods
  end

  class CreateTrafficPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique token that Amazon SES uses to recognize subsequent retries of
    # the same request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # A user-friendly name for the traffic policy resource.
    member traffic_policy_name : ::String, "TrafficPolicyName", required: true

    # **Required.**
    # Conditional statements for filtering email traffic.
    member policy_statements : ::Array(AWS::MailManager::PolicyStatement), "PolicyStatements", required: true

    # **Required.**
    # Default action instructs the traﬃc policy to either Allow or Deny
    # (block) messages that fall outside of (or not addressed by) the
    # conditions of your policy statements
    member default_action : (AWS::MailManager::AcceptAction | ::String), "DefaultAction", converter: AWS::MailManager::Converters::AcceptAction, required: true

    # The maximum message size in bytes of email which is allowed in by this
    # traffic policy—anything larger will be blocked.
    member max_message_size_bytes : ::Int32, "MaxMessageSizeBytes"

    # The tags used to organize, track, or control access for the resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Array(AWS::MailManager::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTrafficPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the traffic policy resource.
    member traffic_policy_id : ::String, "TrafficPolicyId", required: true

    define_shape_methods
  end

  class DeleteAddonInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Add On instance ID to delete.
    member addon_instance_id : ::String, "AddonInstanceId", required: true

    define_shape_methods
  end

  class DeleteAddonInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteAddonSubscriptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Add On subscription ID to delete.
    member addon_subscription_id : ::String, "AddonSubscriptionId", required: true

    define_shape_methods
  end

  class DeleteAddonSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteAddressListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of an existing address list resource to delete.
    member address_list_id : ::String, "AddressListId", required: true

    define_shape_methods
  end

  class DeleteAddressListResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The request to initiate deletion of an email archive.
  class DeleteArchiveRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the archive to delete.
    member archive_id : ::String, "ArchiveId", required: true

    define_shape_methods
  end

  # The response indicating if the archive deletion was successfully
  # initiated.
  #
  # On success, returns an HTTP 200 status code. On failure, returns an
  # error message.
  class DeleteArchiveResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteIngressPointRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the ingress endpoint resource that you want to
    # delete.
    member ingress_point_id : ::String, "IngressPointId", required: true

    define_shape_methods
  end

  class DeleteIngressPointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteRelayRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique relay identifier.
    member relay_id : ::String, "RelayId", required: true

    define_shape_methods
  end

  class DeleteRelayResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteRuleSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of an existing rule set resource to delete.
    member rule_set_id : ::String, "RuleSetId", required: true

    define_shape_methods
  end

  class DeleteRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteTrafficPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the traffic policy that you want to delete.
    member traffic_policy_id : ::String, "TrafficPolicyId", required: true

    define_shape_methods
  end

  class DeleteTrafficPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # This action to delivers an email to a mailbox.
  class DeliverToMailboxAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of a WorkMail organization to deliver
    # the email to.
    member mailbox_arn : ::String, "MailboxArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role to use to execute this
    # action. The role must have access to the workmail:DeliverToMailbox
    # API.
    member role_arn : ::String, "RoleArn", required: true

    # A policy that states what to do in the case of failure. The action
    # will fail if there are configuration errors. For example, the mailbox
    # ARN is no longer valid.
    member action_failure_policy : (AWS::MailManager::ActionFailurePolicy | ::String), "ActionFailurePolicy", converter: AWS::MailManager::Converters::ActionFailurePolicy

    define_shape_methods
  end

  # The action to deliver incoming emails to an Amazon Q Business
  # application for indexing.
  class DeliverToQBusinessAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the Amazon Q Business application instance
    # where the email content will be delivered.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The identifier of the knowledge base index within the Amazon Q
    # Business application where the email content will be stored and
    # indexed.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Role to use while delivering
    # to Amazon Q Business. This role must have access to the
    # `qbusiness:BatchPutDocument` API for the given application and index.
    member role_arn : ::String, "RoleArn", required: true

    # A policy that states what to do in the case of failure. The action
    # will fail if there are configuration errors. For example, the
    # specified application has been deleted or the role lacks necessary
    # permissions to call the `qbusiness:BatchPutDocument` API.
    member action_failure_policy : (AWS::MailManager::ActionFailurePolicy | ::String), "ActionFailurePolicy", converter: AWS::MailManager::Converters::ActionFailurePolicy

    define_shape_methods
  end

  class DeregisterMemberFromAddressListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the address list to remove the address from.
    member address_list_id : ::String, "AddressListId", required: true

    # **Required.**
    # The address to be removed from the address list.
    member address : ::String, "Address", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address_list_id="
      @address_list_id.inspect(io)
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeregisterMemberFromAddressListResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # This action causes processing to stop and the email to be dropped. If
  # the action applies only to certain recipients, only those recipients are
  # dropped, and processing continues for other recipients.
  class DropAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The SMTP envelope information of the email.
  class Envelope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The HELO used by the host from which the email was received.
    member helo : ::String, "Helo"

    # The RCPT FROM given by the host from which the email was received.
    member from : ::String, "From"

    # All SMTP TO entries given by the host from which the email was
    # received.
    member to : ::Array(::String), "To"

    define_shape_methods
  end

  # The destination configuration for delivering exported email data.
  module ExportDestinationConfiguration
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::MailManager::S3ExportDestinationConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Configuration for delivering to an Amazon S3 bucket.
      class S3
        getter value : AWS::MailManager::S3ExportDestinationConfiguration

        def initialize(@value : AWS::MailManager::S3ExportDestinationConfiguration)
        end

        include Readers
        override_variant_reader(as_s3, AWS::MailManager::S3ExportDestinationConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("S3")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::S3 | Unknown

    define_variant_factories(
      {s3, S3, AWS::MailManager::S3ExportDestinationConfiguration},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "S3" then Variants::S3.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::S3ExportDestinationConfiguration))
                 else           (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ExportDestinationConfiguration", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ExportDestinationConfiguration", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::ExportState, ExportState,
    {Queued, "QUEUED", ""},
    {Preprocessing, "PREPROCESSING", ""},
    {Processing, "PROCESSING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # The current status of an archive export job.
  class ExportStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The timestamp of when the export job was submitted.
    member submission_timestamp : ::Time, "SubmissionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the export job completed (if finished).
    member completion_timestamp : ::Time, "CompletionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current state of the export job.
    member state : (AWS::MailManager::ExportState | ::String), "State", converter: AWS::MailManager::Converters::ExportState

    # An error message if the export job failed.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Summary statuses of an archive export job.
  class ExportSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the export job.
    member export_id : ::String, "ExportId"

    # The current status of the export job.
    member status : AWS::MailManager::ExportStatus, "Status"

    define_shape_methods
  end

  class GetAddonInstanceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Add On instance ID to retrieve information for.
    member addon_instance_id : ::String, "AddonInstanceId", required: true

    define_shape_methods
  end

  class GetAddonInstanceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The subscription ID associated to the instance.
    member addon_subscription_id : ::String, "AddonSubscriptionId"

    # The name of the Add On provider associated to the subscription of the
    # instance.
    member addon_name : ::String, "AddonName"

    # The Amazon Resource Name (ARN) of the Add On instance.
    member addon_instance_arn : ::String, "AddonInstanceArn"

    # The timestamp of when the Add On instance was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetAddonSubscriptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Add On subscription ID to retrieve information for.
    member addon_subscription_id : ::String, "AddonSubscriptionId", required: true

    define_shape_methods
  end

  class GetAddonSubscriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Add On for the subscription.
    member addon_name : ::String, "AddonName"

    # Amazon Resource Name (ARN) for the subscription.
    member addon_subscription_arn : ::String, "AddonSubscriptionArn"

    # The timestamp of when the Add On subscription was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetAddressListImportJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the import job that needs to be retrieved.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class GetAddressListImportJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the import job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # A user-friendly name for the import job.
    member name : ::String, "Name", required: true

    # **Required.**
    # The status of the import job.
    member status : (AWS::MailManager::ImportJobStatus | ::String), "Status", converter: AWS::MailManager::Converters::ImportJobStatus, required: true

    # **Required.**
    # The pre-signed URL target for uploading the input file.
    member pre_signed_url : ::String, "PreSignedUrl", required: true

    # **Required.**
    # The format of the input for an import job.
    member import_data_format : AWS::MailManager::ImportDataFormat, "ImportDataFormat", required: true

    # **Required.**
    # The unique identifier of the address list the import job was created
    # for.
    member address_list_id : ::String, "AddressListId", required: true

    # **Required.**
    # The timestamp of when the import job was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The number of input addresses successfully imported into the address
    # list.
    member imported_items_count : ::Int32, "ImportedItemsCount"

    # The number of input addresses that failed to be imported into the
    # address list.
    member failed_items_count : ::Int32, "FailedItemsCount"

    # The timestamp of when the import job was started.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the import job was completed.
    member completed_timestamp : ::Time, "CompletedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The reason for failure of an import job.
    member error : ::String, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", pre_signed_url="
      io << "[REDACTED]"
      io << ", import_data_format="
      @import_data_format.inspect(io)
      io << ", address_list_id="
      @address_list_id.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", imported_items_count="
      @imported_items_count.inspect(io)
      io << ", failed_items_count="
      @failed_items_count.inspect(io)
      io << ", start_timestamp="
      @start_timestamp.inspect(io)
      io << ", completed_timestamp="
      @completed_timestamp.inspect(io)
      io << ", error="
      @error.inspect(io)
      io << ">"
    end
  end

  class GetAddressListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of an existing address list resource to be retrieved.
    member address_list_id : ::String, "AddressListId", required: true

    define_shape_methods
  end

  class GetAddressListResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the address list resource.
    member address_list_id : ::String, "AddressListId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the address list resource.
    member address_list_arn : ::String, "AddressListArn", required: true

    # **Required.**
    # A user-friendly name for the address list resource.
    member address_list_name : ::String, "AddressListName", required: true

    # **Required.**
    # The date of when then address list was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date of when the address list was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The request to retrieve details of a specific archive export job.
  class GetArchiveExportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the export job to get details for.
    member export_id : ::String, "ExportId", required: true

    define_shape_methods
  end

  # The response containing details of the specified archive export job.
  class GetArchiveExportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the archive the email export was performed from.
    member archive_id : ::String, "ArchiveId"

    # The criteria used to filter emails included in the export.
    member filters : AWS::MailManager::ArchiveFilters, "Filters"

    # The start of the timestamp range the exported emails cover.
    member from_timestamp : ::Time, "FromTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The end of the date range the exported emails cover.
    member to_timestamp : ::Time, "ToTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of email items included in the export.
    member max_results : ::Int32, "MaxResults"

    # Where the exported emails are being delivered.
    member export_destination_configuration : AWS::MailManager::ExportDestinationConfiguration::Type, "ExportDestinationConfiguration", converter: AWS::MailManager::ExportDestinationConfiguration

    # The current status of the export job.
    member status : AWS::MailManager::ExportStatus, "Status"

    define_shape_methods
  end

  # The request to get the textual content of a specific email message
  # stored in an archive.
  class GetArchiveMessageContentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the archived email message.
    member archived_message_id : ::String, "ArchivedMessageId", required: true

    define_shape_methods
  end

  # The response containing the textual content of the requested archived
  # email message.
  class GetArchiveMessageContentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The textual body content of the email message.
    member body : AWS::MailManager::MessageBody, "Body"

    define_shape_methods
  end

  # The request to get details of a specific email message stored in an
  # archive.
  class GetArchiveMessageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the archived email message.
    member archived_message_id : ::String, "ArchivedMessageId", required: true

    define_shape_methods
  end

  # The response containing details about the requested archived email
  # message.
  class GetArchiveMessageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A pre-signed URL to temporarily download the full message content.
    member message_download_link : ::String, "MessageDownloadLink"

    # The metadata about the email.
    member metadata : AWS::MailManager::Metadata, "Metadata"

    # The SMTP envelope information of the email.
    member envelope : AWS::MailManager::Envelope, "Envelope"

    # The conversation of the message in this archive. This member is absent
    # when the message has no conversation.
    member thread : AWS::MailManager::ArchiveMessageThread, "Thread"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_download_link="
      @message_download_link.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ", envelope="
      @envelope.inspect(io)
      io << ", thread="
      @thread.inspect(io)
      io << ">"
    end
  end

  # The request to retrieve details of an email archive.
  class GetArchiveRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the archive to retrieve.
    member archive_id : ::String, "ArchiveId", required: true

    define_shape_methods
  end

  # The response containing details of the requested archive.
  class GetArchiveResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the archive.
    member archive_id : ::String, "ArchiveId", required: true

    # **Required.**
    # The unique name assigned to the archive.
    member archive_name : ::String, "ArchiveName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the archive.
    member archive_arn : ::String, "ArchiveArn", required: true

    # **Required.**
    # The current state of the archive:
    #
    # - `ACTIVE` – The archive is ready and available for use.
    # - `PENDING_DELETION` – The archive has been marked for deletion and
    #   will be permanently deleted in 30 days. No further modifications can
    #   be made in this state.
    member archive_state : (AWS::MailManager::ArchiveState | ::String), "ArchiveState", converter: AWS::MailManager::Converters::ArchiveState, required: true

    # **Required.**
    # The retention period for emails in this archive.
    member retention : AWS::MailManager::ArchiveRetention::Type, "Retention", converter: AWS::MailManager::ArchiveRetention, required: true

    # The timestamp of when the archive was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the archive was modified.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # archive.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  # The request to retrieve details of a specific archive search job.
  class GetArchiveSearchRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the search job to get details for.
    member search_id : ::String, "SearchId", required: true

    define_shape_methods
  end

  # The response containing details of the specified archive search job.
  class GetArchiveSearchResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the archive the email search was performed in.
    member archive_id : ::String, "ArchiveId"

    # The criteria used to filter emails included in the search.
    member filters : AWS::MailManager::ArchiveFilters, "Filters"

    # The start timestamp of the range the searched emails cover.
    member from_timestamp : ::Time, "FromTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The end timestamp of the range the searched emails cover.
    member to_timestamp : ::Time, "ToTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of search results to return.
    member max_results : ::Int32, "MaxResults"

    # The current status of the search job.
    member status : AWS::MailManager::SearchStatus, "Status"

    define_shape_methods
  end

  # The request to retrieve results from a completed archive search job.
  class GetArchiveSearchResultsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the completed search job.
    member search_id : ::String, "SearchId", required: true

    define_shape_methods
  end

  # The response containing search results from a completed archive search.
  class GetArchiveSearchResultsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of email result objects matching the search criteria.
    member rows : ::Array(AWS::MailManager::Row), "Rows"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rows="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetIngressPointRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of an ingress endpoint.
    member ingress_point_id : ::String, "IngressPointId", required: true

    # Whether to include the trust store contents in the response. Use
    # INCLUDE to retrieve trust store certificate and CRL contents.
    member include_trust_store_contents : (AWS::MailManager::TrustStoreResponseOption | ::String), "IncludeTrustStoreContents", converter: AWS::MailManager::Converters::TrustStoreResponseOption

    define_shape_methods
  end

  class GetIngressPointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of an ingress endpoint resource.
    member ingress_point_id : ::String, "IngressPointId", required: true

    # **Required.**
    # A user friendly name for the ingress endpoint.
    member ingress_point_name : ::String, "IngressPointName", required: true

    # The Amazon Resource Name (ARN) of the ingress endpoint resource.
    member ingress_point_arn : ::String, "IngressPointArn"

    # The status of the ingress endpoint resource.
    member status : (AWS::MailManager::IngressPointStatus | ::String), "Status", converter: AWS::MailManager::Converters::IngressPointStatus

    # The type of ingress endpoint.
    member type_ : (AWS::MailManager::IngressPointType | ::String), "Type", converter: AWS::MailManager::Converters::IngressPointType

    # The DNS A Record that identifies your ingress endpoint. Configure your
    # DNS Mail Exchange (MX) record with this value to route emails to Mail
    # Manager.
    member a_record : ::String, "ARecord"

    # The identifier of a rule set resource associated with the ingress
    # endpoint.
    member rule_set_id : ::String, "RuleSetId"

    # The identifier of the traffic policy resource associated with the
    # ingress endpoint.
    member traffic_policy_id : ::String, "TrafficPolicyId"

    # The authentication configuration of the ingress endpoint resource.
    member ingress_point_auth_configuration : AWS::MailManager::IngressPointAuthConfiguration, "IngressPointAuthConfiguration"

    # The network configuration for the ingress point.
    member network_configuration : AWS::MailManager::NetworkConfiguration::Type, "NetworkConfiguration", converter: AWS::MailManager::NetworkConfiguration

    # The selected Transport Layer Security (TLS) policy of the ingress
    # point.
    member tls_policy : (AWS::MailManager::TlsPolicy | ::String), "TlsPolicy", converter: AWS::MailManager::Converters::TlsPolicy

    # The timestamp of when the ingress endpoint was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the ingress endpoint was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ingress_point_id="
      @ingress_point_id.inspect(io)
      io << ", ingress_point_name="
      @ingress_point_name.inspect(io)
      io << ", ingress_point_arn="
      @ingress_point_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", a_record="
      @a_record.inspect(io)
      io << ", rule_set_id="
      @rule_set_id.inspect(io)
      io << ", traffic_policy_id="
      @traffic_policy_id.inspect(io)
      io << ", ingress_point_auth_configuration="
      io << "[REDACTED]"
      io << ", network_configuration="
      @network_configuration.inspect(io)
      io << ", tls_policy="
      @tls_policy.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", last_updated_timestamp="
      @last_updated_timestamp.inspect(io)
      io << ">"
    end
  end

  class GetMemberOfAddressListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the address list to retrieve the address
    # from.
    member address_list_id : ::String, "AddressListId", required: true

    # **Required.**
    # The address to be retrieved from the address list.
    member address : ::String, "Address", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address_list_id="
      @address_list_id.inspect(io)
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMemberOfAddressListResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The address retrieved from the address list.
    member address : ::String, "Address", required: true

    # **Required.**
    # The timestamp of when the address was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ">"
    end
  end

  class GetRelayRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique relay identifier.
    member relay_id : ::String, "RelayId", required: true

    define_shape_methods
  end

  class GetRelayResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique relay identifier.
    member relay_id : ::String, "RelayId", required: true

    # The Amazon Resource Name (ARN) of the relay.
    member relay_arn : ::String, "RelayArn"

    # The unique name of the relay.
    member relay_name : ::String, "RelayName"

    # The destination relay server address.
    member server_name : ::String, "ServerName"

    # The destination relay server port.
    member server_port : ::Int32, "ServerPort"

    # The authentication attribute—contains the secret ARN where the
    # customer relay server credentials are stored.
    member authentication : AWS::MailManager::RelayAuthentication::Type, "Authentication", converter: AWS::MailManager::RelayAuthentication

    # The timestamp of when the relay was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when relay was last updated.
    member last_modified_timestamp : ::Time, "LastModifiedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetRuleSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of an existing rule set to be retrieved.
    member rule_set_id : ::String, "RuleSetId", required: true

    define_shape_methods
  end

  class GetRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the rule set resource.
    member rule_set_id : ::String, "RuleSetId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule set resource.
    member rule_set_arn : ::String, "RuleSetArn", required: true

    # **Required.**
    # A user-friendly name for the rule set resource.
    member rule_set_name : ::String, "RuleSetName", required: true

    # **Required.**
    # The date of when then rule set was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date of when the rule set was last modified.
    member last_modification_date : ::Time, "LastModificationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The rules contained in the rule set.
    member rules : ::Array(AWS::MailManager::Rule), "Rules", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule_set_id="
      @rule_set_id.inspect(io)
      io << ", rule_set_arn="
      @rule_set_arn.inspect(io)
      io << ", rule_set_name="
      @rule_set_name.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_modification_date="
      @last_modification_date.inspect(io)
      io << ", rules="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetTrafficPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the traffic policy resource.
    member traffic_policy_id : ::String, "TrafficPolicyId", required: true

    define_shape_methods
  end

  class GetTrafficPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A user-friendly name for the traffic policy resource.
    member traffic_policy_name : ::String, "TrafficPolicyName", required: true

    # **Required.**
    # The identifier of the traffic policy resource.
    member traffic_policy_id : ::String, "TrafficPolicyId", required: true

    # The Amazon Resource Name (ARN) of the traffic policy resource.
    member traffic_policy_arn : ::String, "TrafficPolicyArn"

    # The list of conditions which are in the traffic policy resource.
    member policy_statements : ::Array(AWS::MailManager::PolicyStatement), "PolicyStatements"

    # The maximum message size in bytes of email which is allowed in by this
    # traffic policy—anything larger will be blocked.
    member max_message_size_bytes : ::Int32, "MaxMessageSizeBytes"

    # The default action of the traffic policy.
    member default_action : (AWS::MailManager::AcceptAction | ::String), "DefaultAction", converter: AWS::MailManager::Converters::AcceptAction

    # The timestamp of when the traffic policy was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the traffic policy was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The import data format contains the specifications of the input file
  # that would be passed to the address list import job.
  class ImportDataFormat
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of file that would be passed as an input for the address list
    # import job.
    member import_data_type : (AWS::MailManager::ImportDataType | ::String), "ImportDataType", converter: AWS::MailManager::Converters::ImportDataType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::ImportDataType, ImportDataType,
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
  )

  # Details about an import job.
  class ImportJob
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the import job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # A user-friendly name for the import job.
    member name : ::String, "Name", required: true

    # **Required.**
    # The status of the import job.
    member status : (AWS::MailManager::ImportJobStatus | ::String), "Status", converter: AWS::MailManager::Converters::ImportJobStatus, required: true

    # **Required.**
    # The pre-signed URL target for uploading the input file.
    member pre_signed_url : ::String, "PreSignedUrl", required: true

    # **Required.**
    # The format of the input for the import job.
    member import_data_format : AWS::MailManager::ImportDataFormat, "ImportDataFormat", required: true

    # **Required.**
    # The unique identifier of the address list the import job was created
    # for.
    member address_list_id : ::String, "AddressListId", required: true

    # **Required.**
    # The timestamp of when the import job was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The number of addresses in the input that were successfully imported
    # into the address list.
    member imported_items_count : ::Int32, "ImportedItemsCount"

    # The number of addresses in the input that failed to get imported into
    # address list.
    member failed_items_count : ::Int32, "FailedItemsCount"

    # The timestamp of when the import job was started.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the import job was completed.
    member completed_timestamp : ::Time, "CompletedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The reason for failure of an import job.
    member error : ::String, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", pre_signed_url="
      io << "[REDACTED]"
      io << ", import_data_format="
      @import_data_format.inspect(io)
      io << ", address_list_id="
      @address_list_id.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", imported_items_count="
      @imported_items_count.inspect(io)
      io << ", failed_items_count="
      @failed_items_count.inspect(io)
      io << ", start_timestamp="
      @start_timestamp.inspect(io)
      io << ", completed_timestamp="
      @completed_timestamp.inspect(io)
      io << ", error="
      @error.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::ImportJobStatus, ImportJobStatus,
    {Created, "CREATED", ""},
    {Processing, "PROCESSING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Stopped, "STOPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressAddressListEmailAttribute, IngressAddressListEmailAttribute,
    {Recipient, "RECIPIENT", ""},
  )

  # The Add On ARN and its returned value that is evaluated in a policy
  # statement's conditional expression to either deny or block the incoming
  # email.
  class IngressAnalysis
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of an Add On.
    member analyzer : ::String, "Analyzer", required: true

    # **Required.**
    # The returned value from an Add On.
    member result_field : ::String, "ResultField", required: true

    define_shape_methods
  end

  # The structure for a boolean condition matching on the incoming mail.
  class IngressBooleanExpression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The operand on which to perform a boolean condition operation.
    member evaluate : AWS::MailManager::IngressBooleanToEvaluate::Type, "Evaluate", converter: AWS::MailManager::IngressBooleanToEvaluate, required: true

    # **Required.**
    # The matching operator for a boolean condition expression.
    member operator : (AWS::MailManager::IngressBooleanOperator | ::String), "Operator", converter: AWS::MailManager::Converters::IngressBooleanOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressBooleanOperator, IngressBooleanOperator,
    {IsTrue, "IS_TRUE", ""},
    {IsFalse, "IS_FALSE", ""},
  )

  # The union type representing the allowed types of operands for a boolean
  # condition.
  module IngressBooleanToEvaluate
    module Readers
      define_variant_readers(
        {as_analysis, Variants::Analysis, AWS::MailManager::IngressAnalysis},
        {as_is_in_address_list, Variants::IsInAddressList, AWS::MailManager::IngressIsInAddressList},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The structure type for a boolean condition stating the Add On ARN and
      # its returned value.
      class Analysis
        getter value : AWS::MailManager::IngressAnalysis

        def initialize(@value : AWS::MailManager::IngressAnalysis)
        end

        include Readers
        override_variant_reader(as_analysis, AWS::MailManager::IngressAnalysis)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Analysis")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The structure type for a boolean condition that provides the address
      # lists to evaluate incoming traffic on.
      class IsInAddressList
        getter value : AWS::MailManager::IngressIsInAddressList

        def initialize(@value : AWS::MailManager::IngressIsInAddressList)
        end

        include Readers
        override_variant_reader(as_is_in_address_list, AWS::MailManager::IngressIsInAddressList)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("IsInAddressList")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Analysis | Variants::IsInAddressList | Unknown

    define_variant_factories(
      {analysis, Analysis, AWS::MailManager::IngressAnalysis},
      {is_in_address_list, IsInAddressList, AWS::MailManager::IngressIsInAddressList},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Analysis"        then Variants::Analysis.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::IngressAnalysis))
                 when "IsInAddressList" then Variants::IsInAddressList.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::IngressIsInAddressList))
                 else                        (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IngressBooleanToEvaluate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IngressBooleanToEvaluate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressIpOperator, IngressIpOperator,
    {CidrMatches, "CIDR_MATCHES", ""},
    {NotCidrMatches, "NOT_CIDR_MATCHES", ""},
  )

  # The structure for an IP based condition matching on the incoming mail.
  module IngressIpToEvaluate
    module Readers
      define_variant_readers(
        {as_attribute, Variants::Attribute, (AWS::MailManager::IngressIpv4Attribute | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An enum type representing the allowed attribute types for an IP
      # condition.
      class Attribute
        getter value : (AWS::MailManager::IngressIpv4Attribute | ::String)

        def initialize(@value : (AWS::MailManager::IngressIpv4Attribute | ::String))
        end

        include Readers
        override_variant_reader(as_attribute, (AWS::MailManager::IngressIpv4Attribute | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Attribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Attribute | Unknown

    define_variant_factories(
      {attribute, Attribute, (AWS::MailManager::IngressIpv4Attribute | ::String)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Attribute" then Variants::Attribute.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::IngressIpv4Attribute | ::String)))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IngressIpToEvaluate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IngressIpToEvaluate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressIpv4Attribute, IngressIpv4Attribute,
    {SenderIp, "SENDER_IP", ""},
  )

  # The union type representing the allowed types for the left hand side of
  # an IP condition.
  class IngressIpv4Expression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The left hand side argument of an IP condition expression.
    member evaluate : AWS::MailManager::IngressIpToEvaluate::Type, "Evaluate", converter: AWS::MailManager::IngressIpToEvaluate, required: true

    # **Required.**
    # The matching operator for an IP condition expression.
    member operator : (AWS::MailManager::IngressIpOperator | ::String), "Operator", converter: AWS::MailManager::Converters::IngressIpOperator, required: true

    # **Required.**
    # The right hand side argument of an IP condition expression.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressIpv6Attribute, IngressIpv6Attribute,
    {SenderIpv6, "SENDER_IPV6", ""},
  )

  # The union type representing the allowed types for the left hand side of
  # an IPv6 condition.
  class IngressIpv6Expression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The left hand side argument of an IPv6 condition expression.
    member evaluate : AWS::MailManager::IngressIpv6ToEvaluate::Type, "Evaluate", converter: AWS::MailManager::IngressIpv6ToEvaluate, required: true

    # **Required.**
    # The matching operator for an IPv6 condition expression.
    member operator : (AWS::MailManager::IngressIpOperator | ::String), "Operator", converter: AWS::MailManager::Converters::IngressIpOperator, required: true

    # **Required.**
    # The right hand side argument of an IPv6 condition expression.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # The structure for an IPv6 based condition matching on the incoming mail.
  module IngressIpv6ToEvaluate
    module Readers
      define_variant_readers(
        {as_attribute, Variants::Attribute, (AWS::MailManager::IngressIpv6Attribute | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An enum type representing the allowed attribute types for an IPv6
      # condition.
      class Attribute
        getter value : (AWS::MailManager::IngressIpv6Attribute | ::String)

        def initialize(@value : (AWS::MailManager::IngressIpv6Attribute | ::String))
        end

        include Readers
        override_variant_reader(as_attribute, (AWS::MailManager::IngressIpv6Attribute | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Attribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Attribute | Unknown

    define_variant_factories(
      {attribute, Attribute, (AWS::MailManager::IngressIpv6Attribute | ::String)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Attribute" then Variants::Attribute.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::IngressIpv6Attribute | ::String)))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IngressIpv6ToEvaluate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IngressIpv6ToEvaluate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The address lists and the address list attribute value that is evaluated
  # in a policy statement's conditional expression to either deny or block
  # the incoming email.
  class IngressIsInAddressList
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The email attribute that needs to be evaluated against the address
    # list.
    member attribute : (AWS::MailManager::IngressAddressListEmailAttribute | ::String), "Attribute", converter: AWS::MailManager::Converters::IngressAddressListEmailAttribute, required: true

    # **Required.**
    # The address lists that will be used for evaluation.
    member address_lists : ::Array(::String), "AddressLists", required: true

    define_shape_methods
  end

  # The structure of an ingress endpoint resource.
  class IngressPoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A user friendly name for the ingress endpoint resource.
    member ingress_point_name : ::String, "IngressPointName", required: true

    # **Required.**
    # The identifier of the ingress endpoint resource.
    member ingress_point_id : ::String, "IngressPointId", required: true

    # **Required.**
    # The status of the ingress endpoint resource.
    member status : (AWS::MailManager::IngressPointStatus | ::String), "Status", converter: AWS::MailManager::Converters::IngressPointStatus, required: true

    # **Required.**
    # The type of ingress endpoint resource.
    member type_ : (AWS::MailManager::IngressPointType | ::String), "Type", converter: AWS::MailManager::Converters::IngressPointType, required: true

    # The DNS A Record that identifies your ingress endpoint. Configure your
    # DNS Mail Exchange (MX) record with this value to route emails to Mail
    # Manager.
    member a_record : ::String, "ARecord"

    # The identifier of the rule set resource associated with the ingress
    # endpoint.
    member rule_set_id : ::String, "RuleSetId"

    # The identifier of the traffic policy resource associated with the
    # ingress endpoint.
    member traffic_policy_id : ::String, "TrafficPolicyId"

    define_shape_methods
  end

  # The authentication configuration for the ingress endpoint resource.
  class IngressPointAuthConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ingress endpoint password configuration for the ingress endpoint
    # resource.
    member ingress_point_password_configuration : AWS::MailManager::IngressPointPasswordConfiguration, "IngressPointPasswordConfiguration"

    # The ingress endpoint SecretsManager::Secret ARN configuration for the
    # ingress endpoint resource.
    member secret_arn : ::String, "SecretArn"

    # The mutual TLS authentication configuration for the ingress endpoint
    # resource.
    member tls_auth_configuration : AWS::MailManager::TlsAuthConfiguration, "TlsAuthConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ingress_point_password_configuration="
      @ingress_point_password_configuration.inspect(io)
      io << ", secret_arn="
      @secret_arn.inspect(io)
      io << ", tls_auth_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration of the ingress endpoint resource.
  module IngressPointConfiguration
    module Readers
      define_variant_readers(
        {as_smtp_password, Variants::SmtpPassword, ::String},
        {as_secret_arn, Variants::SecretArn, ::String},
        {as_tls_auth_configuration, Variants::TlsAuthConfiguration, AWS::MailManager::TlsAuthConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The password of the ingress endpoint resource.
      class SmtpPassword
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_smtp_password, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("SmtpPassword")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The SecretsManager::Secret ARN of the ingress endpoint resource.
      class SecretArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_secret_arn, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("SecretArn")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The mutual TLS authentication configuration of the ingress endpoint
      # resource.
      class TlsAuthConfiguration
        getter value : AWS::MailManager::TlsAuthConfiguration

        def initialize(@value : AWS::MailManager::TlsAuthConfiguration)
        end

        include Readers
        override_variant_reader(as_tls_auth_configuration, AWS::MailManager::TlsAuthConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("TlsAuthConfiguration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::SmtpPassword | Variants::SecretArn | Variants::TlsAuthConfiguration | Unknown

    define_variant_factories(
      {smtp_password, SmtpPassword, ::String},
      {secret_arn, SecretArn, ::String},
      {tls_auth_configuration, TlsAuthConfiguration, AWS::MailManager::TlsAuthConfiguration},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "SmtpPassword"         then Variants::SmtpPassword.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "SecretArn"            then Variants::SecretArn.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "TlsAuthConfiguration" then Variants::TlsAuthConfiguration.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::TlsAuthConfiguration))
                 else                             (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IngressPointConfiguration", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IngressPointConfiguration", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The password configuration of the ingress endpoint resource.
  class IngressPointPasswordConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The current password expiry timestamp of the ingress endpoint
    # resource.
    member smtp_password_version : ::String, "SmtpPasswordVersion"

    # The previous password version of the ingress endpoint resource.
    member previous_smtp_password_version : ::String, "PreviousSmtpPasswordVersion"

    # The previous password expiry timestamp of the ingress endpoint
    # resource.
    member previous_smtp_password_expiry_timestamp : ::Time, "PreviousSmtpPasswordExpiryTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressPointStatus, IngressPointStatus,
    {Provisioning, "PROVISIONING", ""},
    {Deprovisioning, "DEPROVISIONING", ""},
    {Updating, "UPDATING", ""},
    {Active, "ACTIVE", ""},
    {Closed, "CLOSED", ""},
    {Failed, "FAILED", ""},
    {AssociatedVpcEndpointDoesNotExist, "ASSOCIATED_VPC_ENDPOINT_DOES_NOT_EXIST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressPointStatusToUpdate, IngressPointStatusToUpdate,
    {Active, "ACTIVE", ""},
    {Closed, "CLOSED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressPointType, IngressPointType,
    {Open, "OPEN", ""},
    {Auth, "AUTH", ""},
    {Mtls, "MTLS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressStringEmailAttribute, IngressStringEmailAttribute,
    {Recipient, "RECIPIENT", ""},
  )

  # The structure for a string based condition matching on the incoming
  # mail.
  class IngressStringExpression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The left hand side argument of a string condition expression.
    member evaluate : AWS::MailManager::IngressStringToEvaluate::Type, "Evaluate", converter: AWS::MailManager::IngressStringToEvaluate, required: true

    # **Required.**
    # The matching operator for a string condition expression.
    member operator : (AWS::MailManager::IngressStringOperator | ::String), "Operator", converter: AWS::MailManager::Converters::IngressStringOperator, required: true

    # **Required.**
    # The right hand side argument of a string condition expression.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressStringOperator, IngressStringOperator,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
    {StartsWith, "STARTS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
    {Contains, "CONTAINS", ""},
  )

  # The union type representing the allowed types for the left hand side of a
  # string condition.
  module IngressStringToEvaluate
    module Readers
      define_variant_readers(
        {as_attribute, Variants::Attribute, (AWS::MailManager::IngressStringEmailAttribute | ::String)},
        {as_analysis, Variants::Analysis, AWS::MailManager::IngressAnalysis},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The enum type representing the allowed attribute types for a string
      # condition.
      class Attribute
        getter value : (AWS::MailManager::IngressStringEmailAttribute | ::String)

        def initialize(@value : (AWS::MailManager::IngressStringEmailAttribute | ::String))
        end

        include Readers
        override_variant_reader(as_attribute, (AWS::MailManager::IngressStringEmailAttribute | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Attribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The structure type for a string condition stating the Add On ARN and
      # its returned value.
      class Analysis
        getter value : AWS::MailManager::IngressAnalysis

        def initialize(@value : AWS::MailManager::IngressAnalysis)
        end

        include Readers
        override_variant_reader(as_analysis, AWS::MailManager::IngressAnalysis)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Analysis")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Attribute | Variants::Analysis | Unknown

    define_variant_factories(
      {attribute, Attribute, (AWS::MailManager::IngressStringEmailAttribute | ::String)},
      {analysis, Analysis, AWS::MailManager::IngressAnalysis},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Attribute" then Variants::Attribute.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::IngressStringEmailAttribute | ::String)))
                 when "Analysis"  then Variants::Analysis.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::IngressAnalysis))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IngressStringToEvaluate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IngressStringToEvaluate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressTlsAttribute, IngressTlsAttribute,
    {TlsProtocol, "TLS_PROTOCOL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressTlsProtocolAttribute, IngressTlsProtocolAttribute,
    {Tls12, "TLS1_2", ""},
    {Tls13, "TLS1_3", ""},
  )

  # The structure for a TLS related condition matching on the incoming mail.
  class IngressTlsProtocolExpression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The left hand side argument of a TLS condition expression.
    member evaluate : AWS::MailManager::IngressTlsProtocolToEvaluate::Type, "Evaluate", converter: AWS::MailManager::IngressTlsProtocolToEvaluate, required: true

    # **Required.**
    # The matching operator for a TLS condition expression.
    member operator : (AWS::MailManager::IngressTlsProtocolOperator | ::String), "Operator", converter: AWS::MailManager::Converters::IngressTlsProtocolOperator, required: true

    # **Required.**
    # The right hand side argument of a TLS condition expression.
    member value : (AWS::MailManager::IngressTlsProtocolAttribute | ::String), "Value", converter: AWS::MailManager::Converters::IngressTlsProtocolAttribute, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IngressTlsProtocolOperator, IngressTlsProtocolOperator,
    {MinimumTlsVersion, "MINIMUM_TLS_VERSION", ""},
    {Is, "IS", ""},
  )

  # The union type representing the allowed types for the left hand side of a
  # TLS condition.
  module IngressTlsProtocolToEvaluate
    module Readers
      define_variant_readers(
        {as_attribute, Variants::Attribute, (AWS::MailManager::IngressTlsAttribute | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The enum type representing the allowed attribute types for the TLS
      # condition.
      class Attribute
        getter value : (AWS::MailManager::IngressTlsAttribute | ::String)

        def initialize(@value : (AWS::MailManager::IngressTlsAttribute | ::String))
        end

        include Readers
        override_variant_reader(as_attribute, (AWS::MailManager::IngressTlsAttribute | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Attribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Attribute | Unknown

    define_variant_factories(
      {attribute, Attribute, (AWS::MailManager::IngressTlsAttribute | ::String)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Attribute" then Variants::Attribute.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::IngressTlsAttribute | ::String)))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IngressTlsProtocolToEvaluate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IngressTlsProtocolToEvaluate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The action to invoke an Amazon Web Services Lambda function for
  # processing the email.
  class InvokeLambdaAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda function to invoke.
    member function_arn : ::String, "FunctionArn", required: true

    # **Required.**
    # The invocation type of the Lambda function. Use EVENT for asynchronous
    # invocation or REQUEST_RESPONSE for synchronous invocation.
    member invocation_type : (AWS::MailManager::LambdaInvocationType | ::String), "InvocationType", converter: AWS::MailManager::Converters::LambdaInvocationType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to use to invoke the
    # Lambda function.
    member role_arn : ::String, "RoleArn", required: true

    # A policy that states what to do in the case of failure. The action
    # will fail if there are configuration errors. For example, the Amazon
    # Web Services Lambda function no longer exists.
    member action_failure_policy : (AWS::MailManager::ActionFailurePolicy | ::String), "ActionFailurePolicy", converter: AWS::MailManager::Converters::ActionFailurePolicy

    # The maximum time in minutes that the email processing can be retried
    # if the Lambda invocation fails. The maximum value is 2160 minutes (36
    # hours).
    member retry_time_minutes : ::Int32, "RetryTimeMinutes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::IpType, IpType,
    {Ipv4, "IPV4", ""},
    {DualStack, "DUAL_STACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::LambdaInvocationType, LambdaInvocationType,
    {Event, "EVENT", ""},
    {RequestResponse, "REQUEST_RESPONSE", ""},
  )

  # The Amazon Web Services Lambda function that generates the reply.
  class LambdaReplyEngine
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda function to invoke.
    member function_arn : ::String, "FunctionArn", required: true

    define_shape_methods
  end

  class ListAddonInstancesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If you received a pagination token from a previous call to this API,
    # you can provide it here to continue paginating through the next page
    # of results.
    member next_token : ::String, "NextToken"

    # The maximum number of ingress endpoint resources that are returned per
    # call. You can use NextToken to obtain further ingress endpoints.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  class ListAddonInstancesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of ingress endpoints.
    member addon_instances : ::Array(AWS::MailManager::AddonInstance), "AddonInstances"

    # If NextToken is returned, there are more results available. The value
    # of NextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAddonSubscriptionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If you received a pagination token from a previous call to this API,
    # you can provide it here to continue paginating through the next page
    # of results.
    member next_token : ::String, "NextToken"

    # The maximum number of ingress endpoint resources that are returned per
    # call. You can use NextToken to obtain further ingress endpoints.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  class ListAddonSubscriptionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of ingress endpoints.
    member addon_subscriptions : ::Array(AWS::MailManager::AddonSubscription), "AddonSubscriptions"

    # If NextToken is returned, there are more results available. The value
    # of NextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAddressListImportJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the address list for listing import jobs.
    member address_list_id : ::String, "AddressListId", required: true

    # If you received a pagination token from a previous call to this API,
    # you can provide it here to continue paginating through the next page
    # of results.
    member next_token : ::String, "NextToken"

    # The maximum number of import jobs that are returned per call. You can
    # use NextToken to retrieve the next page of jobs.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  class ListAddressListImportJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of import jobs.
    member import_jobs : ::Array(AWS::MailManager::ImportJob), "ImportJobs", required: true

    # If NextToken is returned, there are more results available. The value
    # of NextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " import_jobs="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAddressListsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If you received a pagination token from a previous call to this API,
    # you can provide it here to continue paginating through the next page
    # of results.
    member next_token : ::String, "NextToken"

    # The maximum number of address list resources that are returned per
    # call. You can use NextToken to retrieve the next page of address
    # lists.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  class ListAddressListsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of address lists.
    member address_lists : ::Array(AWS::MailManager::AddressList), "AddressLists", required: true

    # If NextToken is returned, there are more results available. The value
    # of NextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The request to list archive export jobs in your account.
  class ListArchiveExportsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the archive.
    member archive_id : ::String, "ArchiveId", required: true

    # If NextToken is returned, there are more results available. The value
    # of NextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    # The maximum number of archive export jobs that are returned per call.
    # You can use NextToken to obtain further pages of archives.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  # The response containing a list of archive export jobs and their
  # statuses.
  class ListArchiveExportsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of export job identifiers and statuses.
    member exports : ::Array(AWS::MailManager::ExportSummary), "Exports"

    # If present, use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The request to list archive search jobs in your account.
  class ListArchiveSearchesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the archive.
    member archive_id : ::String, "ArchiveId", required: true

    # If NextToken is returned, there are more results available. The value
    # of NextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    # The maximum number of archive search jobs that are returned per call.
    # You can use NextToken to obtain further pages of archives.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  # The response containing a list of archive search jobs and their
  # statuses.
  class ListArchiveSearchesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of search job identifiers and statuses.
    member searches : ::Array(AWS::MailManager::SearchSummary), "Searches"

    # If present, use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The request to list email archives in your account.
  class ListArchivesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If NextToken is returned, there are more results available. The value
    # of NextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    # The maximum number of archives that are returned per call. You can use
    # NextToken to obtain further pages of archives.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  # The response containing a list of your email archives.
  class ListArchivesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of archive details.
    member archives : ::Array(AWS::MailManager::Archive), "Archives", required: true

    # If present, use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIngressPointsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of ingress endpoint resources that are returned per
    # call. You can use NextToken to obtain further ingress endpoints.
    member page_size : ::Int32, "PageSize"

    # If you received a pagination token from a previous call to this API,
    # you can provide it here to continue paginating through the next page
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIngressPointsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of ingress endpoints.
    member ingress_points : ::Array(AWS::MailManager::IngressPoint), "IngressPoints"

    # If NextToken is returned, there are more results available. The value
    # of NextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMembersOfAddressListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the address list to list the addresses from.
    member address_list_id : ::String, "AddressListId", required: true

    # Filter to be used to limit the results.
    member filter : AWS::MailManager::AddressFilter, "Filter"

    # If you received a pagination token from a previous call to this API,
    # you can provide it here to continue paginating through the next page
    # of results.
    member next_token : ::String, "NextToken"

    # The maximum number of address list members that are returned per call.
    # You can use NextToken to retrieve the next page of members.
    member page_size : ::Int32, "PageSize"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address_list_id="
      @address_list_id.inspect(io)
      io << ", filter="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ", page_size="
      @page_size.inspect(io)
      io << ">"
    end
  end

  class ListMembersOfAddressListResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of addresses.
    member addresses : ::Array(AWS::MailManager::SavedAddress), "Addresses", required: true

    # If NextToken is returned, there are more results available. The value
    # of NextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " addresses="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListRelaysRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of relays to be returned in one request.
    member page_size : ::Int32, "PageSize"

    # If you received a pagination token from a previous call to this API,
    # you can provide it here to continue paginating through the next page
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRelaysResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of returned relays.
    member relays : ::Array(AWS::MailManager::Relay), "Relays", required: true

    # If NextToken is returned, there are more results available. The value
    # of NextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRuleSetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The filters to apply to the list. Each key is a filter name and each
    # value is a filter value. The only supported key is
    # `CONTAINS_ACTION_TYPE`. For example, the key `CONTAINS_ACTION_TYPE`
    # with the value `REPLY` returns only the rule sets that contain at
    # least one Reply action.
    member filter : ::Hash((AWS::MailManager::RuleSetFilterKey | ::String), ::String), "Filter", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::MailManager::RuleSetFilterKey, AWS::JSON::IdentityConverter(::String))

    # If you received a pagination token from a previous call to this API,
    # you can provide it here to continue paginating through the next page
    # of results.
    member next_token : ::String, "NextToken"

    # The maximum number of rule set resources that are returned per call.
    # You can use NextToken to obtain further rule sets.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  class ListRuleSetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of rule sets.
    member rule_sets : ::Array(AWS::MailManager::RuleSet), "RuleSets", required: true

    # If NextToken is returned, there are more results available. The value
    # of NextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to retrieve tags from.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tags used to organize, track, or control access for the resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Array(AWS::MailManager::Tag), "Tags", required: true

    define_shape_methods
  end

  class ListTrafficPoliciesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of traffic policy resources that are returned per
    # call. You can use NextToken to obtain further traffic policies.
    member page_size : ::Int32, "PageSize"

    # If you received a pagination token from a previous call to this API,
    # you can provide it here to continue paginating through the next page
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTrafficPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of traffic policies.
    member traffic_policies : ::Array(AWS::MailManager::TrafficPolicy), "TrafficPolicies"

    # If NextToken is returned, there are more results available. The value
    # of NextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::MailFrom, MailFrom,
    {Replace, "REPLACE", ""},
    {Preserve, "PRESERVE", ""},
  )

  # The textual body content of an email message.
  class MessageBody
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The plain text body content of the message.
    member text : ::String, "Text"

    # The HTML body content of the message.
    member html : ::String, "Html"

    # A flag indicating if the email was malformed.
    member message_malformed : ::Bool, "MessageMalformed"

    define_shape_methods
  end

  # The metadata about the email.
  class Metadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The timestamp of when the email was received.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the ingress endpoint through which the email was received.
    member ingress_point_id : ::String, "IngressPointId"

    # The ID of the traffic policy that was in effect when the email was
    # received.
    member traffic_policy_id : ::String, "TrafficPolicyId"

    # The ID of the rule set that processed the email.
    member rule_set_id : ::String, "RuleSetId"

    # The name of the host from which the email was received.
    member sender_hostname : ::String, "SenderHostname"

    # The IP address of the host from which the email was received.
    member sender_ip_address : ::String, "SenderIpAddress"

    # The TLS cipher suite used to communicate with the host from which the
    # email was received.
    member tls_cipher_suite : ::String, "TlsCipherSuite"

    # The TLS protocol used to communicate with the host from which the
    # email was received.
    member tls_protocol : ::String, "TlsProtocol"

    # The name of the API call used when sent through a configuration set
    # with archiving enabled.
    member sending_method : ::String, "SendingMethod"

    # The identity name used to authorize the sending action when sent
    # through a configuration set with archiving enabled.
    member source_identity : ::String, "SourceIdentity"

    # The name of the dedicated IP pool used when sent through a
    # configuration set with archiving enabled.
    member sending_pool : ::String, "SendingPool"

    # The name of the configuration set used when sent through a
    # configuration set with archiving enabled.
    member configuration_set : ::String, "ConfigurationSet"

    # Specifies the archived email source, identified by either a Rule Set's
    # ARN with an Archive action, or a Configuration Set's Archive ARN.
    member source_arn : ::String, "SourceArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " timestamp="
      @timestamp.inspect(io)
      io << ", ingress_point_id="
      @ingress_point_id.inspect(io)
      io << ", traffic_policy_id="
      @traffic_policy_id.inspect(io)
      io << ", rule_set_id="
      @rule_set_id.inspect(io)
      io << ", sender_hostname="
      @sender_hostname.inspect(io)
      io << ", sender_ip_address="
      io << "[REDACTED]"
      io << ", tls_cipher_suite="
      @tls_cipher_suite.inspect(io)
      io << ", tls_protocol="
      @tls_protocol.inspect(io)
      io << ", sending_method="
      @sending_method.inspect(io)
      io << ", source_identity="
      @source_identity.inspect(io)
      io << ", sending_pool="
      @sending_pool.inspect(io)
      io << ", configuration_set="
      @configuration_set.inspect(io)
      io << ", source_arn="
      @source_arn.inspect(io)
      io << ">"
    end
  end

  # The network type (IPv4-only, Dual-Stack, PrivateLink) of the ingress
  # endpoint resource.
  module NetworkConfiguration
    module Readers
      define_variant_readers(
        {as_public_network_configuration, Variants::PublicNetworkConfiguration, AWS::MailManager::PublicNetworkConfiguration},
        {as_private_network_configuration, Variants::PrivateNetworkConfiguration, AWS::MailManager::PrivateNetworkConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Specifies the network configuration for the public ingress point.
      class PublicNetworkConfiguration
        getter value : AWS::MailManager::PublicNetworkConfiguration

        def initialize(@value : AWS::MailManager::PublicNetworkConfiguration)
        end

        include Readers
        override_variant_reader(as_public_network_configuration, AWS::MailManager::PublicNetworkConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("PublicNetworkConfiguration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Specifies the network configuration for the private ingress point.
      class PrivateNetworkConfiguration
        getter value : AWS::MailManager::PrivateNetworkConfiguration

        def initialize(@value : AWS::MailManager::PrivateNetworkConfiguration)
        end

        include Readers
        override_variant_reader(as_private_network_configuration, AWS::MailManager::PrivateNetworkConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("PrivateNetworkConfiguration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::PublicNetworkConfiguration | Variants::PrivateNetworkConfiguration | Unknown

    define_variant_factories(
      {public_network_configuration, PublicNetworkConfiguration, AWS::MailManager::PublicNetworkConfiguration},
      {private_network_configuration, PrivateNetworkConfiguration, AWS::MailManager::PrivateNetworkConfiguration},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "PublicNetworkConfiguration"  then Variants::PublicNetworkConfiguration.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::PublicNetworkConfiguration))
                 when "PrivateNetworkConfiguration" then Variants::PrivateNetworkConfiguration.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::PrivateNetworkConfiguration))
                 else                                    (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("NetworkConfiguration", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("NetworkConfiguration", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Explicitly indicate that the relay destination server does not require
  # SMTP credential authentication.
  class NoAuthentication
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The email traffic filtering conditions which are contained in a traffic
  # policy resource.
  module PolicyCondition
    module Readers
      define_variant_readers(
        {as_string_expression, Variants::StringExpression, AWS::MailManager::IngressStringExpression},
        {as_ip_expression, Variants::IpExpression, AWS::MailManager::IngressIpv4Expression},
        {as_ipv6_expression, Variants::Ipv6Expression, AWS::MailManager::IngressIpv6Expression},
        {as_tls_expression, Variants::TlsExpression, AWS::MailManager::IngressTlsProtocolExpression},
        {as_boolean_expression, Variants::BooleanExpression, AWS::MailManager::IngressBooleanExpression},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # This represents a string based condition matching on the incoming
      # mail. It performs the string operation configured in 'Operator' and
      # evaluates the 'Protocol' object against the 'Value'.
      class StringExpression
        getter value : AWS::MailManager::IngressStringExpression

        def initialize(@value : AWS::MailManager::IngressStringExpression)
        end

        include Readers
        override_variant_reader(as_string_expression, AWS::MailManager::IngressStringExpression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("StringExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This represents an IP based condition matching on the incoming mail.
      # It performs the operation configured in 'Operator' and evaluates the
      # 'Protocol' object against the 'Value'.
      class IpExpression
        getter value : AWS::MailManager::IngressIpv4Expression

        def initialize(@value : AWS::MailManager::IngressIpv4Expression)
        end

        include Readers
        override_variant_reader(as_ip_expression, AWS::MailManager::IngressIpv4Expression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("IpExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This represents an IPv6 based condition matching on the incoming mail.
      # It performs the operation configured in 'Operator' and evaluates the
      # 'Protocol' object against the 'Value'.
      class Ipv6Expression
        getter value : AWS::MailManager::IngressIpv6Expression

        def initialize(@value : AWS::MailManager::IngressIpv6Expression)
        end

        include Readers
        override_variant_reader(as_ipv6_expression, AWS::MailManager::IngressIpv6Expression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Ipv6Expression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This represents a TLS based condition matching on the incoming mail.
      # It performs the operation configured in 'Operator' and evaluates the
      # 'Protocol' object against the 'Value'.
      class TlsExpression
        getter value : AWS::MailManager::IngressTlsProtocolExpression

        def initialize(@value : AWS::MailManager::IngressTlsProtocolExpression)
        end

        include Readers
        override_variant_reader(as_tls_expression, AWS::MailManager::IngressTlsProtocolExpression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("TlsExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This represents a boolean type condition matching on the incoming
      # mail. It performs the boolean operation configured in 'Operator' and
      # evaluates the 'Protocol' object against the 'Value'.
      class BooleanExpression
        getter value : AWS::MailManager::IngressBooleanExpression

        def initialize(@value : AWS::MailManager::IngressBooleanExpression)
        end

        include Readers
        override_variant_reader(as_boolean_expression, AWS::MailManager::IngressBooleanExpression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("BooleanExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::StringExpression | Variants::IpExpression | Variants::Ipv6Expression | Variants::TlsExpression | Variants::BooleanExpression | Unknown

    define_variant_factories(
      {string_expression, StringExpression, AWS::MailManager::IngressStringExpression},
      {ip_expression, IpExpression, AWS::MailManager::IngressIpv4Expression},
      {ipv6_expression, Ipv6Expression, AWS::MailManager::IngressIpv6Expression},
      {tls_expression, TlsExpression, AWS::MailManager::IngressTlsProtocolExpression},
      {boolean_expression, BooleanExpression, AWS::MailManager::IngressBooleanExpression},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "StringExpression"  then Variants::StringExpression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::IngressStringExpression))
                 when "IpExpression"      then Variants::IpExpression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::IngressIpv4Expression))
                 when "Ipv6Expression"    then Variants::Ipv6Expression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::IngressIpv6Expression))
                 when "TlsExpression"     then Variants::TlsExpression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::IngressTlsProtocolExpression))
                 when "BooleanExpression" then Variants::BooleanExpression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::IngressBooleanExpression))
                 else                          (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("PolicyCondition", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("PolicyCondition", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The structure containing traffic policy conditions and actions.
  class PolicyStatement
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of conditions to apply to incoming messages for filtering
    # email traffic.
    member conditions : ::Array(AWS::MailManager::PolicyCondition::Type), "Conditions", converter: AWS::MailManager::PolicyCondition::JSONArrayConverter, required: true

    # **Required.**
    # The action that informs a traffic policy resource to either allow or
    # block the email if it matches a condition in the policy statement.
    member action : (AWS::MailManager::AcceptAction | ::String), "Action", converter: AWS::MailManager::Converters::AcceptAction, required: true

    define_shape_methods
  end

  # Specifies the network configuration for the private ingress point.
  class PrivateNetworkConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the VPC endpoint to associate with this private
    # ingress point.
    member vpc_endpoint_id : ::String, "VpcEndpointId", required: true

    define_shape_methods
  end

  # Specifies the network configuration for the public ingress point.
  class PublicNetworkConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IP address type for the public ingress point. Valid values are
    # IPV4 and DUAL_STACK.
    member ip_type : (AWS::MailManager::IpType | ::String), "IpType", default: AWS::MailManager::IpType::Ipv4, converter: AWS::MailManager::Converters::IpType, required: true

    define_shape_methods
  end

  class RegisterMemberToAddressListRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the address list where the address should be
    # added.
    member address_list_id : ::String, "AddressListId", required: true

    # **Required.**
    # The address to be added to the address list.
    member address : ::String, "Address", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address_list_id="
      @address_list_id.inspect(io)
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RegisterMemberToAddressListResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The relay resource that can be used as a rule to relay receiving emails
  # to the destination relay server.
  class Relay
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique relay identifier.
    member relay_id : ::String, "RelayId"

    # The unique relay name.
    member relay_name : ::String, "RelayName"

    # The timestamp of when the relay was last modified.
    member last_modified_timestamp : ::Time, "LastModifiedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The action relays the email via SMTP to another specific SMTP server.
  class RelayAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the relay resource to be used when relaying an
    # email.
    member relay : ::String, "Relay", required: true

    # A policy that states what to do in the case of failure. The action
    # will fail if there are configuration errors. For example, the
    # specified relay has been deleted.
    member action_failure_policy : (AWS::MailManager::ActionFailurePolicy | ::String), "ActionFailurePolicy", converter: AWS::MailManager::Converters::ActionFailurePolicy

    # This action specifies whether to preserve or replace original mail
    # from address while relaying received emails to a destination server.
    member mail_from : (AWS::MailManager::MailFrom | ::String), "MailFrom", converter: AWS::MailManager::Converters::MailFrom

    define_shape_methods
  end

  # Authentication for the relay destination server—specify the secretARN
  # where the SMTP credentials are stored, or specify an empty
  # NoAuthentication structure if the relay destination server does not
  # require SMTP credential authentication.
  module RelayAuthentication
    module Readers
      define_variant_readers(
        {as_secret_arn, Variants::SecretArn, ::String},
        {as_no_authentication, Variants::NoAuthentication, AWS::MailManager::NoAuthentication},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The ARN of the secret created in secrets manager where the relay
      # server's SMTP credentials are stored.
      class SecretArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_secret_arn, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("SecretArn")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Keep an empty structure if the relay destination server does not
      # require SMTP credential authentication.
      class NoAuthentication
        getter value : AWS::MailManager::NoAuthentication

        def initialize(@value : AWS::MailManager::NoAuthentication)
        end

        include Readers
        override_variant_reader(as_no_authentication, AWS::MailManager::NoAuthentication)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("NoAuthentication")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::SecretArn | Variants::NoAuthentication | Unknown

    define_variant_factories(
      {secret_arn, SecretArn, ::String},
      {no_authentication, NoAuthentication, AWS::MailManager::NoAuthentication},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "SecretArn"        then Variants::SecretArn.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "NoAuthentication" then Variants::NoAuthentication.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::NoAuthentication))
                 else                         (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RelayAuthentication", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RelayAuthentication", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # This action replaces the email envelope recipients with the given list
  # of recipients. If the condition of this action applies only to a subset
  # of recipients, only those recipients are replaced with the recipients
  # specified in the action. The message contents and headers are unaffected
  # by this action, only the envelope recipients are updated.
  class ReplaceRecipientAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # This action specifies the replacement recipient email addresses to
    # insert.
    member replace_with : ::Array(::String), "ReplaceWith"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " replace_with="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The action to reply to the sender of the email. When executed, this
  # action sends the email to the engine that you specify. The engine
  # generates the reply, or tells the action not to send a reply. The action
  # sends the reply with Amazon SES.
  #
  # The action does not send a reply if the sender of the email is not
  # authenticated, or if the email is an automatic message, such as a bulk
  # or auto-submitted email.
  #
  # A rule can have one Reply action. A rule set can have up to 10 Reply
  # actions.
  class ReplyAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to use to invoke the
    # engine and to send the reply.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The engine that generates the reply.
    member engine : AWS::MailManager::ReplyEngine::Type, "Engine", converter: AWS::MailManager::ReplyEngine, required: true

    # **Required.**
    # The email address that the reply is sent from. You can include a
    # display name. For example, `Example Support `. The value can have a
    # maximum of 998 characters and cannot contain carriage returns or line
    # feeds.
    member from_email_address : ::String, "FromEmailAddress", required: true

    # A policy that states what to do in the case of failure. The action
    # will fail if there are configuration errors. For example, the engine
    # no longer exists.
    member action_failure_policy : (AWS::MailManager::ActionFailurePolicy | ::String), "ActionFailurePolicy", converter: AWS::MailManager::Converters::ActionFailurePolicy

    # The maximum time in minutes that the email processing can be retried
    # if the reply fails. The maximum value is 2160 minutes (36 hours).
    member retry_time_minutes : ::Int32, "RetryTimeMinutes"

    # The name of the Amazon SES configuration set to use when sending the
    # reply.
    member configuration_set_name : ::String, "ConfigurationSetName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_arn="
      @role_arn.inspect(io)
      io << ", engine="
      @engine.inspect(io)
      io << ", from_email_address="
      io << "[REDACTED]"
      io << ", action_failure_policy="
      @action_failure_policy.inspect(io)
      io << ", retry_time_minutes="
      @retry_time_minutes.inspect(io)
      io << ", configuration_set_name="
      @configuration_set_name.inspect(io)
      io << ">"
    end
  end

  # The engine that generates the reply. You must specify exactly one member.
  module ReplyEngine
    module Readers
      define_variant_readers(
        {as_lambda, Variants::Lambda, AWS::MailManager::LambdaReplyEngine},
        {as_agent_core_runtime, Variants::AgentCoreRuntime, AWS::MailManager::AgentCoreRuntimeReplyEngine},
        {as_agent_core_harness, Variants::AgentCoreHarness, AWS::MailManager::AgentCoreHarnessReplyEngine},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An Amazon Web Services Lambda function that generates the reply.
      class Lambda
        getter value : AWS::MailManager::LambdaReplyEngine

        def initialize(@value : AWS::MailManager::LambdaReplyEngine)
        end

        include Readers
        override_variant_reader(as_lambda, AWS::MailManager::LambdaReplyEngine)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Lambda")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An Amazon Bedrock AgentCore Runtime that generates the reply.
      class AgentCoreRuntime
        getter value : AWS::MailManager::AgentCoreRuntimeReplyEngine

        def initialize(@value : AWS::MailManager::AgentCoreRuntimeReplyEngine)
        end

        include Readers
        override_variant_reader(as_agent_core_runtime, AWS::MailManager::AgentCoreRuntimeReplyEngine)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("AgentCoreRuntime")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An Amazon Bedrock AgentCore harness that generates the reply.
      class AgentCoreHarness
        getter value : AWS::MailManager::AgentCoreHarnessReplyEngine

        def initialize(@value : AWS::MailManager::AgentCoreHarnessReplyEngine)
        end

        include Readers
        override_variant_reader(as_agent_core_harness, AWS::MailManager::AgentCoreHarnessReplyEngine)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("AgentCoreHarness")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Lambda | Variants::AgentCoreRuntime | Variants::AgentCoreHarness | Unknown

    define_variant_factories(
      {lambda, Lambda, AWS::MailManager::LambdaReplyEngine},
      {agent_core_runtime, AgentCoreRuntime, AWS::MailManager::AgentCoreRuntimeReplyEngine},
      {agent_core_harness, AgentCoreHarness, AWS::MailManager::AgentCoreHarnessReplyEngine},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Lambda"           then Variants::Lambda.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::LambdaReplyEngine))
                 when "AgentCoreRuntime" then Variants::AgentCoreRuntime.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::AgentCoreRuntimeReplyEngine))
                 when "AgentCoreHarness" then Variants::AgentCoreHarness.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::AgentCoreHarnessReplyEngine))
                 else                         (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ReplyEngine", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ReplyEngine", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs when a requested resource is not found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RetentionPeriod, RetentionPeriod,
    {ThreeMonths, "THREE_MONTHS", ""},
    {SixMonths, "SIX_MONTHS", ""},
    {NineMonths, "NINE_MONTHS", ""},
    {OneYear, "ONE_YEAR", ""},
    {EighteenMonths, "EIGHTEEN_MONTHS", ""},
    {TwoYears, "TWO_YEARS", ""},
    {ThirtyMonths, "THIRTY_MONTHS", ""},
    {ThreeYears, "THREE_YEARS", ""},
    {FourYears, "FOUR_YEARS", ""},
    {FiveYears, "FIVE_YEARS", ""},
    {SixYears, "SIX_YEARS", ""},
    {SevenYears, "SEVEN_YEARS", ""},
    {EightYears, "EIGHT_YEARS", ""},
    {NineYears, "NINE_YEARS", ""},
    {TenYears, "TEN_YEARS", ""},
    {Permanent, "PERMANENT", ""},
  )

  # A result row containing metadata for an archived email message.
  class Row
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the archived message.
    member archived_message_id : ::String, "ArchivedMessageId"

    # The timestamp of when the email was received.
    member received_timestamp : ::Time, "ReceivedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The date the email was sent.
    member date : ::String, "Date"

    # The email addresses in the To header.
    member to : ::String, "To"

    # The email address of the sender.
    member from : ::String, "From"

    # The email addresses in the CC header.
    member cc : ::String, "Cc"

    # The subject header value of the email.
    member subject : ::String, "Subject"

    # The unique message ID of the email.
    member message_id : ::String, "MessageId"

    # A flag indicating if the email has attachments.
    member has_attachments : ::Bool, "HasAttachments"

    # The received headers from the email delivery path.
    member received_headers : ::Array(::String), "ReceivedHeaders"

    # The email message ID this is a reply to.
    member in_reply_to : ::String, "InReplyTo"

    # The email addresses in the Reply-To header. The list has at most 100
    # entries.
    member reply_to : ::Array(::String), "ReplyTo"

    # The message IDs in the References header. The list has at most 100
    # entries.
    member references : ::Array(::String), "References"

    # The user agent that sent the email.
    member x_mailer : ::String, "XMailer"

    # The original user agent that sent the email.
    member x_original_mailer : ::String, "XOriginalMailer"

    # The priority level of the email.
    member x_priority : ::String, "XPriority"

    # The ID of the ingress endpoint through which the email was received.
    member ingress_point_id : ::String, "IngressPointId"

    # The name of the host from which the email was received.
    member sender_hostname : ::String, "SenderHostname"

    # - Mail archived with Mail Manager: The IP address of the client that
    #   connects to the ingress endpoint.
    # - Mail sent through a configuration set with the archiving option
    #   enabled: The IP address of the client that makes the SendEmail API
    #   call.
    member sender_ip_address : ::String, "SenderIpAddress"

    # The SMTP envelope information of the email.
    member envelope : AWS::MailManager::Envelope, "Envelope"

    # Specifies the archived email source, identified by either a Rule Set's
    # ARN with an Archive action, or a Configuration Set's Archive ARN.
    member source_arn : ::String, "SourceArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " archived_message_id="
      @archived_message_id.inspect(io)
      io << ", received_timestamp="
      @received_timestamp.inspect(io)
      io << ", date="
      @date.inspect(io)
      io << ", to="
      @to.inspect(io)
      io << ", from="
      @from.inspect(io)
      io << ", cc="
      @cc.inspect(io)
      io << ", subject="
      @subject.inspect(io)
      io << ", message_id="
      @message_id.inspect(io)
      io << ", has_attachments="
      @has_attachments.inspect(io)
      io << ", received_headers="
      @received_headers.inspect(io)
      io << ", in_reply_to="
      @in_reply_to.inspect(io)
      io << ", reply_to="
      @reply_to.inspect(io)
      io << ", references="
      @references.inspect(io)
      io << ", x_mailer="
      @x_mailer.inspect(io)
      io << ", x_original_mailer="
      @x_original_mailer.inspect(io)
      io << ", x_priority="
      @x_priority.inspect(io)
      io << ", ingress_point_id="
      @ingress_point_id.inspect(io)
      io << ", sender_hostname="
      @sender_hostname.inspect(io)
      io << ", sender_ip_address="
      io << "[REDACTED]"
      io << ", envelope="
      @envelope.inspect(io)
      io << ", source_arn="
      @source_arn.inspect(io)
      io << ">"
    end
  end

  # A rule contains conditions, "unless conditions" and actions. For each
  # envelope recipient of an email, if all conditions match and none of the
  # "unless conditions" match, then all of the actions are executed
  # sequentially. Conditions on `TO` or `CC` check the message headers,
  # which are the same for every recipient; use `RECIPIENT` to evaluate each
  # recipient separately. If no conditions are provided, the rule always
  # applies and the actions are implicitly executed. If only "unless
  # conditions" are provided, the rule applies if the email does not match
  # the evaluation of the "unless conditions".
  class Rule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of actions to execute when the conditions match the incoming
    # email, and none of the "unless conditions" match.
    member actions : ::Array(AWS::MailManager::RuleAction::Type), "Actions", converter: AWS::MailManager::RuleAction::JSONArrayConverter, required: true

    # The user-friendly name of the rule.
    member name : ::String, "Name"

    # The conditions of this rule. All conditions must match the email for
    # the actions to be executed. An empty list of conditions means that all
    # emails match, but are still subject to any "unless conditions"
    member conditions : ::Array(AWS::MailManager::RuleCondition::Type), "Conditions", converter: AWS::MailManager::RuleCondition::JSONArrayConverter

    # The "unless conditions" of this rule. None of the conditions can match
    # the email for the actions to be executed. If any of these conditions
    # do match the email, then the actions are not executed.
    member unless_ : ::Array(AWS::MailManager::RuleCondition::Type), "Unless", converter: AWS::MailManager::RuleCondition::JSONArrayConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " actions="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", conditions="
      io << "[REDACTED]"
      io << ", unless_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The action for a rule to take. Only one of the contained actions can be
  # set.
  module RuleAction
    module Readers
      define_variant_readers(
        {as_drop, Variants::Drop, AWS::MailManager::DropAction},
        {as_relay, Variants::Relay, AWS::MailManager::RelayAction},
        {as_archive, Variants::Archive, AWS::MailManager::ArchiveAction},
        {as_write_to_s3, Variants::WriteToS3, AWS::MailManager::S3Action},
        {as_send, Variants::Send, AWS::MailManager::SendAction},
        {as_add_header, Variants::AddHeader, AWS::MailManager::AddHeaderAction},
        {as_replace_recipient, Variants::ReplaceRecipient, AWS::MailManager::ReplaceRecipientAction},
        {as_deliver_to_mailbox, Variants::DeliverToMailbox, AWS::MailManager::DeliverToMailboxAction},
        {as_deliver_to_q_business, Variants::DeliverToQBusiness, AWS::MailManager::DeliverToQBusinessAction},
        {as_publish_to_sns, Variants::PublishToSns, AWS::MailManager::SnsAction},
        {as_bounce, Variants::Bounce, AWS::MailManager::BounceAction},
        {as_invoke_lambda, Variants::InvokeLambda, AWS::MailManager::InvokeLambdaAction},
        {as_reply, Variants::Reply, AWS::MailManager::ReplyAction},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # This action terminates the evaluation of rules in the rule set.
      class Drop
        getter value : AWS::MailManager::DropAction

        def initialize(@value : AWS::MailManager::DropAction)
        end

        include Readers
        override_variant_reader(as_drop, AWS::MailManager::DropAction)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Drop")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This action relays the email to another SMTP server.
      class Relay
        getter value : AWS::MailManager::RelayAction

        def initialize(@value : AWS::MailManager::RelayAction)
        end

        include Readers
        override_variant_reader(as_relay, AWS::MailManager::RelayAction)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Relay")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This action archives the email. This can be used to deliver an email
      # to an archive.
      class Archive
        getter value : AWS::MailManager::ArchiveAction

        def initialize(@value : AWS::MailManager::ArchiveAction)
        end

        include Readers
        override_variant_reader(as_archive, AWS::MailManager::ArchiveAction)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Archive")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This action writes the MIME content of the email to an S3 bucket.
      class WriteToS3
        getter value : AWS::MailManager::S3Action

        def initialize(@value : AWS::MailManager::S3Action)
        end

        include Readers
        override_variant_reader(as_write_to_s3, AWS::MailManager::S3Action)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("WriteToS3")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This action sends the email to the internet.
      class Send
        getter value : AWS::MailManager::SendAction

        def initialize(@value : AWS::MailManager::SendAction)
        end

        include Readers
        override_variant_reader(as_send, AWS::MailManager::SendAction)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Send")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This action adds a header. This can be used to add arbitrary email
      # headers.
      class AddHeader
        getter value : AWS::MailManager::AddHeaderAction

        def initialize(@value : AWS::MailManager::AddHeaderAction)
        end

        include Readers
        override_variant_reader(as_add_header, AWS::MailManager::AddHeaderAction)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("AddHeader")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The action replaces certain or all recipients with a different set of
      # recipients.
      class ReplaceRecipient
        getter value : AWS::MailManager::ReplaceRecipientAction

        def initialize(@value : AWS::MailManager::ReplaceRecipientAction)
        end

        include Readers
        override_variant_reader(as_replace_recipient, AWS::MailManager::ReplaceRecipientAction)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("ReplaceRecipient")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This action delivers an email to a WorkMail mailbox.
      class DeliverToMailbox
        getter value : AWS::MailManager::DeliverToMailboxAction

        def initialize(@value : AWS::MailManager::DeliverToMailboxAction)
        end

        include Readers
        override_variant_reader(as_deliver_to_mailbox, AWS::MailManager::DeliverToMailboxAction)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("DeliverToMailbox")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This action delivers an email to an Amazon Q Business application for
      # ingestion into its knowledge base.
      class DeliverToQBusiness
        getter value : AWS::MailManager::DeliverToQBusinessAction

        def initialize(@value : AWS::MailManager::DeliverToQBusinessAction)
        end

        include Readers
        override_variant_reader(as_deliver_to_q_business, AWS::MailManager::DeliverToQBusinessAction)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("DeliverToQBusiness")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This action publishes the email content to an Amazon SNS topic.
      class PublishToSns
        getter value : AWS::MailManager::SnsAction

        def initialize(@value : AWS::MailManager::SnsAction)
        end

        include Readers
        override_variant_reader(as_publish_to_sns, AWS::MailManager::SnsAction)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("PublishToSns")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This action sends a bounce response for the email.
      class Bounce
        getter value : AWS::MailManager::BounceAction

        def initialize(@value : AWS::MailManager::BounceAction)
        end

        include Readers
        override_variant_reader(as_bounce, AWS::MailManager::BounceAction)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Bounce")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This action invokes an Amazon Web Services Lambda function to process
      # the email.
      class InvokeLambda
        getter value : AWS::MailManager::InvokeLambdaAction

        def initialize(@value : AWS::MailManager::InvokeLambdaAction)
        end

        include Readers
        override_variant_reader(as_invoke_lambda, AWS::MailManager::InvokeLambdaAction)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("InvokeLambda")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # This action sends a reply to the sender of the email. An engine that
      # you specify generates the reply. The engine is an Amazon Web Services
      # Lambda function or an Amazon Bedrock AgentCore Runtime.
      class Reply
        getter value : AWS::MailManager::ReplyAction

        def initialize(@value : AWS::MailManager::ReplyAction)
        end

        include Readers
        override_variant_reader(as_reply, AWS::MailManager::ReplyAction)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Reply")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Drop | Variants::Relay | Variants::Archive | Variants::WriteToS3 | Variants::Send | Variants::AddHeader | Variants::ReplaceRecipient | Variants::DeliverToMailbox | Variants::DeliverToQBusiness | Variants::PublishToSns | Variants::Bounce | Variants::InvokeLambda | Variants::Reply | Unknown

    define_variant_factories(
      {drop, Drop, AWS::MailManager::DropAction},
      {relay, Relay, AWS::MailManager::RelayAction},
      {archive, Archive, AWS::MailManager::ArchiveAction},
      {write_to_s3, WriteToS3, AWS::MailManager::S3Action},
      {send, Send, AWS::MailManager::SendAction},
      {add_header, AddHeader, AWS::MailManager::AddHeaderAction},
      {replace_recipient, ReplaceRecipient, AWS::MailManager::ReplaceRecipientAction},
      {deliver_to_mailbox, DeliverToMailbox, AWS::MailManager::DeliverToMailboxAction},
      {deliver_to_q_business, DeliverToQBusiness, AWS::MailManager::DeliverToQBusinessAction},
      {publish_to_sns, PublishToSns, AWS::MailManager::SnsAction},
      {bounce, Bounce, AWS::MailManager::BounceAction},
      {invoke_lambda, InvokeLambda, AWS::MailManager::InvokeLambdaAction},
      {reply, Reply, AWS::MailManager::ReplyAction},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Drop"               then Variants::Drop.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::DropAction))
                 when "Relay"              then Variants::Relay.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::RelayAction))
                 when "Archive"            then Variants::Archive.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::ArchiveAction))
                 when "WriteToS3"          then Variants::WriteToS3.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::S3Action))
                 when "Send"               then Variants::Send.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::SendAction))
                 when "AddHeader"          then Variants::AddHeader.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::AddHeaderAction))
                 when "ReplaceRecipient"   then Variants::ReplaceRecipient.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::ReplaceRecipientAction))
                 when "DeliverToMailbox"   then Variants::DeliverToMailbox.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::DeliverToMailboxAction))
                 when "DeliverToQBusiness" then Variants::DeliverToQBusiness.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::DeliverToQBusinessAction))
                 when "PublishToSns"       then Variants::PublishToSns.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::SnsAction))
                 when "Bounce"             then Variants::Bounce.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::BounceAction))
                 when "InvokeLambda"       then Variants::InvokeLambda.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::InvokeLambdaAction))
                 when "Reply"              then Variants::Reply.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::ReplyAction))
                 else                           (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleAction", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleAction", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleAddressListEmailAttribute, RuleAddressListEmailAttribute,
    {Recipient, "RECIPIENT", ""},
    {MailFrom, "MAIL_FROM", ""},
    {Sender, "SENDER", ""},
    {From, "FROM", ""},
    {To, "TO", ""},
    {Cc, "CC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleBooleanEmailAttribute, RuleBooleanEmailAttribute,
    {ReadReceiptRequested, "READ_RECEIPT_REQUESTED", ""},
    {Tls, "TLS", ""},
    {TlsWrapped, "TLS_WRAPPED", ""},
  )

  # A boolean expression to be used in a rule condition.
  class RuleBooleanExpression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The operand on which to perform a boolean condition operation.
    member evaluate : AWS::MailManager::RuleBooleanToEvaluate::Type, "Evaluate", converter: AWS::MailManager::RuleBooleanToEvaluate, required: true

    # **Required.**
    # The matching operator for a boolean condition expression.
    member operator : (AWS::MailManager::RuleBooleanOperator | ::String), "Operator", converter: AWS::MailManager::Converters::RuleBooleanOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleBooleanOperator, RuleBooleanOperator,
    {IsTrue, "IS_TRUE", ""},
    {IsFalse, "IS_FALSE", ""},
  )

  # The union type representing the allowed types of operands for a boolean
  # condition.
  module RuleBooleanToEvaluate
    module Readers
      define_variant_readers(
        {as_attribute, Variants::Attribute, (AWS::MailManager::RuleBooleanEmailAttribute | ::String)},
        {as_analysis, Variants::Analysis, AWS::MailManager::Analysis},
        {as_is_in_address_list, Variants::IsInAddressList, AWS::MailManager::RuleIsInAddressList},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The boolean type representing the allowed attribute types for an
      # email.
      class Attribute
        getter value : (AWS::MailManager::RuleBooleanEmailAttribute | ::String)

        def initialize(@value : (AWS::MailManager::RuleBooleanEmailAttribute | ::String))
        end

        include Readers
        override_variant_reader(as_attribute, (AWS::MailManager::RuleBooleanEmailAttribute | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Attribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The Add On ARN and its returned value to evaluate in a boolean
      # condition expression.
      class Analysis
        getter value : AWS::MailManager::Analysis

        def initialize(@value : AWS::MailManager::Analysis)
        end

        include Readers
        override_variant_reader(as_analysis, AWS::MailManager::Analysis)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Analysis")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The structure representing the address lists and address list
      # attribute that will be used in evaluation of boolean expression.
      class IsInAddressList
        getter value : AWS::MailManager::RuleIsInAddressList

        def initialize(@value : AWS::MailManager::RuleIsInAddressList)
        end

        include Readers
        override_variant_reader(as_is_in_address_list, AWS::MailManager::RuleIsInAddressList)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("IsInAddressList")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Attribute | Variants::Analysis | Variants::IsInAddressList | Unknown

    define_variant_factories(
      {attribute, Attribute, (AWS::MailManager::RuleBooleanEmailAttribute | ::String)},
      {analysis, Analysis, AWS::MailManager::Analysis},
      {is_in_address_list, IsInAddressList, AWS::MailManager::RuleIsInAddressList},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Attribute"       then Variants::Attribute.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::RuleBooleanEmailAttribute | ::String)))
                 when "Analysis"        then Variants::Analysis.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::Analysis))
                 when "IsInAddressList" then Variants::IsInAddressList.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::RuleIsInAddressList))
                 else                        (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleBooleanToEvaluate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleBooleanToEvaluate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The client certificate attribute to evaluate in a rule condition. These
  # attributes are extracted from the client certificate presented during
  # mutual TLS authentication.
  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleClientCertificateAttribute, RuleClientCertificateAttribute,
    {Cn, "CN", ""},
    {SanRfc822Name, "SAN_RFC822_NAME", ""},
    {SanDnsName, "SAN_DNS_NAME", ""},
    {SanDirectoryName, "SAN_DIRECTORY_NAME", ""},
    {SanUniformResourceIdentifier, "SAN_UNIFORM_RESOURCE_IDENTIFIER", ""},
    {SanIpAddress, "SAN_IP_ADDRESS", ""},
    {SanRegisteredId, "SAN_REGISTERED_ID", ""},
    {SerialNumber, "SERIAL_NUMBER", ""},
  )

  # The conditional expression used to evaluate an email for determining if a
  # rule action should be taken.
  module RuleCondition
    module Readers
      define_variant_readers(
        {as_boolean_expression, Variants::BooleanExpression, AWS::MailManager::RuleBooleanExpression},
        {as_string_expression, Variants::StringExpression, AWS::MailManager::RuleStringExpression},
        {as_number_expression, Variants::NumberExpression, AWS::MailManager::RuleNumberExpression},
        {as_ip_expression, Variants::IpExpression, AWS::MailManager::RuleIpExpression},
        {as_verdict_expression, Variants::VerdictExpression, AWS::MailManager::RuleVerdictExpression},
        {as_dmarc_expression, Variants::DmarcExpression, AWS::MailManager::RuleDmarcExpression},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The condition applies to a boolean expression passed in this field.
      class BooleanExpression
        getter value : AWS::MailManager::RuleBooleanExpression

        def initialize(@value : AWS::MailManager::RuleBooleanExpression)
        end

        include Readers
        override_variant_reader(as_boolean_expression, AWS::MailManager::RuleBooleanExpression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("BooleanExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The condition applies to a string expression passed in this field.
      class StringExpression
        getter value : AWS::MailManager::RuleStringExpression

        def initialize(@value : AWS::MailManager::RuleStringExpression)
        end

        include Readers
        override_variant_reader(as_string_expression, AWS::MailManager::RuleStringExpression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("StringExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The condition applies to a number expression passed in this field.
      class NumberExpression
        getter value : AWS::MailManager::RuleNumberExpression

        def initialize(@value : AWS::MailManager::RuleNumberExpression)
        end

        include Readers
        override_variant_reader(as_number_expression, AWS::MailManager::RuleNumberExpression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("NumberExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The condition applies to an IP address expression passed in this
      # field.
      class IpExpression
        getter value : AWS::MailManager::RuleIpExpression

        def initialize(@value : AWS::MailManager::RuleIpExpression)
        end

        include Readers
        override_variant_reader(as_ip_expression, AWS::MailManager::RuleIpExpression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("IpExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The condition applies to a verdict expression passed in this field.
      class VerdictExpression
        getter value : AWS::MailManager::RuleVerdictExpression

        def initialize(@value : AWS::MailManager::RuleVerdictExpression)
        end

        include Readers
        override_variant_reader(as_verdict_expression, AWS::MailManager::RuleVerdictExpression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("VerdictExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The condition applies to a DMARC policy expression passed in this
      # field.
      class DmarcExpression
        getter value : AWS::MailManager::RuleDmarcExpression

        def initialize(@value : AWS::MailManager::RuleDmarcExpression)
        end

        include Readers
        override_variant_reader(as_dmarc_expression, AWS::MailManager::RuleDmarcExpression)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("DmarcExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::BooleanExpression | Variants::StringExpression | Variants::NumberExpression | Variants::IpExpression | Variants::VerdictExpression | Variants::DmarcExpression | Unknown

    define_variant_factories(
      {boolean_expression, BooleanExpression, AWS::MailManager::RuleBooleanExpression},
      {string_expression, StringExpression, AWS::MailManager::RuleStringExpression},
      {number_expression, NumberExpression, AWS::MailManager::RuleNumberExpression},
      {ip_expression, IpExpression, AWS::MailManager::RuleIpExpression},
      {verdict_expression, VerdictExpression, AWS::MailManager::RuleVerdictExpression},
      {dmarc_expression, DmarcExpression, AWS::MailManager::RuleDmarcExpression},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "BooleanExpression" then Variants::BooleanExpression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::RuleBooleanExpression))
                 when "StringExpression"  then Variants::StringExpression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::RuleStringExpression))
                 when "NumberExpression"  then Variants::NumberExpression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::RuleNumberExpression))
                 when "IpExpression"      then Variants::IpExpression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::RuleIpExpression))
                 when "VerdictExpression" then Variants::VerdictExpression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::RuleVerdictExpression))
                 when "DmarcExpression"   then Variants::DmarcExpression.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::RuleDmarcExpression))
                 else                          (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleCondition", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleCondition", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A DMARC policy expression. The condition matches if the given DMARC
  # policy matches that of the incoming email.
  class RuleDmarcExpression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The operator to apply to the DMARC policy of the incoming email.
    member operator : (AWS::MailManager::RuleDmarcOperator | ::String), "Operator", converter: AWS::MailManager::Converters::RuleDmarcOperator, required: true

    # **Required.**
    # The values to use for the given DMARC policy operator. For the
    # operator EQUALS, if multiple values are given, they are evaluated as
    # an OR. That is, if any of the given values match, the condition is
    # deemed to match. For the operator NOT_EQUALS, if multiple values are
    # given, they are evaluated as an AND. That is, only if the email's
    # DMARC policy is not equal to any of the given values, then the
    # condition is deemed to match.
    member values : ::Array((AWS::MailManager::RuleDmarcPolicy | ::String)), "Values", converter: ::JSON::ArrayConverter(AWS::MailManager::Converters::RuleDmarcPolicy), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleDmarcOperator, RuleDmarcOperator,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleDmarcPolicy, RuleDmarcPolicy,
    {None, "NONE", ""},
    {Quarantine, "QUARANTINE", ""},
    {Reject, "REJECT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleIpEmailAttribute, RuleIpEmailAttribute,
    {SourceIp, "SOURCE_IP", ""},
  )

  # An IP address expression matching certain IP addresses within a given
  # range of IP addresses.
  class RuleIpExpression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IP address to evaluate in this condition.
    member evaluate : AWS::MailManager::RuleIpToEvaluate::Type, "Evaluate", converter: AWS::MailManager::RuleIpToEvaluate, required: true

    # **Required.**
    # The operator to evaluate the IP address.
    member operator : (AWS::MailManager::RuleIpOperator | ::String), "Operator", converter: AWS::MailManager::Converters::RuleIpOperator, required: true

    # **Required.**
    # The IP CIDR blocks in format "x.y.z.w/n" (eg 10.0.0.0/8) to match with
    # the email's IP address. For the operator CIDR_MATCHES, if multiple
    # values are given, they are evaluated as an OR. That is, if the IP
    # address is contained within any of the given CIDR ranges, the
    # condition is deemed to match. For NOT_CIDR_MATCHES, if multiple CIDR
    # ranges are given, the condition is deemed to match if the IP address
    # is not contained in any of the given CIDR ranges.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleIpOperator, RuleIpOperator,
    {CidrMatches, "CIDR_MATCHES", ""},
    {NotCidrMatches, "NOT_CIDR_MATCHES", ""},
  )

  # The IP address to evaluate for this condition.
  module RuleIpToEvaluate
    module Readers
      define_variant_readers(
        {as_attribute, Variants::Attribute, (AWS::MailManager::RuleIpEmailAttribute | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The attribute of the email to evaluate.
      class Attribute
        getter value : (AWS::MailManager::RuleIpEmailAttribute | ::String)

        def initialize(@value : (AWS::MailManager::RuleIpEmailAttribute | ::String))
        end

        include Readers
        override_variant_reader(as_attribute, (AWS::MailManager::RuleIpEmailAttribute | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Attribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Attribute | Unknown

    define_variant_factories(
      {attribute, Attribute, (AWS::MailManager::RuleIpEmailAttribute | ::String)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Attribute" then Variants::Attribute.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::RuleIpEmailAttribute | ::String)))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleIpToEvaluate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleIpToEvaluate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The structure type for a boolean condition that provides the address
  # lists and address list attribute to evaluate.
  class RuleIsInAddressList
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The email attribute that needs to be evaluated against the address
    # list. `RECIPIENT` checks each envelope recipient separately. `TO` and
    # `CC` check the message headers, which are the same for every
    # recipient, so the condition is true for all recipients if any header
    # address is on the address list.
    member attribute : (AWS::MailManager::RuleAddressListEmailAttribute | ::String), "Attribute", converter: AWS::MailManager::Converters::RuleAddressListEmailAttribute, required: true

    # **Required.**
    # The address lists that will be used for evaluation.
    member address_lists : ::Array(::String), "AddressLists", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleNumberEmailAttribute, RuleNumberEmailAttribute,
    {MessageSize, "MESSAGE_SIZE", ""},
  )

  # A number expression to match numeric conditions with integers from the
  # incoming email.
  class RuleNumberExpression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The number to evaluate in a numeric condition expression.
    member evaluate : AWS::MailManager::RuleNumberToEvaluate::Type, "Evaluate", converter: AWS::MailManager::RuleNumberToEvaluate, required: true

    # **Required.**
    # The operator for a numeric condition expression.
    member operator : (AWS::MailManager::RuleNumberOperator | ::String), "Operator", converter: AWS::MailManager::Converters::RuleNumberOperator, required: true

    # **Required.**
    # The value to evaluate in a numeric condition expression.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleNumberOperator, RuleNumberOperator,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {LessThanOrEqual, "LESS_THAN_OR_EQUAL", ""},
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
  )

  # The number to evaluate in a numeric condition expression.
  module RuleNumberToEvaluate
    module Readers
      define_variant_readers(
        {as_attribute, Variants::Attribute, (AWS::MailManager::RuleNumberEmailAttribute | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An email attribute that is used as the number to evaluate.
      class Attribute
        getter value : (AWS::MailManager::RuleNumberEmailAttribute | ::String)

        def initialize(@value : (AWS::MailManager::RuleNumberEmailAttribute | ::String))
        end

        include Readers
        override_variant_reader(as_attribute, (AWS::MailManager::RuleNumberEmailAttribute | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Attribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Attribute | Unknown

    define_variant_factories(
      {attribute, Attribute, (AWS::MailManager::RuleNumberEmailAttribute | ::String)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Attribute" then Variants::Attribute.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::RuleNumberEmailAttribute | ::String)))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleNumberToEvaluate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleNumberToEvaluate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A rule set contains a list of rules that are evaluated in order. Each
  # rule is evaluated sequentially for each email.
  class RuleSet
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the rule set.
    member rule_set_id : ::String, "RuleSetId"

    # A user-friendly name for the rule set.
    member rule_set_name : ::String, "RuleSetName"

    # The last modification date of the rule set.
    member last_modification_date : ::Time, "LastModificationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleSetFilterKey, RuleSetFilterKey,
    {ContainsActionType, "CONTAINS_ACTION_TYPE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleStringEmailAttribute, RuleStringEmailAttribute,
    {MailFrom, "MAIL_FROM", ""},
    {Helo, "HELO", ""},
    {Recipient, "RECIPIENT", ""},
    {Sender, "SENDER", ""},
    {From, "FROM", ""},
    {Subject, "SUBJECT", ""},
    {To, "TO", ""},
    {Cc, "CC", ""},
  )

  # A string expression is evaluated against strings or substrings of the
  # email.
  class RuleStringExpression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The string to evaluate in a string condition expression.
    member evaluate : AWS::MailManager::RuleStringToEvaluate::Type, "Evaluate", converter: AWS::MailManager::RuleStringToEvaluate, required: true

    # **Required.**
    # The matching operator for a string condition expression.
    member operator : (AWS::MailManager::RuleStringOperator | ::String), "Operator", converter: AWS::MailManager::Converters::RuleStringOperator, required: true

    # **Required.**
    # The string(s) to be evaluated in a string condition expression. For
    # all operators, except for NOT_EQUALS, if multiple values are given,
    # the values are processed as an OR. That is, if any of the values match
    # the email's string using the given operator, the condition is deemed
    # to match. However, for NOT_EQUALS, the condition is only deemed to
    # match if none of the given strings match the email's string.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " evaluate="
      @evaluate.inspect(io)
      io << ", operator="
      @operator.inspect(io)
      io << ", values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleStringOperator, RuleStringOperator,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
    {StartsWith, "STARTS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
    {Contains, "CONTAINS", ""},
  )

  # The string to evaluate in a string condition expression.
  module RuleStringToEvaluate
    module Readers
      define_variant_readers(
        {as_attribute, Variants::Attribute, (AWS::MailManager::RuleStringEmailAttribute | ::String)},
        {as_mime_header_attribute, Variants::MimeHeaderAttribute, ::String},
        {as_analysis, Variants::Analysis, AWS::MailManager::Analysis},
        {as_client_certificate_attribute, Variants::ClientCertificateAttribute, (AWS::MailManager::RuleClientCertificateAttribute | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The email attribute to evaluate in a string condition expression.
      class Attribute
        getter value : (AWS::MailManager::RuleStringEmailAttribute | ::String)

        def initialize(@value : (AWS::MailManager::RuleStringEmailAttribute | ::String))
        end

        include Readers
        override_variant_reader(as_attribute, (AWS::MailManager::RuleStringEmailAttribute | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Attribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The email MIME X-Header attribute to evaluate in a string condition
      # expression.
      class MimeHeaderAttribute
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_mime_header_attribute, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("MimeHeaderAttribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The Add On ARN and its returned value to evaluate in a string
      # condition expression.
      class Analysis
        getter value : AWS::MailManager::Analysis

        def initialize(@value : AWS::MailManager::Analysis)
        end

        include Readers
        override_variant_reader(as_analysis, AWS::MailManager::Analysis)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Analysis")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The client certificate attribute to evaluate in a string condition
      # expression.
      class ClientCertificateAttribute
        getter value : (AWS::MailManager::RuleClientCertificateAttribute | ::String)

        def initialize(@value : (AWS::MailManager::RuleClientCertificateAttribute | ::String))
        end

        include Readers
        override_variant_reader(as_client_certificate_attribute, (AWS::MailManager::RuleClientCertificateAttribute | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("ClientCertificateAttribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Attribute | Variants::MimeHeaderAttribute | Variants::Analysis | Variants::ClientCertificateAttribute | Unknown

    define_variant_factories(
      {attribute, Attribute, (AWS::MailManager::RuleStringEmailAttribute | ::String)},
      {mime_header_attribute, MimeHeaderAttribute, ::String},
      {analysis, Analysis, AWS::MailManager::Analysis},
      {client_certificate_attribute, ClientCertificateAttribute, (AWS::MailManager::RuleClientCertificateAttribute | ::String)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Attribute"                  then Variants::Attribute.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::RuleStringEmailAttribute | ::String)))
                 when "MimeHeaderAttribute"        then Variants::MimeHeaderAttribute.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "Analysis"                   then Variants::Analysis.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::Analysis))
                 when "ClientCertificateAttribute" then Variants::ClientCertificateAttribute.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::RuleClientCertificateAttribute | ::String)))
                 else                                   (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleStringToEvaluate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleStringToEvaluate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleVerdict, RuleVerdict,
    {Pass, "PASS", ""},
    {Fail, "FAIL", ""},
    {Gray, "GRAY", ""},
    {ProcessingFailed, "PROCESSING_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleVerdictAttribute, RuleVerdictAttribute,
    {Spf, "SPF", ""},
    {Dkim, "DKIM", ""},
  )

  # A verdict expression is evaluated against verdicts of the email.
  class RuleVerdictExpression
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The verdict to evaluate in a verdict condition expression.
    member evaluate : AWS::MailManager::RuleVerdictToEvaluate::Type, "Evaluate", converter: AWS::MailManager::RuleVerdictToEvaluate, required: true

    # **Required.**
    # The matching operator for a verdict condition expression.
    member operator : (AWS::MailManager::RuleVerdictOperator | ::String), "Operator", converter: AWS::MailManager::Converters::RuleVerdictOperator, required: true

    # **Required.**
    # The values to match with the email's verdict using the given operator.
    # For the EQUALS operator, if multiple values are given, the condition
    # is deemed to match if any of the given verdicts match that of the
    # email. For the NOT_EQUALS operator, if multiple values are given, the
    # condition is deemed to match of none of the given verdicts match the
    # verdict of the email.
    member values : ::Array((AWS::MailManager::RuleVerdict | ::String)), "Values", converter: ::JSON::ArrayConverter(AWS::MailManager::Converters::RuleVerdict), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::RuleVerdictOperator, RuleVerdictOperator,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
  )

  # The verdict to evaluate in a verdict condition expression.
  module RuleVerdictToEvaluate
    module Readers
      define_variant_readers(
        {as_attribute, Variants::Attribute, (AWS::MailManager::RuleVerdictAttribute | ::String)},
        {as_analysis, Variants::Analysis, AWS::MailManager::Analysis},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The email verdict attribute to evaluate in a string verdict
      # expression.
      class Attribute
        getter value : (AWS::MailManager::RuleVerdictAttribute | ::String)

        def initialize(@value : (AWS::MailManager::RuleVerdictAttribute | ::String))
        end

        include Readers
        override_variant_reader(as_attribute, (AWS::MailManager::RuleVerdictAttribute | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Attribute")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The Add On ARN and its returned value to evaluate in a verdict
      # condition expression.
      class Analysis
        getter value : AWS::MailManager::Analysis

        def initialize(@value : AWS::MailManager::Analysis)
        end

        include Readers
        override_variant_reader(as_analysis, AWS::MailManager::Analysis)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Analysis")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Attribute | Variants::Analysis | Unknown

    define_variant_factories(
      {attribute, Attribute, (AWS::MailManager::RuleVerdictAttribute | ::String)},
      {analysis, Analysis, AWS::MailManager::Analysis},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Attribute" then Variants::Attribute.new(::AWS::Core::CBOR.read_value(decoder, (AWS::MailManager::RuleVerdictAttribute | ::String)))
                 when "Analysis"  then Variants::Analysis.new(::AWS::Core::CBOR.read_value(decoder, AWS::MailManager::Analysis))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleVerdictToEvaluate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RuleVerdictToEvaluate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Writes the MIME content of the email to an S3 bucket.
  class S3Action
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Role to use while writing to
    # S3. This role must have access to the s3:PutObject, kms:Encrypt, and
    # kms:GenerateDataKey APIs for the given bucket.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The bucket name of the S3 bucket to write to.
    member s3_bucket : ::String, "S3Bucket", required: true

    # A policy that states what to do in the case of failure. The action
    # will fail if there are configuration errors. For example, the
    # specified the bucket has been deleted.
    member action_failure_policy : (AWS::MailManager::ActionFailurePolicy | ::String), "ActionFailurePolicy", converter: AWS::MailManager::Converters::ActionFailurePolicy

    # The S3 prefix to use for the write to the s3 bucket.
    member s3_prefix : ::String, "S3Prefix"

    # The KMS Key ID to use to encrypt the message in S3.
    member s3_sse_kms_key_id : ::String, "S3SseKmsKeyId"

    define_shape_methods
  end

  # The configuration for exporting email data to an Amazon S3 bucket.
  class S3ExportDestinationConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The S3 location to deliver the exported email data.
    member s3_location : ::String, "S3Location"

    define_shape_methods
  end

  # An address that is a member of an address list.
  class SavedAddress
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The email or domain that constitutes the address.
    member address : ::String, "Address", required: true

    # **Required.**
    # The timestamp of when the address was added to the address list.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::SearchState, SearchState,
    {Queued, "QUEUED", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # The current status of an archive search job.
  class SearchStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The timestamp of when the search was submitted.
    member submission_timestamp : ::Time, "SubmissionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the search completed (if finished).
    member completion_timestamp : ::Time, "CompletionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current state of the search job.
    member state : (AWS::MailManager::SearchState | ::String), "State", converter: AWS::MailManager::Converters::SearchState

    # An error message if the search failed.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Summary details of an archive search job.
  class SearchSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the search job.
    member search_id : ::String, "SearchId"

    # The current status of the search job.
    member status : AWS::MailManager::SearchStatus, "Status"

    define_shape_methods
  end

  # Sends the email to the internet using the ses:SendRawEmail API.
  class SendAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the role to use for this action.
    # This role must have access to the ses:SendRawEmail API.
    member role_arn : ::String, "RoleArn", required: true

    # A policy that states what to do in the case of failure. The action
    # will fail if there are configuration errors. For example, the caller
    # does not have the permissions to call the sendRawEmail API.
    member action_failure_policy : (AWS::MailManager::ActionFailurePolicy | ::String), "ActionFailurePolicy", converter: AWS::MailManager::Converters::ActionFailurePolicy

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs when an operation exceeds a predefined service quota or limit.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  # The action to publish the email content to an Amazon SNS topic. When
  # executed, this action will send the email as a notification to the
  # specified SNS topic.
  class SnsAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SNS Topic to which
    # notification for the email received will be published.
    member topic_arn : ::String, "TopicArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Role to use while writing to
    # Amazon SNS. This role must have access to the `sns:Publish` API for
    # the given topic.
    member role_arn : ::String, "RoleArn", required: true

    # A policy that states what to do in the case of failure. The action
    # will fail if there are configuration errors. For example, specified
    # SNS topic has been deleted or the role lacks necessary permissions to
    # call the `sns:Publish` API.
    member action_failure_policy : (AWS::MailManager::ActionFailurePolicy | ::String), "ActionFailurePolicy", converter: AWS::MailManager::Converters::ActionFailurePolicy

    # The encoding to use for the email within the Amazon SNS notification.
    # The default value is `UTF-8`. Use `BASE64` if you need to preserve all
    # special characters, especially when the original message uses a
    # different encoding format.
    member encoding : (AWS::MailManager::SnsNotificationEncoding | ::String), "Encoding", default: AWS::MailManager::SnsNotificationEncoding::Utf8, converter: AWS::MailManager::Converters::SnsNotificationEncoding

    # The expected payload type within the Amazon SNS notification.
    # `CONTENT` attempts to publish the full email content with 20KB of
    # headers content. `HEADERS` extracts up to 100KB of header content to
    # include in the notification, email content will not be included to the
    # notification. The default value is `CONTENT`.
    member payload_type : (AWS::MailManager::SnsNotificationPayloadType | ::String), "PayloadType", default: AWS::MailManager::SnsNotificationPayloadType::Content, converter: AWS::MailManager::Converters::SnsNotificationPayloadType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::SnsNotificationEncoding, SnsNotificationEncoding,
    {Utf8, "UTF-8", ""},
    {Base64, "BASE64", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MailManager::SnsNotificationPayloadType, SnsNotificationPayloadType,
    {Headers, "HEADERS", ""},
    {Content, "CONTENT", ""},
  )

  class StartAddressListImportJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the import job that needs to be started.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StartAddressListImportJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The request to initiate an export of emails from an archive.
  class StartArchiveExportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the archive to export emails from.
    member archive_id : ::String, "ArchiveId", required: true

    # Criteria to filter which emails are included in the export.
    member filters : AWS::MailManager::ArchiveFilters, "Filters"

    # **Required.**
    # The start of the timestamp range to include emails from.
    member from_timestamp : ::Time, "FromTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the timestamp range to include emails from.
    member to_timestamp : ::Time, "ToTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The maximum number of email items to include in the export.
    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # Details on where to deliver the exported email data.
    member export_destination_configuration : AWS::MailManager::ExportDestinationConfiguration::Type, "ExportDestinationConfiguration", converter: AWS::MailManager::ExportDestinationConfiguration, required: true

    # Whether to include message metadata as JSON files in the export.
    member include_metadata : ::Bool, "IncludeMetadata"

    define_shape_methods
  end

  # The response from initiating an archive export.
  class StartArchiveExportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the initiated export job.
    member export_id : ::String, "ExportId"

    define_shape_methods
  end

  # The request to initiate a search across emails in an archive.
  class StartArchiveSearchRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the archive to search emails in.
    member archive_id : ::String, "ArchiveId", required: true

    # Criteria to filter which emails are included in the search results.
    member filters : AWS::MailManager::ArchiveFilters, "Filters"

    # **Required.**
    # The start timestamp of the range to search emails from.
    member from_timestamp : ::Time, "FromTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end timestamp of the range to search emails from.
    member to_timestamp : ::Time, "ToTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The maximum number of search results to return.
    member max_results : ::Int32, "MaxResults", required: true

    define_shape_methods
  end

  # The response from initiating an archive search.
  class StartArchiveSearchResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the initiated search job.
    member search_id : ::String, "SearchId"

    define_shape_methods
  end

  class StopAddressListImportJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the import job that needs to be stopped.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopAddressListImportJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The request to stop an in-progress archive export job.
  class StopArchiveExportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the export job to stop.
    member export_id : ::String, "ExportId", required: true

    define_shape_methods
  end

  # The response indicating if the request to stop the export job succeeded.
  #
  # On success, returns an HTTP 200 status code. On failure, returns an
  # error message.
  class StopArchiveExportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The request to stop an in-progress archive search job.
  class StopArchiveSearchRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the search job to stop.
    member search_id : ::String, "SearchId", required: true

    define_shape_methods
  end

  # The response indicating if the request to stop the search job succeeded.
  #
  # On success, returns an HTTP 200 status code. On failure, returns an
  # error message.
  class StopArchiveSearchResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # A key-value pair (the value is optional), that you can define and assign
  # to Amazon Web Services resources.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key of the key-value tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the key-value tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to tag.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags used to organize, track, or control access for the resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Array(AWS::MailManager::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs when a service's request rate limit is exceeded, resulting in
  # throttling of further requests.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  # The mutual TLS authentication configuration for an ingress endpoint.
  class TlsAuthConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The trust store configuration for mutual TLS authentication.
    member trust_store : AWS::MailManager::TrustStore, "TrustStore"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trust_store="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::TlsPolicy, TlsPolicy,
    {Required, "REQUIRED", ""},
    {Optional, "OPTIONAL", ""},
    {Fips, "FIPS", ""},
  )

  # The structure of a traffic policy resource which is a container for
  # policy statements.
  class TrafficPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A user-friendly name of the traffic policy resource.
    member traffic_policy_name : ::String, "TrafficPolicyName", required: true

    # **Required.**
    # The identifier of the traffic policy resource.
    member traffic_policy_id : ::String, "TrafficPolicyId", required: true

    # **Required.**
    # Default action instructs the traﬃc policy to either Allow or Deny
    # (block) messages that fall outside of (or not addressed by) the
    # conditions of your policy statements
    member default_action : (AWS::MailManager::AcceptAction | ::String), "DefaultAction", converter: AWS::MailManager::Converters::AcceptAction, required: true

    define_shape_methods
  end

  # The trust store used for mutual TLS authentication. It contains the
  # certificate authority (CA) certificates and optional certificate
  # revocation list (CRL).
  class TrustStore
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The PEM-encoded certificate authority (CA) certificates bundle for the
    # trust store.
    member ca_content : ::String, "CAContent", required: true

    # The PEM-encoded certificate revocation lists (CRLs) for the trust
    # store. There can be one CRL per certificate authority (CA) in the
    # trust store.
    member crl_content : ::String, "CrlContent"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # trust store contents.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ca_content="
      io << "[REDACTED]"
      io << ", crl_content="
      io << "[REDACTED]"
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ">"
    end
  end

  # Specifies whether to include trust store contents in the GetIngressPoint
  # response.
  ::AWS::Core.define_aws_enum(::AWS::MailManager::TrustStoreResponseOption, TrustStoreResponseOption,
    {Exclude, "EXCLUDE", ""},
    {Include, "INCLUDE", ""},
  )

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to untag.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The keys of the key-value pairs for the tag or tags you want to remove
    # from the specified resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The request to update properties of an existing email archive.
  class UpdateArchiveRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the archive to update.
    member archive_id : ::String, "ArchiveId", required: true

    # A new, unique name for the archive.
    member archive_name : ::String, "ArchiveName"

    # A new retention period for emails in the archive.
    member retention : AWS::MailManager::ArchiveRetention::Type, "Retention", converter: AWS::MailManager::ArchiveRetention

    define_shape_methods
  end

  # The response indicating if the archive update succeeded or failed.
  #
  # On success, returns an HTTP 200 status code. On failure, returns an
  # error message.
  class UpdateArchiveResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateIngressPointRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier for the ingress endpoint you want to update.
    member ingress_point_id : ::String, "IngressPointId", required: true

    # A user friendly name for the ingress endpoint resource.
    member ingress_point_name : ::String, "IngressPointName"

    # The update status of an ingress endpoint.
    member status_to_update : (AWS::MailManager::IngressPointStatusToUpdate | ::String), "StatusToUpdate", converter: AWS::MailManager::Converters::IngressPointStatusToUpdate

    # The identifier of an existing rule set that you attach to an ingress
    # endpoint resource.
    member rule_set_id : ::String, "RuleSetId"

    # The identifier of an existing traffic policy that you attach to an
    # ingress endpoint resource.
    member traffic_policy_id : ::String, "TrafficPolicyId"

    # If you choose an Authenticated ingress endpoint, you must configure
    # either an SMTP password or a secret ARN.
    member ingress_point_configuration : AWS::MailManager::IngressPointConfiguration::Type, "IngressPointConfiguration", converter: AWS::MailManager::IngressPointConfiguration

    # The Transport Layer Security (TLS) policy for the ingress point. Valid
    # values are REQUIRED, OPTIONAL. Only ingress endpoints using REQUIRED
    # or OPTIONAL as TlsPolicy can be updated.
    member tls_policy : (AWS::MailManager::TlsPolicy | ::String), "TlsPolicy", converter: AWS::MailManager::Converters::TlsPolicy

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ingress_point_id="
      @ingress_point_id.inspect(io)
      io << ", ingress_point_name="
      @ingress_point_name.inspect(io)
      io << ", status_to_update="
      @status_to_update.inspect(io)
      io << ", rule_set_id="
      @rule_set_id.inspect(io)
      io << ", traffic_policy_id="
      @traffic_policy_id.inspect(io)
      io << ", ingress_point_configuration="
      io << "[REDACTED]"
      io << ", tls_policy="
      @tls_policy.inspect(io)
      io << ">"
    end
  end

  class UpdateIngressPointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateRelayRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique relay identifier.
    member relay_id : ::String, "RelayId", required: true

    # The name of the relay resource.
    member relay_name : ::String, "RelayName"

    # The destination relay server address.
    member server_name : ::String, "ServerName"

    # The destination relay server port.
    member server_port : ::Int32, "ServerPort"

    # Authentication for the relay destination server—specify the
    # secretARN where the SMTP credentials are stored.
    member authentication : AWS::MailManager::RelayAuthentication::Type, "Authentication", converter: AWS::MailManager::RelayAuthentication

    define_shape_methods
  end

  class UpdateRelayResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateRuleSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of a rule set you want to update.
    member rule_set_id : ::String, "RuleSetId", required: true

    # A user-friendly name for the rule set resource.
    member rule_set_name : ::String, "RuleSetName"

    # A new set of rules to replace the current rules of the rule
    # set—these rules will override all the rules of the rule set.
    member rules : ::Array(AWS::MailManager::Rule), "Rules"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule_set_id="
      @rule_set_id.inspect(io)
      io << ", rule_set_name="
      @rule_set_name.inspect(io)
      io << ", rules="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateTrafficPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the traffic policy that you want to update.
    member traffic_policy_id : ::String, "TrafficPolicyId", required: true

    # A user-friendly name for the traffic policy resource.
    member traffic_policy_name : ::String, "TrafficPolicyName"

    # The list of conditions to be updated for filtering email traffic.
    member policy_statements : ::Array(AWS::MailManager::PolicyStatement), "PolicyStatements"

    # Default action instructs the traﬃc policy to either Allow or Deny
    # (block) messages that fall outside of (or not addressed by) the
    # conditions of your policy statements
    member default_action : (AWS::MailManager::AcceptAction | ::String), "DefaultAction", converter: AWS::MailManager::Converters::AcceptAction

    # The maximum message size in bytes of email which is allowed in by this
    # traffic policy—anything larger will be blocked.
    member max_message_size_bytes : ::Int32, "MaxMessageSizeBytes"

    define_shape_methods
  end

  class UpdateTrafficPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    # The reason that the validation failed. This field is present only when
    # the failure has a specific reason. Valid values:
    #
    # - `SECRET_NOT_FOUND` – The secret with the specified Amazon Resource
    #   Name (ARN) does not exist, or it is in a different Region.
    # - `CANNOT_ACCESS_SECRET` – The resource policy of the secret does
    #   not allow access to the secret.
    # - `CANNOT_DECRYPT_SECRET` – The KMS key of the secret cannot decrypt
    #   the secret.
    # - `SECRET_HAS_INCORRECT_FORMAT` – The content of the secret is in a
    #   format that Amazon SES does not understand.
    member reason : (AWS::MailManager::ValidationExceptionReason | ::String), "Reason", converter: AWS::MailManager::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # The request validation has failed. For details, see the accompanying
  # error message.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::MailManager::ValidationExceptionReason, ValidationExceptionReason,
    {SecretNotFound, "SECRET_NOT_FOUND", ""},
    {CannotAccessSecret, "CANNOT_ACCESS_SECRET", ""},
    {CannotDecryptSecret, "CANNOT_DECRYPT_SECRET", ""},
    {SecretHasIncorrectFormat, "SECRET_HAS_INCORRECT_FORMAT", ""},
  )
end
