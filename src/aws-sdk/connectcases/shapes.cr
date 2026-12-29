require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ConnectCases
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Represents the content of a particular audit event.
  class AuditEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of a case audit history event.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The type of audit history event.
    #
    # Valid Values: `Case.Created` | `Case.Updated` | `RelatedItem.Created`
    # | `RelatedItem.Updated` | `RelatedItem.Deleted` | `Case.Merged`
    #
    # `Case.Merged` summarizes a merge on each of the two cases that took
    # part in it.
    member type_ : (AWS::ConnectCases::AuditEventType | ::String), "type", converter: AWS::ConnectCases::Converters::AuditEventType, required: true

    # **Required.**
    # Time at which an Audit History event took place.
    member performed_time : ::Time, "performedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # A list of Case Audit History event fields.
    member fields : ::Array(AWS::ConnectCases::AuditEventField?), "fields", required: true

    # The Type of the related item.
    member related_item_type : (AWS::ConnectCases::RelatedItemType | ::String), "relatedItemType", converter: AWS::ConnectCases::Converters::RelatedItemType

    # Information of the user which performed the audit.
    member performed_by : AWS::ConnectCases::AuditEventPerformedBy, "performedBy"

    # Information about the merge that produced this audit event. Present
    # only on audit events produced by a merge. For more information, see
    # [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html).
    member merge_metadata : AWS::ConnectCases::AuditMergeMetadata, "mergeMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_id="
      @event_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", performed_time="
      @performed_time.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ", related_item_type="
      @related_item_type.inspect(io)
      io << ", performed_by="
      io << "[REDACTED]"
      io << ", merge_metadata="
      @merge_metadata.inspect(io)
      io << ">"
    end
  end

  # Fields for audit event.
  class AuditEventField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of field in an Audit History entry.
    member event_field_id : ::String, "eventFieldId", required: true

    # **Required.**
    # Union of potential field value types.
    member new_value : AWS::ConnectCases::AuditEventFieldValueUnion::Type, "newValue", converter: AWS::ConnectCases::AuditEventFieldValueUnion, required: true

    # Union of potential field value types.
    member old_value : AWS::ConnectCases::AuditEventFieldValueUnion::Type, "oldValue", converter: AWS::ConnectCases::AuditEventFieldValueUnion

    define_shape_methods
  end

  # Object to store union of Field values.
  module AuditEventFieldValueUnion
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_double_value, Variants::DoubleValue, ::Float64},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
        {as_empty_value, Variants::EmptyValue, AWS::ConnectCases::EmptyFieldValue},
        {as_user_arn_value, Variants::UserArnValue, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Can be either null, or have a String value type. Only one value can be
      # provided.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Can be either null, or have a Double value type. Only one value can be
      # provided.
      class DoubleValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_double_value, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end

      # Can be either null, or have a Boolean value type. Only one value can
      # be provided.
      class BooleanValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean_value, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class EmptyValue
        getter value : AWS::ConnectCases::EmptyFieldValue

        def initialize(@value : AWS::ConnectCases::EmptyFieldValue)
        end

        include Readers
        override_variant_reader(as_empty_value, AWS::ConnectCases::EmptyFieldValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::EmptyFieldValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Can be either null, or have a String value type formatted as an ARN.
      # Only one value can be provided.
      class UserArnValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_user_arn_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::DoubleValue | Variants::BooleanValue | Variants::EmptyValue | Variants::UserArnValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {double_value, DoubleValue, ::Float64},
      {boolean_value, BooleanValue, ::Bool},
      {empty_value, EmptyValue, AWS::ConnectCases::EmptyFieldValue},
      {user_arn_value, UserArnValue, ::String},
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
                 when "stringValue"  then Variants::StringValue.new(pull)
                 when "doubleValue"  then Variants::DoubleValue.new(pull)
                 when "booleanValue" then Variants::BooleanValue.new(pull)
                 when "emptyValue"   then Variants::EmptyValue.new(pull)
                 when "userArnValue" then Variants::UserArnValue.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AuditEventFieldValueUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AuditEventFieldValueUnion",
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
              in Variants::StringValue  then "stringValue"
              in Variants::DoubleValue  then "doubleValue"
              in Variants::BooleanValue then "booleanValue"
              in Variants::EmptyValue   then "emptyValue"
              in Variants::UserArnValue then "userArnValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::AuditEventFieldValueUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::AuditEventFieldValueUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::AuditEventFieldValueUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::AuditEventFieldValueUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::AuditEventFieldValueUnion.to_json(__v, json) } }
        end
      end
    end
  end

  # Information of the user which performed the audit.
  class AuditEventPerformedBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of an IAM role.
    member iam_principal_arn : ::String, "iamPrincipalArn", required: true

    member user : AWS::ConnectCases::UserUnion::Type, "user", converter: AWS::ConnectCases::UserUnion

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " iam_principal_arn="
      @iam_principal_arn.inspect(io)
      io << ", user="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::AuditEventType, AuditEventType,
    {CaseCreated, "Case.Created", ""},
    {CaseUpdated, "Case.Updated", ""},
    {RelatedItemCreated, "RelatedItem.Created", ""},
    {RelatedItemDeleted, "RelatedItem.Deleted", ""},
    {RelatedItemUpdated, "RelatedItem.Updated", ""},
    {CaseMerged, "Case.Merged", ""},
  )

  # Information about the merge that produced an audit event.
  class AuditMergeMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the merge. All audit events produced by the
    # same merge, on both cases, have the same value. Use it to group the
    # changes that a merge made.
    member merge_event_id : ::String, "mergeEventId", required: true

    # **Required.**
    # The unique identifier of the primary case of the merge.
    member primary_case_id : ::String, "primaryCaseId", required: true

    # **Required.**
    # The unique identifier of the secondary case of the merge.
    member secondary_case_id : ::String, "secondaryCaseId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::AutoIncludeFields, AutoIncludeFields,
    {All, "All", "All fields on the case"},
    {System, "System", "System fields only"},
    {Custom, "Custom", "Custom fields only"},
  )

  # Content specific to `BasicLayout` type. It configures fields in the top
  # panel and More Info tab of agent application.
  class BasicLayout
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This represents sections in a panel of the page layout.
    member top_panel : AWS::ConnectCases::LayoutSections, "topPanel"

    # This represents sections in a tab of the page layout.
    member more_info : AWS::ConnectCases::LayoutSections, "moreInfo"

    define_shape_methods
  end

  # Information about a related item that wasn't created.
  class BatchCreateRelatedItemErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifiers of the case that the related item wasn't created for.
    member case_identifier : AWS::ConnectCases::CaseIdentifier, "caseIdentifier", required: true

    # **Required.**
    # The error code. For possible values, see `failedItems`.
    member error_code : ::String, "errorCode", required: true

    # **Required.**
    # A message that describes the error.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  # Identifies a case to associate the related item with in a
  # `BatchCreateRelatedItem` request.
  class BatchCreateRelatedItemIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the case to associate the related item with. Specify
    # either the case ID or the reference ID.
    member case_identifier : AWS::ConnectCases::CaseIdentifierUnion::Type, "caseIdentifier", converter: AWS::ConnectCases::CaseIdentifierUnion, required: true

    define_shape_methods
  end

  class BatchCreateRelatedItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The content of the related item to be created. The same content is
    # applied to every case in the request. Only comment content is
    # supported for batch creation.
    member content : AWS::ConnectCases::RelatedItemInputContent::Type, "content", converter: AWS::ConnectCases::RelatedItemInputContent, required: true

    # **Required.**
    # The list of cases to associate the related item with. All cases must
    # belong to the same domain.
    member cases : ::Array(AWS::ConnectCases::BatchCreateRelatedItemIdentifier), "cases", required: true

    # The entity that created the related item.
    member performed_by : AWS::ConnectCases::UserUnion::Type, "performedBy", converter: AWS::ConnectCases::UserUnion

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    #
    # If you retry a request with the same client token, the service returns
    # the original response instead of processing the request again. If you
    # reuse a client token with different request parameters, the request
    # fails with a `ConflictException`.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", cases="
      @cases.inspect(io)
      io << ", performed_by="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class BatchCreateRelatedItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of related items that were successfully created and
    # associated with their cases.
    member successful_items : ::Array(AWS::ConnectCases::BatchCreateRelatedItemSuccessEntry), "successfulItems", required: true

    # **Required.**
    # The list of related items that were not created. Each entry includes
    # an error code and message. Possible error codes include:
    #
    # - `CASE_NOT_FOUND` - No case exists with the specified case ID.
    # - `VALIDATION_ERROR` - The request contains invalid input.
    # - `CONFLICT` - Another operation is in progress on the case, such as a
    #   concurrent update or a merge of the case into another case.
    # - `THROTTLED` - The request rate exceeded the allowed limit.
    # - `ACCESS_DENIED` - The caller lacks permission to perform the
    #   operation.
    # - `SERVICE_QUOTA_EXCEEDED` - The request exceeded a service quota.
    # - `DOMAIN_NOT_FOUND` - The case domain was deleted while the request
    #   was being processed.
    # - `INTERNAL_ERROR` - An unexpected error occurred on the server.
    member failed_items : ::Array(AWS::ConnectCases::BatchCreateRelatedItemErrorEntry), "failedItems", required: true

    define_shape_methods
  end

  # Information about a related item that was created.
  class BatchCreateRelatedItemSuccessEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifiers of the case that the related item is associated with.
    member case_identifier : AWS::ConnectCases::CaseIdentifier, "caseIdentifier", required: true

    # **Required.**
    # The unique identifier of the related item.
    member related_item_id : ::String, "relatedItemId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the related item.
    member related_item_arn : ::String, "relatedItemArn", required: true

    define_shape_methods
  end

  class BatchGetCaseRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of a Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A list of case rule identifiers.
    member case_rules : ::Array(AWS::ConnectCases::CaseRuleIdentifier), "caseRules", required: true

    define_shape_methods
  end

  class BatchGetCaseRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of detailed case rule information.
    member case_rules : ::Array(AWS::ConnectCases::GetCaseRuleResponse), "caseRules", required: true

    # **Required.**
    # A list of case rule errors.
    member errors : ::Array(AWS::ConnectCases::CaseRuleError), "errors", required: true

    # A list of unprocessed case rule identifiers.
    member unprocessed_case_rules : ::Array(::String), "unprocessedCaseRules"

    define_shape_methods
  end

  class BatchGetFieldRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A list of unique field identifiers.
    member fields : ::Array(AWS::ConnectCases::FieldIdentifier), "fields", required: true

    define_shape_methods
  end

  class BatchGetFieldResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of detailed field information.
    member fields : ::Array(AWS::ConnectCases::GetFieldResponse), "fields", required: true

    # **Required.**
    # A list of field errors.
    member errors : ::Array(AWS::ConnectCases::FieldError), "errors", required: true

    define_shape_methods
  end

  class BatchPutFieldOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of a field.
    member field_id : ::String, "fieldId", ignore_serialize: true, required: true, http: {location: :label, wire: "fieldId"}

    # **Required.**
    # A list of `FieldOption` objects.
    member options : ::Array(AWS::ConnectCases::FieldOption), "options", required: true

    define_shape_methods
  end

  class BatchPutFieldOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of field errors.
    member errors : ::Array(AWS::ConnectCases::FieldOptionError), "errors"

    define_shape_methods
  end

  # Information about a case that wasn't updated.
  class BatchUpdateCaseErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifiers of the case that wasn't updated.
    member case_identifier : AWS::ConnectCases::CaseIdentifier, "caseIdentifier", required: true

    # **Required.**
    # The error code. For possible values, see `failedCases`.
    member error_code : ::String, "errorCode", required: true

    # **Required.**
    # A message that describes the error.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  # Identifies a case to update in a `BatchUpdateCase` request.
  class BatchUpdateCaseIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the case to update. Specify either the case ID or
    # the reference ID.
    member case_identifier : AWS::ConnectCases::CaseIdentifierUnion::Type, "caseIdentifier", converter: AWS::ConnectCases::CaseIdentifierUnion, required: true

    define_shape_methods
  end

  class BatchUpdateCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The list of cases to update. All cases must belong to the same domain.
    member cases : ::Array(AWS::ConnectCases::BatchUpdateCaseIdentifier), "cases", required: true

    # **Required.**
    # An array of objects, each with a `fieldIdentifier` and a `value`. You
    # can identify each field by its ID or by its name. The same field
    # values are applied to every case in the request. This field must be
    # present, but can be an empty list when you provide the top-level
    # `title`, `status`, or `customerId` parameters. Do not include `title`,
    # `status`, or `customerId` in this list; set those values only through
    # their top-level parameters. Duplicating them in `fields` results in a
    # validation error.
    member fields : ::Array(AWS::ConnectCases::FieldValueInput), "fields", required: true

    # The entity that performed the action.
    member performed_by : AWS::ConnectCases::UserUnion::Type, "performedBy", converter: AWS::ConnectCases::UserUnion

    # The title to apply to all cases in the request.
    member title : ::String, "title"

    # The status to apply to all cases in the request.
    member status : ::String, "status"

    # The ARN of the customer profile to associate with all cases in the
    # request.
    member customer_id : ::String, "customerId"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    #
    # If you retry a request with the same client token, the service returns
    # the original response instead of processing the request again. If you
    # reuse a client token with different request parameters, the request
    # fails with a `ConflictException`.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", cases="
      @cases.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ", performed_by="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", customer_id="
      @customer_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class BatchUpdateCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of cases that were successfully updated.
    member successful_cases : ::Array(AWS::ConnectCases::BatchUpdateCaseSuccessEntry), "successfulCases", required: true

    # **Required.**
    # The list of cases that were not updated. Each entry includes an error
    # code and message. Possible error codes include:
    #
    # - `CASE_NOT_FOUND` - No case exists with the specified case ID.
    # - `VALIDATION_ERROR` - The request contains invalid input.
    # - `CONFLICT` - Another operation is in progress on the case, such as a
    #   concurrent update or a merge of the case into another case.
    # - `THROTTLED` - The request rate exceeded the allowed limit.
    # - `ACCESS_DENIED` - The caller lacks permission to perform the
    #   operation.
    # - `SERVICE_QUOTA_EXCEEDED` - The request exceeded a service quota.
    # - `DOMAIN_NOT_FOUND` - The case domain was deleted while the request
    #   was being processed.
    # - `INTERNAL_ERROR` - An unexpected error occurred on the server.
    member failed_cases : ::Array(AWS::ConnectCases::BatchUpdateCaseErrorEntry), "failedCases", required: true

    define_shape_methods
  end

  # Information about a case that was updated.
  class BatchUpdateCaseSuccessEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifiers of the updated case.
    member case_identifier : AWS::ConnectCases::CaseIdentifier, "caseIdentifier", required: true

    define_shape_methods
  end

  # Boolean condition for a rule. In the Connect Customer admin website, case
  # rules are known as *case field conditions*. For more information about
  # case field conditions, see [Add case field conditions to a case
  # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  module BooleanCondition
    module Readers
      define_variant_readers(
        {as_equal_to, Variants::EqualTo, AWS::ConnectCases::BooleanOperands},
        {as_not_equal_to, Variants::NotEqualTo, AWS::ConnectCases::BooleanOperands},
        {as_and_all, Variants::AndAll, AWS::ConnectCases::CompoundCondition},
        {as_or_all, Variants::OrAll, AWS::ConnectCases::CompoundCondition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Tests that operandOne is equal to operandTwo.
      class EqualTo
        getter value : AWS::ConnectCases::BooleanOperands

        def initialize(@value : AWS::ConnectCases::BooleanOperands)
        end

        include Readers
        override_variant_reader(as_equal_to, AWS::ConnectCases::BooleanOperands)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::BooleanOperands.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Tests that operandOne is not equal to operandTwo.
      class NotEqualTo
        getter value : AWS::ConnectCases::BooleanOperands

        def initialize(@value : AWS::ConnectCases::BooleanOperands)
        end

        include Readers
        override_variant_reader(as_not_equal_to, AWS::ConnectCases::BooleanOperands)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::BooleanOperands.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Combines multiple conditions with AND operator. All conditions must be
      # true for the compound condition to be true.
      class AndAll
        getter value : AWS::ConnectCases::CompoundCondition

        def initialize(@value : AWS::ConnectCases::CompoundCondition)
        end

        include Readers
        override_variant_reader(as_and_all, AWS::ConnectCases::CompoundCondition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::CompoundCondition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Combines multiple conditions with OR operator. At least one condition
      # must be true for the compound condition to be true.
      class OrAll
        getter value : AWS::ConnectCases::CompoundCondition

        def initialize(@value : AWS::ConnectCases::CompoundCondition)
        end

        include Readers
        override_variant_reader(as_or_all, AWS::ConnectCases::CompoundCondition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::CompoundCondition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EqualTo | Variants::NotEqualTo | Variants::AndAll | Variants::OrAll | Unknown

    define_variant_factories(
      {equal_to, EqualTo, AWS::ConnectCases::BooleanOperands},
      {not_equal_to, NotEqualTo, AWS::ConnectCases::BooleanOperands},
      {and_all, AndAll, AWS::ConnectCases::CompoundCondition},
      {or_all, OrAll, AWS::ConnectCases::CompoundCondition},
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
                 when "equalTo"    then Variants::EqualTo.new(pull)
                 when "notEqualTo" then Variants::NotEqualTo.new(pull)
                 when "andAll"     then Variants::AndAll.new(pull)
                 when "orAll"      then Variants::OrAll.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "BooleanCondition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BooleanCondition",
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
              in Variants::EqualTo    then "equalTo"
              in Variants::NotEqualTo then "notEqualTo"
              in Variants::AndAll     then "andAll"
              in Variants::OrAll      then "orAll"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::BooleanCondition::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::BooleanCondition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::BooleanCondition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::BooleanCondition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::BooleanCondition.to_json(__v, json) } }
        end
      end
    end
  end

  # Boolean operands for a condition. In the Connect Customer admin website,
  # case rules are known as *case field conditions*. For more information
  # about case field conditions, see [Add case field conditions to a case
  # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  class BooleanOperands
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Represents the left hand operand in the condition.
    member operand_one : AWS::ConnectCases::OperandOne::Type, "operandOne", converter: AWS::ConnectCases::OperandOne, required: true

    # **Required.**
    # Represents the right hand operand in the condition.
    member operand_two : AWS::ConnectCases::OperandTwo::Type, "operandTwo", converter: AWS::ConnectCases::OperandTwo, required: true

    # **Required.**
    # The value of the outer rule if the condition evaluates to true.
    member result : ::Bool, "result", required: true

    define_shape_methods
  end

  # Details of what case data is published through the case event stream.
  # Use `fields` to include a specific list of fields, and use
  # `autoIncludeFields` to automatically include a category of fields. When
  # both are set, the effective field set is the union of the two.
  class CaseEventIncludedData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of field identifiers to include in case event data.
    member fields : ::Array(AWS::ConnectCases::FieldIdentifier), "fields", required: true

    # Automatically include a category of fields in case event data,
    # combined as a union with any fields specified in `fields`. Valid
    # values are `All` (include all fields on the case), `System` (include
    # all system fields), and `Custom` (include all custom fields). When
    # this attribute is set, new fields added to the domain are picked up
    # automatically without another call to PutCaseEventConfiguration. For
    # the full behavior matrix and IAM requirements, see [Case event streams
    # in Connect Customer
    # Cases](https://docs.aws.amazon.com/connect/latest/adminguide/case-event-streams.html)
    # in the *Connect Customer Administrator Guide*.
    member auto_include_fields : (AWS::ConnectCases::AutoIncludeFields | ::String), "autoIncludeFields", converter: AWS::ConnectCases::Converters::AutoIncludeFields

    define_shape_methods
  end

  # A filter for cases. Only one value can be provided.
  module CaseFilter
    module Readers
      define_variant_readers(
        {as_field, Variants::Field, AWS::ConnectCases::FieldFilter::Type},
        {as_not, Variants::Not, AWS::ConnectCases::CaseFilter::Type},
        {as_tag, Variants::Tag, AWS::ConnectCases::TagFilter::Type},
        {as_and_all, Variants::AndAll, ::Array(AWS::ConnectCases::CaseFilter::Type)},
        {as_or_all, Variants::OrAll, ::Array(AWS::ConnectCases::CaseFilter::Type)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A list of fields to filter on.
      class Field
        getter value : AWS::ConnectCases::FieldFilter::Type

        def initialize(@value : AWS::ConnectCases::FieldFilter::Type)
        end

        include Readers
        override_variant_reader(as_field, AWS::ConnectCases::FieldFilter::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FieldFilter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ConnectCases::FieldFilter.to_json(value, json)
        end
      end

      class Not
        getter value : AWS::ConnectCases::CaseFilter::Type

        def initialize(@value : AWS::ConnectCases::CaseFilter::Type)
        end

        include Readers
        override_variant_reader(as_not, AWS::ConnectCases::CaseFilter::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::CaseFilter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ConnectCases::CaseFilter.to_json(value, json)
        end
      end

      # A list of tags to filter on.
      class Tag
        getter value : AWS::ConnectCases::TagFilter::Type

        def initialize(@value : AWS::ConnectCases::TagFilter::Type)
        end

        include Readers
        override_variant_reader(as_tag, AWS::ConnectCases::TagFilter::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::TagFilter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ConnectCases::TagFilter.to_json(value, json)
        end
      end

      # Provides "and all" filtering.
      class AndAll
        getter value : ::Array(AWS::ConnectCases::CaseFilter::Type)

        def initialize(@value : ::Array(AWS::ConnectCases::CaseFilter::Type))
        end

        include Readers
        override_variant_reader(as_and_all, ::Array(AWS::ConnectCases::CaseFilter::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ConnectCases::CaseFilter::Type
          pull.read_array { arr << AWS::ConnectCases::CaseFilter.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::ConnectCases::CaseFilter::JSONArrayConverter.to_json(value, json)
        end
      end

      # Provides "or all" filtering.
      class OrAll
        getter value : ::Array(AWS::ConnectCases::CaseFilter::Type)

        def initialize(@value : ::Array(AWS::ConnectCases::CaseFilter::Type))
        end

        include Readers
        override_variant_reader(as_or_all, ::Array(AWS::ConnectCases::CaseFilter::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ConnectCases::CaseFilter::Type
          pull.read_array { arr << AWS::ConnectCases::CaseFilter.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::ConnectCases::CaseFilter::JSONArrayConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Field | Variants::Not | Variants::Tag | Variants::AndAll | Variants::OrAll | Unknown

    define_variant_factories(
      {field, Field, AWS::ConnectCases::FieldFilter::Type},
      {not, Not, AWS::ConnectCases::CaseFilter::Type},
      {tag, Tag, AWS::ConnectCases::TagFilter::Type},
      {and_all, AndAll, ::Array(AWS::ConnectCases::CaseFilter::Type)},
      {or_all, OrAll, ::Array(AWS::ConnectCases::CaseFilter::Type)},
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
                 when "field"  then Variants::Field.new(pull)
                 when "not"    then Variants::Not.new(pull)
                 when "tag"    then Variants::Tag.new(pull)
                 when "andAll" then Variants::AndAll.new(pull)
                 when "orAll"  then Variants::OrAll.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CaseFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CaseFilter",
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
              in Variants::Field  then "field"
              in Variants::Not    then "not"
              in Variants::Tag    then "tag"
              in Variants::AndAll then "andAll"
              in Variants::OrAll  then "orAll"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::CaseFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::CaseFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::CaseFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::CaseFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::CaseFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # The identifiers of a case that a batch operation returns.
  class CaseIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the case.
    member case_id : ::String, "caseId"

    # The reference number of the case. Reference numbers aren't guaranteed
    # to be unique. `BatchUpdateCase` and `BatchCreateRelatedItem` don't
    # return this value.
    member reference_number : ::String, "referenceNumber"

    # The reference ID of the case. Cases created before reference IDs were
    # available don't have one.
    member reference_id : ::String, "referenceId"

    define_shape_methods
  end

  # Identifies a case by its case ID or its reference ID. Specify only one
  # member.
  module CaseIdentifierUnion
    module Readers
      define_variant_readers(
        {as_case_id, Variants::CaseId, ::String},
        {as_reference_id, Variants::ReferenceId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The unique identifier of the case.
      class CaseId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_case_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The reference ID of the case. Reference IDs are unique within a
      # domain, and uniqueness isn't case sensitive.
      class ReferenceId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_reference_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CaseId | Variants::ReferenceId | Unknown

    define_variant_factories(
      {case_id, CaseId, ::String},
      {reference_id, ReferenceId, ::String},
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
                 when "caseId"      then Variants::CaseId.new(pull)
                 when "referenceId" then Variants::ReferenceId.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CaseIdentifierUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CaseIdentifierUnion",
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
              in Variants::CaseId      then "caseId"
              in Variants::ReferenceId then "referenceId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::CaseIdentifierUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::CaseIdentifierUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::CaseIdentifierUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::CaseIdentifierUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::CaseIdentifierUnion.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents what rule type should take place, under what conditions. In the
  # Connect Customer admin website, case rules are known as *case field
  # conditions*. For more information about case field conditions, see [Add
  # case field conditions to a case
  # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  module CaseRuleDetails
    module Readers
      define_variant_readers(
        {as_required, Variants::Required, AWS::ConnectCases::RequiredCaseRule},
        {as_field_options, Variants::FieldOptions, AWS::ConnectCases::FieldOptionsCaseRule},
        {as_hidden, Variants::Hidden, AWS::ConnectCases::HiddenCaseRule},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Required rule type, used to indicate whether a field is required.
      class Required
        getter value : AWS::ConnectCases::RequiredCaseRule

        def initialize(@value : AWS::ConnectCases::RequiredCaseRule)
        end

        include Readers
        override_variant_reader(as_required, AWS::ConnectCases::RequiredCaseRule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::RequiredCaseRule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Which options are available in a child field based on the selected
      # value in a parent field.
      class FieldOptions
        getter value : AWS::ConnectCases::FieldOptionsCaseRule

        def initialize(@value : AWS::ConnectCases::FieldOptionsCaseRule)
        end

        include Readers
        override_variant_reader(as_field_options, AWS::ConnectCases::FieldOptionsCaseRule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FieldOptionsCaseRule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Whether a field is visible, based on values in other fields.
      class Hidden
        getter value : AWS::ConnectCases::HiddenCaseRule

        def initialize(@value : AWS::ConnectCases::HiddenCaseRule)
        end

        include Readers
        override_variant_reader(as_hidden, AWS::ConnectCases::HiddenCaseRule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::HiddenCaseRule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Required | Variants::FieldOptions | Variants::Hidden | Unknown

    define_variant_factories(
      {required, Required, AWS::ConnectCases::RequiredCaseRule},
      {field_options, FieldOptions, AWS::ConnectCases::FieldOptionsCaseRule},
      {hidden, Hidden, AWS::ConnectCases::HiddenCaseRule},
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
                 when "required"     then Variants::Required.new(pull)
                 when "fieldOptions" then Variants::FieldOptions.new(pull)
                 when "hidden"       then Variants::Hidden.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CaseRuleDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CaseRuleDetails",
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
              in Variants::Required     then "required"
              in Variants::FieldOptions then "fieldOptions"
              in Variants::Hidden       then "hidden"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::CaseRuleDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::CaseRuleDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::CaseRuleDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::CaseRuleDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::CaseRuleDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Error for batch describe case rules API failure. In the Connect Customer
  # admin website, case rules are known as *case field conditions*. For more
  # information about case field conditions, see [Add case field conditions
  # to a case
  # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  class CaseRuleError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The case rule identifier that caused the error.
    member id : ::String, "id", required: true

    # **Required.**
    # Error code from getting a case rule.
    member error_code : ::String, "errorCode", required: true

    # Error message from getting a case rule.
    member message : ::String, "message"

    define_shape_methods
  end

  # Object containing case rule identifier information. Identify the case
  # rule by `id` or `name`.
  class CaseRuleIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique identifier of a case rule. Provide `id` or `name`, not both.
    member id : ::String, "id", default: "NULL"

    # The name of the case rule. You can provide `name` instead of `id`.
    member name : ::String, "name"

    define_shape_methods
  end

  # Summary information of this case rule. In the Connect Customer admin
  # website, case rules are known as *case field conditions*. For more
  # information about case field conditions, see [Add case field conditions
  # to a case
  # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  class CaseRuleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of a case rule.
    member case_rule_id : ::String, "caseRuleId", required: true

    # **Required.**
    # Name of the case rule.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the case rule.
    member case_rule_arn : ::String, "caseRuleArn", required: true

    # **Required.**
    # Possible types for a rule.
    member rule_type : (AWS::ConnectCases::RuleType | ::String), "ruleType", converter: AWS::ConnectCases::Converters::RuleType, required: true

    # Description of a case rule.
    member description : ::String, "description"

    define_shape_methods
  end

  # Case summary information.
  class CaseSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", required: true

    # **Required.**
    # A unique identifier of a template.
    member template_id : ::String, "templateId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::CommentBodyTextType, CommentBodyTextType,
    {Plaintext, "Text/Plain", ""},
  )

  # Represents the content of a `Comment` to be returned to agents.
  class CommentContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Text in the body of a `Comment` on a case.
    member body : ::String, "body", required: true

    # **Required.**
    # Type of the text in the box of a `Comment` on a case.
    member content_type : (AWS::ConnectCases::CommentBodyTextType | ::String), "contentType", converter: AWS::ConnectCases::Converters::CommentBodyTextType, required: true

    define_shape_methods
  end

  # A filter for related items of type `Comment`.
  class CommentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Represents the updated content of a `Comment` related item.
  class CommentUpdateContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Updated text in the body of a `Comment` on a case.
    member body : ::String, "body", required: true

    # **Required.**
    # Type of the text in the box of a `Comment` on a case.
    member content_type : (AWS::ConnectCases::CommentBodyTextType | ::String), "contentType", converter: AWS::ConnectCases::Converters::CommentBodyTextType, required: true

    define_shape_methods
  end

  # A compound condition that combines multiple boolean conditions using
  # logical operators. In the Connect Customer admin website, case rules are
  # known as *case field conditions*. For more information about case field
  # conditions, see [Add case field conditions to a case
  # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  class CompoundCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of conditions to combine using the logical operator.
    #
    # **Note:**
    #
    # For API users: A case rule can have a maximum of 5 conditions, spread
    # across a maximum of 2 levels of nesting.
    member conditions : ::Array(AWS::ConnectCases::BooleanCondition::Type), "conditions", converter: AWS::ConnectCases::BooleanCondition::JSONArrayConverter, required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation would cause a conflict with the current state of
  # a service resource associated with the request. Resolve the conflict
  # before retrying this request. See the accompanying error message for
  # details.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Represents the content of a `ConnectCase` type related item.
  class ConnectCaseContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", required: true

    define_shape_methods
  end

  # A filter for related items of type `ConnectCase`.
  class ConnectCaseFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier of the case.
    member case_id : ::String, "caseId"

    define_shape_methods
  end

  # Represents the content of a `ConnectCase` related item.
  class ConnectCaseInputContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", required: true

    define_shape_methods
  end

  # An object that represents an Connect Customer contact object.
  class Contact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier of a contact in Connect Customer.
    member contact_arn : ::String, "contactArn", required: true

    define_shape_methods
  end

  # An object that represents a content of an Connect Customer contact
  # object.
  class ContactContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier of a contact in Connect Customer.
    member contact_arn : ::String, "contactArn", required: true

    # **Required.**
    # A list of channels to filter on for related items of type `Contact`.
    member channel : ::String, "channel", required: true

    # **Required.**
    # The difference between the `InitiationTimestamp` and the
    # `DisconnectTimestamp` of the contact.
    member connected_to_system_time : ::Time, "connectedToSystemTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # A filter for related items of type `Contact`.
  class ContactFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of channels to filter on for related items of type `Contact`.
    member channel : ::Array(::String), "channel"

    # A unique identifier of a contact in Connect Customer.
    member contact_arn : ::String, "contactArn"

    define_shape_methods
  end

  class CreateCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # A unique identifier of a template. Provide `templateId` or
    # `templateName`, not both.
    member template_id : ::String, "templateId"

    # An array of objects with field ID (matching ListFields/DescribeField)
    # and value union data. You can identify a field by its name instead of
    # its ID. You can omit this list when the top-level `title`, `status`,
    # and `customerId` parameters provide all the values that you set.
    member fields : ::Array(AWS::ConnectCases::FieldValue), "fields"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    member performed_by : AWS::ConnectCases::UserUnion::Type, "performedBy", converter: AWS::ConnectCases::UserUnion

    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The ARN of the customer profile to associate with the case. You can
    # set it here or as the `customer_id` field in `fields`, but not both.
    member customer_id : ::String, "customerId"

    # The title of the case. You can set the title here or as the `title`
    # field in `fields`, but not both.
    member title : ::String, "title"

    # The status of the case. You can set the status here or as the `status`
    # field in `fields`, but not both.
    member status : ::String, "status"

    # The name of the template. You can provide `templateName` instead of
    # `templateId`.
    member template_name : ::String, "templateName"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", template_id="
      @template_id.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", performed_by="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", customer_id="
      @customer_id.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", template_name="
      @template_name.inspect(io)
      io << ">"
    end
  end

  class CreateCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the case.
    member case_arn : ::String, "caseArn", required: true

    define_shape_methods
  end

  class CreateCaseRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of a Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # Name of the case rule.
    member name : ::String, "name", required: true

    # The description of a case rule.
    member description : ::String, "description"

    # **Required.**
    # Represents what rule type should take place, under what conditions.
    member rule : AWS::ConnectCases::CaseRuleDetails::Type, "rule", converter: AWS::ConnectCases::CaseRuleDetails, required: true

    define_shape_methods
  end

  class CreateCaseRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of a case rule.
    member case_rule_id : ::String, "caseRuleId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of a case rule.
    member case_rule_arn : ::String, "caseRuleArn", required: true

    define_shape_methods
  end

  class CreateDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for your Cases domain. It must be unique for your Amazon Web
    # Services account.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class CreateDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the Cases domain.
    member domain_arn : ::String, "domainArn", required: true

    # **Required.**
    # The status of the domain.
    member domain_status : (AWS::ConnectCases::DomainStatus | ::String), "domainStatus", converter: AWS::ConnectCases::Converters::DomainStatus, required: true

    define_shape_methods
  end

  class CreateFieldRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The name of the field.
    member name : ::String, "name", required: true

    # **Required.**
    # Defines the data type, some system constraints, and default display of
    # the field.
    member type_ : (AWS::ConnectCases::FieldType | ::String), "type", converter: AWS::ConnectCases::Converters::FieldType, required: true

    # The description of the field.
    member description : ::String, "description"

    # Union of field attributes.
    member attributes : AWS::ConnectCases::FieldAttributes::Type, "attributes", converter: AWS::ConnectCases::FieldAttributes

    define_shape_methods
  end

  class CreateFieldResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of a field.
    member field_id : ::String, "fieldId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the field.
    member field_arn : ::String, "fieldArn", required: true

    define_shape_methods
  end

  class CreateLayoutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The name of the layout. It must be unique for the Cases domain.
    member name : ::String, "name", required: true

    # **Required.**
    # Information about which fields will be present in the layout, and
    # information about the order of the fields.
    member content : AWS::ConnectCases::LayoutContent::Type, "content", converter: AWS::ConnectCases::LayoutContent, required: true

    define_shape_methods
  end

  class CreateLayoutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the layout.
    member layout_id : ::String, "layoutId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the newly created layout.
    member layout_arn : ::String, "layoutArn", required: true

    define_shape_methods
  end

  class CreateRelatedItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Required.**
    # The type of a related item.
    member type_ : (AWS::ConnectCases::RelatedItemType | ::String), "type", converter: AWS::ConnectCases::Converters::RelatedItemType, required: true

    # **Required.**
    # The content of a related item to be created.
    member content : AWS::ConnectCases::RelatedItemInputContent::Type, "content", converter: AWS::ConnectCases::RelatedItemInputContent, required: true

    # Represents the creator of the related item.
    member performed_by : AWS::ConnectCases::UserUnion::Type, "performedBy", converter: AWS::ConnectCases::UserUnion

    # Specifies how to read `caseId`. To identify the case by its reference
    # ID, set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", case_id="
      @case_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", performed_by="
      io << "[REDACTED]"
      io << ", identifier_type="
      @identifier_type.inspect(io)
      io << ">"
    end
  end

  class CreateRelatedItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the related item.
    member related_item_id : ::String, "relatedItemId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the related item.
    member related_item_arn : ::String, "relatedItemArn", required: true

    define_shape_methods
  end

  class CreateTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A name for the template. It must be unique per domain.
    member name : ::String, "name", required: true

    # A brief description of the template.
    member description : ::String, "description"

    # Configuration of layouts associated to the template.
    member layout_configuration : AWS::ConnectCases::LayoutConfiguration, "layoutConfiguration"

    # A list of fields that must contain a value for a case to be
    # successfully created with this template.
    #
    # To require a Customer Profile when creating cases, include
    # `customer_id` in this list. If `customer_id` is omitted, the Customer
    # Profile field is optional and can be added, changed, or removed after
    # case creation.
    member required_fields : ::Array(AWS::ConnectCases::RequiredField), "requiredFields"

    # The status of the template.
    member status : (AWS::ConnectCases::TemplateStatus | ::String), "status", converter: AWS::ConnectCases::Converters::TemplateStatus

    # A list of case rules (also known as [case field
    # conditions](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html))
    # on a template.
    member rules : ::Array(AWS::ConnectCases::TemplateRule), "rules"

    # Defines tag propagation configuration for resources created within a
    # domain. Tags specified here will be automatically applied to resources
    # being created for the specified resource type.
    member tag_propagation_configurations : ::Array(AWS::ConnectCases::TagPropagationConfiguration), "tagPropagationConfigurations"

    define_shape_methods
  end

  class CreateTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier of a template.
    member template_id : ::String, "templateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the newly created template.
    member template_arn : ::String, "templateArn", required: true

    define_shape_methods
  end

  # Represents the content of a `Custom` type related item.
  class CustomContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of field values for the `Custom` related item.
    member fields : ::Array(AWS::ConnectCases::FieldValue), "fields", required: true

    define_shape_methods
  end

  # A filter for fields in `Custom` type related items. Only one value can be
  # provided.
  module CustomFieldsFilter
    module Readers
      define_variant_readers(
        {as_field, Variants::Field, AWS::ConnectCases::FieldFilter::Type},
        {as_not, Variants::Not, AWS::ConnectCases::CustomFieldsFilter::Type},
        {as_and_all, Variants::AndAll, ::Array(AWS::ConnectCases::CustomFieldsFilter::Type)},
        {as_or_all, Variants::OrAll, ::Array(AWS::ConnectCases::CustomFieldsFilter::Type)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Field
        getter value : AWS::ConnectCases::FieldFilter::Type

        def initialize(@value : AWS::ConnectCases::FieldFilter::Type)
        end

        include Readers
        override_variant_reader(as_field, AWS::ConnectCases::FieldFilter::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FieldFilter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ConnectCases::FieldFilter.to_json(value, json)
        end
      end

      # Excludes items matching the filter.
      class Not
        getter value : AWS::ConnectCases::CustomFieldsFilter::Type

        def initialize(@value : AWS::ConnectCases::CustomFieldsFilter::Type)
        end

        include Readers
        override_variant_reader(as_not, AWS::ConnectCases::CustomFieldsFilter::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::CustomFieldsFilter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ConnectCases::CustomFieldsFilter.to_json(value, json)
        end
      end

      # Provides "and all" filtering.
      class AndAll
        getter value : ::Array(AWS::ConnectCases::CustomFieldsFilter::Type)

        def initialize(@value : ::Array(AWS::ConnectCases::CustomFieldsFilter::Type))
        end

        include Readers
        override_variant_reader(as_and_all, ::Array(AWS::ConnectCases::CustomFieldsFilter::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ConnectCases::CustomFieldsFilter::Type
          pull.read_array { arr << AWS::ConnectCases::CustomFieldsFilter.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::ConnectCases::CustomFieldsFilter::JSONArrayConverter.to_json(value, json)
        end
      end

      # Provides "or all" filtering.
      class OrAll
        getter value : ::Array(AWS::ConnectCases::CustomFieldsFilter::Type)

        def initialize(@value : ::Array(AWS::ConnectCases::CustomFieldsFilter::Type))
        end

        include Readers
        override_variant_reader(as_or_all, ::Array(AWS::ConnectCases::CustomFieldsFilter::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ConnectCases::CustomFieldsFilter::Type
          pull.read_array { arr << AWS::ConnectCases::CustomFieldsFilter.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::ConnectCases::CustomFieldsFilter::JSONArrayConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Field | Variants::Not | Variants::AndAll | Variants::OrAll | Unknown

    define_variant_factories(
      {field, Field, AWS::ConnectCases::FieldFilter::Type},
      {not, Not, AWS::ConnectCases::CustomFieldsFilter::Type},
      {and_all, AndAll, ::Array(AWS::ConnectCases::CustomFieldsFilter::Type)},
      {or_all, OrAll, ::Array(AWS::ConnectCases::CustomFieldsFilter::Type)},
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
                 when "field"  then Variants::Field.new(pull)
                 when "not"    then Variants::Not.new(pull)
                 when "andAll" then Variants::AndAll.new(pull)
                 when "orAll"  then Variants::OrAll.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CustomFieldsFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CustomFieldsFilter",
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
              in Variants::Field  then "field"
              in Variants::Not    then "not"
              in Variants::AndAll then "andAll"
              in Variants::OrAll  then "orAll"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::CustomFieldsFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::CustomFieldsFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::CustomFieldsFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::CustomFieldsFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::CustomFieldsFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # A filter for related items of type `Custom`.
  class CustomFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter conditions for custom fields.
    member fields : AWS::ConnectCases::CustomFieldsFilter::Type, "fields", converter: AWS::ConnectCases::CustomFieldsFilter

    define_shape_methods
  end

  # Represents the content of a `Custom` related item.
  class CustomInputContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of field values for the `Custom` related item.
    member fields : ::Array(AWS::ConnectCases::FieldValue), "fields", required: true

    define_shape_methods
  end

  # Represents the updated content of a `Custom` related item.
  class CustomUpdateContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of updated field values for the `Custom` related item. All
    # existing and new fields, and their associated values should be
    # included. Fields not included as part of this request will be removed.
    member fields : ::Array(AWS::ConnectCases::FieldValue), "fields", required: true

    define_shape_methods
  end

  class DeleteCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # Specifies how to read `caseId`. To identify the case by its reference
    # ID, set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class DeleteCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCaseRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of a Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # Unique identifier of a case rule.
    member case_rule_id : ::String, "caseRuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseRuleId"}

    # Specifies how to read `caseRuleId`. To identify the case rule by its
    # name, set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class DeleteCaseRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    define_shape_methods
  end

  class DeleteDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFieldRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # Unique identifier of the field.
    member field_id : ::String, "fieldId", ignore_serialize: true, required: true, http: {location: :label, wire: "fieldId"}

    # Specifies how to read `fieldId`. To identify the field by its name,
    # set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class DeleteFieldResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLayoutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of the layout.
    member layout_id : ::String, "layoutId", ignore_serialize: true, required: true, http: {location: :label, wire: "layoutId"}

    # Specifies how to read `layoutId`. To identify the layout by its name,
    # set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class DeleteLayoutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRelatedItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Required.**
    # A unique identifier of a related item.
    member related_item_id : ::String, "relatedItemId", ignore_serialize: true, required: true, http: {location: :label, wire: "relatedItemId"}

    # Specifies how to read `caseId`. To identify the case by its reference
    # ID, set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class DeleteRelatedItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A unique identifier of a template.
    member template_id : ::String, "templateId", ignore_serialize: true, required: true, http: {location: :label, wire: "templateId"}

    # Specifies how to read `templateId`. To identify the template by its
    # name, set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class DeleteTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::DomainStatus, DomainStatus,
    {Active, "Active", ""},
    {CreationInProgress, "CreationInProgress", ""},
    {CreationFailed, "CreationFailed", ""},
  )

  # Object for the summarized details of the domain.
  class DomainSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the domain.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain.
    member domain_arn : ::String, "domainArn", required: true

    # **Required.**
    # The name of the domain.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # An empty value. You cannot set `EmptyFieldValue` on a field that is
  # required on a case template.
  #
  # This structure will never have any data members. It signifies an empty
  # value on a case field.
  class EmptyFieldValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Represents an empty operand value. In the Connect Customer admin
  # website, case rules are known as *case field conditions*. For more
  # information about case field conditions, see [Add case field conditions
  # to a case
  # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  class EmptyOperandValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Configuration to enable EventBridge case event delivery and determine
  # what data is delivered.
  class EventBridgeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the to broadcast case event data to the customer.
    member enabled : ::Bool, "enabled", required: true

    # Details of what case and related item data is published through the
    # case event stream.
    member included_data : AWS::ConnectCases::EventIncludedData, "includedData"

    define_shape_methods
  end

  # Details of what case and related item data is published through the case
  # event stream.
  class EventIncludedData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details of what case data is published through the case event stream.
    member case_data : AWS::ConnectCases::CaseEventIncludedData, "caseData"

    # Details of what related item data is published through the case event
    # stream.
    member related_item_data : AWS::ConnectCases::RelatedItemEventIncludedData, "relatedItemData"

    define_shape_methods
  end

  # Union of field attributes.
  module FieldAttributes
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, AWS::ConnectCases::TextAttributes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Field attributes for Text field type.
      class Text
        getter value : AWS::ConnectCases::TextAttributes

        def initialize(@value : AWS::ConnectCases::TextAttributes)
        end

        include Readers
        override_variant_reader(as_text, AWS::ConnectCases::TextAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::TextAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Unknown

    define_variant_factories(
      {text, Text, AWS::ConnectCases::TextAttributes},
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
                 when "text" then Variants::Text.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FieldAttributes",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FieldAttributes",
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
              in Variants::Text then "text"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::FieldAttributes::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::FieldAttributes.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::FieldAttributes.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::FieldAttributes.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::FieldAttributes.to_json(__v, json) } }
        end
      end
    end
  end

  # Object for errors on fields.
  class FieldError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field identifier that caused the error.
    member id : ::String, "id", required: true

    # **Required.**
    # The error code from getting a field.
    member error_code : ::String, "errorCode", required: true

    # The error message from getting a field.
    member message : ::String, "message"

    define_shape_methods
  end

  # A filter for fields. Only one value can be provided.
  module FieldFilter
    module Readers
      define_variant_readers(
        {as_equal_to, Variants::EqualTo, AWS::ConnectCases::FieldValue},
        {as_contains, Variants::Contains, AWS::ConnectCases::FieldValue},
        {as_greater_than, Variants::GreaterThan, AWS::ConnectCases::FieldValue},
        {as_greater_than_or_equal_to, Variants::GreaterThanOrEqualTo, AWS::ConnectCases::FieldValue},
        {as_less_than, Variants::LessThan, AWS::ConnectCases::FieldValue},
        {as_less_than_or_equal_to, Variants::LessThanOrEqualTo, AWS::ConnectCases::FieldValue},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Object containing field identifier and value information.
      class EqualTo
        getter value : AWS::ConnectCases::FieldValue

        def initialize(@value : AWS::ConnectCases::FieldValue)
        end

        include Readers
        override_variant_reader(as_equal_to, AWS::ConnectCases::FieldValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FieldValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Object containing field identifier and value information.
      class Contains
        getter value : AWS::ConnectCases::FieldValue

        def initialize(@value : AWS::ConnectCases::FieldValue)
        end

        include Readers
        override_variant_reader(as_contains, AWS::ConnectCases::FieldValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FieldValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Object containing field identifier and value information.
      class GreaterThan
        getter value : AWS::ConnectCases::FieldValue

        def initialize(@value : AWS::ConnectCases::FieldValue)
        end

        include Readers
        override_variant_reader(as_greater_than, AWS::ConnectCases::FieldValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FieldValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Object containing field identifier and value information.
      class GreaterThanOrEqualTo
        getter value : AWS::ConnectCases::FieldValue

        def initialize(@value : AWS::ConnectCases::FieldValue)
        end

        include Readers
        override_variant_reader(as_greater_than_or_equal_to, AWS::ConnectCases::FieldValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FieldValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Object containing field identifier and value information.
      class LessThan
        getter value : AWS::ConnectCases::FieldValue

        def initialize(@value : AWS::ConnectCases::FieldValue)
        end

        include Readers
        override_variant_reader(as_less_than, AWS::ConnectCases::FieldValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FieldValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Object containing field identifier and value information.
      class LessThanOrEqualTo
        getter value : AWS::ConnectCases::FieldValue

        def initialize(@value : AWS::ConnectCases::FieldValue)
        end

        include Readers
        override_variant_reader(as_less_than_or_equal_to, AWS::ConnectCases::FieldValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FieldValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EqualTo | Variants::Contains | Variants::GreaterThan | Variants::GreaterThanOrEqualTo | Variants::LessThan | Variants::LessThanOrEqualTo | Unknown

    define_variant_factories(
      {equal_to, EqualTo, AWS::ConnectCases::FieldValue},
      {contains, Contains, AWS::ConnectCases::FieldValue},
      {greater_than, GreaterThan, AWS::ConnectCases::FieldValue},
      {greater_than_or_equal_to, GreaterThanOrEqualTo, AWS::ConnectCases::FieldValue},
      {less_than, LessThan, AWS::ConnectCases::FieldValue},
      {less_than_or_equal_to, LessThanOrEqualTo, AWS::ConnectCases::FieldValue},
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
                 when "equalTo"              then Variants::EqualTo.new(pull)
                 when "contains"             then Variants::Contains.new(pull)
                 when "greaterThan"          then Variants::GreaterThan.new(pull)
                 when "greaterThanOrEqualTo" then Variants::GreaterThanOrEqualTo.new(pull)
                 when "lessThan"             then Variants::LessThan.new(pull)
                 when "lessThanOrEqualTo"    then Variants::LessThanOrEqualTo.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FieldFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FieldFilter",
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
              in Variants::EqualTo              then "equalTo"
              in Variants::Contains             then "contains"
              in Variants::GreaterThan          then "greaterThan"
              in Variants::GreaterThanOrEqualTo then "greaterThanOrEqualTo"
              in Variants::LessThan             then "lessThan"
              in Variants::LessThanOrEqualTo    then "lessThanOrEqualTo"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::FieldFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::FieldFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::FieldFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::FieldFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::FieldFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # Object for a group of fields and associated properties.
  class FieldGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Represents an ordered list containing field related information.
    member fields : ::Array(AWS::ConnectCases::FieldItem), "fields", required: true

    # Name of the field group.
    member name : ::String, "name"

    define_shape_methods
  end

  # Object for unique identifier of a field. Identify the field by `id` or
  # `name`.
  class FieldIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique identifier of a field. Provide `id` or `name`, not both.
    member id : ::String, "id", default: "NULL"

    # The name of the field. You can provide `name` instead of `id`.
    # `PutCaseEventConfiguration` and `StartMergeCases` don't support
    # `name`.
    member name : ::String, "name"

    define_shape_methods
  end

  # Identifies a field by its ID or by its name. Specify only one member.
  module FieldIdentifierUnion
    module Readers
      define_variant_readers(
        {as_id, Variants::Id, ::String},
        {as_name, Variants::Name, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The unique identifier of the field.
      class Id
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The name of the field.
      class Name
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_name, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Id | Variants::Name | Unknown

    define_variant_factories(
      {id, Id, ::String},
      {name, Name, ::String},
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
                 when "id"   then Variants::Id.new(pull)
                 when "name" then Variants::Name.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FieldIdentifierUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FieldIdentifierUnion",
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
              in Variants::Id   then "id"
              in Variants::Name then "name"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::FieldIdentifierUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::FieldIdentifierUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::FieldIdentifierUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::FieldIdentifierUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::FieldIdentifierUnion.to_json(__v, json) } }
        end
      end
    end
  end

  # Object for field related information. In a request, identify the field
  # by `id` or `name`.
  class FieldItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique identifier of a field. In a request, provide `id` or `name`,
    # not both.
    member id : ::String, "id", default: "NULL"

    # The name of the field. In a request, you can provide `name` instead of
    # `id`.
    member name : ::String, "name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::FieldNamespace, FieldNamespace,
    {System, "System", ""},
    {Custom, "Custom", ""},
  )

  # Object for field Options information.
  class FieldOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # `FieldOptionName` has max length 100 and disallows trailing spaces.
    member name : ::String, "name", required: true

    # **Required.**
    # `FieldOptionValue` has max length 100 and must be alphanumeric with
    # hyphens and underscores.
    member value : ::String, "value", required: true

    # **Required.**
    # Describes whether the `FieldOption` is active (displayed) or inactive.
    member active : ::Bool, "active", required: true

    define_shape_methods
  end

  # Object for field Options errors.
  class FieldOptionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error message from creating or updating field option.
    member message : ::String, "message", required: true

    # **Required.**
    # Error code from creating or updating field option.
    member error_code : ::String, "errorCode", required: true

    # **Required.**
    # The field option value that caused the error.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Rules that control which options are available in a child field based on
  # the selected value in a parent field.
  class FieldOptionsCaseRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A mapping between a parent field option value and child field option
    # values.
    member parent_child_field_options_mappings : ::Array(AWS::ConnectCases::ParentChildFieldOptionsMapping), "parentChildFieldOptionsMappings", required: true

    # The identifier of the parent field that controls options.
    member parent_field_id : ::String, "parentFieldId"

    # The identifier of the child field whose options are controlled.
    member child_field_id : ::String, "childFieldId"

    define_shape_methods
  end

  # Object for the summarized details of the field.
  class FieldSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of a field.
    member field_id : ::String, "fieldId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the field.
    member field_arn : ::String, "fieldArn", required: true

    # **Required.**
    # Name of the field.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of a field.
    member type_ : (AWS::ConnectCases::FieldType | ::String), "type", converter: AWS::ConnectCases::Converters::FieldType, required: true

    # **Required.**
    # The namespace of a field.
    member namespace : (AWS::ConnectCases::FieldNamespace | ::String), "namespace", converter: AWS::ConnectCases::Converters::FieldNamespace, required: true

    # Union of field attributes.
    member attributes : AWS::ConnectCases::FieldAttributes::Type, "attributes", converter: AWS::ConnectCases::FieldAttributes

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::FieldType, FieldType,
    {Text, "Text", ""},
    {Number, "Number", ""},
    {Boolean, "Boolean", ""},
    {DateTime, "DateTime", ""},
    {SingleSelect, "SingleSelect", ""},
    {Url, "Url", ""},
    {User, "User", ""},
  )

  # Object for case field values. In a request, identify the field by `id`
  # or `name`.
  class FieldValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Union of potential field value types.
    member value : AWS::ConnectCases::FieldValueUnion::Type, "value", converter: AWS::ConnectCases::FieldValueUnion, required: true

    # Unique identifier of a field. In a request, provide `id` or `name`,
    # not both.
    member id : ::String, "id", default: "NULL"

    # The name of the field. In a request, you can provide `name` instead of
    # `id`. In `GetCase` and `SearchCases` responses, this is the name of
    # the field.
    member name : ::String, "name"

    define_shape_methods
  end

  # A field and the value to set for it.
  class FieldValueInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The field to update, identified by field ID or field name.
    member field_identifier : AWS::ConnectCases::FieldIdentifierUnion::Type, "fieldIdentifier", converter: AWS::ConnectCases::FieldIdentifierUnion, required: true

    # **Required.**
    # The value to set for the field.
    member value : AWS::ConnectCases::FieldValueUnion::Type, "value", converter: AWS::ConnectCases::FieldValueUnion, required: true

    define_shape_methods
  end

  # Object to store union of Field values.
  #
  # **Note:**
  #
  # The `Summary` system field accepts up to 3000 characters, while all other
  # fields accept up to 4100 characters. If you use multi-byte characters, the
  # effective character limit may be lower.
  module FieldValueUnion
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_double_value, Variants::DoubleValue, ::Float64},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
        {as_empty_value, Variants::EmptyValue, AWS::ConnectCases::EmptyFieldValue},
        {as_user_arn_value, Variants::UserArnValue, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # String value type.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Can be either null, or have a Double number value type. Only one value
      # can be provided.
      class DoubleValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_double_value, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end

      # Can be either null, or have a Boolean value type. Only one value can
      # be provided.
      class BooleanValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean_value, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An empty value.
      class EmptyValue
        getter value : AWS::ConnectCases::EmptyFieldValue

        def initialize(@value : AWS::ConnectCases::EmptyFieldValue)
        end

        include Readers
        override_variant_reader(as_empty_value, AWS::ConnectCases::EmptyFieldValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::EmptyFieldValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents the user that performed the audit.
      class UserArnValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_user_arn_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::DoubleValue | Variants::BooleanValue | Variants::EmptyValue | Variants::UserArnValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {double_value, DoubleValue, ::Float64},
      {boolean_value, BooleanValue, ::Bool},
      {empty_value, EmptyValue, AWS::ConnectCases::EmptyFieldValue},
      {user_arn_value, UserArnValue, ::String},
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
                 when "stringValue"  then Variants::StringValue.new(pull)
                 when "doubleValue"  then Variants::DoubleValue.new(pull)
                 when "booleanValue" then Variants::BooleanValue.new(pull)
                 when "emptyValue"   then Variants::EmptyValue.new(pull)
                 when "userArnValue" then Variants::UserArnValue.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FieldValueUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FieldValueUnion",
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
              in Variants::StringValue  then "stringValue"
              in Variants::DoubleValue  then "doubleValue"
              in Variants::BooleanValue then "booleanValue"
              in Variants::EmptyValue   then "emptyValue"
              in Variants::UserArnValue then "userArnValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::FieldValueUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::FieldValueUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::FieldValueUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::FieldValueUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::FieldValueUnion.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies the fields whose values to take from the secondary case when
  # you merge cases.
  class FieldsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The fields whose values to take from the source case. Each field must
    # exist on the source case and must be a field that can be merged. Don't
    # list the same field more than once.
    member field_ids : ::Array(AWS::ConnectCases::FieldIdentifier), "fieldIds", required: true

    # **Required.**
    # The unique identifier of the case to take the field values from. This
    # must be the secondary case.
    member source_case_id : ::String, "sourceCaseId", required: true

    define_shape_methods
  end

  # An object that represents a content of an Connect Customer file object.
  class FileContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of a File in Connect Customer.
    member file_arn : ::String, "fileArn", required: true

    define_shape_methods
  end

  # A filter for related items of type `File`.
  class FileFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the file.
    member file_arn : ::String, "fileArn"

    define_shape_methods
  end

  class GetCaseAuditEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # The maximum number of audit events to return. When no value is
    # provided, 25 is the default.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetCaseAuditEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of case audits where each represents a particular edit of the
    # case.
    member audit_events : ::Array(AWS::ConnectCases::AuditEvent?), "auditEvents", required: true

    # The token for the next set of results. This is null if there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " audit_events="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetCaseEventConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    define_shape_methods
  end

  class GetCaseEventConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configuration to enable EventBridge case event delivery and determine
    # what data is delivered.
    member event_bridge : AWS::ConnectCases::EventBridgeConfiguration, "eventBridge", required: true

    define_shape_methods
  end

  class GetCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # A list of unique field identifiers. To return all fields on the case,
    # omit this list or provide an empty list. To return all fields, you
    # must have permission to access every field on the case.
    member fields : ::Array(AWS::ConnectCases::FieldIdentifier), "fields"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Specifies how to read `caseId`. To identify the case by its reference
    # ID, set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class GetCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of detailed field information.
    member fields : ::Array(AWS::ConnectCases::FieldValue), "fields", required: true

    # **Required.**
    # A unique identifier of a template.
    member template_id : ::String, "templateId", required: true

    # The token for the next set of results. This is null if there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String?), "tags"

    define_shape_methods
  end

  # Detailed case rule information. In the Connect Customer admin website,
  # case rules are known as *case field conditions*. For more information
  # about case field conditions, see [Add case field conditions to a case
  # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  class GetCaseRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of a case rule.
    member case_rule_id : ::String, "caseRuleId", required: true

    # **Required.**
    # Name of the case rule.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the case rule.
    member case_rule_arn : ::String, "caseRuleArn", required: true

    # **Required.**
    # Represents what rule type should take place, under what conditions.
    member rule : AWS::ConnectCases::CaseRuleDetails::Type, "rule", converter: AWS::ConnectCases::CaseRuleDetails, required: true

    # Description of a case rule.
    member description : ::String, "description"

    # Indicates whether the resource has been deleted.
    member deleted : ::Bool, "deleted", default: false

    # Timestamp when the resource was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the resource was created or last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String?), "tags"

    define_shape_methods
  end

  class GetDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    define_shape_methods
  end

  class GetDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the Cases domain.
    member domain_arn : ::String, "domainArn", required: true

    # **Required.**
    # The name of the Cases domain.
    member name : ::String, "name", required: true

    # **Required.**
    # The timestamp when the Cases domain was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The status of the Cases domain.
    member domain_status : (AWS::ConnectCases::DomainStatus | ::String), "domainStatus", converter: AWS::ConnectCases::Converters::DomainStatus, required: true

    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String?), "tags"

    define_shape_methods
  end

  # Object to store detailed field information.
  class GetFieldResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of the field.
    member field_id : ::String, "fieldId", required: true

    # **Required.**
    # Name of the field.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the field.
    member field_arn : ::String, "fieldArn", required: true

    # **Required.**
    # Type of the field.
    member type_ : (AWS::ConnectCases::FieldType | ::String), "type", converter: AWS::ConnectCases::Converters::FieldType, required: true

    # **Required.**
    # Namespace of the field.
    member namespace : (AWS::ConnectCases::FieldNamespace | ::String), "namespace", converter: AWS::ConnectCases::Converters::FieldNamespace, required: true

    # Description of the field.
    member description : ::String, "description"

    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String?), "tags"

    # Denotes whether or not the resource has been deleted.
    member deleted : ::Bool, "deleted", default: false

    # Timestamp at which the resource was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp at which the resource was created or last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # Union of field attributes.
    member attributes : AWS::ConnectCases::FieldAttributes::Type, "attributes", converter: AWS::ConnectCases::FieldAttributes

    define_shape_methods
  end

  class GetLayoutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of the layout.
    member layout_id : ::String, "layoutId", ignore_serialize: true, required: true, http: {location: :label, wire: "layoutId"}

    # Specifies how to read `layoutId`. To identify the layout by its name,
    # set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class GetLayoutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the layout.
    member layout_id : ::String, "layoutId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the newly created layout.
    member layout_arn : ::String, "layoutArn", required: true

    # **Required.**
    # The name of the layout. It must be unique.
    member name : ::String, "name", required: true

    # **Required.**
    # Information about which fields will be present in the layout, the
    # order of the fields, and read-only attribute of the field.
    member content : AWS::ConnectCases::LayoutContent::Type, "content", converter: AWS::ConnectCases::LayoutContent, required: true

    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String?), "tags"

    # Denotes whether or not the resource has been deleted.
    member deleted : ::Bool, "deleted", default: false

    # Timestamp at which the resource was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp at which the resource was created or last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetMergeCasesStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of the case. This can be the primary case or the
    # secondary case of a merge.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    define_shape_methods
  end

  class GetMergeCasesStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The merge status of the case.
    member status : (AWS::ConnectCases::MergeStatus | ::String), "status", converter: AWS::ConnectCases::Converters::MergeStatus, required: true

    # The unique identifier of the primary case of the merge.
    member primary_case_id : ::String, "primaryCaseId"

    # The unique identifiers of the secondary cases of the merge.
    member secondary_case_ids : ::Array(::String), "secondaryCaseIds"

    define_shape_methods
  end

  class GetTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A unique identifier of a template.
    member template_id : ::String, "templateId", ignore_serialize: true, required: true, http: {location: :label, wire: "templateId"}

    # Specifies how to read `templateId`. To identify the template by its
    # name, set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class GetTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier of a template.
    member template_id : ::String, "templateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the template.
    member template_arn : ::String, "templateArn", required: true

    # **Required.**
    # The name of the template.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the template.
    member status : (AWS::ConnectCases::TemplateStatus | ::String), "status", converter: AWS::ConnectCases::Converters::TemplateStatus, required: true

    # A brief description of the template.
    member description : ::String, "description"

    # Configuration of layouts associated to the template.
    member layout_configuration : AWS::ConnectCases::LayoutConfiguration, "layoutConfiguration"

    # A list of fields that must contain a value for a case to be
    # successfully created with this template.
    member required_fields : ::Array(AWS::ConnectCases::RequiredField), "requiredFields"

    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String?), "tags"

    # Denotes whether or not the resource has been deleted.
    member deleted : ::Bool, "deleted", default: false

    # Timestamp at which the resource was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp at which the resource was created or last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # A list of case rules (also known as [case field
    # conditions](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html))
    # on a template.
    member rules : ::Array(AWS::ConnectCases::TemplateRule), "rules"

    # Defines tag propagation configuration for resources created within a
    # domain. Tags specified here will be automatically applied to resources
    # being created for the specified resource type.
    member tag_propagation_configurations : ::Array(AWS::ConnectCases::TagPropagationConfiguration), "tagPropagationConfigurations"

    define_shape_methods
  end

  # A rule that controls field visibility based on conditions. Fields can be
  # shown or hidden dynamically based on values in other fields.
  class HiddenCaseRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the field is hidden when no conditions match.
    member default_value : ::Bool, "defaultValue", required: true

    # **Required.**
    # A list of conditions that determine field visibility.
    member conditions : ::Array(AWS::ConnectCases::BooleanCondition::Type), "conditions", converter: AWS::ConnectCases::BooleanCondition::JSONArrayConverter, required: true

    define_shape_methods
  end

  # Specifies how the service reads the resource identifiers in the request
  # path. `ID`, the default, reads them as IDs. `NAME` reads them as names,
  # or as the reference ID for a case. The domain ID and the related item ID
  # are always read as IDs.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::IdentifierType, IdentifierType,
    {Id, "ID", ""},
    {Name, "NAME", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # Advice to clients on when the call can be safely retried.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # We couldn't process your request because of an issue with the server.
  # Try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  # Object to store configuration of layouts associated to the template.
  class LayoutConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique identifier of a layout. In a request, provide `defaultLayout`
    # or `defaultLayoutName`, not both.
    member default_layout : ::String, "defaultLayout"

    # The name of the default layout. In a request, you can provide
    # `defaultLayoutName` instead of `defaultLayout`.
    member default_layout_name : ::String, "defaultLayoutName"

    define_shape_methods
  end

  # Object to store union of different versions of layout content.
  module LayoutContent
    module Readers
      define_variant_readers(
        {as_basic, Variants::Basic, AWS::ConnectCases::BasicLayout},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Content specific to `BasicLayout` type. It configures fields in the
      # top panel and More Info tab of Cases user interface.
      class Basic
        getter value : AWS::ConnectCases::BasicLayout

        def initialize(@value : AWS::ConnectCases::BasicLayout)
        end

        include Readers
        override_variant_reader(as_basic, AWS::ConnectCases::BasicLayout)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::BasicLayout.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Basic | Unknown

    define_variant_factories(
      {basic, Basic, AWS::ConnectCases::BasicLayout},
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
                 when "basic" then Variants::Basic.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "LayoutContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "LayoutContent",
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
              in Variants::Basic then "basic"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::LayoutContent::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::LayoutContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::LayoutContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::LayoutContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::LayoutContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Ordered list containing different kinds of sections that can be added. A
  # LayoutSections object can only contain one section.
  class LayoutSections
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member sections : ::Array(AWS::ConnectCases::Section::Type), "sections", converter: AWS::ConnectCases::Section::JSONArrayConverter

    define_shape_methods
  end

  # Object for the summarized details of the layout.
  class LayoutSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for of the layout.
    member layout_id : ::String, "layoutId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the layout.
    member layout_arn : ::String, "layoutArn", required: true

    # **Required.**
    # The name of the layout.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class ListCaseRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of a Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListCaseRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of field summary objects.
    member case_rules : ::Array(AWS::ConnectCases::CaseRuleSummary), "caseRules", required: true

    # The token for the next set of results. This is null if there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCasesForContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A unique identifier of a contact in Connect Customer.
    member contact_arn : ::String, "contactArn", required: true

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCasesForContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Case summary information.
    member cases : ::Array(AWS::ConnectCases::CaseSummary), "cases", required: true

    # The token for the next set of results. This is null if there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Cases domain.
    member domains : ::Array(AWS::ConnectCases::DomainSummary), "domains", required: true

    # The token for the next set of results. This is null if there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFieldOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of a field.
    member field_id : ::String, "fieldId", ignore_serialize: true, required: true, http: {location: :label, wire: "fieldId"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A list of `FieldOption` values to filter on for `ListFieldOptions`.
    member values : ::Array(::String), "values", ignore_serialize: true, http: {location: :query, wire: "values", list: true}

    define_shape_methods
  end

  class ListFieldOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `FieldOption` objects.
    member options : ::Array(AWS::ConnectCases::FieldOption), "options", required: true

    # The token for the next set of results. This is null if there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFieldsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListFieldsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of detailed field information.
    member fields : ::Array(AWS::ConnectCases::FieldSummary), "fields", required: true

    # The token for the next set of results. This is null if there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLayoutsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListLayoutsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The layouts for the domain.
    member layouts : ::Array(AWS::ConnectCases::LayoutSummary), "layouts", required: true

    # The token for the next set of results. This is null if there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN)
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String?), "tags"

    define_shape_methods
  end

  class ListTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A list of status values to filter on.
    member status : ::Array((AWS::ConnectCases::TemplateStatus | ::String)), "status", converter: ::JSON::ArrayConverter(AWS::ConnectCases::Converters::TemplateStatus), ignore_serialize: true, http: {location: :query, wire: "status", list: true}

    define_shape_methods
  end

  class ListTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of template summary objects.
    member templates : ::Array(AWS::ConnectCases::TemplateSummary), "templates", required: true

    # The token for the next set of results. This is null if there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The merge status of a case.
  #
  # - `IN_PROGRESS` - The merge is running. You can't modify the secondary
  #   case or its related items. You can modify the primary case, but you
  #   can't delete it.
  # - `COMPLETED` - The merge finished, and this case was the secondary
  #   case. The case was closed by the merge. You can reopen, update, and
  #   delete it, but you can't include it in another merge.
  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::MergeStatus, MergeStatus,
    {InProgress, "IN_PROGRESS", "The merge is running. The primary and secondary cases can't be modified\nuntil it finishes."},
    {Completed, "COMPLETED", "The merge finished and this case was the secondary. The case is closed and\npermanently read-only, but can be deleted."},
  )

  # Represents the left hand operand in the condition. In the Connect Customer
  # admin website, case rules are known as *case field conditions*. For more
  # information about case field conditions, see [Add case field conditions to
  # a case
  # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  module OperandOne
    module Readers
      define_variant_readers(
        {as_field_id, Variants::FieldId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The field ID that this operand should take the value of.
      class FieldId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_field_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FieldId | Unknown

    define_variant_factories(
      {field_id, FieldId, ::String},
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
                 when "fieldId" then Variants::FieldId.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OperandOne",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OperandOne",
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
              in Variants::FieldId then "fieldId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::OperandOne::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::OperandOne.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::OperandOne.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::OperandOne.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::OperandOne.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents the right hand operand in the condition. In the Connect
  # Customer admin website, case rules are known as *case field conditions*.
  # For more information about case field conditions, see [Add case field
  # conditions to a case
  # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  module OperandTwo
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
        {as_double_value, Variants::DoubleValue, ::Float64},
        {as_empty_value, Variants::EmptyValue, AWS::ConnectCases::EmptyOperandValue},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # String value type.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Boolean value type.
      class BooleanValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean_value, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Double value type.
      class DoubleValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_double_value, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end

      # Empty value type.
      class EmptyValue
        getter value : AWS::ConnectCases::EmptyOperandValue

        def initialize(@value : AWS::ConnectCases::EmptyOperandValue)
        end

        include Readers
        override_variant_reader(as_empty_value, AWS::ConnectCases::EmptyOperandValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::EmptyOperandValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::BooleanValue | Variants::DoubleValue | Variants::EmptyValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {boolean_value, BooleanValue, ::Bool},
      {double_value, DoubleValue, ::Float64},
      {empty_value, EmptyValue, AWS::ConnectCases::EmptyOperandValue},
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
                 when "stringValue"  then Variants::StringValue.new(pull)
                 when "booleanValue" then Variants::BooleanValue.new(pull)
                 when "doubleValue"  then Variants::DoubleValue.new(pull)
                 when "emptyValue"   then Variants::EmptyValue.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OperandTwo",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OperandTwo",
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
              in Variants::StringValue  then "stringValue"
              in Variants::BooleanValue then "booleanValue"
              in Variants::DoubleValue  then "doubleValue"
              in Variants::EmptyValue   then "emptyValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::OperandTwo::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::OperandTwo.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::OperandTwo.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::OperandTwo.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::OperandTwo.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::Order, Order,
    {Ascending, "Asc", ""},
    {Descending, "Desc", ""},
  )

  # A mapping between a parent field option value and child field option
  # values.
  class ParentChildFieldOptionsMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value in the parent field.
    member parent_field_option_value : ::String, "parentFieldOptionValue", required: true

    # **Required.**
    # A list of allowed values in the child field.
    member child_field_option_values : ::Array(::String), "childFieldOptionValues", required: true

    define_shape_methods
  end

  class PutCaseEventConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # Configuration to enable EventBridge case event delivery and determine
    # what data is delivered.
    member event_bridge : AWS::ConnectCases::EventBridgeConfiguration, "eventBridge", required: true

    define_shape_methods
  end

  class PutCaseEventConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the content of a particular type of related item.
  module RelatedItemContent
    module Readers
      define_variant_readers(
        {as_contact, Variants::Contact, AWS::ConnectCases::ContactContent},
        {as_comment, Variants::Comment, AWS::ConnectCases::CommentContent},
        {as_file, Variants::File, AWS::ConnectCases::FileContent},
        {as_sla, Variants::Sla, AWS::ConnectCases::SlaContent},
        {as_connect_case, Variants::ConnectCase, AWS::ConnectCases::ConnectCaseContent},
        {as_custom, Variants::Custom, AWS::ConnectCases::CustomContent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Represents the content of a contact to be returned to agents.
      class Contact
        getter value : AWS::ConnectCases::ContactContent

        def initialize(@value : AWS::ConnectCases::ContactContent)
        end

        include Readers
        override_variant_reader(as_contact, AWS::ConnectCases::ContactContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::ContactContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents the content of a comment to be returned to agents.
      class Comment
        getter value : AWS::ConnectCases::CommentContent

        def initialize(@value : AWS::ConnectCases::CommentContent)
        end

        include Readers
        override_variant_reader(as_comment, AWS::ConnectCases::CommentContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::CommentContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents the content of a File to be returned to agents.
      class File
        getter value : AWS::ConnectCases::FileContent

        def initialize(@value : AWS::ConnectCases::FileContent)
        end

        include Readers
        override_variant_reader(as_file, AWS::ConnectCases::FileContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FileContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents the content of an SLA to be returned to agents.
      class Sla
        getter value : AWS::ConnectCases::SlaContent

        def initialize(@value : AWS::ConnectCases::SlaContent)
        end

        include Readers
        override_variant_reader(as_sla, AWS::ConnectCases::SlaContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::SlaContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents the Connect Customer case to be created as a related item.
      class ConnectCase
        getter value : AWS::ConnectCases::ConnectCaseContent

        def initialize(@value : AWS::ConnectCases::ConnectCaseContent)
        end

        include Readers
        override_variant_reader(as_connect_case, AWS::ConnectCases::ConnectCaseContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::ConnectCaseContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents the content of a `Custom` type related item.
      class Custom
        getter value : AWS::ConnectCases::CustomContent

        def initialize(@value : AWS::ConnectCases::CustomContent)
        end

        include Readers
        override_variant_reader(as_custom, AWS::ConnectCases::CustomContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::CustomContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Contact | Variants::Comment | Variants::File | Variants::Sla | Variants::ConnectCase | Variants::Custom | Unknown

    define_variant_factories(
      {contact, Contact, AWS::ConnectCases::ContactContent},
      {comment, Comment, AWS::ConnectCases::CommentContent},
      {file, File, AWS::ConnectCases::FileContent},
      {sla, Sla, AWS::ConnectCases::SlaContent},
      {connect_case, ConnectCase, AWS::ConnectCases::ConnectCaseContent},
      {custom, Custom, AWS::ConnectCases::CustomContent},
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
                 when "contact"     then Variants::Contact.new(pull)
                 when "comment"     then Variants::Comment.new(pull)
                 when "file"        then Variants::File.new(pull)
                 when "sla"         then Variants::Sla.new(pull)
                 when "connectCase" then Variants::ConnectCase.new(pull)
                 when "custom"      then Variants::Custom.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RelatedItemContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RelatedItemContent",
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
              in Variants::Contact     then "contact"
              in Variants::Comment     then "comment"
              in Variants::File        then "file"
              in Variants::Sla         then "sla"
              in Variants::ConnectCase then "connectCase"
              in Variants::Custom      then "custom"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::RelatedItemContent::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::RelatedItemContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::RelatedItemContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::RelatedItemContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::RelatedItemContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Details of what related item data is published through the case event
  # stream.
  class RelatedItemEventIncludedData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Details of what related item data is published through the case event
    # stream.
    member include_content : ::Bool, "includeContent", required: true

    define_shape_methods
  end

  # Represents the content of a related item to be created.
  module RelatedItemInputContent
    module Readers
      define_variant_readers(
        {as_contact, Variants::Contact, AWS::ConnectCases::Contact},
        {as_comment, Variants::Comment, AWS::ConnectCases::CommentContent},
        {as_file, Variants::File, AWS::ConnectCases::FileContent},
        {as_sla, Variants::Sla, AWS::ConnectCases::SlaInputContent::Type},
        {as_connect_case, Variants::ConnectCase, AWS::ConnectCases::ConnectCaseInputContent},
        {as_custom, Variants::Custom, AWS::ConnectCases::CustomInputContent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Object representing a contact in Connect Customer as an API request
      # field.
      class Contact
        getter value : AWS::ConnectCases::Contact

        def initialize(@value : AWS::ConnectCases::Contact)
        end

        include Readers
        override_variant_reader(as_contact, AWS::ConnectCases::Contact)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::Contact.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents the content of a comment to be returned to agents.
      class Comment
        getter value : AWS::ConnectCases::CommentContent

        def initialize(@value : AWS::ConnectCases::CommentContent)
        end

        include Readers
        override_variant_reader(as_comment, AWS::ConnectCases::CommentContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::CommentContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A file of related items.
      class File
        getter value : AWS::ConnectCases::FileContent

        def initialize(@value : AWS::ConnectCases::FileContent)
        end

        include Readers
        override_variant_reader(as_file, AWS::ConnectCases::FileContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FileContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents the content of an SLA to be created.
      class Sla
        getter value : AWS::ConnectCases::SlaInputContent::Type

        def initialize(@value : AWS::ConnectCases::SlaInputContent::Type)
        end

        include Readers
        override_variant_reader(as_sla, AWS::ConnectCases::SlaInputContent::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::SlaInputContent.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ConnectCases::SlaInputContent.to_json(value, json)
        end
      end

      # Represents the Connect Customer case to be created as a related item.
      class ConnectCase
        getter value : AWS::ConnectCases::ConnectCaseInputContent

        def initialize(@value : AWS::ConnectCases::ConnectCaseInputContent)
        end

        include Readers
        override_variant_reader(as_connect_case, AWS::ConnectCases::ConnectCaseInputContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::ConnectCaseInputContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents the content of a `Custom` type related item.
      class Custom
        getter value : AWS::ConnectCases::CustomInputContent

        def initialize(@value : AWS::ConnectCases::CustomInputContent)
        end

        include Readers
        override_variant_reader(as_custom, AWS::ConnectCases::CustomInputContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::CustomInputContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Contact | Variants::Comment | Variants::File | Variants::Sla | Variants::ConnectCase | Variants::Custom | Unknown

    define_variant_factories(
      {contact, Contact, AWS::ConnectCases::Contact},
      {comment, Comment, AWS::ConnectCases::CommentContent},
      {file, File, AWS::ConnectCases::FileContent},
      {sla, Sla, AWS::ConnectCases::SlaInputContent::Type},
      {connect_case, ConnectCase, AWS::ConnectCases::ConnectCaseInputContent},
      {custom, Custom, AWS::ConnectCases::CustomInputContent},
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
                 when "contact"     then Variants::Contact.new(pull)
                 when "comment"     then Variants::Comment.new(pull)
                 when "file"        then Variants::File.new(pull)
                 when "sla"         then Variants::Sla.new(pull)
                 when "connectCase" then Variants::ConnectCase.new(pull)
                 when "custom"      then Variants::Custom.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RelatedItemInputContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RelatedItemInputContent",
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
              in Variants::Contact     then "contact"
              in Variants::Comment     then "comment"
              in Variants::File        then "file"
              in Variants::Sla         then "sla"
              in Variants::ConnectCase then "connectCase"
              in Variants::Custom      then "custom"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::RelatedItemInputContent::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::RelatedItemInputContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::RelatedItemInputContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::RelatedItemInputContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::RelatedItemInputContent.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::RelatedItemType, RelatedItemType,
    {Contact, "Contact", ""},
    {Comment, "Comment", ""},
    {File, "File", ""},
    {Sla, "Sla", ""},
    {ConnectCase, "ConnectCase", ""},
    {Custom, "Custom", ""},
  )

  # The list of types of related items and their parameters to use for
  # filtering.
  module RelatedItemTypeFilter
    module Readers
      define_variant_readers(
        {as_contact, Variants::Contact, AWS::ConnectCases::ContactFilter},
        {as_comment, Variants::Comment, AWS::ConnectCases::CommentFilter},
        {as_file, Variants::File, AWS::ConnectCases::FileFilter},
        {as_sla, Variants::Sla, AWS::ConnectCases::SlaFilter},
        {as_connect_case, Variants::ConnectCase, AWS::ConnectCases::ConnectCaseFilter},
        {as_custom, Variants::Custom, AWS::ConnectCases::CustomFilter},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A filter for related items of type `Contact`.
      class Contact
        getter value : AWS::ConnectCases::ContactFilter

        def initialize(@value : AWS::ConnectCases::ContactFilter)
        end

        include Readers
        override_variant_reader(as_contact, AWS::ConnectCases::ContactFilter)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::ContactFilter.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A filter for related items of type `Comment`.
      class Comment
        getter value : AWS::ConnectCases::CommentFilter

        def initialize(@value : AWS::ConnectCases::CommentFilter)
        end

        include Readers
        override_variant_reader(as_comment, AWS::ConnectCases::CommentFilter)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::CommentFilter.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A filter for related items of this type of `File`.
      class File
        getter value : AWS::ConnectCases::FileFilter

        def initialize(@value : AWS::ConnectCases::FileFilter)
        end

        include Readers
        override_variant_reader(as_file, AWS::ConnectCases::FileFilter)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FileFilter.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter for related items of type `SLA`.
      class Sla
        getter value : AWS::ConnectCases::SlaFilter

        def initialize(@value : AWS::ConnectCases::SlaFilter)
        end

        include Readers
        override_variant_reader(as_sla, AWS::ConnectCases::SlaFilter)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::SlaFilter.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents the Connect Customer case to be created as a related item.
      class ConnectCase
        getter value : AWS::ConnectCases::ConnectCaseFilter

        def initialize(@value : AWS::ConnectCases::ConnectCaseFilter)
        end

        include Readers
        override_variant_reader(as_connect_case, AWS::ConnectCases::ConnectCaseFilter)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::ConnectCaseFilter.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents the content of a `Custom` type related item.
      class Custom
        getter value : AWS::ConnectCases::CustomFilter

        def initialize(@value : AWS::ConnectCases::CustomFilter)
        end

        include Readers
        override_variant_reader(as_custom, AWS::ConnectCases::CustomFilter)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::CustomFilter.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Contact | Variants::Comment | Variants::File | Variants::Sla | Variants::ConnectCase | Variants::Custom | Unknown

    define_variant_factories(
      {contact, Contact, AWS::ConnectCases::ContactFilter},
      {comment, Comment, AWS::ConnectCases::CommentFilter},
      {file, File, AWS::ConnectCases::FileFilter},
      {sla, Sla, AWS::ConnectCases::SlaFilter},
      {connect_case, ConnectCase, AWS::ConnectCases::ConnectCaseFilter},
      {custom, Custom, AWS::ConnectCases::CustomFilter},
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
                 when "contact"     then Variants::Contact.new(pull)
                 when "comment"     then Variants::Comment.new(pull)
                 when "file"        then Variants::File.new(pull)
                 when "sla"         then Variants::Sla.new(pull)
                 when "connectCase" then Variants::ConnectCase.new(pull)
                 when "custom"      then Variants::Custom.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RelatedItemTypeFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RelatedItemTypeFilter",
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
              in Variants::Contact     then "contact"
              in Variants::Comment     then "comment"
              in Variants::File        then "file"
              in Variants::Sla         then "sla"
              in Variants::ConnectCase then "connectCase"
              in Variants::Custom      then "custom"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::RelatedItemTypeFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::RelatedItemTypeFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::RelatedItemTypeFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::RelatedItemTypeFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::RelatedItemTypeFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents the content of a related item to be updated. This is a union
  # type that can contain comment content, custom content, or SLA content.
  module RelatedItemUpdateContent
    module Readers
      define_variant_readers(
        {as_comment, Variants::Comment, AWS::ConnectCases::CommentUpdateContent},
        {as_custom, Variants::Custom, AWS::ConnectCases::CustomUpdateContent},
        {as_sla, Variants::Sla, AWS::ConnectCases::SlaUpdateContent::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Comment
        getter value : AWS::ConnectCases::CommentUpdateContent

        def initialize(@value : AWS::ConnectCases::CommentUpdateContent)
        end

        include Readers
        override_variant_reader(as_comment, AWS::ConnectCases::CommentUpdateContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::CommentUpdateContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Custom
        getter value : AWS::ConnectCases::CustomUpdateContent

        def initialize(@value : AWS::ConnectCases::CustomUpdateContent)
        end

        include Readers
        override_variant_reader(as_custom, AWS::ConnectCases::CustomUpdateContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::CustomUpdateContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents the content of an SLA to be updated.
      class Sla
        getter value : AWS::ConnectCases::SlaUpdateContent::Type

        def initialize(@value : AWS::ConnectCases::SlaUpdateContent::Type)
        end

        include Readers
        override_variant_reader(as_sla, AWS::ConnectCases::SlaUpdateContent::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::SlaUpdateContent.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ConnectCases::SlaUpdateContent.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Comment | Variants::Custom | Variants::Sla | Unknown

    define_variant_factories(
      {comment, Comment, AWS::ConnectCases::CommentUpdateContent},
      {custom, Custom, AWS::ConnectCases::CustomUpdateContent},
      {sla, Sla, AWS::ConnectCases::SlaUpdateContent::Type},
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
                 when "comment" then Variants::Comment.new(pull)
                 when "custom"  then Variants::Custom.new(pull)
                 when "sla"     then Variants::Sla.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RelatedItemUpdateContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RelatedItemUpdateContent",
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
              in Variants::Comment then "comment"
              in Variants::Custom  then "custom"
              in Variants::Sla     then "sla"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::RelatedItemUpdateContent::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::RelatedItemUpdateContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::RelatedItemUpdateContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::RelatedItemUpdateContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::RelatedItemUpdateContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies which types of related items to move from the secondary case
  # to the primary case when you merge cases. Moved related items keep their
  # related item ID, creator, association time, and tags.
  class RelatedItemsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether to move Comment related items to the primary case.
    member comment : ::Bool, "comment"

    # Whether to move Case related items to the primary case. If the primary
    # case already links to the same case, the secondary case's link is
    # removed instead of moved.
    member connect_case : ::Bool, "connectCase"

    # Whether to move Contact related items to the primary case. If the same
    # contact is related to both cases, the primary case keeps its related
    # item and gets any tag keys that only the secondary case's related item
    # has.
    member contact : ::Bool, "contact"

    # Whether to move Custom related items to the primary case.
    member custom : ::Bool, "custom"

    define_shape_methods
  end

  # Required rule type, used to indicate whether a field is required. In the
  # Connect Customer admin website, case rules are known as *case field
  # conditions*. For more information about case field conditions, see [Add
  # case field conditions to a case
  # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  class RequiredCaseRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value of the rule (that is, whether the field is required) should
    # none of the conditions evaluate to true.
    member default_value : ::Bool, "defaultValue", required: true

    # **Required.**
    # List of conditions for the required rule; the first condition to
    # evaluate to true dictates the value of the rule.
    member conditions : ::Array(AWS::ConnectCases::BooleanCondition::Type), "conditions", converter: AWS::ConnectCases::BooleanCondition::JSONArrayConverter, required: true

    define_shape_methods
  end

  # List of fields that must have a value provided to create a case. In a
  # request, identify the field by `fieldId` or `name`.
  class RequiredField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique identifier of a field. In a request, provide `fieldId` or
    # `name`, not both.
    member field_id : ::String, "fieldId", default: "NULL"

    # The name of the field. In a request, you can provide `name` instead of
    # `fieldId`.
    member name : ::String, "name"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # Unique identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Type of the resource affected.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # We couldn't find the requested resource. Check that your resources
  # exists and were created in the same Amazon Web Services Region as your
  # request, and try your request again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::RuleType, RuleType,
    {Required, "Required", ""},
    {Hidden, "Hidden", ""},
    {FieldOptions, "FieldOptions", ""},
  )

  class SearchAllRelatedItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    # The list of types of related items and their parameters to use for
    # filtering. The filters work as an OR condition: caller gets back
    # related items that match any of the specified filter types.
    member filters : ::Array(AWS::ConnectCases::RelatedItemTypeFilter::Type), "filters", converter: AWS::ConnectCases::RelatedItemTypeFilter::JSONArrayConverter

    # A structured set of sort terms to specify the order in which related
    # items should be returned. Supports sorting by association time or case
    # ID. The sorts work in the order specified: first sort term takes
    # precedence over subsequent terms.
    member sorts : ::Array(AWS::ConnectCases::SearchAllRelatedItemsSort), "sorts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ", sorts="
      @sorts.inspect(io)
      io << ">"
    end
  end

  class SearchAllRelatedItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of items related to a case.
    member related_items : ::Array(AWS::ConnectCases::SearchAllRelatedItemsResponseItem?), "relatedItems", required: true

    # The token for the next set of results. This is null if there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " related_items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A list of items that represent RelatedItems. This data type is similar
  # to
  # [SearchRelatedItemsResponseItem](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_SearchRelatedItemsResponseItem.html)
  # except Search**All**RelatedItemsResponseItem has a caseId field.
  class SearchAllRelatedItemsResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of a related item.
    member related_item_id : ::String, "relatedItemId", required: true

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", required: true

    # **Required.**
    # Type of a related item.
    member type_ : (AWS::ConnectCases::RelatedItemType | ::String), "type", converter: AWS::ConnectCases::Converters::RelatedItemType, required: true

    # **Required.**
    # Time at which a related item was associated with a case.
    member association_time : ::Time, "associationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    member content : AWS::ConnectCases::RelatedItemContent::Type, "content", converter: AWS::ConnectCases::RelatedItemContent, required: true

    member performed_by : AWS::ConnectCases::UserUnion::Type, "performedBy", converter: AWS::ConnectCases::UserUnion

    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String?), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " related_item_id="
      @related_item_id.inspect(io)
      io << ", case_id="
      @case_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", association_time="
      @association_time.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", performed_by="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The order in which all returned related items should be sorted.
  class SearchAllRelatedItemsSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether related items should be sorted in ascending or descending
    # order.
    member sort_property : (AWS::ConnectCases::SearchAllRelatedItemsSortProperty | ::String), "sortProperty", converter: AWS::ConnectCases::Converters::SearchAllRelatedItemsSortProperty, required: true

    # **Required.**
    # Whether related items should be sorted by association time or case ID.
    member sort_order : (AWS::ConnectCases::Order | ::String), "sortOrder", converter: AWS::ConnectCases::Converters::Order, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::SearchAllRelatedItemsSortProperty, SearchAllRelatedItemsSortProperty,
    {AssociationTime, "AssociationTime", ""},
    {CaseId, "CaseId", ""},
  )

  class SearchCasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # The maximum number of cases to return. When no value is provided, 25
    # is the default.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    # A word or phrase used to perform a quick search.
    member search_term : ::String, "searchTerm"

    # A list of filter objects.
    member filter : AWS::ConnectCases::CaseFilter::Type, "filter", converter: AWS::ConnectCases::CaseFilter

    # A list of sorts where each sort specifies a field and their sort order
    # to be applied to the results.
    member sorts : ::Array(AWS::ConnectCases::Sort), "sorts"

    # The list of field identifiers to be returned as part of the response.
    member fields : ::Array(AWS::ConnectCases::FieldIdentifier), "fields"

    define_shape_methods
  end

  class SearchCasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of case documents where each case contains the properties
    # `CaseId` and `Fields` where each field is a complex union structure.
    member cases : ::Array(AWS::ConnectCases::SearchCasesResponseItem?), "cases", required: true

    # The token for the next set of results. This is null if there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    # The total number of cases that matched the search criteria.
    member total_count : ::Int64, "totalCount", default: 0_i64

    define_shape_methods
  end

  # A list of items that represent cases.
  class SearchCasesResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", required: true

    # **Required.**
    # A unique identifier of a template.
    member template_id : ::String, "templateId", required: true

    # **Required.**
    # List of case field values.
    member fields : ::Array(AWS::ConnectCases::FieldValue), "fields", required: true

    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String?), "tags"

    define_shape_methods
  end

  class SearchRelatedItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    # The list of types of related items and their parameters to use for
    # filtering.
    member filters : ::Array(AWS::ConnectCases::RelatedItemTypeFilter::Type), "filters", converter: AWS::ConnectCases::RelatedItemTypeFilter::JSONArrayConverter

    # Specifies how to read `caseId`. To identify the case by its reference
    # ID, set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", case_id="
      @case_id.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ", identifier_type="
      @identifier_type.inspect(io)
      io << ">"
    end
  end

  class SearchRelatedItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of items related to a case.
    member related_items : ::Array(AWS::ConnectCases::SearchRelatedItemsResponseItem?), "relatedItems", required: true

    # The token for the next set of results. This is null if there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " related_items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A list of items that represent RelatedItems.
  class SearchRelatedItemsResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of a related item.
    member related_item_id : ::String, "relatedItemId", required: true

    # **Required.**
    # Type of a related item.
    member type_ : (AWS::ConnectCases::RelatedItemType | ::String), "type", converter: AWS::ConnectCases::Converters::RelatedItemType, required: true

    # **Required.**
    # Time at which a related item was associated with a case.
    member association_time : ::Time, "associationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Represents the content of a particular type of related item.
    member content : AWS::ConnectCases::RelatedItemContent::Type, "content", converter: AWS::ConnectCases::RelatedItemContent, required: true

    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String?), "tags"

    # Represents the creator of the related item.
    member performed_by : AWS::ConnectCases::UserUnion::Type, "performedBy", converter: AWS::ConnectCases::UserUnion

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " related_item_id="
      @related_item_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", association_time="
      @association_time.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", performed_by="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # This represents a sections within a panel or tab of the page layout.
  module Section
    module Readers
      define_variant_readers(
        {as_field_group, Variants::FieldGroup, AWS::ConnectCases::FieldGroup},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Consists of a group of fields and associated properties.
      class FieldGroup
        getter value : AWS::ConnectCases::FieldGroup

        def initialize(@value : AWS::ConnectCases::FieldGroup)
        end

        include Readers
        override_variant_reader(as_field_group, AWS::ConnectCases::FieldGroup)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::FieldGroup.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FieldGroup | Unknown

    define_variant_factories(
      {field_group, FieldGroup, AWS::ConnectCases::FieldGroup},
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
                 when "fieldGroup" then Variants::FieldGroup.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Section",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Section",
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
              in Variants::FieldGroup then "fieldGroup"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::Section::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::Section.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::Section.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::Section.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::Section.to_json(__v, json) } }
        end
      end
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The service quota has been exceeded. For a list of service quotas, see
  # [Connect Customer Service
  # Quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html)
  # in the *Connect Customer Administrator Guide*.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Represents an SLA configuration.
  class SlaConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of an SLA.
    member name : ::String, "name", required: true

    # **Required.**
    # Type of SLA.
    member type_ : (AWS::ConnectCases::SlaType | ::String), "type", converter: AWS::ConnectCases::Converters::SlaType, required: true

    # **Required.**
    # Status of an SLA.
    member status : (AWS::ConnectCases::SlaStatus | ::String), "status", converter: AWS::ConnectCases::Converters::SlaStatus, required: true

    # **Required.**
    # Target time by which an SLA should be completed.
    member target_time : ::Time, "targetTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Unique identifier of a field.
    member field_id : ::String, "fieldId"

    # The target field values of the SLA, in the order they were provided.
    # The SLA is met when the field reaches any one of these values.
    member target_field_values : ::Array(AWS::ConnectCases::FieldValueUnion::Type), "targetFieldValues", converter: AWS::ConnectCases::FieldValueUnion::JSONArrayConverter

    # Time at which an SLA was completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", target_time="
      @target_time.inspect(io)
      io << ", field_id="
      @field_id.inspect(io)
      io << ", target_field_values="
      @target_field_values.inspect(io)
      io << ", completion_time="
      @completion_time.inspect(io)
      io << ">"
    end
  end

  # Represents the content of an SLA to be returned to agents.
  class SlaContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Represents an SLA configuration.
    member sla_configuration : AWS::ConnectCases::SlaConfiguration, "slaConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sla_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A filter for related items of type `SLA`.
  class SlaFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name of an SLA.
    member name : ::String, "name"

    # Status of an SLA.
    member status : (AWS::ConnectCases::SlaStatus | ::String), "status", converter: AWS::ConnectCases::Converters::SlaStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  # Represents the input configuration of an SLA being created.
  class SlaInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of an SLA.
    member name : ::String, "name", required: true

    # **Required.**
    # Type of SLA.
    member type_ : (AWS::ConnectCases::SlaType | ::String), "type", converter: AWS::ConnectCases::Converters::SlaType, required: true

    # **Required.**
    # Target duration in minutes within which an SLA should be completed.
    member target_sla_minutes : ::Int64, "targetSlaMinutes", required: true

    # Unique identifier of the case field that the SLA tracks. The field
    # must be a single-select field, such as the system `status` field or a
    # custom single-select field.
    member field_id : ::String, "fieldId"

    # The name of the field that the SLA tracks. You can provide `fieldName`
    # instead of `fieldId`, but not both.
    member field_name : ::String, "fieldName"

    # Represents a list of target field values for the fieldId specified in
    # SlaInputConfiguration. The SLA is considered met if any one of these
    # target field values matches the actual field value. You can specify up
    # to 50 values. Each value must be an option of the field.
    member target_field_values : ::Array(AWS::ConnectCases::FieldValueUnion::Type), "targetFieldValues", converter: AWS::ConnectCases::FieldValueUnion::JSONArrayConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", target_sla_minutes="
      @target_sla_minutes.inspect(io)
      io << ", field_id="
      @field_id.inspect(io)
      io << ", field_name="
      @field_name.inspect(io)
      io << ", target_field_values="
      @target_field_values.inspect(io)
      io << ">"
    end
  end

  # Represents the content of an SLA.
  module SlaInputContent
    module Readers
      define_variant_readers(
        {as_sla_input_configuration, Variants::SlaInputConfiguration, AWS::ConnectCases::SlaInputConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Represents an input SLA configuration.
      class SlaInputConfiguration
        getter value : AWS::ConnectCases::SlaInputConfiguration

        def initialize(@value : AWS::ConnectCases::SlaInputConfiguration)
        end

        include Readers
        override_variant_reader(as_sla_input_configuration, AWS::ConnectCases::SlaInputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::SlaInputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SlaInputConfiguration | Unknown

    define_variant_factories(
      {sla_input_configuration, SlaInputConfiguration, AWS::ConnectCases::SlaInputConfiguration},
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
                 when "slaInputConfiguration" then Variants::SlaInputConfiguration.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SlaInputContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SlaInputContent",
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
              in Variants::SlaInputConfiguration then "slaInputConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::SlaInputContent::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::SlaInputContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::SlaInputContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::SlaInputContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::SlaInputContent.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::SlaStatus, SlaStatus,
    {Active, "Active", ""},
    {Overdue, "Overdue", ""},
    {Met, "Met", ""},
    {NotMet, "NotMet", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::SlaType, SlaType,
    {CaseField, "CaseField", ""},
  )

  # Represents the SLA configuration to update.
  class SlaUpdateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # New target duration in minutes within which an SLA should be
    # completed. The new deadline is counted from when the SLA was created.
    member target_sla_minutes : ::Int64, "targetSlaMinutes", required: true

    define_shape_methods
  end

  # Contains the updated configuration, such as the new target duration, for
  # an SLA related item on a case.
  module SlaUpdateContent
    module Readers
      define_variant_readers(
        {as_sla_update_configuration, Variants::SlaUpdateConfiguration, AWS::ConnectCases::SlaUpdateConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Represents the SLA configuration to update.
      class SlaUpdateConfiguration
        getter value : AWS::ConnectCases::SlaUpdateConfiguration

        def initialize(@value : AWS::ConnectCases::SlaUpdateConfiguration)
        end

        include Readers
        override_variant_reader(as_sla_update_configuration, AWS::ConnectCases::SlaUpdateConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::SlaUpdateConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SlaUpdateConfiguration | Unknown

    define_variant_factories(
      {sla_update_configuration, SlaUpdateConfiguration, AWS::ConnectCases::SlaUpdateConfiguration},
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
                 when "slaUpdateConfiguration" then Variants::SlaUpdateConfiguration.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SlaUpdateContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SlaUpdateContent",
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
              in Variants::SlaUpdateConfiguration then "slaUpdateConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::SlaUpdateContent::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::SlaUpdateContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::SlaUpdateContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::SlaUpdateContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::SlaUpdateContent.to_json(__v, json) } }
        end
      end
    end
  end

  # A structured set of sort terms.
  class Sort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of a field.
    member field_id : ::String, "fieldId", required: true

    # **Required.**
    # Whether results should be sorted in ascending or descending order.
    member sort_order : (AWS::ConnectCases::Order | ::String), "sortOrder", converter: AWS::ConnectCases::Converters::Order, required: true

    define_shape_methods
  end

  class StartMergeCasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of the primary case. The primary case remains
    # active and receives the merged field values and related items. The
    # cases can use different templates, and the primary case keeps its
    # template.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Required.**
    # The unique identifier of the secondary case to merge into the primary
    # case. The secondary case is closed when the merge finishes. Specify
    # exactly one case ID.
    member secondary_case_ids : ::Array(::String), "secondaryCaseIds", required: true

    # The fields whose values to take from the secondary case. You can only
    # merge custom fields and the following system fields: `assigned_queue`,
    # `assigned_user`, `summary`, and `case_reason`. If you select any other
    # system field, the request fails with a `ValidationException`.
    #
    # For each field that can be merged, the merge works as follows:
    #
    # - If you select the field, the primary case gets the secondary case's
    #   value. If the secondary case's value is empty, the primary case's
    #   value is cleared.
    # - If you don't select the field and the primary case has a value for
    #   it, the primary case keeps its value.
    # - If you don't select the field and the primary case doesn't have the
    #   field, or its value is empty, the primary case gets the secondary
    #   case's value. This applies even when the field isn't on the primary
    #   case's template.
    #
    # Field values are read from both cases when the merge runs, so changes
    # that you make to the primary case after you start the merge are taken
    # into account.
    #
    # Specify at most one entry, and set its `sourceCaseId` to the secondary
    # case ID.
    member fields_configuration : ::Array(AWS::ConnectCases::FieldsConfiguration), "fieldsConfiguration"

    # The types of related items to move from the secondary case to the
    # primary case. Related items of a type that you don't select, or set to
    # `false`, stay on the closed secondary case. If you omit this
    # parameter, no related items are moved.
    #
    # File, SLA, and work plan related items are never moved. They stay on
    # the secondary case.
    member related_items_configuration : AWS::ConnectCases::RelatedItemsConfiguration, "relatedItemsConfiguration"

    # The user who performed the merge. If you provide `userArn`, you must
    # also have
    # [DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html)
    # permission on the ARN of that user.
    member performed_by : AWS::ConnectCases::UserUnion::Type, "performedBy", converter: AWS::ConnectCases::UserUnion

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", case_id="
      @case_id.inspect(io)
      io << ", secondary_case_ids="
      @secondary_case_ids.inspect(io)
      io << ", fields_configuration="
      @fields_configuration.inspect(io)
      io << ", related_items_configuration="
      @related_items_configuration.inspect(io)
      io << ", performed_by="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartMergeCasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A filter for tags. Only one value can be provided.
  module TagFilter
    module Readers
      define_variant_readers(
        {as_equal_to, Variants::EqualTo, AWS::ConnectCases::TagValue},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Object containing tag key and value information.
      class EqualTo
        getter value : AWS::ConnectCases::TagValue

        def initialize(@value : AWS::ConnectCases::TagValue)
        end

        include Readers
        override_variant_reader(as_equal_to, AWS::ConnectCases::TagValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ConnectCases::TagValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EqualTo | Unknown

    define_variant_factories(
      {equal_to, EqualTo, AWS::ConnectCases::TagValue},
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
                 when "equalTo" then Variants::EqualTo.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TagFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TagFilter",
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
              in Variants::EqualTo then "equalTo"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::TagFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::TagFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::TagFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::TagFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::TagFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # Defines tag propagation configuration for resources created within a
  # domain. Tags specified here will be automatically applied to resources
  # being created for the specified resource type.
  class TagPropagationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Supported resource types for tag propagation. Determines which
    # resources will receive automatically propagated tags.
    member resource_type : (AWS::ConnectCases::TagPropagationResourceType | ::String), "resourceType", converter: AWS::ConnectCases::Converters::TagPropagationResourceType, required: true

    # **Required.**
    # The tags that will be applied to the created resource.
    member tag_map : ::Hash(::String, ::String), "tagMap", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::TagPropagationResourceType, TagPropagationResourceType,
    {Cases, "Cases", "Cases resources created within the domain"},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN)
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String?), "tags", required: true

    define_shape_methods
  end

  # Object for case tag filter values.
  class TagValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tag key in the tag filter value.
    member key : ::String, "key"

    # The tag value in the tag filter value.
    member value : ::String, "value"

    define_shape_methods
  end

  # An association representing a case rule acting upon a field. In the
  # Connect Customer admin website, case rules are known as *case field
  # conditions*. For more information about case field conditions, see [Add
  # case field conditions to a case
  # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  class TemplateRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of a case rule.
    member case_rule_id : ::String, "caseRuleId", required: true

    # Unique identifier of a field.
    member field_id : ::String, "fieldId", default: "NULL"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectCases::TemplateStatus, TemplateStatus,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
  )

  # Template summary information.
  class TemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the template.
    member template_id : ::String, "templateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the template.
    member template_arn : ::String, "templateArn", required: true

    # **Required.**
    # The template name.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the template.
    member status : (AWS::ConnectCases::TemplateStatus | ::String), "status", converter: AWS::ConnectCases::Converters::TemplateStatus, required: true

    # Defines tag propagation configuration for resources created within a
    # domain. Tags specified here will be automatically applied to resources
    # being created for the specified resource type.
    member tag_propagation_configurations : ::Array(AWS::ConnectCases::TagPropagationConfiguration), "tagPropagationConfigurations"

    define_shape_methods
  end

  # Field attributes for Text field type.
  class TextAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Attribute that defines rendering component and validation.
    member is_multiline : ::Bool, "isMultiline", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The rate has been exceeded for this API. Please try again after a few
  # minutes.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN)
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    # List of tag keys.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # An array of objects with `fieldId` (matching ListFields/DescribeField)
    # and value union data, structured identical to `CreateCase`. You can
    # omit this list when you update only the top-level `title`, `status`,
    # or `customerId` parameters.
    member fields : ::Array(AWS::ConnectCases::FieldValue), "fields"

    member performed_by : AWS::ConnectCases::UserUnion::Type, "performedBy", converter: AWS::ConnectCases::UserUnion

    # The ARN of the customer profile to associate with the case. You can
    # set it here or as the `customer_id` field in `fields`, but not both.
    member customer_id : ::String, "customerId"

    # The new title of the case. You can set the title here or as the
    # `title` field in `fields`, but not both.
    member title : ::String, "title"

    # The new status of the case. You can set the status here or as the
    # `status` field in `fields`, but not both.
    member status : ::String, "status"

    # Specifies how to read `caseId`. To identify the case by its reference
    # ID, set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", case_id="
      @case_id.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ", performed_by="
      io << "[REDACTED]"
      io << ", customer_id="
      @customer_id.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", identifier_type="
      @identifier_type.inspect(io)
      io << ">"
    end
  end

  class UpdateCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCaseRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of a Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # Unique identifier of a case rule.
    member case_rule_id : ::String, "caseRuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseRuleId"}

    # Name of the case rule.
    member name : ::String, "name"

    # Description of a case rule.
    member description : ::String, "description"

    # Represents what rule type should take place, under what conditions.
    member rule : AWS::ConnectCases::CaseRuleDetails::Type, "rule", converter: AWS::ConnectCases::CaseRuleDetails

    # Specifies how to read `caseRuleId`. To identify the case rule by its
    # name, set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class UpdateCaseRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateFieldRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of a field.
    member field_id : ::String, "fieldId", ignore_serialize: true, required: true, http: {location: :label, wire: "fieldId"}

    # The name of the field.
    member name : ::String, "name"

    # The description of a field.
    member description : ::String, "description"

    # Union of field attributes.
    member attributes : AWS::ConnectCases::FieldAttributes::Type, "attributes", converter: AWS::ConnectCases::FieldAttributes

    # Specifies how to read `fieldId`. To identify the field by its name,
    # set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class UpdateFieldResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLayoutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # The unique identifier of the layout.
    member layout_id : ::String, "layoutId", ignore_serialize: true, required: true, http: {location: :label, wire: "layoutId"}

    # The name of the layout. It must be unique per domain.
    member name : ::String, "name"

    # Information about which fields will be present in the layout, the
    # order of the fields.
    member content : AWS::ConnectCases::LayoutContent::Type, "content", converter: AWS::ConnectCases::LayoutContent

    # Specifies how to read `layoutId`. To identify the layout by its name,
    # set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class UpdateLayoutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRelatedItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A unique identifier of the case.
    member case_id : ::String, "caseId", ignore_serialize: true, required: true, http: {location: :label, wire: "caseId"}

    # **Required.**
    # Unique identifier of a related item.
    member related_item_id : ::String, "relatedItemId", ignore_serialize: true, required: true, http: {location: :label, wire: "relatedItemId"}

    # **Required.**
    # The content of a related item to be updated.
    member content : AWS::ConnectCases::RelatedItemUpdateContent::Type, "content", converter: AWS::ConnectCases::RelatedItemUpdateContent, required: true

    # Represents the user who performed the update of the related item.
    member performed_by : AWS::ConnectCases::UserUnion::Type, "performedBy", converter: AWS::ConnectCases::UserUnion

    # Specifies how to read `caseId`. To identify the case by its reference
    # ID, set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", case_id="
      @case_id.inspect(io)
      io << ", related_item_id="
      @related_item_id.inspect(io)
      io << ", content="
      @content.inspect(io)
      io << ", performed_by="
      io << "[REDACTED]"
      io << ", identifier_type="
      @identifier_type.inspect(io)
      io << ">"
    end
  end

  class UpdateRelatedItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated related item.
    member related_item_id : ::String, "relatedItemId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated related item.
    member related_item_arn : ::String, "relatedItemArn", required: true

    # **Required.**
    # Type of the updated related item.
    member type_ : (AWS::ConnectCases::RelatedItemType | ::String), "type", converter: AWS::ConnectCases::Converters::RelatedItemType, required: true

    # **Required.**
    # Represents the content of the updated related item.
    member content : AWS::ConnectCases::RelatedItemContent::Type, "content", converter: AWS::ConnectCases::RelatedItemContent, required: true

    # **Required.**
    # Time at which the related item was associated with the case.
    member association_time : ::Time, "associationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A map of key-value pairs that represent tags on a resource. Tags are
    # used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String?), "tags"

    # Represents the last user that updated the related item.
    member last_updated_user : AWS::ConnectCases::UserUnion::Type, "lastUpdatedUser", converter: AWS::ConnectCases::UserUnion

    # Represents the creator of the related item.
    member created_by : AWS::ConnectCases::UserUnion::Type, "createdBy", converter: AWS::ConnectCases::UserUnion

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " related_item_id="
      @related_item_id.inspect(io)
      io << ", related_item_arn="
      @related_item_arn.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", association_time="
      @association_time.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", last_updated_user="
      io << "[REDACTED]"
      io << ", created_by="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Cases domain.
    member domain_id : ::String, "domainId", ignore_serialize: true, required: true, http: {location: :label, wire: "domainId"}

    # **Required.**
    # A unique identifier for the template.
    member template_id : ::String, "templateId", ignore_serialize: true, required: true, http: {location: :label, wire: "templateId"}

    # The name of the template. It must be unique per domain.
    member name : ::String, "name"

    # A brief description of the template.
    member description : ::String, "description"

    # Configuration of layouts associated to the template.
    member layout_configuration : AWS::ConnectCases::LayoutConfiguration, "layoutConfiguration"

    # A list of fields that must contain a value for a case to be
    # successfully created with this template.
    #
    # To require a Customer Profile when creating cases, include
    # `customer_id` in this list. If `customer_id` is omitted, the Customer
    # Profile field is optional and can be added, changed, or removed after
    # case creation.
    member required_fields : ::Array(AWS::ConnectCases::RequiredField), "requiredFields"

    # The status of the template.
    member status : (AWS::ConnectCases::TemplateStatus | ::String), "status", converter: AWS::ConnectCases::Converters::TemplateStatus

    # A list of case rules (also known as [case field
    # conditions](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html))
    # on a template.
    member rules : ::Array(AWS::ConnectCases::TemplateRule), "rules"

    # Defines tag propagation configuration for resources created within a
    # domain. Tags specified here will be automatically applied to resources
    # being created for the specified resource type.
    member tag_propagation_configurations : ::Array(AWS::ConnectCases::TagPropagationConfiguration), "tagPropagationConfigurations"

    # Specifies how to read `templateId`. To identify the template by its
    # name, set this to `NAME`. The default is `ID`.
    member identifier_type : (AWS::ConnectCases::IdentifierType | ::String), "identifierType", converter: AWS::ConnectCases::Converters::IdentifierType, ignore_serialize: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class UpdateTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the entity that performed the action.
  module UserUnion
    module Readers
      define_variant_readers(
        {as_user_arn, Variants::UserArn, ::String},
        {as_custom_entity, Variants::CustomEntity, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Represents the Connect Customer ARN of the user.
      class UserArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_user_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Any provided entity.
      class CustomEntity
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_custom_entity, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::UserArn | Variants::CustomEntity | Unknown

    define_variant_factories(
      {user_arn, UserArn, ::String},
      {custom_entity, CustomEntity, ::String},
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
                 when "userArn"      then Variants::UserArn.new(pull)
                 when "customEntity" then Variants::CustomEntity.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UserUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UserUnion",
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
              in Variants::UserArn      then "userArn"
              in Variants::CustomEntity then "customEntity"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ConnectCases::UserUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::ConnectCases::UserUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ConnectCases::UserUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ConnectCases::UserUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ConnectCases::UserUnion.to_json(__v, json) } }
        end
      end
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request isn't valid. Check the syntax and try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
